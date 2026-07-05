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
