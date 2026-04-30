from pydantic import BaseModel
from typing import Optional

class ProjecSchema(BaseModel):
    name: str
    description: str
