"""Consolidacion institucional historica de Tutorias."""

from sqlalchemy import text
from itcj2.core.services.authz_service import effective_perms
from sqlalchemy.orm import Session

from itcj2.apps.tutorias.services.access_scope_service import (
    get_tutorias_access_scope,
)
from itcj2.apps.tutorias.services.alumnos_service import (
    obtener_alumnos_institucional,
)
from itcj2.apps.tutorias.services.historial_service import (
    obtener_historial_grupal,
)


def obtener_consolidado_institucional(
    db: Session,
    periodo_id: int,
    solicitante_user_id: int,
) -> dict:
    """Consolida alumnos y asignaciones historicas de un periodo."""

    # Exigir el permiso institucional sin permisos por posiciones.
    permisos = effective_perms(
        db,
        solicitante_user_id,
        "tutorias",
        include_positions=False,
    )["effective"]

    if "tutorias.reports.consolidate" not in permisos:
        raise PermissionError(
            "Sin permiso institucional de consolidacion."
        )

    alcance = get_tutorias_access_scope(
        db=db,
        user_id=solicitante_user_id,
    )

    if alcance.scope != "institutional":
        raise PermissionError(
            "Se requiere alcance institucional para consolidar."
        )

    periodo = db.execute(
        text("""
            SELECT id, name
            FROM core_academic_periods
            WHERE id = :periodo_id
        """),
        {"periodo_id": periodo_id},
    ).mappings().first()

    if periodo is None:
        raise ValueError("Periodo academico inexistente.")

    alumnos_base = obtener_alumnos_institucional(
        db=db,
        periodo_id=periodo_id,
    )

    # Deduplicar antes de calcular indicadores academicos.
    # Cada estudiante pertenece a un solo grupo por periodo.
    alumnos_por_id = {}

    for alumno in alumnos_base:
        student_id = alumno["student_id"]

        if student_id in alumnos_por_id:
            anterior = alumnos_por_id[student_id]

            if anterior.get("group_id") != alumno.get("group_id"):
                raise ValueError(
                    "Estudiante asociado a varios grupos del periodo."
                )

            if anterior != alumno:
                raise ValueError(
                    "Registros institucionales inconsistentes."
                )

        alumnos_por_id[student_id] = alumno

    alumnos_base = list(alumnos_por_id.values())

    historial = obtener_historial_grupal(
        db=db,
        tutor_user_id=None,
        periodo_id=periodo_id,
        alumnos_autorizados=alumnos_base,
    )

    # Validar correspondencia entre alumnos institucionales e historial.
    # Evita incorporar alumnos ajenos u omitir alumnos autorizados.
    historial_por_id = {}

    campos_identidad = (
        "student_id",
        "control_number",
        "first_name",
        "last_name",
        "middle_name",
        "group_id",
        "group_code",
        "group_name",
        "status",
        "period_id",
    )

    for registro in historial["alumnos"]:
        student_id = registro["student_id"]

        if student_id not in alumnos_por_id:
            raise ValueError(
                "Historial contiene estudiante no institucional."
            )

        autorizado = alumnos_por_id[student_id]

        if registro.get("group_id") != autorizado.get("group_id"):
            raise ValueError(
                "Historial contiene grupo institucional inconsistente."
            )

        if any(
            registro.get(campo) != autorizado.get(campo)
            for campo in campos_identidad
        ):
            raise ValueError(
                "Historial contiene datos de identidad inconsistentes."
            )

        if student_id in historial_por_id:
            if historial_por_id[student_id] != registro:
                raise ValueError(
                    "Historial contiene registros duplicados inconsistentes."
                )
        else:
            historial_por_id[student_id] = registro

    if set(historial_por_id) != set(alumnos_por_id):
        raise ValueError(
            "Historial omite estudiantes institucionales."
        )

    historial["alumnos"] = list(historial_por_id.values())

    asignaciones = db.execute(
        text("""
            SELECT
                a.id AS assignment_id,
                a.tutor_user_id,
                a.assigned_at,
                a.ended_at,
                g.id AS group_id,
                g.code AS group_code,
                g.name AS group_name
            FROM tutorias_asignaciones a
            JOIN tutorias_grupos g
                ON g.id = a.group_id
            WHERE g.period_id = :periodo_id
            ORDER BY
                g.id,
                a.assigned_at,
                a.id
        """),
        {"periodo_id": periodo_id},
    ).mappings().all()

    tutores = {}
    ultimo_tutor_por_grupo = {}
    alumnos_ids_por_grupo = {}

    for alumno in alumnos_base:
        alumnos_ids_por_grupo.setdefault(
            alumno["group_id"],
            set(),
        ).add(alumno["student_id"])

    for asignacion in asignaciones:
        tutor_id = asignacion["tutor_user_id"]
        grupo_id = asignacion["group_id"]

        # El orden SQL deja al ultimo tutor al final.
        ultimo_tutor_por_grupo[grupo_id] = tutor_id

        if tutor_id not in tutores:
            tutores[tutor_id] = {
                "tutor_user_id": tutor_id,
                "grupos": {},
                "alumnos_ids": set(),
            }

        tutores[tutor_id]["grupos"][grupo_id] = {
            "group_id": grupo_id,
            "group_code": asignacion["group_code"],
            "group_name": asignacion["group_name"],
        }

        # Representa alumnos del grupo asociado,
        # no atenciones individuales verificadas.
        tutores[tutor_id]["alumnos_ids"].update(
            alumnos_ids_por_grupo.get(grupo_id, set())
        )

    alumnos_unicos = {}

    for alumno in historial["alumnos"]:
        student_id = alumno["student_id"]
        group_id = alumno.get("group_id")

        nombre_completo = " ".join(
            str(parte).strip()
            for parte in (
                alumno.get("last_name"),
                alumno.get("middle_name"),
                alumno.get("first_name"),
            )
            if parte
        )

        alumnos_unicos[student_id] = {
            "student_id": student_id,
            "numero_control": alumno.get("control_number"),
            "nombre_completo": nombre_completo,
            "grupo": alumno.get("group_code"),
            "group_id": group_id,
            "tutor_user_id": ultimo_tutor_por_grupo.get(group_id),
            "estado_inscripcion": alumno.get("status"),
            "aprobadas": alumno["aprobadas"],
            "reprobadas": alumno["reprobadas"],
            "recursaciones": alumno["recursaciones"],
            "materias_pendientes": alumno["materias_pendientes"],
            "materias_regularizadas": alumno["materias_regularizadas"],
            "materias_en_curso": alumno["en_curso"],
            "seguimiento": alumno["seguimiento"],
            "detalle_pendientes": alumno["detalle_pendientes"],
            "detalle_regularizadas": alumno["detalle_regularizadas"],
        }

    alumnos = sorted(
        alumnos_unicos.values(),
        key=lambda alumno: (
            alumno.get("numero_control") or "",
            alumno["student_id"],
        ),
    )

    resumen = {
        **historial["resumen"],
        "total_alumnos": len(alumnos),
        "alumnos_inscritos": sum(
            alumno["estado_inscripcion"] == "ENROLLED"
            for alumno in alumnos
        ),
        "alumnos_regulares": sum(
            alumno["seguimiento"] == "Regular"
            for alumno in alumnos
        ),
        "alumnos_atencion": sum(
            alumno["seguimiento"] == "Atención"
            for alumno in alumnos
        ),
        "alumnos_prioritarios": sum(
            alumno["seguimiento"] == "Prioritario"
            for alumno in alumnos
        ),
    }

    detalle_tutores = []

    for tutor_id in sorted(tutores):
        tutor = tutores[tutor_id]
        grupos = [
            tutor["grupos"][grupo_id]
            for grupo_id in sorted(tutor["grupos"])
        ]

        detalle_tutores.append({
            "tutor_user_id": tutor_id,
            "grupos": grupos,
            "total_grupos": len(grupos),
            "total_alumnos": len(tutor["alumnos_ids"]),
        })

    return {
        "periodo_id": periodo_id,
        "periodo_nombre": periodo["name"],
        "resumen": resumen,
        "tutores": detalle_tutores,
        "alumnos": alumnos,
    }
