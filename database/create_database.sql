-- ==========================================
-- DATABASE: QUAN LY LICH HOP (SPRINT 1 - DDL)
-- Nhom 1 - Thuc tap sinh CodeGym
-- MySQL 8.0.16+ | utf8mb4_unicode_ci
-- Tong: 11 bang | 87 cot | 15 FK | 7 UQ | 21 CHECK
-- ==========================================

CREATE DATABASE IF NOT EXISTS quan_ly_lich_hop
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE quan_ly_lich_hop;

-- ==========================================
-- 1. DROP CAC BANG CU (THU TU NGUOC PHU THUOC)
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
-- 2. TAO CAC BANG DANH MUC (6 BANG - US32.2)
-- ==========================================

-- 2.1. Bang PHONG_BAN (5 cot)
CREATE TABLE phong_ban (
    ma_phong_ban INT AUTO_INCREMENT,
    ten_phong_ban VARCHAR(100) NOT NULL,
    mo_ta VARCHAR(500) NULL,
    trang_thai TINYINT NOT NULL DEFAULT 1,
    ngay_tao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT PK_phong_ban PRIMARY KEY (ma_phong_ban),
    CONSTRAINT UQ_phong_ban_ten_phong_ban UNIQUE (ten_phong_ban)
);

-- 2.2. Bang VAI_TRO (5 cot)
CREATE TABLE vai_tro (
    ma_vai_tro INT AUTO_INCREMENT,
    ten_vai_tro VARCHAR(50) NOT NULL,
    mo_ta VARCHAR(500) NULL,
    trang_thai TINYINT NOT NULL DEFAULT 1,
    ngay_tao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT PK_vai_tro PRIMARY KEY (ma_vai_tro),
    CONSTRAINT UQ_vai_tro_ten_vai_tro UNIQUE (ten_vai_tro)
);

-- 2.3. Bang NGUOI_DUNG (9 cot)
CREATE TABLE nguoi_dung (
    ma_nguoi_dung INT AUTO_INCREMENT,
    ma_phong_ban INT NOT NULL,
    ma_vai_tro INT NOT NULL,
    ho_ten VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL,
    mat_khau VARCHAR(255) NOT NULL,
    so_dien_thoai VARCHAR(15) NULL,
    trang_thai TINYINT NOT NULL DEFAULT 1,
    ngay_tao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT PK_nguoi_dung PRIMARY KEY (ma_nguoi_dung),
    CONSTRAINT UQ_nguoi_dung_email UNIQUE (email)
);

-- 2.4. Bang PHONG_HOP (7 cot)
CREATE TABLE phong_hop (
    ma_phong INT AUTO_INCREMENT,
    ten_phong VARCHAR(100) NOT NULL,
    vi_tri VARCHAR(150) NOT NULL,
    suc_chua INT NOT NULL,
    mo_ta VARCHAR(500) NULL,
    trang_thai VARCHAR(20) NOT NULL DEFAULT 'HOAT_DONG',
    ngay_tao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT PK_phong_hop PRIMARY KEY (ma_phong),
    CONSTRAINT UQ_phong_hop_ten_phong UNIQUE (ten_phong)
);

-- 2.5. Bang THIET_BI (9 cot)
CREATE TABLE thiet_bi (
    ma_thiet_bi INT AUTO_INCREMENT,
    ten_thiet_bi VARCHAR(100) NOT NULL,
    loai_thiet_bi VARCHAR(50) NOT NULL,
    so_serial VARCHAR(50) NULL,
    trang_thai VARCHAR(20) NOT NULL DEFAULT 'HOAT_DONG',
    vi_tri_luu_tru VARCHAR(100) NULL,
    mo_ta VARCHAR(500) NULL,
    ngay_cap_nhat DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,
    ngay_tao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT PK_thiet_bi PRIMARY KEY (ma_thiet_bi),
    CONSTRAINT UQ_thiet_bi_so_serial UNIQUE (so_serial)
);

-- 2.6. Bang HAN_CHE_DAT_PHONG (4 cot - PK ghep)
CREATE TABLE han_che_dat_phong (
    ma_nguoi_dung INT NOT NULL,
    ma_phong INT NOT NULL,
    ly_do VARCHAR(500) NULL,
    ngay_tao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT PK_han_che_dat_phong PRIMARY KEY (ma_nguoi_dung, ma_phong)
);

