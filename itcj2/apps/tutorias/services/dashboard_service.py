
from sqlalchemy import text
from sqlalchemy.orm import Session

from itcj2.apps.tutorias.schemas.dashboard import (
    AcademicPeriodOption,
    DashboardResponse,
    DashboardSummary,
)


def get_dashboard_data(
    db: Session,
    tutor_user_id: int,
    period_id: int | str | None = None,
) -> DashboardResponse:
    """Construye el dashboard con los grupos asignados al tutor."""

    if tutor_user_id is None:
        raise ValueError("Se requiere un tutor autenticado.")

    # Periodos en los que el tutor tiene asignaciones,
    # incluidas las asignaciones historicas.
    periodos = db.execute(
        text("""
            SELECT DISTINCT
                p.id,
                p.code,
                p.name,
                p.start_date
            FROM core_academic_periods p
            JOIN tutorias_grupos g
                ON g.period_id = p.id
            JOIN tutorias_asignaciones a
                ON a.group_id = g.id
            WHERE a.tutor_user_id = :tutor_id
            ORDER BY p.start_date DESC, p.id DESC
        """),
        {"tutor_id": tutor_user_id},
    ).mappings().all()

    opciones = [
        AcademicPeriodOption(
            id=p["id"],
            name=p["name"],
        )
        for p in periodos
    ]

    if not periodos:
        return DashboardResponse(
            database_connected=True,
            data_configured=True,
            academic_periods=[],
            summary=DashboardSummary(
                groups=0,
                students=0,
                pending_reports=None,
                periods=0,
            ),
            academic_summary=[],
            recent_activity=[],
        )

    if period_id is None:
        seleccionado = periodos[0]
    else:
        seleccionado = next(
            (p for p in periodos if str(p["id"]) == str(period_id)),
            None,
        )

        if seleccionado is None:
            raise ValueError(
                "El periodo solicitado no pertenece al tutor."
            )

    selected_id = seleccionado["id"]

    # Conteos de grupos y alumnos unicos del tutor
    # dentro del periodo seleccionado.
    resumen = db.execute(
        text("""
            SELECT
                COUNT(DISTINCT g.id) AS groups,
                COUNT(DISTINCT ag.student_id) AS students
            FROM tutorias_grupos g
            JOIN tutorias_asignaciones a
                ON a.group_id = g.id
            LEFT JOIN tutorias_alumnos_grupo ag
                ON ag.group_id = g.id
                AND ag.period_id = g.period_id
            WHERE a.tutor_user_id = :tutor_id
              AND g.period_id = :period_id
        """),
        {
            "tutor_id": tutor_user_id,
            "period_id": selected_id,
        },
    ).mappings().one()

    # Resumen por grupo para las tarjetas y graficas.
    grupos = db.execute(
        text("""
            SELECT
                g.id,
                g.code,
                g.name,
                COUNT(DISTINCT ag.student_id) AS students,
                BOOL_OR(a.ended_at IS NULL) AS vigente
            FROM tutorias_grupos g
            JOIN tutorias_asignaciones a
                ON a.group_id = g.id
            LEFT JOIN tutorias_alumnos_grupo ag
                ON ag.group_id = g.id
                AND ag.period_id = g.period_id
            WHERE a.tutor_user_id = :tutor_id
              AND g.period_id = :period_id
            GROUP BY g.id, g.code, g.name
            ORDER BY g.code
        """),
        {
            "tutor_id": tutor_user_id,
            "period_id": selected_id,
        },
    ).mappings().all()

    return DashboardResponse(
        database_connected=True,
        data_configured=True,
        selected_period_id=selected_id,
        selected_period_name=seleccionado["name"],
        academic_periods=opciones,
        summary=DashboardSummary(
            groups=resumen["groups"],
            students=resumen["students"],
            pending_reports=None,
            periods=len(periodos),
        ),
        academic_summary=[
            {
                "group_id": grupo["id"],
                "group_code": grupo["code"],
                "group_name": grupo["name"],
                "students": grupo["students"],
                "status": (
                    "Vigente" if grupo["vigente"] else "Historico"
                ),
            }
            for grupo in grupos
        ],
        recent_activity=[],
    )

def get_admin_dashboard_data(
    db: Session,
    period_id: int | str | None = None,
) -> DashboardResponse:
    """Dashboard institucional de Tutorias."""

    periodos = db.execute(
        text("""
            SELECT DISTINCT
                p.id,
                p.name,
                p.start_date
            FROM core_academic_periods p
            JOIN tutorias_grupos g
                ON g.period_id = p.id
            ORDER BY p.start_date DESC, p.id DESC
        """)
    ).mappings().all()

    opciones = [
        AcademicPeriodOption(id=p["id"], name=p["name"])
        for p in periodos
    ]

    if not periodos:
        return DashboardResponse(
            database_connected=True,
            data_configured=True,
            academic_periods=[],
            summary=DashboardSummary(
                groups=0,
                students=0,
                pending_reports=None,
                periods=0,
            ),
            academic_summary=[],
            recent_activity=[],
        )

    if period_id is None:
        seleccionado = periodos[0]
    else:
        seleccionado = next(
            (p for p in periodos if str(p["id"]) == str(period_id)),
            None,
        )
        if seleccionado is None:
            raise ValueError("Periodo academico no disponible.")

    selected_id = seleccionado["id"]

    resumen = db.execute(
        text("""
            SELECT
                COUNT(DISTINCT g.id) AS groups,
                COUNT(DISTINCT ag.student_id) AS students
            FROM tutorias_grupos g
            LEFT JOIN tutorias_alumnos_grupo ag
                ON ag.group_id = g.id
                AND ag.period_id = g.period_id
            WHERE g.period_id = :period_id
        """),
        {"period_id": selected_id},
    ).mappings().one()

    grupos = db.execute(
        text("""
            SELECT
                g.id,
                g.code,
                g.name,
                COUNT(DISTINCT ag.student_id) AS students,
                CASE
                    WHEN g.status = 'ACTIVE'
                    THEN 'Vigente'
                    ELSE 'Historico'
                END AS status
            FROM tutorias_grupos g
            LEFT JOIN tutorias_alumnos_grupo ag
                ON ag.group_id = g.id
                AND ag.period_id = g.period_id
            WHERE g.period_id = :period_id
            GROUP BY g.id, g.code, g.name, g.status
            ORDER BY g.code, g.id
        """),
        {"period_id": selected_id},
    ).mappings().all()

    return DashboardResponse(
        database_connected=True,
        data_configured=True,
        selected_period_id=selected_id,
        selected_period_name=seleccionado["name"],
        academic_periods=opciones,
        summary=DashboardSummary(
            groups=resumen["groups"],
            students=resumen["students"],
            pending_reports=None,
            periods=len(periodos),
        ),
        academic_summary=[
            {
                "group_id": grupo["id"],
                "group_code": grupo["code"],
                "group_name": grupo["name"],
                "students": grupo["students"],
                "status": grupo["status"],
            }
            for grupo in grupos
        ],
        recent_activity=[],
    )


