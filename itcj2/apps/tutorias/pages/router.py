from datetime import date

from fastapi import APIRouter, Depends, Request
from sqlalchemy.exc import SQLAlchemyError
from sqlalchemy.orm import Session

from itcj2.apps.tutorias.api.dependencies import get_db
from itcj2.apps.tutorias.auth import require_tutorias_dashboard_page
from itcj2.apps.tutorias.pages.nav import render_tutorias
from itcj2.apps.tutorias.services.dashboard_service import (
    get_dashboard_data,
    get_admin_dashboard_data,
    get_coordinator_dashboard_data,
)
from itcj2.apps.tutorias.services.access_scope_service import (
    get_tutorias_access_scope,
)
from itcj2.exceptions import PageForbidden
from itcj2.core.services.authz_service import effective_perms


router = APIRouter(
    prefix="/tutorias",
    tags=["Tutorias - Pages"],
)



@router.get("/", name="tutorias:dashboard")
def dashboard(
    request: Request,
    periodo_id: str | None = None,
    db: Session = Depends(get_db),
    user: dict = Depends(require_tutorias_dashboard_page),
):
    dashboard_data = None
    usuario_id = int(user["sub"])

    try:
        alcance = get_tutorias_access_scope(
            db=db,
            user_id=usuario_id,
        )

        if alcance.scope == "institutional":
            dashboard_data = get_admin_dashboard_data(
                db=db,
                period_id=periodo_id,
            )

        elif alcance.scope == "coordinator":
            dashboard_data = get_coordinator_dashboard_data(
                db=db,
                coordinator_user_id=usuario_id,
                period_id=periodo_id,
            )

        elif alcance.scope == "tutor":
            dashboard_data = get_dashboard_data(
                db=db,
                tutor_user_id=usuario_id,
                period_id=periodo_id,
            )

        else:
            raise PermissionError(
                "Alcance academico no autorizado."
            )

    except (ValueError, PermissionError):
        raise PageForbidden(has_app_access=True)

    nombres_roles = {
        "institutional": "Administracion de Tutorias",
        "coordinator": "Jefatura de Carrera",
        "tutor": "Tutorias",
    }

    es_admin_tutorias = alcance.scope == "institutional"

    context = {
        "active_page": "dashboard",
        "current_user_name": user.get("name") or "Usuario",
        "current_user_role": nombres_roles[alcance.scope],
        "can_consolidate": es_admin_tutorias,

        "academic_periods": (
            [item.model_dump() for item in dashboard_data.academic_periods]
            if dashboard_data else []
        ),

        "selected_period_id": (
            dashboard_data.selected_period_id
            if dashboard_data else None
        ),

        "selected_period_name": (
            dashboard_data.selected_period_name
            if dashboard_data else None
        ),

        "selected_period_description": (
            "Informacion del periodo academico"
            if dashboard_data and dashboard_data.selected_period_name
            else "Selecciona un periodo academico."
        ),

        "selected_period_status": (
            "Seleccionado"
            if dashboard_data and dashboard_data.selected_period_name
            else "Sin periodo"
        ),

        "summary": (
            dashboard_data.summary.model_dump()
            if dashboard_data
            else {
                "groups": None,
                "students": None,
                "pending_reports": None,
                "periods": None,
            }
        ),

        "academic_summary": (
            dashboard_data.academic_summary
            if dashboard_data else []
        ),

        "recent_activity": (
            dashboard_data.recent_activity
            if dashboard_data else []
        ),

        "today_label": date.today().strftime("%d/%m/%Y"),
    }

    return render_tutorias(
        request=request,
        template="tutorias/dashboard.html",
        context=context,
    )



