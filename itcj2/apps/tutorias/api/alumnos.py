from fastapi import APIRouter, Depends, HTTPException
from sqlalchemy import text
from sqlalchemy.exc import SQLAlchemyError
from sqlalchemy.orm import Session

from itcj2.apps.tutorias.api.dependencies import get_db
from itcj2.apps.tutorias.auth import require_tutorias_students_api
from itcj2.apps.tutorias.services.access_scope_service import (
    get_tutorias_access_scope,
)
from itcj2.apps.tutorias.services.alumnos_service import (
    obtener_alumnos_tutor,
    obtener_alumnos_coordinador,
    obtener_alumnos_institucional,
)

router = APIRouter(prefix="/grupos", tags=["Tutorias - Alumnos"])


@router.get("/{grupo_id}/alumnos")
def listar_alumnos_grupo(
    grupo_id: int,
    db: Session = Depends(get_db),
    user: dict = Depends(require_tutorias_students_api),
):
    try:
        user_id = int(user["sub"])

        if grupo_id <= 0:
            raise ValueError("Identificador de grupo invalido.")

        alcance = get_tutorias_access_scope(
            db=db,
            user_id=user_id,
        )

        if alcance.scope not in (
            "tutor",
            "coordinator",
            "institutional",
        ):
            raise PermissionError("Alcance no autorizado.")

        periodo_id = db.execute(
            text("""
                SELECT period_id
                FROM tutorias_grupos
                WHERE id = :grupo_id
            """),
            {"grupo_id": grupo_id},
        ).scalar_one_or_none()

        if periodo_id is None:
            raise ValueError("Grupo no disponible.")

        if alcance.scope == "tutor":
            alumnos = obtener_alumnos_tutor(
                db=db,
                tutor_user_id=user_id,
                periodo_id=periodo_id,
                grupo_id=grupo_id,
            )

        elif alcance.scope == "coordinator":
            alumnos = obtener_alumnos_coordinador(
                db=db,
                coordinator_user_id=user_id,
                periodo_id=periodo_id,
                grupo_id=grupo_id,
            )

        else:
            alumnos = obtener_alumnos_institucional(
                db=db,
                periodo_id=periodo_id,
                grupo_id=grupo_id,
            )

        return {
            "grupo_id": grupo_id,
            "total": len(alumnos),
            "alumnos": alumnos,
        }

    except (PermissionError, ValueError) as exc:
        raise HTTPException(
            status_code=403,
            detail="No tienes acceso a este grupo.",
        ) from exc

    except SQLAlchemyError as exc:
        raise HTTPException(
            status_code=503,
            detail="No fue posible consultar los alumnos.",
        ) from exc
