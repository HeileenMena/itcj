"""Agregar referencia de sesion a la captura manual.

Revision ID: tu20261205a
Revises: tu20261121a
"""

from alembic import op
import sqlalchemy as sa


revision = "tu20261205a"
down_revision = "tu20261121a"
branch_labels = None
depends_on = None


def upgrade() -> None:
    op.add_column(
        "tutorias_historial_academico",
        sa.Column(
            "manual_session_ref",
            sa.String(length=64),
            nullable=True,
        ),
    )


def downgrade() -> None:
    raise RuntimeError(
        "Downgrade bloqueado: requiere una estrategia "
        "autorizada de preservacion de referencias."
    )
