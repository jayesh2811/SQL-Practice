-- 1. Employees earning more than company average salary
SELECT full_name FROM employees WHERE salary > (SELECT AVG(salary) FROM employees);

-- 2. Products priced above average category price
SELECT product_name FROM products p
WHERE price > (SELECT AVG(price) FROM products WHERE category_id = p.category_id);

-- 3. Customers with more than 2 orders
SELECT name FROM customers WHERE id IN (
  SELECT customer_id FROM orders GROUP BY customer_id HAVING COUNT(*) > 2
);

-- 4. Employees working in department with max average salary
SELECT full_name FROM employees
WHERE department_id = (
  SELECT department_id FROM employees GROUP BY department_id ORDER BY AVG(salary) DESC LIMIT 1
);

-- 5. Most expensive product
SELECT product_name FROM products
WHERE price = (SELECT MAX(price) FROM products);

-- 6. Customers who placed the highest amount order
SELECT name FROM customers
WHERE id = (SELECT customer_id FROM orders ORDER BY amount DESC LIMIT 1);

-- 7. Employees older than department average age
SELECT full_name FROM employees e
WHERE age > (SELECT AVG(age) FROM employees WHERE department_id = e.department_id);

-- 8. Employees with same salary as someone else
SELECT full_name FROM employees
WHERE salary IN (
  SELECT salary FROM employees GROUP BY salary HAVING COUNT(*) > 1
);

-- 9. Customers who purchased Laptop Pro 14
SELECT name FROM customers WHERE id IN (
  SELECT o.customer_id FROM orders o
  JOIN order_items oi ON o.id = oi.order_id
  WHERE oi.product_id = (SELECT id FROM products WHERE product_name='Laptop Pro 14')
);

-- 10. Employees with salary > highest salary in HR
SELECT full_name FROM employees
WHERE salary > (
  SELECT MAX(salary) FROM employees WHERE department_id = (SELECT id FROM departments WHERE department_name='HR')
);

-- 11. Products never ordered
SELECT product_name FROM products
WHERE id NOT IN (SELECT product_id FROM order_items);

-- 12. Employees with minimum salary per department
SELECT full_name FROM employees e
WHERE salary = (SELECT MIN(salary) FROM employees WHERE department_id = e.department_id);

-- 13. Customers from city with highest number of orders
SELECT name FROM customers
WHERE city = (
  SELECT c.city FROM customers c
  JOIN orders o ON c.id = o.customer_id
  GROUP BY c.city ORDER BY COUNT(o.id) DESC LIMIT 1
);

-- 14. Orders with amount greater than city average
SELECT o.id FROM orders o
WHERE amount > (
  SELECT AVG(amount) FROM orders WHERE customer_id IN (SELECT id FROM customers WHERE city = (SELECT city FROM customers WHERE id = o.customer_id))
);

-- 15. Movies with above average rating
SELECT movie_name FROM movies WHERE id IN (
  SELECT movie_id FROM reviews GROUP BY movie_id HAVING AVG(rating) > (SELECT AVG(rating) FROM reviews)
);

-- 16. Customers who gave highest rating
SELECT name FROM customers WHERE id IN (
  SELECT customer_id FROM reviews WHERE rating = (SELECT MAX(rating) FROM reviews)
);

-- 17. Orders below average value
SELECT id FROM orders WHERE amount < (SELECT AVG(amount) FROM orders);

-- 18. Employees hired after oldest employee in Product department
SELECT full_name FROM employees
WHERE join_date > (
  SELECT MIN(join_date) FROM employees WHERE department_id = (SELECT id FROM departments WHERE department_name='Product')
);

-- 19. Supplier with highest priced product
SELECT supplier_name FROM suppliers
WHERE id = (
  SELECT supplier_id FROM products ORDER BY price DESC LIMIT 1
);

-- 20. Employees earning more than department average salary
SELECT full_name FROM employees e
WHERE salary > (
  SELECT AVG(salary) FROM employees WHERE department_id = e.department_id
);

-- 21. Products costing more than total average price
SELECT product_name FROM products WHERE price > (SELECT AVG(price) FROM products);

-- 22. Customers having cancelled orders
SELECT name FROM customers WHERE id IN (
  SELECT customer_id FROM orders WHERE status='Cancelled'
);

-- 23. Employees who joined before their manager
SELECT full_name FROM employees e
WHERE join_date < (SELECT join_date FROM employees WHERE id = e.manager_id);

-- 24. Movies rated above director's average
SELECT movie_name FROM movies m
WHERE id IN (
  SELECT movie_id FROM reviews r
  WHERE r.rating > (
    SELECT AVG(r2.rating) FROM reviews r2
    JOIN movies m2 ON r2.movie_id = m2.id
    WHERE m2.director_id = m.director_id
  )
);

-- 25. Customers who spent more than average customer
SELECT name FROM customers
WHERE id IN (
  SELECT customer_id FROM orders GROUP BY customer_id HAVING SUM(amount) > (
    SELECT AVG(total) FROM (
      SELECT SUM(amount) AS total FROM orders GROUP BY customer_id
    ) x
  )
);
