
-- STEP 1: DROP OLD OBJECTS SAFELY


BEGIN
  EXECUTE IMMEDIATE 'DROP TABLE Payment CASCADE CONSTRAINTS';
  EXECUTE IMMEDIATE 'DROP TABLE Order_Details CASCADE CONSTRAINTS';
  EXECUTE IMMEDIATE 'DROP TABLE Orders CASCADE CONSTRAINTS';
  EXECUTE IMMEDIATE 'DROP TABLE Product CASCADE CONSTRAINTS';
  EXECUTE IMMEDIATE 'DROP TABLE Customer CASCADE CONSTRAINTS';
EXCEPTION WHEN OTHERS THEN NULL;
END;
/

BEGIN
  EXECUTE IMMEDIATE 'DROP SEQUENCE customer_seq';
  EXECUTE IMMEDIATE 'DROP SEQUENCE product_seq';
  EXECUTE IMMEDIATE 'DROP SEQUENCE orders_seq';
  EXECUTE IMMEDIATE 'DROP SEQUENCE order_details_seq';
  EXECUTE IMMEDIATE 'DROP SEQUENCE payment_seq';
EXCEPTION WHEN OTHERS THEN NULL;
END;
/

BEGIN
  EXECUTE IMMEDIATE 'DROP TRIGGER trg_customer_bi';
  EXECUTE IMMEDIATE 'DROP TRIGGER trg_product_bi';
  EXECUTE IMMEDIATE 'DROP TRIGGER trg_orders_bi';
  EXECUTE IMMEDIATE 'DROP TRIGGER trg_order_details_bi';
  EXECUTE IMMEDIATE 'DROP TRIGGER trg_payment_bi';
EXCEPTION WHEN OTHERS THEN NULL;
END;
/


-- CREATE TABLES


CREATE TABLE Customer (
    customer_id NUMBER PRIMARY KEY,
    name VARCHAR2(35) NOT NULL,
    email VARCHAR2(35) UNIQUE NOT NULL,
    phone VARCHAR2(15),
    address VARCHAR2(35)
);

CREATE TABLE Product (
    product_id NUMBER PRIMARY KEY,
    name VARCHAR2(35) NOT NULL,
    category VARCHAR2(35),
    price NUMBER(10,2) DEFAULT 0.00 NOT NULL,
    stock NUMBER DEFAULT 0 NOT NULL
);

CREATE TABLE Orders (
    order_id NUMBER PRIMARY KEY,
    customer_id NUMBER NOT NULL,
    order_date DATE DEFAULT SYSDATE,
    total_amount NUMBER(10,2) DEFAULT 0.00 NOT NULL,
    status VARCHAR2(20) DEFAULT 'Pending',
    CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id)
        REFERENCES Customer(customer_id)
);

CREATE TABLE Order_Details (
    detail_id NUMBER PRIMARY KEY,
    order_id NUMBER NOT NULL,
    product_id NUMBER NOT NULL,
    quantity NUMBER NOT NULL,
    subtotal NUMBER(10,2) NOT NULL,
    CONSTRAINT fk_od_orders FOREIGN KEY (order_id) REFERENCES Orders(order_id),
    CONSTRAINT fk_od_product FOREIGN KEY (product_id) REFERENCES Product(product_id)
);

CREATE TABLE Payment (
    payment_id NUMBER PRIMARY KEY,
    order_id NUMBER NOT NULL,
    payment_date DATE DEFAULT SYSDATE,
    amount NUMBER(10,2) NOT NULL,
    payment_method VARCHAR2(35),
    status VARCHAR2(20) DEFAULT 'Completed',
    CONSTRAINT fk_payment_orders FOREIGN KEY (order_id) REFERENCES Orders(order_id)
);


-- CREATE SEQUENCES


CREATE SEQUENCE customer_seq START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE product_seq START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE orders_seq START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE order_details_seq START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;
CREATE SEQUENCE payment_seq START WITH 1 INCREMENT BY 1 NOCACHE NOCYCLE;


