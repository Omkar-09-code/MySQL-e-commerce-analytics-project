-- =====================================================================
-- Part 1: DATABASE SETUP & SAMPLE DATA (shopsmart - 6 Tables)
-- =====================================================================

-- Creating Database
create database shopsmart;

-- Database Select
use shopsmart;

-- Create Categories Table
CREATE TABLE CATEGORIES (
    Category_ID INT PRIMARY KEY,
    Category_Name VARCHAR(100)
);

--  Inserting Data into Categories table
INSERT INTO categories values
(1,'Electronics'),
(2, 'Fashion'),
(3, 'Home & Kitchen'),
(4, 'Beauty'),
(5, 'Sports');

-- Create Customer Table
CREATE TABLE customer (
    Customer_ID INT PRIMARY KEY,
    Name VARCHAR(50),
    Email VARCHAR(50),
    City VARCHAR(100),
    State VARCHAR(100),
    Sign_Up DATE
);

--  Inserting Data into Customer table
Insert into customer 
values
(101, 'Rahul Sharma', 'rahul@gmail.com', 'Delhi', 'Delhi', '2024-01-15'),
(102, 'Priya Verma', 'priya@gmail.com', 'Mumbai', 'Maharashtra', '2024-02-10'),
(103, 'Amit Kumar', 'amit@gmail.com', 'Bangalore', 'Karnataka', '2024-03-05'),
(104, 'Sneha Singh', 'sneha@gmail.com', 'Pune', 'Maharashtra', '2024-03-18'),
(105, 'Rohit Gupta', 'rohit@gmail.com', 'Delhi', 'Delhi', '2024-04-01'),
(106, 'Neha Jain', 'neha@gmail.com', 'Jaipur', 'Rajasthan', '2024-04-22'),
(107, 'Vikas Yadav', 'vikas@gmail.com', 'Lucknow', 'Uttar Pradesh', '2024-05-12'),
(108, 'Anjali Mehta', 'anjali@gmail.com', 'Ahmedabad', 'Gujarat', '2024-06-08'),
(109, 'Karan Patel', 'karan@gmail.com', 'Surat', 'Gujarat', '2024-07-19'),
(110, 'Pooja Agarwal', 'pooja@gmail.com', 'Chandigarh', 'Chandigarh', '2024-08-25');

-- Create Products Table
CREATE TABLE products (
    Product_Id INT PRIMARY KEY,
    Product_Name VARCHAR(100),
    Category_ID INT,
    Price DECIMAL(10 , 2 ),
    Cost DECIMAL(10 , 2 ),
    FOREIGN KEY (category_ID)
        REFERENCES categories (category_ID)
); 

--  Inserting Data into Products table
INSERT into products values
(201, 'Laptop', 1, 65000, 52000),
(202, 'Smartphone', 1, 30000, 24000),
(203, 'Headphones', 1, 3000, 1800),
(204, 'T-Shirt', 2, 1200, 700),
(205, 'Jeans', 2, 2500, 1500),
(206, 'Mixer Grinder', 3, 4500, 3000),
(207, 'Cookware Set', 3, 3500, 2200),
(208, 'Face Cream', 4, 900, 500),
(209, 'Perfume', 4, 2500, 1400),
(210, 'Running Shoes', 5, 4000, 2500);

-- Create Orders Table
CREATE TABLE orders (
    Order_Id INT PRIMARY KEY,
    Customer_Id INT,
    Order_Date DATE,
    Order_Status VARCHAR(20),
    FOREIGN KEY (customer_Id)
        REFERENCES CUSTOMER (CUSTOMER_ID)
);

 -- Inserting Data into Orders table
