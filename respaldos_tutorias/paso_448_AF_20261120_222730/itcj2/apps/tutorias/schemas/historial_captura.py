"""Validaciones de captura manual de historial academico."""

from decimal import Decimal

from pydantic import BaseModel, ConfigDict, Field, field_validator


class HistorialCaptura(BaseModel):
    """Datos academicos editables por un usuario autorizado."""

    model_config = ConfigDict(extra="forbid")

    subject_code: str | None = Field(
        default=None,
        max_length=40,
    )

    subject_name: str = Field(
        min_length=1,
        max_length=200,
    )

    grade: Decimal | None = Field(
        default=None,
        ge=Decimal("0"),
        le=Decimal("100"),
        decimal_places=2,
    )

    result: str | None = None

    evaluation_type: str | None = None

    attempt_number: int | None = Field(
        default=None,
        ge=1,
        strict=True,
    )

    notes: str | None = None

    @field_validator("subject_name")
    @classmethod
    def validar_nombre(cls, valor: str) -> str:
        valor = valor.strip()

        if not valor:
            raise ValueError(
                "El nombre de la materia es obligatorio."
            )

        return valor

    @field_validator("subject_code")
    @classmethod
    def validar_clave(
        cls,
        valor: str | None,
    ) -> str | None:
        if valor is None:
            return None

        valor = valor.strip()

        return valor or None

    @field_validator("result")
    @classmethod
    def validar_resultado(
        cls,
        valor: str | None,
    ) -> str | None:
        if valor is None:
            return None

        valor = valor.strip().upper()

        if valor not in {
            "APROBADA",
            "REPROBADA",
        }:
            raise ValueError(
                "Resultado academico no permitido."
            )

        return valor

    @field_validator("evaluation_type")
    @classmethod
    def validar_evaluacion(
        cls,
        valor: str | None,
    ) -> str | None:
        if valor is None:
            return None

        valor = valor.strip().upper()

        if valor not in {
            "ORDINARIO",
            "RECURSACION",
        }:
            raise ValueError(
                "Tipo de evaluacion no permitido."
            )

        return valor

    @field_validator("notes")
    @classmethod
    def validar_notas(
        cls,
        valor: str | None,
    ) -> str | None:
        if valor is None:
            return None

        valor = valor.strip()

        return valor or None
