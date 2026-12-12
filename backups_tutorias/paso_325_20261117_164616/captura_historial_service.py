"""Servicio de escritura manual del historial academico."""

from sqlalchemy.orm import Session

from itcj2.apps.tutorias.models.historial_academico import (
    HistorialAcademico,
)
from itcj2.apps.tutorias.schemas.historial_captura import (
    HistorialCaptura,
)
from itcj2.apps.tutorias.services.captura_access_service import (
    autorizar_captura_historial,
)


def crear_historial_manual(
    db: Session,
    *,
    user_id: int,
    student_id: int,
    periodo_id: int,
    datos: HistorialCaptura,
) -> HistorialAcademico:
    """Prepara y agrega un historial manual autorizado.

    No ejecuta commit. La transaccion pertenece al llamador.
    """

    if not isinstance(datos, HistorialCaptura):
        raise TypeError(
            "Los datos deben validarse con HistorialCaptura."
        )

    autorizar_captura_historial(
        db=db,
        user_id=user_id,
        student_id=student_id,
        periodo_id=periodo_id,
        permiso="tutorias.history.create",
    )

    valores = datos.model_dump()

    registro = HistorialAcademico(
        student_id=student_id,
        period_id=periodo_id,
        subject_code=valores["subject_code"],
        subject_name=valores["subject_name"],
        grade=valores["grade"],
        result=valores["result"],
        evaluation_type=valores["evaluation_type"],
        attempt_number=valores["attempt_number"],
        notes=valores["notes"],
        source="manual",
        created_by_id=user_id,
        updated_by_id=user_id,
    )

    db.add(registro)

    return registro
