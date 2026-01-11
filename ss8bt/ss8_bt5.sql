CREATE DATABASE ss8_bt5;
USE ss8_bt5;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY AUTO_INCREMENT, 
    full_name VARCHAR(100),                     
    salary DECIMAL(15, 2),                      
    department VARCHAR(50)                      
);

INSERT INTO employees (full_name, salary, department)
VALUES 
('Vu Hong Nhung', 16000000, 'IT'),
('Tran Thi Ha', 10000000, 'HR'),
('Cao Ly Nhu Nguyet', 5000000, 'Sales');

DELIMITER //
CREATE PROCEDURE sp_check_employee_income(
    IN p_employee_name VARCHAR(100), 
    IN p_salary DECIMAL(15, 2)
)
BEGIN
    DECLARE income_status VARCHAR(50);

    IF p_salary >= 15000000 THEN
        SET income_status = 'Thu nhập cao';
    ELSEIF p_salary >= 8000000 AND p_salary < 15000000 THEN
        SET income_status = 'Thu nhập trung bình';
    ELSE
        SET income_status = 'Thu nhập thấp';
    END IF;

    SELECT p_employee_name AS Employee_Name, income_status AS Income_Level;
END //
DELIMITER ;

CALL sp_check_employee_income('Vu Hong Nhung', 16000000);

CALL sp_check_employee_income('Tran Thi Ha', 10000000);