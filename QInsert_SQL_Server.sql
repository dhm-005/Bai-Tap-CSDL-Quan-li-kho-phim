
--========================================================
-- 1. Bảng người dùng
--========================================================

INSERT INTO NguoiDung
(MaND, TaiKhoan, MatKhau, VaiTro, Ho, Ten, SinhNhat, AnhTCN, Email, SDT)
VALUES
	(11, 'admin', 'Admin000', 'admin', N'Đào Hà', N'My', '2005-11-10', NULL, NULL, NULL),
	(12, 'the_1', '1234', 'client', N'Âu Văn', N'Anh', '2000-01-01', 'placeholder.png', 'ava@gmail.com', '0000001'),
	(13, 'user3', '3456', 'client', N'Bùi Thị', N'Bích', '2001-01-11', NULL, 'btb@gmail.com', NULL),
	(14, 'user4', '3456', 'client', N'Chu Văn', N'Chung', '2001-02-11', NULL, NULL, '0000004'),
	(15, 'user5', '7890', 'client', N'Dương Thị', N'Du', '2001-01-11', 'placeholder.png', NULL, NULL);

--========================================================
-- 2. Bảng phim
--========================================================

INSERT INTO Phim
(MaPhim, TenGoc, TenTV, AnhBia, NgaySX, NhaSX, MoTa, IMDB, LoaiPhim)
VALUES
	(21, N'The Platform', N'Hố Sâu Đói Khát', 'the_platform.jpeg', '2019-11-08', N'Basque Films',
	 N'Nhà tù thẳng đứng nơi thức ăn được phân phối theo tầng, phản ánh bất công xã hội.', 7.0, 'Le'),
	(22, N'Stranger Things', N'Cậu Bé Mất Tích', 'stranger_things.jpeg', '2016-07-15', N'Netflix',
	 N'Những hiện tượng siêu nhiên và thí nghiệm bí mật tại một thị trấn nhỏ.', 8.7, 'Bo'),
	(23, N'Avengers: Infinity War', N'Avengers: Cuộc Chiến Vô Cực', 'a_infin_war.jpeg', '2018-04-27', N'Marvel Studios',
	 N'Biệt đội Avengers đối đầu với Thanos để ngăn chặn thảm họa vũ trụ.', 8.4, 'Le'),
	(24, N'Avengers: Endgame', N'Avengers: Hồi Kết', 'a_endgame.jpeg', '2019-04-26', N'Marvel Studios',
	 N'Trận chiến cuối cùng của Avengers nhằm đảo ngược hậu quả của Infinity War.', 8.4, 'Le'),
	(25, N'Attack on Titan', N'Đại Chiến Titan', 'aot.jpeg', '2013-04-07', N'Wit Studio',
	 N'Nhân loại chiến đấu sinh tồn trước các Titan khổng lồ.', 9.0, 'Bo');

--========================================================
-- 3. Bảng tập phim
--========================================================

INSERT INTO TapPhim
(MaTap, MaPhim, Phan, Tap, ObjectKey, ThoiLuong)
VALUES
	(31, 21, 1, 1, 'the_platform_full.mp4', 94),

	(32, 22, 1, 1, 'st_s1_e1.mp4', 47),
	(33, 22, 1, 2, 'st_s1_e2.mp4', 55),

	(34, 23, 1, 1, 'avengers_infinity_war.mp4', 149),

	(35, 24, 1, 1, 'avengers_endgame.mp4', 181),

	(36, 25, 1, 1, 'aot_s1_e1.mp4', 24),
	(37, 25, 1, 2, 'aot_s1_e2.mp4', 24),
	(38, 25, 2, 1, 'aot_s2_e1.mp4', 24),
	(39, 25, 2, 2, 'aot_s2_e2.mp4', 24);

--========================================================
-- 4. Bảng thể loại
--========================================================

INSERT INTO TheLoai (MaTheLoai, Ten)
VALUES
	(41, N'Khoa học viễn tưởng'),
	(42, N'Tâm lý – xã hội'),
	(43, N'Hành động'),
	(44, N'Hoạt hình');

--========================================================
-- 5. Bảng thể loại phim
--========================================================

INSERT INTO TheLoaiPhim (MaPhim, MaTheLoai)
VALUES
	(21, 41),
	(21, 42),

	(22, 41),
	(22, 43),

	(23, 41),
	(23, 43),

	(24, 41),
	(24, 43),

	(25, 43),
	(25, 44);

--========================================================
-- 6. Bảng người tham gia
--========================================================

INSERT INTO NguoiThamGia (MaNTG, Ho, Ten)
VALUES
    (61, N'Iván', N'Massagué'),
    (62, N'Millie', N'Bobby Brown'),
    (63, N'Robert', N'Downey Jr.'),
    (64, N'Chris', N'Evans'),
    (65, N'Scarlett', N'Johansson'),
    (66, N'Yuki', N'Kaji');

--========================================================
-- 7. Bảng trong phim
--========================================================

INSERT INTO TrongPhim (MaPhim, MaNTG, VaiTro, TenNV)
VALUES
(21, 61, N'Diễn viên chính', N'Goreng'),

(22, 62, N'Diễn viên chính', N'Eleven'),

(23, 63, N'Diễn viên chính', N'Tony Stark / Iron Man'),
(23, 64, N'Diễn viên chính', N'Steve Rogers / Captain America'),
(23, 65, N'Diễn viên phụ',  N'Natasha Romanoff / Black Widow'),

(24, 63, N'Diễn viên chính', N'Tony Stark / Iron Man'),
(24, 64, N'Diễn viên chính', N'Steve Rogers / Captain America'),
(24, 65, N'Diễn viên chính', N'Natasha Romanoff / Black Widow'),

(25, 66, N'Diễn viên lồng tiếng', N'Eren Yeager');


--========================================================
-- 8. Bảng yêu thích
--========================================================

INSERT INTO YeuThich (MaND, MaPhim)
VALUES
	(12, 21),
	(12, 22),
	(12, 25),

	(13, 22),
	(13, 24),

	(14, 21),
	(14, 23),
	(14, 25),

	(15, 22),
	(15, 24);

--========================================================
-- 9. Bảng lịch sử xem
--========================================================

INSERT INTO LichSuXem (MaLSX, MaND, MaTap, SoPhut)
VALUES
	(91, 12, 31, 15),
	(92, 12, 39, 10),

	(94, 13, 32, 10),
	(93, 13, 35, 30),
	
	(95, 14, 37, 22),

	(96, 15, 32, 43),
	(97, 15, 36, 20);
