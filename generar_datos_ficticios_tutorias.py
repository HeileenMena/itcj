"""
Genera datos FICTICIOS para la base aislada tutorias_dev.
- No consulta ni modifica el SII.
- No usa datos personales reales.
- Se detiene si encuentra registros previos en las tablas objetivo.
- Los usuarios quedan inactivos y con password_hash no utilizable.
Ejecutar desde la raíz del repositorio con el entorno virtual activado.
"""

from __future__ import annotations

import subprocess
from datetime import date, datetime, time
from random import Random

from sqlalchemy import create_engine, insert, inspect, select, text
from sqlalchemy.engine import URL

# Importar modelos para registrar las tablas y sus metadatos.
from itcj2.models.base import Base
import itcj2.core.models  # noqa: F401
from itcj2.core.models.student_profile import StudentProfile  # noqa: F401
import itcj2.apps.tutorias.models  # noqa: F401


DB_CONTAINER = "itcj-tutorias-db"
DB_NAME = "tutorias_dev"
DB_USER = "tutorias_dev"
DB_HOST = "127.0.0.1"
DB_PORT = 5433

STUDENT_COUNT = 100
TUTOR_COUNT = 5
GROUPS_PER_PROGRAM_PER_PERIOD = 2
CURRENT_PERIOD_CODE = "2026B"
RNG = Random(20261113)

# Catálogos completamente ficticios para pruebas funcionales.
PROGRAMS = [
    "Ingeniería en Sistemas Computacionales",
    "Ingeniería Industrial",
    "Ingeniería Electromecánica",
    "Ingeniería Electrónica",
    "Ingeniería en Gestión Empresarial",
]

PERIODS = [
    ("2025A", "Enero-Junio 2025", date(2025, 1, 20), date(2025, 6, 27), "ARCHIVED"),
    ("2025B", "Agosto-Diciembre 2025", date(2025, 8, 18), date(2025, 12, 19), "ARCHIVED"),
    ("2026A", "Enero-Junio 2026", date(2026, 1, 19), date(2026, 6, 26), "ARCHIVED"),
    ("2026B", "Agosto-Diciembre 2026", date(2026, 8, 17), date(2026, 12, 18), "ACTIVE"),
]

FIRST_NAMES = [
    "Alex", "Andrea", "Ángel", "Brenda", "Carlos", "Daniela", "Diego",
    "Eduardo", "Fernanda", "Gabriela", "Héctor", "Iván", "Jimena",
    "José", "Karla", "Luis", "Mariana", "Miguel", "Natalia", "Oscar",
    "Paola", "Raúl", "Regina", "Santiago", "Valeria",
]
LAST_NAMES = [
    "Acosta", "Aguilar", "Álvarez", "Castillo", "Cervantes", "Cruz",
    "Domínguez", "Espinoza", "Fernández", "Flores", "García", "Gómez",
    "González", "Hernández", "López", "Martínez", "Mendoza", "Morales",
    "Navarro", "Ortega", "Pérez", "Ramírez", "Reyes", "Rivera",
    "Rodríguez", "Salazar", "Sánchez", "Torres", "Vargas", "Vázquez",
]

SUBJECTS_BY_PROGRAM = {
    0: [
        ["Fundamentos de Programación", "Matemáticas Discretas", "Taller de Ética", "Cálculo Diferencial"],
        ["Programación Orientada a Objetos", "Álgebra Lineal", "Probabilidad", "Tópicos de Sistemas"],
        ["Estructura de Datos", "Cálculo Integral", "Bases de Datos", "Fundamentos de Redes"],
        ["Sistemas Operativos", "Desarrollo Web", "Investigación de Operaciones", "Administración de Proyectos"],
    ],
    1: [
        ["Introducción a la Ingeniería Industrial", "Cálculo Diferencial", "Química", "Dibujo Industrial"],
        ["Estadística", "Propiedades de los Materiales", "Cálculo Integral", "Economía"],
        ["Estudio del Trabajo", "Investigación de Operaciones", "Procesos de Fabricación", "Control Estadístico"],
        ["Planeación y Control de la Producción", "Ergonomía", "Logística", "Gestión de Calidad"],
    ],
    2: [
        ["Fundamentos de Electromecánica", "Cálculo Diferencial", "Física", "Dibujo Electromecánico"],
        ["Circuitos Eléctricos", "Cálculo Integral", "Estática", "Programación"],
        ["Máquinas Eléctricas", "Termodinámica", "Electrónica", "Mecánica de Materiales"],
        ["Sistemas de Control", "Transferencia de Calor", "Instalaciones Eléctricas", "Mantenimiento"],
    ],
    3: [
        ["Fundamentos de Electrónica", "Cálculo Diferencial", "Física", "Mediciones Eléctricas"],
        ["Circuitos Eléctricos", "Cálculo Integral", "Programación", "Electromagnetismo"],
        ["Electrónica Analógica", "Señales y Sistemas", "Probabilidad", "Circuitos Digitales"],
        ["Microcontroladores", "Electrónica de Potencia", "Control", "Instrumentación"],
    ],
    4: [
        ["Fundamentos de Gestión Empresarial", "Cálculo Diferencial", "Contabilidad", "Taller de Ética"],
        ["Estadística", "Costos Empresariales", "Cálculo Integral", "Derecho Laboral"],
        ["Mercadotecnia", "Investigación de Operaciones", "Finanzas", "Comportamiento Organizacional"],
        ["Administración de Operaciones", "Gestión Estratégica", "Calidad", "Formulación de Proyectos"],
    ],
}


