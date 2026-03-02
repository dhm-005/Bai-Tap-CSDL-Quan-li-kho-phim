--====

-- DỮ LIỆU THÊM HỖ TRỢ TRUY VẤN

--====

INSERT INTO NguoiDung
(MaND, TaiKhoan, MatKhau, VaiTro, Ho, Ten, SinhNhat, AnhTCN, Email, SDT)
VALUES
	(16, 'user6', '1111', 'client', N'Nguyễn Văn', N'An', '2002-03-12', NULL, 'an@gmail.com', NULL),
	(17, 'user7', '2222', 'client', N'Trần Thị', N'Lan', '2001-07-22', NULL, NULL, '09070001'),
	(18, 'user8', '3333', 'client', N'Lê Minh', N'Hoàng', '2003-09-01', NULL, 'hoang@gmail.com', NULL),
	(19, 'user9', '4444', 'client', N'Phạm Quốc', N'Huy', '2000-12-30', NULL, NULL, NULL),
	(20, 'user10','5555', 'client', N'Vũ Thị', N'Thảo','2004-05-15', NULL, 'tthh@gmail.com', NULL),
	(21, 'user11','6666', 'client', N'Đặng Đức', N'Minh','2002-02-02', NULL, NULL, NULL),
	(22, 'user12','7777', 'client', N'Hoàng Anh', N'Tuấn','2001-08-18', NULL, NULL, NULL),
	(23, 'user13','8888', 'client', N'Bùi Thị', N'Hà',  '2003-11-11', NULL, NULL, NULL),
	(24, 'user14','9999', 'client', N'Ngô Văn', N'Phong','2000-06-06', NULL, NULL, NULL),
	(25, 'user15','0000', 'client', N'Phan Thị', N'Yến', '2004-04-04', NULL, NULL, NULL);

--====

INSERT INTO Phim
(MaPhim, TenGoc, TenTV, AnhBia, NgaySX, NhaSX, MoTa, IMDB, LoaiPhim)
VALUES
	(26, N'Smile', N'Nụ Cười', 'smile.jpg', '2022-09-30', N'Paramount',
	 N'Kinh dị tâm lý về lời nguyền nụ cười.', 6.5, 'Le'),

	(27, N'Insidious', N'Quỷ Quyệt', 'insidious.jpg', '2010-04-01', N'Blumhouse',
	 N'Gia đình bị ám bởi thế giới linh hồn.', 6.8, 'Le'),

	(28, N'Shrek', N'Gã Chằn Tinh Tốt Bụng', 'shrek.jpg', '2001-05-18', N'DreamWorks',
	 N'Hoạt hình hài hước nổi tiếng.', 7.9, 'Le'),

	(29, N'Cinderella', N'Lọ Lem', 'cinderella.jpg', '2015-03-13', N'Disney',
	 N'Phiên bản người đóng của Lọ Lem.', 6.9, 'Le'),

	(30, N'Spider-Man: Into the Spider-Verse', N'Người Nhện Đa Vũ Trụ',
	 'spiderman.jpg', '2018-12-14', N'Sony',
	 N'Đa vũ trụ Người Nhện.', 8.4, 'Le'),

	(31, N'Back to the Future', N'Trở Về Tương Lai', 'bttf.jpg',
	 '1985-07-03', N'Universal',
	 N'Hành trình du hành thời gian kinh điển.', 8.5, 'Le'),

	(32, N'The Boys', N'Siêu Anh Hùng Lắm Chiêu', 'theboys.jpg',
	 '2019-07-26', N'Amazon',
	 N'Siêu anh hùng phản anh hùng.', 8.7, 'Bo'),

	(33, N'Killing Eve', N'Sát Thủ Eve', 'killing_eve.jpg',
	 '2018-04-08', N'BBC America',
	 N'Cuộc đối đầu tâm lý giữa nữ sát thủ và điều tra viên.', 8.1, 'Bo'),

	(34, N'Dune', N'Xứ Cát', 'dune.jpg',
	 '2021-10-22', N'Legendary',
	 N'Sử thi khoa học viễn tưởng.', 8.0, 'Le'),

	(35, N'Back to the Future Part II', N'Trở Về Tương Lai 2', 'bttf2.jpg',
	 '1989-11-22', N'Universal',
	 N'Hành trình tiếp theo trong dòng thời gian.', 7.8, 'Le');

--====

