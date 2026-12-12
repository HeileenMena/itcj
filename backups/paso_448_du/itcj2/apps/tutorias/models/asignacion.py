from sqlalchemy import (
    BigInteger, CheckConstraint, Column, DateTime, ForeignKey,
    Index,
)
from sqlalchemy.orm import relationship
from sqlalchemy.sql import text

from itcj2.models.base import Base


class AsignacionTutor(Base):
    __tablename__ = "tutorias_asignaciones"

    id = Column(BigInteger, primary_key=True)

    group_id = Column(
        BigInteger,
        ForeignKey("tutorias_grupos.id", onupdate="CASCADE", ondelete="RESTRICT"),
        nullable=False,
    )
    tutor_user_id = Column(
        BigInteger,
        ForeignKey("core_users.id", onupdate="CASCADE", ondelete="RESTRICT"),
        nullable=False,
    )
    assigned_by_id = Column(
        BigInteger,
        ForeignKey("core_users.id", onupdate="CASCADE", ondelete="SET NULL"),
        nullable=True,
    )

    assigned_at = Column(DateTime, nullable=False, server_default=text("NOW()"))
    ended_at = Column(DateTime, nullable=True)

    grupo = relationship("Grupo", back_populates="asignaciones")
    tutor = relationship("User", foreign_keys=[tutor_user_id])
    assigned_by = relationship("User", foreign_keys=[assigned_by_id])

    __table_args__ = (
        CheckConstraint(
            "ended_at IS NULL OR ended_at >= assigned_at",
            name="ck_tutorias_asignacion_fechas",
        ),
        # Solo puede existir una asignacion vigente por grupo.
        Index(
            "uq_tutorias_asignacion_activa_grupo",
            "group_id",
            unique=True,
            postgresql_where=text("ended_at IS NULL"),
        ),
        Index("ix_tutorias_asignaciones_tutor", "tutor_user_id"),
    )

    def __repr__(self) -> str:
        return (
            f"<AsignacionTutor group={self.group_id} "
            f"tutor={self.tutor_user_id}>"
        )
