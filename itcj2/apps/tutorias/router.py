from fastapi import APIRouter

from itcj2.apps.tutorias.api.router import router as api_router
from itcj2.apps.tutorias.pages.router import router as pages_router

router = APIRouter()
router.include_router(pages_router)
router.include_router(api_router)
