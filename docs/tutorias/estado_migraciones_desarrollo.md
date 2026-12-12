# Estado de migraciones del modulo Tutorias

## Entorno revisado

- Base de datos: `tutorias_dev`
- Motor: PostgreSQL
- Esquema: `public`
- Tablas existentes: 22
- Tablas del modulo Tutorias: 4
- Tabla `alembic_version`: ausente

## Migraciones del modulo

### tu20261113a

Archivo: `tu20261113a_tutorias_initial_schema.py`

Crea las tablas:

- `tutorias_grupos`
- `tutorias_alumnos_grupo`
- `tutorias_asignaciones`
- `tutorias_historial_academico`

Revision anterior: `d1r3ct0ry03`.

### tu20261117b

Archivo: `tu20261117b_tutorias_coordinator_role.py`

- Revision anterior: `tu20261113a`.
- Configura el rol `coordinator`.
- Utiliza cinco permisos de Tutorias.
- No asigna automaticamente el rol a usuarios.
- No concede consolidacion institucional.
- Usa operaciones idempotentes para rol y permisos.
- Su `downgrade()` no elimina el rol compartido.

## Verificaciones realizadas

- Las 22 tablas existentes coinciden con sus modelos
  en columnas, tipos, nulabilidad y claves primarias.
- Las cuatro tablas de Tutorias tienen sus dependencias
  directas disponibles.
- Alembic registra las cuatro tablas de Tutorias.
- La cadena de Alembic tiene 101 revisiones.
- Revision principal actual: `tu20261117b`.
- El rol coordinador tiene los cinco permisos previstos.
- Los reportes y controles de acceso fueron probados
  mediante solicitudes HTTP y exportaciones Excel.

## Decision de seguridad

`tutorias_dev` es una base parcial de desarrollo.

No ejecutar directamente sobre ella:

- `alembic upgrade head`
- `alembic stamp head`
- `alembic downgrade`
- `alembic revision --autogenerate`

La ausencia de `alembic_version` no demuestra que
ninguna migracion historica haya sido aplicada.

No registrar revisiones como ejecutadas sin verificar
su correspondencia con el esquema real.

## Instalaciones futuras

Para una instalacion nueva:

1. Utilizar una base de datos independiente.
2. Validar el procedimiento oficial de instalacion ITCJ.
3. Comprobar todas las dependencias y revisiones previas.
4. Ejecutar migraciones solo tras revisar su impacto.
5. Verificar la estructura y permisos resultantes.
6. Asignar usuarios coordinadores mediante el mecanismo
   autorizado de administracion de roles.

## Pendientes

- Definir procedimiento reproducible para bases parciales.
- Verificar integracion real con datos del SII.
- Revisar equivalencias de materias y planes de estudio.
- Sustituir claves JWT de desarrollo antes de produccion.
- Validar instalacion completa en un entorno aislado.
