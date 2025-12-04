-- 1. Customers who placed orders in last 30 days
SELECT c.name FROM customers c
JOIN orders o ON c.id=o.customer_id
WHERE o.order_date >= CURDATE()-INTERVAL 30 DAY;

-- 2. Employees earning above department max-avg
SELECT full_name FROM employees e
WHERE salary > (SELECT AVG(salary) FROM employees WHERE department_id=e.department_id);

-- 3. Most selling product
SELECT product_id, SUM(quantity) AS qty FROM order_items GROUP BY product_id ORDER BY qty DESC LIMIT 1;

-- 4. Revenue per month
SELECT MONTH(order_date), SUM(amount) FROM orders GROUP BY MONTH(order_date);

-- 5. Customers who bought more than 3 different products
SELECT customer_id FROM orders o
JOIN order_items oi ON o.id=oi.order_id
GROUP BY customer_id HAVING COUNT(DISTINCT product_id) > 3;

-- 6. Days with biggest sales jump
SELECT date, amount - LAG(amount) OVER(ORDER BY date) FROM daily_sales;

-- 7. Products low in inventory (<50)
SELECT product_name FROM products WHERE stock < 50;

-- 8. Top 5 customers by spending
SELECT customer_id, SUM(amount) FROM orders GROUP BY customer_id ORDER BY SUM(amount) DESC LIMIT 5;

-- 9. Employees with 100% attendance
SELECT emp_id FROM attendance WHERE present_days = total_days;

-- 10. Departments with total salary > 2 lakh
SELECT d.department_name FROM departments d
JOIN employees e ON e.department_id=d.id
GROUP BY d.department_name HAVING SUM(e.salary) > 200000;

-- 11. Most profitable category
SELECT category_id, SUM(oi.quantity*oi.price)
FROM order_items oi JOIN products p ON oi.product_id=p.id
GROUP BY category_id ORDER BY SUM(oi.quantity*oi.price) DESC LIMIT 1;

-- 12. Find inactive customers (no orders)
SELECT name FROM customers
WHERE id NOT IN (SELECT customer_id FROM orders);

-- 13. Find customers who bought the same product twice
SELECT o.customer_id FROM order_items oi
JOIN orders o ON oi.order_id=o.id
GROUP BY o.customer_id, oi.product_id
HAVING COUNT(*) > 1;

-- 14. Find largest single-day sales
SELECT date FROM daily_sales ORDER BY amount DESC LIMIT 1;

-- 15. Movies with average rating >4
SELECT movie_id FROM reviews GROUP BY movie_id HAVING AVG(rating)>4;

-- 16. Orders with more than 3 items
SELECT order_id FROM order_items GROUP BY order_id HAVING SUM(quantity)>3;

-- 17. Customers who purchased both Laptop and Mouse
SELECT o.customer_id FROM orders o
JOIN order_items oi ON o.id=oi.order_id
WHERE oi.product_id IN (
  SELECT id FROM products WHERE product_name IN ('Laptop Pro 14','Wireless Mouse')
)
GROUP BY o.customer_id HAVING COUNT(DISTINCT product_id)=2;

-- 18. Total stock value per supplier
SELECT supplier_id, SUM(stock*price) FROM products GROUP BY supplier_id;

-- 19. Highest paid employee per city
SELECT city, full_name, salary FROM employees e
WHERE salary=(
  SELECT MAX(salary) FROM employees WHERE city=e.city
);

-- 20. Customers who never cancelled orders
SELECT name FROM customers WHERE id NOT IN (SELECT customer_id FROM orders WHERE status='Cancelled');

-- 21. Count products per category
SELECT category_id, COUNT(*) FROM products GROUP BY category_id;

-- 22. Highest order amount per city
SELECT c.city, MAX(o.amount)
FROM customers c JOIN orders o ON c.id=o.customer_id
GROUP BY c.city;

-- 23. Employee with max attendance
SELECT emp_id FROM attendance GROUP BY emp_id ORDER BY SUM(present_days) DESC LIMIT 1;

-- 24. Supplier with max number of orders (based on products purchased)
SELECT s.supplier_name FROM suppliers s
JOIN products p ON s.id=p.supplier_id
JOIN order_items oi ON p.id=oi.product_id
GROUP BY s.supplier_name ORDER BY COUNT(*) DESC LIMIT 1;

-- 25. Average movie rating
SELECT movie_id, AVG(rating) FROM reviews GROUP BY movie_id;
