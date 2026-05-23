create database librarydb;

create schema sales;

CREATE TABLE sales.products
(
    product_id     SERIAL PRIMARY KEY,
    product_name   VARCHAR(100),
    price          NUMERIC(10, 2) NOT NULL CHECK ( price > 0 ),
    stock_quantity INT
);
CREATE TABLE sales.members
(
    member_id   SERIAL PRIMARY KEY,
    member_name VARCHAR(100),
    sdt         VARCHAR(12) UNIQUE,
    email       VARCHAR(100) UNIQUE,
    address     VARCHAR(200)
);

CREATE TABLE sales.orders
(
    order_id   SERIAL PRIMARY KEY,
    order_date DATE DEFAULT CURRENT_DATE,
    member_id  INT,
    CONSTRAINT members_orders FOREIGN KEY (member_id) REFERENCES sales.menmbers (member_id)
);

CREATE TABLE sales.order_details
(
    order_detail_id SERIAL PRIMARY KEY,
    order_id        INT,
    product_id      INT,
    quantity        INT CHECK ( quantity > 0 ),
    CONSTRAINT orders_order_details FOREIGN KEY (order_id) REFERENCES sales.oders (order_id),
    CONSTRAINT products_order_detail FOREIGN KEY (product_id) REFERENCES sales.products (product_id)
);

ALTER TABLE sales.menmbers DROP COLUMN email;

DROP TABLE sales.order_details;

