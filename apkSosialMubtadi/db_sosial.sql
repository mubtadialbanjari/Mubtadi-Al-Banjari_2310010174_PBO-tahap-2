-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 12 Jan 2026 pada 20.57
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `db_sosial`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `donasi`
--

CREATE TABLE `donasi` (
  `ID_Donasi` varchar(20) NOT NULL,
  `Donasi_uang` varchar(50) DEFAULT NULL,
  `Donasi_Barang` varchar(255) DEFAULT NULL,
  `Donasi_Sembako` varchar(255) DEFAULT NULL,
  `NIP` varchar(20) DEFAULT NULL,
  `User_id` varchar(20) DEFAULT NULL,
  `No_Izin` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `donasi`
--

INSERT INTO `donasi` (`ID_Donasi`, `Donasi_uang`, `Donasi_Barang`, `Donasi_Sembako`, `NIP`, `User_id`, `No_Izin`) VALUES
('DNS01', '5000000', 'Pakaian Bekas Layak Pakai', 'Beras 50kg', 'NIP101', 'USR01', 'IZN001'),
('DNS02', '2500000', '-', 'Minyak Goreng 20L', 'NIP102', 'USR02', 'IZN002'),
('DNS03', '10000000', 'Alat Kesehatan', 'Gula Pasir 30kg', 'NIP103', 'USR03', 'IZN003');

-- --------------------------------------------------------

--
-- Struktur dari tabel `galangdana`
--

CREATE TABLE `galangdana` (
  `ID_GalangDana` varchar(20) NOT NULL,
  `Detail` varchar(255) DEFAULT NULL,
  `Update_Info` varchar(255) DEFAULT NULL,
  `Fundraiser` varchar(100) DEFAULT NULL,
  `NIP` varchar(20) DEFAULT NULL,
  `User_id` varchar(20) DEFAULT NULL,
  `No_Izin` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `galangdana`
--

INSERT INTO `galangdana` (`ID_GalangDana`, `Detail`, `Update_Info`, `Fundraiser`, `NIP`, `User_id`, `No_Izin`) VALUES
('GD001', 'Galang Dana Korban Banjir', 'Terkumpul 50% dari target', 'Budi Santoso', 'NIP101', 'USR01', 'IZN001'),
('GD002', 'Bantuan Alat Tulis Sekolah', 'Tahap pendataan penerima', 'Siti Aminah', 'NIP102', 'USR02', 'IZN002'),
('GD003', 'Operasi Katarak Gratis', 'Persiapan tim medis', 'Andi Wijaya', 'NIP103', 'USR03', 'IZN003');

-- --------------------------------------------------------

--
-- Struktur dari tabel `galeri`
--

CREATE TABLE `galeri` (
  `Id_galeri` varchar(20) NOT NULL,
  `Foto` varchar(255) DEFAULT NULL,
  `Keterangan` varchar(255) DEFAULT NULL,
  `No_Izin` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `galeri`
--

INSERT INTO `galeri` (`Id_galeri`, `Foto`, `Keterangan`, `No_Izin`) VALUES
('GLR001', 'foto_kegiatan_1.jpg', 'Pemberian bantuan sembako di desa terpencil', 'IZN001'),
('GLR002', 'dokumentasi_2.png', 'Renovasi sekolah dasar pasca bencana', 'IZN002'),
('GLR003', 'aksi_sosial_3.jpg', 'Pemeriksaan kesehatan gratis bagi lansia', 'IZN003');

-- --------------------------------------------------------

--
-- Struktur dari tabel `lsm`
--

CREATE TABLE `lsm` (
  `No_Izin` varchar(20) NOT NULL,
  `Nama_LSM` varchar(100) DEFAULT NULL,
  `Alamat` varchar(255) DEFAULT NULL,
  `User_IdL` varchar(50) DEFAULT NULL,
  `Password` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `lsm`
--

INSERT INTO `lsm` (`No_Izin`, `Nama_LSM`, `Alamat`, `User_IdL`, `Password`) VALUES
('IZN001', 'Yayasan Peduli Sesama', 'Jl. Merdeka No. 10, Jakarta', 'admin_peduli', 'pass123'),
('IZN002', 'LSM Bakti Negeri', 'Jl. Sudirman KM 5, Surabaya', 'bakti_admin', 'bakti2025'),
('IZN003', 'Social Action Community', 'Jl. Melati No. 45, Bandung', 'sac_bdg', 'securepwd');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `donasi`
--
ALTER TABLE `donasi`
  ADD PRIMARY KEY (`ID_Donasi`);

--
-- Indeks untuk tabel `galangdana`
--
ALTER TABLE `galangdana`
  ADD PRIMARY KEY (`ID_GalangDana`);

--
-- Indeks untuk tabel `galeri`
--
ALTER TABLE `galeri`
  ADD PRIMARY KEY (`Id_galeri`);

--
-- Indeks untuk tabel `lsm`
--
ALTER TABLE `lsm`
  ADD PRIMARY KEY (`No_Izin`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
