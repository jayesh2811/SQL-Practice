-- 1. Find employees whose salary is between 40k and 80k
SELECT * FROM employees WHERE salary BETWEEN 40000 AND 80000;

-- 2. List customers whose email contains 'gmail'
SELECT * FROM customers WHERE email LIKE '%gmail%';

-- 3. Show products priced between 100 and 1000
SELECT * FROM products WHERE price BETWEEN 100 AND 1000;

-- 4. Find employees not belonging to Pune
SELECT full_name, city FROM employees WHERE city <> 'Pune';

-- 5. List orders with status 'Pending'
SELECT * FROM orders WHERE status = 'Pending';

-- 6. Sort customers by name alphabetically
SELECT name FROM customers ORDER BY name ASC;

-- 7. Sort products by stock descending
SELECT product_name, stock FROM products ORDER BY stock DESC;

-- 8. Show employees youngest first
SELECT full_name, age FROM employees ORDER BY age ASC;

-- 9. Find customers with phone ending in '0'
SELECT * FROM customers WHERE phone LIKE '%0';

-- 10. Employees who joined before 2022
SELECT full_name, join_date FROM employees WHERE join_date < '2022-01-01';

-- 11. Products with name containing 'Pro'
SELECT * FROM products WHERE product_name LIKE '%Pro%';

-- 12. Customers sorted by newest first
SELECT * FROM customers ORDER BY created_at DESC;

-- 13. Find orders paid using Card
SELECT * FROM orders WHERE payment_mode = 'Card';

-- 14. Highest amount order from Pune customers
SELECT o.*
FROM orders o
JOIN customers c ON o.customer_id = c.id
WHERE c.city = 'Pune'
ORDER BY o.amount DESC
LIMIT 1;

-- 15. List employees working under manager 1
SELECT full_name FROM employees WHERE manager_id = 1;

-- 16. Customers whose name length > 10
SELECT * FROM customers WHERE LENGTH(name) > 10;

-- 17. Orders in 2023 only
SELECT * FROM orders WHERE YEAR(order_date) = 2023;

-- 18. Products not in Electronics
SELECT * FROM products WHERE category_id <> 1;

-- 19. List customers NOT from Mumbai
SELECT * FROM customers WHERE city != 'Mumbai';

-- 20. Show orders sorted by amount then date
SELECT * FROM orders ORDER BY amount DESC, order_date DESC;

-- 21. Show employees with phone starting with 7000
SELECT * FROM employees WHERE phone LIKE '7000%';

-- 22. Find customers whose name contains space (first + last name)
SELECT * FROM customers WHERE name LIKE '% %';

-- 23. Find employees between age 25 and 32
SELECT * FROM employees WHERE age BETWEEN 25 AND 32;

-- 24. Products sorted by category then price
SELECT * FROM products ORDER BY category_id, price DESC;

-- 25. Customers from Pune OR Nashik
SELECT * FROM customers WHERE city IN ('Pune', 'Nashik');

-- 26. Orders of amount > average amount
SELECT * FROM orders
WHERE amount > (SELECT AVG(amount) FROM orders);

-- 27. Customers created before 2023
SELECT * FROM customers WHERE created_at < '2023-01-01';

-- 28. Employees whose email ends with 'company.com'
SELECT * FROM employees WHERE email LIKE '%company.com';

-- 29. Employees from Engineering department
SELECT e.full_name
FROM employees e
WHERE e.department_id = (SELECT id FROM departments WHERE department_name = 'Engineering');

-- 30. Show Sunday orders (weekday=1)
SELECT * FROM orders WHERE DAYOFWEEK(order_date) = 1;