-- ==========================================
-- 3. TAO CAC BANG NGHIEP VU (5 BANG - US32.3)
-- ==========================================

-- 3.1. Bang CUOC_HOP (15 cot)
CREATE TABLE cuoc_hop (
    ma_cuoc_hop INT AUTO_INCREMENT,
    ma_nguoi_tao INT NOT NULL,
    ma_cuoc_hop_goc INT NULL,
    tieu_de VARCHAR(255) NOT NULL,
    noi_dung TEXT NULL,
    thoi_gian_bat_dau DATETIME NOT NULL,
    thoi_gian_ket_thuc DATETIME NOT NULL,
    trang_thai VARCHAR(20) NOT NULL DEFAULT 'DA_LEN_LICH',
    ly_do_huy VARCHAR(500) NULL,
    loai_dinh_ky VARCHAR(20) NOT NULL DEFAULT 'KHONG',
    ngay_ket_thuc_lap DATE NULL,
    ma_qr_checkin VARCHAR(100) NULL,
    ma_lich_ngoai VARCHAR(255) NULL,
    ngay_tao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    ngay_cap_nhat DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
        ON UPDATE CURRENT_TIMESTAMP,
    CONSTRAINT PK_cuoc_hop PRIMARY KEY (ma_cuoc_hop),
    CONSTRAINT UQ_cuoc_hop_ma_qr_checkin UNIQUE (ma_qr_checkin)
);

-- 3.2. Bang NGUOI_THAM_DU (9 cot - PK ghep)
CREATE TABLE nguoi_tham_du (
    ma_cuoc_hop INT NOT NULL,
    ma_nguoi_dung INT NOT NULL,
    vai_tro_hop VARCHAR(20) NOT NULL DEFAULT 'THANH_VIEN',
    ma_chu_tri TINYINT GENERATED ALWAYS AS (
        CASE WHEN vai_tro_hop = 'NGUOI_CHU_TRI' THEN 1 ELSE NULL END
    ) STORED,
    trang_thai_phan_hoi VARCHAR(20) NOT NULL DEFAULT 'CHO_XAC_NHAN',
    thoi_gian_phan_hoi DATETIME NULL,
    thoi_gian_checkin DATETIME NULL,
    thoi_gian_checkout DATETIME NULL,
    ngay_tao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT PK_nguoi_tham_du PRIMARY KEY (ma_cuoc_hop, ma_nguoi_dung),
    CONSTRAINT UQ_nguoi_tham_du_mot_chu_tri UNIQUE (ma_cuoc_hop, ma_chu_tri)
);

-- 3.3. Bang DAT_PHONG (9 cot)
CREATE TABLE dat_phong (
    ma_dat_phong INT AUTO_INCREMENT,
    ma_cuoc_hop INT NOT NULL,
    ma_phong INT NOT NULL,
    ma_nguoi_dat INT NOT NULL,
    thoi_gian_nhan_phong DATETIME NOT NULL,
    thoi_gian_tra_phong DATETIME NOT NULL,
    trang_thai VARCHAR(20) NOT NULL DEFAULT 'DA_DAT',
    ly_do_huy VARCHAR(500) NULL,
    ngay_tao DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT PK_dat_phong PRIMARY KEY (ma_dat_phong)
);

-- 3.4. Bang DAT_THIET_BI (6 cot)
CREATE TABLE dat_thiet_bi (
    ma_dat_thiet_bi INT AUTO_INCREMENT,
    ma_cuoc_hop INT NOT NULL,
    ma_thiet_bi INT NOT NULL,
    trang_thai VARCHAR(20) NOT NULL DEFAULT 'DA_DAT',
    thoi_gian_dat DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    ghi_chu VARCHAR(500) NULL,
    CONSTRAINT PK_dat_thiet_bi PRIMARY KEY (ma_dat_thiet_bi)
);

-- 3.5. Bang THONG_BAO (9 cot)
CREATE TABLE thong_bao (
    ma_thong_bao INT AUTO_INCREMENT,
    ma_nguoi_nhan INT NOT NULL,
    ma_cuoc_hop INT NULL,
    loai_thong_bao VARCHAR(20) NOT NULL,
    kenh_gui VARCHAR(20) NOT NULL DEFAULT 'CA_HAI',
    tieu_de VARCHAR(255) NOT NULL,
    noi_dung TEXT NOT NULL,
    thoi_gian_gui DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    da_doc TINYINT NOT NULL DEFAULT 0,
    CONSTRAINT PK_thong_bao PRIMARY KEY (ma_thong_bao)
);

