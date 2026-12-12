"""Renderizado y helpers de navegación para Tutorías."""

from pathlib import Path

from fastapi import Request
from fastapi.templating import Jinja2Templates

_HERE = Path(__file__).parent
_TEMPLATES_DIR = _HERE.parent / "templates"

tutorias_templates = Jinja2Templates(directory=str(_TEMPLATES_DIR))


def sv(path: str) -> str:
    """Obtiene la versión del archivo estático desde el manifiesto."""
    try:
        from itcj2.templates import sv as global_sv
        return global_sv("tutorias", path)
    except Exception:
        try:
            from itcj2.config import get_settings
            return str(get_settings().STATIC_VERSION)
        except Exception:
            return "0"


def render_tutorias(
    request: Request,
    template: str,
    context: dict | None = None,
    status_code: int = 200,
):
    """Renderiza una plantilla de Tutorías con el contexto común."""
    user = getattr(request.state, "current_user", None)

    ctx = {
        "request": request,
        "current_user": user,
        "sv": sv,
        "current_route": request.url.path,
        **(context or {}),
    }

    return tutorias_templates.TemplateResponse(
        request=request,
        name=template,
        context=ctx,
        status_code=status_code,
    )
