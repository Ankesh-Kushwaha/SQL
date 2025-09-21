SELECT 
	 first_name,
	 country    
 FROM customers


/* retrieve customers where score is not equal to 0 where clause*/
SELECT * FROM customers WHERE(score!=0)
--retrieve customers only from germany
SELECT * FROM customers WHERE(country='Germany')

SELECT
   first_name,
   country
FROM customers WHERE(score!=0)

--sort data using order by