-- ==========================================
-- 4. THEM 15 RANG BUOC KHOA NGOAI (US32.4)
-- Quy uoc: FK_<bang_con>_<ten_cot_fk>
-- Chinh sach ON DELETE: RESTRICT (bao ve lich su),
-- SET NULL cho 2 FK cho phep NULL; ON UPDATE CASCADE
-- ==========================================

-- 4.1. Khoa ngoai bang NGUOI_DUNG (2 FK)
ALTER TABLE nguoi_dung
ADD CONSTRAINT FK_nguoi_dung_ma_phong_ban
FOREIGN KEY (ma_phong_ban)
REFERENCES phong_ban(ma_phong_ban)
ON DELETE RESTRICT
ON UPDATE CASCADE;

ALTER TABLE nguoi_dung
ADD CONSTRAINT FK_nguoi_dung_ma_vai_tro
FOREIGN KEY (ma_vai_tro)
REFERENCES vai_tro(ma_vai_tro)
ON DELETE RESTRICT
ON UPDATE CASCADE;

-- 4.2. Khoa ngoai bang CUOC_HOP (2 FK)
ALTER TABLE cuoc_hop
ADD CONSTRAINT FK_cuoc_hop_ma_nguoi_tao
FOREIGN KEY (ma_nguoi_tao)
REFERENCES nguoi_dung(ma_nguoi_dung)
ON DELETE RESTRICT
ON UPDATE CASCADE;

ALTER TABLE cuoc_hop
ADD CONSTRAINT FK_cuoc_hop_ma_cuoc_hop_goc
FOREIGN KEY (ma_cuoc_hop_goc)
REFERENCES cuoc_hop(ma_cuoc_hop)
ON DELETE SET NULL
ON UPDATE CASCADE;

-- 4.3. Khoa ngoai bang NGUOI_THAM_DU (2 FK)
ALTER TABLE nguoi_tham_du
ADD CONSTRAINT FK_nguoi_tham_du_ma_cuoc_hop
FOREIGN KEY (ma_cuoc_hop)
REFERENCES cuoc_hop(ma_cuoc_hop)
ON DELETE RESTRICT
ON UPDATE CASCADE;

ALTER TABLE nguoi_tham_du
ADD CONSTRAINT FK_nguoi_tham_du_ma_nguoi_dung
FOREIGN KEY (ma_nguoi_dung)
REFERENCES nguoi_dung(ma_nguoi_dung)
ON DELETE RESTRICT
ON UPDATE CASCADE;

-- 4.4. Khoa ngoai bang THONG_BAO (2 FK)
ALTER TABLE thong_bao
ADD CONSTRAINT FK_thong_bao_ma_nguoi_nhan
FOREIGN KEY (ma_nguoi_nhan)
REFERENCES nguoi_dung(ma_nguoi_dung)
ON DELETE RESTRICT
ON UPDATE CASCADE;

ALTER TABLE thong_bao
ADD CONSTRAINT FK_thong_bao_ma_cuoc_hop
FOREIGN KEY (ma_cuoc_hop)
REFERENCES cuoc_hop(ma_cuoc_hop)
ON DELETE SET NULL
ON UPDATE CASCADE;

-- 4.5. Khoa ngoai bang DAT_PHONG (3 FK)
ALTER TABLE dat_phong
ADD CONSTRAINT FK_dat_phong_ma_cuoc_hop
FOREIGN KEY (ma_cuoc_hop)
REFERENCES cuoc_hop(ma_cuoc_hop)
ON DELETE RESTRICT
ON UPDATE CASCADE;

ALTER TABLE dat_phong
ADD CONSTRAINT FK_dat_phong_ma_phong
FOREIGN KEY (ma_phong)
REFERENCES phong_hop(ma_phong)
ON DELETE RESTRICT
ON UPDATE CASCADE;

ALTER TABLE dat_phong
ADD CONSTRAINT FK_dat_phong_ma_nguoi_dat
FOREIGN KEY (ma_nguoi_dat)
REFERENCES nguoi_dung(ma_nguoi_dung)
ON DELETE RESTRICT
ON UPDATE CASCADE;

