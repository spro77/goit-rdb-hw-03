-- ============================================================
-- Домашнє завдання 3. DQL команди
-- ============================================================

-- Створення бази даних та таблиць
-- ============================================================

CREATE DATABASE IF NOT EXISTS hw3;
USE hw3;

-- Таблиця categories
CREATE TABLE IF NOT EXISTS categories (
    id INT PRIMARY KEY,
    name VARCHAR(255),
    description VARCHAR(255)
);

-- Таблиця customers
CREATE TABLE IF NOT EXISTS customers (
    id INT PRIMARY KEY,
    name VARCHAR(255),
    contact VARCHAR(255),
    address VARCHAR(255),
    city VARCHAR(255),
    postal_code VARCHAR(255),
    country VARCHAR(255)
);

-- Таблиця employees
CREATE TABLE IF NOT EXISTS employees (
    employee_id INT PRIMARY KEY,
    last_name VARCHAR(255),
    first_name VARCHAR(255),
    birthdate DATE,
    photo VARCHAR(255),
    notes TEXT
);

-- Таблиця suppliers
CREATE TABLE IF NOT EXISTS suppliers (
    id INT PRIMARY KEY,
    name VARCHAR(255),
    contact VARCHAR(255),
    address VARCHAR(255),
    city VARCHAR(255),
    postal_code VARCHAR(255),
    country VARCHAR(255),
    phone VARCHAR(255)
);

-- Таблиця shippers
CREATE TABLE IF NOT EXISTS shippers (
    id INT PRIMARY KEY,
    name VARCHAR(255),
    phone VARCHAR(255)
);

-- Таблиця products
CREATE TABLE IF NOT EXISTS products (
    id INT PRIMARY KEY,
    name VARCHAR(255),
    supplier_id INT,
    category_id INT,
    unit VARCHAR(255),
    price DECIMAL(10,2)
);

-- Таблиця orders
CREATE TABLE IF NOT EXISTS orders (
    id INT PRIMARY KEY,
    customer_id INT,
    employee_id INT,
    date DATE,
    shipper_id INT
);

-- Таблиця order_details
CREATE TABLE IF NOT EXISTS order_details (
    id INT PRIMARY KEY,
    order_id INT,
    product_id INT,
    quantity INT
);

-- ============================================================
-- Імпорт даних з CSV файлів
-- ============================================================

-- Імпорт categories
LOAD DATA LOCAL INFILE '/Users/sergiiprostov/Sites/GoIt/goit-rdb-hw-03/csv_dataset/categories.csv'
INTO TABLE categories
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Імпорт customers
LOAD DATA LOCAL INFILE '/Users/sergiiprostov/Sites/GoIt/goit-rdb-hw-03/csv_dataset/customers.csv'
INTO TABLE customers
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Імпорт employees
LOAD DATA LOCAL INFILE '/Users/sergiiprostov/Sites/GoIt/goit-rdb-hw-03/csv_dataset/employees.csv'
INTO TABLE employees
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Імпорт suppliers
LOAD DATA LOCAL INFILE '/Users/sergiiprostov/Sites/GoIt/goit-rdb-hw-03/csv_dataset/suppliers.csv'
INTO TABLE suppliers
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Імпорт shippers
LOAD DATA LOCAL INFILE '/Users/sergiiprostov/Sites/GoIt/goit-rdb-hw-03/csv_dataset/shippers.csv'
INTO TABLE shippers
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Імпорт products
LOAD DATA LOCAL INFILE '/Users/sergiiprostov/Sites/GoIt/goit-rdb-hw-03/csv_dataset/products.csv'
INTO TABLE products
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Імпорт orders
LOAD DATA LOCAL INFILE '/Users/sergiiprostov/Sites/GoIt/goit-rdb-hw-03/csv_dataset/orders.csv'
INTO TABLE orders
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- Імпорт order_details
LOAD DATA LOCAL INFILE '/Users/sergiiprostov/Sites/GoIt/goit-rdb-hw-03/csv_dataset/order_details.csv'
INTO TABLE order_details
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

-- ============================================================
-- Завдання
-- ============================================================

-- 1.1 Вибрати всі стовпчики з таблиці products
SELECT * FROM products;

-- 1.2 Вибрати тільки стовпчики name, phone з таблиці shippers
SELECT name, phone FROM shippers;

-- 2. Знайти середнє, максимальне та мінімальне значення стовпчика price таблиці products
SELECT
    AVG(price) AS avg_price,
    MAX(price) AS max_price,
    MIN(price) AS min_price
FROM products;

-- 3. Обрати унікальні значення колонок category_id та price таблиці products,
--    впорядкувати за спаданням price, вивести тільки 10 рядків
SELECT DISTINCT category_id, price
FROM products
ORDER BY price DESC
LIMIT 10;

-- 4. Знайти кількість продуктів, які знаходяться в цінових межах від 20 до 100
SELECT COUNT(*) AS products_count
FROM products
WHERE price BETWEEN 20 AND 100;

-- 5. Знайти кількість продуктів та середню ціну у кожного постачальника (supplier_id)
SELECT
    supplier_id,
    COUNT(*) AS products_count,
    AVG(price) AS avg_price
FROM products
GROUP BY supplier_id;
