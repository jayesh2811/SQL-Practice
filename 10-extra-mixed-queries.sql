-- 1. Find customers who placed exactly 2 orders
SELECT customer_id FROM orders GROUP BY customer_id HAVING COUNT(*) = 2;

-- 2. Products with stock between 50 and 200
SELECT product_name FROM products WHERE stock BETWEEN 50 AND 200;

-- 3. Employees whose name starts with 'A'
SELECT full_name FROM employees WHERE full_name LIKE 'A%';

-- 4. Orders from customers in Pune
SELECT o.id FROM orders o JOIN customers c ON o.customer_id=c.id WHERE c.city='Pune';

-- 5. Products whose price is divisible by 5
SELECT product_name FROM products WHERE price % 5 = 0;

-- 6. List customers with phone number starting with 9
SELECT name FROM customers WHERE phone LIKE '9%';

-- 7. Orders whose amount is below ₹500
SELECT id FROM orders WHERE amount < 500;

-- 8. Employees aged between 25 and 30
SELECT full_name FROM employees WHERE age BETWEEN 25 AND 30;

-- 9. Products with name containing 'Fresh'
SELECT product_name FROM products WHERE product_name LIKE '%Fresh%';

-- 10. Top 2 highest priced products
SELECT product_name FROM products ORDER BY price DESC LIMIT 2;

-- 11. Customers with Gmail accounts
SELECT name FROM customers WHERE email LIKE '%gmail%';

-- 12. Count suppliers in Mumbai
SELECT COUNT(*) FROM suppliers WHERE city='Mumbai';

-- 13. Most recent order
SELECT id FROM orders ORDER BY order_date DESC LIMIT 1;

-- 14. Oldest customer in system
SELECT name FROM customers ORDER BY created_at LIMIT 1;

-- 15. Employees ordered by join date
SELECT full_name FROM employees ORDER BY join_date;

-- 16. Products with price above 100 AND stock below 50
SELECT product_name FROM products WHERE price > 100 AND stock < 50;

-- 17. Customers who bought more than 5 items total
SELECT o.customer_id FROM orders o
JOIN order_items oi ON o.id=oi.order_id
GROUP BY o.customer_id HAVING SUM(oi.quantity) > 5;

-- 18. Customers who bought at least one laptop
SELECT DISTINCT o.customer_id FROM orders o
JOIN order_items oi ON o.id=oi.order_id
WHERE oi.product_id = (SELECT id FROM products WHERE product_name='Laptop Pro 14');

-- 19. Average quantity sold per product
SELECT product_id, AVG(quantity) FROM order_items GROUP BY product_id;

-- 20. Employees with salary ending in 000
SELECT full_name FROM employees WHERE salary LIKE '%000';

-- 21. Count products without supplier
SELECT COUNT(*) FROM products WHERE supplier_id IS NULL;

-- 22. Customers who ordered exactly 1 item in total
SELECT o.customer_id FROM orders o
JOIN order_items oi ON o.id=oi.order_id
GROUP BY o.customer_id HAVING SUM(oi.quantity) = 1;

-- 23. Movies with rating below 3
SELECT DISTINCT movie_id FROM reviews WHERE rating < 3;

-- 24. Directors with more than 1 movie
SELECT director_id FROM movies GROUP BY director_id HAVING COUNT(*) > 1;

-- 25. Products by suppliers in Pune
SELECT p.product_name FROM products p
JOIN suppliers s ON p.supplier_id=s.id WHERE s.city='Pune';

-- 26. Customers who placed no orders on 2024-01-10
SELECT name FROM customers
WHERE id NOT IN (
  SELECT customer_id FROM orders WHERE order_date='2024-01-10'
);

-- 27. Movies reviewed by more than 2 people
SELECT movie_id FROM reviews GROUP BY movie_id HAVING COUNT(*) > 2;

-- 28. Highest rated movie name
SELECT movie_name FROM movies
WHERE id = (
  SELECT movie_id FROM reviews GROUP BY movie_id ORDER BY AVG(rating) DESC LIMIT 1
);

-- 29. Employees without manager
SELECT full_name FROM employees WHERE manager_id IS NULL;

