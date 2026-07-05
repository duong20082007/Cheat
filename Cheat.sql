-- 1. Tạo cơ sở dữ liệu
CREATE DATABASE QuanLyTourDuLich;
USE QuanLyTourDuLich;

-- 2. Viết câu lệnh SQL tạo bảng
CREATE TABLE HuongDanVien (
    MaHDV VARCHAR(10) PRIMARY KEY,
    HoTen NVARCHAR(100) NOT NULL,
    SoDienThoai VARCHAR(15)
);

CREATE TABLE KhachHang (
    MaKH VARCHAR(10) PRIMARY KEY,
    HoTen NVARCHAR(100) NOT NULL,
    NgaySinh DATE
);

CREATE TABLE TourDuLich (
    MaTour VARCHAR(10) PRIMARY KEY,
    TenTour NVARCHAR(200) NOT NULL,
    HocPhiGoc DECIMAL(15, 2),
    MaHDV VARCHAR(10),
    FOREIGN KEY (MaHDV) REFERENCES HuongDanVien(MaHDV)
);

CREATE TABLE DangKy (
    MaKH VARCHAR(10),
    MaTour VARCHAR(10),
    NgayDangKy DATE,
    SoTienThucNop DECIMAL(15, 2),
    TrangThai NVARCHAR(50),
    PRIMARY KEY (MaKH, MaTour),
    FOREIGN KEY (MaKH) REFERENCES KhachHang(MaKH),
    FOREIGN KEY (MaTour) REFERENCES TourDuLich(MaTour)
);

-- 3. Bổ sung ràng buộc cho bảng Tour du lịch (Học phí gốc > 0)
ALTER TABLE TourDuLich


ADD CONSTRAINT CHK_HocPhiGoc CHECK (HocPhiGoc > 0);

-- 1. Chèn dữ liệu mẫu (ít nhất 3 bản ghi cho mỗi bảng)
INSERT INTO HuongDanVien (MaHDV, HoTen, SoDienThoai) VALUES
('HDV01', N'Nguyễn Văn A', '0901234567'),
('HDV02', N'Trần Thị B', '0912345678'),
('HDV03', N'Lê Văn C', '0923456789');

INSERT INTO KhachHang (MaKH, HoTen, NgaySinh) VALUES
('KH01', N'Phạm Văn D', '1995-05-10'),
('KH02', N'Hoàng Thị E', '1998-08-20'),
('KH03', N'Đặng Văn F', '2000-12-05');

INSERT INTO TourDuLich (MaTour, TenTour, HocPhiGoc, MaHDV) VALUES
('T01', N'Khám phá Tây Bắc', 6000000, 'HDV01'),
('T02', N'Du lịch Phú Quốc', 8000000, 'HDV02'),
('T03', N'Trải nghiệm Đà Lạt', 5000000, 'HDV03');

INSERT INTO DangKy (MaKH, MaTour, NgayDangKy, SoTienThucNop, TrangThai) VALUES
('KH01', 'T01', '2026-05-01', 6000000, N'Chưa đạt'),
('KH02', 'T01', '2026-05-02', 5500000, N'Chưa đạt'),
('KH03', 'T02', '2026-05-03', 8000000, N'Đã hoàn thành chuyến đi'),
('KH01', 'T02', '2026-06-01', 7500000, N'Chưa đạt'),
('KH01', 'T03', '2026-06-15', 5000000, N'Chưa đạt');

-- 2. Cập nhật trạng thái thành 'Đã đạt' cho tất cả khách hàng đăng ký tour 'T01'
UPDATE DangKy
SET TrangThai = N'Đã đạt'
WHERE MaTour = 'T01';

-- 3. Xóa toàn bộ các bản ghi trong bảng Đăng ký có Trạng thái là 'Chưa đạt'
DELETE FROM DangKy
WHERE TrangThai = N'Chưa đạt';

-- 1. Hiển thị danh sách các tour du lịch (sắp xếp tăng dần theo Tên tour)
SELECT 
    T.MaTour, 
    T.TenTour, 
    T.HocPhiGoc, 
    H.HoTen AS HoTenHuongDanVien
FROM TourDuLich T
JOIN HuongDanVien H ON T.MaHDV = H.MaHDV
ORDER BY T.TenTour ASC;

-- 2. Thống kê tổng số tiền thực nộp thu được từ mỗi Tour (Lớn hơn 5,000,000, sắp xếp giảm dần)
SELECT 
    MaTour, 
    SUM(SoTienThucNop) AS TongTienThuDuoc
FROM DangKy
GROUP BY MaTour
HAVING SUM(SoTienThucNop) > 5000000
ORDER BY TongTienThuDuoc DESC;

-- 3. Tìm danh sách các Khách hàng đã đăng ký tham gia nhiều hơn 3 tour du lịch
SELECT 
    K.MaKH, 
    K.HoTen
FROM KhachHang K
JOIN DangKy D ON K.MaKH = D.MaKH
GROUP BY K.MaKH, K.HoTen
HAVING COUNT(D.MaTour) > 3;



-- ==============================================================
-- CÂU 2: LỆNH DDL (2.0 điểm)
-- ==============================================================

-- 1. Tạo cơ sở dữ liệu
CREATE DATABASE QuanLyBaoDuongXe;
USE QuanLyBaoDuongXe;

