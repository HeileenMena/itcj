from pydantic import BaseModel


class DashboardSummary(BaseModel):
    groups: int | None = None
    students: int | None = None
    pending_reports: int | None = None
    periods: int | None = None


class AcademicPeriodOption(BaseModel):
    id: int | str
    name: str


class DashboardResponse(BaseModel):
    database_connected: bool
    data_configured: bool
    selected_period_id: int | str | None = None
    selected_period_name: str | None = None
    academic_periods: list[AcademicPeriodOption] = []
    summary: DashboardSummary
    academic_summary: list[dict] = []
    recent_activity: list[dict] = []
