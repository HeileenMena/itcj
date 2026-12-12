"""Excepciones comunes de la integraci?n con el SII."""


class SiiError(Exception):
    """Error base de la integraci?n con el SII."""


class SiiUnavailable(SiiError):
    """El servicio SII no est? disponible o no puede consultarse."""


class SiiQueryError(SiiError):
    """El SII respondi?, pero la consulta no pudo ejecutarse."""
