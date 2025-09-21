--SELECT * FROM person

--data definition language -> DDL
--deleting the table 
--DROP TABLE person

--data manipulation language -> modifying your data in your database
--inserting data to the table
--command and values must be same
--matching data Types and contrains
INSERT  INTO customers (id ,first_name ,country ,score) 
VALUES (8,'Anil' ,'India',NULL),
       (9,'Ankit' , 'India' ,100)
SELECT * from customers

--moving data from one table to other table 
--source table to destination table
CREATE TABLE persons(
   id INT NOT NULL,
   name VARCHAR(50) ,
   country VARCHAR(50) ,
   score INT
   CONSTRAINT pk_persons PRIMARY KEY(id)
)

TRUNCATE TABLE customers;

--inserting data from one table to another
INSERT INTO customers (id,first_name,country, score)
SELECT  id,name ,country, score FROM persons

SELECT * FROM persons

--updating the database
-- always use WHERE clause to avoid UPDATING all rows unintentionally
--UPDATE table_name  SET column1=value1 ,column2=value2 WHERE <condition>
--check with select before running UPDATE to avoid updating the wrong data
UPDATE customers 
 SET score=0
 WHERE id=6
 SELECT * FROM customers WHERE id=6

 SELECT * FROM customers

 UPDATE customers
 SET score =0 ,
     country='UK'
 WHERE id=9
 SELECT * FROM customers WHERE id=9
 
 --updating all the customers having country NULL to unknown
 UPDATE customers 
 SET country='unknown'
 WHERE country IS NULL
 SELECT * FROM customers WHERE country IS NULL

 -- DML -> DELETE -> removes the already existing  rows from the table 
 --without a WHERE , all rows will be updated
 --check with select before running DELETE to avoid deleting the wrong data 
 DELETE FROM customers WHERE id>5

 SELECT * FROM customers WHERE id>5

 SELECT * FROM customers

 --delete all the data from the persons table 
 DELETE FROM persons --it will delete the whole table in one go

 --truncate check the whole table at once without checking or logging 
 TRUNCATE TABLE persons
 SELECT * FROM persons
