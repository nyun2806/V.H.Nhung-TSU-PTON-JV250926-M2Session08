CREATE DATABASE ss8_bt2;
USE ss8_bt2;

CREATE TABLE products (
    product_id VARCHAR(10) PRIMARY KEY, 
    product_name VARCHAR(100),         
    price DECIMAL(15, 2),              
    category VARCHAR(50)               
);

INSERT INTO products (product_id, product_name, price, category)
VALUES 
('P01', 'iPhone 15', 20000000, 'Electronics'),
('P02', 'MacBook Air', 25000000, 'Electronics'),
('P03', 'T-Shirt', 300000, 'Fashion'),
('P04', 'Jeans', 500000, 'Fashion'),
('P05', 'Banh Mi', 20000, 'Food');

DELIMITER //
CREATE PROCEDURE sp_get_products_by_category(IN input_category VARCHAR(50))
BEGIN
    SELECT * FROM products 
    WHERE category = input_category;
END //
DELIMITER ;

CALL sp_get_products_by_category('Electronics');