-- 30. Employees earning exactly the department median
SELECT e.full_name FROM employees e
WHERE salary = (
  SELECT ROUND(AVG(salary),0) FROM employees WHERE department_id = e.department_id
);

-- 31. Customers who bought Banana Pack
SELECT c.name FROM customers c
JOIN orders o ON c.id=o.customer_id
JOIN order_items oi ON o.id=oi.order_id
JOIN products p ON p.id=oi.product_id
WHERE p.product_name='Banana Family Pack';

-- 32. Total number of distinct purchased products
SELECT COUNT(DISTINCT product_id) FROM order_items;

-- 33. Orders having exactly 2 product types
SELECT order_id FROM order_items GROUP BY order_id HAVING COUNT(DISTINCT product_id)=2;

-- 34. Top 2 suppliers by product count
SELECT supplier_id, COUNT(*) FROM products GROUP BY supplier_id ORDER BY COUNT(*) DESC LIMIT 2;

-- 35. Customers whose order amount is equal to product price (single item orders)
SELECT o.customer_id FROM orders o
JOIN order_items oi ON o.id=oi.order_id
WHERE o.amount = oi.price;

-- 36. Products costing more than supplier average
SELECT product_name FROM products p
WHERE price > (
  SELECT AVG(price) FROM products WHERE supplier_id=p.supplier_id
);

-- 37. Customers who bought at least 3 different categories
SELECT o.customer_id FROM orders o
JOIN order_items oi ON o.id=oi.order_id
JOIN products p ON oi.product_id=p.id
GROUP BY o.customer_id HAVING COUNT(DISTINCT p.category_id) >= 3;

-- 38. Employees who joined in year 2021
SELECT full_name FROM employees WHERE YEAR(join_date)=2021;

-- 39. Monthly total orders
SELECT MONTH(order_date), COUNT(*) FROM orders GROUP BY MONTH(order_date);

-- 40. Customers who placed first order after 2024
SELECT name FROM customers WHERE id IN (
  SELECT customer_id FROM orders GROUP BY customer_id HAVING MIN(order_date) > '2024-01-01'
);

-- 41. Highest stock value product
SELECT product_name FROM products ORDER BY stock*price DESC LIMIT 1;

-- 42. Count employees living in Nashik
SELECT COUNT(*) FROM employees WHERE city='Nashik';

-- 43. Suppliers with no products
SELECT supplier_name FROM suppliers WHERE id NOT IN (SELECT DISTINCT supplier_id FROM products);

-- 44. Average rating of movies directed by director 1
SELECT AVG(r.rating) FROM reviews r
JOIN movies m ON r.movie_id=m.id
WHERE m.director_id=1;

-- 45. Customers buying both fruits & electronics
SELECT customer_id FROM orders o
JOIN order_items oi ON o.id=oi.order_id
JOIN products p ON p.id=oi.product_id
GROUP BY customer_id HAVING COUNT(DISTINCT p.category_id)>=2;

-- 46. Total income generated by Mango Pack
SELECT SUM(quantity*price) FROM order_items WHERE product_id = (SELECT id FROM products WHERE product_name='Organic Mango Pack');

-- 47. Average product stock per category
SELECT category_id, AVG(stock) FROM products GROUP BY category_id;

-- 48. Customers who placed orders only in Jan 2024
SELECT customer_id FROM orders
WHERE MONTH(order_date)=1 AND YEAR(order_date)=2024
GROUP BY customer_id;

-- 49. Employee with the longest name
SELECT full_name FROM employees ORDER BY LENGTH(full_name) DESC LIMIT 1;

-- 50. Products with name length >10
SELECT product_name FROM products WHERE LENGTH(product_name) > 10;

-- 51. Customers whose name contains space
SELECT name FROM customers WHERE name LIKE '% %';

-- 52. Products with vowel as first letter
SELECT product_name FROM products WHERE LOWER(SUBSTRING(product_name,1,1)) IN ('a','e','i','o','u');

-- 53. Days when orders exceeded average amount
SELECT order_date FROM orders
WHERE amount > (SELECT AVG(amount) FROM orders);

-- 54. Customers who have never reviewed movies
SELECT name FROM customers WHERE id NOT IN (SELECT DISTINCT customer_id FROM reviews);

