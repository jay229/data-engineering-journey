/* ==============================================================================
   SQL Joins 
-------------------------------------------------------------------------------
   This document provides an overview of SQL joins, which allow combining data
   from multiple tables to retrieve meaningful insights.

   Table of Contents:
     1. Basic Joins
        - INNER JOIN
        - LEFT JOIN
        - RIGHT JOIN
        - FULL JOIN
     2. Advanced Joins
        - LEFT ANTI JOIN
        - RIGHT ANTI JOIN
        - ALTERNATIVE INNER JOIN
        - FULL ANTI JOIN
        - CROSS JOIN
     3. Multiple Table Joins (4 Tables)
=================================================================================
*/


/* ============================================================================== 
   BASIC JOINS 
=============================================================================== */


USE MyDatabase;

-- No Join
/* Retrieve all data from customers and orders as separate results */

SELECT * FROM dbo.customers;
SELECT * FROM dbo.orders;


-- INNER JOIN

/* Get all customers along with their orders, 
   but only for customers who have placed an order */

SELECT 
c.*, O.*
FROM dbo.customers as c
INNER JOIN
dbo.orders as o
ON c.id=o.customer_id;


-- LEFT JOIN

/* Get all customers along with their orders, 
   including those without orders */

SELECT 
c.*, O.*
FROM dbo.customers as c
LEFT JOIN
dbo.orders as o
ON c.id=o.customer_id;


-- RIGHT JOIN

/* Get all customers along with their orders, 
   including orders without matching customers */

SELECT 
c.*, O.*
FROM dbo.customers as c
RIGHT JOIN
dbo.orders as o
ON c.id=o.customer_id;


-- Alternative to RIGHT JOIN using LEFT JOIN
/* Get all customers along with their orders, 
   including orders without matching customers */

SELECT 
c.*, O.*
FROM dbo.orders as o 
LEFT JOIN
dbo.customers as c
ON c.id=o.customer_id;


-- FULL JOIN
/* Get all customers and all orders, even if there’s no match */

SELECT 
c.*, O.*
FROM dbo.customers as c
FULL JOIN
dbo.orders as o
ON c.id=o.customer_id;




/* ============================================================================== 
   ADVANCED JOINS
=============================================================================== */


-- LEFT ANTI JOIN

/* Get all customers who haven't placed any order */

SELECT 
c.*, O.*
FROM dbo.customers as c
LEFT JOIN
dbo.orders as o
ON c.id=o.customer_id
WHERE O.customer_id IS NULL;


-- RIGHT ANTI JOIN
/* Get all orders without matching customers */

SELECT 
c.*, O.*
FROM dbo.customers as c
right JOIN
dbo.orders as o
ON c.id=o.customer_id
WHERE c.id IS NULL;


-- Alternative to RIGHT ANTI JOIN using LEFT JOIN
/* Get all orders without matching customers */

SELECT 
c.*, O.*
FROM dbo.orders as o
LEFT JOIN
dbo.customers as c
ON c.id=o.customer_id
WHERE c.id IS NULL;


-- Alternative to INNER JOIN using LEFT JOIN
/* Get all customers along with their orders, 
   but only for customers who have placed an order */

SELECT 
c.*, O.*
FROM dbo.customers as c
LEFT JOIN
dbo.orders as o
ON c.id=o.customer_id
WHERE o.customer_id IS NOT NULL;


-- FULL ANTI JOIN
/* Find customers without orders and orders without customers */

SELECT 
c.*, O.*
FROM dbo.customers as c
FULL JOIN
dbo.orders as o
ON c.id=o.customer_id
WHERE c.id IS NULL OR o.customer_id IS NULL;

-- CROSS JOIN
/* Generate all possible combinations of customers and orders */

SELECT 
c.*, O.*
FROM dbo.customers as c
CROSS JOIN
dbo.orders as o;


/* ============================================================================== 
   MULTIPLE TABLE JOINS (4 Tables)
=============================================================================== */

/* Task: Using SalesDB, Retrieve a list of all orders, along with the related customer, product, 
   and employee details. For each order, display:
   - Order ID
   - Customer's name
   - Product name
   - Sales amount
   - Product price
   - Salesperson's name */


USE SalesDB;


SELECT 
   -- o.*, c.*, p.*, e.*
    o.OrderID,
    o.Sales,
    c.FirstName AS CustomerFirstName,
    c.LastName AS CustomerLastName,
    p.Product AS ProductName,
    p.Price,
    e.FirstName AS EmployeeFirstName,
    e.LastName AS EmployeeLastName

FROM Sales.Orders as o
LEFT JOIN Sales.Customers as c
on o.CustomerID=c.CustomerID
LEFT JOIN Sales.Products as p
ON o.ProductID=p.ProductID
LEFT JOIN Sales.Employees as e
ON o.CustomerID=e.EmployeeID;