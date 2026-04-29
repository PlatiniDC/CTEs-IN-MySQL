-- CTEs 
-- CTEs stand for comment table expression. the cte is a temporary named result set that you can refrence within
-- single sql statement. it is essentially a virtual table that exists only during the execution of that specific query
-- and is not permanently stored in the database. 
-- ctes are unique cause you can only use them immediately after creating them

-- the keyword to define a cte is (With)

WITH CTE_Example AS
(
SELECT gender, AVG(salary), MAX(salary), MIN(salary), COUNT(salary)
FROM employee_demographics AS dem
JOIN employee_salary AS sal
	ON dem.employee_id = sal.employee_id
GROUP BY gender
)
SELECT *
FROM CTE_Example
;
-- if you run the above, your output looks familiar almost like you are using a sub query

WITH CTE_Example AS
(
SELECT gender, AVG(salary) AS avg_sal, MAX(salary)AS max_sal, MIN(salary) AS min_sal, COUNT(salary) AS count_sal
FROM employee_demographics AS dem
JOIN employee_salary AS sal
	ON dem.employee_id = sal.employee_id
GROUP BY gender
)
SELECT AVG(avg_sal)
FROM CTE_Example
; 

-- Another reason to use a cte is to be able to perform more advanced calculation. things that you cant easily do or 
-- can not do at all within just one query

SELECT AVG(avg_sal)
FROM (SELECT gender, AVG(salary) AS avg_sal, MAX(salary)AS max_sal, MIN(salary) AS min_sal, COUNT(salary) AS count_sal
FROM employee_demographics AS dem
JOIN employee_salary AS sal
	ON dem.employee_id = sal.employee_id
GROUP BY gender
) AS example_subquery
; 
-- THIS gives the exact thing as above but in a subquery form
-- but now let us look at this

 -- N:b you can create a complex query using more than one cte which we are gonna do below.
 
 WITH CTE_Example AS
(
SELECT employee_id, gender, birth_date
FROM employee_demographics 
WHERE birth_date > '1985-01-01'
),
CTE_Example2 AS 
(
SELECT employee_id, salary
FROM employee_salary
WHERE salary > 50000
)
SELECT *
FROM CTE_Example
JOIN CTE_Example2
	ON CTE_Example.employee_id = CTE_Example2.employee_id
;

-- this above prompt can simply be done using join. but in a scenario where there is more query 
-- to perform, a cte is more eligible.

-- cte can also be used to over write alias
WITH CTE_Example AS
(
SELECT gender, AVG(salary) AS avg_sal, MAX(salary)AS max_sal, MIN(salary) AS min_sal, COUNT(salary) AS count_sal
FROM employee_demographics AS dem
JOIN employee_salary AS sal
	ON dem.employee_id = sal.employee_id
GROUP BY gender
)
SELECT AVG(avg_sal)
FROM CTE_Example
; 
-- this has been written above and it gives the column names as the Alias in the select statement
-- but let see a way to overwrite the alias using cte below. 

WITH CTE_Example (Gender, AVG_Sal, MAX_Sal, MIN_Sal, COUNT_Sal) AS
(
SELECT gender, AVG(salary) AS avg_sal, MAX(salary)AS max_sal, MIN(salary) AS min_sal, COUNT(salary) AS count_sal
FROM employee_demographics AS dem
JOIN employee_salary AS sal
	ON dem.employee_id = sal.employee_id
GROUP BY gender
)
SELECT *
FROM CTE_Example
; 
-- With the above query, you will notice the cte alias over writes the select statement alias. 