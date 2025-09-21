--defining structure of your database 
CREATE TABLE person(
   id INT NOT NULL,
   person_name VARCHAR(50) NOT NULL,
   birth_date DATE ,
   phone VARCHAR(10) NOT NULL,
   CONSTRAINT pk_persons PRIMARY KEY(id)
)