INSERT INTO ORDERS 
VALUES
(1001, 101, '2025-01-05', 'Completed'),
(1002, 102, '2025-01-08', 'Completed'),
(1003, 103, '2025-01-12', 'Completed'),
(1004, 101, '2025-01-20', 'Completed'),
(1005, 104, '2025-02-03', 'Completed'),
(1006, 105, '2025-02-10', 'Cancelled'),
(1007, 106, '2025-02-15', 'Completed'),
(1008, 102, '2025-02-21', 'Completed'),
(1009, 107, '2025-03-02', 'Completed'),
(1010, 108, '2025-03-10', 'Completed'),
(1011, 103, '2025-03-18', 'Completed'),
(1012, 109, '2025-03-25', 'Returned'),
(1013, 110, '2025-04-05', 'Completed'),
(1014, 101, '2025-04-12', 'Completed'),
(1015, 104, '2025-04-20', 'Completed');

-- Create order Items table 
CREATE TABLE order_items (
    Order_Item_ID INT PRIMARY KEY,
    Order_ID INT,
    Product_ID INT,
    Quantity INT,
    Unit_Price DECIMAL(10 , 2 ),
    FOREIGN KEY (order_id)
        REFERENCES orders (order_id),
    FOREIGN KEY (Product_id)
        REFERENCES products (product_id)
);

--  Inserting Data into Order_Items table
insert into order_items values
(1, 1001, 201, 1, 65000),
(2, 1001, 203, 2, 3000),

(3, 1002, 202, 1, 30000),
(4, 1002, 204, 2, 1200),

(5, 1003, 205, 1, 2500),
(6, 1003, 210, 1, 4000),

(7, 1004, 203, 1, 3000),
(8, 1004, 204, 3, 1200),

(9, 1005, 206, 1, 4500),
(10, 1005, 207, 1, 3500),

(11, 1006, 201, 1, 65000),

(12, 1007, 208, 2, 900),
(13, 1007, 209, 1, 2500),

(14, 1008, 202, 1, 30000),
(15, 1008, 203, 1, 3000),

(16, 1009, 210, 2, 4000),
(17, 1010, 207, 1, 3500),

(18, 1011, 201, 1, 65000),
(19, 1011, 203, 1, 3000),

(20, 1012, 209, 2, 2500),

(21, 1013, 204, 2, 1200),
(22, 1013, 205, 1, 2500),

(23, 1014, 202, 1, 30000),
(24, 1014, 209, 1, 2500),

(25, 1015, 206, 1, 4500),
(26, 1015, 210, 1, 4000);

-- Create Payment Table
CREATE TABLE Payments (
    Payment_ID INT PRIMARY KEY,
    Order_ID INT,
    Payment_Date DATE,
    Payment_method VARCHAR(20),
    Payment_Status VARCHAR(20),
    Amount DECIMAL(10 , 2 ),
    FOREIGN KEY (order_id)
        REFERENCES orders (order_id)
);

-- Inserting Data into payments table
insert into payments 
values
(501, 1001, '2025-01-05', 'UPI', 'Paid', 71000),
(502, 1002, '2025-01-08', 'Card', 'Paid', 32400),
(503, 1003, '2025-01-12', 'UPI', 'Paid', 6500),
(504, 1004, '2025-01-20', 'Card', 'Paid', 6600),
(505, 1005, '2025-02-03', 'COD', 'Paid', 8000),
(506, 1006, '2025-02-10', 'Card', 'Failed', 65000),
(507, 1007, '2025-02-15', 'UPI', 'Paid', 4300),
(508, 1008, '2025-02-21', 'Card', 'Paid', 33000),
(509, 1009, '2025-03-02', 'UPI', 'Paid', 8000),
(510, 1010, '2025-03-10', 'COD', 'Paid', 3500),
(511, 1011, '2025-03-18', 'Card', 'Paid', 68000),
(512, 1012, '2025-03-25', 'UPI', 'Refunded', 5000),
(513, 1013, '2025-04-05', 'UPI', 'Paid', 4900),
(514, 1014, '2025-04-12', 'Card', 'Paid', 32500),
(515, 1015, '2025-04-20', 'COD', 'Paid', 8500);

-- ====================================================================================================================================
-- PART 2: DATA EXPLORATION, FILTERING & SORTING with business questions
-- ====================================================================================================================================

use shopsmart;

-- 1. Retrieve all customers in the company.
select * from customer;

