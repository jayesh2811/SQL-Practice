-- 1. List all employees
SELECT * FROM employees;

-- 2. Show only employee full name and city
SELECT full_name, city FROM employees;

-- 3. List all customers with their city
SELECT name, city FROM customers;

-- 4. Get product names and their price
SELECT product_name, price FROM products;

-- 5. Display all departments
SELECT * FROM departments;

-- 6. Show all movies released after 2020
SELECT movie_name, release_year FROM movies WHERE release_year > 2020;

-- 7. Display employees earning more than 50,000
SELECT full_name, salary FROM employees WHERE salary > 50000;

-- 8. Show customers created in 2024
SELECT * FROM customers WHERE YEAR(created_at) = 2024;

-- 9. List orders with amount > 5000
SELECT * FROM orders WHERE amount > 5000;

-- 10. Display employees sorted by salary DESC
SELECT full_name, salary FROM employees ORDER BY salary DESC;

-- 11. Show products cheaper than 1000
SELECT product_name FROM products WHERE price < 1000;

-- 12. List all customers whose name starts with 'A'
SELECT * FROM customers WHERE name LIKE 'A%';

-- 13. Get employees from Pune
SELECT full_name FROM employees WHERE city = 'Pune';

-- 14. Show products in category 1 (Electronics)
SELECT product_name FROM products WHERE category_id = 1;

-- 15. Get customers whose phone starts with '9'
SELECT name, phone FROM customers WHERE phone LIKE '9%';

-- 16. Show the email of the employee with id = 1
SELECT email FROM employees WHERE id = 1;

-- 17. Display all movies directed by director_id = 1
SELECT movie_name FROM movies WHERE director_id = 1;

-- 18. Show all employees aged between 22 and 30
SELECT full_name, age FROM employees WHERE age BETWEEN 22 AND 30;

-- 19. List customers from Mumbai or Pune
SELECT name, city FROM customers WHERE city IN ('Mumbai', 'Pune');

-- 20. Find products with stock more than 100
SELECT product_name, stock FROM products WHERE stock > 100;

-- 21. List orders placed in the month of August 2024
SELECT * FROM orders
WHERE MONTH(order_date) = 8 AND YEAR(order_date) = 2024;

-- 22. Show customer names and emails only
SELECT name, email FROM customers;

-- 23. Show product name + price as one formatted field
SELECT CONCAT(product_name, ' - ₹', price) AS product_price FROM products;

-- 24. Show 5 most recently joined employees
SELECT full_name, join_date FROM employees ORDER BY join_date DESC LIMIT 5;

-- 25. Get total number of customers
SELECT COUNT(*) AS total_customers FROM customers;

-- 26. Show top 3 highest paid employees
SELECT full_name, salary FROM employees ORDER BY salary DESC LIMIT 3;

-- 27. Show cheapest product
SELECT * FROM products ORDER BY price ASC LIMIT 1;

-- 28. Show most expensive product
SELECT * FROM products ORDER BY price DESC LIMIT 1;

-- 29. Count employees per city
SELECT city, COUNT(*) FROM employees GROUP BY city;

-- 30. List employees having NULL manager_id
SELECT full_name FROM employees WHERE manager_id IS NULL;
