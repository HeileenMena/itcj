
"""Consultas para reportes semestrales de Tutorías."""

from sqlalchemy.orm import Session

from itcj2.apps.tutorias.services.historial_service import (
    obtener_historial_grupal,
)


def obtener_reporte_semestral(
    db: Session,
    tutor_user_id: int,
    periodo_id: int,
    grupo_id: int | None = None,
) -> dict:
    """Obtiene el reporte académico de los alumnos del tutor."""

    historial = obtener_historial_grupal(
        db=db,
        tutor_user_id=tutor_user_id,
        periodo_id=periodo_id,
        grupo_id=grupo_id,
    )

    alumnos = []

    for alumno in historial["alumnos"]:
        nombre_completo = " ".join(
            str(parte).strip()
            for parte in (
                alumno.get("last_name"),
                alumno.get("middle_name"),
                alumno.get("first_name"),
            )
            if parte
        )

        alumnos.append({
            "student_id": alumno["student_id"],
            "numero_control": alumno.get("control_number"),
            "nombre_completo": nombre_completo,
            "grupo": alumno.get("group_code"),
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
        })

    resumen = {
        **historial["resumen"],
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
        "alumnos_inscritos": sum(
            alumno["estado_inscripcion"] == "ENROLLED"
            for alumno in alumnos
        ),
    }

    return {
        "periodo_id": periodo_id,
        "grupo_id": grupo_id,
        "resumen": resumen,
        "alumnos": alumnos,
    }
