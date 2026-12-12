"""Bloqueo transaccional compartido de captura manual."""

import hashlib
from uuid import UUID

from sqlalchemy import BigInteger, bindparam, text
from sqlalchemy.orm import Session

from itcj2.apps.tutorias.services.historial_idempotencia_service import (
    normalizar_clave_manual,
)


ESPACIO_BLOQUEO_MANUAL = (
    b"itcj2:tutorias:historial:manual:v1:"
)


def calcular_clave_bloqueo_manual(
    manual_request_key: str,
) -> int:
    """Deriva una clave bigint estable desde un UUID v4."""

    clave = normalizar_clave_manual(
        manual_request_key
    )

    contenido = (
        ESPACIO_BLOQUEO_MANUAL
        + UUID(clave).bytes
    )

    resumen = hashlib.sha256(
        contenido
    ).digest()

    return int.from_bytes(
        resumen[:8],
        byteorder="big",
        signed=True,
    )


def adquirir_bloqueo_historial_manual(
    db: Session,
    *,
    manual_request_key: str,
) -> None:
    """Adquiere el bloqueo exclusivo hasta finalizar la transaccion.

    Debe ejecutarse despues de autorizar la operacion y antes
    de consultar el historial o las cancelaciones.

    El llamador conserva la responsabilidad del commit y rollback.
    Si la transaccion termina, el bloqueo debe adquirirse de nuevo.
    """

    clave_bloqueo = calcular_clave_bloqueo_manual(
        manual_request_key
    )

    conexion = db.connection()

    if conexion.dialect.name != "postgresql":
        raise RuntimeError(
            "El bloqueo de historial requiere PostgreSQL."
        )

    if (
        conexion.get_execution_options()
        .get("isolation_level", "").upper()
        == "AUTOCOMMIT"
    ):
        raise RuntimeError(
            "El bloqueo requiere una transaccion real."
        )

    # SQLAlchemy puede reportar READ COMMITTED aun cuando
    # el motor haya configurado AUTOCOMMIT en el driver.
    if conexion.dialect.driver != "psycopg2":
        raise RuntimeError(
            "El bloqueo requiere el driver psycopg2."
        )

    conexion_fisica = (
        conexion.connection.driver_connection
    )

    if getattr(conexion_fisica, "autocommit", None) is not False:
        raise RuntimeError(
            "El bloqueo requiere AUTOCOMMIT fisico desactivado."
        )

    if not conexion.in_transaction():
        raise RuntimeError(
            "El bloqueo requiere una transaccion activa."
        )

    if conexion.get_isolation_level() != "READ COMMITTED":
        raise RuntimeError(
            "El bloqueo requiere aislamiento READ COMMITTED."
        )

    # Limite transaccional de espera por bloqueos.
    # Nunca aumentar un limite existente mas restrictivo.
    timeout_actual = conexion.exec_driver_sql(
        "SELECT setting::bigint "
        "FROM pg_settings "
        "WHERE name = 'lock_timeout'"
    ).scalar_one()

    if (
        type(timeout_actual) is not int
        or timeout_actual < 0
    ):
        raise RuntimeError(
            "Configuracion de bloqueo no disponible."
        )

    if timeout_actual == 0 or timeout_actual > 2000:
        conexion.exec_driver_sql(
            "SET LOCAL lock_timeout = '2000ms'"
        )

    sentencia = text(
        "SELECT pg_advisory_xact_lock(:clave)"
    ).bindparams(
        bindparam(
            "clave",
            type_=BigInteger(),
        )
    )

    conexion.execute(
        sentencia,
        {"clave": clave_bloqueo},
    )
