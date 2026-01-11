CREATE DATABASE ss8_bt4;
USE ss8_bt4;

CREATE TABLE orders (
    order_id INT PRIMARY KEY,    
    total_amount DECIMAL(15, 2) 
);

INSERT INTO orders (order_id, total_amount)
VALUES 
(1, 6000000), 
(2, 3500000); 

DELIMITER //
CREATE PROCEDURE sp_check_order_value(IN order_total DECIMAL(15, 2))
BEGIN
    IF order_total >= 5000000 THEN
        SELECT 'Đơn hàng giá trị cao' AS Message;
    ELSE
        SELECT 'Đơn hàng bình thường' AS Message;
    END IF;
END //
DELIMITER ;

CALL sp_check_order_value(6000000);

CALL sp_check_order_value(3500000);