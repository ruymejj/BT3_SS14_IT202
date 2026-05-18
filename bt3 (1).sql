SELECT * FROM inventory;
SELECT * FROM medicines;
SELECT * FROM patient_invoices;

DELIMITER //
CREATE PROCEDURE take_medicine (
IN p_patient_id INT ,
IN p_medicine_id INT,
IN p_stock INT
)
BEGIN 
	DECLARE current_stock INT;
    DECLARE due DECIMAL(10,2);
    DECLARE price_medicine DECIMAL(10,2);
    SELECT stock,price INTO current_stock,price_medicine FROM medicines WHERE medicine_id = p_medicine_id;
    SELECT total_due INTO due FROM patient_invoices WHERE patient_id = p_patient_id;
    START TRANSACTION;
    IF current_stock < p_stock THEN 
    SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'LỖI:SỐ LƯỢNG TỒN KHO KHÔNG ĐỦ';
    ELSE 
		UPDATE medicines SET stock = stock - p_stock WHERE medicine_id = p_medicine_id;
        UPDATE patient_invoices SET total_due = total_due + (price_medicine * p_stock) WHERE patient_id = p_patient_id;
        SELECT ('ĐÃ CẤP PHÁT THÀNH CÔNG!!!') AS LOG;
	END IF;

END //
DELIMITER ;
DROP PROCEDURE take_medicine;
CALL take_medicine(1,1,50);
