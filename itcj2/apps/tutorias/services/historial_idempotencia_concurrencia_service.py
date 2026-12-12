"""Identificacion estricta de conflictos de idempotencia."""

from sqlalchemy.exc import IntegrityError


INDICE_IDEMPOTENCIA_MANUAL = (
    "uq_tutorias_historial_manual_request_key"
)

POSTGRES_UNIQUE_VIOLATION = "23505"


def es_conflicto_unico_idempotencia(
    error: IntegrityError,
) -> bool:
    """Detecta exclusivamente la violacion del indice manual.

    No modifica sesiones ni transacciones.
    No consulta PostgreSQL.
    No interpreta otros errores de integridad como reintentos.
    """

    if not isinstance(error, IntegrityError):
        return False

    original = getattr(error, "orig", None)

    if original is None:
        return False

    codigo = getattr(original, "pgcode", None)

    if codigo is None:
        codigo = getattr(original, "sqlstate", None)

    if codigo != POSTGRES_UNIQUE_VIOLATION:
        return False

    diagnostico = getattr(original, "diag", None)

    if diagnostico is None:
        return False

    restriccion = getattr(
        diagnostico,
        "constraint_name",
        None,
    )

    return restriccion == INDICE_IDEMPOTENCIA_MANUAL