@router.get("/grupos", name="tutorias:grupos")
def pagina_grupos(
    request: Request,
    periodo_id: int | None = None,
    db: Session = Depends(get_db),
    user: dict = Depends(require_tutorias_dashboard_page),
):
    from sqlalchemy import text

    from itcj2.apps.tutorias.services.grupos_service import (
        obtener_grupos_tutor,
        obtener_grupos_coordinador,
        obtener_grupos_institucional,
    )

    usuario_id = int(user["sub"])

    permisos = set(
        effective_perms(
            db,
            usuario_id,
            "tutorias",
            include_positions=True,
        )["effective"]
    )

    if "tutorias.groups.view" not in permisos:
        raise PageForbidden(has_app_access=True)

    try:
        alcance = get_tutorias_access_scope(
            db=db,
            user_id=usuario_id,
        )
    except PermissionError:
        raise PageForbidden(has_app_access=True)

    # Periodos con grupos autorizados para este usuario.
    if alcance.scope == "institutional":
        grupos_disponibles = obtener_grupos_institucional(
            db=db,
        )

    elif alcance.scope == "coordinator":
        grupos_disponibles = obtener_grupos_coordinador(
            db=db,
            coordinator_user_id=usuario_id,
        )

    elif alcance.scope == "tutor":
        grupos_disponibles = obtener_grupos_tutor(
            db=db,
            tutor_user_id=usuario_id,
        )

    else:
        raise PageForbidden(has_app_access=True)

    periodos_ids = sorted({
        grupo["period_id"]
        for grupo in grupos_disponibles
    })

    periodos = db.execute(
        text("""
            SELECT id, name, start_date
            FROM core_academic_periods
            WHERE id = ANY(:periodos_ids)
            ORDER BY start_date DESC, id DESC
        """),
        {"periodos_ids": periodos_ids},
    ).mappings().all()

    academic_periods = [
        {"id": p["id"], "name": p["name"]}
        for p in periodos
    ]

    if periodo_id is None:
        seleccionado = periodos[0] if periodos else None
    else:
        seleccionado = next(
            (p for p in periodos if p["id"] == periodo_id),
            None,
        )

        if seleccionado is None:
            raise PageForbidden(has_app_access=True)

    selected_period_id = (
        seleccionado["id"] if seleccionado else None
    )

    selected_period_name = (
        seleccionado["name"]
        if seleccionado
        else "Sin periodo seleccionado"
    )

    grupos = [
        grupo
        for grupo in grupos_disponibles
        if grupo["period_id"] == selected_period_id
    ]

    nombres_roles = {
        "institutional": "Administracion de Tutorias",
        "coordinator": "Jefatura de Carrera",
        "tutor": "Tutorias",
    }

    context = {
        "active_page": "grupos",
        "current_user_name": user.get("name") or "Usuario",
        "current_user_role": nombres_roles[alcance.scope],
        "can_consolidate": alcance.scope == "institutional",
        "academic_periods": academic_periods,
        "selected_period_id": selected_period_id,
        "selected_period_name": selected_period_name,
        "grupos": grupos,
        "total_grupos": len(grupos),
        "total_alumnos": sum(
            grupo["students"] for grupo in grupos
        ),
    }

    return render_tutorias(
        request=request,
        template="tutorias/grupos.html",
        context=context,
    )



@router.get("/alumnos", name="tutorias:alumnos")
def pagina_alumnos(
    request: Request,
    periodo_id: int | None = None,
    grupo_id: int | None = None,
    db: Session = Depends(get_db),
    user: dict = Depends(require_tutorias_dashboard_page),
):
    from sqlalchemy import text

    from itcj2.apps.tutorias.services.grupos_service import (
        obtener_grupos_tutor,
        obtener_grupos_coordinador,
        obtener_grupos_institucional,
    )
    from itcj2.apps.tutorias.services.alumnos_service import (
        obtener_alumnos_tutor,
        obtener_alumnos_coordinador,
        obtener_alumnos_institucional,
    )

    usuario_id = int(user["sub"])

    permisos = set(
        effective_perms(
            db,
            usuario_id,
            "tutorias",
            include_positions=True,
        )["effective"]
    )

    if "tutorias.students.view" not in permisos:
        raise PageForbidden(has_app_access=True)

    try:
        alcance = get_tutorias_access_scope(
            db=db,
            user_id=usuario_id,
        )
    except PermissionError:
        raise PageForbidden(has_app_access=True)

    # Obtener grupos autorizados, incluyendo periodos historicos.
    if alcance.scope == "institutional":
        grupos_disponibles = obtener_grupos_institucional(
            db=db,
        )

    elif alcance.scope == "coordinator":
        grupos_disponibles = obtener_grupos_coordinador(
            db=db,
            coordinator_user_id=usuario_id,
        )

    elif alcance.scope == "tutor":
        grupos_disponibles = obtener_grupos_tutor(
            db=db,
            tutor_user_id=usuario_id,
        )

    else:
        raise PageForbidden(has_app_access=True)

    periodos_ids = sorted({
        grupo["period_id"]
        for grupo in grupos_disponibles
    })

    periodos = db.execute(
        text("""
            SELECT id, name, start_date
            FROM core_academic_periods
            WHERE id = ANY(:periodos_ids)
            ORDER BY start_date DESC, id DESC
        """),
        {"periodos_ids": periodos_ids},
    ).mappings().all()

    academic_periods = [
        {"id": p["id"], "name": p["name"]}
        for p in periodos
    ]

    if periodo_id is None:
        seleccionado = periodos[0] if periodos else None
    else:
        seleccionado = next(
            (p for p in periodos if p["id"] == periodo_id),
            None,
        )

        if seleccionado is None:
            raise PageForbidden(has_app_access=True)

    selected_period_id = (
        seleccionado["id"] if seleccionado else None
    )

    selected_period_name = (
        seleccionado["name"]
        if seleccionado
        else "Sin periodo disponible"
    )

    grupos = [
        grupo
        for grupo in grupos_disponibles
        if grupo["period_id"] == selected_period_id
    ]

    # Validar el grupo antes de consultar estudiantes.
    if grupo_id is not None:
        grupos_autorizados = {
            grupo["group_id"] for grupo in grupos
        }

        if grupo_id not in grupos_autorizados:
            raise PageForbidden(has_app_access=True)

    alumnos = []

    if selected_period_id is not None:
        try:
            if alcance.scope == "institutional":
                alumnos = obtener_alumnos_institucional(
                    db=db,
                    periodo_id=selected_period_id,
                    grupo_id=grupo_id,
                )

            elif alcance.scope == "coordinator":
                alumnos = obtener_alumnos_coordinador(
                    db=db,
                    coordinator_user_id=usuario_id,
                    periodo_id=selected_period_id,
                    grupo_id=grupo_id,
                )

            else:
                alumnos = obtener_alumnos_tutor(
                    db=db,
                    tutor_user_id=usuario_id,
                    periodo_id=selected_period_id,
                    grupo_id=grupo_id,
                )

        except ValueError:
            raise PageForbidden(has_app_access=True)

    nombres_roles = {
        "institutional": "Administracion de Tutorias",
        "coordinator": "Jefatura de Carrera",
        "tutor": "Tutorias",
    }

    context = {
        "active_page": "alumnos",
        "current_user_name": user.get("name") or "Usuario",
        "current_user_role": nombres_roles[alcance.scope],
        "can_consolidate": alcance.scope == "institutional",
        "academic_periods": academic_periods,
        "selected_period_id": selected_period_id,
        "selected_period_name": selected_period_name,
        "selected_group_id": grupo_id,
        "grupos": grupos,
        "alumnos": alumnos,
        "total_alumnos": len(alumnos),
        "total_grupos": len(grupos),
    }

    return render_tutorias(
        request=request,
        template="tutorias/alumnos.html",
        context=context,
    )



