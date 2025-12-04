-- 1. Count employees
SELECT COUNT(*) FROM employees;

-- 2. Average salary of employees
SELECT AVG(salary) FROM employees;

-- 3. Total stock of all products
SELECT SUM(stock) FROM products;

-- 4. Count customers by city
SELECT city, COUNT(*) FROM customers GROUP BY city;

-- 5. Total revenue from orders
SELECT SUM(amount) FROM orders;

-- 6. Average product price per category
SELECT category_id, AVG(price) FROM products GROUP BY category_id;

-- 7. Max salary per department
SELECT department_id, MAX(salary) FROM employees GROUP BY department_id;

-- 8. Min salary per department
SELECT department_id, MIN(salary) FROM employees GROUP BY department_id;

-- 9. Count orders per customer
SELECT customer_id, COUNT(*) FROM orders GROUP BY customer_id;

-- 10. Total quantity sold per product
SELECT product_id, SUM(quantity) FROM order_items GROUP BY product_id;

-- 11. Count employees per manager
SELECT manager_id, COUNT(*) FROM employees GROUP BY manager_id;

-- 12. Number of pending orders
SELECT COUNT(*) FROM orders WHERE status = 'Pending';

-- 13. Total present days per employee
SELECT emp_id, SUM(present_days) FROM attendance GROUP BY emp_id;

-- 14. Average order value per city
SELECT c.city, AVG(o.amount)
FROM customers c JOIN orders o ON c.id = o.customer_id
GROUP BY c.city;

-- 15. Total revenue per category
SELECT c.category_name, SUM(oi.quantity * oi.price)
FROM categories c
JOIN products p ON c.id = p.category_id
JOIN order_items oi ON p.id = oi.product_id
GROUP BY c.category_name;

-- 16. Most expensive category average
SELECT category_id, AVG(price) 
FROM products 
GROUP BY category_id 
ORDER BY AVG(price) DESC LIMIT 1;

-- 17. Highest stock product per category
SELECT category_id, product_name, stock
FROM products p
WHERE stock = (
  SELECT MAX(stock) FROM products WHERE category_id = p.category_id
);

-- 18. Movies per director
SELECT director_id, COUNT(*) FROM movies GROUP BY director_id;

-- 19. Average rating per movie
SELECT movie_id, AVG(rating) FROM reviews GROUP BY movie_id;

-- 20. Count reviews per customer
SELECT customer_id, COUNT(*) FROM reviews GROUP BY customer_id;

-- 21. Revenue per payment mode
SELECT payment_mode, SUM(amount) FROM orders GROUP BY payment_mode;

-- 22. Monthly sales total
SELECT MONTH(month), SUM(sales) FROM monthly_sales GROUP BY MONTH(month);

-- 23. Daily sales summary
SELECT date, SUM(amount) FROM daily_sales GROUP BY date;

-- 24. Total number of products per supplier
SELECT supplier_id, COUNT(*) FROM products GROUP BY supplier_id;

-- 25. Count employees by age group
SELECT age, COUNT(*) FROM employees GROUP BY age;
