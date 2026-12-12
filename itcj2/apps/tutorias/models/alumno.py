from sqlalchemy import (
    BigInteger, Column, DateTime, ForeignKey, ForeignKeyConstraint,
    Integer, String, UniqueConstraint, Index,
)
from sqlalchemy.orm import relationship
from sqlalchemy.sql import text

from itcj2.models.base import Base


class AlumnoGrupo(Base):
    __tablename__ = "tutorias_alumnos_grupo"

    id = Column(BigInteger, primary_key=True)

    group_id = Column(BigInteger, nullable=False)
    student_id = Column(
        BigInteger,
        ForeignKey("core_users.id", onupdate="CASCADE", ondelete="RESTRICT"),
        nullable=False,
    )
    period_id = Column(
        Integer,
        ForeignKey("core_academic_periods.id", onupdate="CASCADE", ondelete="RESTRICT"),
        nullable=False,
    )

    status = Column(String(20), nullable=False, server_default=text("'ENROLLED'"))
    enrolled_at = Column(DateTime, nullable=False, server_default=text("NOW()"))
    created_at = Column(DateTime, nullable=False, server_default=text("NOW()"))

    grupo = relationship("Grupo", back_populates="alumnos")
    alumno = relationship("User")
    period = relationship("AcademicPeriod", viewonly=True)

    __table_args__ = (
        ForeignKeyConstraint(
            ["group_id", "period_id"],
            ["tutorias_grupos.id", "tutorias_grupos.period_id"],
            onupdate="CASCADE",
            ondelete="RESTRICT",
            name="fk_tutorias_alumno_grupo_periodo",
        ),
        UniqueConstraint(
            "student_id", "period_id",
            name="uq_tutorias_alumno_periodo",
        ),
        Index("ix_tutorias_alumnos_grupo", "group_id"),
    )

    def __repr__(self) -> str:
        return f"<AlumnoGrupo student={self.student_id} group={self.group_id}>"
