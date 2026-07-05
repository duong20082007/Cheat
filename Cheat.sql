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


Dưới đây là lời giải chi tiết cho Đề số 03 môn Nhập môn công nghệ phần mềm. Bạn có thể sử dụng nội dung này để đưa vào file Word báo cáo của mình.

### Câu 1: Xác định các actor chính (2 điểm)

Từ mô tả bài toán, hệ thống có hai đối tượng chính tương tác trực tiếp:

1. **Học viên:** Người sử dụng hệ thống để tra cứu, tìm hiểu, đăng ký và theo dõi việc học của bản thân.
2. **Nhân viên trung tâm:** Người quản trị và vận hành các hoạt động liên quan đến khóa học và học viên trên hệ thống.

---

### Câu 2: Xác định các use case chính (2 điểm)

Dựa vào các hành động được liệt kê trong đề bài, ta xác định được các Use Case chính chia theo từng Actor như sau:

**Dành cho Actor Học viên:**

1. Tìm kiếm khóa học
2. Xem thông tin khóa học
3. Đăng ký khóa học
4. Theo dõi lịch học

**Dành cho Actor Nhân viên trung tâm:**
5. Thêm khóa học
6. Cập nhật thông tin khóa học
7. Xác nhận đăng ký (của học viên)

*(Lưu ý: Có thể bổ sung thêm use case "Đăng nhập" vì đây là hệ thống có quản lý dữ liệu cá nhân như lịch học, đăng ký, tuy nhiên đề không đề cập rõ thì chỉ cần liệt kê sát với mô tả là đủ điểm).*

---

### Câu 3: Vẽ Use Case Diagram (3 điểm)

*(Vì đề yêu cầu sử dụng phần mềm **Visual Paradigm** để vẽ, dưới đây là hướng dẫn chi tiết cách để bạn kéo thả các thành phần trong phần mềm sao cho chuẩn xác nhất)*

**1. Sơ đồ Use Case tổng quát toàn hệ thống:**

* **Actor:** Kéo 2 hình người tượng trưng cho `Học viên` (đặt bên trái) và `Nhân viên trung tâm` (đặt bên phải).
* **System Boundary:** Vẽ một khung hình chữ nhật ở giữa (System), đặt tên là `Hệ thống quản lý đăng ký khóa học`.
* **Use Case (các hình oval bên trong khung):**
* Kéo mũi tên (Association) từ `Học viên` chỉ vào các Use case: `Tìm kiếm khóa học`, `Xem thông tin khóa học`, `Đăng ký khóa học`, `Theo dõi lịch học`.
* Kéo mũi tên từ `Nhân viên trung tâm` chỉ vào các Use case: `Thêm khóa học`, `Cập nhật thông tin khóa học`, `Xác nhận đăng ký`.


* **Mối quan hệ mở rộng (Tùy chọn để điểm cao hơn):** Có thể vẽ mũi tên nét đứt `<<extend>>` từ `Xem thông tin khóa học` trỏ về `Tìm kiếm khóa học` (vì phải tìm kiếm mới xem được thông tin).

**2. Sơ đồ Use case cho hai use case chính ("Đăng ký khóa học" & "Xác nhận đăng ký"):**
Bạn vẽ một sơ đồ nhỏ gọn hơn chỉ tập trung vào 2 quy trình này.

* **Actor `Học viên**` --- (Association) ---> **Use Case `Đăng ký khóa học**`.
* **Actor `Nhân viên trung tâm**` --- (Association) ---> **Use Case `Xác nhận đăng ký**`.
* *Mối liên hệ:* Bạn có thể biểu diễn dữ liệu luân chuyển bằng cách ghi chú rằng `Xác nhận đăng ký` sẽ xử lý các yêu cầu được tạo ra từ `Đăng ký khóa học`.

---

### Câu 4: Viết mô tả chi tiết nghiệp vụ (3 điểm)

