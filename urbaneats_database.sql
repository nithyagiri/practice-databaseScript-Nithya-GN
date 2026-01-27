START TRANSACTION;
DROP TABLE IF EXISTS order_items, orders, location, menu_items, location_menu, customer;
-- ============================================================-- CREATE TABLES-- ============================================================
-- 1. Restaurant locations
CREATE TABLE location (
location_id INT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(100) NOT NULL,
address VARCHAR(255) NOT NULL);
-- 2. Menu items (global list)
CREATE TABLE menu_items (
item_id INT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(100) NOT NULL,
category VARCHAR(50),
base_price DECIMAL(10,2) NOT NULL);
-- 3. Location-specific menu availability
CREATE TABLE location_menu (
location_id INT NOT NULL,
item_id INT NOT NULL,
price_override DECIMAL(10,2),
PRIMARY KEY (location_id, item_id),
FOREIGN KEY (location_id) REFERENCES location(location_id),
FOREIGN KEY (item_id) REFERENCES menu_items(item_id));
 -- 4. Customers (loyalty program)
CREATE TABLE customer (
customer_id INT AUTO_INCREMENT PRIMARY KEY,
name VARCHAR(100) NOT NULL,
email VARCHAR(150) UNIQUE NOT NULL,
loyalty_points INT DEFAULT 0);
 -- 5. Orders placed at any location
CREATE TABLE orders (
order_id INT AUTO_INCREMENT PRIMARY KEY,
customer_id INT NOT NULL,
location_id INT NOT NULL,
order_timestamp DATETIME NOT NULL,
FOREIGN KEY (customer_id) REFERENCES customer(customer_id),
FOREIGN KEY (location_id) REFERENCES location(location_id));
 -- 6. Items inside each order
CREATE TABLE order_items (
order_item_id INT AUTO_INCREMENT PRIMARY KEY,
order_id INT NOT NULL,
item_id INT NOT NULL,
quantity INT NOT NULL,
price_at_purchase DECIMAL(10,2) NOT NULL,
FOREIGN KEY (order_id) REFERENCES orders(order_id),
FOREIGN KEY (item_id) REFERENCES menu_items(item_id));
 -- INSERT SAMPLE DATA-- Locations
INSERT INTO location (name, address)VALUES('Urban Eats Downtown', '123 Main St'),('Urban Eats Midtown', '456 Central Ave'),('Urban Eats Riverside', '789 River Rd');
 -- Menu items
INSERT INTO menu_items (name, category, base_price)VALUES('Classic Burger', 'Entree', 9.99),('Veggie Wrap', 'Entree', 8.49),('Iced Coffee', 'Drink', 3.49),('Chocolate Cake', 'Dessert', 4.99);
 -- Location menu availability
INSERT INTO location_menu (location_id, item_id, price_override)VALUES(1, 1, NULL),(1, 2, NULL),(1, 3, 3.29),(2, 1, 10.49),(2, 3, NULL),(3, 2, 8.99),(3, 4, NULL);
 -- Customers
INSERT INTO customer (name, email, loyalty_points)VALUES('Bruno Silva', 'bruno@example.com', 120),('Maria Santos', 'maria@example.com', 45);
 -- Orders
INSERT INTO orders (customer_id, location_id, order_timestamp)VALUES(1, 1, '2025-01-15 12:30:00'),(2, 3, '2025-01-15 14:10:00');
 -- Order items
INSERT INTO order_items (order_id, item_id, quantity, price_at_purchase)VALUES(1, 1, 1, 9.99),(1, 3, 1, 3.29),(2, 2, 1, 8.99),(2, 4, 1, 4.99);
-- COMMIT TRANSACTION
COMMIT;