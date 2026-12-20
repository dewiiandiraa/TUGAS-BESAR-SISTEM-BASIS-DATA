-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 20, 2026 at 04:04 PM
-- Server version: 8.4.3
-- PHP Version: 8.3.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_sejaterah_bersama`
--

-- --------------------------------------------------------

--
-- Table structure for table `barang`
--

CREATE TABLE `barang` (
  `id_barang` varchar(10) NOT NULL,
  `nama_barang` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `barang`
--

INSERT INTO `barang` (`id_barang`, `nama_barang`) VALUES
('BR040', 'Alpenliebe tusuk (lolipop)'),
('BR072', 'Antaka Balado'),
('BR031', 'Bayclin 1 liter'),
('BR032', 'Bepang'),
('BR013', 'Blue Band'),
('BR058', 'Botan kecil (sarden)'),
('BR033', 'Chio mie'),
('BR020', 'Cho cho lollipop'),
('BR047', 'Dancow'),
('BR017', 'Del Monte Extra Hot 200 g'),
('BR018', 'Del Monte Saus tomat 200g'),
('BR046', 'Desaku marinasi'),
('BR010', 'Floridina'),
('BR034', 'Gemez enak'),
('BR083', 'Gipang'),
('BR021', 'Good Bis biscuit cream'),
('BR001', 'Gula'),
('BR027', 'Hatari Cokelat puff'),
('BR024', 'Hatari kacang'),
('BR053', 'Hemat 500 ml'),
('BR009', 'Indomie goreng'),
('BR052', 'Indomie goreng Aceh'),
('BR008', 'Indomie kaldu'),
('BR062', 'Indomie kari'),
('BR051', 'Indomie rendang'),
('BR063', 'Indomie soto'),
('BR029', 'Jeli keranjang'),
('BR077', 'Kaldu jamur'),
('BR015', 'Kating bawang putih'),
('BR056', 'Kecap ABC botol 500 ml'),
('BR043', 'Kecap ABC sedang'),
('BR007', 'Koko drink'),
('BR039', 'Kompas 1/2kg'),
('BR028', 'Kopi ABC'),
('BR074', 'Kopi gula aren'),
('BR016', 'Kopi kapal api'),
('BR041', 'Kopi luwak'),
('BR075', 'Ladaku'),
('BR078', 'Lazery kecil'),
('BR069', 'Lazery Yogurt'),
('BR082', 'Marinasi'),
('BR030', 'Mie Boyki'),
('BR070', 'Mie Enak'),
('BR002', 'Mie Sedaap Goreng'),
('BR004', 'Milku'),
('BR036', 'Milo'),
('BR073', 'Minuman chocolate matcha'),
('BR059', 'Minyak Rose Brand 1 liter'),
('BR060', 'Minyak Sedaap 1 liter'),
('BR067', 'Nabati'),
('BR025', 'Obat nyamuk vape'),
('BR006', 'Oky jelli drink'),
('BR048', 'Oky Jelly kecil'),
('BR079', 'Permen kaca mata'),
('BR023', 'Permen karet toples moster x'),
('BR019', 'Permen Oreo'),
('BR050', 'Power F'),
('BR081', 'Racik ayam'),
('BR084', 'Racik ikan'),
('BR026', 'Ranjani marshmallow'),
('BR061', 'Roma Kelapa'),
('BR022', 'Sabun Lifebuoy'),
('BR080', 'Sabun Sunzui'),
('BR045', 'Sajiku'),
('BR076', 'Saori'),
('BR057', 'Sarden ABC kecil'),
('BR038', 'Sarden merah kecil'),
('BR068', 'Siip'),
('BR071', 'Silky Semangka'),
('BR035', 'Spix Soba'),
('BR014', 'Sunlight 500 ml'),
('BR037', 'Sunlight 8000'),
('BR042', 'Susu cap enak'),
('BR065', 'Tango'),
('BR049', 'Teh Gelas'),
('BR011', 'Teh Javana'),
('BR005', 'Teh Lemon Madu'),
('BR003', 'Teh Rio'),
('BR054', 'Tepung beras'),
('BR055', 'Tepung Kompas 500 g'),
('BR012', 'Terigu'),
('BR044', 'Top toraja'),
('BR066', 'Wafello'),
('BR064', 'Youka');

-- --------------------------------------------------------

--
-- Table structure for table `detail_pembelian`
--

CREATE TABLE `detail_pembelian` (
  `id_detail` int NOT NULL,
  `id_pembelian` varchar(10) NOT NULL,
  `id_barang` varchar(10) NOT NULL,
  `jumlah` int NOT NULL,
  `satuan` varchar(20) NOT NULL,
  `harga` decimal(12,2) NOT NULL,
  `total_harga` decimal(12,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `detail_pembelian`
--

INSERT INTO `detail_pembelian` (`id_detail`, `id_pembelian`, `id_barang`, `jumlah`, `satuan`, `harga`, `total_harga`) VALUES
(1, 'PB001', 'BR001', 3, 'kg', 19000.00, 57000.00),
(2, 'PB001', 'BR002', 10, 'dus', 11500.00, 115000.00),
(3, 'PB001', 'BR003', 10, 'dus', 2150.00, 21500.00),
(4, 'PB001', 'BR004', 2, 'pack', 35000.00, 70000.00),
(5, 'PB001', 'BR005', 1, 'pack', 33000.00, 33000.00),
(6, 'PB001', 'BR006', 1, 'dus', 21000.00, 21000.00),
(7, 'PB001', 'BR007', 1, 'dus', 21000.00, 21000.00),
(8, 'PB001', 'BR008', 1, 'dus', 103500.00, 103500.00),
(9, 'PB001', 'BR009', 1, 'dus', 117500.00, 117500.00),
(10, 'PB001', 'BR010', 1, 'pack', 36000.00, 36000.00),
(11, 'PB001', 'BR011', 1, 'pack', 33000.00, 33000.00),
(12, 'PB001', 'BR012', 2, 'pcs', 9500.00, 19000.00),
(13, 'PB001', 'BR013', 3, 'pcs', 9000.00, 27000.00),
(14, 'PB001', 'BR014', 5, 'pcs', 4500.00, 22500.00),
(15, 'PB001', 'BR015', 1, 'rtg', 10000.00, 10000.00),
(16, 'PB001', 'BR016', 5, 'pcs', 4800.00, 24000.00),
(17, 'PB001', 'BR017', 3, 'pcs', 6333.00, 19000.00),
(18, 'PB001', 'BR018', 3, 'pcs', 6000.00, 18000.00),
(19, 'PB001', 'BR019', 1, 'pak', 30000.00, 30000.00),
(20, 'PB001', 'BR020', 1, 'pak', 22000.00, 22000.00),
(21, 'PB001', 'BR021', 2, 'bks', 6500.00, 13000.00),
(22, 'PB001', 'BR022', 5, 'biji', 3200.00, 16000.00),
(23, 'PB001', 'BR023', 1, 'pak', 27000.00, 27000.00),
(24, 'PB001', 'BR024', 2, 'pack', 8500.00, 17000.00),
(25, 'PB001', 'BR025', 4, 'pcs', 3750.00, 15000.00),
(26, 'PB001', 'BR026', 1, 'pack', 12000.00, 12000.00),
(27, 'PB001', 'BR027', 2, 'pack', 6500.00, 13000.00),
(28, 'PB001', 'BR028', 8, 'pcs', 4500.00, 36000.00),
(29, 'PB001', 'BR029', 2, 'pack', 7000.00, 14000.00),
(30, 'PB001', 'BR030', 1, 'rtg', 12000.00, 12000.00),
(31, 'PB001', 'BR031', 1, 'btl', 23000.00, 23000.00),
(32, 'PB001', 'BR032', 2, 'pack', 15000.00, 30000.00),
(33, 'PB001', 'BR033', 2, 'pack', 9000.00, 18000.00),
(34, 'PB001', 'BR034', 1, 'pack', 10000.00, 10000.00),
(35, 'PB001', 'BR035', 1, 'rtg', 10000.00, 10000.00),
(36, 'PB001', 'BR036', 1, 'rtg', 19000.00, 19000.00),
(37, 'PB001', 'BR037', 3, 'pcs', 7500.00, 22500.00),
(38, 'PB001', 'BR038', 3, 'kaleng', 9333.00, 28000.00),
(39, 'PB001', 'BR039', 3, 'bks', 6333.00, 19000.00),
(40, 'PB001', 'BR040', 1, 'pack', 15000.00, 15000.00),
(41, 'PB001', 'BR041', 2, 'rtg', 16500.00, 33000.00),
(42, 'PB001', 'BR042', 2, 'rtg', 7500.00, 15000.00),
(43, 'PB001', 'BR043', 5, 'pcs', 8000.00, 40000.00),
(44, 'PB001', 'BR044', 1, 'rtg', 19000.00, 19000.00),
(45, 'PB001', 'BR045', 5, 'pcs', 6000.00, 30000.00),
(46, 'PB001', 'BR046', 1, 'rtg', 12000.00, 12000.00),
(47, 'PB001', 'BR047', 1, 'rtg', 37000.00, 37000.00),
(48, 'PB002', 'BR004', 2, 'dus', 35000.00, 70000.00),
(49, 'PB002', 'BR048', 2, 'dus', 21000.00, 42000.00),
(50, 'PB002', 'BR049', 1, 'dus', 21500.00, 21500.00),
(51, 'PB002', 'BR003', 1, 'dus', 21500.00, 21500.00),
(52, 'PB002', 'BR050', 1, 'dus', 21500.00, 21500.00),
(53, 'PB002', 'BR051', 1, 'dus', 117500.00, 117500.00),
(54, 'PB002', 'BR009', 1, 'dus', 117500.00, 117500.00),
(55, 'PB002', 'BR008', 1, 'dus', 103500.00, 103500.00),
(56, 'PB002', 'BR052', 1, 'dus', 117500.00, 117500.00),
(57, 'PB002', 'BR002', 1, 'dus', 115000.00, 115000.00),
(58, 'PB002', 'BR001', 3, 'kg', 19000.00, 57000.00),
(59, 'PB002', 'BR053', 3, 'btl', 12500.00, 37500.00),
(60, 'PB002', 'BR054', 2, 'bks', 9000.00, 18000.00),
(61, 'PB002', 'BR055', 3, 'bks', 6000.00, 18000.00),
(62, 'PB002', 'BR056', 3, 'bks', 8000.00, 24000.00),
(63, 'PB002', 'BR017', 3, 'pcs', 6500.00, 19500.00),
(64, 'PB002', 'BR057', 3, 'kaleng', 10000.00, 30000.00),
(65, 'PB002', 'BR058', 3, 'kaleng', 9000.00, 27000.00),
(66, 'PB002', 'BR059', 2, 'btl', 23000.00, 46000.00),
(67, 'PB002', 'BR060', 1, 'btl', 23000.00, 23000.00),
(68, 'PB002', 'BR061', 2, 'bks', 18000.00, 36000.00),
(69, 'PB002', 'BR062', 10, 'bks', 3000.00, 30000.00),
(70, 'PB002', 'BR063', 10, 'bks', 3000.00, 30000.00),
(71, 'PB002', 'BR064', 2, 'pack', 10000.00, 20000.00),
(72, 'PB002', 'BR046', 1, 'pack', 10500.00, 10500.00),
(73, 'PB002', 'BR065', 1, 'pack', 9000.00, 9000.00),
(74, 'PB002', 'BR066', 1, 'pack', 9000.00, 9000.00),
(75, 'PB002', 'BR067', 1, 'pack', 9000.00, 9000.00),
(76, 'PB002', 'BR068', 2, 'pack', 9000.00, 18000.00),
(77, 'PB002', 'BR069', 1, 'bks', 28000.00, 28000.00),
(78, 'PB002', 'BR070', 1, 'pack', 7500.00, 7500.00),
(79, 'PB002', 'BR071', 1, 'pak', 10000.00, 10000.00),
(80, 'PB002', 'BR072', 2, 'rtg', 21000.00, 42000.00),
(81, 'PB002', 'BR041', 1, 'rtg', 16000.00, 16000.00),
(82, 'PB002', 'BR073', 1, 'rtg', 20000.00, 20000.00),
(83, 'PB002', 'BR047', 2, 'rtg', 37000.00, 74000.00),
(84, 'PB002', 'BR074', 1, 'rtg', 18000.00, 18000.00),
(85, 'PB002', 'BR075', 1, 'rtg', 10000.00, 10000.00),
(86, 'PB002', 'BR076', 1, 'rtg', 26000.00, 26000.00),
(87, 'PB002', 'BR077', 1, 'rtg', 19000.00, 19000.00),
(88, 'PB003', 'BR008', 1, 'dos', 107500.00, 107500.00),
(89, 'PB003', 'BR078', 2, 'bks', 7000.00, 14000.00),
(90, 'PB003', 'BR079', 1, 'pcs', 24000.00, 24000.00),
(91, 'PB003', 'BR022', 10, 'biji', 3300.00, 33000.00),
(92, 'PB003', 'BR080', 6, 'biji', 4500.00, 27000.00),
(93, 'PB003', 'BR081', 1, 'rtg', 17000.00, 17000.00),
(94, 'PB003', 'BR082', 1, 'rtg', 10500.00, 10500.00),
(95, 'PB003', 'BR011', 1, 'pak', 33000.00, 33000.00),
(96, 'PB003', 'BR062', 20, 'pcs', 3100.00, 62000.00),
(97, 'PB003', 'BR013', 3, 'bks', 9000.00, 27000.00),
(98, 'PB003', 'BR048', 1, 'bks', 21000.00, 21000.00),
(99, 'PB003', 'BR083', 1, 'pcs', 15000.00, 15000.00),
(100, 'PB003', 'BR084', 1, 'rtg', 17000.00, 17000.00);

-- --------------------------------------------------------

--
-- Table structure for table `pembelian`
--

CREATE TABLE `pembelian` (
  `id_pembelian` varchar(10) NOT NULL,
  `tanggal_pembelian` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `pembelian`
--

INSERT INTO `pembelian` (`id_pembelian`, `tanggal_pembelian`) VALUES
('PB001', '2026-08-12'),
('PB002', '2026-10-22'),
('PB003', '2026-12-03');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `barang`
--
ALTER TABLE `barang`
  ADD PRIMARY KEY (`id_barang`),
  ADD UNIQUE KEY `nama_barang` (`nama_barang`);

--
-- Indexes for table `detail_pembelian`
--
ALTER TABLE `detail_pembelian`
  ADD PRIMARY KEY (`id_detail`),
  ADD KEY `id_pembelian` (`id_pembelian`),
  ADD KEY `id_barang` (`id_barang`);

--
-- Indexes for table `pembelian`
--
ALTER TABLE `pembelian`
  ADD PRIMARY KEY (`id_pembelian`),
  ADD UNIQUE KEY `tanggal_pembelian` (`tanggal_pembelian`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `detail_pembelian`
--
ALTER TABLE `detail_pembelian`
  MODIFY `id_detail` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=102;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `detail_pembelian`
--
ALTER TABLE `detail_pembelian`
  ADD CONSTRAINT `detail_pembelian_ibfk_1` FOREIGN KEY (`id_pembelian`) REFERENCES `pembelian` (`id_pembelian`),
  ADD CONSTRAINT `detail_pembelian_ibfk_2` FOREIGN KEY (`id_barang`) REFERENCES `barang` (`id_barang`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