@router.get("/alumnos/{alumno_id}", name="tutorias:expediente")
def pagina_expediente(
    request: Request,
    alumno_id: int,
    periodo_id: int | None = None,
    db: Session = Depends(get_db),
    user: dict = Depends(require_tutorias_dashboard_page),
):
    from sqlalchemy import text

    from itcj2.apps.tutorias.services.expediente_service import (
        obtener_expediente_alumno,
        obtener_expediente_coordinador,
        obtener_expediente_institucional,
    )
    from itcj2.apps.tutorias.services.grupos_service import (
        obtener_grupos_tutor,
        obtener_grupos_coordinador,
        obtener_grupos_institucional,
    )

    usuario_id = int(user["sub"])

    permisos = set(
        effective_perms(
            db,
            usuario_id,
            "tutorias",
            include_positions=True,
        )["effective"]
    )

    if "tutorias.students.view" not in permisos:
        raise PageForbidden(has_app_access=True)

    try:
        alcance = get_tutorias_access_scope(
            db=db,
            user_id=usuario_id,
        )
    except PermissionError:
        raise PageForbidden(has_app_access=True)

    # Autorizar el expediente mediante el servicio del alcance.
    try:
        if alcance.scope == "institutional":
            expediente = obtener_expediente_institucional(
                db=db,
                alumno_id=alumno_id,
            )
            grupos_disponibles = obtener_grupos_institucional(
                db=db,
            )

        elif alcance.scope == "coordinator":
            expediente = obtener_expediente_coordinador(
                db=db,
                coordinator_user_id=usuario_id,
                alumno_id=alumno_id,
            )
            grupos_disponibles = obtener_grupos_coordinador(
                db=db,
                coordinator_user_id=usuario_id,
            )

        elif alcance.scope == "tutor":
            expediente = obtener_expediente_alumno(
                db=db,
                tutor_user_id=usuario_id,
                alumno_id=alumno_id,
            )
            grupos_disponibles = obtener_grupos_tutor(
                db=db,
                tutor_user_id=usuario_id,
            )

        else:
            raise PageForbidden(has_app_access=True)

    except ValueError:
        raise PageForbidden(has_app_access=True)

    # Construir periodos visibles para el usuario.
    periodos_ids = sorted({
        grupo["period_id"]
        for grupo in grupos_disponibles
    })

    periodos = db.execute(
        text("""
            SELECT id, name, start_date
            FROM core_academic_periods
            WHERE id = ANY(:periodos_ids)
            ORDER BY start_date DESC, id DESC
        """),
        {"periodos_ids": periodos_ids},
    ).mappings().all()

    academic_periods = [
        {"id": p["id"], "name": p["name"]}
        for p in periodos
    ]

    if periodo_id is None:
        seleccionado = periodos[0] if periodos else None
    else:
        seleccionado = next(
            (p for p in periodos if p["id"] == periodo_id),
            None,
        )

        if seleccionado is None:
            raise PageForbidden(has_app_access=True)

    # Calcular permisos por alumno y periodo en el servidor.
    from itcj2.apps.tutorias.services.captura_access_service import (
        autorizar_captura_historial,
    )

    puede_crear = (
        "tutorias.history.create" in permisos
        and alcance.scope in {"tutor", "coordinator"}
    )

    puede_editar = (
        "tutorias.history.edit" in permisos
        and alcance.scope in {"tutor", "coordinator"}
    )

    capture_periods = []

    if puede_crear:
        for periodo in academic_periods:
            try:
                autorizar_captura_historial(
                    db=db,
                    user_id=usuario_id,
                    student_id=alumno_id,
                    periodo_id=periodo["id"],
                    permiso="tutorias.history.create",
                )
            except PermissionError:
                continue

            capture_periods.append(periodo)

    editable_history_ids = []

    if puede_editar:
        for registro in expediente["historial"]:
            if registro.get("source") != "manual":
                continue

            try:
                autorizar_captura_historial(
                    db=db,
                    user_id=usuario_id,
                    student_id=alumno_id,
                    periodo_id=registro["period_id"],
                    permiso="tutorias.history.edit",
                )
            except PermissionError:
                continue

            editable_history_ids.append(registro["id"])

    nombres_roles = {
        "institutional": "Administracion de Tutorias",
        "coordinator": "Jefatura de Carrera",
        "tutor": "Tutorias",
    }

    from itcj2.apps.tutorias.services.csrf_service import (
        generar_csrf_historial,
        generar_identificador_recuperacion,
    )

    context = {
        **expediente,
        "active_page": "alumnos",
        "alumno_id": alumno_id,
        "current_user_name": user.get("name") or "Usuario",
        "current_user_role": nombres_roles[alcance.scope],
        "can_consolidate": alcance.scope == "institutional",
        "academic_periods": academic_periods,
        "can_create_history": bool(capture_periods),
        "capture_periods": capture_periods,
        "editable_history_ids": editable_history_ids,
        "csrf_history_token": (
            generar_csrf_historial(request)
            if capture_periods or editable_history_ids
            else None
        ),
        "recovery_session_id": (
            generar_identificador_recuperacion(request)
            if capture_periods
            else None
        ),
        "selected_period_id": (
            seleccionado["id"] if seleccionado else None
        ),
        "selected_period_name": (
            seleccionado["name"]
            if seleccionado
            else "Sin periodo disponible"
        ),
    }

    return render_tutorias(
        request=request,
        template="tutorias/expediente.html",
        context=context,
    )



