from datetime import datetime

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


def editar_historial_manual(
    db: Session,
    *,
    user_id: int,
    historial_id: int,
    datos: HistorialCaptura,
) -> HistorialAcademico:
    """Edita un historial manual tras autorizar su registro original.

    No permite cambiar estudiante, periodo ni auditoria de creacion.
    No ejecuta commit; la transaccion pertenece al llamador.
    """

    if not isinstance(datos, HistorialCaptura):
        raise TypeError(
            "Los datos deben validarse con HistorialCaptura."
        )

    if (
        isinstance(historial_id, bool)
        or not isinstance(historial_id, int)
        or historial_id <= 0
    ):
        raise ValueError("Identificador de historial invalido.")

    registro = (
        db.query(HistorialAcademico)
        .filter(HistorialAcademico.id == historial_id)
        .with_for_update()
        .one_or_none()
    )

    if registro is None:
        raise LookupError(
            "No se encontro el historial academico."
        )

    autorizar_captura_historial(
        db=db,
        user_id=user_id,
        student_id=registro.student_id,
        periodo_id=registro.period_id,
        permiso="tutorias.history.edit",
    )

    if registro.source != "manual":
        raise PermissionError(
            "Solo se permite editar historiales de captura manual."
        )

    valores = datos.model_dump()

    registro.subject_code = valores["subject_code"]
    registro.subject_name = valores["subject_name"]
    registro.grade = valores["grade"]
    registro.result = valores["result"]
    registro.evaluation_type = valores["evaluation_type"]
    registro.attempt_number = valores["attempt_number"]
    registro.notes = valores["notes"]

    registro.updated_by_id = user_id
    registro.updated_at = datetime.utcnow()

    return registro