-- 55. Products priced between category min & max
SELECT product_name FROM products p
WHERE price BETWEEN (
  SELECT MIN(price) FROM products WHERE category_id=p.category_id
) AND (
  SELECT MAX(price) FROM products WHERE category_id=p.category_id
);

-- 56. Directors with movies rated only above 4
SELECT director_id FROM movies
WHERE id IN (
  SELECT movie_id FROM reviews GROUP BY movie_id HAVING MIN(rating) > 4
);

-- 57. Total order revenue per city
SELECT c.city, SUM(o.amount)
FROM customers c JOIN orders o ON c.id=o.customer_id
GROUP BY c.city;

-- 58. Customers who placed orders at least 7 days apart
SELECT customer_id FROM orders
GROUP BY customer_id HAVING DATEDIFF(MAX(order_date),MIN(order_date)) >= 7;

-- 59. Products that were ordered at least once with quantity >2
SELECT DISTINCT product_id FROM order_items WHERE quantity > 2;

-- 60. Highest paid manager
SELECT full_name FROM employees
WHERE id IN (SELECT DISTINCT manager_id FROM employees)
ORDER BY salary DESC LIMIT 1;

-- 61. Count total orders cancelled
SELECT COUNT(*) FROM orders WHERE status='Cancelled';

-- 62. Most purchased category by customer 1
SELECT category_id, COUNT(*) FROM products p
JOIN order_items oi ON p.id=oi.product_id
JOIN orders o ON o.id=oi.order_id
WHERE o.customer_id=1
GROUP BY category_id ORDER BY COUNT(*) DESC LIMIT 1;

-- 63. Products with at least 3 orders
SELECT product_id FROM order_items GROUP BY product_id HAVING COUNT(*) >= 3;

-- 64. Customers who ordered on same day twice
SELECT o.customer_id FROM orders o
GROUP BY o.customer_id, o.order_date HAVING COUNT(*) > 1;

-- 65. Employees with age above average
SELECT full_name FROM employees WHERE age > (SELECT AVG(age) FROM employees);

-- 66. Customers buying items only once
SELECT customer_id FROM orders
GROUP BY customer_id HAVING COUNT(*) = 1;

-- 67. Suppliers in cities ending with 'i'
SELECT supplier_name FROM suppliers WHERE city LIKE '%i';

-- 68. Movies rated exactly 5 by at least 2 people
SELECT movie_id FROM reviews WHERE rating=5 GROUP BY movie_id HAVING COUNT(*)>=2;

-- 69. Orders with products costing more than ₹200
SELECT DISTINCT order_id FROM order_items WHERE price > 200;

-- 70. Most expensive fruit
SELECT product_name FROM products WHERE category_id=1 ORDER BY price DESC LIMIT 1;

-- 71. Customers living in cities with more than 3 people
SELECT city FROM customers GROUP BY city HAVING COUNT(*)>3;

-- 72. Employees with same city and manager
SELECT full_name FROM employees e
JOIN employees m ON e.manager_id=m.id
WHERE e.city=m.city;

-- 73. Total quantity purchased by city
SELECT c.city, SUM(oi.quantity)
FROM customers c
JOIN orders o ON c.id=o.customer_id
JOIN order_items oi ON o.id=oi.order_id
GROUP BY c.city;

-- 74. Employees who have salary equal to department median
SELECT full_name FROM employees e
WHERE salary = (
  SELECT AVG(salary) FROM employees WHERE department_id=e.department_id
);

-- 75. Categories having more than 3 products
SELECT category_id FROM products GROUP BY category_id HAVING COUNT(*) > 3;

-- 76. Movies with rating variance above 1.5
SELECT movie_id FROM reviews GROUP BY movie_id HAVING VARIANCE(rating) > 1.5;

-- 77. Customers buying max priced product
SELECT DISTINCT o.customer_id FROM orders o
JOIN order_items oi ON o.id=oi.order_id
WHERE oi.product_id = (SELECT id FROM products ORDER BY price DESC LIMIT 1);

-- 78. Employees earning more than their manager
SELECT e.full_name FROM employees e
JOIN employees m ON e.manager_id=m.id
WHERE e.salary > m.salary;