@router.get("/historial", name="tutorias:historial")
def pagina_historial(
    request: Request,
    periodo_id: int | None = None,
    grupo_id: int | None = None,
    db: Session = Depends(get_db),
    user: dict = Depends(require_tutorias_dashboard_page),
):
    from sqlalchemy import text

    from itcj2.apps.tutorias.services.alumnos_service import (
        obtener_alumnos_tutor,
        obtener_alumnos_coordinador,
        obtener_alumnos_institucional,
    )
    from itcj2.apps.tutorias.services.grupos_service import (
        obtener_grupos_tutor,
        obtener_grupos_coordinador,
        obtener_grupos_institucional,
    )
    from itcj2.apps.tutorias.services.historial_service import (
        obtener_historial_grupal,
    )

    usuario_id = int(user["sub"])

    permisos = set(
        effective_perms(
            db,
            usuario_id,
            "tutorias",
            include_positions=True,
        )["effective"]
    )

    if "tutorias.students.view" not in permisos:
        raise PageForbidden(has_app_access=True)

    try:
        alcance = get_tutorias_access_scope(
            db=db,
            user_id=usuario_id,
        )
    except PermissionError:
        raise PageForbidden(has_app_access=True)

    # Obtener exclusivamente los grupos autorizados.
    if alcance.scope == "institutional":
        todos_grupos = obtener_grupos_institucional(db=db)

    elif alcance.scope == "coordinator":
        todos_grupos = obtener_grupos_coordinador(
            db=db,
            coordinator_user_id=usuario_id,
        )

    elif alcance.scope == "tutor":
        todos_grupos = obtener_grupos_tutor(
            db=db,
            tutor_user_id=usuario_id,
        )

    else:
        raise PageForbidden(has_app_access=True)

    periodos_ids = sorted({
        grupo["period_id"]
        for grupo in todos_grupos
    })

    periodos = db.execute(
        text("""
            SELECT id, name, start_date
            FROM core_academic_periods
            WHERE id = ANY(:periodos_ids)
            ORDER BY start_date DESC, id DESC
        """),
        {"periodos_ids": periodos_ids},
    ).mappings().all()

    if periodo_id is None:
        seleccionado = periodos[0] if periodos else None
    else:
        seleccionado = next(
            (p for p in periodos if p["id"] == periodo_id),
            None,
        )
        if seleccionado is None:
            raise PageForbidden(has_app_access=True)

    periodo_seleccionado_id = (
        seleccionado["id"] if seleccionado else None
    )

    grupos = [
        grupo
        for grupo in todos_grupos
        if grupo["period_id"] == periodo_seleccionado_id
    ]

    # Validar el grupo incluso si no hay alumnos.
    if grupo_id is not None:
        ids_grupos = {
            grupo["group_id"] for grupo in grupos
        }
        if grupo_id not in ids_grupos:
            raise PageForbidden(has_app_access=True)

    if periodo_seleccionado_id is None:
        alumnos = []
    else:
        try:
            if alcance.scope == "institutional":
                alumnos = obtener_alumnos_institucional(
                    db=db,
                    periodo_id=periodo_seleccionado_id,
                    grupo_id=grupo_id,
                )

            elif alcance.scope == "coordinator":
                alumnos = obtener_alumnos_coordinador(
                    db=db,
                    coordinator_user_id=usuario_id,
                    periodo_id=periodo_seleccionado_id,
                    grupo_id=grupo_id,
                )

            elif alcance.scope == "tutor":
                alumnos = obtener_alumnos_tutor(
                    db=db,
                    tutor_user_id=usuario_id,
                    periodo_id=periodo_seleccionado_id,
                    grupo_id=grupo_id,
                )

            else:
                raise PageForbidden(has_app_access=True)

        except ValueError:
            raise PageForbidden(has_app_access=True)

    # Reutilizar los calculos academicos existentes.
    if periodo_seleccionado_id is not None:
        historial = obtener_historial_grupal(
            db=db,
            tutor_user_id=None,
            periodo_id=periodo_seleccionado_id,
            alumnos_autorizados=alumnos,
        )
    else:
        historial = {
            "alumnos": [],
            "resumen": {
                "total_alumnos": 0,
                "total_aprobadas": 0,
                "total_reprobadas": 0,
                "total_recursaciones": 0,
                "total_en_curso": 0,
                "alumnos_con_reprobadas": 0,
                "total_materias_pendientes": 0,
                "total_materias_regularizadas": 0,
                "alumnos_con_pendientes": 0,
            },
        }

    nombres_roles = {
        "institutional": "Administracion de Tutorias",
        "coordinator": "Jefatura de Carrera",
        "tutor": "Tutorias",
    }

    context = {
        "active_page": "historial",
        "current_user_name": user.get("name") or "Usuario",
        "current_user_role": nombres_roles[alcance.scope],
        "can_consolidate": alcance.scope == "institutional",
        "academic_periods": [
            {"id": p["id"], "name": p["name"]}
            for p in periodos
        ],
        "selected_period_id": periodo_seleccionado_id,
        "selected_period_name": (
            seleccionado["name"]
            if seleccionado
            else "Sin periodo disponible"
        ),
        "selected_group_id": grupo_id,
        "grupos": grupos,
        "alumnos": historial["alumnos"],
        "resumen": historial["resumen"],
    }

    return render_tutorias(
        request=request,
        template="tutorias/historial.html",
        context=context,
    )