-- 2. Retrieve the name, city, and state of all customers.
select name, city, state from customer;

-- 3. Display customer name, city, and state in a report with the column headers Customer "Name", "City", and "State".
SELECT name AS 'Customer Name', city AS 'City', state AS 'State' FROM customer;

-- 4. Find all unique cities where the company's customers are located.
select distinct city from customer;

-- 5. Find all unique states where the company's customers are located.
select distinct state from customer;

-- 6. Find all customers located in Delhi.
select * from customer where city ="Delhi";

-- 7. Find all customers located in either Delhi or Mumbai.
select * from customer where city ="Mumbai" or city = "Delhi";
select * from customer where city in ("Mumbai","Delhi");

-- 8. Find all customers located in either Delhi or Pune.
select * from customer where city = "Delhi" or city = "Pune";
select * from customer where city in ("Delhi","Pune");

-- 9. Find all customers located in either Delhi or Maharashtra.
select * from customer where state in ("Maharashtra","Delhi");
select * from customer where state = "Maharashtra" or state = "Delhi";

-- 10. Find all customers excluding those from Delhi and Mumbai.
select * from customer where city not in ("Mumbai","Delhi");

-- 11. Find all customers whose names start with the letter 'R'.
select * from customer WHERE NAME like ("R%");

-- 12. Find all customers whose names start with the letter 'A'.
select * from customer where Name like ("A%");

-- 13. Find all customers whose names end with the letter 'A'.
select * from customer where Name like ("%A");

-- 14. Find all customers whose names contain the letter 'A'.
select * from customer where Name like ("%A%");

-- 15. Find all customers whose email addresses are missing.
select * from customer where email is null;

-- 16. Find all customers from Delhi who signed up in 2024.
select * from customer where city ="Delhi" and sign_up between "2024-01-01" and "2024-12-31";
select * from customer where city ="Delhi" and year(sign_up) = 2024;

-- 17. Display all customers who signed up in 2024, ordered from newest to oldest.
select * from customer where sign_up between "2024-01-01" and "2024-12-31" order by sign_up desc;

-- 18. Display all products in the catalog.
select * from products;

-- 19. Display only the product name and price for all products.
select Product_name, price from products;

-- 20. Find all products priced above 10,000.
select * from products where price > 10000;

-- 21. Find all products priced above 5,000.
select * from products where price > 5000;

-- 22. Find all products priced below 3,000.
select * from products where price < 3000;

-- 23. Find all products priced between 2,000 and 10,000.
select * from products where price between 2000 and 10000;

-- 24. Find all products priced between 1,000 and 5,000.
select * from products where price between 1000 and 5000;

-- 25. Find all products in the 'Electronics' category priced above 2,000.
select * from categories;
select * from products where price > 2000 and category_id =1;

-- 26. Find all products in the 'Electronics' category priced above 5,000.
select * from categories;
select * from products where price > 5000 and category_id =1;

-- 27. Display all products sorted from lowest price to highest price.
select product_name, price from products order by price asc;

-- 28. Display all products sorted from highest price to lowest price.
select product_name, price from products order by price desc;

-- 29. Find the top 5 most expensive products.
select product_name, price from products order by price desc limit 5;

-- 30. Find the top 3 most expensive products.
select product_name, price from products order by price desc limit 3;

-- 31. Display all completed orders sorted from the latest order to the oldest order.
select * from orders;
select order_id, order_date, order_status from orders where order_status = "Completed" order by order_date desc;

-- ====================================================================================================================================
-- PART 3: SQL Aggregate Functions & Group-Based Data Analysis with business questions
-- ====================================================================================================================================

use shopsmart;

-- ==========================
-- A. Basic Business Metrics
-- ==========================
-- 1. How many customers are registered in total?
select count(*) from customer;

-- 2. How many products are available in total?
select count(*) from products;

-- 3. How many orders have been placed in total?
select count(*) from orders;

-- 4. What is the total sales revenue generated?
select * from order_items;
select sum(quantity * unit_price) as Total_Revenue from order_items;

