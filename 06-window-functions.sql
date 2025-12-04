-- 1. Rank employees by salary
SELECT full_name, salary, RANK() OVER (ORDER BY salary DESC) AS rnk FROM employees;

-- 2. Dense rank of product prices
SELECT product_name, price, DENSE_RANK() OVER (ORDER BY price DESC) FROM products;

-- 3. Row number of customers created
SELECT name, ROW_NUMBER() OVER (ORDER BY created_at) FROM customers;

-- 4. Running total of sales
SELECT id, amount, SUM(amount) OVER (ORDER BY id) FROM orders;

-- 5. Moving average last 3 order amounts
SELECT id, amount, AVG(amount) OVER (ORDER BY id ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) FROM orders;

-- 6. Salary rank by department
SELECT full_name, department_id, salary,
RANK() OVER (PARTITION BY department_id ORDER BY salary DESC) FROM employees;

-- 7. Percent rank of salaries
SELECT full_name, salary, PERCENT_RANK() OVER (ORDER BY salary) FROM employees;

-- 8. Cumulative distribution salary
SELECT full_name, salary, CUME_DIST() OVER (ORDER BY salary) FROM employees;

-- 9. Lag previous day's sales
SELECT date, amount, LAG(amount) OVER (ORDER BY date) FROM daily_sales;

-- 10. Lead next day's sales
SELECT date, amount, LEAD(amount) OVER (ORDER BY date) FROM daily_sales;

-- 11. Max salary per department window
SELECT full_name, salary, MAX(salary) OVER (PARTITION BY department_id) FROM employees;

-- 12. Min salary per department window
SELECT full_name, salary, MIN(salary) OVER (PARTITION BY department_id) FROM employees;

-- 13. Average salary per department window
SELECT full_name, salary, AVG(salary) OVER (PARTITION BY department_id) FROM employees;

-- 14. Sales difference from previous day
SELECT date, amount, amount - LAG(amount) OVER (ORDER BY date) FROM daily_sales;

-- 15. Salary minus dept average
SELECT full_name, salary,
salary - AVG(salary) OVER (PARTITION BY department_id) FROM employees;

-- 16. Row number by category
SELECT product_name, category_id,
ROW_NUMBER() OVER (PARTITION BY category_id ORDER BY price DESC) FROM products;

-- 17. Student-like ranking: employees by age
SELECT full_name, age, RANK() OVER (ORDER BY age DESC) FROM employees;

-- 18. Running count of orders by date
SELECT order_date, COUNT(*) OVER (ORDER BY order_date) FROM orders;

-- 19. Customer’s largest order rank
SELECT customer_id, id, amount,
RANK() OVER (PARTITION BY customer_id ORDER BY amount DESC) FROM orders;

-- 20. Sum of order amounts per customer window
SELECT customer_id, amount,
SUM(amount) OVER (PARTITION BY customer_id ORDER BY id) FROM orders;

-- 21. Percent rank of product stock
SELECT product_name, stock,
PERCENT_RANK() OVER (ORDER BY stock) FROM products;

-- 22. Cumulative product stock
SELECT product_name, stock,
SUM(stock) OVER (ORDER BY id) FROM products;

-- 23. Sales average window per month
SELECT month, sales,
AVG(sales) OVER (ORDER BY month ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING)
FROM monthly_sales;

-- 24. Lead next employee salary
SELECT full_name, salary,
LEAD(salary) OVER (ORDER BY salary DESC) FROM employees;

-- 25. Lag previous rating per movie
SELECT movie_id, rating,
LAG(rating) OVER (PARTITION BY movie_id ORDER BY id) FROM reviews;
