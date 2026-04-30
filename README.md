# manage_projects_backend
backen de proyecto de atividades
# Paso 1:
Crear la base de datos con el archivo abjuntado Posgrest
psql -U postgres -f evm_backup.sql
git clone https://github.com/tu-usuario/tu-repo.git
cd tu-repo
# Paso 2:
Creacion de entorno virtual 
python -m venv venv
# Paso 3:
activar el entorno
Windows : venv\Scripts\activate
Linux : source venv/bin/activate
# Paso 4:
Instalar las dependencias
pip install -r requirements.txt
# Paso 5:
Subir el servicio
uvicorn app.main:app --reload
http://127.0.0.1:8000/docs