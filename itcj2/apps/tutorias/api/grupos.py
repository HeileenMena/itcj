from fastapi import APIRouter, Depends, HTTPException, Query
from sqlalchemy.exc import SQLAlchemyError
from sqlalchemy.orm import Session

from itcj2.apps.tutorias.api.dependencies import get_db
from itcj2.apps.tutorias.auth import require_tutorias_groups_api
from itcj2.apps.tutorias.services.access_scope_service import get_tutorias_access_scope
from itcj2.apps.tutorias.services.grupos_service import (
    obtener_grupos_tutor,
    obtener_grupos_coordinador,
    obtener_grupos_institucional,
)

router = APIRouter(prefix="/grupos", tags=["Tutorias - Grupos"])


@router.get("")
def listar_grupos(
    periodo_id: int | None = Query(default=None, ge=1),
    db: Session = Depends(get_db),
    user: dict = Depends(require_tutorias_groups_api),
):
    try:
        user_id = int(user["sub"])

        alcance = get_tutorias_access_scope(
            db=db,
            user_id=user_id,
        )

        if alcance.scope == "tutor":
            grupos = obtener_grupos_tutor(
                db=db,
                tutor_user_id=user_id,
                periodo_id=periodo_id,
            )

        elif alcance.scope == "coordinator":
            grupos = obtener_grupos_coordinador(
                db=db,
                coordinator_user_id=user_id,
                periodo_id=periodo_id,
            )

        elif alcance.scope == "institutional":
            grupos = obtener_grupos_institucional(
                db=db,
                periodo_id=periodo_id,
            )

        else:
            raise PermissionError("Alcance no autorizado.")

        return {
            "total": len(grupos),
            "grupos": grupos,
        }

    except (PermissionError, ValueError) as exc:
        raise HTTPException(
            status_code=403,
            detail="No tienes acceso a estos grupos.",
        ) from exc

    except SQLAlchemyError as exc:
        raise HTTPException(
            status_code=503,
            detail="No fue posible consultar los grupos.",
        ) from exc
