-- TASK 3: SQL FOR DATA ANALYSIS

-- 1. SELECT
SELECT * FROM Customers;

-- 2. WHERE
SELECT *
FROM Customers
WHERE city = 'Bangalore';

-- 3. ORDER BY
SELECT *
FROM Products
ORDER BY price DESC;

-- 4. GROUP BY
SELECT category, COUNT(*) AS total_products
FROM Products
GROUP BY category;

-- 5. AGGREGATE FUNCTIONS
SELECT
    SUM(Products.price * Orders.quantity) AS total_revenue,
    AVG(Products.price) AS average_product_price
FROM Orders
INNER JOIN Products
ON Orders.product_id = Products.product_id;

-- 6. INNER JOIN
SELECT Customers.customer_name, Orders.order_id,
       Orders.quantity, Orders.order_date
FROM Customers
INNER JOIN Orders
ON Customers.customer_id = Orders.customer_id;

-- 7. LEFT JOIN
SELECT Customers.customer_name, Orders.order_id,
       Orders.order_date
FROM Customers
LEFT JOIN Orders
ON Customers.customer_id = Orders.customer_id;

-- 8. RIGHT JOIN
SELECT Customers.customer_name, Orders.order_id,
       Orders.quantity, Orders.order_date
FROM Orders
RIGHT JOIN Customers
ON Orders.customer_id = Customers.customer_id;

-- 9. SUBQUERY
SELECT *
FROM Products
WHERE price > (
    SELECT AVG(price)
    FROM Products
);

-- 10. CREATE VIEW
CREATE VIEW Customer_Order_View AS
SELECT Customers.customer_name, Orders.order_id,
       Orders.quantity, Orders.order_date
FROM Customers
INNER JOIN Orders
ON Customers.customer_id = Orders.customer_id;

-- 11. VIEW OUTPUT
SELECT * FROM Customer_Order_View;

-- 12. CREATE INDEX
CREATE INDEX idx_customer_id
ON Orders(customer_id);

-- 13. CHECK INDEX
PRAGMA index_list('Orders');