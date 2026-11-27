-- KENYAN E-COMMERCE STORE ANALYSIS
-- Dataset: 1,000 customers, 5,000 orders, 10,000 order_items, 50 products
-- Tools: SQL (PostgreSQL)

-- Q1: What is the total revenue?
SELECT SUM(total_price) AS total_revenue
FROM order_items;

-- Q2: Revenue by product category
SELECT products.category,
SUM(order_items.total_price) AS total
FROM products
JOIN order_items ON products.product_id = order_items.product_id
GROUP BY products.category
ORDER BY total DESC;

-- Q3: Top 5 customers by total spent
SELECT customers.first_name,
SUM(order_items.total_price) AS total_spent
FROM customers
JOIN orders ON customers.customer_id = orders.customer_id
JOIN order_items ON orders.order_id = order_items.order_id
GROUP BY customers.first_name
ORDER BY total_spent DESC
LIMIT 5;

-- Q4: Revenue by order status
SELECT orders.status,
SUM(order_items.total_price) AS total_revenue
FROM orders
JOIN order_items ON orders.order_id = order_items.order_id
GROUP BY orders.status
ORDER BY total_revenue DESC;

-- Q5: Revenue by city - Kisumu is #1
SELECT customers.city,
SUM(order_items.total_price) AS total_revenue
FROM customers
JOIN orders ON customers.customer_id = orders.customer_id
JOIN order_items ON orders.order_id = order_items.order_id
GROUP BY customers.city
ORDER BY total_revenue DESC;

-- Q6: Best selling product in each category (using CTE + RANK)
WITH product_revenue AS (
  SELECT products.category, products.product_name,
  SUM(order_items.total_price) AS revenue
  FROM products
  JOIN order_items ON products.product_id = order_items.product_id
  GROUP BY products.category, products.product_name
),
ranked AS (
  SELECT category, product_name, revenue,
  RANK() OVER (PARTITION BY category ORDER BY revenue DESC) AS rnk
  FROM product_revenue
)
SELECT category, product_name, revenue
FROM ranked
WHERE rnk = 1;

-- Q7: Best month by revenue
SELECT EXTRACT(MONTH FROM orders.order_date) AS month,
SUM(order_items.total_price) AS revenue
FROM orders
JOIN order_items ON orders.order_id = order_items.order_id
GROUP BY month
ORDER BY revenue DESC;

-- Q8: Customers who never ordered (LEFT JOIN)
SELECT customers.first_name, customers.city
FROM customers
LEFT JOIN orders ON customers.customer_id = orders.customer_id
WHERE orders.order_id IS NULL;
