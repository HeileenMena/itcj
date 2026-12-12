"""Consulta segura del resultado de una captura manual."""

from sqlalchemy import select
from sqlalchemy.orm import Session

from itcj2.apps.tutorias.models.historial_academico import (
    HistorialAcademico,
)
from itcj2.apps.tutorias.services.captura_access_service import (
    autorizar_captura_historial,
)
from itcj2.apps.tutorias.services.historial_idempotencia_service import (
    normalizar_clave_manual,
)


class ConflictoRecuperacionError(ValueError):
    """La clave corresponde a una solicitud diferente."""


def consultar_estado_recuperacion(
    db: Session,
    *,
    user_id: int,
    student_id: int,
    periodo_id: int,
    manual_request_key: str,
    manual_session_ref: str,
) -> str:
    """Devuelve 'confirmed' o 'not_found'.

    Primero verifica la autorizacion de captura.
    No devuelve contenido academico.
    No modifica registros.
    """

    if (
        not isinstance(manual_session_ref, str)
        or len(manual_session_ref) != 64
        or any(
            caracter not in '0123456789abcdef'
            for caracter in manual_session_ref
        )
    ):
        raise ValueError(
            'Referencia de sesion invalida.'
        )

    clave = normalizar_clave_manual(
        manual_request_key
    )

    autorizar_captura_historial(
        db=db,
        user_id=user_id,
        student_id=student_id,
        periodo_id=periodo_id,
        permiso="tutorias.history.create",
    )

    registro = db.execute(
        select(
            HistorialAcademico.created_by_id,
            HistorialAcademico.student_id,
            HistorialAcademico.period_id,
            HistorialAcademico.source,
            HistorialAcademico.manual_session_ref,
        ).where(
            HistorialAcademico.manual_request_key == clave
        )
    ).one_or_none()

    if registro is None:
        return "not_found"

    if (
        registro.created_by_id != user_id
        or registro.student_id != student_id
        or registro.period_id != periodo_id
        or registro.source != "manual"
        or registro.manual_session_ref != manual_session_ref
    ):
        return "not_found"

    return "confirmed"
