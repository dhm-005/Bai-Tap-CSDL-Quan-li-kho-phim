--NOTE: 25 câu truy vấn cả delete update các kiểu


select N'1. Bảng Người dùng - 15 bản ghi' 'DuLieu'
select * from NguoiDung
select N'2. Bảng Phim - 15 bản ghi' 'DuLieu'
select * from Phim
select N'3. Bảng Tập phim - 30 bản ghi' 'DuLieu'
select * from TapPhim
select N'4. Bảng Thể loại - 7 bản ghi' 'DuLieu'
select * from TheLoai
select N'5. Bảng Thể loại phim - 20 bản ghi' 'DuLieu'
select * from TheLoaiPhim
select N'6. Bảng Người tham gia - 20 bản ghi' 'DuLieu'
select * from NguoiThamGia
select N'7. Bảng Trong phim - 20 bản ghi' 'DuLieu'
select * from TrongPhim
select N'8. Bảng Yêu thích - 29 bản ghi' 'DuLieu'
select * from YeuThich
select N'9. Bảng Lịch sử xem - 26 bản ghi' 'DuLieu'
select * from LichSuXem

--========================================================
-- I. Truy vấn hiển thị thông tin 10
-- II. Truy vấn thêm 5
-- II. Truy vấn cập nhật 5
-- III. Truy vấn xóa dữ liệu 5
--========================================================

--========================================================
-- I.1. Phim sản xuất năm 2018
--========================================================

SELECT * 
FROM Phim 
WHERE YEAR(NgaySX) = 2018

--========================================================
-- I.2. Người dùng đã có SDT hoặc email
--========================================================

SELECT *
FROM NguoiDung
WHERE SDT IS NOT NULL OR Email IS NOT NULL

--========================================================
-- I.3. Phim bộ xếp theo ngày sản xuất gần đây nhất
--========================================================

SELECT *
FROM Phim
WHERE LoaiPhim = 'Bo'
ORDER BY NgaySX DESC

--========================================================
-- I.4. Phim thuộc thể loại 'Hành động' hoặc 
-- 'Tâm lý – xã hội' và có điểm IMDB < 8.5
--========================================================

SELECT DISTINCT p.*
FROM Phim p
JOIN TheLoaiPhim tlp
	ON p.MaPhim = tlp.MaPhim
JOIN TheLoai t
	ON tlp.MaTheLoai = t.MaTheLoai
WHERE (t.Ten = N'Hành động' OR t.Ten = N'Tâm lý – xã hội') 
	AND p.IMDB < 8.5

--========================================================
-- I.5. Thể loại của phim mới nhất 
-- có nhà sản xuất là ‘Sony’
--========================================================

SELECT DISTINCT t.Ten
FROM TheLoai t
JOIN TheLoaiPhim tp
ON t.MaTheLoai = tp.MaTheLoai
JOIN 
(SELECT TOP 1 *
FROM Phim
WHERE NhaSX = 'Sony') p2
ON tp.MaPhim = p2.MaPhim

--========================================================
-- I.6. Người dùng đã yêu thích 
-- phim có 'Chris Evans' tham gia
--========================================================

SELECT nd.*, p.TenGoc, p.TenTV
FROM NguoiDung nd
JOIN YeuThich yt
	ON nd.MaND = yt.MaND
JOIN Phim p
	ON yt.MaPhim = p.MaPhim
JOIN TrongPhim tp
	ON p.MaPhim = tp.MaPhim
JOIN NguoiThamGia n2
	ON tp.MaNTG = n2.MaNTG
WHERE CONCAT(n2.Ho, ' ', n2.Ten) = 'Chris Evans'

--========================================================
-- I.7. Thống kê lịch sử xem của người dùng 
-- có tên tài khoản là 'user7'
--========================================================

SELECT l.*
FROM lichsuxem l
JOIN NguoiDung nd
ON nd.MaND = l.MaND
WHERE nd.TaiKhoan = 'user7'

--========================================================
-- I.8. Phim hiện có số tập phim > 3
--========================================================

SELECT p.MaPhim, p.tenGoc, p.TenTV, COUNT(tp.MaTap) AS SoTapPhim
FROM Phim p
JOIN TapPhim tp
	ON p.MaPhim = tp.MaPhim
