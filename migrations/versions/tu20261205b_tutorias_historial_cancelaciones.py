"""Crear cancelaciones persistentes de captura manual.

Revision ID: tu20261205b
Revises: tu20261205a
"""

from alembic import op
import sqlalchemy as sa


revision = "tu20261205b"
down_revision = "tu20261205a"
branch_labels = None
depends_on = None


def upgrade() -> None:
    op.create_table(
        "tutorias_historial_cancelaciones",
        sa.Column(
            "manual_request_key",
            sa.String(length=64),
            primary_key=True,
            nullable=False,
        ),
        sa.Column(
            "student_id",
            sa.BigInteger(),
            nullable=False,
        ),
        sa.Column(
            "period_id",
            sa.Integer(),
            nullable=False,
        ),
        sa.Column(
            "created_by_id",
            sa.BigInteger(),
            nullable=False,
        ),
        sa.Column(
            "manual_session_ref",
            sa.String(length=64),
            nullable=False,
        ),
        sa.Column(
            "cancelled_at",
            sa.DateTime(timezone=True),
            nullable=False,
            server_default=sa.text("NOW()"),
        ),
        sa.ForeignKeyConstraint(
            ["student_id"],
            ["core_users.id"],
            onupdate="CASCADE",
            ondelete="RESTRICT",
        ),
        sa.ForeignKeyConstraint(
            ["period_id"],
            ["core_academic_periods.id"],
            onupdate="CASCADE",
            ondelete="RESTRICT",
        ),
        sa.ForeignKeyConstraint(
            ["created_by_id"],
            ["core_users.id"],
            onupdate="CASCADE",
            ondelete="RESTRICT",
        ),
        sa.CheckConstraint(
            "manual_request_key ~ "
            "'^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-"
            "[89ab][0-9a-f]{3}-[0-9a-f]{12}$'",
            name="ck_tutorias_cancelacion_uuid",
        ),
        sa.CheckConstraint(
            "manual_session_ref ~ '^[0-9a-f]{64}$'",
            name="ck_tutorias_cancelacion_sesion",
        ),
    )


def downgrade() -> None:
    raise RuntimeError(
        "Downgrade bloqueado: eliminar cancelaciones "
        "podria permitir solicitudes previamente canceladas."
    )