-- 2. Tạo các bảng (Bảng không chứa khóa ngoại tạo trước)
CREATE TABLE KyThuatVien (
    MaKTV VARCHAR(10) PRIMARY KEY,
    HoTen NVARCHAR(100) NOT NULL,
    SoDienThoai VARCHAR(15)
);

CREATE TABLE KhachHang (
    MaKH VARCHAR(10) PRIMARY KEY,
    HoTen NVARCHAR(100) NOT NULL,
    BienSoXe VARCHAR(20)
);

CREATE TABLE GoiBaoDuong (
    MaGoi VARCHAR(10) PRIMARY KEY,
    TenGoi NVARCHAR(200) NOT NULL,
    HocPhiGoc DECIMAL(15, 2),
    MaKTV VARCHAR(10),
    FOREIGN KEY (MaKTV) REFERENCES KyThuatVien(MaKTV)
);

CREATE TABLE DangKy (
    MaKH VARCHAR(10),
    MaGoi VARCHAR(10),
    NgayDangKy DATE,
    SoTienThucNop DECIMAL(15, 2),
    TrangThai NVARCHAR(50),
    PRIMARY KEY (MaKH, MaGoi),
    FOREIGN KEY (MaKH) REFERENCES KhachHang(MaKH),
    FOREIGN KEY (MaGoi) REFERENCES GoiBaoDuong(MaGoi)
);

-- 3. Bổ sung ràng buộc cho bảng Gói bảo dưỡng (Học phí gốc > 0)
ALTER TABLE GoiBaoDuong
ADD CONSTRAINT CHK_HocPhiGoc_Goi CHECK (HocPhiGoc > 0);


-- ==============================================================
-- CÂU 3: LỆNH DML CƠ BẢN (2.0 điểm)
-- ==============================================================

-- 1. Chèn dữ liệu mẫu (ít nhất 3 bản ghi cho mỗi bảng)
INSERT INTO KyThuatVien (MaKTV, HoTen, SoDienThoai) VALUES
('KTV01', N'Nguyễn Văn A', '0901111111'),
('KTV02', N'Trần Thị B', '0902222222'),
('KTV03', N'Lê Văn C', '0903333333');

INSERT INTO KhachHang (MaKH, HoTen, BienSoXe) VALUES
('KH01', N'Phạm Văn D', '29A-123.45'),
('KH02', N'Hoàng Thị E', '30F-567.89'),
('KH03', N'Đặng Văn F', '15C-987.65');

INSERT INTO GoiBaoDuong (MaGoi, TenGoi, HocPhiGoc, MaKTV) VALUES
('G01', N'Thay dầu định kỳ', 1500000, 'KTV01'),
('G02', N'Động cơ chuyên sâu', 8000000, 'KTV02'),
('G03', N'Bảo dưỡng phanh', 5500000, 'KTV03');

INSERT INTO DangKy (MaKH, MaGoi, NgayDangKy, SoTienThucNop, TrangThai) VALUES
('KH01', 'G01', '2026-05-01', 1500000, N'Chưa đạt'),
('KH02', 'G01', '2026-05-02', 1300000, N'Chưa đạt'),
('KH03', 'G02', '2026-05-03', 8000000, N'Đã hoàn thành dịch vụ'),
('KH01', 'G02', '2026-06-01', 7500000, N'Chưa đạt'),
('KH01', 'G03', '2026-06-15', 5000000, N'Chưa đạt');

-- 2. Cập nhật trạng thái thành 'Đã đạt' cho tất cả khách hàng đăng ký gói có mã là 'G01'
UPDATE DangKy
SET TrangThai = N'Đã đạt'
WHERE MaGoi = 'G01';

-- 3. Xóa toàn bộ các bản ghi trong bảng Đăng ký có Trạng thái hiện tại là 'Chưa đạt'
DELETE FROM DangKy
WHERE TrangThai = N'Chưa đạt';


-- ==============================================================
-- CÂU 4: TRUY VẤN DỮ LIỆU NÂNG CAO (3.0 điểm)
-- ==============================================================

-- 1. Hiển thị danh sách các gói bảo dưỡng (sắp xếp tăng dần theo Tên gói)
SELECT 
    G.MaGoi, 
    G.TenGoi, 
    G.HocPhiGoc, 
    K.HoTen AS HoTenKTVPhuTrach
FROM GoiBaoDuong G
JOIN KyThuatVien K ON G.MaKTV = K.MaKTV
ORDER BY G.TenGoi ASC;

-- 2. Thống kê tổng số tiền thực nộp thu được từ mỗi Gói bảo dưỡng (> 5.000.000, sắp xếp giảm dần)
SELECT 
    MaGoi, 
    SUM(SoTienThucNop) AS TongTienThuDuoc
FROM DangKy
GROUP BY MaGoi
HAVING SUM(SoTienThucNop) > 5000000
ORDER BY TongTienThuDuoc DESC;

-- 3. Tìm danh sách các Khách hàng đã đăng ký sử dụng nhiều hơn 3 gói bảo dưỡng tại trung tâm
SELECT 
    K.MaKH, 
    K.HoTen
FROM KhachHang K
JOIN DangKy D ON K.MaKH = D.MaKH
GROUP BY K.MaKH, K.HoTen
HAVING COUNT(D.MaGoi) > 3;
