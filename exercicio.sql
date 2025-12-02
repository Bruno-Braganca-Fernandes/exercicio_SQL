CREATE DATABASE ebac_exercicio;

CREATE SCHEMA store;

-- --- PARTE 1: CRIAÇÃO DAS TABELAS (DDL) ---

CREATE TABLE customer (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,    
    phone VARCHAR(20)
);

CREATE TABLE product (
    product_id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    description TEXT,
    price NUMERIC NOT NULL
);

CREATE TABLE stock (
    stock_id SERIAL PRIMARY KEY,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total NUMERIC(10, 2)
);

-- --- PARTE 2: CRIAÇÃO DE RELACIONAMENTOS (CONSTRAINTS) ---

ALTER TABLE stock 
ADD CONSTRAINT fk_stock_product 
FOREIGN KEY (product_id) REFERENCES product (product_id);

ALTER TABLE orders 
ADD CONSTRAINT fk_orders_customer 
FOREIGN KEY (customer_id) REFERENCES customer (customer_id);

-- --- PARTE 3: INSERÇÃO DE DADOS (DML) ---

INSERT INTO customer (first_name, last_name, email, phone) 
VALUES ('Bruno', 'Fernandes', 'bruno.b.fernandes12@hotmail.com', '(21) 99999-0001');

INSERT INTO customer (first_name, last_name, email, phone) 
VALUES ('Maria', 'Silva', 'maria.silva@teste.com', '(21) 98888-0002');

INSERT INTO customer (first_name, last_name, email, phone) 
VALUES ('João', 'Souza', 'joao.souza@teste.com', '(31) 97777-0003');

INSERT INTO product (name, description, price) 
VALUES ('Mouse Gamer RGB', 'Mouse com 12000 DPI e luzes LED', 150.00);

INSERT INTO product (name, description, price) 
VALUES ('Teclado Mecânico', 'Teclado switch blue para jogos', 350.50);

INSERT INTO product (name, description, price) 
VALUES ('Monitor 24pol', 'Monitor Full HD 144hz', 1200.99);

INSERT INTO stock (product_id, quantity) 
VALUES (1, 50);

INSERT INTO stock (product_id, quantity) 
VALUES (2, 20);

INSERT INTO stock (product_id, quantity) 
VALUES (3, 10);

INSERT INTO orders (customer_id, total)
VALUES (1, 150.00);

INSERT INTO orders (customer_id, total)
VALUES (1, 350.50);

INSERT INTO orders (customer_id, total)
VALUES (2, 1200.00);

-- --- PARTE 4: CONSULTAS ---

SELECT product.name, stock.quantity
FROM product
INNER JOIN stock ON product.product_id = stock.product_id;

SELECT customer.first_name, orders.order_id, orders.total
FROM customer
INNER JOIN orders ON customer.customer_id = orders.customer_id;