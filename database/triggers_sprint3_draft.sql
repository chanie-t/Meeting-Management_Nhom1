-- ==========================================
-- BAN NHAP TRIGGER LIEN BANG - DE DANH SPRINT 3 (US39 / US40)
-- Tach tu file create_database.sql (TV2 viet truoc) de ban Sprint 1
-- thuan DDL va khong anh huong kiem thu rang buoc US32.5.
-- Luu y cho Sprint 3: Can bo sung them RB30 (suc chua),
-- phan kiem tra vai_tro & trang_thai = 1 cua RB31, RB32, RB33, RB34.
-- ==========================================

USE quan_ly_lich_hop;

DROP TRIGGER IF EXISTS trg_dat_phong_check_thoi_gian_insert;
DROP TRIGGER IF EXISTS trg_dat_phong_check_thoi_gian_update;
DROP TRIGGER IF EXISTS trg_dat_phong_check_trung_lich_insert;
DROP TRIGGER IF EXISTS trg_dat_phong_check_trung_lich_update;
DROP TRIGGER IF EXISTS trg_cuoc_hop_check_dat_phong_update;
DROP TRIGGER IF EXISTS trg_dat_phong_check_han_che_insert;
DROP TRIGGER IF EXISTS trg_dat_phong_check_han_che_update;
DROP TRIGGER IF EXISTS trg_dat_phong_check_trang_thai_insert;
DROP TRIGGER IF EXISTS trg_dat_phong_check_trang_thai_update;

-- 1. Kiem tra thoi gian dat phong khi them moi (RB29)
DELIMITER //

