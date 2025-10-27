## DATA INSERTION AND NULL HANDLING


-- Insert customers

INSERT INTO Customer (name, email, phone, address) VALUES ('Aditya Narasai', 'aditya@example.com', '9876543210', 'Mumbai');
INSERT INTO Customer (name, email, phone, address) VALUES ('Riya Sharma', 'riya@example.com', '9123456789', 'Delhi');
INSERT INTO Customer (name, email, phone, address) VALUES ('Karan Mehta', NULL, '9000011223', 'Pune'); -- NULL email


-- Insert products

INSERT INTO Product (name, category, price, stock) VALUES ('Smartphone', 'Electronics', 25000.00, 50);
INSERT INTO Product (name, category, price, stock) VALUES ('Laptop', 'Electronics', 55000.00, 20);
INSERT INTO Product (name, category, price, stock) VALUES ('Shoes', 'Fashion', NULL, 100); -- NULL price


-- Insert orders

INSERT INTO Orders (customer_id, total_amount, status) VALUES (1, 25000.00, 'Completed');
INSERT INTO Orders (customer_id, total_amount, status) VALUES (2, 55000.00, 'Pending');


-- Insert order details

INSERT INTO Order_Details (order_id, product_id, quantity, subtotal) VALUES (1, 1, 1, 25000.00);
INSERT INTO Order_Details (order_id, product_id, quantity, subtotal) VALUES (2, 2, 1, 55000.00);


-- Insert payments

INSERT INTO Payment (order_id, amount, payment_method, status) VALUES (1, 25000.00, 'Credit Card', 'Completed');
INSERT INTO Payment (order_id, amount, payment_method, status) VALUES (2, 55000.00, NULL, 'Pending'); -- NULL payment method

COMMIT;


-- Update examples

UPDATE Product SET price = 1500.00 WHERE price IS NULL;
UPDATE Orders SET status = 'Completed' WHERE order_id = 2;
UPDATE Customer SET address = 'Bangalore' WHERE name = 'Karan Mehta';

COMMIT;


-- Delete examples

DELETE FROM Product WHERE name = 'Shoes';
DELETE FROM Order_Details WHERE product_id NOT IN (SELECT product_id FROM Product);

COMMIT;

-- Final results
SELECT * FROM Customer;
SELECT * FROM Product;
SELECT * FROM Orders;
SELECT * FROM Order_Details;
SELECT * FROM Payment;
