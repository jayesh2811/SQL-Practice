SET FOREIGN_KEY_CHECKS = 0;

-- DROP tables if they exist (clean slate)
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS shipping;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_project;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS attendance;
DROP TABLE IF EXISTS salary_grade;
DROP TABLE IF EXISTS transactions;
DROP TABLE IF EXISTS monthly_sales;
DROP TABLE IF EXISTS daily_sales;
DROP TABLE IF EXISTS movies;
DROP TABLE IF EXISTS directors;
DROP TABLE IF EXISTS reviews;

SET FOREIGN_KEY_CHECKS = 1;

-- Departments
CREATE TABLE departments (
  id INT PRIMARY KEY AUTO_INCREMENT,
  department_name VARCHAR(100) NOT NULL
);

-- Employees
CREATE TABLE employees (
  id INT PRIMARY KEY AUTO_INCREMENT,
  first_name VARCHAR(50),
  last_name VARCHAR(50),
  full_name VARCHAR(120),
  email VARCHAR(120) UNIQUE,
  department_id INT,
  manager_id INT NULL,
  salary DECIMAL(10,2),
  phone VARCHAR(15),
  join_date DATE,
  age INT,
  city VARCHAR(100),
  CONSTRAINT fk_emp_dept FOREIGN KEY(department_id) REFERENCES departments(id) ON DELETE SET NULL,
  CONSTRAINT fk_emp_manager FOREIGN KEY(manager_id) REFERENCES employees(id) ON DELETE SET NULL
);

-- Salary grade
CREATE TABLE salary_grade (
  id INT PRIMARY KEY AUTO_INCREMENT,
  grade VARCHAR(10),
  min_salary DECIMAL(10,2),
  max_salary DECIMAL(10,2)
);

-- Projects
CREATE TABLE projects (
  id INT PRIMARY KEY AUTO_INCREMENT,
  project_name VARCHAR(150),
  start_date DATE,
  end_date DATE
);

-- Many-to-many employee_project
CREATE TABLE employee_project (
  id INT PRIMARY KEY AUTO_INCREMENT,
  emp_id INT,
  project_id INT,
  assigned_on DATE,
  FOREIGN KEY (emp_id) REFERENCES employees(id) ON DELETE CASCADE,
  FOREIGN KEY (project_id) REFERENCES projects(id) ON DELETE CASCADE
);

-- Attendance
CREATE TABLE attendance (
  id INT PRIMARY KEY AUTO_INCREMENT,
  emp_id INT,
  month_year VARCHAR(10),
  present_days INT,
  total_days INT,
  FOREIGN KEY (emp_id) REFERENCES employees(id) ON DELETE CASCADE
);

-- Suppliers
CREATE TABLE suppliers (
  id INT PRIMARY KEY AUTO_INCREMENT,
  supplier_name VARCHAR(150),
  city VARCHAR(100)
);

-- Categories
CREATE TABLE categories (
  id INT PRIMARY KEY AUTO_INCREMENT,
  category_name VARCHAR(100)
);

-- Products
CREATE TABLE products (
  id INT PRIMARY KEY AUTO_INCREMENT,
  product_name VARCHAR(150),
  category_id INT,
  supplier_id INT,
  price DECIMAL(10,2),
  stock INT,
  FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE SET NULL,
  FOREIGN KEY (supplier_id) REFERENCES suppliers(id) ON DELETE SET NULL
);

-- Customers
CREATE TABLE customers (
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(120),
  email VARCHAR(150),
  phone VARCHAR(15),
  city VARCHAR(100),
  created_at DATE
);

-- Orders
CREATE TABLE orders (
  id INT PRIMARY KEY AUTO_INCREMENT,
  customer_id INT,
  order_date DATE,
  amount DECIMAL(10,2),
  status VARCHAR(50),
  payment_mode VARCHAR(50),
  FOREIGN KEY (customer_id) REFERENCES customers(id) ON DELETE SET NULL
);

-- Order items
CREATE TABLE order_items (
  id INT PRIMARY KEY AUTO_INCREMENT,
  order_id INT,
  product_id INT,
  quantity INT,
  price DECIMAL(10,2),
  FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
  FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE SET NULL
);

-- Payments
CREATE TABLE payments (
  id INT PRIMARY KEY AUTO_INCREMENT,
  order_id INT,
  mode VARCHAR(50),
  amount DECIMAL(10,2),
  paid_on DATE,
  FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE
);

