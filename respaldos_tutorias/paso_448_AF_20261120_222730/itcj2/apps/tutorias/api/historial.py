"""API de captura manual del historial academico de Tutorias."""

from fastapi import APIRouter, Depends, HTTPException, Path
from pydantic import BaseModel, Field
from sqlalchemy.exc import SQLAlchemyError
from sqlalchemy.orm import Session

from itcj2.apps.tutorias.api.dependencies import get_db
from itcj2.apps.tutorias.auth import (
    require_tutorias_history_create_api,
    require_tutorias_history_edit_api,
)
from itcj2.apps.tutorias.schemas.historial_captura import (
    HistorialCaptura,
)
from itcj2.apps.tutorias.services.captura_historial_service import (
    crear_historial_manual,
    editar_historial_manual,
)


from itcj2.apps.tutorias.services.csrf_service import verificar_csrf_historial

router = APIRouter(
    prefix="/historial",
    tags=["Tutorias - Historial"],
)


class HistorialCrearRequest(BaseModel):
    student_id: int = Field(gt=0, strict=True)
    periodo_id: int = Field(gt=0, strict=True)
    datos: HistorialCaptura


@router.post("", status_code=201)
def registrar_historial_manual(
    payload: HistorialCrearRequest,
    db: Session = Depends(get_db),
    user: dict = Depends(require_tutorias_history_create_api),
    _csrf: None = Depends(verificar_csrf_historial),
):
    """Registra una materia con autorizacion y auditoria."""

    try:
        registro = crear_historial_manual(
            db=db,
            user_id=int(user["sub"]),
            student_id=payload.student_id,
            periodo_id=payload.periodo_id,
            datos=payload.datos,
        )

        db.flush()

        respuesta = {
            "id": registro.id,
            "student_id": registro.student_id,
            "periodo_id": registro.period_id,
            "subject_code": registro.subject_code,
            "subject_name": registro.subject_name,
            "grade": registro.grade,
            "result": registro.result,
            "evaluation_type": registro.evaluation_type,
            "attempt_number": registro.attempt_number,
            "notes": registro.notes,
            "source": registro.source,
            "created_by_id": registro.created_by_id,
            "updated_by_id": registro.updated_by_id,
        }

        db.commit()

        return respuesta

    except PermissionError as exc:
        db.rollback()
        raise HTTPException(
            status_code=403,
            detail="No tienes permiso para capturar este historial.",
        ) from exc

    except ValueError as exc:
        db.rollback()
        raise HTTPException(
            status_code=422,
            detail="Datos de captura invalidos.",
        ) from exc

    except SQLAlchemyError as exc:
        db.rollback()
        raise HTTPException(
            status_code=503,
            detail="No fue posible guardar el historial academico.",
        ) from exc


@router.put("/{historial_id}")
def editar_historial_manual_api(
    datos: HistorialCaptura,
    historial_id: int = Path(gt=0),
    db: Session = Depends(get_db),
    user: dict = Depends(require_tutorias_history_edit_api),
    _csrf: None = Depends(verificar_csrf_historial),
):
    """Edita exclusivamente un historial manual autorizado."""

    try:
        registro = editar_historial_manual(
            db=db,
            user_id=int(user["sub"]),
            historial_id=historial_id,
            datos=datos,
        )

        db.flush()

        respuesta = {
            "id": registro.id,
            "student_id": registro.student_id,
            "periodo_id": registro.period_id,
            "subject_code": registro.subject_code,
            "subject_name": registro.subject_name,
            "grade": registro.grade,
            "result": registro.result,
            "evaluation_type": registro.evaluation_type,
            "attempt_number": registro.attempt_number,
            "notes": registro.notes,
            "source": registro.source,
            "created_by_id": registro.created_by_id,
            "updated_by_id": registro.updated_by_id,
            "updated_at": registro.updated_at,
        }

        db.commit()

        return respuesta

    except LookupError as exc:
        db.rollback()
        raise HTTPException(
            status_code=404,
            detail="No se encontro el historial solicitado.",
        ) from exc

    except PermissionError as exc:
        db.rollback()
        raise HTTPException(
            status_code=403,
            detail="No tienes permiso para editar este historial.",
        ) from exc

    except ValueError as exc:
        db.rollback()
        raise HTTPException(
            status_code=422,
            detail="Datos de edicion invalidos.",
        ) from exc

    except SQLAlchemyError as exc:
        db.rollback()
        raise HTTPException(
            status_code=503,
            detail="No fue posible actualizar el historial academico.",
        ) from exc

