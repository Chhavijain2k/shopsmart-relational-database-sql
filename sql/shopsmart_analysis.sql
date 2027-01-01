-- Part A: Create Tables


-- Create customers table

CREATE TABLE Customers (
	customer_id		TEXT,
	first_name		TEXT,
	last_name		TEXT,
	email			TEXT,
	contact_number	varchar(12),
	city			TEXT,
PRIMARY KEY(customer_id));


-- Create Category Table

CREATE TABLE Categories (
    category_id INT PRIMARY KEY,
    category_name VARCHAR NOT NULL
);

--Create Products Table

CREATE TABLE Products(
product_id TEXT PRIMARY KEY,
product_name TEXT,
price REAL,
category_id INT,
FOREIGN KEY (category_id) REFERENCES Categories(category_id)
);

--Create table Order

CREATE TABLE Orders (
order_id INTEGER NOT NULL,
customer_id TEXT NOT NULL,
order_date date,
delivery_date date,
delivery_status VARCHAR,
turn_around_time INTEGER,
PRIMARY KEY (order_id),
FOREIGN KEY (customer_id) REFERENCES customers
);


-- Create Table Payments

CREATE TABLE Payments(
    payment_id TEXT PRIMARY KEY,
    order_id INTEGER,
    amount REAL NOT NULL,
    payment_method TEXT NOT NULL,
    FOREIGN KEY (order_id) REFERENCES ORDERS(order_id)
);

-- Create Table ORDER ITEMS

CREATE TABLE ORDER_ITEMS (
    order_item_id INTEGER PRIMARY KEY,
    order_id INTEGER NOT NULL,
    product_id TEXT NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0),

    FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    FOREIGN KEY (product_id) REFERENCES Products(product_id)
);


--Part B: INSERT Data 


--Insert into Customer TABLE

INSERT INTO customers (customer_id, first_name, last_name, email, contact_number, city)
VALUES
	('C1001', 'James', 'Bond', 'james.bond007@mi6.co.uk', '+447700900007', 'New York'),
	('C1002', 'Kim', 'Kardashian', 'kim.k@skims.com', '+13105550199', 'Los Angeles'),
	('C1003', 'Bambang', 'Pamungkas', 'bepe20@garuda.id', '+6281219202020', 'Jakarta'),
    ('C1004', 'Kylian', 'Mbappé', 'k.mbappe@lesbleus.fr', '+33610987654', 'Paris'),
    ('C1005', 'Taylor', 'Swift', 'taylor.swift13@eras.com', '+16155550113', 'Nashville'),
    ('C1006', 'Slamet', 'Rahardjo', 'slamet.rahardjo@seni.id', '+628112740555', 'Yogyakarta'),
    ('C1007', 'Omar', 'Sy', 'omar.sy@lupin.fr', '+33645123890', 'Bordeaux'),
    ('C1008', 'Beyoncé', 'Knowles', 'queen.bey@parkwood.com', '+17135550144', 'Houston'),
    ('C1009', 'Cak', 'Lontong', 'cak.lontong@mikirlah.id', '+6281331009988', 'Surabaya'),
    ('C1010', 'Marion', 'Cotillard', 'marion.cotillard@cinema.fr', '+33678901234', 'Lyon'),
	('C1011', 'Keanu', 'Reeves', 'john.wick@continental.com', '+14155550188', 'San Francisco'),
    ('C1012', 'Mbah', 'Surip', 'tak.gendong@reggae.id', '+628155050123', 'Mojokerto'),
    ('C1013', 'Zinedine', 'Zidane', 'zizou10@marseille.fr', '+33622334455', 'Marseille'),
    ('C1014', 'Rihanna', 'Fenty', 'badgalriri@fenty.com', '+13055550177', 'Miami'),
   	('C1015', 'Soimah', 'Pancawati', 'soimah.pesinden@jogja.id', '+6281802741122', 'Bantul'),
   	('C1016', 'Léa', 'Seydoux', 'lea.seydoux@spectre.fr', '+33689012345', 'Nice'),
   	('C1017', 'Leonardo', 'DiCaprio', 'leo.dicaprio@inception.com', '+13125550166', 'Chicago'),
   	('C1018', 'Tukul', 'Arwana', 'kembali.kelaptop@empatmata.id', '+6281229008877', 'Semarang'),
    ('C1019', 'Angèle', 'Van Laeken', 'angele.vl@bruxelles.fr', '+33654321098', 'Toulouse'),
   	('C1020', 'Snoop', 'Dogg', 'snoop.dogg@deathrow.com', '+12065550192', 'Seattle');


-- Insert into Categories TABLE

