"""Reconstrucción sintética de Tutorías (solo tutorias_dev).

Por defecto realiza una simulación SIN escrituras. --apply exige confirmación
explícita y un respaldo verificado por el operador.
Ejecutar: python -m scripts.reconstruir_tutorias_demo [--apply --confirm ...]
"""
from __future__ import annotations

import argparse
from collections import Counter
from datetime import datetime, timedelta
from pathlib import Path
from random import Random

from sqlalchemy import create_engine, inspect, text
from itcj2.config import get_settings
from scripts.reticulas_tutorias import materias_de

DB = 'tutorias_dev'
PERIODS = ('2025A', '2025B', '2026A', '2026B')
COHORTS = (
    ('sistemas', 'Ingeniería en Sistemas Computacionales', 106, 1, '25'),
    ('industrial', 'Ingeniería Industrial', 107, 1, '25'),
    ('electromecanica', 'Ingeniería Electromecánica', 108, 3, '24'),
    ('administracion', 'Licenciatura en Administración', 109, 3, '24'),
    ('gestion_empresarial', 'Ingeniería en Gestión Empresarial', 110, 5, '23'),
)
FIRST = ('Andrea','Carlos','Daniela','Diego','Fernanda','Gabriel','Jimena','Luis','Mariana','Miguel','Natalia','Oscar','Paola','Regina','Santiago','Valeria','Héctor','Iván','Brenda','Emilio')
LAST = ('Aguilar','Castillo','Cruz','Domínguez','Flores','García','González','Hernández','López','Martínez','Mendoza','Morales','Navarro','Ortega','Pérez','Ramírez','Reyes','Rivera','Salazar','Torres')
TABLES = ('core_users','core_student_profile','core_programs','core_academic_periods','tutorias_grupos','tutorias_asignaciones','tutorias_alumnos_grupo','tutorias_historial_academico')


def scalar(c, sql, **params):
    return c.execute(text(sql), params).scalar_one()