-- 5. What is the total sales revenue from completed orders?
select * from orders;
select * from order_items;

SELECT 
    SUM(oi.quantity * oi.unit_price) AS Total_Completed_Status_Revenue
FROM
    orders AS o
        JOIN
    order_items AS oi ON oi.order_id = o.order_id
WHERE
    order_status = 'Completed';
    
-- =============================
-- B. Product Price Analysis
-- ==============================

-- 6. What is the average price of all products?
select avg(price) as Average_Product_Price from products;

-- 7. What is the minimum price of a product?
select min(price) from products;

-- 8. What is the maximum price of a product?
select max(price) from products;

-- 9. How can we calculate the total product count, minimum price, maximum price, and 
-- average price in a single query?
SELECT 
    COUNT(*) AS Total_Product,
    MIN(price) AS Manimum_Product_Price,
    MAX(price) AS Maximum_Product_Price,
    AVG(price) AS Average_Product_Price
FROM
    products;

-- ==========================
-- C. Category-wise Analysis
-- ==========================

-- 10. How many products are available in each category?
SELECT 
    category_id, COUNT(*) as Total_Products_in_categories
FROM
    products 
GROUP BY category_id;

-- 11. What is the total value of products in each category?
SELECT 
    c.category_name, SUM(p.price) AS Total_Product_Value
FROM
    categories c
        INNER JOIN
    products p ON c.category_id = p.category_id
GROUP BY c.category_id , c.category_name;

-- 12. What is the average product price in each category?
SELECT 
    c.category_name, AVG(p.price) AS Average_Product_Price
FROM
    categories c
        JOIN
    products p ON c.category_id = p.category_id
GROUP BY c.category_id , c.category_name;

-- 13. What is the total revenue generated by each product category?
SELECT 
    c.category_id,
    c.category_name,
    SUM(oi.unit_price * oi.quantity) AS total_revenue
FROM
    categories c
        JOIN
    products p ON c.category_id = p.category_id
        JOIN
    order_items oi ON p.product_id = oi.product_id
GROUP BY c.category_id , c.category_name
ORDER BY total_revenue DESC;

-- 14. Which product categories have generated revenue greater than 15,000?
SELECT 
    c.category_id,
    c.category_name,
    SUM(oi.unit_price * oi.quantity) AS Greater_Revenue
FROM
    categories c
        JOIN
    products p ON c.category_id = p.category_id
        JOIN
    order_items oi ON p.product_id = oi.product_id
GROUP BY c.category_id , c.category_name
HAVING SUM(oi.unit_price * oi.quantity) > 15000;

-- ===========================
-- D. Customer-wise Analysis
-- ===========================

-- 15. How many orders has each customer placed?
SELECT 
    c.customer_id, c.name, COUNT(o.order_id)
FROM
    customer c
        LEFT JOIN
    orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id , c.name;

-- 16. What is the average number of orders placed by each customer?
SELECT 
    AVG(order_count) AS Average_Orders_Per_Customer
FROM
    (SELECT 
        c.customer_id, COUNT(o.order_id) AS order_count
    FROM
        customer c
    LEFT JOIN orders o ON c.customer_id = o.customer_id
    GROUP BY c.customer_id) AS customer_orders;

-- 17. How much has each customer spent in total?
SELECT 
    c.customer_id,
    c.name,
    SUM(oi.quantity * oi.unit_price) AS Total_Spending
FROM
    customer c
        JOIN
    orders o ON c.customer_id = o.customer_id
        JOIN
    order_items oi ON o.order_id = oi.order_id
WHERE
    o.order_status = 'Completed'
GROUP BY c.customer_id , c.name
ORDER BY Total_Spending DESC;

-- 18. Who are the top 5 customers based on total spending?
SELECT 
    c.customer_id,
    c.name,
    SUM(oi.quantity * oi.unit_price) AS Total_Spending
FROM
    customer c
        JOIN
    orders o ON c.customer_id = o.customer_id
        JOIN
    order_items oi ON o.order_id = oi.order_id
