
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

    from itcj2.apps.tutorias.services.access_scope_service import (
        get_tutorias_access_scope,
    )
    from itcj2.apps.tutorias.services.alumnos_service import (
        obtener_alumnos_tutor,
        obtener_alumnos_coordinador,
        obtener_alumnos_institucional,
    )
    from itcj2.apps.tutorias.services.grupos_service import (
        obtener_grupos_tutor,
        obtener_grupos_coordinador,
        obtener_grupos_institucional,
    )

    alcance = get_tutorias_access_scope(
        db=db,
        user_id=tutor_user_id,
    )

    if alcance.scope == "institutional":
        grupos = obtener_grupos_institucional(
            db=db,
            periodo_id=periodo_id,
        )

    elif alcance.scope == "coordinator":
        grupos = obtener_grupos_coordinador(
            db=db,
            coordinator_user_id=tutor_user_id,
            periodo_id=periodo_id,
        )

    elif alcance.scope == "tutor":
        grupos = obtener_grupos_tutor(
            db=db,
            tutor_user_id=tutor_user_id,
            periodo_id=periodo_id,
        )

    else:
        raise PermissionError("Alcance no autorizado para reportes.")

    if not grupos:
        raise ValueError("Periodo sin grupos autorizados.")

    if grupo_id is not None:
        ids_autorizados = {
            grupo["group_id"] for grupo in grupos
        }

        if grupo_id not in ids_autorizados:
            raise ValueError("Grupo no autorizado.")

    if alcance.scope == "institutional":
        alumnos_autorizados = obtener_alumnos_institucional(
            db=db,
            periodo_id=periodo_id,
            grupo_id=grupo_id,
        )

    elif alcance.scope == "coordinator":
        alumnos_autorizados = obtener_alumnos_coordinador(
            db=db,
            coordinator_user_id=tutor_user_id,
            periodo_id=periodo_id,
            grupo_id=grupo_id,
        )

    elif alcance.scope == "tutor":
        alumnos_autorizados = obtener_alumnos_tutor(
            db=db,
            tutor_user_id=tutor_user_id,
            periodo_id=periodo_id,
            grupo_id=grupo_id,
        )

    else:
        raise PermissionError("Alcance no autorizado para reportes.")

    historial = obtener_historial_grupal(
        db=db,
        tutor_user_id=None,
        periodo_id=periodo_id,
        alumnos_autorizados=alumnos_autorizados,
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
