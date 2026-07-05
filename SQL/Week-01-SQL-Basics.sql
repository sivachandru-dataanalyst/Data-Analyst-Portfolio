-- 1. Show Bangalore sales records

SELECT City, Sales
FROM Sales
WHERE City = 'Bangalore';
-- 2. Calculate total sales for each city

SELECT City, SUM(Sales) AS Total_Sales
FROM Sales
GROUP BY City;
-- 3. Show cities with total sales greater than 50000
SELECT City, SUM(Sales)
FROM Sales
GROUP BY City
HAVING SUM(Sales) > 50000;
-- 4. Show the top 3 highest individual sales records
SELECT *
FROM Sales
ORDER BY Sales DESC
LIMIT 3;
-- 5. Show the city with the highest total sales
SELECT City, SUM(Sales)
FROM Sales
GROUP BY City
ORDER BY SUM(Sales) DESC
LIMIT 1;