CREATE TRIGGER trg_dat_phong_check_thoi_gian_insert
BEFORE INSERT ON dat_phong
FOR EACH ROW
BEGIN
    DECLARE v_bat_dau DATETIME;
    DECLARE v_ket_thuc DATETIME;

    SELECT thoi_gian_bat_dau, thoi_gian_ket_thuc
    INTO v_bat_dau, v_ket_thuc
    FROM cuoc_hop
    WHERE ma_cuoc_hop = NEW.ma_cuoc_hop;

    IF NEW.trang_thai = 'DA_DAT'
       AND (
           NEW.thoi_gian_nhan_phong > v_bat_dau
           OR NEW.thoi_gian_tra_phong < v_ket_thuc
       ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Thoi gian dat phong phai bao phu thoi gian cuoc hop';
    END IF;
END//

DELIMITER ;

-- 2. Kiem tra thoi gian dat phong khi cap nhat (RB29)
DELIMITER //

CREATE TRIGGER trg_dat_phong_check_thoi_gian_update
BEFORE UPDATE ON dat_phong
FOR EACH ROW
BEGIN
    DECLARE v_bat_dau DATETIME;
    DECLARE v_ket_thuc DATETIME;

    SELECT thoi_gian_bat_dau, thoi_gian_ket_thuc
    INTO v_bat_dau, v_ket_thuc
    FROM cuoc_hop
    WHERE ma_cuoc_hop = NEW.ma_cuoc_hop;

    IF NEW.trang_thai = 'DA_DAT'
       AND (
           NEW.thoi_gian_nhan_phong > v_bat_dau
           OR NEW.thoi_gian_tra_phong < v_ket_thuc
       ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Thoi gian dat phong phai bao phu thoi gian cuoc hop';
    END IF;
END//

DELIMITER ;

-- 3. Kiem tra trung lich phong khi them moi (RB28)
DELIMITER //

CREATE TRIGGER trg_dat_phong_check_trung_lich_insert
BEFORE INSERT ON dat_phong
FOR EACH ROW
BEGIN
    IF NEW.trang_thai = 'DA_DAT' AND EXISTS (
        SELECT 1
        FROM dat_phong
        WHERE ma_phong = NEW.ma_phong
          AND trang_thai = 'DA_DAT'
          AND NEW.thoi_gian_nhan_phong < thoi_gian_tra_phong
          AND NEW.thoi_gian_tra_phong > thoi_gian_nhan_phong
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Phong da duoc dat trong khoang thoi gian nay';
    END IF;
END//

DELIMITER ;

-- 4. Kiem tra trung lich phong khi cap nhat (RB28)
DELIMITER //

CREATE TRIGGER trg_dat_phong_check_trung_lich_update
BEFORE UPDATE ON dat_phong
FOR EACH ROW
BEGIN
    IF NEW.trang_thai = 'DA_DAT' AND EXISTS (
        SELECT 1
        FROM dat_phong
        WHERE ma_phong = NEW.ma_phong
          AND trang_thai = 'DA_DAT'
          AND ma_dat_phong <> OLD.ma_dat_phong
          AND NEW.thoi_gian_nhan_phong < thoi_gian_tra_phong
          AND NEW.thoi_gian_tra_phong > thoi_gian_nhan_phong
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Phong da duoc dat trong khoang thoi gian nay';
    END IF;
END//

DELIMITER ;

-- 5. Kiem tra thoi gian dat phong khi cap nhat cuoc hop (RB29)
DELIMITER //

CREATE TRIGGER trg_cuoc_hop_check_dat_phong_update
BEFORE UPDATE ON cuoc_hop
FOR EACH ROW
BEGIN
    IF NEW.thoi_gian_bat_dau <> OLD.thoi_gian_bat_dau
       OR NEW.thoi_gian_ket_thuc <> OLD.thoi_gian_ket_thuc THEN

        IF EXISTS (
            SELECT 1
            FROM dat_phong
            WHERE ma_cuoc_hop = OLD.ma_cuoc_hop
              AND trang_thai = 'DA_DAT'
              AND (
                  thoi_gian_nhan_phong > NEW.thoi_gian_bat_dau
                  OR thoi_gian_tra_phong < NEW.thoi_gian_ket_thuc
              )
        ) THEN
            SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'Thoi gian dat phong khong bao phu thoi gian cuoc hop moi';
        END IF;

    END IF;
END//

DELIMITER ;

-- 6. Kiem tra han che dat phong khi them moi (mot phan RB31)
DELIMITER //

CREATE TRIGGER trg_dat_phong_check_han_che_insert
BEFORE INSERT ON dat_phong
FOR EACH ROW
BEGIN
    IF NEW.trang_thai = 'DA_DAT' AND EXISTS (
        SELECT 1
        FROM han_che_dat_phong
        WHERE ma_nguoi_dung = NEW.ma_nguoi_dat
          AND ma_phong = NEW.ma_phong
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Nguoi dung khong duoc phep dat phong nay';
    END IF;
END//

DELIMITER ;

-- 7. Kiem tra han che dat phong khi cap nhat (mot phan RB31)
DELIMITER //

CREATE TRIGGER trg_dat_phong_check_han_che_update
BEFORE UPDATE ON dat_phong
FOR EACH ROW
BEGIN
    IF NEW.trang_thai = 'DA_DAT' AND EXISTS (
        SELECT 1
        FROM han_che_dat_phong
        WHERE ma_nguoi_dung = NEW.ma_nguoi_dat
          AND ma_phong = NEW.ma_phong
    ) THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Nguoi dung khong duoc phep dat phong nay';
    END IF;
END//

DELIMITER ;

-- 8. Kiem tra trang thai phong khi them moi (RB28)
DELIMITER //

CREATE TRIGGER trg_dat_phong_check_trang_thai_insert
BEFORE INSERT ON dat_phong
FOR EACH ROW
BEGIN
    DECLARE v_trang_thai VARCHAR(20);

    SELECT trang_thai
    INTO v_trang_thai
    FROM phong_hop
    WHERE ma_phong = NEW.ma_phong;

    IF NEW.trang_thai = 'DA_DAT'
       AND v_trang_thai <> 'HOAT_DONG' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Phong khong o trang thai hoat dong, khong the dat';
    END IF;
END//

DELIMITER ;

-- 9. Kiem tra trang thai phong khi cap nhat (RB28)
DELIMITER //

CREATE TRIGGER trg_dat_phong_check_trang_thai_update
BEFORE UPDATE ON dat_phong
FOR EACH ROW
BEGIN
    DECLARE v_trang_thai VARCHAR(20);

    SELECT trang_thai
    INTO v_trang_thai
    FROM phong_hop
    WHERE ma_phong = NEW.ma_phong;

    IF NEW.trang_thai = 'DA_DAT'
       AND v_trang_thai <> 'HOAT_DONG' THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Phong khong o trang thai hoat dong, khong the dat';
    END IF;
END//

DELIMITER ;
