from pydantic import BaseModel
from typing import Optional

class ProjecActivitiSchema(BaseModel):
    project_id:int
    name: str
    budget_at_completion: float
    planned_progress: float
    actual_progress: float
    actual_cost: float