GROUP BY p.MaPhim, p.tenGoc, p.TenTV
HAVING COUNT(tp.MaTap) > 3

--========================================================
-- I.9. Phim có mã phim ‘25’, bao gồm cả số tập sẵn có
--========================================================

SELECT p.MaPhim, p.TenGoc, p.TenTV, p.MoTa,
       COUNT(tp.MaTap) AS SoTap
FROM Phim p
JOIN TapPhim tp
    ON tp.MaPhim = p.MaPhim
WHERE p.MaPhim = 25
GROUP BY p.MaPhim, p.TenGoc,p.TenTV, p.MoTa;

--========================================================
-- I.10. Tên và 1 người tham gia của phim 
-- có điểm IMDB cao nhất
--========================================================

SELECT t1.TenGoc AS [Kết quả]
FROM 
(SELECT TOP 1 p.TenGoc
FROM Phim p
ORDER BY p.IMDB DESC) t1

UNION

SELECT HoTen AS [Kết quả]
FROM
(SELECT TOP 1 CONCAT(ntg.Ho, ' ', ntg.Ten) HoTen
FROM NguoiThamGia ntg
JOIN TrongPhim tp
	ON ntg.MaNTG = tp.MaNTG
JOIN Phim p
	ON tp.MaPhim = p.MaPhim
ORDER BY p.IMDB DESC) t2

select '============================================================================'
select '============================================================================'
select '============================================================================'

--========================================================
-- II.1. Thêm phim mới tên 'Avatar: Fire and Ash',
-- ngày sản xuất 1/8 năm ngoái, 
-- là phim lẻ
--========================================================

INSERT INTO Phim (MaPhim, TenGoc, NgaySX, LoaiPhim)
VALUES ( 36, 'Avatar: Fire and Ash', CONCAT(YEAR(CURRENT_DATE) - 1, '-8-1'), 'Le') ;

select * from phim

--========================================================
-- II.2. Thêm tập phim cho phim mới
-- thời lượng 192 phút
-- object key: avatar_v4_faa.mp4
--========================================================

INSERT INTO TapPhim(MaTap, MaPhim, ObjectKey, ThoiLuong)
SELECT 61, p.MaPhim, 'avatar_v4_faa.mp4', 192
FROM Phim p WHERE p.TenGoc = 'Avatar: Fire and Ash'

select * from tapphim

--========================================================
-- II.3. Thêm người tham gia 'Zoe Saldaña' nếu chưa có
--========================================================

INSERT INTO NguoiThamGia(MaNTG, Ho, Ten)
SELECT 81, 'Saldaña', 'Zoe'
WHERE NOT EXISTS(
	SELECT 1
	FROM NguoiThamGia ntg
	WHERE Ho = 'Saldaña' AND Ten = 'Zoe'
)

select * from NguoiThamGia
--========================================================
-- II.4. Thêm quan hệ người tham gia phim
--========================================================

INSERT INTO TrongPhim(MaNTG, MaPhim, VaiTro, TenNV)
VALUES (81, 36, N'Diễn Viên', N'Neytiri');

select * from trongphim
--========================================================
-- II.5. Người dùng 'user6' yêu thích phim mới nhất
--========================================================

INSERT INTO YeuThich(MaND, MaPhim)
SELECT TOP 1 nd.MaND, p.MaPhim
FROM NguoiDung nd, Phim p
WHERE nd.TaiKhoan = 'user6'
ORDER BY p.NgaySX DESC

select * from YeuThich
delete from YeuThich
where mand = 16 and maphim = 36

select '============================================================================'
select '============================================================================'
select '============================================================================'

--=============================================
-- III.1. Cập nhật AnhTCN cho người dùng 'user9'
--=============================================

UPDATE NguoiDung
SET AnhTCN = 'anh_u9.jpeg'
WHERE TaiKhoan = 'user9'

select * from nguoidung where TaiKhoan = 'user9'

--=============================================
-- III.2. Cập nhật email cho người dùng 'user6'
--=============================================

UPDATE NguoiDung
SET email = 'u6@gmail.com'
WHERE TaiKhoan = 'user6'

