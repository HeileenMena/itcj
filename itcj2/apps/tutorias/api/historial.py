"""API de captura manual del historial academico de Tutorias."""

from itcj2.apps.tutorias.services.historial_sesion_service import verificar_sesion_historial



import time
import hmac

from itcj2.config import get_settings
from sqlalchemy import select
from pydantic import ConfigDict

from itcj2.apps.tutorias.models.historial_academico import HistorialAcademico
from itcj2.apps.tutorias.models.historial_cancelacion import HistorialCancelacion

from itcj2.apps.tutorias.services.captura_access_service import (
    autorizar_captura_historial,
)

from itcj2.apps.tutorias.services.historial_bloqueo_service import (
    adquirir_bloqueo_historial_manual,
)

from itcj2.apps.tutorias.services.historial_intencion_service import (
    emitir_intencion_historial,
    clasificar_intencion_historial,
)

from itcj2.apps.tutorias.services.historial_cancelacion_service import (
    cancelar_historial_manual,
    ConflictoCancelacionHistorialError,
    InconsistenciaCancelacionHistorialError,
)


from fastapi import APIRouter, Depends, HTTPException, Path, Request
from fastapi.exceptions import RequestValidationError
from fastapi.routing import APIRoute
from fastapi.responses import JSONResponse
from pydantic import BaseModel, Field
from sqlalchemy.exc import SQLAlchemyError
from sqlalchemy.orm import Session

from sqlalchemy.exc import IntegrityError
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
    ConflictoIdempotenciaError,
)

router = APIRouter(
    prefix="/historial",
    tags=["Tutorias - Historial"],
)



class _RutaHistorialProtegida(APIRoute):

    def get_route_handler(self):
        manejador = super().get_route_handler()

        async def manejar(request: Request):
            request.state.suppress_refresh = True

            try:
                respuesta = await manejador(request)

            except RequestValidationError:
                respuesta = JSONResponse(
                    status_code=422,
                    content={
                        "detail": "Datos de solicitud invalidos."
                    },
                )

            except HTTPException as exc:
                encabezados = dict(exc.headers or {})

                respuesta = JSONResponse(
                    status_code=exc.status_code,
                    content={"detail": exc.detail},
                    headers=encabezados,
                )

            respuesta.headers["Cache-Control"] = "no-store"
            respuesta.headers["Pragma"] = "no-cache"

            return respuesta

        return manejar



class HistorialCrearRequest(BaseModel):
    model_config = ConfigDict(extra="forbid")

    student_id: int = Field(
        gt=0, le=9223372036854775807, strict=True
    )
    periodo_id: int = Field(
        gt=0, le=2147483647, strict=True
    )
    datos: HistorialCaptura
    manual_request_key: str = Field(
        min_length=36,
        max_length=36,
        strict=True,
    )

    comprobante: str = Field(
        min_length=1, max_length=128, strict=True
    )


class HistorialIntencionRequest(BaseModel):
    model_config = ConfigDict(extra="forbid")

    student_id: int = Field(
        gt=0, le=9223372036854775807, strict=True
    )
    periodo_id: int = Field(
        gt=0, le=2147483647, strict=True
    )


class HistorialEstadoProtegidoRequest(HistorialIntencionRequest):
    manual_request_key: str = Field(
        min_length=36, max_length=36, strict=True
    )
    comprobante: str = Field(
        min_length=1, max_length=128, strict=True
    )


def _secreto_intencion_historial() -> bytes:
    secreto = str(
        get_settings().SECRET_KEY
    ).encode("utf-8")

    if len(secreto) < 32:
        raise RuntimeError(
            "Configuracion criptografica insuficiente."
        )

    return secreto



from itcj2.apps.tutorias.services.historial_sesion_service import (
    verificar_vinculacion_sesion_historial,
)

