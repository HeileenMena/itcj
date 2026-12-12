
"""Consultas de historial académico grupal para Tutorías."""

from sqlalchemy import text
from sqlalchemy.orm import Session

from itcj2.apps.tutorias.services.alumnos_service import (
    obtener_alumnos_tutor,
)



def obtener_historial_grupal(
    db: Session,
    tutor_user_id: int | None,
    periodo_id: int,
    grupo_id: int | None = None,
    alumnos_autorizados: list[dict] | None = None,
) -> dict:

    """Resume el historial acumulado de alumnos autorizados.

    Se consideran únicamente registros del periodo seleccionado
    y de periodos anteriores.
    """

    
    if alumnos_autorizados is not None:
        alumnos = alumnos_autorizados
    else:
        if tutor_user_id is None:
            raise ValueError(
                "Se requiere un tutor o una lista autorizada de alumnos."
            )

        alumnos = obtener_alumnos_tutor(
            db=db,
            tutor_user_id=tutor_user_id,
            periodo_id=periodo_id,
            grupo_id=grupo_id,
        )


    periodo = db.execute(
        text("""
            SELECT id, start_date
            FROM core_academic_periods
            WHERE id = :periodo_id
        """),
        {"periodo_id": periodo_id},
    ).mappings().one_or_none()

    if periodo is None:
        raise ValueError("Periodo académico inexistente.")

    if not alumnos:
        return {
            "alumnos": [],
            "resumen": {
                "total_alumnos": 0,
                "total_aprobadas": 0,
                "total_reprobadas": 0,
                "total_recursaciones": 0,
                "total_en_curso": 0,
                "alumnos_con_reprobadas": 0,
                "total_materias_pendientes": 0,
                "total_materias_regularizadas": 0,
                "alumnos_con_pendientes": 0,
            },
        }

    ids = sorted({alumno["student_id"] for alumno in alumnos})

    filas = db.execute(
        text("""
            SELECT
                h.student_id,
                h.result,
                h.evaluation_type,
                h.grade,
                h.subject_code,
                h.subject_name,
                h.period_id
            FROM tutorias_historial_academico h
            JOIN core_academic_periods p
                ON p.id = h.period_id
            WHERE h.student_id = ANY(:student_ids)
              AND p.start_date <= :fecha_periodo
        """),
        {
            "student_ids": ids,
            "fecha_periodo": periodo["start_date"],
        },
    ).mappings().all()

    indicadores = {
        student_id: {
            "aprobadas": 0,
            "reprobadas": 0,
            "recursaciones": 0,
            "en_curso": 0,
        }
        for student_id in ids
    }

    registros_por_alumno = {
        student_id: [] for student_id in ids
    }

    for fila in filas:
        registros_por_alumno[fila["student_id"]].append(
            dict(fila)
        )
        datos = indicadores[fila["student_id"]]

        if fila["result"] == "APROBADA":
            datos["aprobadas"] += 1

        elif fila["result"] == "REPROBADA":
            datos["reprobadas"] += 1

        elif (
            fila["result"] is None
            and fila["grade"] is None
            and fila["period_id"] == periodo_id
        ):
            datos["en_curso"] += 1

        if fila["evaluation_type"] == "RECURSACION":
            datos["recursaciones"] += 1

    resultado = []

    for alumno in alumnos:
        student_id = alumno["student_id"]
        datos = indicadores[student_id]

        estado_materias = calcular_estado_materias(
            registros_por_alumno[student_id]
        )

        datos.update(estado_materias)

        if datos["materias_pendientes"] >= 3:
            seguimiento = "Prioritario"
        elif datos["materias_pendientes"] >= 1:
            seguimiento = "Atención"
        else:
            seguimiento = "Regular"

        resultado.append({
            **alumno,
            **datos,
            "seguimiento": seguimiento,
        })

    resumen = {
        "total_materias_pendientes": sum(
            indicadores[i]["materias_pendientes"] for i in ids
        ),
        "total_materias_regularizadas": sum(
            indicadores[i]["materias_regularizadas"] for i in ids
        ),
        "alumnos_con_pendientes": sum(
            indicadores[i]["materias_pendientes"] > 0
            for i in ids
        ),
        "total_alumnos": len(ids),
        "total_aprobadas": sum(
            indicadores[i]["aprobadas"] for i in ids
        ),
        "total_reprobadas": sum(
            indicadores[i]["reprobadas"] for i in ids
        ),
        "total_recursaciones": sum(
            indicadores[i]["recursaciones"] for i in ids
        ),
        "total_en_curso": sum(
            indicadores[i]["en_curso"] for i in ids
        ),
        "alumnos_con_reprobadas": sum(
            indicadores[i]["reprobadas"] > 0 for i in ids
        ),
    }

    return {
        "alumnos": resultado,
        "resumen": resumen,
    }


def calcular_estado_materias(registros: list[dict]) -> dict:
    """Calcula materias pendientes y regularizadas por alumno.

    Una materia se identifica por su clave oficial cuando existe;
    de lo contrario, por su nombre normalizado.
    """

    import unicodedata

    def normalizar_nombre(nombre: str) -> str:
        nombre = unicodedata.normalize(
            "NFKD", nombre.strip().casefold()
        )
        return " ".join(
            "".join(
                caracter
                for caracter in nombre
                if not unicodedata.combining(caracter)
            ).split()
        )

    materias = {}

    for registro in registros:
        clave = (registro.get("subject_code") or "").strip()
        nombre = registro.get("subject_name") or ""

        identificador = (
            ("codigo", clave.upper())
            if clave
            else ("nombre", normalizar_nombre(nombre))
        )

        if not identificador[1]:
            continue

        if identificador not in materias:
            materias[identificador] = {
                "nombre": nombre,
                "aprobada": False,
                "reprobada": False,
            }

        resultado = (registro.get("result") or "").upper()

        if resultado == "APROBADA":
            materias[identificador]["aprobada"] = True

        elif resultado == "REPROBADA":
            materias[identificador]["reprobada"] = True

    pendientes = []
    regularizadas = []

    for materia in materias.values():
        if materia["reprobada"] and materia["aprobada"]:
            regularizadas.append(materia["nombre"])

        elif materia["reprobada"] and not materia["aprobada"]:
            pendientes.append(materia["nombre"])

    return {
        "materias_pendientes": len(pendientes),
        "materias_regularizadas": len(regularizadas),
        "detalle_pendientes": sorted(pendientes),
        "detalle_regularizadas": sorted(regularizadas),
    }
