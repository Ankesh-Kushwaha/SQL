--using order by for retriving data in soted order 
SELECT * 
 FROM customers 
  ORDER BY score DESC   --sort result in desc 

  SELECT * 
 FROM customers 
  ORDER BY score ASC

  --nested sorting we can sort the multiple data at the same time
  SELECT * 
    FROM customers 
    ORDER BY score ASC, country ASC , first_name asc

--aggregating and grouping the data using order by
--groupby ->aggregating a column by another column 
SELECT 
 country,score 
 FROM customers

 -- as(alias) shorthand name(label) assigned to a column or table in a query
 --all columns in the select must be either aggregated or included in the group by
SELECT 
  country AS customers,
  first_name,
  SUM(score) AS total_score
  FROM customers 
  Group By country ,first_name

--find the total score and total number of customers for each country
SELECT 
     country,
     SUM(score) AS total_score,
     COUNT(id) AS total_cutomers
 FROM customers 
 GROUP BY country

 --fit your data using having clause actually filters data after aggregating
 -- if you want to filter data before aggregation use WHERE clause but if you
 --want to filter data sfter the aggregation use HAVING clause
 SELECT 
    country,
    SUM(score)
FROM customers
WHERE score>0
GROUP BY country
HAVING  SUM(score) >=900

--finding the average score of each country considering only  customers with a score 
-- not equal to 0 and return only those countries with an average score >=430
SELECT 
  country,
  AVG(score) AS average_score
FROM customers
WHERE score!=0 
GROUP BY country
HAVING AVG(score) > 430

--distinct clause use to remove duplicates it make that each value only appears one time
--in your result

SELECT DISTINCT --returing unique list of all country
 country
 FROM customers

 --top clause -> restrict the number of rows returned
 SELECT TOP(2)
  id,
  first_name,
  country,
  score
FROM customers

--retrieve the top 3 customers with the hisghest score
SELECT TOP(2) *
FROM customers
ORDER BY score DESC

SELECT TOP(2) *
FROM customers
ORDER BY score ASC

--getting the two most recent orders
SELECT * FROM orders
SELECT TOP(2) * FROM orders ORDER BY order_date DESC