def verify(c):
    database, user = c.execute(text('SELECT current_database(), current_user')).one()
    if database != DB or user != 'tutorias_dev':
        raise RuntimeError(f'Conexión prohibida: {database} / {user}')
    host_port = c.execute(text('SELECT inet_server_addr()::text, inet_server_port()')).one()
    print(f'Base: {database} | usuario: {user} | servidor: {host_port[0]}:{host_port[1]}')
    present = set(inspect(c).get_table_names())
    if set(TABLES) - present:
        raise RuntimeError(f'Faltan tablas: {sorted(set(TABLES) - present)}')
    periods = c.execute(text('SELECT id, code, start_date, end_date FROM core_academic_periods WHERE code = ANY(:codes)'), {'codes':list(PERIODS)}).mappings().all()
    if len(periods) != 4 or {p['code'] for p in periods} != set(PERIODS):
        raise RuntimeError('Los cuatro periodos académicos esperados no existen o no son únicos')
    periods = {p['code']:dict(p) for p in periods}
    tutors = {r['id']:r for r in c.execute(text('SELECT id, first_name, last_name FROM core_users WHERE id = ANY(:ids)'), {'ids':[x[2] for x in COHORTS]}).mappings()}
    if len(tutors) != 5:
        raise RuntimeError('Faltan tutores esperados (IDs 106–110)')
    programs = {r['name']:r['id'] for r in c.execute(text('SELECT id, name FROM core_programs')).mappings()}
    for _, name, *_ in COHORTS:
        if name != 'Licenciatura en Administración' and name not in programs:
            raise RuntimeError(f'Carrera faltante: {name}')
    # Identificar el conjunto antiguo solo por el marcador explícito de la carga anterior.
    old = [r[0] for r in c.execute(text("SELECT id FROM core_users WHERE control_number LIKE 'SYN-A-%' ORDER BY id"))]
    if len(old) != 100:
        raise RuntimeError(f'Se esperaban exactamente 100 usuarios SYN-A-*, encontrados: {len(old)}')
    counts = {}
    for table, where, params in (
        ('core_student_profile','user_id = ANY(:ids)',{'ids':old}),
        ('tutorias_historial_academico','student_id = ANY(:ids)',{'ids':old}),
        ('tutorias_alumnos_grupo','student_id = ANY(:ids)',{'ids':old}),
    ):
        counts[table] = scalar(c, f'SELECT count(*) FROM {table} WHERE {where}', **params)
    if counts['core_student_profile'] != 100 or counts['tutorias_historial_academico'] != 1600 or counts['tutorias_alumnos_grupo'] != 385:
        raise RuntimeError(f'Los conteos antiguos cambiaron: {counts}. Se detiene para proteger datos.')
    groups = [r[0] for r in c.execute(text('SELECT DISTINCT group_id FROM tutorias_alumnos_grupo WHERE student_id = ANY(:ids)'), {'ids':old})]
    if len(groups) != 40:
        raise RuntimeError(f'Se esperaban 40 grupos antiguos, encontrados {len(groups)}')
    if scalar(c, 'SELECT count(*) FROM tutorias_alumnos_grupo WHERE group_id = ANY(:ids) AND NOT(student_id = ANY(:students))', ids=groups, students=old):
        raise RuntimeError('Hay alumnos ajenos en grupos antiguos; no se puede borrar')
    if scalar(c, 'SELECT count(*) FROM tutorias_asignaciones WHERE group_id = ANY(:ids)', ids=groups) != 40:
        raise RuntimeError('Las asignaciones antiguas cambiaron')
    if scalar(c, 'SELECT count(*) FROM tutorias_grupos WHERE id = ANY(:ids)', ids=groups) != 40:
        raise RuntimeError('Los grupos antiguos cambiaron')
    if scalar(c, 'SELECT count(*) FROM tutorias_asignaciones WHERE (tutor_user_id = ANY(:ids) OR assigned_by_id = ANY(:ids))', ids=old):
        raise RuntimeError('Usuarios sintéticos referenciados como tutores/asignadores; abortado')
    if scalar(c, 'SELECT count(*) FROM tutorias_historial_academico WHERE student_id = ANY(:ids) AND source IS DISTINCT FROM :source', ids=old, source='synthetic'):
        raise RuntimeError('Historial antiguo contiene registros no sintéticos')
    # Bloqueo conservador: cualquier otra FK que apunte a usuarios o grupos antiguos impide borrar.
    for target, ids, allowed in (
        ('core_users',old, {'core_student_profile','tutorias_historial_academico','tutorias_alumnos_grupo'}),
        ('tutorias_grupos',groups, {'tutorias_asignaciones','tutorias_alumnos_grupo'}),
    ):
        fk = c.execute(text('''
          SELECT con.conname, src.relname AS child_table, att.attname AS child_col
          FROM pg_constraint con
          JOIN pg_class parent ON parent.oid=con.confrelid
          JOIN pg_class src ON src.oid=con.conrelid
          JOIN unnest(con.conkey) WITH ORDINALITY AS cols(attnum, ord) ON true
          JOIN pg_attribute att ON att.attrelid=src.oid AND att.attnum=cols.attnum
          WHERE con.contype='f' AND parent.relname=:target
          AND array_length(con.conkey,1)=1
        '''), {'target':target}).mappings()
        for f in fk:
            if f['child_table'] in allowed:
                continue
            if not f['child_table'].replace('_','').isalnum() or not f['child_col'].replace('_','').isalnum():
                raise RuntimeError('Identificador FK inesperado')
            n = scalar(c, f'SELECT count(*) FROM "{f["child_table"]}" WHERE "{f["child_col"]}" = ANY(:ids)', ids=ids)
            if n:
                raise RuntimeError(f'FK externa {f["child_table"]}.{f["child_col"]}: {n} referencias. Abortado.')
    print(f'Antiguos verificados: {len(old)} alumnos, {len(groups)} grupos, {counts["tutorias_historial_academico"]} notas')
    return periods, programs, old, groups