WHERE
    order_status = 'Completed'
GROUP BY c.customer_id , c.name
ORDER BY Total_spending DESC
limit 5;

-- 19. Which customers have placed more than one order?
SELECT 
    c.customer_id, c.name, COUNT(o.order_id) AS Total_Orders
FROM
    customer c
        JOIN
    orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id , c.name
HAVING COUNT(o.order_id) > 1;

-- ====================
-- E. Payment Analysis
-- ====================

-- 20. How many transactions have been made using each payment method?
SELECT 
    payment_method, COUNT(payment_id) AS Total_Transaction
FROM
    payments
GROUP BY payment_method;

-- 21. Which payment methods have more than two transactions?
SELECT 
    payment_method, COUNT(payment_id) AS Total_Transaction
FROM
    payments
GROUP BY payment_method
ORDER BY Total_Transaction > 2;

-- ===============================
-- F. Product Revenue Analysis
-- ===============================

-- 22. Which are the top 3 products based on total revenue generated?
SELECT 
    p.product_id,
    p.product_name,
    SUM(oi.quantity * oi.unit_price) AS Total_Revenue_Generated
FROM
    products p
        JOIN
    order_items oi ON oi.product_id = p.product_id
        JOIN
    orders o ON o.order_id = oi.order_id
GROUP BY p.product_id , p.product_name
ORDER BY Total_Revenue_Generated DESC
LIMIT 3;

-- ====================================================================================================================================
-- PART 4: SQL JOINs 
-- ====================================================================================================================================

use shopsmart;
-- =================================
-- A. Customer & Order Analysis
-- =================================

-- 1. Display customer details along with their order details.
SELECT 
    c.customer_id,
    c.name,
    c.city,
    c.state,
    o.order_id,
    o.order_status
FROM
    customer c
        INNER JOIN
    orders o ON c.customer_id = o.customer_id;

-- 2. Display customer names along with their order statuses.
SELECT 
    c.name, o.order_id, o.order_status
FROM
    customer c
        INNER JOIN
    orders o ON c.customer_id = o.customer_id;

-- 3. Find customers who have placed completed orders.
SELECT 
    c.customer_id, c.name, o.order_id, o.order_status
FROM
    customer c
        INNER JOIN
    orders o ON c.customer_id = o.customer_id
WHERE
    o.order_status = 'Completed';

-- 4. Display customer names along with their order IDs.
SELECT 
    c.name, o.order_id
FROM
    customer c
        INNER JOIN
    orders o ON c.customer_id = o.customer_id;

-- 5. Display customer names along with their order dates.
SELECT 
    c.customer_id, c.name, o.order_id, o.order_date
FROM
    customer c
        INNER JOIN
    orders o ON c.customer_id = o.customer_id;

-- 6. Find customers who have never placed an order.
SELECT 
    c.customer_id, c.name
FROM
    customer c
        LEFT JOIN
    orders o ON c.customer_id = o.customer_id
WHERE
    o.order_id IS NULL;

-- ==================================
-- B. Customer & Product Analysis
-- ==================================

-- 7. Find which products each customer has purchased.
SELECT 
    c.name, p.product_name
FROM
    customer c
        INNER JOIN
    orders o ON c.customer_id = o.customer_id
        INNER JOIN
    order_items oi ON o.order_id = oi.order_id
        INNER JOIN
    products p ON oi.product_id = p.product_id;

-- 8. Find products that have never been sold.
SELECT 
    p.product_id, p.product_name
FROM
    products p
        LEFT JOIN
    order_items oi ON p.product_id = oi.product_id
WHERE
    oi.product_id IS NULL;

-- =================================
-- C. Product & Category Analysis
-- =================================

-- 9. Display product names along with their category names.
SELECT 
    p.product_id, p.product_name, c.category_name
FROM
    products p
        INNER JOIN
    categories c ON p.category_id = c.category_id;

-- 10. Display all categories along with their respective products.
select 
c.category_id,
c.category_name,
p.product_name
from categories c
left join products p
on c.category_id = p.category_id;

