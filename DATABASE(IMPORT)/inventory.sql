-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 20 Agu 2025 pada 10.44
-- Versi server: 10.4.32-MariaDB
-- Versi PHP: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `inventory`
--

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_admin`
--

CREATE TABLE `tb_admin` (
  `kode_admin` int(11) NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `nama` varchar(255) NOT NULL,
  `telepon` varchar(255) NOT NULL,
  `foto` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tb_admin`
--

INSERT INTO `tb_admin` (`kode_admin`, `username`, `password`, `nama`, `telepon`, `foto`) VALUES
(12, 'admin', '21232f297a57a5a743894a0e4a801fc3', 'admin', '0812838281', '22092020020607employee1.png'),
(19, 'user', 'ee11cbb19052e40b07aac0ca060c23ee', 'user 1', '0812838281', '22092020020520employee3.png');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_barang`
--

CREATE TABLE `tb_barang` (
  `kode_brg` varchar(255) NOT NULL,
  `nama_brg` varchar(255) NOT NULL,
  `satuan` varchar(255) NOT NULL,
  `isi_satuan` int(11) NOT NULL,
  `rak` varchar(255) NOT NULL,
  `kondisi` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tb_barang`
--

INSERT INTO `tb_barang` (`kode_brg`, `nama_brg`, `satuan`, `isi_satuan`, `rak`, `kondisi`) VALUES
('BRG101', 'Urea', 'MT', 1000, 'Rak A1', 'Original'),
('BRG102 ', 'ZA', 'MT', 1000, 'Rak A2', 'Basah'),
('BRG103', 'ZA Plus', 'MT', 1000, 'Rak A3', 'Rusak'),
('BRG104', 'SP-36', 'MT', 1000, 'Rak A4', 'Original'),
('BRG105', 'Phonska', 'MT', 1000, 'Rak B1', 'Basah'),
('BRG106', 'Phonska Plus', 'MT', 1000, 'Rak B2', 'Rusak'),
('BRG107', 'Pupuk Spesifikasi Komoditi', 'MT', 1000, 'Rak B3', 'Original'),
('BRG108', 'ZK', 'MT', 1000, 'Rak C1', 'Basah'),
('BRG109', 'Petro Niphos', 'MT', 1000, 'Rak C2', 'Rusak'),
('BRG110', 'Petro Nitrat', 'MT', 1000, 'Rak C3', 'Original');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_barang_in`
--

CREATE TABLE `tb_barang_in` (
  `kode_transaksi_in` varchar(255) NOT NULL,
  `tanggal` varchar(255) NOT NULL,
  `kode_brg` varchar(11) NOT NULL,
  `nama_brg` varchar(255) NOT NULL,
  `rak` varchar(255) NOT NULL,
  `kondisi` varchar(255) NOT NULL,
  `satuan` varchar(255) NOT NULL,
  `isi_satuan` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `alamat` text NOT NULL,
  `kode_supplier` varchar(255) NOT NULL,
  `supplier` varchar(255) NOT NULL,
  `petugas` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tb_barang_in`
--

INSERT INTO `tb_barang_in` (`kode_transaksi_in`, `tanggal`, `kode_brg`, `nama_brg`, `rak`, `kondisi`, `satuan`, `isi_satuan`, `quantity`, `alamat`, `kode_supplier`, `supplier`, `petugas`) VALUES
('BMK101', '2025-08-20', 'BRG101', 'Urea', 'MT', 'Rak A1', 'Original', 2000, 2, 'Surabaya', 'SUP101', 'PT Sumber Makmur', 'Andi Pratama'),
('BMK102', '2025-08-20', 'BRG102 ', 'ZA', 'MT', 'Rak A2', 'Basah', 2000, 2, 'Surabaya', 'SUP245', 'CV Jaya Abadi', 'Budi Santoso');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_barang_out`
--

CREATE TABLE `tb_barang_out` (
  `kode_transaksi_out` varchar(255) NOT NULL,
  `tanggal` varchar(255) NOT NULL,
  `kode_brg` varchar(11) NOT NULL,
  `nama_brg` varchar(255) NOT NULL,
  `rak` varchar(255) NOT NULL,
  `kondisi` varchar(255) NOT NULL,
  `satuan` varchar(255) NOT NULL,
  `isi_satuan` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `alamat` text NOT NULL,
  `kode_supplier` varchar(255) NOT NULL,
  `supplier` varchar(255) NOT NULL,
  `petugas` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tb_barang_out`
--

INSERT INTO `tb_barang_out` (`kode_transaksi_out`, `tanggal`, `kode_brg`, `nama_brg`, `rak`, `kondisi`, `satuan`, `isi_satuan`, `quantity`, `alamat`, `kode_supplier`, `supplier`, `petugas`) VALUES
('jhaoidhwo8u8u8', '2025-08-20', 'BRG4821', 'Pupuk ZA Petro', 'MT', 'A01', 'Original', 200, 50, 'Semarang', '19082025', 'PT. Gresik', 'Haydar');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_cus`
--

CREATE TABLE `tb_cus` (
  `kode_cus` varchar(255) NOT NULL,
  `nama_cus` varchar(255) NOT NULL,
  `alamat_cus` text NOT NULL,
  `email_cus` varchar(255) NOT NULL,
  `cp_cus` varchar(255) NOT NULL,
  `telepon_cus` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tb_cus`