-- Shipping
CREATE TABLE shipping (
  id INT PRIMARY KEY AUTO_INCREMENT,
  order_id INT,
  status VARCHAR(50),
  check_in DATE,
  FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE
);

-- Transactions (bank-like)
CREATE TABLE transactions (
  txn_id INT PRIMARY KEY AUTO_INCREMENT,
  account_no VARCHAR(30),
  amount DECIMAL(10,2),
  txn_date DATE,
  description VARCHAR(255)
);

-- Sales summary tables for window/agg examples
CREATE TABLE monthly_sales (
  id INT PRIMARY KEY AUTO_INCREMENT,
  month DATE,
  sales DECIMAL(12,2)
);

CREATE TABLE daily_sales (
  id INT PRIMARY KEY AUTO_INCREMENT,
  date DATE,
  amount DECIMAL(12,2)
);

-- Movies / reviews small sample
CREATE TABLE directors (
  id INT PRIMARY KEY AUTO_INCREMENT,
  director_name VARCHAR(150)
);
CREATE TABLE movies (
  id INT PRIMARY KEY AUTO_INCREMENT,
  movie_name VARCHAR(150),
  director_id INT,
  release_year INT,
  FOREIGN KEY (director_id) REFERENCES directors(id) ON DELETE SET NULL
);
CREATE TABLE reviews (
  id INT PRIMARY KEY AUTO_INCREMENT,
  movie_id INT,
  customer_id INT,
  rating INT,
  review_text TEXT,
  FOREIGN KEY (movie_id) REFERENCES movies(id) ON DELETE CASCADE,
  FOREIGN KEY (customer_id) REFERENCES customers(id) ON DELETE SET NULL
);

-- -------------------------------
-- INSERT SAMPLE DATA (Maharashtrian / Indian style names)
-- -------------------------------

-- Departments
INSERT INTO departments (department_name) VALUES
('Engineering'),
('HR'),
('Sales'),
('Finance'),
('Product');

-- Salary grades
INSERT INTO salary_grade (grade, min_salary, max_salary) VALUES
('A', 50000, 150000),
('B', 30000, 49999),
('C', 15000, 29999);

-- Suppliers
INSERT INTO suppliers (supplier_name, city) VALUES
('Shivam Electronics', 'Pune'),
('Maratha Traders', 'Kolhapur'),
('Deccan Supplies', 'Nagpur'),
('Konkan Foods', 'Ratnagiri');

-- Categories
INSERT INTO categories (category_name) VALUES
('Electronics'),
('Groceries'),
('Clothing'),
('Stationery');

-- Products
INSERT INTO products (product_name, category_id, supplier_id, price, stock) VALUES
('Laptop Pro 14', 1, 1, 65000.00, 10),
('Smartphone X', 1, 1, 25000.00, 25),
('Organic Mango Pack', 2, 4, 450.00, 150),
('Kurta Men', 3, 2, 899.00, 40),
('Notebook A4', 4, 3, 50.00, 500),
('Wireless Mouse', 1, 1, 799.00, 80),
('Pen Gel', 4, 3, 20.00, 1000),
('Tea Assam 1kg', 2, 4, 250.00, 200);

-- Customers (Maharashtrian names & Indian cities)
INSERT INTO customers (name, email, phone, city, created_at) VALUES
('Jayesh Patil', 'patiljayesh95666@gmail.com', '9665492118', 'Pune', '2024-08-10'),
('Vikram Deshpande', 'vikram.desp@example.com', '9123456780', 'Pune', '2023-11-02'),
('Priya Kulkarni', 'priya.kulkarni@example.com', '9012345678', 'Mumbai', '2022-05-15'),
('Rahul Kadam', 'rahul.kadam@example.com', '9876543210', 'Nashik', '2024-01-20'),
('Sneha More', 'sneha.more@example.com', '9123001234', 'Satara', '2023-07-07'),
('Aarav Shinde', 'aarav.shinde@example.com', '7000000001', 'Kolhapur', '2024-03-03'),
('Anjali Joshi', 'anjali.joshi@example.com', '7000000002', 'Mumbai', '2021-12-12'),
('Kiran Bhosale', 'kiran.bhosale@example.com', '7000000003', 'Nagpur', '2022-09-09');