@router.get("/reportes", name="tutorias:reportes")
def pagina_reportes(
    request: Request,
    periodo_id: int | None = None,
    grupo_id: int | None = None,
    db: Session = Depends(get_db),
    user: dict = Depends(require_tutorias_dashboard_page),
):
    from sqlalchemy import text

    from itcj2.apps.tutorias.services.grupos_service import (
        obtener_grupos_tutor,
        obtener_grupos_coordinador,
        obtener_grupos_institucional,
    )
    from itcj2.apps.tutorias.services.reportes_service import (
        obtener_reporte_semestral,
    )

    usuario_id = int(user["sub"])

    permisos = set(
        effective_perms(
            db,
            usuario_id,
            "tutorias",
            include_positions=True,
        )["effective"]
    )

    if "tutorias.students.view" not in permisos:
        raise PageForbidden(has_app_access=True)

    try:
        alcance = get_tutorias_access_scope(
            db=db,
            user_id=usuario_id,
        )
    except PermissionError:
        raise PageForbidden(has_app_access=True)

    if alcance.scope == "institutional":
        todos_grupos = obtener_grupos_institucional(db=db)

    elif alcance.scope == "coordinator":
        todos_grupos = obtener_grupos_coordinador(
            db=db,
            coordinator_user_id=usuario_id,
        )

    elif alcance.scope == "tutor":
        todos_grupos = obtener_grupos_tutor(
            db=db,
            tutor_user_id=usuario_id,
        )

    else:
        raise PageForbidden(has_app_access=True)

    periodos_ids = sorted({
        grupo["period_id"]
        for grupo in todos_grupos
    })

    periodos = db.execute(
        text("""
            SELECT id, name, start_date
            FROM core_academic_periods
            WHERE id = ANY(:periodos_ids)
            ORDER BY start_date DESC, id DESC
        """),
        {"periodos_ids": periodos_ids},
    ).mappings().all()

    if periodo_id is None:
        seleccionado = periodos[0] if periodos else None
    else:
        seleccionado = next(
            (p for p in periodos if p["id"] == periodo_id),
            None,
        )
        if seleccionado is None:
            raise PageForbidden(has_app_access=True)

    periodo_seleccionado_id = (
        seleccionado["id"] if seleccionado else None
    )

    grupos = [
        grupo
        for grupo in todos_grupos
        if grupo["period_id"] == periodo_seleccionado_id
    ]

    if grupo_id is not None:
        ids_autorizados = {
            grupo["group_id"] for grupo in grupos
        }

        if grupo_id not in ids_autorizados:
            raise PageForbidden(has_app_access=True)

    if periodo_seleccionado_id is not None:
        try:
            reporte = obtener_reporte_semestral(
                db=db,
                tutor_user_id=usuario_id,
                periodo_id=periodo_seleccionado_id,
                grupo_id=grupo_id,
            )
        except (ValueError, PermissionError):
            raise PageForbidden(has_app_access=True)
    else:
        reporte = {
            "alumnos": [],
            "resumen": {
                "total_alumnos": 0,
                "alumnos_inscritos": 0,
                "alumnos_regulares": 0,
                "alumnos_atencion": 0,
                "alumnos_prioritarios": 0,
                "total_materias_pendientes": 0,
                "total_materias_regularizadas": 0,
            },
        }

    nombres_roles = {
        "institutional": "Administracion de Tutorias",
        "coordinator": "Jefatura de Carrera",
        "tutor": "Tutorias",
    }

    context = {
        "active_page": "reportes",
        "current_user_name": user.get("name") or "Usuario",
        "current_user_role": nombres_roles[alcance.scope],
        "can_export": (
            "tutorias.reports.create" in permisos
        ),
        "can_consolidate": (
            alcance.scope == "institutional"
            and "tutorias.reports.consolidate" in permisos
        ),
        "academic_periods": [
            {"id": p["id"], "name": p["name"]}
            for p in periodos
        ],
        "selected_period_id": periodo_seleccionado_id,
        "selected_period_name": (
            seleccionado["name"]
            if seleccionado
            else "Sin periodo disponible"
        ),
        "selected_group_id": grupo_id,
        "grupos": grupos,
        "alumnos": reporte["alumnos"],
        "resumen": reporte["resumen"],
    }

    return render_tutorias(
        request=request,
        template="tutorias/reportes.html",
        context=context,
    )