--

INSERT INTO `tb_cus` (`kode_cus`, `nama_cus`, `alamat_cus`, `email_cus`, `cp_cus`, `telepon_cus`) VALUES
('CST101', 'PT Andalan Sejahtera', 'Jl. Sudirman No. 15, Surabaya', 'ptandalansejahtera@gmail.com', 'Budi Santoso', '081212345678'),
('CST245', 'CV Berkah Abadi', 'Jl. Gajah Mada No. 22, Gresik', 'cvberkahabadi@gmail.com', 'Rina Lestari', '082134567890'),
('CST387', 'UD Maju Jaya', 'Jl. Raya Diponegoro No. 33, Sidoarjo', 'udmajujaya@gmail.com', 'Agus Pratama', '085712398765'),
('CST492', 'PT Sinar Mandiri', 'Jl. Pahlawan No. 44, Malang', 'ptsinarmandiri@gmail.com', 'Dewi Kusuma', '087812345678'),
('CST563', 'CV Sentosa Prima', 'Jl. Veteran No. 55, Lamongan', 'cvsentosaprima@gmail.com', 'Eko Wibowo', '089612345987');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_kondisi`
--

CREATE TABLE `tb_kondisi` (
  `kode_kondisi` varchar(255) NOT NULL,
  `nama_kondisi` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tb_kondisi`
--

INSERT INTO `tb_kondisi` (`kode_kondisi`, `nama_kondisi`) VALUES
('KND01', 'Original'),
('KND02', 'Basah'),
('KND03', 'Rusak');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_petugas`
--

CREATE TABLE `tb_petugas` (
  `kode_petugas` varchar(255) NOT NULL,
  `nama` varchar(255) NOT NULL,
  `username` varchar(255) NOT NULL,
  `password` varchar(255) NOT NULL,
  `telepon` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tb_petugas`
--

INSERT INTO `tb_petugas` (`kode_petugas`, `nama`, `username`, `password`, `telepon`) VALUES
('PTG101', 'Andi Pratama', 'andipratama', '202cb962ac59075b964b07152d234b70', '081234567890'),
('PTG245', 'Budi Santoso', 'budisantoso', '202cb962ac59075b964b07152d234b70', '082198765432'),
('PTG387', 'Citra Dewi', 'citradewi', '202cb962ac59075b964b07152d234b70', '085712345678'),
('PTG492', 'Dewi Lestari', 'dewilestari', '202cb962ac59075b964b07152d234b70', '087812398765'),
('PTG563', 'Eka Saputra', 'ekasaputra', '202cb962ac59075b964b07152d234b70', '089612345987');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_rak`
--

CREATE TABLE `tb_rak` (
  `kode_rak` varchar(255) NOT NULL,
  `nama_rak` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tb_rak`
--

INSERT INTO `tb_rak` (`kode_rak`, `nama_rak`) VALUES
('RK101', 'Rak A1'),
('RK102', 'Rak A2'),
('RK103', 'Rak A3'),
('RK104', 'Rak A4'),
('RK105', 'Rak B1'),
('RK106', 'Rak B2'),
('RK107', 'Rak B3'),
('RK108', 'Rak C1'),
('RK109', 'Rak C2'),
('RK110', 'Rak C3');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tb_sup`
--

CREATE TABLE `tb_sup` (
  `kode_sup` varchar(255) NOT NULL,
  `nama_sup` varchar(255) NOT NULL,
  `alamat_sup` text NOT NULL,
  `email_sup` varchar(255) NOT NULL,
  `cp_sup` varchar(255) NOT NULL,
  `telepon_sup` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data untuk tabel `tb_sup`
--

INSERT INTO `tb_sup` (`kode_sup`, `nama_sup`, `alamat_sup`, `email_sup`, `cp_sup`, `telepon_sup`) VALUES
('SUP101', 'PT Sumber Makmur', 'Jl. Raya Industri No. 12, Gresik', 'ptsumbermakmur@gmail.com', 'Hadi Santoso', '081345678901'),
('SUP245', 'CV Jaya Abadi', 'Jl. Veteran No. 45, Surabaya', 'cvjayaabadi@gmail.com', 'Rina Kusuma', '082234567890'),
('SUP387', 'UD Berkah Sejahtera', 'Jl. Sunan Giri No. 77, Lamongan', 'udberkahsejahtera@gmail.com', 'Agus Prasetyo', '085798765432'),
('SUP492', 'PT Maju Bersama', 'Jl. Ahmad Yani No. 89, Sidoarjo', 'ptmajubersama@gmail.com', 'Lestari Dewi', '087845612345'),
('SUP563', 'CV Sentosa Mandiri', 'Jl. Diponegoro No. 21, Malang', 'cvsentosamandiri@gmail.com', 'Eko Wibowo', '089634567812');

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `tb_admin`
--
ALTER TABLE `tb_admin`
  ADD PRIMARY KEY (`kode_admin`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `tb_admin`
--
ALTER TABLE `tb_admin`
  MODIFY `kode_admin` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
