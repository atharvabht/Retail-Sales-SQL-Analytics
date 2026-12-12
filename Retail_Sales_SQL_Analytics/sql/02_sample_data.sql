-- Sample dataset. Run after 01_schema.sql.
USE retail_sales_analytics;

INSERT INTO customers (first_name,last_name,email,city,state,signup_date) VALUES
('Aarav','Shah','aarav.shah@example.com','Pune','Maharashtra','2024-01-10'),
('Diya','Patel','diya.patel@example.com','Ahmedabad','Gujarat','2024-02-14'),
('Kabir','Mehta','kabir.mehta@example.com','Mumbai','Maharashtra','2024-03-02'),
('Anaya','Desai','anaya.desai@example.com','Vadodara','Gujarat','2024-04-18'),
('Ishaan','Joshi','ishaan.joshi@example.com','Indore','Madhya Pradesh','2024-05-21'),
('Mira','Kulkarni','mira.k@example.com','Pune','Maharashtra','2024-06-09'),
('Reyansh','Rao','reyansh.rao@example.com','Hyderabad','Telangana','2024-07-12'),
('Sara','Khan','sara.khan@example.com','Mumbai','Maharashtra','2024-08-30'),
('Vivaan','Nair','vivaan.nair@example.com','Chennai','Tamil Nadu','2024-09-15'),
('Myra','Singh','myra.singh@example.com','Delhi','Delhi','2024-10-05');

INSERT INTO products (product_name,category,unit_price,stock_quantity) VALUES
('Wireless Mouse','Electronics',799.00,120),
('Mechanical Keyboard','Electronics',2499.00,60),
('USB-C Hub','Electronics',1799.00,45),
('Notebook Set','Stationery',299.00,200),
('Desk Lamp','Home',1199.00,75),
('Water Bottle','Home',499.00,150),
('Running Shoes','Fashion',2999.00,40),
('Backpack','Fashion',1599.00,55),
('Pen Pack','Stationery',149.00,300),
('Monitor Stand','Home',999.00,35);

INSERT INTO orders (customer_id,order_date,order_status) VALUES
(1,'2025-01-05','Delivered'),(2,'2025-01-12','Delivered'),
(3,'2025-01-20','Shipped'),(1,'2025-02-02','Delivered'),
(4,'2025-02-11','Cancelled'),(5,'2025-02-19','Delivered'),
(6,'2025-03-03','Delivered'),(2,'2025-03-14','Delivered'),
(7,'2025-03-21','Pending'),(8,'2025-04-04','Delivered'),
(9,'2025-04-16','Delivered'),(3,'2025-04-25','Delivered'),
(10,'2025-05-06','Shipped'),(4,'2025-05-17','Delivered'),
(5,'2025-05-28','Delivered'),(1,'2025-06-09','Delivered'),
(6,'2025-06-18','Cancelled'),(7,'2025-06-25','Delivered');

INSERT INTO order_items (order_id,product_id,quantity,unit_price) VALUES
(1,1,2,799),(1,4,3,299),(2,2,1,2499),(2,9,2,149),
(3,3,1,1799),(3,6,2,499),(4,7,1,2999),(4,8,1,1599),
(5,5,1,1199),(6,4,5,299),(6,9,3,149),(7,1,1,799),
(7,10,1,999),(8,2,1,2499),(8,5,1,1199),(9,3,1,1799),
(10,7,1,2999),(10,6,2,499),(11,8,1,1599),(11,4,4,299),
(12,1,1,799),(12,2,1,2499),(13,10,2,999),(14,5,2,1199),
(14,9,5,149),(15,7,1,2999),(15,6,1,499),(16,3,1,1799),
(16,4,2,299),(17,8,1,1599),(18,2,1,2499),(18,1,1,799);

INSERT INTO payments (order_id,payment_date,amount,payment_method,payment_status) VALUES
(1,'2025-01-05',2495,'UPI','Paid'),(2,'2025-01-12',2797,'Card','Paid'),
(3,'2025-01-20',2797,'UPI','Pending'),(4,'2025-02-02',4598,'Card','Paid'),
(5,'2025-02-11',1199,'UPI','Refunded'),(6,'2025-02-19',1942,'Cash','Paid'),
(7,'2025-03-03',1798,'UPI','Paid'),(8,'2025-03-14',3698,'Card','Paid'),
(9,'2025-03-21',1799,'Net Banking','Pending'),(10,'2025-04-04',3997,'UPI','Paid'),
(11,'2025-04-16',2795,'Card','Paid'),(12,'2025-04-25',3298,'UPI','Paid'),
(13,'2025-05-06',1998,'Card','Pending'),(14,'2025-05-17',3143,'UPI','Paid'),
(15,'2025-05-28',3498,'Card','Paid'),(16,'2025-06-09',2397,'UPI','Paid'),
(17,'2025-06-18',1599,'UPI','Refunded'),(18,'2025-06-25',3298,'Net Banking','Paid');