def get_database_password() -> str:
    result = subprocess.run(
        [
            "docker", "inspect", DB_CONTAINER,
            "--format", "{{range .Config.Env}}{{println .}}{{end}}",
        ],
        capture_output=True,
        text=True,
        check=True,
    )
    for line in result.stdout.splitlines():
        if line.startswith("POSTGRES_PASSWORD="):
            password = line.split("=", 1)[1]
            if password:
                return password
    raise RuntimeError("No se encontró POSTGRES_PASSWORD en el contenedor esperado.")


def make_person(index: int) -> tuple[str, str, str]:
    first = FIRST_NAMES[(index * 7) % len(FIRST_NAMES)]
    last1 = LAST_NAMES[(index * 3) % len(LAST_NAMES)]
    last2 = LAST_NAMES[(index * 11 + 5) % len(LAST_NAMES)]
    return first, last1, last2


def require_empty(conn, table_names: list[str]) -> None:
    inspector = inspect(conn)
    existing = set(inspector.get_table_names(schema="public"))
    missing = sorted(set(table_names) - existing)
    if missing:
        raise RuntimeError(f"Faltan tablas necesarias: {missing}")

    occupied = {}
    for table_name in table_names:
        count = conn.execute(
            text(f'SELECT COUNT(*) FROM public."{table_name}"')
        ).scalar_one()
        if count:
            occupied[table_name] = count
    if occupied:
        raise RuntimeError(
            "La base de pruebas ya contiene registros en tablas objetivo. "
            f"No se insertó ni modificó nada. Conteos: {occupied}"
        )