-- =============================
-- D. Sales & Revenue Analysis
-- =============================

-- 11. Display customer names, order details, product names, and sales amounts.
SELECT 
    c.name,
    o.order_id,
    p.product_name,
    SUM(oi.quantity * oi.unit_price) AS Sales_Amount
FROM
    customer c
        INNER JOIN
    orders o ON c.customer_id = o.customer_id
        INNER JOIN
    order_items oi ON o.order_id = oi.order_id
        INNER JOIN
    products p ON oi.product_id = p.product_id
GROUP BY c.customer_id , c.name , o.order_id , p.product_name;

-- 12. Calculate the total revenue generated by each customer.
SELECT 
    c.name, SUM(oi.quantity * unit_price) AS Total_Revenue
FROM
    customer c
        INNER JOIN
    orders o ON c.customer_id = o.customer_id
        INNER JOIN
    order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id , c.name;
    
-- 13. Calculate the total spending of each customer.
SELECT 
    c.name, SUM(oi.quantity * oi.unit_price) AS Total_sepending
FROM
    customer c
        INNER JOIN
    orders o ON c.customer_id = o.customer_id
        INNER JOIN
    order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id , c.name;

-- 14. Calculate the total quantity sold for each product.
SELECT 
    p.product_name, SUM(oi.quantity) AS Total_Quantity_Sold
FROM
    products p
        INNER JOIN
    order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id , p.product_name;

-- 15. Calculate the total revenue generated by each category.
SELECT 
    c.category_name,
    SUM(oi.quantity * oi.unit_price) AS Total_Revenue
FROM
    categories c
        INNER JOIN
    products p ON c.category_id = p.category_id
        INNER JOIN
    order_items oi ON p.product_id = oi.product_id
GROUP BY c.category_id , c.category_name;

-- 16. Identify the top 5 customers based on total revenue.
SELECT 
    c.name, SUM(oi.quantity * oi.unit_price) AS Total_Revenue
FROM
    customer c
        INNER JOIN
    orders o ON c.customer_id = o.customer_id
        INNER JOIN
    order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id , c.name
ORDER BY Total_Revenue DESC
LIMIT 5;

-- 17. Identify the top 3 products based on total revenue.
SELECT 
    p.product_name,
    SUM(oi.quantity * oi.unit_price) AS Total_Revenue
FROM
    products p
        INNER JOIN
    order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id , p.product_name
ORDER BY Total_Revenue DESC
LIMIT 3;

-- ==============================
-- E. Aggregated Business Reports
-- ==============================

-- 18. Calculate the total number of orders placed by each customer.
SELECT 
    c.name, COUNT(o.order_id) AS Total_Orders
FROM
    customer c
        LEFT JOIN
    orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id , c.name;

-- 19. Calculate the total number of products available in each category.
SELECT 
    c.category_name, COUNT(p.product_id) AS Total_Products
FROM
    categories c
        LEFT JOIN
    products p ON c.category_id = p.category_id
GROUP BY c.category_id , c.category_name;

-- 20. Create a combined report showing customer names, product categories, and revenue.
SELECT 
    c.name,
    ca.category_name,
    SUM(oi.quantity * oi.unit_price) AS Total_Revenue
FROM
    customer c
        INNER JOIN
    orders o ON c.customer_id = o.customer_id
        INNER JOIN
    order_items oi ON o.order_id = oi.order_id
        INNER JOIN
    products p ON oi.product_id = p.product_id
        INNER JOIN
    categories ca ON p.category_id = ca.category_id
GROUP BY c.customer_id , c.name , ca.category_id , ca.category_name;

use shopsmart;

-- 21. Customer wise order count
SELECT 
    c.customer_id, c.name, COUNT(o.order_id) AS Total_orders
FROM
    customer c
        LEFT JOIN
    orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id , c.name;

-- 22. Customer with more than 1 order
SELECT 
    c.name, COUNT(o.order_id) AS Total_orders
FROM
    customer c
        JOIN
    orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id , c.name
HAVING COUNT(o.order_id) > 1;

