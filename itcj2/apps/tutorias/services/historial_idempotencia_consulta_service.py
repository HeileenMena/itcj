"""Consulta de solicitudes manuales previamente registradas."""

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


class ConflictoIdempotenciaError(ValueError):
    """La clave UUID ya se utilizo con una solicitud diferente."""


def consultar_historial_por_clave(
    db: Session,
    *,
    user_id: int,
    student_id: int,
    periodo_id: int,
    manual_request_key: str,
    manual_request_hash: str,
    manual_session_ref: str,
) -> HistorialAcademico | None:
    """Consulta una operacion autorizada sin modificar PostgreSQL.

    Devuelve None cuando la clave no existe.
    Devuelve el registro cuando coincide la solicitud.
    Genera ConflictoIdempotenciaError cuando la clave ya
    corresponde a una solicitud diferente.

    La autorizacion precede a la consulta del UUID.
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

    if (
        not isinstance(manual_request_hash, str)
        or len(manual_request_hash) != 64
        or any(
            caracter not in "0123456789abcdef"
            for caracter in manual_request_hash
        )
    ):
        raise ValueError(
            "La huella de idempotencia es invalida."
        )

    autorizar_captura_historial(
        db=db,
        user_id=user_id,
        student_id=student_id,
        periodo_id=periodo_id,
        permiso="tutorias.history.create",
    )

    registro = db.execute(
        select(HistorialAcademico).where(
            HistorialAcademico.manual_request_key == clave
        )
    ).scalar_one_or_none()

    if registro is None:
        return None

    if (
        registro.created_by_id != user_id
        or registro.manual_session_ref != manual_session_ref
        or registro.student_id != student_id
        or registro.period_id != periodo_id
        or registro.manual_request_hash != manual_request_hash
        or registro.source != "manual"
    ):
        raise ConflictoIdempotenciaError(
            "La clave de idempotencia ya fue utilizada "
            "con una solicitud diferente."
        )

    return registro