INSERT INTO categories (category_id, category_name) VALUES
    (1, 'Electronics'),
    (2, 'Clothing'),
    (3, 'Home and Kitchen'),
    (4, 'Beauty and Personal Care'),
    (5, 'Sports and Fitness'),
    (6, 'Toys');

-- Insert into Products TABLE

INSERT INTO Products(product_id, product_name, price, category_id)
VALUES
	-- Electronics (1)
	('E001', 'Wireless Headphones', 49.99, 1),
	('E002', 'Bluetooth Speaker', 29.99, 1),
	('E003', 'Laptop Stand', 34.99, 1),
	('E004', 'Wireless Mouse', 19.99, 1),

	-- Clothing (2)
	('C001', 'Cotton T-Shirt', 14.99, 2),
	('C002', 'Denim Jeans', 39.99, 2),
	('C003', 'Hoodie', 34.99, 2),
	('C004', 'Summer Dress', 29.99, 2),

	-- Home and Kitchen (3)
	('H001', 'Coffee Maker', 59.99, 3),
	('H002', 'Non-Stick Frying Pan', 24.99, 3),
	('H003', 'Bed Sheets', 39.99, 3),
	('H004', 'Kitchen Knife Set', 44.99, 3),

	-- Beauty and Personal Care (4)
	('B001', 'Moisturizer', 15.99, 4),
	('B002', 'Shampoo', 8.99, 4),
	('B003', 'Sunscreen', 12.99, 4),
	('B004', 'Face Cleanser', 11.99, 4),

	-- Sports and Fitness (5)
	('S001', 'Yoga Mat', 19.99, 5),
	('S002', 'Dumbbell Set', 39.99, 5),
	('S003', 'Resistance Bands', 12.99, 5),
	('S004', 'Running Shoes', 69.99, 5),

	-- Toys (6)
	('T001', 'Building Blocks', 24.99, 6),
	('T002', 'Teddy Bear', 14.99, 6),
	('T003', 'Remote Control Car', 34.99, 6),
	('T004', 'Puzzle Set', 12.99, 6);

-- Insert into Orders TABLE

INSERT INTO orders
(order_id, customer_id, order_date, delivery_date,
 delivery_status, turn_around_time)
VALUES
	(1001, 'C1001', '2025-01-05', '2025-01-08', 'Delivered', 3),
	(1002, 'C1002', '2025-01-07', '2025-01-11', 'Delivered', 4),
	(1003, 'C1003', '2025-01-09', NULL, 'Pending', NULL),
	(1004, 'C1004', '2025-01-12', '2025-01-15', 'Delivered', 3),
	(1005, 'C1005', '2025-01-14', '2025-01-19', 'Delivered', 5),
	(1006, 'C1001', '2025-01-18', NULL, 'Pending', NULL),
	(1007, 'C1006', '2025-01-20', '2025-01-23', 'Delivered', 3),
	(1008, 'C1007', '2025-01-22', '2025-01-27', 'Delivered', 5),
	(1009, 'C1008', '2025-01-25', NULL, 'Pending', NULL),
	(1010, 'C1009', '2025-01-28', '2025-02-02', 'Delivered', 5),
	(1011, 'C1010', '2025-02-02', '2025-02-05', 'Delivered', 3),
	(1012, 'C1002', '2025-02-04', NULL, 'Pending', NULL),
	(1013, 'C1011', '2025-02-06', '2025-02-10', 'Delivered', 4),
	(1014, 'C1012', '2025-02-09', '2025-02-14', 'Delivered', 5),
	(1015, 'C1013', '2025-02-12', NULL, 'Pending', NULL),
	(1016, 'C1014', '2025-02-15', '2025-02-18', 'Delivered', 3),
	(1017, 'C1015', '2025-02-18', '2025-02-23', 'Delivered', 5),
	(1018, 'C1003', '2025-02-20', NULL, 'Pending', NULL),
	(1019, 'C1016', '2025-02-22', '2025-02-26', 'Delivered', 4),
	(1020, 'C1017', '2025-02-25', '2025-03-02', 'Delivered', 5),
	(1021, 'C1018', '2025-03-01', NULL, 'Pending', NULL),
	(1022, 'C1019', '2025-03-03', '2025-03-06', 'Delivered', 3),
	(1023, 'C1020', '2025-03-05', '2025-03-10', 'Delivered', 5),
	(1024, 'C1005', '2025-03-08', NULL, 'Pending', NULL),
	(1025, 'C1010', '2025-03-10', '2025-03-14', 'Delivered', 4);


-- Insert into Payments TABLE

