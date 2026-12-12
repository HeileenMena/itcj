"""Proteccion CSRF para operaciones de Tutorias."""

import hashlib
import hmac
import time

from itcj2.middleware import _decode_jwt

from fastapi import HTTPException, Request

from itcj2.config import get_settings


DURACION_TOKEN = 3600
PROPOSITO = b"itcj2:tutorias:historial:csrf:v1"
PROPOSITO_SID = b"itcj2:tutorias:historial:csrf:sid:v2"
PROPOSITO_RECUPERACION = b"itcj2:tutorias:historial:recuperacion:sid:v1"


def _clave_derivada() -> bytes:
    secreto = str(get_settings().SECRET_KEY).encode("utf-8")

    if len(secreto) < 32:
        raise RuntimeError(
            "SECRET_KEY debe tener al menos 32 bytes."
        )

    return hmac.new(
        secreto,
        PROPOSITO,
        hashlib.sha256,
    ).digest()


def _firma(
    jwt_sesion: str,
    vencimiento: int,
) -> str:
    datos = _decode_jwt(jwt_sesion)

    if datos is None:
        raise ValueError("Sesion JWT invalida.")

    sid = datos.get("sid")

    if sid is not None:
        if (
            not isinstance(sid, str)
            or len(sid) < 32
            or len(sid) > 128
        ):
            raise ValueError("Identificador de sesion invalido.")

        contenido = (
            sid.encode("utf-8")
            + b":"
            + str(vencimiento).encode("ascii")
        )

        clave = hmac.new(
            str(get_settings().SECRET_KEY).encode("utf-8"),
            PROPOSITO_SID,
            hashlib.sha256,
        ).digest()

    else:
        contenido = (
            jwt_sesion.encode("utf-8")
            + b":"
            + str(vencimiento).encode("ascii")
        )
        clave = _clave_derivada()

    return hmac.new(
        clave,
        contenido,
        hashlib.sha256,
    ).hexdigest()



def generar_identificador_recuperacion(
    request: Request,
) -> str | None:
    """Identificador opaco para recuperar capturas de la misma sesion.

    No es una credencial y no sustituye autorizacion ni CSRF.
    Las sesiones antiguas sin sid no habilitan recuperacion.
    """
    jwt_sesion = request.cookies.get("itcj_token")

    if not jwt_sesion:
        return None

    datos = _decode_jwt(jwt_sesion)

    if datos is None:
        return None

    sid = datos.get("sid")

    if (
        not isinstance(sid, str)
        or len(sid) < 32
        or len(sid) > 128
    ):
        return None

    secreto = str(
        get_settings().SECRET_KEY
    ).encode("utf-8")

    if len(secreto) < 32:
        raise RuntimeError(
            "SECRET_KEY debe tener al menos 32 bytes."
        )

    clave = hmac.new(
        secreto,
        PROPOSITO_RECUPERACION,
        hashlib.sha256,
    ).digest()

    return hmac.new(
        clave,
        sid.encode("utf-8"),
        hashlib.sha256,
    ).hexdigest()


def generar_csrf_historial(
    request: Request,
) -> str:
    jwt_sesion = request.cookies.get("itcj_token")

    if not jwt_sesion:
        raise RuntimeError(
            "No existe una sesion autenticada."
        )

    vencimiento = int(time.time()) + DURACION_TOKEN

    return (
        str(vencimiento)
        + "."
        + _firma(jwt_sesion, vencimiento)
    )


def verificar_csrf_historial(
    request: Request,
) -> None:
    token = request.headers.get("X-Tutorias-CSRF", "")
    jwt_sesion = request.cookies.get("itcj_token")

    if not token or not jwt_sesion:
        raise HTTPException(
            status_code=403,
            detail="Token CSRF requerido.",
        )

    try:
        vencimiento_texto, firma = token.split(".", 1)
        vencimiento = int(vencimiento_texto)
    except (ValueError, TypeError):
        raise HTTPException(
            status_code=403,
            detail="Token CSRF invalido.",
        )

    if (
        len(firma) != 64
        or not firma.isascii()
        or any(c not in "0123456789abcdef" for c in firma)
    ):
        raise HTTPException(
            status_code=403,
            detail="Token CSRF invalido.",
        )

    ahora = int(time.time())

    if (
        vencimiento <= ahora
        or vencimiento > ahora + DURACION_TOKEN
    ):
        raise HTTPException(
            status_code=403,
            detail="Token CSRF vencido o invalido.",
        )

    if (
        not isinstance(firma, str)
        or len(firma) != 64
        or any(c not in "0123456789abcdef" for c in firma)
    ):
        raise HTTPException(status_code=403, detail="CSRF invalido.")
    try:
        firma_esperada = _firma(
            jwt_sesion,
            vencimiento,
        )
    except (ValueError, TypeError):
        raise HTTPException(status_code=403, detail="CSRF invalido.")

    if not hmac.compare_digest(
        firma,
        firma_esperada,
    ):
        raise HTTPException(
            status_code=403,
            detail="Token CSRF invalido.",
        )
