
USE QuanLiHTStreaming
GO

--Nếu cần thay hết
drop table lichsuxem
drop table yeuthich
drop table trongphim
drop table theloaiphim
drop table tapphim
drop table NguoiThamGia
drop table TheLoai
drop table phim
drop table nguoidung

--========================================================
-- 1. Bảng người dùng
--========================================================

CREATE TABLE NguoiDung(
	MaND INT PRIMARY KEY,
	TaiKhoan VARCHAR(12) UNIQUE NOT NULL,
	MatKhau VARCHAR(12) NOT NULL,
	VaiTro VARCHAR(12),
	Ho NVARCHAR(30),
	Ten NVARCHAR(30),
	SinhNhat DATE,
	AnhTCN VARCHAR(100),
	Email VARCHAR(50),
	SDT VARCHAR(20),
	CHECK(VaiTro IN ('admin', 'client'))
)

CREATE UNIQUE INDEX UQ_NguoiDung_Email
ON NguoiDung(Email)
WHERE Email IS NOT NULL;

CREATE UNIQUE INDEX UQ_NguoiDung_SDT
ON NguoiDung(SDT)
WHERE SDT IS NOT NULL;

--========================================================
-- 2. Bảng phim
--========================================================

CREATE TABLE Phim(
	MaPhim INT PRIMARY KEY,
	TenGoc NVARCHAR(100) NOT NULL,
	TenTV NVARCHAR(100),
	AnhBia VARCHAR(100),
	NgaySX DATE,
	NhaSX NVARCHAR(100),
	MoTa NVARCHAR(255),
	IMDB DECIMAL(3, 1),
	LoaiPhim VARCHAR(10),
	CHECK(IMDB BETWEEN 0 AND 10),
	CHECK(LoaiPhim IN ('Le', 'Bo'))
)

--========================================================
-- 3. Bảng tập phim
--========================================================

CREATE TABLE TapPhim(
	MaTap INT PRIMARY KEY,
	MaPhim INT,
	Phan INT DEFAULT 1,
	Tap INT DEFAULT 1,
	ObjectKey VARCHAR(100),
	ThoiLuong INT,
	FOREIGN KEY (MaPhim) REFERENCES Phim (MaPhim),
	CHECK(ThoiLuong >= 0)
)

--========================================================
-- 4. Bảng thể loại
--========================================================

CREATE TABLE TheLoai(
	MaTheLoai INT PRIMARY KEY,
	Ten NVARCHAR(30)
)

--========================================================
-- 5. Bảng thể loại phim
--========================================================

CREATE TABLE TheLoaiPhim(
	MaPhim INT,
	MaTheLoai INT,
	FOREIGN KEY (MaPhim) REFERENCES Phim(MaPhim),
	FOREIGN KEY (MaTheLoai) REFERENCES TheLoai(MaTheLoai),
	PRIMARY KEY (MaPhim, MaTheLoai)
)

--========================================================
-- 6. Bảng người tham gia
--========================================================

CREATE TABLE NguoiThamGia(
	MaNTG INT PRIMARY KEY,
	Ho NVARCHAR(30),
	Ten NVARCHAR(30)
)

--========================================================
-- 7. Bảng trong phim
--========================================================

CREATE TABLE TrongPhim(
	MaPhim INT,
	MaNTG INT,
	VaiTro NVARCHAR(50),
	TenNV NVARCHAR(100),
	PRIMARY KEY (MaPhim, MaNTG, VaiTro),
	FOREIGN KEY (MaPhim) REFERENCES Phim(MaPhim),
	FOREIGN KEY (MaNTG) REFERENCES NguoiThamGia(MaNTG)
)

--========================================================
-- 8. Bảng yêu thích
--========================================================
CREATE TABLE YeuThich(
	MaND INT,
	MaPhim INT,
	PRIMARY KEY (MaND, MaPhim),
	FOREIGN KEY (MaND) REFERENCES NguoiDung(MaND),
	FOREIGN KEY (MaPhim) REFERENCES Phim(MaPhim)
)
--========================================================
-- 9. Bảng lịch sử xem
--========================================================

CREATE TABLE LichSuXem(
	MaLSX INT PRIMARY KEY,
	MaND INT,
	MaTap INT,
	SoPhut INT,
	FOREIGN KEY (MaND) REFERENCES NguoiDung(MaND),
	FOREIGN KEY (MaTap) REFERENCES TapPhim(MaTap),
	CHECK(Sophut >= 0)
)

