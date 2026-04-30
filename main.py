from fastapi import FastAPI
from model.connection import Connection
from schemas.project_activiti import ProjecActivitiSchema
from schemas.project import ProjecSchema
from service.calculos import calculos
from fastapi.middleware.cors import CORSMiddleware

app = FastAPI()
conn = Connection()
cal = calculos()

app.add_middleware(
    CORSMiddleware,
    allow_origins=["http://localhost:3000"],  # 👈 tu frontend
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

@app.get("/")
def root():
    
    items = []
    for info in conn.consult():
        responde = cal.calculate_evm(info)
        resultSet = {}
        
        resultSet["name_Project"]           = info[0]
        resultSet["description_project"]    = info[1]
        resultSet["id"]                     = info[2]
        resultSet["project_id"]             = info[3]
        resultSet["name"]                   = info[4]
        resultSet["budget_at_completion"]   = float(info[5])
        resultSet["planned_progress"]       = float(info[6])
        resultSet["actual_progress"]        = float(info[7])
        resultSet["actual_cost"]            = float(info[8])
        resultSet["created_at"]             = info[9]
        resultSet["planned_value"]              = responde['PV']
        resultSet["earned_value"]               = responde['EV']
        resultSet["cost_performance_index"]     = responde['CPI']
        resultSet["schedule_performance_index"] = responde['SPI']
        
        print(responde)
        items.append(resultSet)
    
    return items

@app.post("/api/insert/activite")
def insert(data_info:ProjecActivitiSchema):
    data = data_info.dict()
    conn.insert_activiti(data)
    
@app.put("/api/update/activite/{id}")
def insert(data_info:ProjecActivitiSchema, id:str):
    data = data_info.dict()
    data["id"] = id
    conn.update_activiti(data)
    
@app.delete("/api/delete/activiti/{id}")
def delete(id:str):
    conn.delete_activiti(id)

@app.post("/api/insert/project")
def insert(data_info:ProjecSchema):
    data = data_info.dict()
    conn.insert_project(data)
    
@app.put("/api/update/project/{id}")
def insert(data_info:ProjecSchema, id:str):
    data = data_info.dict()
    data["id"] = id
    conn.update_projec(data)
    
@app.delete("/api/delete/project/{id}")
def delete(id:str):
    conn.delete_project(id)