def _identidad_intencion_historial(
    request, user_id, datos, db
):
    if verificar_sesion_historial(request, db) != user_id:
        raise PermissionError('Identidad de sesion incompatible.')

    referencia = generar_identificador_recuperacion(
        request
    )

    if not referencia:
        raise PermissionError(
            "Sesion no disponible."
        )

    verificar_vinculacion_sesion_historial(
        request,
        db,
        user_id=user_id,
        manual_session_ref=referencia,
    )

    return {
        "user_id": user_id,
        "student_id": datos.student_id,
        "periodo_id": datos.periodo_id,
        "manual_session_ref": referencia,
    }


def _autorizar_intencion_historial(db, identidad):
    autorizar_captura_historial(
        db=db,
        user_id=identidad["user_id"],
        student_id=identidad["student_id"],
        periodo_id=identidad["periodo_id"],
        permiso="tutorias.history.create",
    )


def _consultar_estado_protegido(
    db, identidad, clave, comprobante, request
):
    user_id = identidad["user_id"]
    if verificar_vinculacion_sesion_historial(request, db, user_id=user_id, manual_session_ref=identidad["manual_session_ref"]) != user_id:
        raise PermissionError('Identidad de sesion incompatible.')

    estado = clasificar_intencion_historial(
        secreto=_secreto_intencion_historial(),
        manual_request_key=clave,
        comprobante=comprobante,
        ahora=int(time.time()),
        **identidad,
    )

    if estado not in ("valid", "expired"):
        raise PermissionError(
            "Comprobante no autorizado."
        )

    if db.new or db.dirty or db.deleted:
        raise RuntimeError(
            "Sesion ORM no disponible."
        )

    clave = normalizar_clave_manual(clave)

    with db.no_autoflush:
        _autorizar_intencion_historial(
            db, identidad
        )

        if db.new or db.dirty or db.deleted:
            raise RuntimeError(
                "Cambios pendientes despues de autorizar."
            )

        adquirir_bloqueo_historial_manual(
            db,
            manual_request_key=clave,
        )
        if verificar_vinculacion_sesion_historial(request, db, user_id=user_id, manual_session_ref=identidad["manual_session_ref"], proteger_transaccion=True) != user_id:
            raise PermissionError('Identidad de sesion incompatible.')

        if db.new or db.dirty or db.deleted:
            raise RuntimeError(
                "Cambios pendientes despues del bloqueo."
            )

        _autorizar_intencion_historial(
            db, identidad
        )

        if db.new or db.dirty or db.deleted:
            raise RuntimeError(
                "Cambios pendientes inesperados."
            )

        historial = db.execute(
            select(HistorialAcademico)
            .where(
                HistorialAcademico.manual_request_key
                == clave
            )
            .execution_options(populate_existing=True)
        ).scalar_one_or_none()

        if db.new or db.dirty or db.deleted:
            raise RuntimeError(
                "Cambios pendientes durante la consulta."
            )

        cancelacion = db.execute(
            select(HistorialCancelacion)
            .where(
                HistorialCancelacion.manual_request_key
                == clave
            )
            .execution_options(populate_existing=True)
        ).scalar_one_or_none()

        if db.new or db.dirty or db.deleted:
            raise RuntimeError(
                "Cambios pendientes inesperados."
            )

    if verificar_vinculacion_sesion_historial(request, db, user_id=user_id, manual_session_ref=identidad["manual_session_ref"]) != user_id:
        raise PermissionError('Identidad de sesion incompatible.')

    if historial is not None and cancelacion is not None:
        raise InconsistenciaCancelacionHistorialError(
            "Estado persistente contradictorio."
        )

    registro = (
        historial
        if historial is not None
        else cancelacion
    )

    if registro is None:
        return "not_found"

    if (
        registro.created_by_id != identidad["user_id"]
        or registro.student_id != identidad["student_id"]
        or registro.period_id != identidad["periodo_id"]
        or not isinstance(registro.manual_session_ref, str)
        or not registro.manual_session_ref.isascii()
        or not hmac.compare_digest(
            registro.manual_session_ref,
            identidad["manual_session_ref"],
        )
    ):
        raise ConflictoCancelacionHistorialError(
            "Identidad persistente incompatible."
        )

    if historial is not None:
        if historial.source != "manual":
            raise ConflictoCancelacionHistorialError(
                "Origen incompatible."
            )

        return "confirmed"

    return "cancelled"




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