Dưới đây là kịch bản đặc tả (Use Case Specification) cho 2 use case theo đúng chuẩn kỹ nghệ phần mềm.

#### 1. Đặc tả Use Case: Đăng ký khóa học

* **Tên Use Case:** Đăng ký khóa học
* **Actor chính:** Học viên
* **Mục đích:** Cho phép học viên đăng ký tham gia một khóa học cụ thể trên hệ thống.
* **Tiền điều kiện (Pre-conditions):** Học viên đang xem thông tin chi tiết của một khóa học và khóa học đó vẫn còn hạn đăng ký/còn chỗ trống.
* **Luồng sự kiện chính (Basic Flow):**
1. Học viên nhấn vào nút "Đăng ký" trên trang thông tin khóa học.
2. Hệ thống hiển thị biểu mẫu xác nhận đăng ký (gồm tên khóa học, học phí, lịch học).
3. Học viên kiểm tra thông tin và nhấn "Xác nhận đăng ký".
4. Hệ thống lưu yêu cầu đăng ký của học viên vào CSDL với trạng thái là "Chờ xác nhận".
5. Hệ thống hiển thị thông báo "Đăng ký thành công, đang chờ trung tâm xác nhận" cho học viên.


* **Luồng sự kiện thay thế (Alternative Flow):**
* *Khóa học đã đầy:* Tại bước 1, nếu khóa học đã đủ số lượng, hệ thống ẩn nút "Đăng ký" hoặc thông báo "Khóa học đã hết chỗ" và không cho phép thực hiện bước tiếp theo.


* **Hậu điều kiện (Post-conditions):** Một bản ghi yêu cầu đăng ký mới được tạo trong hệ thống với trạng thái "Chờ xác nhận".

#### 2. Đặc tả Use Case: Xác nhận đăng ký

* **Tên Use Case:** Xác nhận đăng ký
* **Actor chính:** Nhân viên trung tâm
* **Mục đích:** Cho phép nhân viên kiểm tra và duyệt các yêu cầu đăng ký khóa học của học viên.
* **Tiền điều kiện (Pre-conditions):** Nhân viên trung tâm đã đăng nhập vào hệ thống quản lý. Tồn tại ít nhất một yêu cầu đăng ký đang ở trạng thái "Chờ xác nhận".
* **Luồng sự kiện chính (Basic Flow):**
1. Nhân viên truy cập vào chức năng "Quản lý đăng ký khóa học".
2. Hệ thống hiển thị danh sách các đăng ký đang "Chờ xác nhận".
3. Nhân viên chọn một yêu cầu đăng ký cụ thể để xem chi tiết thông tin (thông tin học viên, khóa học đã chọn).
4. Nhân viên chọn thao tác "Xác nhận".
5. Hệ thống cập nhật trạng thái của đăng ký đó từ "Chờ xác nhận" sang "Đã xác nhận" (hoặc "Thành công").
6. Hệ thống thêm học viên vào danh sách lớp của khóa học tương ứng.
7. (Tùy chọn) Hệ thống tự động gửi thông báo/email cho học viên về việc đăng ký đã được duyệt thành công.


* **Luồng sự kiện thay thế (Alternative Flow):**
* *Từ chối đăng ký:* Tại bước 4, nhân viên có thể chọn "Từ chối" (do lỗi hệ thống, học viên chưa đóng phí, v.v.). Hệ thống sẽ cập nhật trạng thái thành "Đã hủy" và yêu cầu nhân viên nhập lý do từ chối để gửi cho học viên.


* **Hậu điều kiện (Post-conditions):** Trạng thái yêu cầu đăng ký được cập nhật thành "Đã xác nhận". Danh sách lớp học được cập nhật thêm học viên mới.

---

*Đừng quên khi làm bài xong trên Word thì lưu file với cấu trúc tên đề bài đã yêu cầu: `[Mã_SV]_[Họ_tên]_[Đề_số_03].docx` nhé.*

