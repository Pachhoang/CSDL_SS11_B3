
DROP PROCEDURE IF EXISTS CalculateDischargeFee;
DELIMITER //
CREATE PROCEDURE CalculateDischargeFee(
	IN p_total_cost DECIMAL(18,2),
	IN p_patient_type VARCHAR(20),
	OUT p_final_amount DECIMAL(18,2),
	OUT p_status_message VARCHAR(255)
)
BEGIN
IF p_total_cost <= 0 THEN
SET p_final_amount = 0;
SET p_status_message = 'Loi: Chi phi khong hop le';
ELSE
CASE p_patient_type
WHEN 'BHYT' THEN
SET p_final_amount = p_total_cost * 0.8;
WHEN 'VIP' THEN
SET p_final_amount = p_total_cost * 0.9;
WHEN 'THUONG' THEN
SET p_final_amount = p_total_cost;
ELSE
SET p_final_amount = p_total_cost;
SET p_status_message = 'tinh 100% vien phi';
END CASE;

IF p_status_message IS NULL THEN
SET p_status_message = 'Da tinh toan xong';
END IF;

END IF;

END

// DELIMITER ;