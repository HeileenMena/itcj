"""Adaptador de compatibilidad del cliente SII para TitulaTec.

Conserva SiiConfig y get_sii_client en la ruta histórica.
Las implementaciones ODBC y Fake viven en core.integrations.sii.
"""
from __future__ import annotations

from pathlib import Path


from itcj2.core.integrations.sii.client import (
    FakeSiiClient,
    OdbcSiiClient,
    SiiClient,
)
from itcj2.core.integrations.sii.errors import SiiUnavailable


PROJECT_ROOT = Path(__file__).resolve().parents[5]


def _resolve(path: str | Path) -> Path:
    p = Path(path)
    return p if p.is_absolute() else PROJECT_ROOT / p


class SiiConfig:
    """Punto de configuración específico de TitulaTec."""

    @staticmethod
    def backend() -> str:
        from itcj2.config import get_settings
        return get_settings().TITULATEC_SII_BACKEND

    @staticmethod
    def odbc_connection_string() -> str:
        from itcj2.config import get_settings
        return get_settings().TITULATEC_SII_ODBC.get_secret_value()

    @staticmethod
    def fake_file() -> Path:
        from itcj2.config import get_settings
        return _resolve(get_settings().TITULATEC_SII_FAKE_FILE)

    @staticmethod
    def rules_dir() -> Path:
        from itcj2.config import get_settings
        return _resolve(get_settings().TITULATEC_SII_RULES_DIR)

    @staticmethod
    def connect_timeout() -> int:
        from itcj2.config import get_settings
        return get_settings().TITULATEC_SII_CONNECT_TIMEOUT_S

    @staticmethod
    def query_timeout() -> int:
        from itcj2.config import get_settings
        return get_settings().TITULATEC_SII_QUERY_TIMEOUT_S


def get_sii_client() -> SiiClient:
    """Construye el cliente según la configuración de TitulaTec."""
    backend = SiiConfig.backend()

    if backend == "fake":
        return FakeSiiClient(SiiConfig.fake_file())

    if backend == "odbc":
        conn_str = SiiConfig.odbc_connection_string()

        if not conn_str or not conn_str.strip():
            raise SiiUnavailable(
                "TITULATEC_SII_ODBC está vacío: "
                "no hay cadena de conexión al SII."
            )

        return OdbcSiiClient(
            conn_str,
            connect_timeout=SiiConfig.connect_timeout(),
            query_timeout=SiiConfig.query_timeout(),
        )

    raise SiiUnavailable(
        "La consulta al SII está deshabilitada "
        "(TITULATEC_SII_BACKEND=disabled)."
    )