-- CREATE TRIGGERS


CREATE OR REPLACE TRIGGER trg_customer_bi
BEFORE INSERT ON Customer
FOR EACH ROW
WHEN (NEW.customer_id IS NULL)
BEGIN
  SELECT customer_seq.NEXTVAL INTO :NEW.customer_id FROM dual;
END;
/

CREATE OR REPLACE TRIGGER trg_product_bi
BEFORE INSERT ON Product
FOR EACH ROW
WHEN (NEW.product_id IS NULL)
BEGIN
  SELECT product_seq.NEXTVAL INTO :NEW.product_id FROM dual;
END;
/

CREATE OR REPLACE TRIGGER trg_orders_bi
BEFORE INSERT ON Orders
FOR EACH ROW
WHEN (NEW.order_id IS NULL)
BEGIN
  SELECT orders_seq.NEXTVAL INTO :NEW.order_id FROM dual;
END;
/

CREATE OR REPLACE TRIGGER trg_order_details_bi
BEFORE INSERT ON Order_Details
FOR EACH ROW
WHEN (NEW.detail_id IS NULL)
BEGIN
  SELECT order_details_seq.NEXTVAL INTO :NEW.detail_id FROM dual;
END;
/

CREATE OR REPLACE TRIGGER trg_payment_bi
BEFORE INSERT ON Payment
FOR EACH ROW
WHEN (NEW.payment_id IS NULL)
BEGIN
  SELECT payment_seq.NEXTVAL INTO :NEW.payment_id FROM dual;
END;
/

COMMIT;


-- INSERT SAMPLE DATA (NO NULL EMAIL)


INSERT INTO Customer (name, email, phone, address)
VALUES ('Aditya Narasai', 'aditya@example.com', '9876543210', 'Mumbai');

INSERT INTO Customer (name, email, phone, address)
VALUES ('Riya Sharma', 'riya@example.com', '9123456789', 'Delhi');


INSERT INTO Customer (name, email, phone, address)
VALUES ('Karan Mehta', 'karan@example.com', '9000011223', 'Pune');

INSERT INTO Product (name, category, price, stock)
VALUES ('Smartphone', 'Electronics', 25000.00, 50);

INSERT INTO Product (name, category, price, stock)
VALUES ('Laptop', 'Electronics', 55000.00, 20);

INSERT INTO Product (name, category, price, stock)
VALUES ('Shoes', 'Fashion', 1500.00, 100);

INSERT INTO Orders (customer_id, total_amount, status)
VALUES (1, 25000.00, 'Completed');

INSERT INTO Orders (customer_id, total_amount, status)
VALUES (2, 55000.00, 'Pending');

INSERT INTO Order_Details (order_id, product_id, quantity, subtotal)
VALUES (1, 1, 1, 25000.00);

INSERT INTO Order_Details (order_id, product_id, quantity, subtotal)
VALUES (2, 2, 1, 55000.00);

INSERT INTO Payment (order_id, amount, payment_method, status)
VALUES (1, 25000.00, 'Credit Card', 'Completed');

INSERT INTO Payment (order_id, amount, payment_method, status)
VALUES (2, 55000.00, 'UPI', 'Pending');

COMMIT;

-- UPDATE EXAMPLES


UPDATE Product SET price = 1500.00 WHERE price IS NULL;
UPDATE Orders SET status = 'Completed' WHERE order_id = 2;
UPDATE Customer SET address = 'Bangalore' WHERE name = 'Karan Mehta';
COMMIT;


-- DELETE EXAMPLES


DELETE FROM Product WHERE name = 'Shoes';
DELETE FROM Order_Details WHERE product_id NOT IN (SELECT product_id FROM Product);
COMMIT;


-- DISPLAY FINAL RESULTS


SELECT * FROM Customer;
SELECT * FROM Product;
SELECT * FROM Orders;
SELECT * FROM Order_Details;
SELECT * FROM Payment;