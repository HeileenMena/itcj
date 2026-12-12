"""Compatibilidad de excepciones para el módulo TitulaTec."""

from itcj2.core.integrations.sii.errors import (
    SiiError,
    SiiQueryError,
    SiiUnavailable,
)


class SiiRulesError(SiiError):
    """Las reglas SQL o rules.toml de TitulaTec no son válidas."""
