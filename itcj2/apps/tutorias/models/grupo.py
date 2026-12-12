from sqlalchemy import (
    BigInteger, Column, DateTime, ForeignKey, Integer, String,
    UniqueConstraint, Index,
)
from sqlalchemy.orm import relationship
from sqlalchemy.sql import text

from itcj2.models.base import Base


class Grupo(Base):
    __tablename__ = "tutorias_grupos"

    id = Column(BigInteger, primary_key=True)
    program_id = Column(
        Integer,
        ForeignKey("core_programs.id", onupdate="CASCADE", ondelete="RESTRICT"),
        nullable=False,
    )
    period_id = Column(
        Integer,
        ForeignKey("core_academic_periods.id", onupdate="CASCADE", ondelete="RESTRICT"),
        nullable=False,
    )
    code = Column(String(30), nullable=False)
    name = Column(String(100), nullable=True)
    status = Column(String(20), nullable=False, server_default=text("'ACTIVE'"))

    created_at = Column(DateTime, nullable=False, server_default=text("NOW()"))
    updated_at = Column(DateTime, nullable=False, server_default=text("NOW()"))

    program = relationship("Program")
    period = relationship("AcademicPeriod")
    alumnos = relationship("AlumnoGrupo", back_populates="grupo")
    asignaciones = relationship("AsignacionTutor", back_populates="grupo")

    __table_args__ = (
        UniqueConstraint(
            "program_id", "period_id", "code",
            name="uq_tutorias_grupo_programa_periodo_codigo",
        ),
        # Necesaria para la llave foranea compuesta de AlumnoGrupo.
        UniqueConstraint("id", "period_id", name="uq_tutorias_grupo_id_periodo"),
        Index("ix_tutorias_grupos_period_program", "period_id", "program_id"),
    )

    def __repr__(self) -> str:
        return f"<Grupo {self.code} periodo={self.period_id}>"
