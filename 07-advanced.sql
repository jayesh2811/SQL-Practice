-- 1. Delete duplicate customer emails
DELETE FROM customers WHERE id NOT IN (
  SELECT MIN(id) FROM customers GROUP BY email
);

-- 2. Update salary by 10% in Engineering
UPDATE employees SET salary = salary * 1.1
WHERE department_id = (SELECT id FROM departments WHERE department_name='Engineering');

-- 3. Insert customer if not exists
INSERT INTO customers (name,email,phone,city,created_at)
SELECT 'Test User','test@example.com','9999999999','Pune','2024-01-01'
WHERE NOT EXISTS (SELECT 1 FROM customers WHERE email='test@example.com');

-- 4. Missing product IDs
SELECT id+1 FROM products p WHERE NOT EXISTS (SELECT 1 FROM products WHERE id = p.id+1);

-- 5. Recursive employee hierarchy
WITH RECURSIVE h AS (
  SELECT id, full_name, manager_id, 1 AS level
  FROM employees WHERE manager_id IS NULL
  UNION ALL
  SELECT e.id, e.full_name, e.manager_id, h.level+1
  FROM employees e JOIN h ON e.manager_id = h.id
)
SELECT * FROM h;

-- 6. Running balance transactions
SELECT txn_id, amount,
SUM(amount) OVER (ORDER BY txn_id) FROM transactions;

-- 7. Third highest salary
SELECT salary FROM employees ORDER BY salary DESC LIMIT 1 OFFSET 2;

-- 8. Merge employee (upsert)
INSERT INTO employees (id, full_name, salary)
VALUES (20,'Temp User',50000)
ON DUPLICATE KEY UPDATE salary=VALUES(salary);

-- 9. Top revenue product
SELECT product_id, SUM(quantity*price) AS revenue
FROM order_items GROUP BY product_id ORDER BY revenue DESC LIMIT 1;

-- 10. Delete orders with no customer
DELETE FROM orders WHERE customer_id NOT IN (SELECT id FROM customers);

-- 11. Create view employee salary
CREATE OR REPLACE VIEW emp_sal AS
SELECT full_name, salary FROM employees;

-- 12. Count cancelled orders per customer
SELECT customer_id, COUNT(*) FROM orders WHERE status='Cancelled' GROUP BY customer_id;

-- 13. Highest category revenue
SELECT category_id, SUM(oi.quantity*oi.price)
FROM products p
JOIN order_items oi ON p.id=oi.product_id
GROUP BY category_id
ORDER BY SUM(oi.quantity*oi.price) DESC LIMIT 1;

-- 14. Most reviewed movie
SELECT movie_id, COUNT(*) FROM reviews GROUP BY movie_id ORDER BY COUNT(*) DESC LIMIT 1;

-- 15. Insert multiple rows (example)
INSERT INTO suppliers (supplier_name, city)
VALUES ('Konkan Fresh', 'Ratnagiri'), ('Shree Traders', 'Pune');

-- 16. Update product prices based on supplier city
UPDATE products p
JOIN suppliers s ON p.supplier_id = s.id
SET price = price * 1.05
WHERE s.city='Pune';

-- 17. Find duplicate product names
SELECT product_name, COUNT(*) FROM products GROUP BY product_name HAVING COUNT(*) > 1;

-- 18. Find suppliers having >3 products
SELECT supplier_id, COUNT(*) FROM products GROUP BY supplier_id HAVING COUNT(*) > 3;

-- 19. Delete products out of stock
DELETE FROM products WHERE stock=0;

-- 20. Top 3 employees by attendance
SELECT emp_id, SUM(present_days) AS total
FROM attendance GROUP BY emp_id ORDER BY total DESC LIMIT 3;
