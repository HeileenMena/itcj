"""Consultas de alumnos asignados a un tutor."""

from sqlalchemy import text
from sqlalchemy.orm import Session


def obtener_alumnos_tutor(
    db: Session,
    tutor_user_id: int,
    periodo_id: int,
    grupo_id: int | None = None,
) -> list[dict]:
    """Lista alumnos de grupos autorizados en un periodo."""

    if grupo_id is not None:
        autorizado = db.execute(
            text("""
                SELECT EXISTS (
                    SELECT 1
                    FROM tutorias_grupos g
                    JOIN tutorias_asignaciones a
                        ON a.group_id = g.id
                    WHERE g.id = :grupo_id
                      AND g.period_id = :periodo_id
                      AND a.tutor_user_id = :tutor_id
                )
            """),
            {
                "grupo_id": grupo_id,
                "periodo_id": periodo_id,
                "tutor_id": tutor_user_id,
            },
        ).scalar_one()

        if not autorizado:
            raise ValueError("Grupo no autorizado.")

    filas = db.execute(
        text("""
            SELECT DISTINCT
                u.id AS student_id,
                u.control_number,
                u.first_name,
                u.last_name,
                u.middle_name,
                g.id AS group_id,
                g.code AS group_code,
                g.name AS group_name,
                ag.status,
                ag.period_id
            FROM tutorias_alumnos_grupo ag
            JOIN tutorias_grupos g
                ON g.id = ag.group_id
               AND g.period_id = ag.period_id
            JOIN tutorias_asignaciones a
                ON a.group_id = g.id
            JOIN core_users u
                ON u.id = ag.student_id
            WHERE a.tutor_user_id = :tutor_id
              AND ag.period_id = :periodo_id
              AND (
                  :grupo_id IS NULL
                  OR g.id = :grupo_id
              )
            ORDER BY
                u.last_name,
                u.first_name,
                u.middle_name
        """),
        {
            "tutor_id": tutor_user_id,
            "periodo_id": periodo_id,
            "grupo_id": grupo_id,
        },
    ).mappings().all()

    return [dict(fila) for fila in filas]


def obtener_alumnos_coordinador(
    db: Session,
    coordinator_user_id: int,
    periodo_id: int,
    grupo_id: int | None = None,
) -> list[dict]:
    """Lista alumnos de programas asignados al coordinador."""

    if grupo_id is not None:
        autorizado = db.execute(
            text("""
                SELECT EXISTS (
                    SELECT 1
                    FROM tutorias_grupos g
                    WHERE g.id = :grupo_id
                      AND g.period_id = :periodo_id
                      AND EXISTS (
                          SELECT 1
                          FROM core_coordinators c
                          JOIN core_program_coordinator pc
                            ON pc.coordinator_id = c.id
                          WHERE c.user_id = :coordinator_user_id
                            AND pc.program_id = g.program_id
                      )
                )
            """),
            {
                "grupo_id": grupo_id,
                "periodo_id": periodo_id,
                "coordinator_user_id": coordinator_user_id,
            },
        ).scalar_one()

        if not autorizado:
            raise ValueError("Grupo no autorizado.")

    filas = db.execute(
        text("""
            SELECT DISTINCT
                u.id AS student_id,
                u.control_number,
                u.first_name,
                u.last_name,
                u.middle_name,
                g.id AS group_id,
                g.code AS group_code,
                g.name AS group_name,
                ag.status,
                ag.period_id
            FROM tutorias_alumnos_grupo ag
            JOIN tutorias_grupos g
              ON g.id = ag.group_id
             AND g.period_id = ag.period_id
            
            JOIN core_users u
              ON u.id = ag.student_id
            JOIN core_student_profile sp
              ON sp.user_id = u.id
            WHERE ag.period_id = :periodo_id
              AND sp.program_id = g.program_id

              AND (
                  :grupo_id IS NULL
                  OR g.id = :grupo_id
              )
              AND EXISTS (
                  SELECT 1
                  FROM core_coordinators c
                  JOIN core_program_coordinator pc
                    ON pc.coordinator_id = c.id
                  WHERE c.user_id = :coordinator_user_id
                    AND pc.program_id = g.program_id
              )
            ORDER BY
                u.last_name,
                u.first_name,
                u.middle_name
        """),
        {
            "coordinator_user_id": coordinator_user_id,
            "periodo_id": periodo_id,
            "grupo_id": grupo_id,
        },
    ).mappings().all()

    return [dict(fila) for fila in filas]


def obtener_alumnos_institucional(
    db: Session,
    periodo_id: int,
    grupo_id: int | None = None,
) -> list[dict]:
    """Lista alumnos institucionales de un periodo."""

    if grupo_id is not None:
        existe_grupo = db.execute(
            text("""
                SELECT EXISTS (
                    SELECT 1
                    FROM tutorias_grupos
                    WHERE id = :grupo_id
                      AND period_id = :periodo_id
                )
            """),
            {
                "grupo_id": grupo_id,
                "periodo_id": periodo_id,
            },
        ).scalar_one()

        if not existe_grupo:
            raise ValueError(
                "El grupo no pertenece al periodo seleccionado."
            )

    filas = db.execute(
        text("""
            SELECT DISTINCT
                u.id AS student_id,
                u.control_number,
                u.first_name,
                u.last_name,
                u.middle_name,
                g.id AS group_id,
                g.code AS group_code,
                g.name AS group_name,
                ag.status,
                ag.period_id
            FROM tutorias_alumnos_grupo ag
            JOIN tutorias_grupos g
                ON g.id = ag.group_id
               AND g.period_id = ag.period_id
            
            JOIN core_users u
                ON u.id = ag.student_id
            WHERE ag.period_id = :periodo_id

                AND (
                    :grupo_id IS NULL
                    OR g.id = :grupo_id
                )
            ORDER BY
                u.last_name,
                u.first_name,
                u.middle_name
        """),
        {
            "periodo_id": periodo_id,
            "grupo_id": grupo_id,
        },
    ).mappings().all()

    return [dict(fila) for fila in filas]

