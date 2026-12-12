
from fastapi import Request
from itcj2.apps.tutorias.services.historial_sesion_service import verificar_vinculacion_sesion_historial

from datetime import datetime
import re

"""Servicio de escritura manual del historial academico."""

import time

from sqlalchemy import select
from sqlalchemy.orm import Session

from itcj2.apps.tutorias.models.historial_cancelacion import (
    HistorialCancelacion,
)
from itcj2.apps.tutorias.services.historial_bloqueo_service import (
    adquirir_bloqueo_historial_manual,
)
from itcj2.apps.tutorias.services.historial_intencion_service import (
    clasificar_intencion_historial,
)
from itcj2.apps.tutorias.services.historial_idempotencia_consulta_service import (
    consultar_historial_por_clave,
    ConflictoIdempotenciaError,
)
from itcj2.apps.tutorias.services.historial_cancelacion_service import (
    InconsistenciaCancelacionHistorialError,
)

from itcj2.apps.tutorias.models.historial_academico import (
    HistorialAcademico,
)
from itcj2.apps.tutorias.schemas.historial_captura import (
    HistorialCaptura,
)
from itcj2.apps.tutorias.services.captura_access_service import (
    autorizar_captura_historial,
)


class SolicitudHistorialCanceladaError(
    ConflictoIdempotenciaError
):
    """Una solicitud cancelada no puede crear un historial."""


def crear_historial_manual(
    db: Session,
    *,
    user_id: int,
    student_id: int,
    periodo_id: int,
    datos: HistorialCaptura,
    manual_request_key: str,
    manual_request_hash: str,
    manual_session_ref: str,
    comprobante: str,
    secreto_intencion: bytes,
    request: Request,
) -> HistorialAcademico:
    """Prepara y agrega un historial manual autorizado.

    No ejecuta commit. La transaccion pertenece al llamador.
    """

    if verificar_vinculacion_sesion_historial(request, db, user_id=user_id, manual_session_ref=manual_session_ref) != user_id:
        raise PermissionError('Identidad de sesion incompatible.')

    if not isinstance(datos, HistorialCaptura):
        raise TypeError(
            "Los datos deben validarse con HistorialCaptura."
        )

    from itcj2.apps.tutorias.services.historial_idempotencia_service import (
        normalizar_clave_manual,
        calcular_huella_captura,
    )

    manual_request_key = normalizar_clave_manual(
        manual_request_key
    )

    huella_esperada = calcular_huella_captura(
        student_id=student_id,
        periodo_id=periodo_id,
        datos=datos,
    )

    if manual_request_hash != huella_esperada:
        raise ValueError(
            "La huella de captura no coincide con los datos."
        )

    # Referencia derivada en el servidor de la sesion autenticada.
    # No aceptar JWT, sid ni identificadores enviados por el cliente.
    if (
        not isinstance(manual_session_ref, str)
        or re.fullmatch(r'[0-9a-f]{64}', manual_session_ref) is None
    ):
        raise ValueError(
            'Referencia de sesion invalida o ausente.'
        )

    identidad = {
        "user_id": user_id,
        "student_id": student_id,
        "periodo_id": periodo_id,
        "manual_session_ref": manual_session_ref,
    }

    def verificar_intencion():
        estado = clasificar_intencion_historial(
            secreto=secreto_intencion,
            manual_request_key=manual_request_key,
            comprobante=comprobante,
            ahora=int(time.time()),
            **identidad,
        )

        if estado != "valid":
            raise PermissionError(
                "Intencion de captura no autorizada o vencida."
            )

    def verificar_sesion_limpia():
        if db.new or db.dirty or db.deleted:
            raise RuntimeError(
                "La sesion contiene cambios pendientes."
            )

    def autorizar():
        autorizar_captura_historial(
            db=db,
            user_id=user_id,
            student_id=student_id,
            periodo_id=periodo_id,
            permiso="tutorias.history.create",
        )

    verificar_intencion()
    verificar_sesion_limpia()

    with db.no_autoflush:
        autorizar()
        verificar_sesion_limpia()

        adquirir_bloqueo_historial_manual(
            db,
            manual_request_key=manual_request_key,
        )

        if verificar_vinculacion_sesion_historial(request, db, user_id=user_id, manual_session_ref=manual_session_ref, proteger_transaccion=True) != user_id:
            raise PermissionError('Identidad de sesion incompatible.')

        # La espera del bloqueo puede consumir la vigencia.
        verificar_intencion()
        autorizar()
        verificar_sesion_limpia()

        historial = db.execute(
            select(HistorialAcademico)
            .where(
                HistorialAcademico.manual_request_key
                == manual_request_key
            )
            .execution_options(populate_existing=True)
        ).scalar_one_or_none()

        cancelacion = db.execute(
            select(HistorialCancelacion)
            .where(
                HistorialCancelacion.manual_request_key
                == manual_request_key
            )
            .execution_options(populate_existing=True)
        ).scalar_one_or_none()

        verificar_sesion_limpia()

        if historial is not None and cancelacion is not None:
            raise InconsistenciaCancelacionHistorialError(
                "Estados persistentes incompatibles."
            )

        if cancelacion is not None:
            raise SolicitudHistorialCanceladaError(
                "La solicitud no puede registrarse."
            )

        if historial is not None:
            existente = consultar_historial_por_clave(
                db=db,
                manual_request_key=manual_request_key,
                manual_request_hash=manual_request_hash,
                **identidad,
            )

            verificar_sesion_limpia()
            verificar_intencion()

            if existente is None:
                raise InconsistenciaCancelacionHistorialError(
                    "Estado persistente inesperado."
                )

            if verificar_vinculacion_sesion_historial(request, db, user_id=user_id, manual_session_ref=manual_session_ref) != user_id:
                raise PermissionError('Identidad de sesion incompatible.')
            return existente

    verificar_sesion_limpia()
    verificar_intencion()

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
        manual_request_key=manual_request_key,
        manual_request_hash=manual_request_hash,
        manual_session_ref=manual_session_ref,
        created_by_id=user_id,
        updated_by_id=user_id,
    )

    verificar_sesion_limpia()
    verificar_intencion()

    if verificar_vinculacion_sesion_historial(request, db, user_id=user_id, manual_session_ref=manual_session_ref) != user_id:
        raise PermissionError('Identidad de sesion incompatible.')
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
