# Conexión inicial de Tutorías con FastAPI y SQLAlchemy

## Qué incluye
- Dependencia `get_db()` basada en `itcj2.database.SessionLocal`.
- Endpoint `GET /api/tutorias/v2/dashboard/resumen`.
- Página `GET /tutorias/`.
- Servicio que verifica la conexión a la base central mediante `SELECT 1`.
- Esquema de respuesta para el panel.

## Estado de esta versión
La conexión SQLAlchemy se prueba de forma real. Los indicadores de grupos, alumnos,
reportes y periodos permanecen como `null` y `data_configured=false` porque todavía
no se han confirmado los nombres de columnas, relaciones y tablas reales del sistema.
No se deben sustituir por ceros: cero significaría que se consultó la BD y no hay
registros; null significa que el indicador aún no está conectado.

## Integración
1. Copiar `itcj2/apps/tutorias/` al proyecto central.
2. Registrar `itcj2.apps.tutorias.router.router` en el registro central `itcj2/routers.py`,
   siguiendo exactamente el patrón usado por las otras apps.
3. Verificar que `request.app.state.templates` sea el acceso real a Jinja2 en el proyecto.
   Si `itcj2/templates.py` expone otra variable o helper, reemplazarlo.
4. Verificar que `itcj2.database.SessionLocal` sea el nombre real de la factoría de sesiones.
5. Proteger las páginas y endpoints con el mecanismo central de autenticación y permisos.
   Los valores temporales de nombre, rol y permisos en `pages/router.py` deben sustituirse
   por el usuario autenticado y los permisos reales. Ocultar un enlace en Jinja2 no es
   una medida de autorización.
6. Asegurar que el montaje de archivos estáticos coincida con las rutas indicadas en
   `base.html` y la configuración de static de la plataforma.

## Siguiente paso para conectar datos reales
Confirmar los atributos y relaciones de los modelos centrales:
- `AcademicPeriod`
- `User`
- modelos de grupos/alumnos (posiblemente en AgendaTec u otro módulo académico)
- asignación de tutor a grupo

Con esos modelos se implementarán los conteos y el selector de periodos usando ORM,
sin crear tablas duplicadas.
