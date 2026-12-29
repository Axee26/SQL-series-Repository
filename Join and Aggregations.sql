
--setting up the requirements for the exercise 
INSERT INTO users (email, hashed_password, full_name, role)
VALUES ('never_ordered@example.com', 'not-a-real-hash', 'No Orders Yet', 'member')
ON CONFLICT (email) DO NOTHING;

INSERT INTO products (name, category, price, stock)
SELECT 'Unreleased Prototype', 'Electronics', 999.99, 0
WHERE NOT EXISTS (SELECT 1 FROM products WHERE name = 'Unreleased Prototype');

-- question 1 
SELECT o.id, u.email, p.name, o.quantity
FROM orders o
JOIN users u ON o.user_id = u.id
JOIN products p ON o.product_id = p.id;

--question 2 
SELECT o.id, u.email, p.name, o.quantity, o.created_at::date AS order_day
FROM orders o
JOIN users u ON o.user_id = u.id
JOIN products p ON o.product_id = p.id
ORDER BY order_day;

--question 3 
--1st method
SELECT u.email
FROM users u
LEFT JOIN orders o ON o.user_id = u.id
WHERE o.id IS NULL;

--2nd method
SELECT email
FROM users
WHERE id NOT IN (SELECT user_id FROM orders);

--question 4
SELECT status, COUNT(*) AS order_count
FROM orders
GROUP BY status
ORDER BY order_count DESC;

--question 5
SELECT p.category, SUM(p.price * o.quantity) AS revenue
FROM orders o
JOIN products p ON o.product_id = p.id
GROUP BY p.category
ORDER BY revenue DESC;

--question 6 
SELECT u.email, SUM(o.quantity) AS total_items
FROM orders o
JOIN users u ON o.user_id = u.id
GROUP BY u.id, u.email
ORDER BY total_items DESC
LIMIT 5;

--question 7 
SELECT category, AVG(price) AS avg_price
FROM products
GROUP BY category
HAVING AVG(price) > (SELECT AVG(price) FROM products);

--question 8 
SELECT u.email, COUNT(*) AS order_count
FROM orders o
JOIN users u ON o.user_id = u.id
GROUP BY u.id, u.email
HAVING COUNT(*) > 40
ORDER BY order_count DESC;

--question 9
--1st method 
SELECT p.name
FROM products p
LEFT JOIN orders o ON o.product_id = p.id
WHERE o.id IS NULL;

--2nd method 
SELECT name
FROM products
WHERE id NOT IN (SELECT product_id FROM orders);