select * from nguoidung where TaiKhoan = 'user6'
--=============================================
-- III.3. Cập nhật IMDB phim 'Stranger Things'
-- thành 6.0
--=============================================

UPDATE Phim
SET IMDB = 6.0
WHERE TenGoc = 'Stranger Things'

select * from phim where tengoc = 'Stranger Things'

--=============================================
-- III.4. Cập nhật mô tả phim 
-- 'Avatar: Fire and Ash'
--=============================================
UPDATE Phim
SET MoTa = N'Jake Sully và Neytiri phải đối mặt với một mối đe dọa mới: tộc Tro Tàn'
WHERE TenGoc = 'Avatar: Fire and Ash'

select * from phim where tengoc = 'Avatar: Fire and Ash'
--=============================================
-- III.5. Cập nhật số phút đã xem trong
-- lịch sử xem cho tất cả các tập phim có 
-- mã phim là 25
-- chỉnh số phút thành 2
--=============================================

UPDATE LichSuXem
SET SoPhut = 2
FROM LichSuXem lsx
JOIN TapPhim tp
	ON lsx.MaTap = tp.MaTap
WHERE tp.MaPhim = 25

select lsx.*, tp.MaPhim
FROM LichSuXem lsx
JOIN TapPhim tp
	ON lsx.MaTap = tp.MaTap
WHERE tp.MaPhim = 25

select '============================================================================'
select '============================================================================'
select '============================================================================'

--=============================================
-- IV.1. Người dùng 15 xóa phim có mã 24 
-- ra khỏi phim yêu thích
--=============================================
DELETE FROM YeuThich
WHERE MaND = 15 AND MaPhim = 24

select * from YeuThich
where MaND = 15 OR MaPhim = 24

--=============================================
-- IV.2. Xóa 1 quan hệ thể loại - phim
-- Thể loại 'Phiêu lưu' - Phim 'Cinderella'
--=============================================

DELETE TheLoaiPhim
FROM TheLoaiPhim tlp
JOIN Phim p
	ON tlp.MaPhim = p.MaPhim
JOIN TheLoai tl
	ON tl.MaTheLoai = tlp.MaTheLoai
WHERE tl.Ten = N'Phiêu lưu' AND p.TenGoc = N'Cinderella'


select TenGoc [Tên phim], Ten [Thể loại]
from Phim p
join TheLoaiPhim tp
	on p.MaPhim = tp.MaPhim
join TheLoai tl
	on tp.MaTheLoai = tl.MaTheLoai
where TenGoc = 'Cinderella'

--=============================================
-- IV.3. Xóa 1 quan hệ người tham gia - phim
-- mã phim 32, mã người tham gia 69
--=============================================
DELETE FROM TrongPhim
WHERE MaPhim = 32 AND MaNTG = 69

SELECT p.MaPhim, p.TenGoc, ntg.MaNTG, ntg.Ho, ntg.Ten
FROM Phim p
JOIN TrongPhim tp
	ON p.MaPhim = tp.MaPhim
JOIN NguoiThamGia ntg
	ON ntg.MaNTG = tp.MaNTG
WHERE p.MaPhim = 32
--=============================================
-- IV.4. Xóa danh sách phim 
-- yêu thích của người dùng 'user7'
--=============================================

DELETE YeuThich 
FROM YeuThich yt
JOIN NguoiDung nd
	ON yt.MaND = nd.MaND
WHERE TaiKhoan = 'user7'

SELECT nd.TaiKhoan, yt.MaPhim
from YeuThich yt
join NguoiDung nd
	on yt.MaND = nd.MaND

INSERT INTO YeuThich (MaND, MaPhim)
VALUES (17,30),(17,34);


--=============================================
-- IV.5. Xóa toàn bộ quan hệ người tham gia 
-- trong phim 'Dune'
--=============================================

DELETE TrongPhim
FROM TrongPhim tp
JOIN Phim p
	ON tp.MaPhim = p.MaPhim
WHERE p.TenGoc = 'Dune'

select p.TenGoc TenPhim, tp.*
from TrongPhim tp
join Phim p
	on tp.MaPhim = p.MaPhim

