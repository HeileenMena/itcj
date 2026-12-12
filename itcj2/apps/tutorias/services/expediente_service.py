"""Consultas del expediente academico individual."""

from sqlalchemy import text
from sqlalchemy.orm import Session


def obtener_expediente_alumno(
    db: Session,
    tutor_user_id: int,
    alumno_id: int,
) -> dict:
    """Consulta el expediente de un alumno autorizado."""

    alumno = db.execute(
        text("""
            SELECT
                u.id AS student_id,
                u.control_number,
                u.first_name,
                u.last_name,
                u.middle_name
            FROM core_users u
            WHERE u.id = :alumno_id
              AND EXISTS (
                  SELECT 1
                  FROM tutorias_alumnos_grupo ag
                  JOIN tutorias_asignaciones a
                    ON a.group_id = ag.group_id
                  JOIN tutorias_grupos g
                    ON g.id = ag.group_id
                   AND g.period_id = ag.period_id
                  WHERE ag.student_id = u.id
                    AND a.tutor_user_id = :tutor_id
              )
        """),
        {
            "alumno_id": alumno_id,
            "tutor_id": tutor_user_id,
        },
    ).mappings().one_or_none()

    if alumno is None:
        raise ValueError("Alumno no autorizado o inexistente.")

    grupos = db.execute(
        text("""
            SELECT DISTINCT
                g.id AS group_id,
                g.code AS group_code,
                g.name AS group_name,
                p.id AS period_id,
                p.name AS period_name,
                p.start_date,
                ag.status
            FROM tutorias_alumnos_grupo ag
            JOIN tutorias_grupos g
              ON g.id = ag.group_id
             AND g.period_id = ag.period_id
            JOIN tutorias_asignaciones a
              ON a.group_id = g.id
            JOIN core_academic_periods p
              ON p.id = ag.period_id
            WHERE ag.student_id = :alumno_id
              AND a.tutor_user_id = :tutor_id
            ORDER BY p.start_date DESC, g.code
        """),
        {
            "alumno_id": alumno_id,
            "tutor_id": tutor_user_id,
        },
    ).mappings().all()

    historial = db.execute(
        text("""
            SELECT
                h.id,
                h.period_id,
                p.name AS period_name,
                p.start_date,
                h.subject_code,
                h.subject_name,
                h.grade,
                h.result,
                h.evaluation_type,
                h.attempt_number,
                h.source,
                h.notes
            FROM tutorias_historial_academico h
            JOIN core_academic_periods p
              ON p.id = h.period_id
            WHERE h.student_id = :alumno_id
            ORDER BY
                p.start_date DESC,
                h.subject_name,
                h.attempt_number
        """),
        {"alumno_id": alumno_id},
    ).mappings().all()

    registros = [
        {
            **dict(fila),
            "grade": (
                float(fila["grade"])
                if fila["grade"] is not None
                else None
            ),
        }
        for fila in historial
    ]

    return {
        "alumno": dict(alumno),
        "grupos": [dict(fila) for fila in grupos],
        "historial": registros,
        "total_registros": len(registros),
        "total_aprobadas": sum(
            r["result"] == "APROBADA" for r in registros
        ),
        "total_reprobadas": sum(
            r["result"] == "REPROBADA" for r in registros
        ),
        "total_recursaciones": sum(
            r["evaluation_type"] == "RECURSACION"
            for r in registros
        ),
    }


