-- Trigger kiem tra thoi gian check-in/check-out cua nguoi tham du
USE quan_ly_lich_hop;

DROP TRIGGER IF EXISTS trg_nguoi_tham_du_checkin_checkout_insert;
DROP TRIGGER IF EXISTS trg_nguoi_tham_du_checkin_checkout_update;
DROP TRIGGER IF EXISTS trg_cuoc_hop_checkin_checkout_update;

DELIMITER //

CREATE TRIGGER trg_nguoi_tham_du_checkin_checkout_insert
BEFORE INSERT ON nguoi_tham_du
FOR EACH ROW
BEGIN
    DECLARE v_bat_dau DATETIME;
    DECLARE v_ket_thuc DATETIME;

    SELECT thoi_gian_bat_dau, thoi_gian_ket_thuc
    INTO v_bat_dau, v_ket_thuc
    FROM cuoc_hop
    WHERE ma_cuoc_hop = NEW.ma_cuoc_hop
    FOR UPDATE;

    IF NEW.thoi_gian_checkin IS NOT NULL
       AND (
           NEW.thoi_gian_checkin < v_bat_dau
           OR NEW.thoi_gian_checkin > DATE_ADD(v_bat_dau, INTERVAL 15 MINUTE)
       ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Check-in chi duoc phep trong 15 phut dau cuoc hop';
    END IF;

    IF NEW.thoi_gian_checkout IS NOT NULL
       AND (
           NEW.thoi_gian_checkout < v_ket_thuc
           OR NEW.thoi_gian_checkout > DATE_ADD(v_ket_thuc, INTERVAL 15 MINUTE)
       ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Check-out chi duoc phep trong 15 phut sau cuoc hop';
    END IF;
END//

CREATE TRIGGER trg_nguoi_tham_du_checkin_checkout_update
BEFORE UPDATE ON nguoi_tham_du
FOR EACH ROW
BEGIN
    DECLARE v_bat_dau DATETIME;
    DECLARE v_ket_thuc DATETIME;

    SELECT thoi_gian_bat_dau, thoi_gian_ket_thuc
    INTO v_bat_dau, v_ket_thuc
    FROM cuoc_hop
    WHERE ma_cuoc_hop = NEW.ma_cuoc_hop
    FOR UPDATE;

    IF NEW.thoi_gian_checkin IS NOT NULL
       AND (
           NEW.thoi_gian_checkin < v_bat_dau
           OR NEW.thoi_gian_checkin > DATE_ADD(v_bat_dau, INTERVAL 15 MINUTE)
       ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Check-in chi duoc phep trong 15 phut dau cuoc hop';
    END IF;

    IF NEW.thoi_gian_checkout IS NOT NULL
       AND (
           NEW.thoi_gian_checkout < v_ket_thuc
           OR NEW.thoi_gian_checkout > DATE_ADD(v_ket_thuc, INTERVAL 15 MINUTE)
       ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Check-out chi duoc phep trong 15 phut sau cuoc hop';
    END IF;
END//

CREATE TRIGGER trg_cuoc_hop_checkin_checkout_update
BEFORE UPDATE ON cuoc_hop
FOR EACH ROW
BEGIN
    IF NEW.thoi_gian_bat_dau <> OLD.thoi_gian_bat_dau
       OR NEW.thoi_gian_ket_thuc <> OLD.thoi_gian_ket_thuc THEN
        IF EXISTS (
            SELECT 1
            FROM nguoi_tham_du
            WHERE ma_cuoc_hop = OLD.ma_cuoc_hop
              AND (
                  (
                      thoi_gian_checkin IS NOT NULL
                      AND (
                          thoi_gian_checkin < NEW.thoi_gian_bat_dau
                          OR thoi_gian_checkin >
                             DATE_ADD(NEW.thoi_gian_bat_dau, INTERVAL 15 MINUTE)
                      )
                  )
                  OR
                  (
                      thoi_gian_checkout IS NOT NULL
                      AND (
                          thoi_gian_checkout < NEW.thoi_gian_ket_thuc
                          OR thoi_gian_checkout >
                             DATE_ADD(NEW.thoi_gian_ket_thuc, INTERVAL 15 MINUTE)
                      )
                  )
              )
        ) THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Thoi gian moi khong hop le voi check-in/check-out da ghi nhan';
        END IF;
    END IF;
END//

DELIMITER ;