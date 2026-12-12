"""Tutorias: esquema inicial de grupos, alumnos, asignaciones e historial.

Revision ID: tu20261113a
Revises: d1r3ct0ry03
"""
import sqlalchemy as sa
from alembic import op


revision = "tu20261113a"
down_revision = "d1r3ct0ry03"
branch_labels = None
depends_on = None


def upgrade() -> None:
    # 1. Grupos por carrera y periodo academico.
    op.create_table(
        "tutorias_grupos",
        sa.Column("id", sa.BigInteger(), primary_key=True, autoincrement=True),
        sa.Column("program_id", sa.Integer(), nullable=False),
        sa.Column("period_id", sa.Integer(), nullable=False),
        sa.Column("code", sa.String(length=30), nullable=False),
        sa.Column("name", sa.String(length=100), nullable=True),
        sa.Column(
            "status",
            sa.String(length=20),
            server_default=sa.text("'ACTIVE'"),
            nullable=False,
        ),
        sa.Column(
            "created_at",
            sa.DateTime(),
            server_default=sa.text("NOW()"),
            nullable=False,
        ),
        sa.Column(
            "updated_at",
            sa.DateTime(),
            server_default=sa.text("NOW()"),
            nullable=False,
        ),
        sa.ForeignKeyConstraint(
            ["program_id"],
            ["core_programs.id"],
            onupdate="CASCADE",
            ondelete="RESTRICT",
        ),
        sa.ForeignKeyConstraint(
            ["period_id"],
            ["core_academic_periods.id"],
            onupdate="CASCADE",
            ondelete="RESTRICT",
        ),
        sa.UniqueConstraint(
            "program_id",
            "period_id",
            "code",
            name="uq_tutorias_grupo_programa_periodo_codigo",
        ),
        sa.UniqueConstraint(
            "id",
            "period_id",
            name="uq_tutorias_grupo_id_periodo",
        ),
    )

    op.create_index(
        "ix_tutorias_grupos_period_program",
        "tutorias_grupos",
        ["period_id", "program_id"],
    )

    # 2. Inscripcion de alumnos en grupos por periodo.
    op.create_table(
        "tutorias_alumnos_grupo",
        sa.Column("id", sa.BigInteger(), primary_key=True, autoincrement=True),
        sa.Column("group_id", sa.BigInteger(), nullable=False),
        sa.Column("student_id", sa.BigInteger(), nullable=False),
        sa.Column("period_id", sa.Integer(), nullable=False),
        sa.Column(
            "status",
            sa.String(length=20),
            server_default=sa.text("'ENROLLED'"),
            nullable=False,
        ),
        sa.Column(
            "enrolled_at",
            sa.DateTime(),
            server_default=sa.text("NOW()"),
            nullable=False,
        ),
        sa.Column(
            "created_at",
            sa.DateTime(),
            server_default=sa.text("NOW()"),
            nullable=False,
        ),
        sa.ForeignKeyConstraint(
            ["group_id", "period_id"],
            ["tutorias_grupos.id", "tutorias_grupos.period_id"],
            name="fk_tutorias_alumno_grupo_periodo",
            onupdate="CASCADE",
            ondelete="RESTRICT",
        ),
        sa.ForeignKeyConstraint(
            ["student_id"],
            ["core_users.id"],
            onupdate="CASCADE",
            ondelete="RESTRICT",
        ),
        sa.ForeignKeyConstraint(
            ["period_id"],
            ["core_academic_periods.id"],
            onupdate="CASCADE",
            ondelete="RESTRICT",
        ),
        sa.UniqueConstraint(
            "student_id",
            "period_id",
            name="uq_tutorias_alumno_periodo",
        ),
    )

    op.create_index(
        "ix_tutorias_alumnos_grupo",
        "tutorias_alumnos_grupo",
        ["group_id"],
    )

    # 3. Historial de asignaciones de tutores.
    op.create_table(
        "tutorias_asignaciones",
        sa.Column("id", sa.BigInteger(), primary_key=True, autoincrement=True),
        sa.Column("group_id", sa.BigInteger(), nullable=False),
        sa.Column("tutor_user_id", sa.BigInteger(), nullable=False),
        sa.Column("assigned_by_id", sa.BigInteger(), nullable=True),
        sa.Column(
            "assigned_at",
            sa.DateTime(),
            server_default=sa.text("NOW()"),
            nullable=False,
        ),
        sa.Column("ended_at", sa.DateTime(), nullable=True),
        sa.CheckConstraint(
            "ended_at IS NULL OR ended_at >= assigned_at",
            name="ck_tutorias_asignacion_fechas",
        ),
        sa.ForeignKeyConstraint(
            ["group_id"],
            ["tutorias_grupos.id"],
            onupdate="CASCADE",
            ondelete="RESTRICT",
        ),
        sa.ForeignKeyConstraint(
            ["tutor_user_id"],
            ["core_users.id"],
            onupdate="CASCADE",
            ondelete="RESTRICT",
        ),
        sa.ForeignKeyConstraint(
            ["assigned_by_id"],
            ["core_users.id"],
            onupdate="CASCADE",
            ondelete="SET NULL",
        ),
    )

    op.create_index(
        "ix_tutorias_asignaciones_tutor",
        "tutorias_asignaciones",
        ["tutor_user_id"],
    )

    op.create_index(
        "uq_tutorias_asignacion_activa_grupo",
        "tutorias_asignaciones",
        ["group_id"],
        unique=True,
        postgresql_where=sa.text("ended_at IS NULL"),
    )

    # 4. Historial academico: conserva cada intento de materia.
    op.create_table(
        "tutorias_historial_academico",
        sa.Column("id", sa.BigInteger(), primary_key=True, autoincrement=True),
        sa.Column("student_id", sa.BigInteger(), nullable=False),
        sa.Column("period_id", sa.Integer(), nullable=False),
        sa.Column("subject_code", sa.String(length=40), nullable=True),
        sa.Column("subject_name", sa.String(length=200), nullable=False),
        sa.Column("grade", sa.Numeric(precision=6, scale=2), nullable=True),
        sa.Column("result", sa.String(length=20), nullable=True),
        sa.Column("evaluation_type", sa.String(length=30), nullable=True),
        sa.Column("attempt_number", sa.Integer(), nullable=True),
        sa.Column("source", sa.String(length=20), nullable=True),
        sa.Column("source_record_id", sa.String(length=100), nullable=True),
        sa.Column("import_key", sa.String(length=64), nullable=True),
        sa.Column("notes", sa.Text(), nullable=True),
        sa.Column(
            "recorded_at",
            sa.DateTime(),
            server_default=sa.text("NOW()"),
            nullable=False,
        ),
        sa.Column(
            "created_at",
            sa.DateTime(),
            server_default=sa.text("NOW()"),
            nullable=False,
        ),
        sa.CheckConstraint(
            "attempt_number >= 1",
            name="ck_tutorias_historial_intento_positivo",
        ),
        sa.ForeignKeyConstraint(
            ["student_id"],
            ["core_users.id"],
            onupdate="CASCADE",
            ondelete="RESTRICT",
        ),
        sa.ForeignKeyConstraint(
            ["period_id"],
            ["core_academic_periods.id"],
            onupdate="CASCADE",
            ondelete="RESTRICT",
        ),
    )

    op.create_index(
        "ix_tutorias_historial_alumno_periodo",
        "tutorias_historial_academico",
        ["student_id", "period_id"],
    )

    op.create_index(
        "ix_tutorias_historial_materia",
        "tutorias_historial_academico",
        ["student_id", "subject_code"],
    )
    op.create_index(
        "uq_tutorias_historial_import_key",
        "tutorias_historial_academico",
        ["import_key"],
        unique=True,
    )


def downgrade() -> None:
    # Se eliminan primero las tablas dependientes.
    op.drop_table("tutorias_historial_academico")
    op.drop_table("tutorias_asignaciones")
    op.drop_table("tutorias_alumnos_grupo")
    op.drop_table("tutorias_grupos")