INSERT INTO PAYMENTS (payment_id, order_id, amount, payment_method)
VALUES
	('001', 1001, 120.00, 'Card'),
	('002', 1002, 60.00, 'PayPal'),
	('003', 1003, 245.50, 'Card'),
	('004', 1004, 89.99, 'Cash'),
	('005', 1005, 175.00, 'Bank Transfer'),
	('006', 1006, 42.50, 'PayPal'),
	('007', 1007, 310.00, 'Card'),
	('008', 1008, 95.00, 'Cash'),
	('009', 1009, 150.75, 'Card'),
	('010', 1010, 67.00, 'PayPal'),
	('011', 1011, 220.00, 'Bank Transfer'),
	('012', 1012, 38.99, 'Card'),
	('013', 1013, 185.50, 'Cash'),
	('014', 1014, 275.00, 'PayPal'),
	('015', 1015, 99.00, 'Card'),
	('016', 1016, 450.00, 'Bank Transfer'),
	('017', 1017, 55.50, 'Cash'),
	('018', 1018, 130.00, 'Card'),
	('019', 1019, 72.99, 'PayPal'),
	('020', 1020, 199.00, 'Card'),
	('021', 1021, 340.00, 'Bank Transfer'),
	('022', 1022, 28.50, 'Cash'),
	('023', 1023, 165.00, 'PayPal'),
	('024', 1024, 210.75, 'Card'),
	('025', 1025, 115.00, 'Bank Transfer');

-- Insert into Order Items TABLE

INSERT INTO ORDER_ITEMS
(order_item_id, order_id, product_id, quantity)
VALUES

	(1, 1001, 'E001', 2),
	(2, 1001, 'B001', 1),

	(3, 1002, 'C001', 2),
	(4, 1002, 'S001', 1),

	(5, 1003, 'H001', 1),
	(6, 1003, 'E002', 2),

	(7, 1004, 'C002', 1),
	(8, 1004, 'B002', 2),

	(9, 1005, 'S004', 1),
	(10, 1005, 'S003', 2),

	(11, 1006, 'E003', 1),
	(12, 1006, 'H002', 2),

	(13, 1007, 'T001', 3),
	(14, 1007, 'T002', 1),

	(15, 1008, 'B003', 2),
	(16, 1008, 'B004', 1),

	(17, 1009, 'E004', 2),
	(18, 1009, 'C003', 1),

	(19, 1010, 'H003', 1),
	(20, 1010, 'H004', 1),

	(21, 1011, 'E001', 1),
	(22, 1011, 'C004', 2),

	(23, 1012, 'H002', 1),
	(24, 1012, 'B002', 2),

	(25, 1013, 'S001', 1),
	(26, 1013, 'T004', 2),

	(27, 1014, 'E002', 1),
	(28, 1014, 'H001', 1),

	(29, 1015, 'C001', 2),
	(30, 1015, 'B003', 1),

	(31, 1016, 'E001', 1),
	(32, 1016, 'B001', 2),

	(33, 1017, 'S004', 1),
	(34, 1017, 'C002', 1),

	(35, 1018, 'H001', 1),
	(36, 1018, 'H003', 2),

	(37, 1019, 'E002', 2),
	(38, 1019, 'S003', 1),

	(39, 1020, 'T003', 1),
	(40, 1020, 'E003', 2),

	(41, 1021, 'H004', 1),
	(42, 1021, 'B003', 2),

	(43, 1022, 'C003', 1),
	(44, 1022, 'S001', 2),

	(45, 1023, 'E001', 1),
	(46, 1023, 'T001', 2),

	(47, 1024, 'B002', 2),
	(48, 1024, 'H002', 1),

	(49, 1025, 'S002', 1),
	(50, 1025, 'E004', 2);

--Part C : Queries

-- I – Getting to know QShop Smart

--Query 1. How many customers have registered with us?

SELECT COUNT(*) AS Total_Customers
FROM Customers;

--Query 2. What is the distribution of our products across categories?

SELECT
    c.category_name,
    COUNT(p.product_id) AS Number_Of_Products
FROM Categories c
LEFT JOIN Products p
    ON c.category_id = p.category_id
GROUP BY c.category_name
ORDER BY Number_Of_Products DESC;

--Query 3. What is the most expensive product in our catalogue?

SELECT product_name, price
FROM Products
WHERE Price = (
    SELECT MAX(Price)
    FROM Products
);

--Query 4. What is the average price of our products?

SELECT ROUND(AVG(Price), 2) AS Average_Product_Price
FROM Products;

-- II - Understanding our customers 

--added new customers to make it 23 customers

INSERT INTO Customers (customer_id, first_name, last_name, email, contact_number, city) VALUES
    ('C1021', 'Zendaya', 'Coleman', 'zendaya@dune.com', '+15105550121', 'Oakland'),
    ('C1022', 'Tom', 'Holland', 'tom.holland@spidey.co.uk', '+447700900122', 'London'),
    ('C1023', 'Cillian', 'Murphy', 'cillian.murphy@peaky.ie', '+353875550123', 'Cork');
	
