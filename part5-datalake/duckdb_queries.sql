-- Q1: List all customers along with the total number of orders they have placed
SELECT 
    c.name, 
    COUNT(o.order_id) AS total_orders
FROM read_csv_auto('customers.csv') AS c
LEFT JOIN read_json_auto('orders.json') AS o 
    ON c.customer_id = o.customer_id
GROUP BY c.name
ORDER BY total_orders DESC;


-- Q2: Find the top 3 customers by total order value
-- Note: We exclude 'cancelled' orders to reflect actual value
SELECT 
    c.name, 
    SUM(o.total_amount) AS total_spent
FROM read_csv_auto('customers.csv') AS c
JOIN read_json_auto('orders.json') AS o 
    ON c.customer_id = o.customer_id
WHERE o.status != 'cancelled'
GROUP BY c.name
ORDER BY total_spent DESC
LIMIT 3;


-- Q3: List all products purchased by customers from Bangalore
-- Note: This assumes a join key (like product_id) exists in both orders and products
SELECT DISTINCT 
    p.product_name
FROM read_csv_auto('customers.csv') AS c
JOIN read_json_auto('orders.json') AS o 
    ON c.customer_id = o.customer_id
JOIN read_parquet('products.parquet') AS p 
    ON o.product_id = p.product_id
WHERE c.city = 'Bangalore';


-- Q4: Join all three files to show: customer name, order date, product name, and quantity
SELECT 
    c.name AS customer_name, 
    o.order_date, 
    p.product_name, 
    o.num_items AS quantity
FROM read_csv_auto('customers.csv') AS c
JOIN read_json_auto('orders.json') AS o 
    ON c.customer_id = o.customer_id
JOIN read_parquet('products.parquet') AS p 
    ON o.product_id = p.product_id;