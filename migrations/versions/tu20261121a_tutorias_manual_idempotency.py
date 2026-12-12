"""Agregar idempotencia a la captura manual de Tutorias.

Revision ID: tu20261121a
Revises: tu20261117b

Solo modifica tutorias_historial_academico.
No modifica registros academicos existentes.
No ejecuta migraciones de otros modulos.
"""

from alembic import op
import sqlalchemy as sa


revision = "tu20261121a"
down_revision = "tu20261117b"
branch_labels = None
depends_on = None


def upgrade():
    op.add_column(
        "tutorias_historial_academico",
        sa.Column(
            "manual_request_key",
            sa.String(length=64),
            nullable=True,
        ),
    )

    op.add_column(
        "tutorias_historial_academico",
        sa.Column(
            "manual_request_hash",
            sa.String(length=64),
            nullable=True,
        ),
    )

    op.create_index(
        "uq_tutorias_historial_manual_request_key",
        "tutorias_historial_academico",
        ["manual_request_key"],
        unique=True,
    )

    op.create_check_constraint(
        "ck_tutorias_historial_manual_request_pair",
        "tutorias_historial_academico",
        "("
        "manual_request_key IS NULL "
        "AND manual_request_hash IS NULL"
        ") OR ("
        "manual_request_key IS NOT NULL "
        "AND manual_request_hash IS NOT NULL "
        "AND source = 'manual'"
        ")",
    )


def downgrade():
    op.drop_constraint(
        "ck_tutorias_historial_manual_request_pair",
        "tutorias_historial_academico",
        type_="check",
    )

    op.drop_index(
        "uq_tutorias_historial_manual_request_key",
        table_name="tutorias_historial_academico",
    )

    op.drop_column(
        "tutorias_historial_academico",
        "manual_request_hash",
    )

    op.drop_column(
        "tutorias_historial_academico",
        "manual_request_key",
    )
