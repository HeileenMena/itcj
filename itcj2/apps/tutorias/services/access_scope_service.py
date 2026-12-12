
from dataclasses import dataclass
from typing import Literal

from sqlalchemy import text
from sqlalchemy.orm import Session

from itcj2.core.services.authz_service import effective_perms


ScopeType = Literal[
    "tutor",
    "coordinator",
    "institutional",
]


@dataclass(frozen=True)
class TutoriasAccessScope:
    scope: ScopeType
    user_id: int
    program_ids: tuple[int, ...] = ()


def get_tutorias_access_scope(
    db: Session,
    user_id: int,
) -> TutoriasAccessScope:
    """Determina el alcance academico autorizado del usuario."""

    activo = db.execute(
        text("""
            SELECT is_active
            FROM core_users
            WHERE id = :user_id
        """),
        {"user_id": user_id},
    ).scalar_one_or_none()

    if activo is not True:
        raise PermissionError("Usuario inactivo o inexistente.")

    autorizacion = effective_perms(
        db,
        user_id,
        "tutorias",
        include_positions=True,
    )

    permisos = set(autorizacion["effective"])
    roles = set(autorizacion["roles"])

    if "tutorias.dashboard.view" not in permisos:
        raise PermissionError(
            "El usuario no tiene acceso al dashboard."
        )

    # Alcance institucional: requiere rol administrativo
    # y permiso efectivo de consolidacion.
    if (
        "admin" in roles
        and "tutorias.reports.consolidate" in permisos
    ):
        return TutoriasAccessScope(
            scope="institutional",
            user_id=user_id,
        )

    # Alcance por carrera: requiere permiso de consulta
    # y una relacion academica con programas.
    if (
        "tutorias.groups.view" in permisos
        and "tutorias.students.view" in permisos
    ):
        programas = db.execute(
            text("""
                SELECT DISTINCT pc.program_id
                FROM core_coordinators c
                JOIN core_program_coordinator pc
                    ON pc.coordinator_id = c.id
                WHERE c.user_id = :user_id
                ORDER BY pc.program_id
            """),
            {"user_id": user_id},
        ).scalars().all()

        if programas:
            return TutoriasAccessScope(
                scope="coordinator",
                user_id=user_id,
                program_ids=tuple(programas),
            )

    # Alcance de tutor: requiere permiso de grupos
    # y asignaciones registradas.
    if "tutorias.groups.view" in permisos:
        tiene_asignaciones = db.execute(
            text("""
                SELECT EXISTS (
                    SELECT 1
                    FROM tutorias_asignaciones
                    WHERE tutor_user_id = :user_id
                )
            """),
            {"user_id": user_id},
        ).scalar()

        if tiene_asignaciones:
            return TutoriasAccessScope(
                scope="tutor",
                user_id=user_id,
            )

    raise PermissionError(
        "El usuario no tiene un alcance academico autorizado."
    )
