
"""Inicializa la autorización ficticia de Tutorías en tutorias_dev.

No crea sesiones ni credenciales de inicio de sesión.
Ejecutar exclusivamente contra la base aislada de desarrollo.
"""

from sqlalchemy import create_engine, inspect, select
from sqlalchemy.engine import make_url
from sqlalchemy.orm import Session

from itcj2.config import get_settings
from itcj2.core.models import (
    App,
    Permission,
    Role,
    RolePermission,
    User,
    UserAppRole,
)

APP_KEY = "tutorias"

PERMISSIONS = {
    "tutorias.dashboard.view": ("Ver dashboard", True),
    "tutorias.groups.view": ("Consultar grupos", True),
    "tutorias.students.view": ("Consultar alumnos", True),
    "tutorias.history.view": ("Consultar historial académico", True),
    "tutorias.imports.create": ("Importar datos", False),
    "tutorias.reports.create": ("Generar reportes", True),
    "tutorias.reports.consolidate": ("Consolidar reportes", False),
    "tutorias.assignments.manage": ("Gestionar asignaciones", False),
    "tutorias.users.manage": ("Gestionar usuarios", False),
}

REQUIRED_TABLES = {
    "core_users",
    "core_roles",
    "core_apps",
    "core_permissions",
    "core_role_permissions",
    "core_user_app_roles",
    "core_user_app_perms",
}


def main():
    url = make_url(get_settings().DATABASE_URL)

    if (
        url.get_backend_name() != "postgresql"
        or url.database != "tutorias_dev"
        or url.host not in {"127.0.0.1", "localhost"}
        or url.port != 5433
    ):
        raise RuntimeError(
            "Conexión rechazada: se requiere PostgreSQL local "
            "127.0.0.1:5433/tutorias_dev"
        )

    engine = create_engine(url)

    try:
        with engine.connect() as connection:
            existing = set(inspect(connection).get_table_names())

        missing = REQUIRED_TABLES - existing
        if missing:
            raise RuntimeError(
                "Faltan tablas de autorización: "
                + ", ".join(sorted(missing))
                + ". No se modificó la base."
            )

        with Session(engine) as db, db.begin():
            app = db.scalar(select(App).where(App.key == APP_KEY))
            if app is None:
                app = App(
                    key=APP_KEY,
                    name="Tutorías",
                    is_active=True,
                    mobile_enabled=False,
                    visible_to_students=False,
                )
                db.add(app)
                db.flush()

            tutor_role = db.scalar(
                select(Role).where(Role.name == "tutor")
            )
            admin_role = db.scalar(
                select(Role).where(Role.name == "admin")
            )

            if tutor_role is None or admin_role is None:
                raise RuntimeError(
                    "Los roles tutor y admin deben existir previamente "
                    "en core_roles; no se crearán roles globales."
                )

            for code, (name, tutor_allowed) in PERMISSIONS.items():
                perm = db.scalar(
                    select(Permission).where(
                        Permission.app_id == app.id,
                        Permission.code == code,
                    )
                )

                if perm is None:
                    perm = Permission(
                        app_id=app.id,
                        code=code,
                        name=name,
                    )
                    db.add(perm)
                    db.flush()

                role_ids = [admin_role.id]
                if tutor_allowed:
                    role_ids.append(tutor_role.id)

                for role_id in role_ids:
                    existing_link = db.get(
                        RolePermission, (role_id, perm.id)
                    )
                    if existing_link is None:
                        db.add(
                            RolePermission(
                                role_id=role_id,
                                perm_id=perm.id,
                            )
                        )

            TUTOR_USERNAMES = [
                "synt_tutor_01",
                "synt_tutor_02",
                "synt_tutor_03",
                "synt_tutor_04",
                "synt_tutor_05",
            ]

            tutors = db.scalars(
                select(User).where(
                    User.username.in_(TUTOR_USERNAMES),
                    User.is_active.is_(False),
                )
            ).all()

            if {t.username for t in tutors} != set(TUTOR_USERNAMES):
                raise RuntimeError(
                    "No se encontraron exactamente los cinco tutores ficticios."
                )

            if len(tutors) != 5:
                raise RuntimeError(
                    f"Se esperaban 5 tutores ficticios; "
                    f"se encontraron {len(tutors)}. "
                    "No se realizarán asignaciones."
                )

            for tutor in tutors:
                link = db.get(
                    UserAppRole,
                    (tutor.id, app.id, tutor_role.id),
                )
                if link is None:
                    db.add(
                        UserAppRole(
                            user_id=tutor.id,
                            app_id=app.id,
                            role_id=tutor_role.id,
                        )
                    )

            admin = db.scalar(
                select(User).where(
                    User.username == "admin.tutorias"
                )
            )

            if admin is None:
                admin = User(
                    username="admin.tutorias",
                    first_name="Administrador",
                    last_name="Tutorías",
                    email="admin.tutorias@example.invalid",
                    password_hash=None,
                    role_id=None,
                    is_active=False,
                    must_change_password=True,
                )
                db.add(admin)
                db.flush()
            elif admin.is_active:
                raise RuntimeError(
                    "El usuario admin.tutorias ya existe y está activo. "
                    "No se modificará."
                )

            admin_link = db.get(
                UserAppRole,
                (admin.id, app.id, admin_role.id),
            )
            if admin_link is None:
                db.add(
                    UserAppRole(
                        user_id=admin.id,
                        app_id=app.id,
                        role_id=admin_role.id,
                    )
                )

            print("Aplicación Tutorías preparada.")
            print(f"Tutores ficticios asignados: {len(tutors)}")
            print(f"Administrador ficticio: ID {admin.id}")
            print("Todos los usuarios de prueba permanecen inactivos.")

    finally:
        engine.dispose()


if __name__ == "__main__":
    main()
