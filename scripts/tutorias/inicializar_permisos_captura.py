from sqlalchemy import text
from itcj2.database import engine

PERMISOS = {
    "tutorias.history.create": "Capturar historial academico",
    "tutorias.history.edit": "Editar historial academico",
}

ROLES = ("tutor", "coordinator")


def ejecutar():
    if engine.url.database != "tutorias_dev":
        raise RuntimeError("Base de datos no autorizada")

    with engine.begin() as conexion:
        actual = conexion.execute(
            text("SELECT current_database()")
        ).scalar_one()

        if actual != "tutorias_dev":
            raise RuntimeError("Base de datos no autorizada")

        app_id = conexion.execute(
            text("""
                SELECT id
                FROM core_apps
                WHERE key = 'tutorias'
            """)
        ).scalar_one()

        roles = conexion.execute(
            text("""
                SELECT id, name
                FROM core_roles
                WHERE name IN ('tutor', 'coordinator')
            """)
        ).mappings().all()

        roles_por_nombre = {
            fila["name"]: fila["id"]
            for fila in roles
        }

        if set(roles_por_nombre) != set(ROLES):
            raise RuntimeError(
                "Faltan roles requeridos de Tutorias"
            )

        for codigo, nombre in PERMISOS.items():
            conexion.execute(
                text("""
                    INSERT INTO core_permissions
                        (app_id, code, name)
                    VALUES
                        (:app_id, :code, :name)
                    ON CONFLICT (app_id, code)
                    DO NOTHING
                """),
                {
                    "app_id": app_id,
                    "code": codigo,
                    "name": nombre,
                },
            )

        permisos = conexion.execute(
            text("""
                SELECT id, code
                FROM core_permissions
                WHERE app_id = :app_id
                  AND code IN (
                    'tutorias.history.create',
                    'tutorias.history.edit'
                  )
            """),
            {"app_id": app_id},
        ).mappings().all()

        permisos_por_codigo = {
            fila["code"]: fila["id"]
            for fila in permisos
        }

        if set(permisos_por_codigo) != set(PERMISOS):
            raise RuntimeError(
                "No se registraron todos los permisos"
            )

        for rol in ROLES:
            for codigo in PERMISOS:
                conexion.execute(
                    text("""
                        INSERT INTO core_role_permissions
                            (role_id, perm_id)
                        VALUES
                            (:role_id, :perm_id)
                        ON CONFLICT (role_id, perm_id)
                        DO NOTHING
                    """),
                    {
                        "role_id": roles_por_nombre[rol],
                        "perm_id": permisos_por_codigo[codigo],
                    },
                )

    print("Permisos de captura inicializados.")


if __name__ == "__main__":
    ejecutar()
