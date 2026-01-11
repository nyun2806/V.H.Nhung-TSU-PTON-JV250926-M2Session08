CREATE DATABASE ss8_bt1;
USE ss8_bt1;

CREATE TABLE students (
    student_id VARCHAR(10) PRIMARY KEY, 
    full_name VARCHAR(100),            
    class_name VARCHAR(50)             
);

DELIMITER //
CREATE PROCEDURE sp_get_all_students()
BEGIN
    SELECT * FROM students;
END //
DELIMITER ;

CALL sp_get_all_students();