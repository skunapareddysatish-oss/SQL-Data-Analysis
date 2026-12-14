SELECT * FROM customers
LIMIT 10

SELECT COUNT(id) FROM CUSTOMERS;

SELECT *  FROM orders
LIMIT 10

# Which orders have the status completed? #
SELECT * FROM orders
WHERE status = 'completed';

# Can we identify the 10 most expensive orders? #
SELECT * FROM orders
ORDER BY total_amount DESC
LIMIT 10;
# Write one query that groups products by category_id and counts the products in each category.#
SELECT category_id,COUNT(id) AS Total_items FROM products
GROUP BY category_id;

# What is the total revenue and average price of products sold? #
SELECT SUM(subtotal) AS Total_price,
AVG(subtotal) AS avg_price
FROM order_items;

 #Which customers placed orders, and what are their order details?#


SELECT c.id,c.full_name,
o.id AS order_id,o.order_date,o.status
FROM customers AS c
JOIN orders AS o
ON o.customer_id = c.id;

# Which customers have placed orders, and which customers have not? #
SELECT 
    c.id AS customer_id,
    c.full_name AS customer_name,
    o.id AS order_id,
    o.status AS order_status
FROM
    customers AS c
        LEFT JOIN
    orders AS o ON o.customer_id = c.id
ORDER BY c.id , o.id;


#Which products belong to each category?
SELECT p.id  AS product_id,
p.name AS product_name,
c.name AS category_name
FROM products AS p
RIGHT JOIN categories AS c
ON p.category_id = c.id
ORDER BY c.name, p.name;

DESCRIBE payments;

# Which payments have an amount greater than the average payment amount?#
SELECT id,order_id,payment_method,amount FROM payments
where amount > ( select avg(amount) from payments);

# Create a reusable view showing order details along with customer information.
CREATE VIEW customer_order_view AS
SELECT o.id AS order_id,
c.id AS customer_id,
c.full_name AS customer_name,
o.order_date   AS order_date,
o.status AS order_status,
o.total_amount AS total_amount
FROM orders AS o
INNER JOIN customers AS c
ON o.customer_id = c.id;
SELECT * FROM customer_order_view;
SHOW INDEX FROM orders;

EXPLAIN
SELECT *
FROM orders
WHERE customer_id = 10;


