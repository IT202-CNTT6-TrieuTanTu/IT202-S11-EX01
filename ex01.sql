


-- GIẢI THÍCH LỖI: 
-- Thủ tục cũ thiếu mệnh đề WHERE kiểm tra trạng thái hoặc logic IF/ELSE, 
-- dẫn đến việc cho phép cập nhật mọi ID lịch khám sang 'Cancelled' bất kể trạng thái hiện tại là gì.

DROP PROCEDURE IF EXISTS CancelAppointment;

DELIMITER //

CREATE PROCEDURE CancelAppointment(IN p_appointment_id INT)
BEGIN
    DECLARE v_current_status VARCHAR(50);


    SELECT status INTO v_current_status 
    FROM Appointments 
    WHERE appointment_id = p_appointment_id;


    IF v_current_status = 'Pending' THEN
        UPDATE Appointments
        SET status = 'Cancelled'
        WHERE appointment_id = p_appointment_id;
        
        SELECT 'Success: Lịch khám đã được hủy thành công.' AS Result;
    ELSE

        SELECT CONCAT('Error: Không thể hủy lịch vì trạng thái hiện tại là: ', IFNULL(v_current_status, 'Không tồn tại')) AS Result;
    END IF;
END //

DELIMITER ;