def main() -> None:
    password = get_database_password()
    url = URL.create(
        "postgresql+psycopg2",
        username=DB_USER,
        password=password,
        host=DB_HOST,
        port=DB_PORT,
        database=DB_NAME,
    )
    engine = create_engine(url, pool_pre_ping=True)

    table_names = [
        "core_roles",
        "core_programs",
        "core_academic_periods",
        "core_users",
        "core_student_profile",
        "tutorias_grupos",
        "tutorias_alumnos_grupo",
        "tutorias_asignaciones",
        "tutorias_historial_academico",
    ]

    try:
        with engine.begin() as conn:
            identity = conn.execute(
                text("SELECT current_database(), current_user")
            ).one()
            if identity != (DB_NAME, DB_USER):
                raise RuntimeError(
                    f"Conexión inesperada: database={identity[0]}, user={identity[1]}"
                )

            require_empty(conn, table_names)
            print(f"Base verificada: {identity[0]} / {identity[1]}")
            print("Tablas objetivo vacías. Iniciando generación ficticia...")

            t = Base.metadata.tables
            roles_t = t["core_roles"]
            programs_t = t["core_programs"]
            periods_t = t["core_academic_periods"]
            users_t = t["core_users"]
            profiles_t = t["core_student_profile"]
            groups_t = t["tutorias_grupos"]
            enrollments_t = t["tutorias_alumnos_grupo"]
            assignments_t = t["tutorias_asignaciones"]
            history_t = t["tutorias_historial_academico"]

            # Roles exclusivos de esta base de pruebas.
            student_role_id = conn.execute(
                insert(roles_t).values(name="alumno").returning(roles_t.c.id)
            ).scalar_one()
            tutor_role_id = conn.execute(
                insert(roles_t).values(name="tutor").returning(roles_t.c.id)
            ).scalar_one()

            program_ids = []
            for name in PROGRAMS:
                program_ids.append(
                    conn.execute(
                        insert(programs_t)
                        .values(name=name, level="licenciatura")
                        .returning(programs_t.c.id)
                    ).scalar_one()
                )

            period_ids = []
            for code, name, start, end, status in PERIODS:
                period_ids.append(
                    conn.execute(
                        insert(periods_t)
                        .values(
                            code=code,
                            name=name,
                            start_date=start,
                            end_date=end,
                            status=status,
                            created_by_id=None,
                        )
                        .returning(periods_t.c.id)
                    ).scalar_one()
                )

            # Tutores ficticios: cuentas inactivas y sin contraseña utilizable.
            tutor_ids = []
            for i in range(TUTOR_COUNT):
                first, last1, last2 = make_person(500 + i)
                tutor_id = conn.execute(
                    insert(users_t)
                    .values(
                        role_id=tutor_role_id,
                        username=f"synt_tutor_{i + 1:02d}",
                        control_number=f"SYN-T-{i + 1:04d}",
                        password_hash="!SYNTHETIC_ACCOUNT_NO_LOGIN!",
                        first_name=first,
                        last_name=last1,
                        middle_name=last2,
                        email=f"tutor{i + 1:02d}@example.invalid",
                        is_active=False,
                        must_change_password=True,
                    )
                    .returning(users_t.c.id)
                ).scalar_one()
                tutor_ids.append(tutor_id)

            # 100 alumnos ficticios, distribuidos uniformemente en 5 carreras.
            student_ids = []
            student_program_index = {}
            for i in range(STUDENT_COUNT):
                first, last1, last2 = make_person(i + 1)
                program_index = i % len(program_ids)
                control = f"SYN-A-{i + 1:04d}"
                student_id = conn.execute(
                    insert(users_t)
                    .values(
                        role_id=student_role_id,
                        username=f"synt_alumno_{i + 1:03d}",
                        control_number=control,
                        password_hash="!SYNTHETIC_ACCOUNT_NO_LOGIN!",
                        first_name=first,
                        last_name=last1,
                        middle_name=last2,
                        email=f"alumno{i + 1:03d}@example.invalid",
                        is_active=False,
                        must_change_password=True,
                    )
                    .returning(users_t.c.id)
                ).scalar_one()
                student_ids.append(student_id)
                student_program_index[student_id] = program_index

                conn.execute(
                    insert(profiles_t).values(
                        user_id=student_id,
                        english_accredited=None,
                        english_accredited_at=None,
                        english_source="synthetic",
                        contact_email=f"contacto{i + 1:03d}@example.invalid",
                        contact_email_verified_at=None,
                        phone=f"000000{(i + 1):05d}"[-11:],
                        program_id=program_ids[program_index],
                        program_text=PROGRAMS[program_index],
                        reticula="2025",
                        estatus_alumno="ACTIVO",
                        campus="Campus de prueba",
                        curp=None,
                        has_efirma=None,
                    )
                )

            # Dos grupos por carrera y periodo: 40 grupos en total.
            group_lookup = {}
            group_ids_by_period_program = {}
            for p_idx, period_id in enumerate(period_ids):
                for program_idx, program_id in enumerate(program_ids):
                    for section in range(2):
                        code = f"{program_idx + 1:02d}{section + 1:02d}"
                        group_id = conn.execute(
                            insert(groups_t)
                            .values(
                                program_id=program_id,
                                period_id=period_id,
                                code=code,
                                name=f"Grupo {code} - {PERIODS[p_idx][1]}",
                                status="ACTIVE" if p_idx == 3 else "ARCHIVED",
                            )
                            .returning(groups_t.c.id)
                        ).scalar_one()
                        group_lookup[(p_idx, program_idx, section)] = group_id
                        group_ids_by_period_program.setdefault(
                            (p_idx, program_idx), []
                        ).append(group_id)

                        # Tutor asignado por carrera, rotando entre periodos.
                        tutor_id = tutor_ids[(program_idx + p_idx) % TUTOR_COUNT]
                        conn.execute(
                            insert(assignments_t).values(
                                group_id=group_id,
                                tutor_user_id=tutor_id,
                                assigned_by_id=None,
                        
                                assigned_at=datetime.combine(
                                    PERIODS[p_idx][2],
                                    time(8, 0, 0)
                                ),
                        
                                ended_at=(
                                    None
                                    if p_idx == 3
                                    else datetime.combine(
                                        PERIODS[p_idx][3],
                                        time(23, 59, 59)
                                    )
                                ),
                            )
                        )

            # Inscripción: los 100 alumnos en los tres periodos previos;
            # 85 inscritos en el periodo vigente (17 por carrera).
            for p_idx, period_id in enumerate(period_ids):
                per_program_seen = [0] * len(program_ids)
                for student_id in student_ids:
                    program_idx = student_program_index[student_id]
                    ordinal = per_program_seen[program_idx]
                    per_program_seen[program_idx] += 1

                    enrolled = (p_idx < 3) or (ordinal < 17)
                    if not enrolled:
                        continue

                    section = ordinal // 10
                    group_id = group_lookup[(p_idx, program_idx, section)]
                    status = "ENROLLED" if p_idx == 3 else "COMPLETED"
                    conn.execute(
                        insert(enrollments_t).values(
                            group_id=group_id,
                            student_id=student_id,
                            period_id=period_id,
                            status=status,
                        )
                    )

            # Historial sintético: 4 registros por alumno/carrera/periodo.
            # Para algunos alumnos se reemplaza una materia del periodo actual
            # por la recursada de la primera materia del periodo anterior.
            history_rows = []

            for p_idx, period_id in enumerate(period_ids):
                for student_id in student_ids:
                    program_idx = student_program_index[student_id]
                    subjects = SUBJECTS_BY_PROGRAM[program_idx][p_idx]
                    records_for_student = []

                    if p_idx > 0 and student_id % 7 == 0:
                        previous_subject = SUBJECTS_BY_PROGRAM[program_idx][p_idx - 1][0]
                        previous_code = (
                            f"P{program_idx + 1:02d}-S{p_idx:02d}-01"
                        )
                        records_for_student.append(
                            (previous_code, previous_subject, "RECURSACION", 2)
                        )
                        regular_subjects = subjects[1:]
                    else:
                        regular_subjects = subjects

                    for subject_idx, subject_name in enumerate(regular_subjects):
                        subject_code = (
                            f"P{program_idx + 1:02d}-S{p_idx + 1:02d}-"
                            f"{subject_idx + 1:02d}"
                        )
                        records_for_student.append(
                            (subject_code, subject_name, "ORDINARIO", 1)
                        )

                    for subject_code, subject_name, evaluation_type, attempt in records_for_student:
                        grade = RNG.randint(58, 100)
                        result = "APROBADA" if grade >= 70 else "REPROBADA"

                        history_rows.append(
                            {
                                "student_id": student_id,
                                "period_id": period_id,
                                "subject_code": subject_code,
                                "subject_name": subject_name,
                                "grade": grade,
                                "result": result,
                                "evaluation_type": evaluation_type,
                                "attempt_number": attempt,
                                "source": "synthetic",
                                "source_record_id": (
                                    f"SYN-{student_id}-{p_idx}-{subject_code}"
                                ),
                                "import_key": (
                                    f"SYNTH-{student_id}-{period_id}-{subject_code}"
                                ),
                                "notes": "Registro ficticio generado para pruebas.",
                            }
                        )

            conn.execute(insert(history_t), history_rows)

        print("\nGENERACIÓN COMPLETADA")
        print(f"Alumnos ficticios: {STUDENT_COUNT}")
        print(f"Tutores ficticios: {TUTOR_COUNT}")
        print(f"Carreras ficticias: {len(PROGRAMS)}")
        print(f"Periodos académicos: {len(PERIODS)}")
        print(
            "Grupos creados: "
            f"{len(PROGRAMS) * len(PERIODS) * GROUPS_PER_PROGRAM_PER_PERIOD}"
        )
        print("Inscripciones: 385 (100 + 100 + 100 + 85)")
        print(f"Registros de historial: {len(history_rows)}")
        print("Usuarios creados como INACTIVOS; no pueden iniciar sesión.")
        print("No se consultó ni modificó el SII.")

    finally:
        engine.dispose()


if __name__ == "__main__":
    main()
