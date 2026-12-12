from sqlalchemy import text
from sqlalchemy.orm import Session


def obtener_grupos_tutor(
    db: Session,
    tutor_user_id: int,
    periodo_id: int | None = None,
):
    """Consulta grupos asignados a un tutor, incluidos los historicos."""

    sql = text("""
        SELECT
            g.id AS group_id,
            g.code AS group_code,
            g.name AS group_name,
            p.id AS period_id,
            p.name AS period_name,
            COUNT(DISTINCT ag.student_id) AS students,
            CASE
                WHEN BOOL_OR(a.ended_at IS NULL)
                THEN 'Vigente'
                ELSE 'Historico'
            END AS status
        FROM tutorias_grupos g
        JOIN tutorias_asignaciones a
            ON a.group_id = g.id
        JOIN core_academic_periods p
            ON p.id = g.period_id
        LEFT JOIN tutorias_alumnos_grupo ag
            ON ag.group_id = g.id
            AND ag.period_id = g.period_id
        WHERE a.tutor_user_id = :tutor_id
          AND (
              :periodo_id IS NULL
              OR g.period_id = :periodo_id
          )
        GROUP BY
            g.id, g.code, g.name,
            p.id, p.name, p.start_date
        ORDER BY
            p.start_date DESC,
            g.code ASC
    """)

    filas = db.execute(
        sql,
        {
            "tutor_id": tutor_user_id,
            "periodo_id": periodo_id,
        },
    ).mappings().all()

    return [dict(fila) for fila in filas]


def obtener_alumnos_grupo(
    db: Session,
    tutor_user_id: int,
    grupo_id: int,
):
    """Obtiene alumnos solo si el grupo pertenece al tutor."""

    autorizado = db.execute(
        text("""
            SELECT EXISTS (
                SELECT 1
                FROM tutorias_asignaciones
                WHERE group_id = :grupo_id
                  AND tutor_user_id = :tutor_id
            )
        """),
        {
            "grupo_id": grupo_id,
            "tutor_id": tutor_user_id,
        },
    ).scalar_one()

    if not autorizado:
        raise ValueError("Grupo no autorizado.")

    filas = db.execute(
        text("""
            SELECT
                u.id AS student_id,
                u.control_number,
                u.first_name,
                u.last_name,
                u.middle_name,
                ag.status,
                ag.period_id
            FROM tutorias_alumnos_grupo ag
            JOIN tutorias_grupos g
                ON g.id = ag.group_id
                AND g.period_id = ag.period_id
            JOIN core_users u
                ON u.id = ag.student_id
            WHERE ag.group_id = :grupo_id
            ORDER BY
                u.last_name,
                u.first_name,
                u.middle_name
        """),
        {"grupo_id": grupo_id},
    ).mappings().all()

    return [dict(fila) for fila in filas]


def obtener_grupos_coordinador(
    db: Session,
    coordinator_user_id: int,
    periodo_id: int | None = None,
) -> list[dict]:
    """Consulta grupos de los programas asignados al coordinador."""

    filas = db.execute(
        text("""
            SELECT
                g.id AS group_id,
                g.code AS group_code,
                g.name AS group_name,
                p.id AS period_id,
                p.name AS period_name,
                COUNT(DISTINCT ag.student_id) AS students,
                CASE
                    WHEN BOOL_OR(a.ended_at IS NULL)
                    THEN 'Vigente'
                    ELSE 'Historico'
                END AS status
            FROM tutorias_grupos g
            JOIN core_academic_periods p
                ON p.id = g.period_id
            LEFT JOIN tutorias_alumnos_grupo ag
                ON ag.group_id = g.id
                AND ag.period_id = g.period_id
            LEFT JOIN tutorias_asignaciones a
                ON a.group_id = g.id
            WHERE EXISTS (
                SELECT 1
                FROM core_coordinators c
                JOIN core_program_coordinator pc
                    ON pc.coordinator_id = c.id
                WHERE c.user_id = :coordinator_user_id
                  AND pc.program_id = g.program_id
            )
            AND (
                :periodo_id IS NULL
                OR g.period_id = :periodo_id
            )
            GROUP BY
                g.id,
                g.code,
                g.name,
                p.id,
                p.name,
                p.start_date
            ORDER BY
                p.start_date DESC,
                g.code ASC
        """),
        {
            "coordinator_user_id": coordinator_user_id,
            "periodo_id": periodo_id,
        },
    ).mappings().all()

    return [dict(fila) for fila in filas]


def obtener_grupos_institucional(
    db: Session,
    periodo_id: int | None = None,
) -> list[dict]:
    """Consulta los grupos de Tutorias de toda la institucion."""

    filas = db.execute(
        text("""
            SELECT
                g.id AS group_id,
                g.code AS group_code,
                g.name AS group_name,
                p.id AS period_id,
                p.name AS period_name,
                COUNT(DISTINCT ag.student_id) AS students,
                CASE
                    WHEN COUNT(a.group_id) = 0
                    THEN 'Sin asignacion'
                    WHEN BOOL_OR(a.ended_at IS NULL)
                    THEN 'Vigente'
                    ELSE 'Historico'
                END AS status
            FROM tutorias_grupos g
            JOIN core_academic_periods p
                ON p.id = g.period_id
            LEFT JOIN tutorias_alumnos_grupo ag
                ON ag.group_id = g.id
               AND ag.period_id = g.period_id
            LEFT JOIN tutorias_asignaciones a
                ON a.group_id = g.id
            WHERE (
                :periodo_id IS NULL
                OR g.period_id = :periodo_id
            )
            GROUP BY
                g.id,
                g.code,
                g.name,
                p.id,
                p.name,
                p.start_date
            ORDER BY
                p.start_date DESC,
                g.code ASC
        """),
        {"periodo_id": periodo_id},
    ).mappings().all()

    return [dict(fila) for fila in filas]

