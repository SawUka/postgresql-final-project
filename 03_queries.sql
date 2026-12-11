-- 1. WHERE, BETWEEN, ORDER BY, LIMIT
SELECT name, price FROM products WHERE price BETWEEN 5000 AND 15000 ORDER BY price DESC LIMIT 5;

-- 2. LIKE или ILIKE, IN, DISTINCT
SELECT DISTINCT name FROM products WHERE (name ILIKE '%мышь%' OR name ILIKE '%клавиатура%') AND category_id IN (1, 2);

-- 3. IS NULL или IS NOT NULL, CASE
SELECT name, CASE WHEN description IS NULL THEN 'Описание отсутствует' ELSE 'Описание есть' END AS description_status FROM products WHERE description IS NULL;

-- 4. INNER JOIN (не менее 3 таблиц)
SELECT o.id AS order_id, c.first_name, c.last_name, p.name AS product_name, oi.quantity, oi.unit_price FROM orders o INNER JOIN customers c ON o.customer_id = c.id INNER JOIN order_items oi ON o.id = oi.order_id INNER JOIN products p ON oi.product_id = p.id ORDER BY o.id;

-- 5. LEFT JOIN
SELECT c.first_name, c.last_name, c.email FROM customers c LEFT JOIN orders o ON c.id = o.customer_id WHERE o.id IS NULL;

-- 6. GROUP BY, COUNT, SUM, AVG
SELECT c.first_name, c.last_name, COUNT(o.id) AS order_count, SUM(o.total_amount) AS total_spent, ROUND(AVG(o.total_amount), 2) AS avg_order_value FROM customers c LEFT JOIN orders o ON c.id = o.customer_id GROUP BY c.id, c.first_name, c.last_name ORDER BY total_spent DESC;

-- 7. GROUP BY, HAVING
SELECT c.first_name, c.last_name, COUNT(o.id) AS order_count FROM customers c JOIN orders o ON c.id = o.customer_id GROUP BY c.id, c.first_name, c.last_name HAVING COUNT(o.id) >= 2 ORDER BY order_count DESC;

-- 8. Подзапрос
SELECT name, price FROM products WHERE price > (SELECT AVG(price) FROM products) ORDER BY price DESC;

-- 9. CTE (WITH)
WITH category_revenue AS (SELECT c.name AS category_name, SUM(oi.quantity * oi.unit_price) AS total_revenue FROM categories c JOIN products p ON c.id = p.category_id JOIN order_items oi ON p.id = oi.product_id JOIN orders o ON oi.order_id = o.id AND o.status != 'Отменен' GROUP BY c.id, c.name) SELECT category_name, total_revenue FROM category_revenue ORDER BY total_revenue DESC LIMIT 1;

-- 10. Оконная функция, OVER, PARTITION BY
SELECT name, category_id, price, ROW_NUMBER() OVER(PARTITION BY category_id ORDER BY price DESC) AS price_rank FROM products ORDER BY category_id, price_rank;