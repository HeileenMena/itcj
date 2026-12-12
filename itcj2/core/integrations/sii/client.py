"""Implementaciones compartidas de clientes para el SII.

Este m?dulo contiene el transporte ODBC y el cliente falso.
La configuraci?n y selecci?n del backend pertenecen a cada aplicaci?n.
"""

from __future__ import annotations

import json
import logging
import re
from pathlib import Path
from typing import Any, Protocol, Sequence

from pydantic import SecretStr

from itcj2.core.integrations.sii.errors import SiiQueryError, SiiUnavailable

logger = logging.getLogger(__name__)

MASK = "****"
_MAX_ERROR_LEN = 400
_SECRET_KEYS = ("pwd", "password")
_SECRET_KV_RE = re.compile(r"(?i)\b(PWD|PASSWORD)\s*=\s*(\{[^}]*\}|[^;\s'\")]*)")
_SQLSTATE_RE = re.compile(r"[0-9A-Z]{5}")


class SiiClient(Protocol):
    """Lo que el motor de reglas necesita del SII."""

    def ping(self) -> None:
        """Lanza `SiiUnavailable` si no se puede hablar con el SII."""

    def query(self, sql: str, params: Sequence[Any], *,
              query_id: str | None = None, sensitive: bool = False) -> list[dict]:
        """Filas como dicts (columnas en minúsculas). `query_id` es el id del
        `[[query]]`; el ODBC lo usa solo en el texto del error, el falso como
        llave. `sensitive=True` (la consulta de la credencial): un error no
        lleva el texto del driver, que puede traer valores de la fila."""

    def close(self) -> None:
        ...


class _ContextMixin:
    def __enter__(self):
        return self

    def __exit__(self, *exc) -> bool:
        self.close()
        return False


# ---------------------------------------------------------------------------
# ODBC
# ---------------------------------------------------------------------------
def _secret_values(conn: str) -> list[str]:
    out = []
    for part in conn.split(";"):
        key, sep, value = part.partition("=")
        if sep and key.strip().lower() in _SECRET_KEYS and value.strip():
            value = value.strip()
            out.append(value)
            if value.startswith("{") and value.endswith("}") and len(value) > 2:
                out.append(value[1:-1])
    return sorted(out, key=len, reverse=True)


def _sanitize(text: str, conn: str) -> str:
    """Quita la cadena de conexión, los `PWD=…` y el valor suelto de la
    contraseña de un mensaje del driver."""
    out = text
    if conn:
        out = out.replace(conn, "<cadena ODBC>")
    for secret in _secret_values(conn):
        out = out.replace(secret, MASK)
    out = _SECRET_KV_RE.sub(lambda m: f"{m.group(1)}={MASK}", out)
    if len(out) > _MAX_ERROR_LEN:
        out = out[:_MAX_ERROR_LEN] + "…"
    return out


def _describe(prefix: str, exc: BaseException, conn: str) -> str:
    # pyodbc: args = (sqlstate, mensaje). Otros: lo que traigan.
    raw = " ".join(str(a) for a in exc.args) if exc.args else ""
    detail = _sanitize(raw, conn).strip()
    return f"{prefix} ({type(exc).__name__}{': ' + detail if detail else ''})."


def _sqlstate(exc: BaseException) -> str | None:
    """El SQLSTATE solo si el error trae la forma de pyodbc `(sqlstate,
    mensaje)`: con un solo argumento, ese argumento podría ser el dato."""
    args = exc.args
    if len(args) >= 2 and isinstance(args[0], str) and _SQLSTATE_RE.fullmatch(args[0].strip()):
        return args[0].strip()
    return None


def _describe_sensitive(prefix: str, exc: BaseException) -> str:
    """Como `_describe`, pero SIN el texto del driver: en la consulta de la
    credencial un error de datos lo trae con el valor de la fila (el NIP)."""
    state = _sqlstate(exc)
    return (f"{prefix} ({type(exc).__name__}{', SQLSTATE ' + state if state else ''}; "
            f"detalle del driver omitido: consulta sensible).")


def _clean(value: Any) -> Any:
    # CHAR de Sybase llega con relleno a la derecha ('EGRESADO   ').
    return value.rstrip() if isinstance(value, str) else value


