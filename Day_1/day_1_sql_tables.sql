CREATE TABLE customers (customer_id INT PRIMARY KEY, name TEXT NOT NULL, signup_date DATE NOT NULL, region TEXT, segment TEXT NOT NULL);
CREATE TABLE products (product_id INT PRIMARY KEY, product_name TEXT NOT NULL, category TEXT NOT NULL, unit_cost NUMERIC(8,2) NOT NULL);
CREATE TABLE orders (order_id INT PRIMARY KEY, customer_id INT NOT NULL REFERENCES customers(customer_id), order_date DATE NOT NULL, status TEXT NOT NULL, channel TEXT NOT NULL);
CREATE TABLE order_items (order_item_id INT PRIMARY KEY, order_id INT NOT NULL REFERENCES orders(order_id), product_id INT NOT NULL REFERENCES products(product_id), quantity INT NOT NULL, unit_price NUMERIC(8,2) NOT NULL);

INSERT INTO customers VALUES
(1,'Ava','2025-11-03','West','consumer'),(2,'Ben','2025-12-10','East','consumer'),
(3,'Cara','2026-01-04','West','business'),(4,'Dev','2026-01-15',NULL,'consumer'),
(5,'Eli','2026-01-20','East','business'),(6,'Fay','2026-02-02','South','consumer'),
(7,'Gus','2026-02-14','West','consumer'),(8,'Hana','2026-02-20','East','business'),
(9,'Ivan','2026-03-01','South','consumer'),(10,'Jo','2026-03-12','West','consumer');
INSERT INTO products VALUES
(1,'Laptop Stand','Accessories',18.00),(2,'USB-C Hub','Accessories',14.00),
(3,'Mechanical Keyboard','Accessories',45.00),(4,'Desk Lamp','Home Office',12.00),
(5,'Notebook Pack','Stationery',4.00),(6,'Gel Pens','Stationery',2.50),
(7,'Monitor','Electronics',120.00),(8,'Webcam','Electronics',35.00);
INSERT INTO orders VALUES
(1001,1,'2026-01-06','completed','web'),(1002,2,'2026-01-12','completed','web'),
(1003,1,'2026-01-28','completed','app'),(1004,3,'2026-02-03','completed','web'),
(1005,4,'2026-02-05','cancelled','app'),(1006,2,'2026-02-14','completed','app'),
(1007,5,'2026-02-20','completed','web'),(1008,1,'2026-02-27','completed','web'),
(1009,6,'2026-03-02','completed','app'),(1010,3,'2026-03-09','returned','web'),
(1011,7,'2026-03-15','completed','app'),(1012,5,'2026-03-18','completed','web'),
(1013,8,'2026-03-22','completed','app'),(1014,2,'2026-03-25','cancelled','web'),
(1015,6,'2026-03-30','completed','app'),(1016,1,'2026-04-02','completed','web');
INSERT INTO order_items VALUES
(1,1001,1,1,35.00),(2,1001,5,3,8.00),(3,1002,2,1,30.00),
(4,1003,7,1,220.00),(5,1003,8,1,70.00),(6,1004,3,1,89.00),(7,1004,4,2,25.00),
(8,1005,2,2,30.00),(9,1006,6,5,5.00),(10,1006,5,2,8.00),(11,1007,7,2,220.00),
(12,1008,1,2,35.00),(13,1008,3,1,89.00),(14,1009,4,1,25.00),(15,1009,6,4,5.00),
(16,1010,8,1,70.00),(17,1011,2,1,30.00),(18,1011,1,1,35.00),(19,1011,5,1,8.00),
(20,1012,3,1,89.00),(21,1013,7,1,220.00),(22,1014,4,1,25.00),(23,1015,2,3,30.00),
(24,1016,8,2,70.00),(25,1016,6,2,5.00);