-- 79. Suppliers with products priced above overall average
SELECT supplier_id FROM products
GROUP BY supplier_id HAVING MAX(price) > (SELECT AVG(price) FROM products);

-- 80. Total number of reviews per customer
SELECT customer_id, COUNT(*) FROM reviews GROUP BY customer_id;

-- 81. Cities with total orders amount > 2000
SELECT c.city, SUM(o.amount)
FROM customers c JOIN orders o ON c.id=o.customer_id
GROUP BY c.city HAVING SUM(o.amount) > 2000;

-- 82. Products whose category name starts with 'F'
SELECT p.product_name FROM products p
JOIN categories c ON p.category_id=c.id
WHERE c.category_name LIKE 'F%';

-- 83. Count customers who bought items from Mumbai suppliers
SELECT COUNT(DISTINCT o.customer_id)
FROM orders o
JOIN order_items oi ON o.id=oi.order_id
JOIN products p ON oi.product_id=p.id
JOIN suppliers s ON p.supplier_id=s.id
WHERE s.city='Mumbai';

-- 84. Movie with highest number of 5-star reviews
SELECT movie_id FROM reviews WHERE rating=5 GROUP BY movie_id ORDER BY COUNT(*) DESC LIMIT 1;

-- 85. Employees whose manager's salary is <60000
SELECT e.full_name FROM employees e
JOIN employees m ON e.manager_id=m.id
WHERE m.salary < 60000;

-- 86. Orders where shipping status is not delivered
SELECT id FROM orders WHERE id IN (SELECT order_id FROM shipping WHERE status!='Delivered');

-- 87. Most repeated customer city
SELECT city FROM customers GROUP BY city ORDER BY COUNT(*) DESC LIMIT 1;

-- 88. Products in top 10% price range
SELECT product_name FROM products
WHERE price >= (SELECT 0.9 * MAX(price) FROM products);

-- 89. Orders shipped on same day as ordered
SELECT order_id FROM shipping s
JOIN orders o ON s.order_id=o.id
WHERE s.ship_date=o.order_date;

-- 90. Customers whose name length > email length
SELECT name FROM customers WHERE LENGTH(name) > LENGTH(email);

-- 91. Sum of ratings per movie
SELECT movie_id, SUM(rating) FROM reviews GROUP BY movie_id;

-- 92. Products where stock equals 100th percentile stock
SELECT product_name FROM products WHERE stock = (SELECT MAX(stock) FROM products);

-- 93. Customers with repeating digits in phone
SELECT name FROM customers WHERE phone REGEXP '(.)\\1';

-- 94. Employees with salary in top 3% range
SELECT full_name FROM employees
WHERE salary >= (SELECT 0.97 * MAX(salary) FROM employees);

-- 95. Customers buying products from all categories
SELECT customer_id FROM orders o
JOIN order_items oi ON o.id=oi.order_id
JOIN products p ON p.id=oi.product_id
GROUP BY customer_id HAVING COUNT(DISTINCT p.category_id) = (SELECT COUNT(*) FROM categories);

-- 96. Products with quantity purchased <5 overall
SELECT product_id FROM order_items GROUP BY product_id HAVING SUM(quantity) < 5;

-- 97. Orders having different product prices
SELECT order_id FROM order_items GROUP BY order_id HAVING COUNT(DISTINCT price) > 1;

-- 98. Total revenue by Pune customers
SELECT SUM(o.amount) FROM orders o
JOIN customers c ON o.customer_id=c.id WHERE c.city='Pune';

-- 99. Employees whose age is same as department avg age
SELECT full_name FROM employees e
WHERE age = (SELECT ROUND(AVG(age),0) FROM employees WHERE department_id=e.department_id);

-- 100. Customers who ordered both cheapest and costliest product
SELECT customer_id FROM orders o
JOIN order_items oi ON o.id=oi.order_id
WHERE oi.product_id IN (
  (SELECT id FROM products ORDER BY price LIMIT 1),
  (SELECT id FROM products ORDER BY price DESC LIMIT 1)
)
GROUP BY customer_id HAVING COUNT(DISTINCT oi.product_id)=2;