-- 22. Product wise quantity sold
SELECT 
    p.product_name, SUM(oi.quantity) AS Quantity_Sold
FROM
    products p
        JOIN
    order_items oi ON p.product_id = oi.product_id
        JOIN
    orders o ON oi.order_id = o.order_id
WHERE
    o.order_status = 'Completed'
GROUP BY p.product_id , p.product_name
ORDER BY quantity_sold DESC;

-- ====================================================================================================================================
-- PART 5: CASE WHEN & subqueries
-- ====================================================================================================================================

USE SHOPSMART;

-- Q1. Classify products based on price?
SELECT 
    product_name,
    price,
    CASE
        WHEN price < 2000 THEN 'Budget'
        WHEN price <= 10000 THEN 'Mid Range'
        ELSE 'Premium'
    END AS price_category
FROM
    products;

-- Q2. Do segment customers based on their total spending?
SELECT 
    c.customer_id,
    c.name,
    SUM(oi.quantity * unit_price) AS Total_Spent,
    CASE
        WHEN SUM(oi.quantity * unit_price) < 5000 THEN 'Low value'
        WHEN SUM(oi.quantity * unit_price) <= 20000 THEN 'Medium value'
        ELSE 'High value'
    END AS customer_segment
FROM
    customer c
        JOIN
    orders o ON c.customer_id = o.customer_id
        JOIN
    order_items oi ON o.order_id = oi.order_id
WHERE
    o.order_status = 'Completed'
GROUP BY c.customer_id , c.name;

-- Q3. How to classify products based on profit margin percentage?
SELECT 
    product_name,
    price,
    cost,
    price - cost AS Profit_Per_unit,
    ROUND(((price - cost) / NULLIF(price, 0)) * 100,
            2) AS Margin_percentage,
    CASE
        WHEN price = 0 THEN 'invalid price'
        WHEN ((price - cost) / price) * 100 < 10 THEN 'Low margin'
        WHEN ((price - cost) / price) * 100 <= 30 THEN 'High margin'
    END AS Margin_category
FROM
    products;

-- Q4.  How to find products that are more expensive than the average price?
SELECT 
    product_name, price
FROM
    products
WHERE
    price > (SELECT 
            AVG(price)
        FROM
            products);
            
-- Q5. How to find the most expensive product?
SELECT 
    product_name, price
FROM
    products
WHERE
    price = (SELECT 
            MAX(price)
        FROM
            products);
            
-- Q6. Find customers who have placed at least one order?
SELECT 
    customer_id, name
FROM
    customer
WHERE
    customer_id IN (SELECT 
            customer_id
        FROM
            orders);
            
-- Q7. Find customers who have never placed an order?
SELECT 
    customer_id, name
FROM
    customer
WHERE
    customer_id NOT IN (SELECT 
            customer_id
        FROM
            orders);

-- ====================================================================================================================================
-- PART 6: Sales Analysis
-- ====================================================================================================================================

-- Q. Monthly Sales Analysis
SELECT 
    DATE_FORMAT(o.order_date, '%y-%m') AS sales_month,
    SUM(oi.quantity * oi.unit_price) AS total_sales
FROM
    orders o
        JOIN
    order_items oi ON o.order_id = oi.order_id
WHERE
    o.order_status = 'completed'
GROUP BY DATE_FORMAT(o.order_date, '%y-%m')
ORDER BY sales_month;

-- Q. Daily sales analysis
SELECT 
    o.order_date,
    SUM(oi.quantity * oi.unit_price) AS daily_sales
FROM
    orders o
        JOIN
    order_items oi ON o.order_id = oi.order_id
WHERE
    o.order_status = 'completed'
GROUP BY o.order_date
order by o.order_date;

-- Q. Specific year sales analysis
SELECT 
    SUM(oi.quantity * oi.unit_price) AS total_sales
FROM
    orders o
        JOIN
    order_items oi ON o.order_id = oi.order_id
WHERE
    o.order_status = 'completed'
        AND YEAR(o.order_date) = 2025;
        
        