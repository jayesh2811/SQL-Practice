-- 1. Customer with earliest order
SELECT c.name FROM customers c
JOIN orders o ON c.id=o.customer_id ORDER BY o.order_date LIMIT 1;

-- 2. Products with price above category median
SELECT product_name FROM products p
WHERE price > (
  SELECT AVG(x.price) FROM (
    SELECT price FROM products WHERE category_id=p.category_id
  ) x
);

-- 3. Most ordered category
SELECT category_id, COUNT(*) FROM products p
JOIN order_items oi ON p.id=oi.product_id
GROUP BY category_id ORDER BY COUNT(*) DESC LIMIT 1;

-- 4. Employees with lowest salary per department
SELECT full_name FROM employees e
WHERE salary = (SELECT MIN(salary) FROM employees WHERE department_id=e.department_id);

-- 5. Top 3 customers by number of orders
SELECT customer_id, COUNT(*) FROM orders GROUP BY customer_id ORDER BY COUNT(*) DESC LIMIT 3;

-- 6. Days with no sales
SELECT date FROM daily_sales WHERE amount=0;

-- 7. Total expenses of account ACC1001
SELECT SUM(amount) FROM transactions WHERE account_no='ACC1001';

-- 8. Orders placed on weekends
SELECT id FROM orders WHERE DAYOFWEEK(order_date) IN (1,7);

-- 9. Employees whose name contains double letters
SELECT full_name FROM employees WHERE full_name LIKE '%aa%' OR full_name LIKE '%ee%' OR full_name LIKE '%ii%' OR full_name LIKE '%oo%' OR full_name LIKE '%uu%';

-- 10. Movies without reviews
SELECT movie_name FROM movies WHERE id NOT IN (SELECT movie_id FROM reviews);

-- 11. Supplier with cheapest average product price
SELECT supplier_id, AVG(price) FROM products GROUP BY supplier_id ORDER BY AVG(price) LIMIT 1;

-- 12. Top selling product per category
SELECT category_id, product_id FROM (
  SELECT category_id, product_id,
  ROW_NUMBER() OVER(PARTITION BY category_id ORDER BY SUM(quantity) DESC) AS rn
  FROM products p
  JOIN order_items oi ON p.id=oi.product_id
  GROUP BY category_id, product_id
) x WHERE rn=1;

-- 13. Customer whose first purchase is highest amount
SELECT customer_id FROM orders
WHERE id IN (
  SELECT id FROM (
    SELECT id, ROW_NUMBER() OVER (PARTITION BY customer_id ORDER BY order_date) AS rn
    FROM orders
  ) t WHERE rn=1
)
ORDER BY amount DESC LIMIT 1;

-- 14. Employee with greatest salary jump (if salary history existed)
SELECT 'N/A';

-- 15. Suppliers serving most categories
SELECT supplier_id, COUNT(DISTINCT category_id)
FROM products GROUP BY supplier_id ORDER BY COUNT(DISTINCT category_id) DESC LIMIT 1;

-- 16. Products with revenue above total average revenue
SELECT product_id FROM order_items
GROUP BY product_id
HAVING SUM(quantity*price) > (
  SELECT AVG(rev) FROM (
    SELECT SUM(quantity*price) AS rev FROM order_items GROUP BY product_id
  ) x
);

-- 17. Customers buying category 2 products only
SELECT customer_id FROM orders o
JOIN order_items oi ON o.id=oi.order_id
JOIN products p ON p.id=oi.product_id
GROUP BY customer_id
HAVING COUNT(DISTINCT category_id)=1 AND MIN(category_id)=2;

-- 18. Employees whose department has >5 employees
SELECT full_name FROM employees WHERE department_id IN (
  SELECT department_id FROM employees GROUP BY department_id HAVING COUNT(*)>5
);

-- 19. Directors with highest rated movie
SELECT director_id FROM movies
WHERE id = (
  SELECT movie_id FROM reviews GROUP BY movie_id ORDER BY AVG(rating) DESC LIMIT 1
);

-- 20. Orders with more than average number of items
SELECT order_id FROM order_items GROUP BY order_id
HAVING SUM(quantity) > (SELECT AVG(q) FROM (
  SELECT SUM(quantity) AS q FROM order_items GROUP BY order_id
) x);

