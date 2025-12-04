-- 1. List employees with their department names
SELECT e.full_name, d.department_name 
FROM employees e JOIN departments d ON e.department_id = d.id;

-- 2. Show customers with their orders
SELECT c.name, o.order_date, o.amount
FROM customers c JOIN orders o ON c.id = o.customer_id;

-- 3. List orders with product details
SELECT o.id, p.product_name, oi.quantity
FROM orders o
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id;

-- 4. Employees with their managers
SELECT e.full_name, m.full_name AS manager
FROM employees e LEFT JOIN employees m ON e.manager_id = m.id;

-- 5. Employees and projects assigned
SELECT e.full_name, p.project_name
FROM employee_project ep
JOIN employees e ON ep.emp_id = e.id
JOIN projects p ON ep.project_id = p.id;

-- 6. Products with suppliers
SELECT p.product_name, s.supplier_name
FROM products p JOIN suppliers s ON p.supplier_id = s.id;

-- 7. Orders with payment mode
SELECT o.id, p.mode
FROM orders o JOIN payments p ON o.id = p.order_id;

-- 8. Customers with pending orders
SELECT c.name, o.id 
FROM customers c
JOIN orders o ON c.id = o.customer_id
WHERE o.status = 'Pending';

-- 9. Products with category names
SELECT p.product_name, c.category_name
FROM products p JOIN categories c ON p.category_id = c.id;

-- 10. Employees with city-wise departments
SELECT e.full_name, e.city, d.department_name
FROM employees e
JOIN departments d ON e.department_id = d.id;

-- 11. Movies with director names
SELECT m.movie_name, d.director_name
FROM movies m JOIN directors d ON m.director_id = d.id;

-- 12. Orders with shipping status
SELECT o.id, s.status
FROM orders o LEFT JOIN shipping s ON o.id = s.order_id;

-- 13. Customers with product names purchased
SELECT c.name, p.product_name
FROM customers c
JOIN orders o ON c.id = o.customer_id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id;

-- 14. Employees with salary grades
SELECT e.full_name, g.grade
FROM employees e
JOIN salary_grade g ON e.salary BETWEEN g.min_salary AND g.max_salary;

-- 15. Orders with both shipping & payment status
SELECT o.id, s.status, p.mode
FROM orders o
LEFT JOIN shipping s ON o.id = s.order_id
LEFT JOIN payments p ON o.id = p.order_id;

-- 16. Customers and number of orders
SELECT c.name, COUNT(o.id)
FROM customers c
LEFT JOIN orders o ON c.id = o.customer_id
GROUP BY c.name;

-- 17. Employees with attendance
SELECT e.full_name, a.present_days
FROM employees e JOIN attendance a ON e.id = a.emp_id;

-- 18. Product & supplier city
SELECT p.product_name, s.city
FROM products p JOIN suppliers s ON p.supplier_id = s.id;

-- 19. Orders with customer’s city
SELECT o.id, c.city
FROM orders o JOIN customers c ON o.customer_id = c.id;

-- 20. Employees working on “ERPNext SaaS”
SELECT e.full_name
FROM employees e
JOIN employee_project ep ON e.id = ep.emp_id
JOIN projects p ON p.id = ep.project_id
WHERE p.project_name = 'ERPNext SaaS';

-- 21. Highest salary employee per department
SELECT d.department_name, e.full_name, e.salary
FROM departments d
JOIN employees e ON d.id = e.department_id
WHERE e.salary = (
  SELECT MAX(salary) FROM employees WHERE department_id = d.id
);

-- 22. Customer, order, items, product name
SELECT c.name, o.id, p.product_name
FROM customers c
JOIN orders o ON c.id = o.customer_id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON oi.product_id = p.id;

-- 23. Movies with reviews
SELECT m.movie_name, r.rating
FROM movies m JOIN reviews r ON m.id = r.movie_id;

-- 24. Employees with no projects
SELECT e.full_name
FROM employees e
LEFT JOIN employee_project ep ON e.id = ep.emp_id
WHERE ep.emp_id IS NULL;

-- 25. Departments without employees
SELECT d.department_name
FROM departments d
LEFT JOIN employees e ON d.id = e.department_id
WHERE e.id IS NULL;

-- 26. Products never ordered
SELECT p.product_name
FROM products p
LEFT JOIN order_items oi ON p.id = oi.product_id
WHERE oi.product_id IS NULL;

-- 27. Customers who bought Mango Pack
SELECT c.name
FROM customers c
JOIN orders o ON c.id = o.customer_id
JOIN order_items oi ON o.id = oi.order_id
JOIN products p ON p.id = oi.product_id
WHERE p.product_name = 'Organic Mango Pack';

-- 28. Orders with customer & payment amount
SELECT o.id, c.name, p.amount
FROM orders o
JOIN customers c ON o.customer_id = c.id
LEFT JOIN payments p ON p.order_id = o.id;

-- 29. Product revenue by supplier
SELECT s.supplier_name, SUM(oi.quantity * oi.price)
FROM suppliers s
JOIN products p ON s.id = p.supplier_id
JOIN order_items oi ON p.id = oi.product_id
GROUP BY s.supplier_name;

-- 30. Employees under manager Vikram
SELECT e.full_name
FROM employees e
JOIN employees m ON e.manager_id = m.id
WHERE m.full_name = 'Vikram Deshpande';