def get_coordinator_dashboard_data(
    db: Session,
    coordinator_user_id: int,
    period_id: int | str | None = None,
) -> DashboardResponse:
    """Dashboard limitado a las carreras asignadas al coordinador."""

    if coordinator_user_id is None:
        raise ValueError("Se requiere un coordinador autenticado.")

    # Identificar los programas académicos del coordinador.
    programas = db.execute(
        text("""
            SELECT DISTINCT pc.program_id
            FROM core_coordinators c
            JOIN core_program_coordinator pc
                ON pc.coordinator_id = c.id
            WHERE c.user_id = :user_id
        """),
        {"user_id": coordinator_user_id},
    ).scalars().all()

    if not programas:
        raise ValueError(
            "El usuario no tiene carreras asignadas."
        )

    # Mostrar únicamente los periodos con grupos
    # pertenecientes a las carreras del coordinador.
    periodos = db.execute(
        text("""
            SELECT DISTINCT
                p.id,
                p.name,
                p.start_date
            FROM core_academic_periods p
            JOIN tutorias_grupos g
                ON g.period_id = p.id
            WHERE g.program_id IN :program_ids
            ORDER BY p.start_date DESC, p.id DESC
        """).bindparams(
            __import__("sqlalchemy").bindparam(
                "program_ids", expanding=True
            )
        ),
        {"program_ids": programas},
    ).mappings().all()

    opciones = [
        AcademicPeriodOption(id=p["id"], name=p["name"])
        for p in periodos
    ]

    if not periodos:
        return DashboardResponse(
            database_connected=True,
            data_configured=True,
            academic_periods=[],
            summary=DashboardSummary(
                groups=0,
                students=0,
                pending_reports=None,
                periods=0,
            ),
            academic_summary=[],
            recent_activity=[],
        )

    if period_id is None:
        seleccionado = periodos[0]
    else:
        seleccionado = next(
            (
                p for p in periodos
                if str(p["id"]) == str(period_id)
            ),
            None,
        )

        if seleccionado is None:
            raise ValueError(
                "El periodo no pertenece a las carreras asignadas."
            )

    selected_id = seleccionado["id"]

    resumen = db.execute(
        text("""
            SELECT
                COUNT(DISTINCT g.id) AS groups,
                COUNT(DISTINCT ag.student_id) AS students
            FROM tutorias_grupos g
            LEFT JOIN tutorias_alumnos_grupo ag
                ON ag.group_id = g.id
                AND ag.period_id = g.period_id
            WHERE g.period_id = :period_id
              AND g.program_id IN :program_ids
        """).bindparams(
            __import__("sqlalchemy").bindparam(
                "program_ids", expanding=True
            )
        ),
        {
            "period_id": selected_id,
            "program_ids": programas,
        },
    ).mappings().one()

    grupos = db.execute(
        text("""
            SELECT
                g.id,
                g.code,
                g.name,
                COUNT(DISTINCT ag.student_id) AS students,
                CASE
                    WHEN g.status = 'ACTIVE'
                    THEN 'Vigente'
                    ELSE 'Historico'
                END AS status
            FROM tutorias_grupos g
            LEFT JOIN tutorias_alumnos_grupo ag
                ON ag.group_id = g.id
                AND ag.period_id = g.period_id
            WHERE g.period_id = :period_id
              AND g.program_id IN :program_ids
            GROUP BY g.id, g.code, g.name, g.status
            ORDER BY g.code, g.id
        """).bindparams(
            __import__("sqlalchemy").bindparam(
                "program_ids", expanding=True
            )
        ),
        {
            "period_id": selected_id,
            "program_ids": programas,
        },
    ).mappings().all()

    return DashboardResponse(
        database_connected=True,
        data_configured=True,
        selected_period_id=selected_id,
        selected_period_name=seleccionado["name"],
        academic_periods=opciones,
        summary=DashboardSummary(
            groups=resumen["groups"],
            students=resumen["students"],
            pending_reports=None,
            periods=len(periodos),
        ),
        academic_summary=[
            {
                "group_id": grupo["id"],
                "group_code": grupo["code"],
                "group_name": grupo["name"],
                "students": grupo["students"],
                "status": grupo["status"],
            }
            for grupo in grupos
        ],
        recent_activity=[],
    )