def plan(periods):
    rng = Random(20261114)
    rows = []
    histories = []
    groups = []
    for ci, (slug, career, tutor, first_sem, cohort_year) in enumerate(COHORTS):
        for pi, code in enumerate(PERIODS):
            semester = first_sem + pi
            group_code = f'{semester:02d}01'
            groups.append((slug, code, group_code, tutor))
        for i in range(20):
            idx = ci*20+i
            control = f'L{cohort_year}{111000+idx:06d}'
            profile = 'regular' if i < 13 else 'irregular' if i < 18 else 'riesgo'
            rows.append((idx, slug, career, control, FIRST[(idx*7)%20], LAST[(idx*3)%20], LAST[(idx*11+5)%20], profile))
            pending = []
            for pi, code in enumerate(PERIODS):
                pendientes_anteriores = list(pending)
                pending = []
                semester = first_sem + pi
                for subject in materias_de(slug, semester):
                    if code == '2026B':
                        # Periodo activo: asignatura inscrita, todavía sin evaluación final.
                        histories.append((idx, code, subject, None, None, 'ORDINARIO', 1, semester))
                    else:
                        fail_probability = {'regular':.025,'irregular':.18,'riesgo':.37}[profile]
                        fail = rng.random() < fail_probability
                        grade = rng.randint(42, 68) if fail else rng.randint(70, 100)
                        histories.append((idx, code, subject, grade, 'REPROBADA' if fail else 'APROBADA', 'ORDINARIO', 1, semester))
                        if fail:
                            pending.append((subject, 1))
                if pi > 0 and pendientes_anteriores:
                    subject, previous_attempt = pendientes_anteriores.pop(0)
                    if code == '2026B':
                        # Recursamiento en curso, sin resultado ni nota definitiva.
                        histories.append((idx, code, subject, None, None, 'RECURSACION', previous_attempt+1, semester))
                    else:
                        fail = rng.random() < (.12 if profile != 'riesgo' else .35)
                        grade = rng.randint(48, 68) if fail else rng.randint(70, 91)
                        histories.append((idx, code, subject, grade, 'REPROBADA' if fail else 'APROBADA', 'RECURSACION', previous_attempt+1, semester))
                        if fail:
                            pending.append((subject, previous_attempt+1))
                pending.extend(pendientes_anteriores)
    assert len(rows)==100 and len(groups)==20
    return rows, groups, histories



