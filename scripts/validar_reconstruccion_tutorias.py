"""Auditoría de solo lectura previa a la reconstrucción sintética de Tutorías.
Ejecutar: python -m scripts.validar_reconstruccion_tutorias
"""
from __future__ import annotations

from collections import Counter, defaultdict
from pathlib import Path
from sqlalchemy import create_engine, inspect, text
from itcj2.config import get_settings
from scripts.reconstruir_tutorias_demo import COHORTS, PERIODS, plan, verify


def exigir(condicion, mensaje):
    if not condicion:
        raise RuntimeError('FALLO: ' + mensaje)


def validar_plan(students, groups, histories):
    exigir(len(students) == 100, 'No hay exactamente 100 alumnos')
    exigir(len(groups) == 20 and len(set((g[0], g[1]) for g in groups)) == 20,
           'Los grupos no son 20 pares carrera-periodo únicos')
    controles = [s[3] for s in students]
    exigir(len(set(controles)) == 100, 'Números de control repetidos')
    usuarios = ['demo_tut_' + x.lower() for x in controles]
    exigir(len(set(usuarios)) == 100, 'Nombres de usuario repetidos')
    por_carrera = Counter(s[1] for s in students)
    exigir(set(por_carrera) == {c[0] for c in COHORTS} and all(n == 20 for n in por_carrera.values()),
           'Distribución de estudiantes por carrera incorrecta')
    period_idx = {code: n for n, code in enumerate(PERIODS)}
    materias = defaultdict(list)
    for idx, code, subject, grade, result, evaluation, attempt, semester in histories:
        exigir(0 <= idx < 100 and code in period_idx, 'Alumno o periodo desconocido')
        exigir(bool(subject and subject.strip()), 'Asignatura vacía')
        if code == '2026B':
            exigir(grade is None and result is None,
                   '2026B debe estar en curso, sin nota ni resultado definitivo')
        else:
            exigir(grade is not None and 0 <= grade <= 100, 'Calificación fuera de rango')
            exigir(result == ('APROBADA' if grade >= 70 else 'REPROBADA'),
                   'Resultado inconsistente con calificación')
        exigir(evaluation in ('ORDINARIO', 'RECURSACION'), 'Evaluación desconocida')
        exigir(isinstance(attempt, int) and attempt >= 1, 'Intento inválido')
        materias[(idx, subject)].append((period_idx[code], evaluation, attempt, result))
    recurs = 0
    for (idx, subject), intentos in materias.items():
        intentos.sort()
        vistos = set()
        aprobada = False
        anterior = None
        for periodo, tipo, numero, resultado in intentos:
            exigir((periodo, numero) not in vistos, f'Intento duplicado: {idx}, {subject}')
            vistos.add((periodo, numero))
            exigir(not aprobada, f'Materia repetida tras aprobar: {idx}, {subject}')
            if numero == 1:
                exigir(tipo == 'ORDINARIO' and anterior is None,
                       f'Primer intento irregular: {idx}, {subject}')
            else:
                exigir(tipo == 'RECURSACION', f'Intento adicional no marcado: {idx}, {subject}')
                exigir(anterior is not None and anterior[2] == 'REPROBADA',
                       f'Recursamiento sin reprobación anterior: {idx}, {subject}')
                exigir(periodo > anterior[0], f'Recursamiento en el mismo periodo: {idx}, {subject}')
                exigir(numero == anterior[1] + 1, f'Número de intento no consecutivo: {idx}, {subject}')
                recurs += 1
            aprobada = resultado == 'APROBADA'
            anterior = (periodo, numero, resultado)
    exigir(recurs == sum(h[5] == 'RECURSACION' for h in histories), 'Conteo de recursamientos incorrecto')
    print(f'OK Plan académico: {len(students)} alumnos, {len(groups)} grupos, {len(histories)} notas, {recurs} recursamientos')
    print('Resultados:', dict(Counter(h[4] for h in histories)))
    print('Materias en curso en 2026B:', sum(h[1] == '2026B' and h[3] is None and h[4] is None for h in histories))
    exigir(all(h[3] is None and h[4] is None for h in histories if h[1] == '2026B'),
           'Existen resultados definitivos en el periodo activo')
    return controles, usuarios