INSERT INTO TapPhim (MaTap, MaPhim, Phan, Tap, ObjectKey, ThoiLuong)
VALUES
	-- The Boys (32) – 8 tập
	(40,32,1,1,'tb_e1.mp4',60),
	(41,32,1,2,'tb_e2.mp4',61),
	(42,32,1,3,'tb_e3.mp4',62),
	(43,32,1,4,'tb_e4.mp4',63),
	(44,32,1,5,'tb_e5.mp4',64),
	(45,32,1,6,'tb_e6.mp4',65),
	(46,32,1,7,'tb_e7.mp4',66),
	(47,32,1,8,'tb_e8.mp4',67),

	-- Killing Eve (33) – 6 tập
	(48,33,1,1,'ke_e1.mp4',45),
	(49,33,1,2,'ke_e2.mp4',46),
	(50,33,1,3,'ke_e3.mp4',47),
	(51,33,1,4,'ke_e4.mp4',48),
	(52,33,1,5,'ke_e5.mp4',49),
	(53,33,1,6,'ke_e6.mp4',50),

	-- Phim lẻ
	(54,26,1,1,'smile.mp4',115),
	(55,27,1,1,'insidious.mp4',103),
	(56,28,1,1,'shrek.mp4',90),
	(57,29,1,1,'cinderella.mp4',105),
	(58,30,1,1,'spiderman.mp4',117),
	(59,31,1,1,'bttf.mp4',116),
	(60,35,1,1,'bttf2.mp4',108);

--====

INSERT INTO TheLoai (MaTheLoai, Ten)
VALUES
(45, N'Kinh dị'),
(46, N'Phiêu lưu'),
(47, N'Chính kịch');

INSERT INTO TheLoaiPhim (MaPhim, MaTheLoai)
VALUES
(26,45),
(27,45),

(28,44),
(28,46),

(29,46),
(29,47),

(30,46),

(31,46),

(32,47),

(33,47);

--====

INSERT INTO NguoiThamGia (MaNTG, Ho, Ten)
VALUES
	(67,N'Elisabeth',N'Moss'),
	(68,N'Jodie',N'Comer'),
	(69,N'Karl',N'Urban'),
	(70,N'Jack',N'Quaid'),
	(71,N'Michael',N'J. Fox'),
	(72,N'Christopher',N'Lloyd'),
	(73,N'Florence',N'Pugh'),
	(74,N'Timothée',N'Chalamet'),
	(75,N'Zendaya',N'Coleman'),
	(76,N'James',N'Wan'),
	(77,N'Ma Dong',N'Seok'),
	(78,N'Song',N'Kang-ho'),
	(79,N'Hailee',N'Steinfeld'),
	(80,N'Nicolas',N'Cage');

--====

INSERT INTO TrongPhim (MaPhim, MaNTG, VaiTro, TenNV)
VALUES
	-- Back to the Future
	(31,71,N'Diễn viên chính',N'Marty McFly'),
	(31,72,N'Diễn viên chính',N'Doc Brown'),

	-- Killing Eve
	(33,67,N'Diễn viên chính',N'Eve Polastri'),
	(33,68,N'Diễn viên chính',N'Villanelle'),

	-- The Boys
	(32,69,N'Diễn viên chính',N'Billy Butcher'),
	(32,70,N'Diễn viên chính',N'Hughie Campbell'),

	-- Dune
	(34,74,N'Diễn viên chính',N'Paul Atreides'),
	(34,75,N'Diễn viên chính',N'Chani'),

	-- Parasite (cũ vẫn dùng)
	(21,78,N'Diễn viên chính',N'Kim Ki-taek'),

	-- Spider-Verse
	(30,79,N'Diễn viên chính',N'Gwen Stacy'),
	(30,80,N'Diễn viên phụ',N'Spider-Man Noir');

--====

INSERT INTO YeuThich (MaND, MaPhim)
VALUES
	(12,26),(12,30),(12,32),
	(13,31),(13,33),
	(15,32),(15,33),(15,30),

	(16,26),(16,31),(16,32),
	(17,30),(17,34),
	(18,33),(18,34),
	(19,26),(19,32),
	(20,30),(20,33);

--====

INSERT INTO LichSuXem (MaLSX, MaND, MaTap, SoPhut)
VALUES
	(98,12,40,20),
	(99,12,41,30),
	(100,12,48,15),

	(101,13,49,25),
	(102,13,50,40),

	(103,15,42,35),
	(104,15,43,20),

	(105,16,44,50),
	(106,16,45,30),

	(107,17,46,60),
	(108,17,47,55),

	(109,18,52,48),
	(110,18,53,50),

	(111,19,54,70),
	(112,19,55,60),

	(113,20,56,45),
	(114,20,57,50),
	(115,20,58,55),
	(116,20,59,60);