@router.get("/reportes/excel", name="tutorias:reportes_excel")
def descargar_reporte_excel(
    periodo_id: int,
    grupo_id: int | None = None,
    db: Session = Depends(get_db),
    user: dict = Depends(require_tutorias_dashboard_page),
):
    from io import BytesIO

    from fastapi.responses import StreamingResponse
    from openpyxl import Workbook
    from openpyxl.styles import Alignment, Font, PatternFill
    from openpyxl.utils import get_column_letter

    from sqlalchemy import text

    from itcj2.core.services.authz_service import effective_perms
    from itcj2.apps.tutorias.services.access_scope_service import (
        get_tutorias_access_scope,
    )
    from itcj2.apps.tutorias.services.grupos_service import (
        obtener_grupos_tutor,
        obtener_grupos_coordinador,
        obtener_grupos_institucional,
    )
    from itcj2.apps.tutorias.services.reportes_service import (
        obtener_reporte_semestral,
    )

    usuario_id = int(user["sub"])

    permisos = set(
        effective_perms(
            db,
            usuario_id,
            "tutorias",
            include_positions=True,
        )["effective"]
    )

    if not {
        "tutorias.students.view",
        "tutorias.reports.create",
    }.issubset(permisos):
        raise PageForbidden(has_app_access=True)

    try:
        alcance = get_tutorias_access_scope(
            db=db,
            user_id=usuario_id,
        )
    except (ValueError, PermissionError):
        raise PageForbidden(has_app_access=True)

    if alcance.scope == "institutional":
        grupos = obtener_grupos_institucional(
            db=db,
            periodo_id=periodo_id,
        )

    elif alcance.scope == "coordinator":
        grupos = obtener_grupos_coordinador(
            db=db,
            coordinator_user_id=usuario_id,
            periodo_id=periodo_id,
        )

    elif alcance.scope == "tutor":
        grupos = obtener_grupos_tutor(
            db=db,
            tutor_user_id=usuario_id,
            periodo_id=periodo_id,
        )

    else:
        raise PageForbidden(has_app_access=True)

    if not grupos:
        raise PageForbidden(has_app_access=True)

    if grupo_id is not None:
        grupos_autorizados = {
            grupo["group_id"]
            for grupo in grupos
        }

        if grupo_id not in grupos_autorizados:
            raise PageForbidden(has_app_access=True)

    periodo = db.execute(
        text("""
            SELECT id, name
            FROM core_academic_periods
            WHERE id = :periodo_id
        """),
        {"periodo_id": periodo_id},
    ).mappings().one_or_none()

    if periodo is None:
        raise PageForbidden(has_app_access=True)

    nombre_periodo = periodo["name"]

    try:
        reporte = obtener_reporte_semestral(
            db=db,
            tutor_user_id=usuario_id,
            periodo_id=periodo_id,
            grupo_id=grupo_id,
        )
    except (ValueError, PermissionError):
        raise PageForbidden(has_app_access=True)

    resumen = reporte["resumen"]
    alumnos = reporte["alumnos"]

    libro = Workbook()
    hoja_resumen = libro.active
    hoja_resumen.title = "Resumen"
    hoja_alumnos = libro.create_sheet("Alumnos")
    hoja_materias = libro.create_sheet("Detalle de materias")

    # Evitar que textos externos se interpreten como fórmulas.
    def texto_seguro(valor):
        if valor is None:
            return ""
        if isinstance(valor, str) and valor.lstrip().startswith(
            ("=", "+", "-", "@")
        ):
            return "'" + valor
        return valor

    # Hoja 1: Resumen
    hoja_resumen.append(["REPORTE SEMESTRAL DE TUTORÍAS"])
    hoja_resumen.append(["Periodo", nombre_periodo])
    hoja_resumen.append([
        "Grupo",
        str(grupo_id) if grupo_id is not None else "Todos",
    ])
    hoja_resumen.append([])
    hoja_resumen.append(["Indicador", "Cantidad"])

    indicadores = [
        ("Total de alumnos", "total_alumnos"),
        ("Alumnos inscritos", "alumnos_inscritos"),
        ("Alumnos regulares", "alumnos_regulares"),
        ("Alumnos en atención", "alumnos_atencion"),
        ("Alumnos prioritarios", "alumnos_prioritarios"),
        ("Materias pendientes", "total_materias_pendientes"),
        ("Materias regularizadas", "total_materias_regularizadas"),
        ("Aprobaciones históricas", "total_aprobadas"),
        ("Reprobaciones históricas", "total_reprobadas"),
        ("Recursamientos", "total_recursaciones"),
    ]

    for etiqueta, clave in indicadores:
        hoja_resumen.append([etiqueta, resumen.get(clave, 0)])

    hoja_resumen.append([])
    hoja_resumen.append([
        "Nota",
        "Los indicadores se calculan con la informacion academica "
        "capturada manualmente o importada mediante archivos Excel autorizados.",
    ])

    # Hoja 2: Alumnos
    hoja_alumnos.append([
        "No. control",
        "Alumno",
        "Grupo",
        "Inscripción",
        "Aprobadas",
        "Reprobadas",
        "Pendientes",
        "Regularizadas",
        "Recursamientos",
        "En curso",
        "Seguimiento",
    ])

    for alumno in alumnos:
        hoja_alumnos.append([
            texto_seguro(alumno["numero_control"]),
            texto_seguro(alumno["nombre_completo"]),
            texto_seguro(alumno["grupo"]),
            texto_seguro(alumno["estado_inscripcion"]),
            alumno["aprobadas"],
            alumno["reprobadas"],
            alumno["materias_pendientes"],
            alumno["materias_regularizadas"],
            alumno["recursaciones"],
            alumno["materias_en_curso"],
            texto_seguro(alumno["seguimiento"]),
        ])

    # Hoja 3: Detalle de materias
    hoja_materias.append([
        "No. control",
        "Alumno",
        "Grupo",
        "Estado de materia",
        "Asignatura",
    ])

    for alumno in alumnos:
        for materia in alumno["detalle_pendientes"]:
            hoja_materias.append([
                texto_seguro(alumno["numero_control"]),
                texto_seguro(alumno["nombre_completo"]),
                texto_seguro(alumno["grupo"]),
                "Pendiente",
                texto_seguro(materia),
            ])

        for materia in alumno["detalle_regularizadas"]:
            hoja_materias.append([
                texto_seguro(alumno["numero_control"]),
                texto_seguro(alumno["nombre_completo"]),
                texto_seguro(alumno["grupo"]),
                "Regularizada",
                texto_seguro(materia),
            ])

    # Formato general
    for hoja in libro.worksheets:
        fila_encabezado = 5 if hoja == hoja_resumen else 1

        for celda in hoja[fila_encabezado]:
            celda.fill = PatternFill(
                "solid", fgColor="17365D"
            )
            celda.font = Font(
                bold=True, color="FFFFFF"
            )
            celda.alignment = Alignment(
                vertical="center"
            )

        hoja.freeze_panes = (
            "A6" if hoja == hoja_resumen else "A2"
        )

        if hoja != hoja_resumen:
            hoja.auto_filter.ref = hoja.dimensions

        for columna in hoja.columns:
            letra = get_column_letter(columna[0].column)
            longitud = max(
                len(str(celda.value or ""))
                for celda in columna
            )
            hoja.column_dimensions[letra].width = min(
                max(longitud + 3, 14), 48
            )

    hoja_resumen["A1"].font = Font(
        bold=True, size=16, color="17365D"
    )

    archivo = BytesIO()
    libro.save(archivo)
    archivo.seek(0)

    nombre_archivo = f"reporte_tutorias_{periodo_id}"
    if grupo_id is not None:
        nombre_archivo += f"_grupo_{grupo_id}"
    nombre_archivo += ".xlsx"

    return StreamingResponse(
        archivo,
        media_type=(
            "application/vnd.openxmlformats-officedocument."
            "spreadsheetml.sheet"
        ),
        headers={
            "Content-Disposition": (
                f'attachment; filename="{nombre_archivo}"'
            )
        },
    )


