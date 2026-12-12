"""Comprobantes de intencion para captura manual de Tutorias."""

import hmac
import json
import re

from typing import Literal
from uuid import UUID, uuid4


VERSION = "v1"
DURACION_INTENCION = 3600
MAX_TIEMPO = 999999999999

PROPOSITO = b"itcj2:tutorias:historial:intencion:v1"

EstadoIntencion = Literal["valid", "expired", "invalid"]

OperacionIntencion = Literal[
    "capture",
    "retry",
    "recover",
    "cancel",
]


def _derivar_clave(secreto: bytes) -> bytes:
    if not isinstance(secreto, bytes) or len(secreto) < 32:
        raise ValueError("Clave criptografica invalida.")

    return hmac.digest(
        secreto,
        PROPOSITO,
        "sha256",
    )


def _normalizar_uuid(valor: str) -> str:
    if not isinstance(valor, str) or len(valor) != 36:
        raise ValueError("Identificador invalido.")

    identificador = UUID(valor)

    if (
        identificador.version != 4
        or valor.lower() != str(identificador)
    ):
        raise ValueError("Identificador invalido.")

    return str(identificador)


def _validar_tiempo(valor: int) -> None:
    if type(valor) is not int:
        raise ValueError("Tiempo invalido.")

    if not 1 <= valor <= MAX_TIEMPO:
        raise ValueError("Tiempo invalido.")


def _validar_identidad(
    *,
    user_id: int,
    student_id: int,
    periodo_id: int,
    manual_session_ref: str,
) -> None:

    for valor in (user_id, student_id, periodo_id):
        if type(valor) is not int or valor <= 0:
            raise ValueError("Identidad invalida.")

    if (
        not isinstance(manual_session_ref, str)
        or re.fullmatch(
            r"[0-9a-f]{64}",
            manual_session_ref,
        ) is None
    ):
        raise ValueError("Referencia de sesion invalida.")


def _construir_mensaje(
    *,
    manual_request_key: str,
    user_id: int,
    student_id: int,
    periodo_id: int,
    manual_session_ref: str,
    emitido: int,
    vencimiento: int,
) -> bytes:

    _validar_identidad(
        user_id=user_id,
        student_id=student_id,
        periodo_id=periodo_id,
        manual_session_ref=manual_session_ref,
    )

    _validar_tiempo(emitido)
    _validar_tiempo(vencimiento)

    if vencimiento - emitido != DURACION_INTENCION:
        raise ValueError("Duracion invalida.")

    contenido = {
        "version": VERSION,
        "purpose": PROPOSITO.decode("ascii"),
        "request_key": _normalizar_uuid(
            manual_request_key
        ),
        "user_id": user_id,
        "student_id": student_id,
        "periodo_id": periodo_id,
        "session_ref": manual_session_ref,
        "issued_at": emitido,
        "expires_at": vencimiento,
    }

    return json.dumps(
        contenido,
        sort_keys=True,
        separators=(",", ":"),
        ensure_ascii=True,
        allow_nan=False,
    ).encode("ascii")


def emitir_intencion_historial(
    *,
    secreto: bytes,
    user_id: int,
    student_id: int,
    periodo_id: int,
    manual_session_ref: str,
    ahora: int,
) -> tuple[str, str]:
    """Emite un UUID nuevo y su comprobante firmado.

    El llamador debe verificar autenticacion, autorizacion
    y CSRF antes de invocar esta funcion.
    """

    clave_derivada = _derivar_clave(secreto)

    _validar_tiempo(ahora)

    vencimiento = ahora + DURACION_INTENCION

    _validar_tiempo(vencimiento)

    clave = str(uuid4())

    mensaje = _construir_mensaje(
        manual_request_key=clave,
        user_id=user_id,
        student_id=student_id,
        periodo_id=periodo_id,
        manual_session_ref=manual_session_ref,
        emitido=ahora,
        vencimiento=vencimiento,
    )

    firma = hmac.digest(
        clave_derivada,
        mensaje,
        "sha256",
    ).hex()

    comprobante = (
        f"{VERSION}.{ahora}.{vencimiento}.{firma}"
    )

    return clave, comprobante


def clasificar_intencion_historial(
    *,
    secreto: bytes,
    manual_request_key: str,
    comprobante: str,
    user_id: int,
    student_id: int,
    periodo_id: int,
    manual_session_ref: str,
    ahora: int,
) -> EstadoIntencion:
    """Clasifica autenticidad y vigencia del comprobante.

    No sustituye la autorizacion ni la validacion de CSRF.
    """

    clave_derivada = _derivar_clave(secreto)

    try:
        _validar_tiempo(ahora)

        if (
            not isinstance(comprobante, str)
            or len(comprobante) > 128
        ):
            return "invalid"

        partes = re.fullmatch(
            r"v1\.([1-9][0-9]{0,11})"
            r"\.([1-9][0-9]{0,11})"
            r"\.([0-9a-f]{64})",
            comprobante,
        )

        if partes is None:
            return "invalid"

        emitido = int(partes.group(1))
        vencimiento = int(partes.group(2))
        firma = partes.group(3)

        mensaje = _construir_mensaje(
            manual_request_key=manual_request_key,
            user_id=user_id,
            student_id=student_id,
            periodo_id=periodo_id,
            manual_session_ref=manual_session_ref,
            emitido=emitido,
            vencimiento=vencimiento,
        )

        esperada = hmac.digest(
            clave_derivada,
            mensaje,
            "sha256",
        ).hex()

        if not hmac.compare_digest(firma, esperada):
            return "invalid"

        if ahora < emitido:
            return "invalid"

        if ahora >= vencimiento:
            return "expired"

        return "valid"

    except (
        ValueError,
        TypeError,
        AttributeError,
        OverflowError,
    ):
        return "invalid"


def permitir_intencion_historial(
    *,
    operacion: OperacionIntencion,
    estado: EstadoIntencion,
    sesion_activa: bool,
    autorizado: bool,
    csrf_valido: bool,
) -> bool:
    """Aplica la politica sobre verificaciones del servidor."""

    if (
        sesion_activa is not True
        or autorizado is not True
        or csrf_valido is not True
    ):
        return False

    if operacion in ("capture", "retry"):
        return estado == "valid"

    if operacion in ("recover", "cancel"):
        return estado in ("valid", "expired")

    return False