def registrar_historial_manual(payload: HistorialCrearRequest, request: Request, db: Session=Depends(get_db), user: dict=Depends(require_tutorias_history_create_api), _csrf: None=Depends(verificar_csrf_historial)):
    """Registra una materia con autorizacion y auditoria."""
    try:
        user_id = verificar_sesion_historial(request, db)
        if user_id != int(user['sub']):
            raise HTTPException(status_code=401, detail='Sesion no valida.')
        referencia_sesion = generar_identificador_recuperacion(request)
        if referencia_sesion is None:
            raise HTTPException(status_code=403, detail='Sesion de captura no compatible.')
        clave = normalizar_clave_manual(payload.manual_request_key)
        huella = calcular_huella_captura(student_id=payload.student_id, periodo_id=payload.periodo_id, datos=payload.datos)
        registro = crear_historial_manual(db=db, user_id=int(user['sub']), student_id=payload.student_id, periodo_id=payload.periodo_id, datos=payload.datos, manual_request_key=clave, manual_request_hash=huella, manual_session_ref=referencia_sesion, comprobante=payload.comprobante, secreto_intencion=_secreto_intencion_historial(), request=request)
        db.flush()
        respuesta = {'id': registro.id, 'student_id': registro.student_id, 'periodo_id': registro.period_id, 'subject_code': registro.subject_code, 'subject_name': registro.subject_name, 'grade': registro.grade, 'result': registro.result, 'evaluation_type': registro.evaluation_type, 'attempt_number': registro.attempt_number, 'notes': registro.notes, 'source': registro.source, 'created_by_id': registro.created_by_id, 'updated_by_id': registro.updated_by_id}
        db.commit()
        return respuesta
    except ConflictoIdempotenciaError as exc:
        db.rollback()
        raise HTTPException(status_code=409, detail='La clave de idempotencia ya fue utilizada.') from exc
    except HTTPException:
        db.rollback()
        raise
    except PermissionError as exc:
        db.rollback()
        raise HTTPException(status_code=403, detail='No tienes permiso para capturar este historial.') from exc
    except ValueError as exc:
        db.rollback()
        raise HTTPException(status_code=422, detail='Datos de captura invalidos.') from exc
    except IntegrityError as exc:
        db.rollback()
        raise HTTPException(status_code=503, detail='No fue posible confirmar la captura. Consulte su recuperacion.')
    except SQLAlchemyError as exc:
        db.rollback()
        raise HTTPException(status_code=503, detail='No fue posible guardar el historial academico.') from exc
    except RuntimeError:
        db.rollback()
        raise HTTPException(status_code=503, detail='No fue posible confirmar la captura.')

def emitir_intencion_historial_api(payload: HistorialIntencionRequest, request: Request, db: Session=Depends(get_db), user: dict=Depends(require_tutorias_history_create_api), _csrf: None=Depends(verificar_csrf_historial)):
    try:
        identidad = _identidad_intencion_historial(request, int(user['sub']), payload, db)
        if db.new or db.dirty or db.deleted:
            raise RuntimeError("Sesion ORM no disponible.")

        with db.no_autoflush:
            _autorizar_intencion_historial(db, identidad)

        if db.new or db.dirty or db.deleted:
            raise RuntimeError("Cambios pendientes inesperados.")

        user_id = identidad["user_id"]
        if verificar_sesion_historial(request, db) != user_id:
            raise PermissionError('Identidad de sesion incompatible.')
        verificar_vinculacion_sesion_historial(
            request,
            db,
            user_id=user_id,
            manual_session_ref=identidad["manual_session_ref"],
        )

        clave, comprobante = emitir_intencion_historial(
            secreto=_secreto_intencion_historial(),
            ahora=int(time.time()),
            **identidad,
        )

        respuesta = {
            "manual_request_key": clave,
            "comprobante": comprobante,
        }
        db.rollback()
        return respuesta

    except HTTPException:
        db.rollback()
        raise
    except PermissionError:
        db.rollback()
        raise HTTPException(
            status_code=403,
            detail="Operacion no autorizada."
        )
    except ConflictoCancelacionHistorialError:
        db.rollback()
        raise HTTPException(
            status_code=409,
            detail="Conflicto de solicitud."
        )
    except ValueError:
        db.rollback()
        raise HTTPException(
            status_code=422,
            detail="Solicitud invalida."
        )
    except (SQLAlchemyError, RuntimeError):
        db.rollback()
        raise HTTPException(
            status_code=503,
            detail="No fue posible confirmar la operacion."
        )