@router.get(
    "/reportes/institucional",
    name="tutorias:reportes_institucional",
)
def pagina_reportes_institucional(
    request: Request,
    periodo_id: int | None = None,
    db: Session = Depends(get_db),
    user: dict = Depends(require_tutorias_dashboard_page),
):
    from sqlalchemy import text
    from itcj2.core.services.authz_service import effective_perms
    from itcj2.apps.tutorias.services.access_scope_service import (
        get_tutorias_access_scope,
    )
    from itcj2.apps.tutorias.services.consolidacion_service import (
        obtener_consolidado_institucional,
    )

    usuario_id = int(user["sub"])

    # Verificar el permiso institucional.
    permisos = effective_perms(
        db,
        usuario_id,
        "tutorias",
        include_positions=False,
    )["effective"]

    if "tutorias.reports.consolidate" not in permisos:
        raise PageForbidden(has_app_access=True)

    # Confirmar el alcance institucional antes de consultar datos.
    try:
        alcance = get_tutorias_access_scope(
            db=db,
            user_id=usuario_id,
        )
    except (PermissionError, ValueError):
        raise PageForbidden(has_app_access=True)

    if alcance.scope != "institutional":
        raise PageForbidden(has_app_access=True)

    # Consultar periodos con grupos de Tutorias.
    # No depende de las asignaciones del administrador.
    periodos = db.execute(
        text("""
            SELECT DISTINCT
                p.id,
                p.name,
                p.start_date
            FROM core_academic_periods p
            JOIN tutorias_grupos g
                ON g.period_id = p.id
            ORDER BY p.start_date DESC, p.id DESC
        """)
    ).mappings().all()

    academic_periods = [
        {
            "id": p["id"],
            "name": p["name"],
        }
        for p in periodos
    ]

    # Seleccionar el periodo mas reciente por defecto.
    if periodo_id is None:
        seleccionado = periodos[0] if periodos else None
    else:
        seleccionado = next(
            (p for p in periodos if p["id"] == periodo_id),
            None,
        )

        if seleccionado is None:
            raise PageForbidden(has_app_access=True)

    selected_period_id = (
        seleccionado["id"] if seleccionado else None
    )

    selected_period_name = (
        seleccionado["name"]
        if seleccionado
        else "Sin periodo seleccionado"
    )

    if selected_period_id is not None:
        consolidado = obtener_consolidado_institucional(
            db=db,
            periodo_id=selected_period_id,
            solicitante_user_id=usuario_id,
        )
    else:
        consolidado = {
            "tutores": [],
            "alumnos": [],
            "resumen": {
                "total_alumnos": 0,
                "alumnos_inscritos": 0,
                "alumnos_regulares": 0,
                "alumnos_atencion": 0,
                "alumnos_prioritarios": 0,
                "total_materias_pendientes": 0,
                "total_materias_regularizadas": 0,
            },
        }

    context = {
        "active_page": "consolidacion",
        "current_user_name": user.get("name") or "Usuario",
        "current_user_role": "Administrador",
        "can_consolidate": True,
        "academic_periods": academic_periods,
        "selected_period_id": selected_period_id,
        "selected_period_name": selected_period_name,
        "tutores": consolidado["tutores"],
        "alumnos": consolidado["alumnos"],
        "resumen": consolidado["resumen"],
    }

    return render_tutorias(
        request=request,
        template="tutorias/consolidacion.html",
        context=context,
    )
