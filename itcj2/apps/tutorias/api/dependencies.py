from collections.abc import Generator

from sqlalchemy.orm import Session

from itcj2.database import SessionLocal


def get_db() -> Generator[Session, None, None]:
    """Entrega una sesión SQLAlchemy por solicitud y siempre la cierra."""
    db = SessionLocal()
    try:
        yield db
    finally:
        db.close()
