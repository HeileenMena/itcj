"""Identificacion de operaciones de captura manual de Tutorias."""

import hashlib
import json
from uuid import UUID

from itcj2.apps.tutorias.schemas.historial_captura import (
    HistorialCaptura,
)


def normalizar_clave_manual(clave: str) -> str:
    """Valida y normaliza una clave UUID de idempotencia."""

    if not isinstance(clave, str):
        raise ValueError("La clave de idempotencia debe ser texto.")

    try:
        identificador = UUID(clave)
    except (ValueError, AttributeError, TypeError) as exc:
        raise ValueError(
            "La clave de idempotencia no es un UUID valido."
        ) from exc

    if identificador.version != 4:
        raise ValueError(
            "La clave de idempotencia debe ser UUID version 4."
        )

    return str(identificador)


def calcular_huella_captura(
    *,
    student_id: int,
    periodo_id: int,
    datos: HistorialCaptura,
) -> str:
    """Calcula SHA-256 sobre la solicitud original validada.

    El resultado no depende del orden de las claves JSON.
    No incluye datos de auditoria ni valores posteriores de edicion.
    """

    if isinstance(student_id, bool) or not isinstance(student_id, int):
        raise ValueError("Identificador de alumno invalido.")

    if isinstance(periodo_id, bool) or not isinstance(periodo_id, int):
        raise ValueError("Identificador de periodo invalido.")

    if student_id <= 0 or periodo_id <= 0:
        raise ValueError("Alumno y periodo deben ser positivos.")

    if not isinstance(datos, HistorialCaptura):
        raise TypeError(
            "Los datos deben validarse con HistorialCaptura."
        )

    datos_normalizados = datos.model_dump(mode="json")

    # Decimal conserva ceros finales al serializarse como JSON.
    # Normalizamos solo su representacion para la huella.
    if datos.grade is not None:
        datos_normalizados["grade"] = format(
            datos.grade.normalize(),
            "f",
        )

    contenido = {
        "student_id": student_id,
        "periodo_id": periodo_id,
        "datos": datos_normalizados,
    }

    serializado = json.dumps(
        contenido,
        ensure_ascii=False,
        sort_keys=True,
        separators=(",", ":"),
        allow_nan=False,
    )

    return hashlib.sha256(
        serializado.encode("utf-8")
    ).hexdigest()
