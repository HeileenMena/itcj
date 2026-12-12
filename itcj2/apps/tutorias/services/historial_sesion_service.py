"""Validacion estricta de sesion para historial de Tutorias."""

import re

from fastapi import HTTPException, Request
from sqlalchemy import select
from sqlalchemy.exc import SQLAlchemyError
from sqlalchemy.orm import Session

from itcj2.core.models.user import User

import hmac

from itcj2.middleware import _decode_jwt
from itcj2.apps.tutorias.services.csrf_service import (
    generar_identificador_recuperacion,
)



MAX_USER_ID = 9223372036854775807
MAX_SESSION_EPOCH = 2147483647

SID_RE = re.compile(r"[!-~]{32,128}", re.ASCII)
SUB_RE = re.compile(r"[1-9][0-9]{0,18}", re.ASCII)


def _rechazar_sesion():
    raise HTTPException(
        status_code=401,
        detail="Sesion no vigente o incompatible.",
    )


def _version_no_disponible():
    raise HTTPException(
        status_code=503,
        detail="No fue posible verificar la sesion.",
    )


def _extraer_identidad(usuario):
    if not isinstance(usuario, dict):
        _rechazar_sesion()

    sub = usuario.get("sub")
    sid = usuario.get("sid")
    sv = usuario.get("sv")

    if type(sub) is int:
        user_id = sub
    elif (
        isinstance(sub, str)
        and SUB_RE.fullmatch(sub) is not None
    ):
        user_id = int(sub)
    else:
        _rechazar_sesion()

    if not 1 <= user_id <= MAX_USER_ID:
        _rechazar_sesion()

    if (
        not isinstance(sid, str)
        or SID_RE.fullmatch(sid) is None
    ):
        _rechazar_sesion()

    if (
        type(sv) is not int
        or not 0 <= sv <= MAX_SESSION_EPOCH
    ):
        _rechazar_sesion()

    return user_id, sv


def verificar_sesion_historial(
    request: Request,
    db: Session,
    *,
    proteger_transaccion: bool = False,
) -> int:
    """Consulta la sesion directamente en PostgreSQL.

    La modalidad protegida mantiene FOR SHARE hasta que el
    llamador finaliza la transaccion mediante commit o rollback.
    Debe adquirirse despues del bloqueo por UUID, cuando aplique.
    """

    # Evita que una solicitud rechazada obtenga un JWT renovado.
    request.state.suppress_refresh = True

    usuario = getattr(
        request.state,
        "current_user",
        None,
    )

    user_id, sv = _extraer_identidad(usuario)

    if db.new or db.dirty or db.deleted:
        _version_no_disponible()

    if type(proteger_transaccion) is not bool:
        _version_no_disponible()

    try:
        with db.no_autoflush:
            consulta = select(
                User.session_epoch,
                User.is_active,
            ).where(
                User.id == user_id
            )

            if proteger_transaccion:
                conexion = db.connection()

                if conexion.dialect.name != "postgresql":
                    _version_no_disponible()

                if conexion.dialect.driver != "psycopg2":
                    _version_no_disponible()

                if (
                    conexion.get_execution_options()
                    .get("isolation_level", "").upper()
                    == "AUTOCOMMIT"
                ):
                    _version_no_disponible()

                conexion_fisica = (
                    conexion.connection.driver_connection
                )

                if getattr(
                    conexion_fisica,
                    "autocommit",
                    None,
                ) is not False:
                    _version_no_disponible()

                if not conexion.in_transaction():
                    _version_no_disponible()

                if (
                    conexion.get_isolation_level()
                    != "READ COMMITTED"
                ):
                    _version_no_disponible()

                # Limite local: nunca aumenta un timeout existente
                # que ya sea mas restrictivo.
                timeout_actual = conexion.exec_driver_sql(
                    "SELECT setting::bigint "
                    "FROM pg_settings "
                    "WHERE name = 'lock_timeout'"
                ).scalar_one()

                if (
                    type(timeout_actual) is not int
                    or timeout_actual < 0
                ):
                    _version_no_disponible()

                if timeout_actual == 0 or timeout_actual > 2000:
                    conexion.exec_driver_sql(
                        "SET LOCAL lock_timeout = '2000ms'"
                    )

                consulta = consulta.with_for_update(
                    read=True
                )

                # Ejecutar en la misma conexion comprobada.
                fila = conexion.execute(
                    consulta
                ).one_or_none()

            else:
                fila = db.execute(
                    consulta
                ).one_or_none()

    except SQLAlchemyError:
        _version_no_disponible()

    if db.new or db.dirty or db.deleted:
        _version_no_disponible()

    if fila is None:
        _rechazar_sesion()

    vigente, activo = fila

    if activo is not True:
        _rechazar_sesion()

    if (
        type(vigente) is not int
        or not 0 <= vigente <= MAX_SESSION_EPOCH
    ):
        _version_no_disponible()

    if vigente != sv:
        _rechazar_sesion()

    return user_id


def verificar_vinculacion_sesion_historial(
    request: Request,
    db: Session,
    *,
    user_id: int,
    manual_session_ref: str,
    proteger_transaccion: bool = False,
) -> int:
    """Comprueba identidad, referencia y vigencia de sesion."""

    request.state.suppress_refresh = True

    if type(user_id) is not int or not 1 <= user_id <= 9223372036854775807:
        _rechazar_sesion()

    if (
        not isinstance(manual_session_ref, str)
        or re.fullmatch(r"[0-9a-f]{64}", manual_session_ref) is None
    ):
        _rechazar_sesion()

    usuario = getattr(request.state, "current_user", None)
    usuario_id, usuario_sv = _extraer_identidad(usuario)

    token = request.cookies.get("itcj_token")

    if not isinstance(token, str) or not token:
        _rechazar_sesion()

    datos_jwt = _decode_jwt(token)
    jwt_id, jwt_sv = _extraer_identidad(datos_jwt)

    if (
        usuario_id != user_id
        or jwt_id != usuario_id
        or jwt_sv != usuario_sv
        or not hmac.compare_digest(
            datos_jwt["sid"],
            usuario["sid"],
        )
    ):
        _rechazar_sesion()

    try:
        referencia = generar_identificador_recuperacion(request)
    except (ValueError, TypeError, RuntimeError):
        _version_no_disponible()

    if (
        not isinstance(referencia, str)
        or re.fullmatch(r"[0-9a-f]{64}", referencia) is None
    ):
        _version_no_disponible()

    if not hmac.compare_digest(
        referencia,
        manual_session_ref,
    ):
        _rechazar_sesion()

    identidad = verificar_sesion_historial(
        request,
        db,
        proteger_transaccion=proteger_transaccion,
    )

    if identidad != user_id:
        _rechazar_sesion()

    return identidad
