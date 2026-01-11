CREATE DATABASE ss8_bt3;
USE ss8_bt3;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY, 
    full_name VARCHAR(100),      
    salary DECIMAL(15, 2)        
);

INSERT INTO employees (employee_id, full_name, salary)
VALUES 
(1, 'Vu Hong Nhung', 12000000),
(2, 'Cao Ly Nhu Nguyet', 16000000),
(3, 'Nguyen Thi Ngoc Thuy', 15500000);

DELIMITER //
CREATE PROCEDURE sp_get_avg_salary()
BEGIN
    DECLARE avg_sal DECIMAL(15, 2);

    SELECT AVG(salary) INTO avg_sal FROM employees;

    SELECT avg_sal AS Average_Salary;
END //
DELIMITER ;

CALL sp_get_avg_salary();