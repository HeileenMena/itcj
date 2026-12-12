"""Cancelaciones persistentes de captura manual de Tutorias."""

from sqlalchemy import (
    BigInteger,
    CheckConstraint,
    Column,
    DateTime,
    ForeignKey,
    Integer,
    String,
)
from sqlalchemy.sql import text

from itcj2.models.base import Base


class HistorialCancelacion(Base):
    __tablename__ = "tutorias_historial_cancelaciones"

    manual_request_key = Column(
        String(64),
        primary_key=True,
        nullable=False,
    )

    student_id = Column(
        BigInteger,
        ForeignKey(
            "core_users.id",
            onupdate="CASCADE",
            ondelete="RESTRICT",
        ),
        nullable=False,
    )

    period_id = Column(
        Integer,
        ForeignKey(
            "core_academic_periods.id",
            onupdate="CASCADE",
            ondelete="RESTRICT",
        ),
        nullable=False,
    )

    created_by_id = Column(
        BigInteger,
        ForeignKey(
            "core_users.id",
            onupdate="CASCADE",
            ondelete="RESTRICT",
        ),
        nullable=False,
    )

    manual_session_ref = Column(
        String(64),
        nullable=False,
    )

    cancelled_at = Column(
        DateTime(timezone=True),
        nullable=False,
        server_default=text("NOW()"),
    )

    __table_args__ = (
        CheckConstraint(
            "manual_request_key ~ "
            "'^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-"
            "[89ab][0-9a-f]{3}-[0-9a-f]{12}$'",
            name="ck_tutorias_cancelacion_uuid",
        ),
        CheckConstraint(
            "manual_session_ref ~ '^[0-9a-f]{64}$'",
            name="ck_tutorias_cancelacion_sesion",
        ),
    )
