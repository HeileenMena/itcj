"""API de captura manual del historial academico de Tutorias."""

from fastapi import APIRouter, Depends, HTTPException, Path, Request
from pydantic import BaseModel, Field
from sqlalchemy.exc import SQLAlchemyError
from sqlalchemy.orm import Session

from sqlalchemy.exc import IntegrityError
from itcj2.apps.tutorias.services.historial_idempotencia_concurrencia_service import (
    es_conflicto_unico_idempotencia,
)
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


from itcj2.apps.tutorias.services.csrf_service import (
    verificar_csrf_historial,
    generar_identificador_recuperacion,
)
from itcj2.apps.tutorias.services.historial_idempotencia_service import (
    normalizar_clave_manual,
    calcular_huella_captura,
)
from itcj2.apps.tutorias.services.historial_recuperacion_service import (
    consultar_estado_recuperacion,
)

from itcj2.apps.tutorias.services.historial_idempotencia_consulta_service import (
    consultar_historial_por_clave,
    ConflictoIdempotenciaError,
)

router = APIRouter(
    prefix="/historial",
    tags=["Tutorias - Historial"],
)


class HistorialCrearRequest(BaseModel):
    student_id: int = Field(gt=0, strict=True)
    periodo_id: int = Field(gt=0, strict=True)
    datos: HistorialCaptura
    manual_request_key: str = Field(
        min_length=36,
        max_length=36,
        strict=True,
    )



class HistorialRecuperacionRequest(BaseModel):
    student_id: int = Field(gt=0, strict=True)
    periodo_id: int = Field(gt=0, strict=True)
    manual_request_key: str = Field(
        min_length=36,
        max_length=36,
        strict=True,
    )


@router.get("/recuperacion")
def consultar_recuperacion_historial_api(
    request: Request,
    student_id: int,
    periodo_id: int,
    manual_request_key: str,
    db: Session = Depends(get_db),
    user: dict = Depends(require_tutorias_history_create_api),
    _csrf: None = Depends(verificar_csrf_historial),
):
    """Consulta el estado sin exponer datos academicos."""
    referencia_sesion = generar_identificador_recuperacion(
        request
    )

    if referencia_sesion is None:
        raise HTTPException(
            status_code=403,
            detail="Sesion de captura no compatible.",
        )

    try:
        if student_id <= 0 or periodo_id <= 0:
            raise ValueError("Identificadores invalidos.")

        estado = consultar_estado_recuperacion(
            db=db,
            user_id=int(user["sub"]),
            student_id=student_id,
            periodo_id=periodo_id,
            manual_request_key=manual_request_key,
            manual_session_ref=referencia_sesion,
        )

        return {"status": estado}

    except PermissionError as exc:
        raise HTTPException(
            status_code=403,
            detail="No tienes permiso para consultar esta captura.",
        ) from exc

    except ValueError as exc:
        raise HTTPException(
            status_code=422,
            detail="Parametros de recuperacion invalidos.",
        ) from exc

    except SQLAlchemyError as exc:
        raise HTTPException(
            status_code=503,
            detail="No fue posible consultar la recuperacion.",
        ) from exc


@router.post("", status_code=201)
def registrar_historial_manual(
    payload: HistorialCrearRequest,
    request: Request,
    db: Session = Depends(get_db),
    user: dict = Depends(require_tutorias_history_create_api),
    _csrf: None = Depends(verificar_csrf_historial),
):
    """Registra una materia con autorizacion y auditoria."""

    referencia_sesion = generar_identificador_recuperacion(request)

    if referencia_sesion is None:
        raise HTTPException(
            status_code=403,
            detail='Sesion de captura no compatible.',
        )

    try:
        clave = normalizar_clave_manual(
            payload.manual_request_key
        )

        huella = calcular_huella_captura(
            student_id=payload.student_id,
            periodo_id=payload.periodo_id,
            datos=payload.datos,
        )

        registro = consultar_historial_por_clave(
            db=db,
            user_id=int(user["sub"]),
            student_id=payload.student_id,
            periodo_id=payload.periodo_id,
            manual_request_key=clave,
            manual_request_hash=huella,
            manual_session_ref=referencia_sesion,
        )

        if registro is None:
            registro = crear_historial_manual(
                db=db,
                user_id=int(user["sub"]),
                student_id=payload.student_id,
                periodo_id=payload.periodo_id,
                datos=payload.datos,
                manual_request_key=clave,
                manual_request_hash=huella,
                manual_session_ref=referencia_sesion,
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

    except ConflictoIdempotenciaError as exc:
        db.rollback()
        raise HTTPException(
            status_code=409,
            detail="La clave de idempotencia ya fue utilizada.",
        ) from exc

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

    except IntegrityError as exc:
        db.rollback()

        if not es_conflicto_unico_idempotencia(exc):
            raise HTTPException(
                status_code=503,
                detail="No fue posible guardar el historial academico.",
            ) from exc

        try:
            registro = consultar_historial_por_clave(
                db=db,
                user_id=int(user["sub"]),
                student_id=payload.student_id,
                periodo_id=payload.periodo_id,
                manual_request_key=clave,
                manual_request_hash=huella,
                manual_session_ref=referencia_sesion,
            )

            if registro is None:
                db.rollback()
                raise HTTPException(
                    status_code=503,
                    detail="No fue posible recuperar la captura.",
                )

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

        except ConflictoIdempotenciaError as conflicto:
            db.rollback()
            raise HTTPException(
                status_code=409,
                detail="La clave de idempotencia ya fue utilizada.",
            ) from conflicto

        except PermissionError as permiso:
            db.rollback()
            raise HTTPException(
                status_code=403,
                detail="No tienes permiso para capturar este historial.",
            ) from permiso

        except ValueError as invalido:
            db.rollback()
            raise HTTPException(
                status_code=422,
                detail="Datos de captura invalidos.",
            ) from invalido

        except SQLAlchemyError as error_db:
            db.rollback()
            raise HTTPException(
                status_code=503,
                detail="No fue posible recuperar la captura.",
            ) from error_db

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

