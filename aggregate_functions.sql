-- Create a table for demonstration
CREATE TABLE sales (
    id INT,
    product_name VARCHAR(255),
    quantity INT,
    price DECIMAL(10, 2)
);

-- Insert data into the table
INSERT INTO sales (id, product_name, quantity, price)
VALUES
(1, 'Product A', 10, 100.00),
(2, 'Product B', 20, 200.00),
(3, 'Product A', 15, 100.00),
(4, 'Product C', 30, 300.00);

-- Use aggregate functions to calculate total sales, average price, and total quantity
SELECT
    SUM(quantity * price) AS total_sales,
    AVG(price) AS average_price,
    SUM(quantity) AS total_quantity
FROM sales;

-- Use GROUP BY to calculate total sales and average price for each product
SELECT
    product_name,
    SUM(quantity * price) AS total_sales,
    AVG(price) AS average_price
FROM sales
GROUP BY product_name;

-- Use HAVING to filter products with total sales greater than 3000
SELECT
    product_name,
    SUM(quantity * price) AS total_sales
FROM sales
GROUP BY product_name
HAVING SUM(quantity * price) > 3000;