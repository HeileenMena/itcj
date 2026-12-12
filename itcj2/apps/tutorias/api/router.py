from fastapi import APIRouter

from itcj2.apps.tutorias.api.dashboard import router as dashboard_router
from itcj2.apps.tutorias.api.grupos import router as grupos_router
from itcj2.apps.tutorias.api.alumnos import router as alumnos_router
from itcj2.apps.tutorias.api.historial import router as historial_router

router = APIRouter(prefix="/api/tutorias/v2", tags=["Tutorías API"])
router.include_router(dashboard_router)
router.include_router(grupos_router)
router.include_router(alumnos_router)
router.include_router(historial_router)
