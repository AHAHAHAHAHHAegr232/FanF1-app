from pydantic import BaseModel, Field

class WidgetPreference(BaseModel):
    type: str
    position: int = Field(ge=0)


class DashboardPreferences(BaseModel):
    favorite_driver: str | None = None
    widgets: list[WidgetPreference] = Field(default_factory=list)
