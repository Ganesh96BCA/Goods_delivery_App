-- Reconstructed schema for local demonstration, not an original backup.
CREATE TABLE IF NOT EXISTS users (
 id INT AUTO_INCREMENT PRIMARY KEY,
 email VARCHAR(254) NOT NULL UNIQUE,
 first_name VARCHAR(100) NOT NULL DEFAULT '',
 last_name VARCHAR(100) NOT NULL DEFAULT '',
 password VARCHAR(255) NOT NULL,
 phone VARCHAR(40) NOT NULL,
 role ENUM('Customer','Scheduler','Driver') NOT NULL,
 truck_number VARCHAR(50),
 truck_capacity DECIMAL(10,2)
);
CREATE TABLE IF NOT EXISTS products (
 id INT AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(100) NOT NULL,
 category VARCHAR(100) NOT NULL,
 image_path VARCHAR(255) NOT NULL,
 unit VARCHAR(30) NOT NULL
);
CREATE TABLE IF NOT EXISTS orders (
 order_id INT AUTO_INCREMENT PRIMARY KEY,
 order_number VARCHAR(64) NOT NULL UNIQUE,
 customer_email VARCHAR(254) NOT NULL,
 delivery_date DATE NOT NULL,
 delivery_address VARCHAR(500) NOT NULL,
 status VARCHAR(30) NOT NULL DEFAULT 'PENDING',
 driver_email VARCHAR(254),
 priority INT,
 FOREIGN KEY (customer_email) REFERENCES users(email),
 FOREIGN KEY (driver_email) REFERENCES users(email),
 INDEX (delivery_date, driver_email)
);
CREATE TABLE IF NOT EXISTS order_items (
 item_id INT AUTO_INCREMENT PRIMARY KEY,
 order_id INT NOT NULL,
 product_id INT NOT NULL,
 quantity INT NOT NULL CHECK (quantity > 0),
 FOREIGN KEY (order_id) REFERENCES orders(order_id),
 FOREIGN KEY (product_id) REFERENCES products(id)
);
