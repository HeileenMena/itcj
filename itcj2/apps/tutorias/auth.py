
from fastapi import Depends, HTTPException, Request
from sqlalchemy.orm import Session

from itcj2.apps.tutorias.api.dependencies import get_db
from itcj2.core.services.authz_service import effective_perms
from itcj2.exceptions import PageForbidden, PageLoginRequired

APP_KEY = "tutorias"
DASHBOARD_PERMISSION = "tutorias.dashboard.view"


def _authorized_user(
    request: Request,
    db: Session,
    *,
    page: bool,
) -> dict:
    user = getattr(request.state, "current_user", None)

    if not user:
        if page:
            raise PageLoginRequired()
        raise HTTPException(
            status_code=401,
            detail="No autenticado",
        )

    try:
        user_id = int(user["sub"])
    except (KeyError, TypeError, ValueError):
        raise HTTPException(
            status_code=401,
            detail="Sesion invalida",
        )

    # Verificamos tambien que la cuenta siga activa.
    from sqlalchemy import text

    active = db.execute(
        text("""
            SELECT is_active
            FROM core_users
            WHERE id = :user_id
        """),
        {"user_id": user_id},
    ).scalar_one_or_none()

    if active is not True:
        if page:
            raise PageForbidden(has_app_access=False)
        raise HTTPException(
            status_code=403,
            detail="Usuario sin acceso",
        )

    authorization = effective_perms(
        db,
        user_id,
        APP_KEY,
        include_positions=True,
    )

    if DASHBOARD_PERMISSION not in authorization["effective"]:
        if page:
            raise PageForbidden(has_app_access=False)
        raise HTTPException(
            status_code=403,
            detail="Sin permiso para consultar Tutorias",
        )

    return user


def require_tutorias_dashboard_api(
    request: Request,
    db: Session = Depends(get_db),
) -> dict:
    return _authorized_user(request, db, page=False)


def require_tutorias_dashboard_page(
    request: Request,
    db: Session = Depends(get_db),
) -> dict:
    return _authorized_user(request, db, page=True)


def _require_tutorias_permission(
    request: Request,
    db: Session,
    permission: str,
) -> dict:
    """Valida la identidad y un permiso especifico de Tutorias."""

    user = _authorized_user(request, db, page=False)

    user_id = int(user["sub"])

    authorization = effective_perms(
        db,
        user_id,
        APP_KEY,
        include_positions=True,
    )

    if permission not in authorization["effective"]:
        raise HTTPException(
            status_code=403,
            detail="Sin permiso para realizar esta consulta.",
        )

    return user


def require_tutorias_groups_api(
    request: Request,
    db: Session = Depends(get_db),
) -> dict:
    return _require_tutorias_permission(
        request,
        db,
        "tutorias.groups.view",
    )


def require_tutorias_students_api(
    request: Request,
    db: Session = Depends(get_db),
) -> dict:
    return _require_tutorias_permission(
        request,
        db,
        "tutorias.students.view",
    )


def require_tutorias_history_create_api(
    request: Request,
    db: Session = Depends(get_db),
) -> dict:
    """Exige autenticacion y permiso de crear historial."""
    return _require_tutorias_permission(
        request,
        db,
        "tutorias.history.create",
    )


def require_tutorias_history_edit_api(
    request: Request,
    db: Session = Depends(get_db),
) -> dict:
    """Exige autenticacion y permiso de editar historial."""
    return _require_tutorias_permission(
        request,
        db,
        "tutorias.history.edit",
    )
