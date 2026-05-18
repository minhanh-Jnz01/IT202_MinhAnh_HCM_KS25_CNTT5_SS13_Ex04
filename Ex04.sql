-- Cần tạo 2 trigger 1 cho insert 1 cho update dùng before đều kiểm tra dữ liệu đầu vào
USE RikkeiClinicDB;
DELIMITER //

CREATE TRIGGER trg_check_double_booking_insert
BEFORE INSERT ON Appointments
FOR EACH ROW
BEGIN
    IF EXISTS (
        SELECT 1
        FROM Appointments
        WHERE doctor_id = NEW.doctor_id
        AND appointment_date = NEW.appointment_date
        AND status <> 'Cancelled'
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Loi: Bac si da co lich hen vao khung gio nay';
    END IF;
END //

DELIMITER ;

INSERT INTO Appointments
VALUES (
    112,
    2,
    101,
    '2026-06-10 11:00:00',
    'Pending'
);


select * from appointments;

DELIMITER //

CREATE TRIGGER trg_check_double_booking_update
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
    IF EXISTS (
        SELECT 1
        FROM Appointments
        WHERE doctor_id = NEW.doctor_id
        AND appointment_date = NEW.appointment_date
        AND status <> 'Cancelled'
        AND appointment_id <> OLD.appointment_id
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Loi: Bac si da co lich hen vao khung gio nay';
    END IF;
END //

DELIMITER ;

UPDATE Appointments
SET status = 'Completed'
WHERE appointment_id = 104;