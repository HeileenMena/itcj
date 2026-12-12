"""Cancelacion persistente de solicitudes de captura manual."""

from fastapi import Request
from itcj2.apps.tutorias.services.historial_sesion_service import verificar_vinculacion_sesion_historial

import hmac
import re
from typing import Literal
from sqlalchemy import select
from sqlalchemy.orm import Session
from itcj2.apps.tutorias.models.historial_academico import HistorialAcademico
from itcj2.apps.tutorias.models.historial_cancelacion import HistorialCancelacion
from itcj2.apps.tutorias.services.captura_access_service import autorizar_captura_historial
from itcj2.apps.tutorias.services.historial_bloqueo_service import adquirir_bloqueo_historial_manual
from itcj2.apps.tutorias.services.historial_idempotencia_service import normalizar_clave_manual
from itcj2.apps.tutorias.services.historial_intencion_service import clasificar_intencion_historial

class ConflictoCancelacionHistorialError(Exception):
    """La solicitud no coincide con la identidad autorizada."""

class InconsistenciaCancelacionHistorialError(RuntimeError):
    """Existen estados persistentes incompatibles."""

def _validar_identidad(*, user_id: int, student_id: int, periodo_id: int, manual_session_ref: str) -> None:
    for identificador in (user_id, student_id, periodo_id):
        if type(identificador) is not int or identificador <= 0:
            raise ValueError('Identificador invalido.')
    if not isinstance(manual_session_ref, str) or re.fullmatch('[0-9a-f]{64}', manual_session_ref) is None:
        raise ValueError('Referencia de sesion invalida.')

def _coincide_identidad(registro, *, user_id: int, student_id: int, periodo_id: int, manual_session_ref: str) -> bool:
    referencia = registro.manual_session_ref
    return registro.created_by_id == user_id and registro.student_id == student_id and (registro.period_id == periodo_id) and isinstance(referencia, str) and (re.fullmatch('[0-9a-f]{64}', referencia) is not None) and hmac.compare_digest(referencia, manual_session_ref)

def cancelar_historial_manual(db: Session, *, user_id: int, student_id: int, periodo_id: int, manual_request_key: str, manual_session_ref: str, comprobante: str, secreto_intencion: bytes, ahora: int, request: Request) -> Literal['confirmed', 'cancelled']:
    """Prepara una cancelacion bajo bloqueo transaccional.

    La referencia de sesion debe derivarse en el servidor.
    El llamador debe confirmar la transaccion antes de responder.
    No elimina ni modifica registros de historial existentes.
    """
    if verificar_vinculacion_sesion_historial(request, db, user_id=user_id, manual_session_ref=manual_session_ref) != user_id:
        raise PermissionError('Identidad de sesion incompatible.')

    estado_intencion = clasificar_intencion_historial(secreto=secreto_intencion, manual_request_key=manual_request_key, comprobante=comprobante, user_id=user_id, student_id=student_id, periodo_id=periodo_id, manual_session_ref=manual_session_ref, ahora=ahora)
    if estado_intencion not in ('valid', 'expired'):
        raise PermissionError('Intencion de cancelacion no autorizada.')
    if db.new or db.dirty or db.deleted:
        raise RuntimeError('La sesion contiene cambios pendientes.')
    _validar_identidad(user_id=user_id, student_id=student_id, periodo_id=periodo_id, manual_session_ref=manual_session_ref)
    clave = normalizar_clave_manual(manual_request_key)
    with db.no_autoflush:
        autorizar_captura_historial(db, user_id=user_id, student_id=student_id, periodo_id=periodo_id, permiso='tutorias.history.create')
        if db.new or db.dirty or db.deleted:
            raise RuntimeError('La autorizacion dejo cambios pendientes.')
        adquirir_bloqueo_historial_manual(db, manual_request_key=clave)
        if db.new or db.dirty or db.deleted:
            raise RuntimeError('La autorizacion dejo cambios pendientes.')
        if verificar_vinculacion_sesion_historial(request, db, user_id=user_id, manual_session_ref=manual_session_ref, proteger_transaccion=True) != user_id:
            raise PermissionError('Identidad de sesion incompatible.')

        # Revalidar permisos despues de adquirir el bloqueo.
        autorizar_captura_historial(db, user_id=user_id, student_id=student_id, periodo_id=periodo_id, permiso='tutorias.history.create')
        if db.new or db.dirty or db.deleted:
            raise RuntimeError('La autorizacion dejo cambios pendientes.')
        historial = db.execute(select(HistorialAcademico).where(HistorialAcademico.manual_request_key == clave).execution_options(populate_existing=True)).scalar_one_or_none()
        cancelacion = db.execute(select(HistorialCancelacion).where(HistorialCancelacion.manual_request_key == clave).execution_options(populate_existing=True)).scalar_one_or_none()
        if db.new or db.dirty or db.deleted:
            raise RuntimeError('Cambios pendientes durante cancelacion.')
    if historial is not None and cancelacion is not None:
        raise InconsistenciaCancelacionHistorialError('Estados persistentes incompatibles.')
    identidad = {'user_id': user_id, 'student_id': student_id, 'periodo_id': periodo_id, 'manual_session_ref': manual_session_ref}
    if historial is not None:
        if historial.source != 'manual' or not _coincide_identidad(historial, **identidad):
            raise ConflictoCancelacionHistorialError('La solicitud no puede cancelarse.')
        if verificar_vinculacion_sesion_historial(request, db, user_id=user_id, manual_session_ref=manual_session_ref) != user_id:
            raise PermissionError('Identidad de sesion incompatible.')
        return 'confirmed'
    if cancelacion is not None:
        if not _coincide_identidad(cancelacion, **identidad):
            raise ConflictoCancelacionHistorialError('La solicitud no puede cancelarse.')
        if verificar_vinculacion_sesion_historial(request, db, user_id=user_id, manual_session_ref=manual_session_ref) != user_id:
            raise PermissionError('Identidad de sesion incompatible.')
        return 'cancelled'
    cancelacion = HistorialCancelacion(manual_request_key=clave, student_id=student_id, period_id=periodo_id, created_by_id=user_id, manual_session_ref=manual_session_ref)
    if db.new or db.dirty or db.deleted:
        raise RuntimeError('Cambios pendientes antes de cancelar.')
    if verificar_vinculacion_sesion_historial(request, db, user_id=user_id, manual_session_ref=manual_session_ref) != user_id:
        raise PermissionError('Identidad de sesion incompatible.')
    db.add(cancelacion)
    db.flush()
    return 'cancelled'