def obtener_expediente_coordinador(
    db: Session,
    coordinator_user_id: int,
    alumno_id: int,
) -> dict:
    """Consulta el expediente de un alumno de una carrera autorizada."""

    
    alumno = db.execute(
        text("""
            SELECT
                u.id AS student_id,
                u.control_number,
                u.first_name,
                u.last_name,
                u.middle_name
            FROM core_users u
            JOIN core_student_profile sp
              ON sp.user_id = u.id
            WHERE u.id = :alumno_id
              AND sp.program_id IS NOT NULL
              AND EXISTS (
                  SELECT 1
                  FROM core_coordinators c
                  JOIN core_program_coordinator pc
                    ON pc.coordinator_id = c.id
                  WHERE c.user_id = :coordinator_user_id
                    AND pc.program_id = sp.program_id
              )
        """),
        {
            "alumno_id": alumno_id,
            "coordinator_user_id": coordinator_user_id,
        },
    ).mappings().one_or_none()

    if alumno is None:
        raise ValueError(
            "Alumno no autorizado o inexistente."
        )

    grupos = db.execute(
        text("""
            SELECT DISTINCT
                g.id AS group_id,
                g.code AS group_code,
                g.name AS group_name,
                p.id AS period_id,
                p.name AS period_name,
                p.start_date,
                ag.status
            FROM tutorias_alumnos_grupo ag
            JOIN tutorias_grupos g
              ON g.id = ag.group_id
             AND g.period_id = ag.period_id
            JOIN core_academic_periods p
              ON p.id = ag.period_id
            WHERE ag.student_id = :alumno_id
              AND EXISTS (
                  SELECT 1
                  FROM core_coordinators c
                  JOIN core_program_coordinator pc
                    ON pc.coordinator_id = c.id
                  WHERE c.user_id = :coordinator_user_id
                    AND pc.program_id = g.program_id
              )
            ORDER BY p.start_date DESC, g.code
        """),
        {
            "alumno_id": alumno_id,
            "coordinator_user_id": coordinator_user_id,
        },
    ).mappings().all()

    historial = db.execute(
        text("""
            SELECT
                h.id,
                h.period_id,
                p.name AS period_name,
                p.start_date,
                h.subject_code,
                h.subject_name,
                h.grade,
                h.result,
                h.evaluation_type,
                h.attempt_number,
                h.source,
                h.notes
            FROM tutorias_historial_academico h
            JOIN core_academic_periods p
              ON p.id = h.period_id
            WHERE h.student_id = :alumno_id
            ORDER BY
                p.start_date DESC,
                h.subject_name,
                h.attempt_number
        """),
        {"alumno_id": alumno_id},
    ).mappings().all()

    registros = [
        {
            **dict(fila),
            "grade": (
                float(fila["grade"])
                if fila["grade"] is not None
                else None
            ),
        }
        for fila in historial
    ]

    return {
        "alumno": dict(alumno),
        "grupos": [dict(fila) for fila in grupos],
        "historial": registros,
        "total_registros": len(registros),
        "total_aprobadas": sum(
            r["result"] == "APROBADA" for r in registros
        ),
        "total_reprobadas": sum(
            r["result"] == "REPROBADA" for r in registros
        ),
        "total_recursaciones": sum(
            r["evaluation_type"] == "RECURSACION"
            for r in registros
        ),
    }


def obtener_expediente_institucional(
    db: Session,
    alumno_id: int,
) -> dict:
    """Consulta el expediente de un alumno registrado en Tutorias.

    IMPORTANTE: el llamador debe verificar previamente
    que el usuario tenga alcance institucional.
    """

    alumno = db.execute(
        text("""
            SELECT
                u.id AS student_id,
                u.control_number,
                u.first_name,
                u.last_name,
                u.middle_name
            FROM core_users u
            WHERE u.id = :alumno_id
              AND EXISTS (
                  SELECT 1
                  FROM tutorias_alumnos_grupo ag
                  WHERE ag.student_id = u.id
              )
        """),
        {"alumno_id": alumno_id},
    ).mappings().one_or_none()

    if alumno is None:
        raise ValueError(
            "Alumno inexistente o sin registro en Tutorias."
        )

    grupos = db.execute(
        text("""
            SELECT DISTINCT
                g.id AS group_id,
                g.code AS group_code,
                g.name AS group_name,
                p.id AS period_id,
                p.name AS period_name,
                p.start_date,
                ag.status
            FROM tutorias_alumnos_grupo ag
            JOIN tutorias_grupos g
              ON g.id = ag.group_id
             AND g.period_id = ag.period_id
            JOIN core_academic_periods p
              ON p.id = ag.period_id
            WHERE ag.student_id = :alumno_id
            ORDER BY p.start_date DESC, g.code
        """),
        {"alumno_id": alumno_id},
    ).mappings().all()

    historial = db.execute(
        text("""
            SELECT
                h.id,
                h.period_id,
                p.name AS period_name,
                p.start_date,
                h.subject_code,
                h.subject_name,
                h.grade,
                h.result,
                h.evaluation_type,
                h.attempt_number,
                h.source,
                h.notes
            FROM tutorias_historial_academico h
            JOIN core_academic_periods p
              ON p.id = h.period_id
            WHERE h.student_id = :alumno_id
            ORDER BY
                p.start_date DESC,
                h.subject_name,
                h.attempt_number
        """),
        {"alumno_id": alumno_id},
    ).mappings().all()

    registros = [
        {
            **dict(fila),
            "grade": (
                float(fila["grade"])
                if fila["grade"] is not None
                else None
            ),
        }
        for fila in historial
    ]

    return {
        "alumno": dict(alumno),
        "grupos": [dict(fila) for fila in grupos],
        "historial": registros,
        "total_registros": len(registros),
        "total_aprobadas": sum(
            r["result"] == "APROBADA"
            for r in registros
        ),
        "total_reprobadas": sum(
            r["result"] == "REPROBADA"
            for r in registros
        ),
        "total_recursaciones": sum(
            r["evaluation_type"] == "RECURSACION"
            for r in registros
        ),
    }