def apply(c, periods, programs, old, old_groups, students, groups, histories):
    # Prevenir choques con cualquier usuario existente, no solo con los sintéticos.
    controls = [r[3] for r in students]
    if scalar(c, 'SELECT count(*) FROM core_users WHERE control_number = ANY(:controls)', controls=controls):
        raise RuntimeError('Hay números de control nuevos ya existentes; abortado')
    c.execute(text('DELETE FROM tutorias_historial_academico WHERE student_id = ANY(:ids)'), {'ids':old})
    c.execute(text('DELETE FROM tutorias_alumnos_grupo WHERE student_id = ANY(:ids)'), {'ids':old})
    c.execute(text('DELETE FROM tutorias_asignaciones WHERE group_id = ANY(:ids)'), {'ids':old_groups})
    c.execute(text('DELETE FROM tutorias_grupos WHERE id = ANY(:ids)'), {'ids':old_groups})
    c.execute(text('DELETE FROM core_student_profile WHERE user_id = ANY(:ids)'), {'ids':old})
    c.execute(text('DELETE FROM core_users WHERE id = ANY(:ids)'), {'ids':old})
    if 'Licenciatura en Administración' not in programs:
        programs['Licenciatura en Administración'] = c.execute(text('''
            INSERT INTO core_programs (name, level) VALUES (:name,'licenciatura') RETURNING id
        '''), {'name':'Licenciatura en Administración'}).scalar_one()
    student_ids = {}
    for idx, slug, career, control, first, last, middle, profile in students:
        uid = c.execute(text('''
          INSERT INTO core_users (username, control_number, password_hash, first_name, last_name, middle_name, is_active, must_change_password)
          VALUES (:username,:control,:hash,:first,:last,:middle,false,false) RETURNING id
        '''), {'username':f'demo_tut_{control.lower()}', 'control':control, 'hash':'!DISABLED_SYNTHETIC_ACCOUNT!', 'first':first, 'last':last, 'middle':middle}).scalar_one()
        student_ids[idx] = uid
        c.execute(text('''
          INSERT INTO core_student_profile (user_id,program_id,program_text,estatus_alumno)
          VALUES (:uid,:program,:name,'INSCRITO')
        '''), {'uid':uid,'program':programs[career],'name':career})
    group_ids = {}
    for slug, period_code, group_code, tutor in groups:
        career = next(row[1] for row in COHORTS if row[0] == slug)
        period = periods[period_code]
        gid = c.execute(text('''
          INSERT INTO tutorias_grupos (program_id,period_id,code,name,status)
          VALUES (:program,:period,:code,:name,:status) RETURNING id
        '''), {'program':programs[career],'period':period['id'],'code':group_code,'name':f'{career} {group_code}', 'status':'ACTIVE' if period_code=='2026B' else 'ARCHIVED'}).scalar_one()
        group_ids[(slug,period_code)] = gid
        c.execute(text('INSERT INTO tutorias_asignaciones (group_id,tutor_user_id) VALUES (:gid,:tutor)'), {'gid':gid,'tutor':tutor})
    for idx, slug, career, control, first, last, middle, profile in students:
        for code in PERIODS:
            period = periods[code]
            c.execute(text('''
              INSERT INTO tutorias_alumnos_grupo (group_id,period_id,student_id,status,enrolled_at)
              VALUES (:gid,:pid,:uid,:status,:enrolled)
            '''), {'gid':group_ids[(slug,code)], 'pid':period['id'],'uid':student_ids[idx], 'status':'ENROLLED' if code=='2026B' else 'COMPLETED', 'enrolled':datetime.combine(period['start_date'],datetime.min.time())})
    for idx, code, subject, grade, result, evaluation, attempt, semester in histories:
        c.execute(text('''
          INSERT INTO tutorias_historial_academico
          (student_id,period_id,subject_code,subject_name,grade,result,evaluation_type,attempt_number,source,notes)
          VALUES (:uid,:pid,NULL,:subject,:grade,:result,:evaluation,:attempt,'synthetic',:notes)
        '''), {'uid':student_ids[idx], 'pid':periods[code]['id'], 'subject':subject, 'grade':grade,'result':result,'evaluation':evaluation,'attempt':attempt,'notes':f'Datos ficticios; semestre {semester}'})
    if scalar(c, 'SELECT count(*) FROM core_users WHERE id = ANY(:ids)', ids=list(student_ids.values())) != 100:
        raise RuntimeError('Validación final de alumnos falló')
    if scalar(c, 'SELECT count(*) FROM tutorias_alumnos_grupo WHERE student_id = ANY(:ids)', ids=list(student_ids.values())) != 400:
        raise RuntimeError('Validación final de inscripciones falló')
    if scalar(c, 'SELECT count(*) FROM tutorias_historial_academico WHERE student_id = ANY(:ids)', ids=list(student_ids.values())) != len(histories):
        raise RuntimeError('Validación final de historial falló')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--apply', action='store_true', help='Aplicar reconstrucción (requiere --confirm y --backup)')
    parser.add_argument('--confirm', default='', help='Debe ser RECONSTRUIR-TUTORIAS-DEV')
    parser.add_argument('--backup', type=Path, help='Ruta local a un respaldo existente')
    args = parser.parse_args()
    if args.apply:
        if args.confirm != 'RECONSTRUIR-TUTORIAS-DEV':
            parser.error('Falta --confirm RECONSTRUIR-TUTORIAS-DEV')
        if not args.backup or not args.backup.is_file() or args.backup.stat().st_size < 1000:
            parser.error('Falta --backup con archivo de respaldo existente y no vacío')
    url = get_settings().DATABASE_URL
    engine = create_engine(str(url), pool_pre_ping=True)
    try:
        with engine.connect() as conn:
            periods, programs, old, old_groups = verify(conn)
            students, groups, histories = plan(periods)
            counts = Counter(h[4] for h in histories)
            recurs = sum(h[5]=='RECURSACION' for h in histories)
            print(f'PLAN: {len(students)} alumnos | {len(groups)} grupos | 400 inscripciones | 20 asignaciones')
            print(f'HISTORIAL: {len(histories)} evaluaciones | {dict(counts)} | {recurs} recursamientos')
            print('EN CURSO (2026B):', sum(h[1] == '2026B' and h[3] is None and h[4] is None for h in histories))
            print('Carreras:', ', '.join(x[1] for x in COHORTS))
            if not args.apply:
                print('SIMULACIÓN COMPLETADA: NO SE MODIFICÓ LA BASE DE DATOS')
                return
        # Segunda comprobación dentro de una única transacción con bloqueo.
        with engine.begin() as conn:
            conn.execute(text('SET LOCAL lock_timeout = :timeout'), {'timeout':'5s'})
            conn.execute(text('LOCK TABLE core_users, core_student_profile, tutorias_grupos, tutorias_asignaciones, tutorias_alumnos_grupo, tutorias_historial_academico IN SHARE ROW EXCLUSIVE MODE'))
            periods, programs, old, old_groups = verify(conn)
            apply(conn, periods, programs, old, old_groups, students, groups, histories)
        print('APLICACIÓN COMPLETADA: transacción confirmada')
    finally:
        engine.dispose()


if __name__ == '__main__':
    main()
