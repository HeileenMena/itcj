from fastapi import APIRouter, Depends, HTTPException, Query
from sqlalchemy.exc import SQLAlchemyError
from sqlalchemy.orm import Session

from itcj2.apps.tutorias.api.dependencies import get_db
from itcj2.apps.tutorias.auth import require_tutorias_dashboard_api
from itcj2.apps.tutorias.schemas.dashboard import DashboardResponse
from itcj2.apps.tutorias.services.access_scope_service import get_tutorias_access_scope
from itcj2.apps.tutorias.services.dashboard_service import (
    get_dashboard_data,
    get_coordinator_dashboard_data,
    get_admin_dashboard_data,
)

router = APIRouter(prefix="/dashboard", tags=["Tutorias - Dashboard"])


@router.get("/resumen", response_model=DashboardResponse)
def obtener_resumen(
    periodo_id: str | None = Query(default=None),
    db: Session = Depends(get_db),
    user: dict = Depends(require_tutorias_dashboard_api),
) -> DashboardResponse:
    try:
        usuario_id = int(user["sub"])

        alcance = get_tutorias_access_scope(
            db=db,
            user_id=usuario_id,
        )

        if alcance.scope == "institutional":
            return get_admin_dashboard_data(
                db=db,
                period_id=periodo_id,
            )

        if alcance.scope == "coordinator":
            return get_coordinator_dashboard_data(
                db=db,
                coordinator_user_id=usuario_id,
                period_id=periodo_id,
            )

        if alcance.scope == "tutor":
            return get_dashboard_data(
                db=db,
                tutor_user_id=usuario_id,
                period_id=periodo_id,
            )

        raise PermissionError("Alcance no autorizado.")

    except PermissionError as exc:
        raise HTTPException(
            status_code=403,
            detail="No tienes acceso a este recurso.",
        ) from exc

    except ValueError as exc:
        raise HTTPException(
            status_code=403,
            detail="Periodo no autorizado.",
        ) from exc

    except SQLAlchemyError as exc:
        raise HTTPException(
            status_code=503,
            detail="No fue posible consultar los datos de Tutorias.",
        ) from exc
