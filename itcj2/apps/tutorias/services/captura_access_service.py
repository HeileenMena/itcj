"""Autorizacion de escritura de historial academico en Tutorias."""

from sqlalchemy import text
from sqlalchemy.orm import Session

from itcj2.apps.tutorias.services.access_scope_service import (
    get_tutorias_access_scope,
)
from itcj2.core.services.authz_service import effective_perms


def autorizar_captura_historial(
    db: Session,
    *,
    user_id: int,
    student_id: int,
    periodo_id: int,
    permiso: str,
) -> None:
    """Autoriza una operacion de historial sobre un estudiante.

    El periodo identifica el grupo en el que se autoriza la
    captura. No se confia en roles ni permisos del cliente.
    """

    permisos_permitidos = {
        "tutorias.history.create",
        "tutorias.history.edit",
    }

    if permiso not in permisos_permitidos:
        raise ValueError("Permiso de captura no reconocido.")

    if (
        isinstance(user_id, bool)
        or isinstance(student_id, bool)
        or isinstance(periodo_id, bool)
        or not all(
            isinstance(valor, int) and valor > 0
            for valor in (user_id, student_id, periodo_id)
        )
    ):
        raise ValueError("Identificadores invalidos.")

    alcance = get_tutorias_access_scope(
        db=db,
        user_id=user_id,
    )

    autorizacion = effective_perms(
        db,
        user_id,
        "tutorias",
        include_positions=True,
    )

    if permiso not in set(autorizacion["effective"]):
        raise PermissionError(
            "Sin permiso para modificar historial academico."
        )

    if alcance.scope == "tutor":
        autorizado = db.execute(
            text("""
                SELECT EXISTS (
                    SELECT 1
                    FROM tutorias_alumnos_grupo ag
                    JOIN tutorias_grupos g
                        ON g.id = ag.group_id
                       AND g.period_id = ag.period_id
                    JOIN tutorias_asignaciones a
                        ON a.group_id = g.id
                    WHERE ag.student_id = :student_id
                      AND ag.period_id = :periodo_id
                      AND a.tutor_user_id = :user_id
                      AND a.ended_at IS NULL
                )
            """),
            {
                "student_id": student_id,
                "periodo_id": periodo_id,
                "user_id": user_id,
            },
        ).scalar_one()

    elif alcance.scope == "coordinator":
        autorizado = db.execute(
            text("""
                SELECT EXISTS (
                    SELECT 1
                    FROM tutorias_alumnos_grupo ag
                    JOIN tutorias_grupos g
                        ON g.id = ag.group_id
                       AND g.period_id = ag.period_id
                    JOIN core_student_profile sp
                        ON sp.user_id = ag.student_id
                    WHERE ag.student_id = :student_id
                      AND ag.period_id = :periodo_id
                      AND sp.program_id = g.program_id
                      AND sp.program_id = ANY(:program_ids)
                )
            """),
            {
                "student_id": student_id,
                "periodo_id": periodo_id,
                "program_ids": list(alcance.program_ids),
            },
        ).scalar_one()

    else:
        raise PermissionError(
            "El alcance institucional no permite captura."
        )

    if not autorizado:
        raise PermissionError(
            "El estudiante no pertenece al alcance autorizado."
        )
