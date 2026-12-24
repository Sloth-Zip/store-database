-- 1. Total value of each order
SELECT o.id, c.name, o.ordered_on, SUM(i.quantity * i.unit_price) AS total
FROM orders o
JOIN customers c ON c.id = o.customer_id
JOIN order_items i ON i.order_id = o.id
GROUP BY o.id
ORDER BY o.id;

-- 2. Best-selling products by units
SELECT p.name, SUM(i.quantity) AS units_sold, SUM(i.quantity * i.unit_price) AS revenue
FROM order_items i
JOIN products p ON p.id = i.product_id
GROUP BY p.id
ORDER BY units_sold DESC, revenue DESC;

-- 3. Monthly sales
SELECT strftime('%Y-%m', o.ordered_on) AS month, SUM(i.quantity * i.unit_price) AS revenue
FROM orders o
JOIN order_items i ON i.order_id = o.id
GROUP BY month
ORDER BY month;

-- 4. Customers by total spent, including those with no orders
SELECT c.name, c.city, COALESCE(SUM(i.quantity * i.unit_price), 0) AS spent
FROM customers c
LEFT JOIN orders o ON o.customer_id = c.id
LEFT JOIN order_items i ON i.order_id = o.id
GROUP BY c.id
ORDER BY spent DESC;

-- 5. Products that are running low
SELECT name, stock FROM products WHERE stock < 5 ORDER BY stock;