-- 4.6. Khoa ngoai bang DAT_THIET_BI (2 FK)
ALTER TABLE dat_thiet_bi
ADD CONSTRAINT FK_dat_thiet_bi_ma_cuoc_hop
FOREIGN KEY (ma_cuoc_hop)
REFERENCES cuoc_hop(ma_cuoc_hop)
ON DELETE RESTRICT
ON UPDATE CASCADE;

ALTER TABLE dat_thiet_bi
ADD CONSTRAINT FK_dat_thiet_bi_ma_thiet_bi
FOREIGN KEY (ma_thiet_bi)
REFERENCES thiet_bi(ma_thiet_bi)
ON DELETE RESTRICT
ON UPDATE CASCADE;

-- 4.7. Khoa ngoai bang HAN_CHE_DAT_PHONG (2 FK)
ALTER TABLE han_che_dat_phong
ADD CONSTRAINT FK_han_che_dat_phong_ma_nguoi_dung
FOREIGN KEY (ma_nguoi_dung)
REFERENCES nguoi_dung(ma_nguoi_dung)
ON DELETE RESTRICT
ON UPDATE CASCADE;

ALTER TABLE han_che_dat_phong
ADD CONSTRAINT FK_han_che_dat_phong_ma_phong
FOREIGN KEY (ma_phong)
REFERENCES phong_hop(ma_phong)
ON DELETE RESTRICT
ON UPDATE CASCADE;

-- ==========================================
-- 5. THEM 20 RANG BUOC CHECK (US32.4 - RB07..RB25, RB35)
-- Quy uoc: CK_<ten_bang>_<ten_cot_hoac_nghiep_vu>
-- ==========================================

-- 5.1. Bang PHONG_BAN (RB12)
ALTER TABLE phong_ban
ADD CONSTRAINT CK_phong_ban_trang_thai
CHECK (trang_thai IN (0, 1));

-- 5.2. Bang VAI_TRO (RB13)
ALTER TABLE vai_tro
ADD CONSTRAINT CK_vai_tro_trang_thai
CHECK (trang_thai IN (0, 1));

-- 5.3. Bang NGUOI_DUNG (RB14)
ALTER TABLE nguoi_dung
ADD CONSTRAINT CK_nguoi_dung_trang_thai
CHECK (trang_thai IN (0, 1));

-- 5.4. Bang PHONG_HOP (RB07, RB22)
ALTER TABLE phong_hop
ADD CONSTRAINT CK_phong_hop_suc_chua
CHECK (suc_chua > 0);

ALTER TABLE phong_hop
ADD CONSTRAINT CK_phong_hop_trang_thai
CHECK (trang_thai IN ('HOAT_DONG', 'BAO_TRI', 'NGUNG_SU_DUNG'));

-- 5.5. Bang THIET_BI (RB24)
ALTER TABLE thiet_bi
ADD CONSTRAINT CK_thiet_bi_trang_thai
CHECK (trang_thai IN ('HOAT_DONG', 'BAO_TRI', 'HU_HONG'));

-- 5.6. Bang CUOC_HOP (RB08, RB15, RB16, RB11)
ALTER TABLE cuoc_hop
ADD CONSTRAINT CK_cuoc_hop_thoi_gian
CHECK (thoi_gian_ket_thuc > thoi_gian_bat_dau);

ALTER TABLE cuoc_hop
ADD CONSTRAINT CK_cuoc_hop_trang_thai
CHECK (trang_thai IN ('DA_LEN_LICH', 'DANG_DIEN_RA', 'HOAN_THANH', 'DA_HUY'));

ALTER TABLE cuoc_hop
ADD CONSTRAINT CK_cuoc_hop_loai_dinh_ky
CHECK (loai_dinh_ky IN ('KHONG', 'HANG_TUAN', 'HANG_THANG'));

ALTER TABLE cuoc_hop
ADD CONSTRAINT CK_cuoc_hop_cau_hinh_lap
CHECK (
    (loai_dinh_ky = 'KHONG' AND ngay_ket_thuc_lap IS NULL)
    OR
    (
        loai_dinh_ky IN ('HANG_TUAN', 'HANG_THANG')
        AND ngay_ket_thuc_lap IS NOT NULL
        AND ngay_ket_thuc_lap >= DATE(thoi_gian_bat_dau)
    )
);

