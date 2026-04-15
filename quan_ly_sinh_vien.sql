-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Máy chủ: 127.0.0.1:3307
-- Thời gian đã tạo: Th4 15, 2026 lúc 04:42 AM
-- Phiên bản máy phục vụ: 10.4.32-MariaDB
-- Phiên bản PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Cơ sở dữ liệu: `quan_ly_sinh_vien`
--

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `lop`
--

CREATE TABLE `lop` (
  `id` int(11) NOT NULL,
  `ten` varchar(100) DEFAULT NULL,
  `quantity` smallint(6) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `lop`
--

INSERT INTO `lop` (`id`, `ten`, `quantity`, `created_at`) VALUES
(1, 'CNTT1', 30, '2026-04-15 02:42:45'),
(2, 'CNTT2', 30, '2026-04-15 02:42:45'),
(3, 'CNTT3', 30, '2026-04-15 02:42:45');

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `mon_hoc`
--

CREATE TABLE `mon_hoc` (
  `id` int(11) NOT NULL,
  `ten_mon` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Cấu trúc bảng cho bảng `sinh_vien`
--

CREATE TABLE `sinh_vien` (
  `id` int(11) NOT NULL,
  `ho_ten` varchar(100) DEFAULT NULL,
  `ngay_sinh` date DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `email` varchar(100) DEFAULT NULL,
  `mon_hoc_id` int(11) DEFAULT NULL,
  `lop_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Đang đổ dữ liệu cho bảng `sinh_vien`
--

INSERT INTO `sinh_vien` (`id`, `ho_ten`, `ngay_sinh`, `created_at`, `email`, `mon_hoc_id`, `lop_id`) VALUES
(2, 'Nguyen Van B', '2002-02-02', '2026-04-15 02:42:45', NULL, NULL, 1),
(3, 'Nguyen Van C', '2002-03-03', '2026-04-15 02:42:45', NULL, NULL, 1),
(4, 'Nguyen Van D', '2002-04-04', '2026-04-15 02:42:45', NULL, NULL, 1),
(5, 'Nguyen Van E', '2002-05-05', '2026-04-15 02:42:45', NULL, NULL, 1),
(6, 'Nguyen Van F', '2002-06-06', '2026-04-15 02:42:45', NULL, NULL, 1),
(7, 'Nguyen Van G', '2002-07-07', '2026-04-15 02:42:45', NULL, NULL, 2),
(8, 'Nguyen Van H', '2002-08-08', '2026-04-15 02:42:45', NULL, NULL, 2),
(9, 'Nguyen Van I', '2002-09-09', '2026-04-15 02:42:45', NULL, NULL, 2),
(10, 'Nguyen Van J', '2002-10-10', '2026-04-15 02:42:45', NULL, NULL, 2),
(11, 'Nguyen Van K', '2002-11-11', '2026-04-15 02:42:45', NULL, NULL, 2),
(12, 'Nguyen Van L', '2002-12-12', '2026-04-15 02:42:45', NULL, NULL, 3),
(13, 'Nguyen Van M', '2003-01-01', '2026-04-15 02:42:45', NULL, NULL, 3),
(14, 'Nguyen Van N', '2003-02-02', '2026-04-15 02:42:45', NULL, NULL, 3),
(15, 'Nguyen Van O', '2003-03-03', '2026-04-15 02:42:45', NULL, NULL, 3),
(16, 'Nguyen Van P', '2003-04-04', '2026-04-15 02:42:45', NULL, NULL, 3),
(17, 'Nguyen Van Q', '2003-05-05', '2026-04-15 02:42:45', NULL, NULL, NULL),
(18, 'Nguyen Van R', '2003-06-06', '2026-04-15 02:42:45', NULL, NULL, NULL),
(19, 'Nguyen Van S', '2003-07-07', '2026-04-15 02:42:45', NULL, NULL, NULL),
(20, 'Nguyen Van T', '2003-08-08', '2026-04-15 02:42:45', NULL, NULL, NULL);

--
-- Chỉ mục cho các bảng đã đổ
--

--
-- Chỉ mục cho bảng `lop`
--
ALTER TABLE `lop`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `mon_hoc`
--
ALTER TABLE `mon_hoc`
  ADD PRIMARY KEY (`id`);

--
-- Chỉ mục cho bảng `sinh_vien`
--
ALTER TABLE `sinh_vien`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_monhoc` (`mon_hoc_id`),
  ADD KEY `fk_lop` (`lop_id`);

--
-- AUTO_INCREMENT cho các bảng đã đổ
--

--
-- AUTO_INCREMENT cho bảng `lop`
--
ALTER TABLE `lop`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT cho bảng `mon_hoc`
--
ALTER TABLE `mon_hoc`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT cho bảng `sinh_vien`
--
ALTER TABLE `sinh_vien`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- Các ràng buộc cho các bảng đã đổ
--

--
-- Các ràng buộc cho bảng `sinh_vien`
--
ALTER TABLE `sinh_vien`
  ADD CONSTRAINT `fk_lop` FOREIGN KEY (`lop_id`) REFERENCES `lop` (`id`),
  ADD CONSTRAINT `fk_monhoc` FOREIGN KEY (`mon_hoc_id`) REFERENCES `mon_hoc` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