--Query 1. Which customers have registered but never placed an order? 

SELECT 
	customer_id, 
	first_name, 
	last_name 
FROM Customers
EXCEPT
SELECT 
	c.customer_id, 
	c.first_name, 
	c.last_name
FROM Customers c
JOIN Orders o ON c.customer_id = o.customer_id;

--Query 2. Who are our top 5 customers

select p.customer_id, p.first_name, p.last_name, sum(q.amount) as total_spending
 from
 ((select * from
 ((select customer_id, first_name, last_name
 from Customers) a
 inner join
 (select order_id, customer_id
 from Orders) b
 on a.customer_id = b.customer_id))p
 left JOIN
 (select order_id, amount
 from Payments)q
 on p.order_id = q.order_id)r
 group by 1,2,3
 order by total_spending DESC
 limit 5;

--Query 3. How many orders does each customer place on average?

SELECT
    ROUND(
        COUNT(o.order_id) * 1.0 /
        COUNT(DISTINCT c.customer_id), 2
    ) AS Average_Orders_Per_Customer
FROM Customers c
LEFT JOIN Orders o
    ON c.customer_id = o.customer_id;


--III- Monitoring our commercial performance

-- Query 1 Which payment methods are preferred by our Customers

SELECT
    payment_method,
    COUNT(payment_id) AS Number_Of_Payments,
    ROUND(SUM(amount), 2) AS Total_Amount
FROM Payments
GROUP BY payment_method
ORDER BY Number_Of_Payments DESC;

--Query 2 Average amount paid per ORDER

SELECT
    ROUND(AVG(amount), 2) AS Average_Order_Amount
FROM Payments;

--Query 3 Which Products are purchased most frequently

SELECT
    p.product_id,
    p.product_name,
    SUM(oi.quantity) AS Total_Quantity_Sold
FROM Products p
JOIN ORDER_ITEMS oi
    ON p.product_id = oi.product_id
GROUP BY
    p.product_id,
    p.product_name
ORDER BY Total_Quantity_Sold DESC;

--Query 4 Which product categories generate the highest sales value?

SELECT
    c.category_name,
    SUM(oi.quantity) AS Units_Sold,
    ROUND(SUM(oi.quantity * p.price), 2) AS Estimated_Sales_Value
FROM Categories c
JOIN Products p
    ON c.category_id = p.category_id
JOIN ORDER_ITEMS oi
    ON p.product_id = oi.product_id
GROUP BY c.category_id, c.category_name
ORDER BY Estimated_Sales_Value DESC;

--Query 5 Adding new products to our catalogue

insert into Products(product_id, product_name, price, category_id)
VALUES
("E005", "Laptop", 650.00, 1),
("C005", "Winter Jacket", 85.00, 2);

--Query 6 What is our total revenue

SELECT
    SUM(oi.quantity * p.price) AS total_revenue
FROM ORDER_ITEMS oi
JOIN PRODUCTS p
ON oi.product_id = p.product_id;


--IV– Identifying problems and opportunities 

--Query 1 How many orders are still pending deliveries

select delivery_status, count(order_id) as number_of_orders
from Orders
where delivery_status = "Pending"
group by 1;

--Query 2 What is our average delivery time?
select round(avg(turn_around_time), 2) as average_delivery_days
from Orders
where delivery_status = "Delivered";

--Query 3 Which orders have payment amounts above the average?

select order_id, amount,
(select avg(amount) from Payments) as average_payment
from Payments
where amount > (
select avg(amount) from Payments)
order by amount DESC;

--Query 4 Which products have never been ordered?

select a.product_id, a.product_name 
from
(select product_id, product_name from Products) a
left JOIN
(select order_id, product_id from ORDER_ITEMS) b
on a.product_id = b.product_id
where b.order_id IS NULL



--V– Making strategic decisions (Hanum)

--Query 1. Which customers have spent more than €300?

SELECT
	c.customer_id,
	c.first_name,
	c.last_name,
	round(sum(p.amount), 2) as Total_Spending
FROM Customers c
JOIN Orders o
	on c.customer_id = o.customer_id
JOIN Payments p
	on o.order_id = p.order_id
GROUP by
	c.customer_id,
	c.first_name,
	c.last_name
HAVING sum(p.amount) > 300
ORDER by Total_Spending DESC;


-- Query 2  Which orders contain more than two different products?

SELECT
    order_id,
    COUNT(DISTINCT product_id) AS Different_Products,
    SUM(quantity) AS Total_Units
FROM ORDER_ITEMS
GROUP BY order_id
HAVING COUNT(DISTINCT product_id) > 2
ORDER BY Total_Units DESC;