ALTER TABLE cuoc_hop
ADD CONSTRAINT CK_cuoc_hop_ly_do_huy
CHECK (
    trang_thai <> 'DA_HUY'
    OR (ly_do_huy IS NOT NULL AND CHAR_LENGTH(TRIM(ly_do_huy)) > 0)
);

-- 5.7. Bang NGUOI_THAM_DU (RB17, RB18, RB10)
ALTER TABLE nguoi_tham_du
ADD CONSTRAINT CK_nguoi_tham_du_vai_tro_hop
CHECK (vai_tro_hop IN ('NGUOI_CHU_TRI', 'THU_KY', 'THANH_VIEN'));

ALTER TABLE nguoi_tham_du
ADD CONSTRAINT CK_nguoi_tham_du_trang_thai_phan_hoi
CHECK (trang_thai_phan_hoi IN ('CHO_XAC_NHAN', 'DONG_Y', 'TU_CHOI'));

ALTER TABLE nguoi_tham_du
ADD CONSTRAINT CK_nguoi_tham_du_checkin_checkout
CHECK (
    thoi_gian_checkout IS NULL
    OR (thoi_gian_checkin IS NOT NULL AND thoi_gian_checkout > thoi_gian_checkin)
);

-- 5.8. Bang DAT_PHONG (RB09, RB23, RB35)
ALTER TABLE dat_phong
ADD CONSTRAINT CK_dat_phong_thoi_gian
CHECK (thoi_gian_tra_phong > thoi_gian_nhan_phong);

ALTER TABLE dat_phong
ADD CONSTRAINT CK_dat_phong_trang_thai
CHECK (trang_thai IN ('DA_DAT', 'DA_HUY'));

ALTER TABLE dat_phong
ADD CONSTRAINT CK_dat_phong_ly_do_huy
CHECK (
    trang_thai <> 'DA_HUY'
    OR (ly_do_huy IS NOT NULL AND CHAR_LENGTH(TRIM(ly_do_huy)) > 0)
);

-- 5.9. Bang DAT_THIET_BI (RB25)
ALTER TABLE dat_thiet_bi
ADD CONSTRAINT CK_dat_thiet_bi_trang_thai
CHECK (trang_thai IN ('DA_DAT', 'DANG_SU_DUNG', 'DA_TRA', 'DA_HUY'));

-- 5.10. Bang THONG_BAO (RB19, RB20, RB21)
ALTER TABLE thong_bao
ADD CONSTRAINT CK_thong_bao_loai_thong_bao
CHECK (loai_thong_bao IN ('MOI_HOP', 'NHAC_LICH', 'CAP_NHAT', 'HUY_HOP'));

ALTER TABLE thong_bao
ADD CONSTRAINT CK_thong_bao_kenh_gui
CHECK (kenh_gui IN ('EMAIL', 'APP', 'CA_HAI'));

ALTER TABLE thong_bao
ADD CONSTRAINT CK_thong_bao_da_doc
CHECK (da_doc IN (0, 1));

-- ==========================================
-- 6. VIEW DIEM DANH - TINH VANG (US32.8 / US32.4 - RB39)
-- Khong luu cot "vang": moi lan SELECT, View tu tinh theo gio hien tai.
-- Thu tu CASE: hop huy -> tu choi -> co mat -> vang -> chua den
-- ==========================================

DROP VIEW IF EXISTS v_diem_danh;

CREATE VIEW v_diem_danh AS
SELECT
    ntd.ma_cuoc_hop,
    ch.tieu_de,
    ch.thoi_gian_bat_dau,
    ch.thoi_gian_ket_thuc,
    ntd.ma_nguoi_dung,
    ntd.vai_tro_hop,
    ntd.trang_thai_phan_hoi,
    ntd.thoi_gian_checkin,
    ntd.thoi_gian_checkout,
    CASE
        WHEN ch.trang_thai = 'DA_HUY'                          THEN 'CUOC_HOP_HUY'
        WHEN ntd.trang_thai_phan_hoi = 'TU_CHOI'               THEN 'TU_CHOI'
        WHEN ntd.thoi_gian_checkin IS NOT NULL                 THEN 'CO_MAT'
        WHEN NOW() > ch.thoi_gian_bat_dau + INTERVAL 15 MINUTE THEN 'VANG'
        ELSE 'CHUA_DEN'
    END AS trang_thai_diem_danh
FROM nguoi_tham_du ntd
JOIN cuoc_hop ch ON ch.ma_cuoc_hop = ntd.ma_cuoc_hop;