def consultar_recuperacion_protegida_api(payload: HistorialEstadoProtegidoRequest, request: Request, db: Session=Depends(get_db), user: dict=Depends(require_tutorias_history_create_api), _csrf: None=Depends(verificar_csrf_historial)):
    try:
        identidad = _identidad_intencion_historial(request, int(user['sub']), payload, db)
        estado = _consultar_estado_protegido(
            db,
            identidad,
            payload.manual_request_key,
            payload.comprobante,
            request,
        )

        respuesta = {"status": estado}
        db.rollback()
        return respuesta

    except HTTPException:
        db.rollback()
        raise
    except PermissionError:
        db.rollback()
        raise HTTPException(
            status_code=403,
            detail="Operacion no autorizada."
        )
    except ConflictoCancelacionHistorialError:
        db.rollback()
        raise HTTPException(
            status_code=409,
            detail="Conflicto de solicitud."
        )
    except ValueError:
        db.rollback()
        raise HTTPException(
            status_code=422,
            detail="Solicitud invalida."
        )
    except (SQLAlchemyError, RuntimeError):
        db.rollback()
        raise HTTPException(
            status_code=503,
            detail="No fue posible confirmar la operacion."
        )


def cancelar_historial_manual_api(payload: HistorialEstadoProtegidoRequest, request: Request, db: Session=Depends(get_db), user: dict=Depends(require_tutorias_history_create_api), _csrf: None=Depends(verificar_csrf_historial)):
    try:
        identidad = _identidad_intencion_historial(request, int(user['sub']), payload, db)
        estado = cancelar_historial_manual(
            db,
            manual_request_key=payload.manual_request_key,
            comprobante=payload.comprobante,
            secreto_intencion=_secreto_intencion_historial(),
            ahora=int(time.time()),
            request=request,
            **identidad,
        )

        respuesta = {"status": estado}
        db.commit()
        return respuesta

    except HTTPException:
        db.rollback()
        raise
    except PermissionError:
        db.rollback()
        raise HTTPException(
            status_code=403,
            detail="Operacion no autorizada."
        )
    except ConflictoCancelacionHistorialError:
        db.rollback()
        raise HTTPException(
            status_code=409,
            detail="Conflicto de solicitud."
        )
    except ValueError:
        db.rollback()
        raise HTTPException(
            status_code=422,
            detail="Solicitud invalida."
        )
    except (SQLAlchemyError, RuntimeError):
        db.rollback()
        raise HTTPException(
            status_code=503,
            detail="No fue posible confirmar la operacion."
        )



# Register protected POST operations directly on the main router.
# Preserve the original empty relative capture path.

router.add_api_route(
    "",
    registrar_historial_manual,
    methods=["POST"],
    status_code=201,
    route_class_override=_RutaHistorialProtegida,
)

router.add_api_route(
    "/intencion",
    emitir_intencion_historial_api,
    methods=["POST"],
    route_class_override=_RutaHistorialProtegida,
)

router.add_api_route(
    "/recuperacion",
    consultar_recuperacion_protegida_api,
    methods=["POST"],
    route_class_override=_RutaHistorialProtegida,
)

router.add_api_route(
    "/cancelacion",
    cancelar_historial_manual_api,
    methods=["POST"],
    route_class_override=_RutaHistorialProtegida,
)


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

