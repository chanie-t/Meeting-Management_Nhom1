-- ==========================================
-- DATABASE: QUAN LY LICH HOP
-- ==========================================

CREATE DATABASE IF NOT EXISTS quan_ly_lich_hop
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE quan_ly_lich_hop;

-- ==========================================
-- 1. DROP CAC BANG CU
-- ==========================================

SET FOREIGN_KEY_CHECKS = 0;

DROP TABLE IF EXISTS nguoi_tham_du;
DROP TABLE IF EXISTS thong_bao;
DROP TABLE IF EXISTS dat_thiet_bi;
DROP TABLE IF EXISTS dat_phong;
DROP TABLE IF EXISTS han_che_dat_phong;
DROP TABLE IF EXISTS cuoc_hop;
DROP TABLE IF EXISTS nguoi_dung;
DROP TABLE IF EXISTS thiet_bi;
DROP TABLE IF EXISTS phong_hop;
DROP TABLE IF EXISTS vai_tro;
DROP TABLE IF EXISTS phong_ban;

SET FOREIGN_KEY_CHECKS = 1;

-- ==========================================
-- 2. TAO CAC BANG DANH MUC
-- ==========================================

-- 2.1. Bang PHONG_BAN
CREATE TABLE phong_ban (
    ma_phong_ban INT AUTO_INCREMENT PRIMARY KEY,
    ten_phong_ban VARCHAR(100) NOT NULL UNIQUE,
    mo_ta VARCHAR(500) NULL,
    trang_thai TINYINT NOT NULL DEFAULT 1,
    ngay_tao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- 2.2. Bang VAI_TRO
CREATE TABLE vai_tro (
    ma_vai_tro INT AUTO_INCREMENT PRIMARY KEY,
    ten_vai_tro VARCHAR(50) NOT NULL UNIQUE,
    mo_ta VARCHAR(500) NULL,
    trang_thai TINYINT NOT NULL DEFAULT 1,
    ngay_tao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- 2.3. Bang PHONG_HOP
CREATE TABLE phong_hop (
    ma_phong INT AUTO_INCREMENT PRIMARY KEY,
    ten_phong VARCHAR(100) NOT NULL UNIQUE,
    vi_tri VARCHAR(150) NOT NULL,
    suc_chua INT NOT NULL,
    mo_ta VARCHAR(500) NULL,
    trang_thai VARCHAR(20) NOT NULL DEFAULT 'HOAT_DONG',
    ngay_tao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- 2.4. Bang THIET_BI
CREATE TABLE thiet_bi (
    ma_thiet_bi INT AUTO_INCREMENT PRIMARY KEY,
    ten_thiet_bi VARCHAR(100) NOT NULL,
    loai_thiet_bi VARCHAR(50) NOT NULL,
    so_serial VARCHAR(50) NULL UNIQUE,
    trang_thai VARCHAR(20) NOT NULL DEFAULT 'HOAT_DONG',
    vi_tri_luu_tru VARCHAR(100) NULL,
    mo_ta VARCHAR(500) NULL,
    ngay_cap_nhat DATETIME DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,
    ngay_tao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ==========================================
-- 3. TAO CAC BANG NGHIEP VU
-- ==========================================

-- 3.1. Bang DAT_THIET_BI
CREATE TABLE dat_thiet_bi (
    ma_dat_thiet_bi INT AUTO_INCREMENT PRIMARY KEY,
    ma_cuoc_hop INT NOT NULL,
    ma_thiet_bi INT NOT NULL,
    trang_thai VARCHAR(20) NOT NULL DEFAULT 'DA_DAT',
    thoi_gian_dat DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    ghi_chu VARCHAR(255) NULL
);

-- 3.2. Bang NGUOI_DUNG
CREATE TABLE nguoi_dung (
    ma_nguoi_dung INT AUTO_INCREMENT PRIMARY KEY,
    ma_phong_ban INT NOT NULL,
    ma_vai_tro INT NOT NULL,
    ho_ten VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    mat_khau VARCHAR(255) NOT NULL,
    so_dien_thoai VARCHAR(15) NULL,
    trang_thai TINYINT NOT NULL DEFAULT 1,
    ngay_tao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- 3.3. Bang CUOC_HOP
CREATE TABLE cuoc_hop (
    ma_cuoc_hop INT AUTO_INCREMENT PRIMARY KEY,
    tieu_de VARCHAR(255) NOT NULL,
    noi_dung TEXT NULL,
    thoi_gian_bat_dau DATETIME NOT NULL,
    thoi_gian_ket_thuc DATETIME NOT NULL,
    trang_thai VARCHAR(20) NOT NULL DEFAULT 'DA_LEN_LICH',
    ly_do_huy VARCHAR(500) NULL,
    loai_dinh_ky VARCHAR(20) NOT NULL DEFAULT 'KHONG',
    ma_cuoc_hop_goc INT NULL,
    ma_qr_checkin VARCHAR(100) NULL UNIQUE,
    ma_lich_ngoai VARCHAR(255) NULL,
    ma_nguoi_tao INT NOT NULL,
    ngay_tao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    ngay_cap_nhat DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP
);

-- 3.4. Bang NGUOI_THAM_DU
CREATE TABLE nguoi_tham_du (
    ma_cuoc_hop INT NOT NULL,
    ma_nguoi_dung INT NOT NULL,
    vai_tro_hop VARCHAR(20) NOT NULL DEFAULT 'THANH_VIEN',
    trang_thai_phan_hoi VARCHAR(20) NOT NULL DEFAULT 'CHO_XAC_NHAN',
    thoi_gian_phan_hoi DATETIME NULL,
    thoi_gian_checkin DATETIME NULL,
    thoi_gian_checkout DATETIME NULL,
    ngay_tao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (ma_cuoc_hop, ma_nguoi_dung)
);

-- 3.5. Bang THONG_BAO
CREATE TABLE thong_bao (
    ma_thong_bao INT AUTO_INCREMENT PRIMARY KEY,
    ma_nguoi_nhan INT NOT NULL,
    ma_cuoc_hop INT NULL,
    loai_thong_bao VARCHAR(20) NOT NULL,
    kenh_gui VARCHAR(10) NOT NULL DEFAULT 'CA_HAI',
    tieu_de VARCHAR(255) NOT NULL,
    noi_dung TEXT NOT NULL,
    thoi_gian_gui DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    da_doc TINYINT(1) NOT NULL DEFAULT 0
);

-- 3.6. Bang DAT_PHONG
CREATE TABLE dat_phong (
    ma_dat_phong INT AUTO_INCREMENT PRIMARY KEY,
    ma_cuoc_hop INT NOT NULL,
    ma_phong INT NOT NULL,
    ma_nguoi_dat INT NOT NULL,
    trang_thai VARCHAR(20) NOT NULL DEFAULT 'DA_DAT',
    ly_do_huy VARCHAR(500) NULL,
    ngay_tao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    thoi_gian_nhan_phong DATETIME NOT NULL,
    thoi_gian_tra_phong DATETIME NOT NULL
);

-- 3.7. Bang HAN_CHE_DAT_PHONG
CREATE TABLE han_che_dat_phong (
    ma_nguoi_dung INT NOT NULL,
    ma_phong INT NOT NULL,
    ly_do VARCHAR(255) NULL,
    ngay_tao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (ma_nguoi_dung, ma_phong)
);


-- ==========================================
-- 4. THEM CAC RANG BUOC KHOA NGOAI
-- ==========================================

-- 4.1. Khoa ngoai bang NGUOI_DUNG

ALTER TABLE nguoi_dung
ADD CONSTRAINT fk_nguoi_dung_phong_ban
FOREIGN KEY (ma_phong_ban)
REFERENCES phong_ban(ma_phong_ban)
ON UPDATE CASCADE
ON DELETE RESTRICT;

ALTER TABLE nguoi_dung
ADD CONSTRAINT fk_nguoi_dung_vai_tro
FOREIGN KEY (ma_vai_tro)
REFERENCES vai_tro(ma_vai_tro)
ON UPDATE CASCADE
ON DELETE RESTRICT;

-- 4.2. Khoa ngoai bang CUOC_HOP

ALTER TABLE cuoc_hop
ADD CONSTRAINT fk_cuoc_hop_nguoi_tao
FOREIGN KEY (ma_nguoi_tao)
REFERENCES nguoi_dung(ma_nguoi_dung)
ON UPDATE CASCADE
ON DELETE RESTRICT;

ALTER TABLE cuoc_hop
ADD CONSTRAINT fk_cuoc_hop_goc
FOREIGN KEY (ma_cuoc_hop_goc)
REFERENCES cuoc_hop(ma_cuoc_hop)
ON UPDATE CASCADE
ON DELETE SET NULL;

-- 4.3. Khoa ngoai bang NGUOI_THAM_DU

ALTER TABLE nguoi_tham_du
ADD CONSTRAINT fk_nguoi_tham_du_cuoc_hop
FOREIGN KEY (ma_cuoc_hop)
REFERENCES cuoc_hop(ma_cuoc_hop)
ON UPDATE CASCADE
ON DELETE CASCADE;

ALTER TABLE nguoi_tham_du
ADD CONSTRAINT fk_nguoi_tham_du_nguoi_dung
FOREIGN KEY (ma_nguoi_dung)
REFERENCES nguoi_dung(ma_nguoi_dung)
ON UPDATE CASCADE
ON DELETE RESTRICT;

-- 4.4. Khoa ngoai bang THONG_BAO

ALTER TABLE thong_bao
ADD CONSTRAINT fk_thong_bao_nguoi_nhan
FOREIGN KEY (ma_nguoi_nhan)
REFERENCES nguoi_dung(ma_nguoi_dung)
ON UPDATE CASCADE
ON DELETE CASCADE;

ALTER TABLE thong_bao
ADD CONSTRAINT fk_thong_bao_cuoc_hop
FOREIGN KEY (ma_cuoc_hop)
REFERENCES cuoc_hop(ma_cuoc_hop)
ON UPDATE CASCADE
ON DELETE SET NULL;

-- 4.5. Khoa ngoai bang DAT_PHONG

ALTER TABLE dat_phong
ADD CONSTRAINT fk_dat_phong_cuoc_hop
FOREIGN KEY (ma_cuoc_hop)
REFERENCES cuoc_hop(ma_cuoc_hop)
ON UPDATE CASCADE
ON DELETE RESTRICT;

ALTER TABLE dat_phong
ADD CONSTRAINT fk_dat_phong_phong_hop
FOREIGN KEY (ma_phong)
REFERENCES phong_hop(ma_phong)
ON UPDATE CASCADE
ON DELETE RESTRICT;

ALTER TABLE dat_phong
ADD CONSTRAINT fk_dat_phong_nguoi_dat
FOREIGN KEY (ma_nguoi_dat)
REFERENCES nguoi_dung(ma_nguoi_dung)
ON UPDATE CASCADE
ON DELETE RESTRICT;

-- 4.6. Khoa ngoai bang DAT_THIET_BI

ALTER TABLE dat_thiet_bi
ADD CONSTRAINT fk_dat_thiet_bi_cuoc_hop
FOREIGN KEY (ma_cuoc_hop)
REFERENCES cuoc_hop(ma_cuoc_hop)
ON UPDATE CASCADE
ON DELETE RESTRICT;

ALTER TABLE dat_thiet_bi
ADD CONSTRAINT fk_dat_thiet_bi_thiet_bi
FOREIGN KEY (ma_thiet_bi)
REFERENCES thiet_bi(ma_thiet_bi)
ON UPDATE CASCADE
ON DELETE RESTRICT;

-- 4.7. Khoa ngoai bang HAN_CHE_DAT_PHONG

ALTER TABLE han_che_dat_phong
ADD CONSTRAINT fk_han_che_dat_phong_nguoi_dung
FOREIGN KEY (ma_nguoi_dung)
REFERENCES nguoi_dung(ma_nguoi_dung)
ON UPDATE CASCADE
ON DELETE RESTRICT;

ALTER TABLE han_che_dat_phong
ADD CONSTRAINT fk_han_che_dat_phong_phong_hop
FOREIGN KEY (ma_phong)
REFERENCES phong_hop(ma_phong)
ON UPDATE CASCADE
ON DELETE RESTRICT;


-- ==========================================
-- 5. THEM CAC RANG BUOC CHECK
-- ==========================================

-- 5.1. Rang buoc bang PHONG_BAN

ALTER TABLE phong_ban
ADD CONSTRAINT chk_phong_ban_trang_thai
CHECK (trang_thai IN (0, 1));

-- 5.2. Rang buoc bang VAI_TRO

ALTER TABLE vai_tro
ADD CONSTRAINT chk_vai_tro_trang_thai
CHECK (trang_thai IN (0, 1));

-- 5.3. Rang buoc bang PHONG_HOP

ALTER TABLE phong_hop
ADD CONSTRAINT chk_phong_hop_suc_chua
CHECK (suc_chua > 0);

ALTER TABLE phong_hop
ADD CONSTRAINT chk_phong_hop_trang_thai
CHECK (trang_thai IN ('HOAT_DONG', 'BAO_TRI', 'NGUNG_SU_DUNG'));

-- 5.4. Rang buoc bang THIET_BI

ALTER TABLE thiet_bi
ADD CONSTRAINT chk_thiet_bi_trang_thai
CHECK (trang_thai IN ('HOAT_DONG', 'BAO_TRI', 'HU_HONG'));

-- 5.5. Rang buoc bang DAT_THIET_BI

ALTER TABLE dat_thiet_bi
ADD CONSTRAINT chk_dat_thiet_bi_trang_thai
CHECK (trang_thai IN ('DA_DAT', 'DANG_SU_DUNG', 'DA_TRA', 'DA_HUY'));

-- 5.6. Rang buoc bang NGUOI_DUNG

ALTER TABLE nguoi_dung
ADD CONSTRAINT chk_nguoi_dung_trang_thai
CHECK (trang_thai IN (0, 1));

-- 5.7. Rang buoc bang CUOC_HOP

ALTER TABLE cuoc_hop
ADD CONSTRAINT chk_cuoc_hop_thoi_gian
CHECK (thoi_gian_ket_thuc > thoi_gian_bat_dau);

ALTER TABLE cuoc_hop
ADD CONSTRAINT chk_cuoc_hop_trang_thai
CHECK (trang_thai IN (
    'DA_LEN_LICH',
    'DANG_DIEN_RA',
    'HOAN_THANH',
    'DA_HUY'
));

-- 5.8. Rang buoc loai dinh ky bang CUOC_HOP

ALTER TABLE cuoc_hop
ADD CONSTRAINT chk_cuoc_hop_loai_dinh_ky
CHECK (loai_dinh_ky IN (
    'KHONG',
    'HANG_TUAN',
    'HANG_THANG'
));

-- 5.9. Rang buoc ly do huy bang CUOC_HOP

ALTER TABLE cuoc_hop
ADD CONSTRAINT chk_cuoc_hop_ly_do_huy
CHECK (
    trang_thai <> 'DA_HUY'
    OR (
        ly_do_huy IS NOT NULL
        AND TRIM(ly_do_huy) <> ''
    )
);

-- 5.10. Rang buoc vai tro hop bang NGUOI_THAM_DU

ALTER TABLE nguoi_tham_du
ADD CONSTRAINT chk_nguoi_tham_du_vai_tro
CHECK (vai_tro_hop IN (
    'CHU_TRI',
    'THU_KY',
    'THANH_VIEN'
));

-- 5.11. Rang buoc trang thai phan hoi bang NGUOI_THAM_DU

ALTER TABLE nguoi_tham_du
ADD CONSTRAINT chk_nguoi_tham_du_trang_thai_phan_hoi
CHECK (trang_thai_phan_hoi IN (
    'CHO_XAC_NHAN',
    'DONG_Y',
    'TU_CHOI'
));

-- 5.12. Rang buoc thoi gian check-in/check-out bang NGUOI_THAM_DU

ALTER TABLE nguoi_tham_du
ADD CONSTRAINT chk_nguoi_tham_du_thoi_gian
CHECK (
    thoi_gian_checkout IS NULL
    OR (
        thoi_gian_checkin IS NOT NULL
        AND thoi_gian_checkout > thoi_gian_checkin
    )
);

-- 5.13. Rang buoc loai thong bao bang THONG_BAO

ALTER TABLE thong_bao
ADD CONSTRAINT chk_thong_bao_loai
CHECK (loai_thong_bao IN (
    'MOI_HOP',
    'NHAC_LICH',
    'CAP_NHAT',
    'HUY_HOP'
));

-- 5.14. Rang buoc kenh gui thong bao bang THONG_BAO

ALTER TABLE thong_bao
ADD CONSTRAINT chk_thong_bao_kenh_gui
CHECK (kenh_gui IN (
    'EMAIL',
    'APP',
    'CA_HAI'
));

-- 5.15. Rang buoc da_doc bang THONG_BAO

ALTER TABLE thong_bao
ADD CONSTRAINT chk_thong_bao_da_doc
CHECK (da_doc IN (0, 1));

-- 5.16. Rang buoc trang thai dat phong bang DAT_PHONG

ALTER TABLE dat_phong
ADD CONSTRAINT chk_dat_phong_trang_thai
CHECK (trang_thai IN (
    'DA_DAT',
    'DA_HUY'
));

-- 5.17. Rang buoc thoi gian dat phong bang DAT_PHONG

ALTER TABLE dat_phong
ADD CONSTRAINT chk_dat_phong_thoi_gian
CHECK (thoi_gian_tra_phong > thoi_gian_nhan_phong);

-- ==========================================
-- 6. CAC RANG BUOC NGHIEP VU BANG TRIGGER
-- ==========================================

-- 6.1. Kiem tra thoi gian dat phong khi them moi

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

-- 6.2. Kiem tra thoi gian dat phong khi cap nhat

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

-- 6.3. Kiem tra trung lich phong khi them moi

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

-- 6.4. Kiem tra trung lich phong khi cap nhat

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

-- 6.5. Kiem tra thoi gian dat phong khi cap nhat cuoc hop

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

-- 6.6. Kiem tra han che dat phong khi them moi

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

-- 6.7. Kiem tra han che dat phong khi cap nhat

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

-- 6.8. Kiem tra trang thai phong khi them moi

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

-- 6.9. Kiem tra trang thai phong khi cap nhat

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