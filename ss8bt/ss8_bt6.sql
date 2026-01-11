CREATE DATABASE ss8_bt6;
USE ss8_bt6;

CREATE TABLE students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100),
    average_score DECIMAL(4,2)
);

INSERT INTO students (full_name, average_score) VALUES 
('Nguye Thi Ngoc Thuy', 8.5),
('Le Thi Ha', 7.2),
('Tran Trung Kien', 5.5),
('Cao Ly Nhu Nguyet', 4.0);

DELIMITER //

CREATE PROCEDURE sp_classify_student(
    IN p_avg_score DECIMAL(4,2),
    OUT p_classification VARCHAR(20)
)
BEGIN
    DECLARE v_result VARCHAR(20);

    SET v_result = CASE 
        WHEN p_avg_score >= 8.0 THEN 'Giỏi'
        WHEN p_avg_score >= 6.5 THEN 'Khá'
        WHEN p_avg_score >= 5.0 THEN 'Trung bình'
        ELSE 'Yếu'
    END;

    SET p_classification = v_result;
END //

DELIMITER ;

CALL sp_classify_student(8.5, @rank);
SELECT @rank AS 'Xếp loại của sinh viên (8.5)';

CALL sp_classify_student(7.0, @rank);
SELECT @rank AS 'Xếp loại của sinh viên (7.0)';

CALL sp_classify_student(5.5, @rank);
SELECT @rank AS 'Xếp loại của sinh viên (5.5)';

CALL sp_classify_student(4.0, @rank);
SELECT @rank AS 'Xếp loại của sinh viên (4.0)';