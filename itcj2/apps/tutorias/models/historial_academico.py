
from sqlalchemy import (
    BigInteger, CheckConstraint, Column, DateTime, ForeignKey,
    Index, Integer, Numeric, String, Text,
)
from sqlalchemy.orm import relationship
from sqlalchemy.sql import text

from itcj2.models.base import Base


class HistorialAcademico(Base):
    __tablename__ = "tutorias_historial_academico"

    id = Column(BigInteger, primary_key=True)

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

    subject_code = Column(String(40), nullable=True)
    subject_name = Column(String(200), nullable=False)
    grade = Column(Numeric(6, 2), nullable=True)
    result = Column(String(20), nullable=True)

    # Tipo de evaluacion registrado mediante captura manual o importacion autorizada.
    evaluation_type = Column(String(30), nullable=True)

    # Número de cursada, calculado por alumno, materia y periodo.
    attempt_number = Column(Integer, nullable=True)

    source = Column(String(20), nullable=True)
    source_record_id = Column(String(100), nullable=True)

    # Huella estable para reconocer registros ya importados.
    import_key = Column(String(64), nullable=True)

    # Identificador y huella de una operacion de captura manual.
    manual_request_key = Column(String(64), nullable=True)
    manual_request_hash = Column(String(64), nullable=True)

    # Referencia opaca de la sesion que origino la captura manual.
    # Se deriva en el servidor; no contiene JWT, sid ni CSRF.
    manual_session_ref = Column(String(64), nullable=True)

    notes = Column(Text, nullable=True)

    recorded_at = Column(
        DateTime,
        nullable=False,
        server_default=text("NOW()"),
    )
    created_at = Column(
        DateTime,
        nullable=False,
        server_default=text("NOW()"),
    )
    created_by_id = Column(
        BigInteger,
        ForeignKey('core_users.id'),
        nullable=True,
    )
    updated_by_id = Column(
        BigInteger,
        ForeignKey('core_users.id'),
        nullable=True,
    )
    updated_at = Column(
        DateTime,
        nullable=False,
        server_default=text('NOW()'),
        onupdate=text('NOW()'),
    )

    alumno = relationship("User", foreign_keys=[student_id])
    period = relationship("AcademicPeriod")

    __table_args__ = (
        CheckConstraint(
            "attempt_number >= 1",
            name="ck_tutorias_historial_intento_positivo",
        ),
        Index(
            "ix_tutorias_historial_alumno_periodo",
            "student_id", "period_id",
        ),
        Index(
            "ix_tutorias_historial_materia",
            "student_id", "subject_code",
        ),
        Index(
            "uq_tutorias_historial_import_key",
            "import_key",
            unique=True,
        ),
        Index(
            "uq_tutorias_historial_manual_request_key",
            "manual_request_key",
            unique=True,
        ),
        CheckConstraint(
            "("
            "manual_request_key IS NULL "
            "AND manual_request_hash IS NULL"
            ") OR ("
            "manual_request_key IS NOT NULL "
            "AND manual_request_hash IS NOT NULL "
            "AND source = 'manual'"
            ")",
            name="ck_tutorias_historial_manual_request_pair",
        ),
    )

    def __repr__(self) -> str:
        return (
            f"<HistorialAcademico student={self.student_id} "
            f"subject={self.subject_code} attempt={self.attempt_number}>"
        )