def validar_bd(conn, periods, programs, old, old_groups, students, groups, controles, usuarios):
    exigir(conn.execute(text('SELECT current_setting(\'transaction_read_only\')')).scalar_one() == 'on',
           'La transacción no es de solo lectura')
    n = conn.execute(text('''SELECT count(*) FROM core_users
        WHERE control_number = ANY(:controles) OR username = ANY(:usuarios)'''),
        {'controles': controles, 'usuarios': usuarios}).scalar_one()
    exigir(n == 0, f'Colisiones con {n} usuarios existentes')
    exigir(len(old) == 100 and len(old_groups) == 40, 'Conjunto anterior inesperado')
    n = conn.execute(text('''SELECT count(*) FROM tutorias_grupos
        WHERE id <> ALL(:old_groups) AND
        (program_id, period_id, code) IN
        (SELECT program_id, period_id, code FROM tutorias_grupos WHERE id = ANY(:old_groups))'''),
        {'old_groups': old_groups}).scalar_one()
    print('Grupos antiguos con claves duplicadas fuera del conjunto:', n)
    esperado = [(programs.get(next(c[1] for c in COHORTS if c[0] == slug)), periods[code]['id'], group_code)
                for slug, code, group_code, _ in groups]
    exigir(len(set(esperado)) == len(esperado), 'Claves de grupos repetidas en el plan')
    for pid, period_id, code in esperado:
        if pid is None:
            continue  # Administración puede crearse en --apply.
        conflicto = conn.execute(text('''SELECT count(*) FROM tutorias_grupos
            WHERE program_id=:pid AND period_id=:period AND code=:code
              AND NOT (id = ANY(:old))'''),
            {'pid': pid, 'period': period_id, 'code': code, 'old': old_groups}).scalar_one()
        exigir(conflicto == 0, f'Conflicto de grupo {pid}/{period_id}/{code}')
    insp = inspect(conn)
    esquema = {
        'core_users': ['username','control_number','password_hash','first_name','last_name','middle_name','is_active','must_change_password'],
        'core_student_profile': ['user_id','program_id','program_text','estatus_alumno'],
        'core_programs': ['name','level'],
        'tutorias_grupos': ['program_id','period_id','code','name','status'],
        'tutorias_asignaciones': ['group_id','tutor_user_id'],
        'tutorias_alumnos_grupo': ['group_id','period_id','student_id','status','enrolled_at'],
        'tutorias_historial_academico': ['student_id','period_id','subject_code','subject_name','grade','result','evaluation_type','attempt_number','source','notes'],
    }
    for tabla, cols in esquema.items():
        presentes = {c['name'] for c in insp.get_columns(tabla)}
        exigir(set(cols) <= presentes, f'Columnas ausentes en {tabla}: {set(cols)-presentes}')
    # El generador no crea columnas nuevas ni usa migraciones; detecta columnas obligatorias adicionales.
    for tabla, cols in esquema.items():
        obligatorias = [c['name'] for c in insp.get_columns(tabla)
                        if not c['nullable'] and c['default'] is None and not c.get('identity')
                        and not c.get('computed') and not c['name'].endswith('_id')]
        inesperadas = set(obligatorias) - set(cols)
        exigir(not inesperadas, f'Columnas obligatorias inesperadas en {tabla}: {sorted(inesperadas)}')
    # Detectar FK compuestas hacia usuarios/grupos que la verificación original no inspecciona.
    fks = conn.execute(text('''SELECT parent.relname AS destino, child.relname AS origen, con.conname AS fk,
             array_length(con.conkey,1) AS columnas
        FROM pg_constraint con
        JOIN pg_class parent ON parent.oid=con.confrelid
        JOIN pg_class child ON child.oid=con.conrelid
        WHERE con.contype='f' AND parent.relname IN ('core_users','tutorias_grupos')
          AND array_length(con.conkey,1)>1''')).mappings().all()
    print('FK compuestas hacia usuarios/grupos:', [dict(x) for x in fks])
    permitidas = {('tutorias_grupos', 'tutorias_alumnos_grupo')}
    inesperadas = [dict(x) for x in fks if (x['destino'], x['origen']) not in permitidas]
    exigir(not inesperadas, f'FK compuestas no previstas: {inesperadas}')
    print('OK Base de datos: conexión, usuarios, grupos y columnas compatibles; sin colisiones detectadas')


def main():
    engine = create_engine(str(get_settings().DATABASE_URL), pool_pre_ping=True)
    try:
        with engine.connect() as conn:
            conn.execute(text('SET TRANSACTION READ ONLY'))
            periods, programs, old, old_groups = verify(conn)
            students, groups, histories = plan(periods)
            controles, usuarios = validar_plan(students, groups, histories)
            validar_bd(conn, periods, programs, old, old_groups, students, groups, controles, usuarios)
            print('VALIDACIÓN TERMINADA: SOLO LECTURA, SIN CAMBIOS EN POSTGRESQL')
    finally:
        engine.dispose()


if __name__ == '__main__':
    main()
