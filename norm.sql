CREATE TABLE orders_raw (
    customer_name   TEXT,
    customer_phone  TEXT,
    product_names   TEXT,
    quantities      TEXT,
    total_amount    NUMERIC(10,2),
    order_date      DATE
);

INSERT INTO orders_raw (customer_name, customer_phone, product_names, quantities, total_amount, order_date) 
VALUES
('Amit Sharma', '9876543210', 'Shoes, T-shirt', '1,2', 2500, '2025-01-10'),
('Neha Patel', '9123456780', 'Watch, Shoes', '1,1', 5000, '2025-01-12'),
('Amit Sharma', '9876543210', 'Shoes', '1', 1500, '2025-01-15');

select * from  orders_raw

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    customer_name TEXT NOT NULL,
    customer_phone TEXT UNIQUE
);
INSERT INTO customers (customer_name, customer_phone) VALUES
('Amit Sharma', '9876543210'),
('Neha Patel', '9123456780');

select * from customers

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name TEXT UNIQUE
);
INSERT INTO products (product_name) VALUES
('Shoes'),
('T-shirt'),
('Watch');

select * from products

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date DATE,
    total_amount NUMERIC(10,2)
);
INSERT INTO orders (customer_id, order_date, total_amount) VALUES
(1, '2025-01-10', 2500),   
(2, '2025-01-12', 5000),   
(1, '2025-01-15', 1500);   


select * from orders 

ALTER TABLE orders_raw
ADD COLUMN id SERIAL;

ALTER TABLE orders_raw
ADD PRIMARY KEY (id);



