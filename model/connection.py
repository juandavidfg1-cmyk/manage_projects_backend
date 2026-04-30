import psycopg2

class Connection ():
    conn = None
    def __init__(self):
        try:
            self.conn = psycopg2.connect("dbname=manage_projects user=postgres password=Jd527 host=localhost port=5432")
            
        except psycopg2.OperationalError as error:
            print(error)
            
    def consult(self):
        with self.conn.cursor() as cur:
            cur.execute("""select p.name,p.description, pa.id,pa.project_id, pa.name,pa.budget_at_completion, pa.planned_progress,
                        pa.actual_progress,pa.actual_cost, pa.created_at
                        from projects p
                        inner join project_activities pa on p.id =  pa.project_id""")
            data = cur.fetchall()
        return data
# el modulo de actividad por proyecto
    def insert_activiti(self, data):
        with self.conn.cursor() as cur:
            cur.execute("""INSERT INTO project_activities 
                        ( project_id, name, budget_at_completion, planned_progress, 
                        actual_progress, actual_cost) VALUES
                        ( %(project_id)s, %(name)s, %(budget_at_completion)s, %(planned_progress)s, 
                        %(actual_progress)s, %(actual_cost)s)
                        """, data)
        self.conn.commit()
        
    def update_activiti(self, data):
        with self.conn.cursor() as cur:
            cur.execute("""UPDATE project_activities
            SET 
                project_id = %(project_id)s,
                name = %(name)s,
                budget_at_completion = %(budget_at_completion)s,
                planned_progress = %(planned_progress)s,
                actual_progress = %(actual_progress)s,
                actual_cost = %(actual_cost)s
            WHERE id = %(id)s""", data)
        self.conn.commit()
        
    def delete_activiti(self,id):
        with self.conn.cursor() as cur:
            cur.execute(""" delete from project_activities where id =%s
                        """,(id,))
        self.conn.commit()
        
    def insert_project(self, data):
        with self.conn.cursor() as cur:
            cur.execute("""INSERT INTO projects ( name, description) VALUES
                        ( %(name)s, %(description)s)
                        """, data)
        self.conn.commit()
        
    def update_projec(self, data):
        with self.conn.cursor() as cur:
            cur.execute("""UPDATE projects
            SET 
                name = %(name)s,
                description = %(description)s
            WHERE id = %(id)s""", data)
        self.conn.commit()
    
    def delete_project(self,id):
        with self.conn.cursor() as cur:
            cur.execute(""" delete from projects where id =%s
                        """,(id,))
        self.conn.commit()      
    def __def__(self):
        self.conn.close()