class OdbcSiiClient(_ContextMixin):
    """Cliente ODBC de solo lectura. Una conexión perezosa y reutilizada;
    tras un `SiiUnavailable` se descarta para que el siguiente intento
    reconecte."""

    def __init__(self, connection_string: str, *, connect_timeout: int, query_timeout: int):
        self._conn_str = SecretStr(connection_string)
        self.connect_timeout = int(connect_timeout)
        self.query_timeout = int(query_timeout)
        self._conn = None

    def __repr__(self) -> str:
        return (f"OdbcSiiClient(connect_timeout={self.connect_timeout}, "
                f"query_timeout={self.query_timeout})")

    @staticmethod
    def _driver():
        try:
            import pyodbc  # noqa: PLC0415 — perezoso a propósito
        except ImportError:
            raise SiiUnavailable(
                "El driver pyodbc no está instalado en este proceso (imagen sin "
                "FreeTDS/pyodbc)."
            ) from None
        return pyodbc

    def _connection(self):
        if self._conn is None:
            pyodbc = self._driver()
            conn_str = self._conn_str.get_secret_value()
            try:
                conn = pyodbc.connect(conn_str, timeout=self.connect_timeout,
                                      autocommit=True, readonly=True)
                conn.timeout = self.query_timeout
            except Exception as exc:  # noqa: BLE001 — todo error de conexión
                msg = _describe("No se pudo conectar al SII", exc, conn_str)
                logger.warning("SII: %s", msg)
                raise SiiUnavailable(msg) from None
            self._conn = conn
        return self._conn

    def _discard(self) -> None:
        conn, self._conn = self._conn, None
        if conn is not None:
            try:
                conn.close()
            except Exception:  # noqa: BLE001
                pass

    def ping(self) -> None:
        self.query("SELECT 1", [])

    def query(self, sql: str, params: Sequence[Any], *,
              query_id: str | None = None, sensitive: bool = False) -> list[dict]:
        conn = self._connection()
        pyodbc = self._driver()
        unavailable = tuple(
            cls for cls in (getattr(pyodbc, "OperationalError", None),
                            getattr(pyodbc, "InterfaceError", None))
            if isinstance(cls, type)
        )
        failure: SiiUnavailable | SiiQueryError | None = None
        cursor = None
        try:
            cursor = conn.cursor()
            cursor.execute(sql, *params)
            cols = [str(d[0]).lower() for d in (cursor.description or [])]
            return [{c: _clean(v) for c, v in zip(cols, row)} for row in cursor.fetchall()]
        except Exception as exc:  # noqa: BLE001 — se clasifica y se sanea
            where = f" '{query_id}'" if query_id else ""
            is_unavailable = bool(unavailable) and isinstance(exc, unavailable)
            prefix = (f"El SII no respondió a la consulta{where}" if is_unavailable
                      else f"Consulta{where} inválida en el SII")
            msg = (_describe_sensitive(prefix, exc) if sensitive
                   else _describe(prefix, exc, self._conn_str.get_secret_value()))
            logger.warning("SII: %s", msg)
            if is_unavailable:
                self._discard()
            failure = (SiiUnavailable if is_unavailable else SiiQueryError)(msg)
        finally:
            if cursor is not None:
                try:
                    cursor.close()
                except Exception:  # noqa: BLE001
                    pass
        # Se lanza FUERA del `except`: así la excepción cruda del driver (con la
        # cadena de conexión o, en la consulta sensible, el valor de la fila) ni
        # siquiera queda en `__context__`.
        raise failure from None

    def close(self) -> None:
        self._discard()


# ---------------------------------------------------------------------------
# SII falso
# ---------------------------------------------------------------------------
class FakeSiiClient(_ContextMixin):
    """SII de mentira sobre un JSON::

        {"queries": {"<id de [[query]]>": {"<valor del parámetro>": [ {fila}, … ],
                                           "<otro>": {"error": "unavailable"|"query"}}}}

    Con varios parámetros la llave es `valor1|valor2`. Consulta o número de
    control que no aparece → 0 filas. Se lee una vez, en el primer uso.
    """

    def __init__(self, path: str | Path):
        self.path = Path(path)
        self._data: dict | None = None

    def __repr__(self) -> str:
        return f"FakeSiiClient({self.path.name!r})"

    def _load(self) -> dict:
        if self._data is None:
            try:
                raw = json.loads(self.path.read_text(encoding="utf-8"))
            except FileNotFoundError:
                raise SiiUnavailable(f"No existe el archivo del SII falso: {self.path}") from None
            except (OSError, ValueError) as exc:
                raise SiiUnavailable(
                    f"No se pudo leer el archivo del SII falso ({type(exc).__name__})."
                ) from None
            queries = raw.get("queries") if isinstance(raw, dict) else None
            if not isinstance(queries, dict):
                raise SiiUnavailable("El archivo del SII falso debe tener un objeto `queries`.")
            self._data = queries
        return self._data

    def ping(self) -> None:
        self._load()

    def query(self, sql: str, params: Sequence[Any], *,
              query_id: str | None = None, sensitive: bool = False) -> list[dict]:
        # `sensitive` no cambia nada aquí: sus mensajes de error son fijos.
        if not query_id:
            raise SiiQueryError("El SII falso necesita el id de la consulta (query_id).")
        by_key = self._load().get(query_id)
        if not isinstance(by_key, dict):
            return []
        entry = by_key.get("|".join(str(p) for p in params), [])
        if isinstance(entry, dict):
            if entry.get("error") == "unavailable":
                raise SiiUnavailable("SII falso: no disponible (simulado).")
            raise SiiQueryError("SII falso: consulta inválida (simulada).")
        return [{str(k).lower(): v for k, v in dict(r).items()} for r in entry]

    def close(self) -> None:
        return None
