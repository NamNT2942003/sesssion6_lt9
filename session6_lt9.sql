DROP SCHEMA IF EXISTS lt9 CASCADE;
CREATE SCHEMA lt9;
SET search_path TO lt9;

CREATE TABLE Product (
                         id SERIAL PRIMARY KEY,
                         name VARCHAR(100),
                         category VARCHAR(50),
                         price NUMERIC(10,2)
);

CREATE TABLE OrderDetail (
                             id SERIAL PRIMARY KEY,
                             order_id INT,
                             product_id INT REFERENCES Product(id),
                             quantity INT
);

INSERT INTO Product (name, category, price)
VALUES
    ('Laptop Pro', 'Điện tử', 25000.00),
    ('Bàn phím cơ', 'Phụ kiện', 1200.00),
    ('Sách "Lập trình SQL"', 'Sách', 350.00),
    ('Màn hình 27 inch', 'Điện tử', 7000.00),
    ('Chuột không dây', 'Phụ kiện', 450.00);

INSERT INTO OrderDetail (order_id, product_id, quantity)
VALUES
    (1, 1, 1),
    (1, 2, 2),
    (2, 3, 5),
    (2, 1, 1),
    (3, 5, 1);

SELECT p.name, sum(p.price*od.quantity) as total_sales
FROM Product p join OrderDetail od on p.id = od.product_id
GROUP BY p.name;

SELECT p.category, avg(p.price*od.quantity) as cat_avg
FROM Product p join OrderDetail od on p.id = od.product_id
GROUP BY p.category;

SELECT p.name, avg(p.price*od.quantity) as product_avg
FROM Product p join OrderDetail od on p.id = od.product_id
GROUP BY p.name
HAVING avg(p.price*od.quantity) > 20000000;

SELECT p.name, sum(p.price*od.quantity) as total_sales
FROM Product p join OrderDetail od on p.id = od.product_id
GROUP BY p.name
HAVING sum(p.price*od.quantity) >=
(SELECT avg(total_sales) FROM Product p1
join
(SELECT p.id, sum(p.price*od.quantity) as total_sales
FROM Product p join OrderDetail od on p.id = od.product_id
GROUP BY p.id) a on p1.id = a.id);

SELECT p.name,count(OD.product_id) as ban_duoc FROM Product p LEFT JOIN OrderDetail OD on p.id = OD.product_id
GROUP BY p.name

