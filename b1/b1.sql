CREATE DATABASE ShopManager;
USE ShopManager;

CREATE TABLE Categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100)
);

CREATE TABLE Products (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100),
    price DECIMAL(10,2) NOT NULL CHECK (price>0),
    stock INT CHECK (STOCK >=0),
    category_id INT NOT NULL,
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
    
);
-- THEM DU LIEU
INSERT INTO categories(category_name)
VALUES ('Điện tử'),
		('Thời trang');
INSERT INTO products(product_name,price, stock,category_id)
VALUES ('iPhone 15 , 25000000 , 10 , 1'),
       ('Samsung S23 , 20000000 ,5 ,1'),
       ('Áo sơ mi nam,  500000 , 50 , 2'),
	   ('Giày thể thao , 1200000 , 20, 2');
       
-- Cập nhập
UPDATE Products
SET price = 26000000
WHERE product_name = 'iPhone 15';

UPDATE Products
SET stock = stock + 10
WHERE category_id = (
    SELECT category_id FROM Categories 
    WHERE category_name = 'Điện tử'
);

-- Xóa 
DELETE FROM Products
WHERE product_id = 4;

DELETE FROM Products
WHERE price < 1000000;

-- Truy vấn
-- 1. Tất cả sản phẩm
SELECT * FROM Products;

-- 2. Sản phẩm có stock > 15
SELECT * FROM Products
WHERE stock > 15;
-- 3. Giá từ 1tr đến 25tr
SELECT * FROM Products
WHERE price BETWEEN 1000000 AND 25000000;

-- 4. Không phải iPhone 15 và còn hàng
SELECT * FROM Products
WHERE product_name != 'iPhone 15'
AND stock > 0;

-- 5. Không thuộc danh mục 1 và giá > 500k
SELECT * FROM Products
WHERE category_id != 1
AND price > 500000;

-- tắt safe data cho liều
SET SQL_SAFE_UPDATES = 0;



       
       

        