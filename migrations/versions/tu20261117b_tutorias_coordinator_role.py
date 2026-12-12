"""Registrar permisos de coordinator para Tutorias.

Revision ID: tu20261117b
Revises: tu20261113a

No asigna roles a usuarios.
No modifica permisos de otras aplicaciones.
"""

from alembic import op
import sqlalchemy as sa


revision = "tu20261117b"
down_revision = "tu20261113a"
branch_labels = None
depends_on = None


PERMISOS = (
    "tutorias.dashboard.view",
    "tutorias.groups.view",
    "tutorias.students.view",
    "tutorias.history.view",
    "tutorias.reports.create",
)


def upgrade():
    conexion = op.get_bind()

    app_id = conexion.execute(
        sa.text("""
            SELECT id
            FROM core_apps
            WHERE key = 'tutorias'
        """)
    ).scalar_one_or_none()

    if app_id is None:
        raise RuntimeError(
            "No existe la aplicacion tutorias."
        )

    permisos = conexion.execute(
        sa.text("""
            SELECT id, code
            FROM core_permissions
            WHERE app_id = :app_id
              AND code IN :codigos
        """).bindparams(
            sa.bindparam(
                "codigos",
                expanding=True,
            )
        ),
        {
            "app_id": app_id,
            "codigos": list(PERMISOS),
        },
    ).all()

    encontrados = {
        codigo: permiso_id
        for permiso_id, codigo in permisos
    }

    faltantes = set(PERMISOS) - set(encontrados)

    if faltantes:
        raise RuntimeError(
            "Faltan permisos de Tutorias: "
            + ", ".join(sorted(faltantes))
        )

    conexion.execute(
        sa.text("""
            INSERT INTO core_roles (name)
            VALUES ('coordinator')
            ON CONFLICT (name) DO NOTHING
        """)
    )

    rol_id = conexion.execute(
        sa.text("""
            SELECT id
            FROM core_roles
            WHERE name = 'coordinator'
        """)
    ).scalar_one()

    for codigo in PERMISOS:
        conexion.execute(
            sa.text("""
                INSERT INTO core_role_permissions
                    (role_id, perm_id)
                VALUES (:rol_id, :perm_id)
                ON CONFLICT (role_id, perm_id)
                DO NOTHING
            """),
            {
                "rol_id": rol_id,
                "perm_id": encontrados[codigo],
            },
        )


def downgrade():
    # Conservador: el rol es global y puede estar
    # compartido por otras aplicaciones o usuarios.
    # No eliminar permisos ni asociaciones existentes.
    pass