-- Employees (Maharashtrian names)
INSERT INTO employees (first_name, last_name, full_name, email, department_id, manager_id, salary, phone, join_date, age, city) VALUES
('Jayesh', 'Patil', 'Jayesh Patil', 'jayesh.patil@company.com', 1, NULL, 95000.00, '9665492118', '2022-06-01', 24, 'Pune'),
('Vikram', 'Deshpande', 'Vikram Deshpande', 'vikram.d@company.com', 1, 1, 120000.00, '9123456780', '2021-03-15', 30, 'Pune'),
('Priya', 'Kulkarni', 'Priya Kulkarni', 'priya.k@company.com', 2, 1, 60000.00, '9012345678', '2023-01-10', 23, 'Mumbai'),
('Rahul', 'Kadam', 'Rahul Kadam', 'rahul.k@company.com', 3, 1, 55000.00, '9876543210', '2022-11-05', 26, 'Nashik'),
('Sneha', 'More', 'Sneha More', 'sneha.more@company.com', 4, 1, 48000.00, '9123001234', '2020-07-20', 28, 'Satara'),
('Aarav', 'Shinde', 'Aarav Shinde', 'aarav.s@company.com', 1, 2, 40000.00, '7000000001', '2024-02-01', 22, 'Kolhapur'),
('Anjali', 'Joshi', 'Anjali Joshi', 'anjali.j@company.com', 5, 1, 65000.00, '7000000002', '2021-09-25', 27, 'Mumbai'),
('Kiran', 'Bhosale', 'Kiran Bhosale', 'kiran.b@company.com', 1, 2, 72000.00, '7000000003', '2019-05-10', 32, 'Nagpur'),
('Meera', 'Wagh', 'Meera Wagh', 'meera.w@company.com', 2, 3, 32000.00, '7000000004', '2020-10-10', 26, 'Pune'),
('Sunil', 'Pawar', 'Sunil Pawar', 'sunil.p@company.com', 3, 4, 29000.00, '7000000005', '2022-04-01', 29, 'Pune'),
('Deepa', 'Sawant', 'Deepa Sawant', 'deepa.s@company.com', 4, 5, 27000.00, '7000000006', '2023-06-18', 25, 'Satara'),
('Manish', 'Jadhav', 'Manish Jadhav', 'manish.j@company.com', 1, 2, 135000.00, '7000000007', '2018-01-02', 35, 'Pune');

-- Projects
INSERT INTO projects (project_name, start_date, end_date) VALUES
('ERPNext SaaS', '2024-01-01', '2025-12-31'),
('LMS Platform', '2023-07-01', '2024-12-31'),
('E-commerce Backend', '2022-05-01', '2023-12-31'),
('Mobile App Revamp', '2024-03-01', '2024-11-30');

-- Employee_Project mapping
INSERT INTO employee_project (emp_id, project_id, assigned_on) VALUES
(1, 1, '2024-01-10'),
(2, 1, '2024-01-05'),
(6, 2, '2023-07-15'),
(8, 3, '2022-05-02'),
(7, 2, '2023-08-01'),
(12, 1, '2019-02-20');

-- Attendance (monthly)
INSERT INTO attendance (emp_id, month_year, present_days, total_days) VALUES
(1, '2024-01', 22, 26),
(2, '2024-01', 24, 26),
(3, '2024-01', 20, 26),
(4, '2024-01', 21, 26),
(5, '2024-01', 25, 26),
(6, '2024-01', 18, 26),
(7, '2024-01', 23, 26),
(8, '2024-01', 26, 26),
(9, '2024-01', 22, 26),
(10, '2024-01', 19, 26),
(11, '2024-01', 24, 26),
(12, '2024-01', 26, 26);

-- Customers (more later orders refer to these IDs)
-- (already inserted above ids 1..8)

-- Orders
INSERT INTO orders (customer_id, order_date, amount, status, payment_mode) VALUES
(1, '2024-08-20', 65000.00, 'Delivered', 'Card'),
(2, '2024-07-15', 5000.00, 'Delivered', 'UPI'),
(3, '2024-06-10', 1349.00, 'Delivered', 'Card'),
(1, '2024-09-02', 25000.00, 'Pending', 'COD'),
(4, '2024-05-18', 999.00, 'Delivered', 'Card'),
(5, '2024-04-22', 1800.00, 'Delivered', 'UPI'),
(6, '2024-03-25', 250.00, 'Delivered', 'UPI'),
(7, '2024-02-14', 450.00, 'Delivered', 'Card'),
(8, '2024-01-11', 1200.00, 'Cancelled', 'Card'),
(2, '2024-10-03', 799.00, 'Pending', 'Card');

-- Order Items (link to products)
INSERT INTO order_items (order_id, product_id, quantity, price) VALUES
(1, 1, 1, 65000.00),   -- Laptop
(2, 5, 10, 50.00),     -- Notebooks
(3, 4, 1, 899.00),     -- Kurta
(4, 2, 1, 25000.00),   -- Smartphone
(5, 6, 1, 799.00),     -- Mouse
(6, 8, 2, 250.00),     -- Tea
(7, 3, 1, 450.00),     -- Mango pack
(8, 3, 2, 450.00),
(9, 5, 5, 50.00),
(10, 6, 1, 799.00),
(2, 7, 20, 20.00),     -- pens
(4, 5, 2, 50.00),
(1, 6, 1, 799.00),
(5, 2, 1, 25000.00),
(6, 7, 50, 20.00);

-- Payments
INSERT INTO payments (order_id, mode, amount, paid_on) VALUES
(1, 'Card', 65000.00, '2024-08-20'),
(2, 'UPI', 5000.00, '2024-07-15'),
(3, 'Card', 1349.00, '2024-06-10'),
(5, 'Card', 999.00, '2024-05-18'),
(6, 'UPI', 1800.00, '2024-04-22'),
(7, 'UPI', 250.00, '2024-03-25'),
(8, 'Card', 450.00, '2024-02-14');

-- Shipping (some pending)
INSERT INTO shipping (order_id, status, check_in) VALUES
(1, 'Delivered', '2024-08-22'),
(2, 'Delivered', '2024-07-16'),
(3, 'Delivered', '2024-06-12'),
(4, 'Pending', NULL),
(5, 'Delivered', '2024-05-19'),
(9, 'Cancelled', NULL);

-- Transactions
INSERT INTO transactions (account_no, amount, txn_date, description) VALUES
('ACC1001', 50000.00, '2024-01-05', 'Salary credit'),
('ACC1001', -15000.00, '2024-01-20', 'Rent payment'),
('ACC2002', 2500.00, '2024-02-10', 'Refund'),
('ACC3003', 1000.00, '2024-03-03', 'Topup'),
('ACC1001', -2000.00, '2024-04-01', 'Grocery'),
('ACC2002', 65000.00, '2024-08-20', 'Laptop purchase'),
('ACC4004', -799.00, '2024-10-03', 'Mouse purchase');

-- Monthly sales (for window function)
INSERT INTO monthly_sales (month, sales) VALUES
('2024-01-01', 120000.00),
('2024-02-01', 95000.00),
('2024-03-01', 110000.00),
('2024-04-01', 98000.00),
('2024-05-01', 130000.00),
('2024-06-01', 140000.00),
('2024-07-01', 150000.00),
('2024-08-01', 160000.00),
('2024-09-01', 135000.00),
('2024-10-01', 125000.00),
('2024-11-01', 145000.00),
('2024-12-01', 155000.00);

-- Daily sales (small set)
INSERT INTO daily_sales (date, amount) VALUES
('2024-08-20', 65000.00),
('2024-08-21', 4000.00),
('2024-08-22', 7800.00),
('2024-08-23', 12000.00),
('2024-08-24', 5000.00),
('2024-08-25', 9200.00),
('2024-08-26', 3000.00),
('2024-08-27', 7000.00),
('2024-08-28', 11000.00),
('2024-08-29', 4500.00);

-- Directors & Movies & Reviews (small)
INSERT INTO directors (director_name) VALUES
('Nagraj Manjule'),
('Amol Gole'),
('Rohit Shetty');

INSERT INTO movies (movie_name, director_id, release_year) VALUES
('Sahyadri Nights', 1, 2022),
('Pune Diaries', 2, 2021),
('City Run', 3, 2020);

INSERT INTO reviews (movie_id, customer_id, rating, review_text) VALUES
(1, 1, 5, 'Amazing story and direction'),
(1, 2, 4, 'Great visuals'),
(2, 3, 4, 'Good pacing'),
(3, 4, 3, 'Entertaining but predictable');

-- Quick indexes to speed queries
CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_orders_date ON orders(order_date);
CREATE INDEX idx_orderitems_order ON order_items(order_id);
CREATE INDEX idx_products_cat ON products(category_id);
