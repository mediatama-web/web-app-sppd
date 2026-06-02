-- phpMyAdmin SQL Dump
-- version 5.1.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 23 Bulan Mei 2023 pada 17.02
-- Versi server: 10.4.22-MariaDB
-- Versi PHP: 7.4.27

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `newsppd`
--
CREATE DATABASE IF NOT EXISTS `newsppd` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE `newsppd`;

-- --------------------------------------------------------

--
-- Struktur dari tabel `biaya_hotel`
--

CREATE TABLE `biaya_hotel` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `provinsi` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kategori` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tarif_a` int(11) NOT NULL,
  `tarif_b` int(11) NOT NULL,
  `tarif_c` int(11) NOT NULL,
  `tarif_d` int(11) NOT NULL,
  `tarif_e` int(11) NOT NULL,
  `tarif_f` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `biaya_hotel`
--

INSERT INTO `biaya_hotel` (`id`, `provinsi`, `kategori`, `tarif_a`, `tarif_b`, `tarif_c`, `tarif_d`, `tarif_e`, `tarif_f`) VALUES
(1, 'ACEH', 'kategori1', 4420000, 3526000, 1294000, 556000, 556000, 556000),
(2, 'ACEH', 'kategori2', 3500000, 2000000, 700000, 300000, 300000, 300000),
(3, 'ACEH', 'kategori3', 2500000, 1000000, 500000, 0, 0, 0),
(4, 'SUMATERA UTARA', 'kategori1', 4960000, 1518000, 1100000, 530000, 530000, 530000),
(5, 'SUMATERA UTARA', 'kategori2', 3500000, 1000000, 600000, 300000, 300000, 300000),
(6, 'SUMATERA UTARA', 'kategori3', 2500000, 800000, 400000, 0, 0, 0),
(7, 'RIAU', 'kategori1', 3820000, 3119000, 1650000, 852000, 852000, 852000),
(8, 'RIAU', 'kategori2', 3500000, 2000000, 700000, 500000, 500000, 500000),
(9, 'RIAU', 'kategori3', 2500000, 1000000, 500000, 300000, 300000, 300000),
(10, 'KEPULAUAN RIAU', 'kategori1', 4275000, 1854000, 1037000, 792000, 792000, 792000),
(11, 'KEPULAUAN RIAU', 'kategori2', 3500000, 1000000, 500000, 500000, 500000, 500000),
(12, 'KEPULAUAN RIAU', 'kategori3', 2500000, 800000, 300000, 300000, 300000, 300000),
(13, 'JAMBI', 'kategori1', 4000000, 3337000, 1212000, 580000, 580000, 580000),
(14, 'JAMBI', 'kategori2', 3500000, 2000000, 600000, 300000, 300000, 0),
(15, 'JAMBI', 'kategori3', 2500000, 1000000, 400000, 0, 0, 0),
(16, 'SUMATERA BARAT', 'kategori1', 5236000, 3332000, 1353000, 650000, 650000, 650000),
(17, 'SUMATERA BARAT', 'kategori2', 3500000, 2000000, 700000, 300000, 300000, 300000),
(18, 'SUMATERA BARAT', 'kategori3', 2500000, 1000000, 500000, 0, 0, 0),
(19, 'SUMATERA SELATAN', 'kategori1', 5850000, 3083000, 1570000, 861000, 861000, 861000),
(20, 'SUMATERA SELATAN', 'kategori2', 3500000, 2000000, 500000, 300000, 300000, 0),
(21, 'SUMATERA SELATAN', 'kategori3', 2500000, 1000000, 300000, 0, 0, 0),
(22, 'LAMPUNG', 'kategori1', 4491000, 2067000, 1140000, 580000, 580000, 580000),
(23, 'LAMPUNG', 'kategori2', 3500000, 1000000, 700000, 300000, 300000, 300000),
(24, 'LAMPUNG', 'kategori3', 2500000, 800000, 500000, 0, 0, 0),
(25, 'BENGKULU', 'kategori1', 2071000, 1628000, 1546000, 630000, 630000, 630000),
(26, 'BENGKULU', 'kategori2', 1000000, 800000, 600000, 300000, 300000, 0),
(27, 'BENGKULU', 'kategori3', 900000, 500000, 400000, 0, 0, 0),
(28, 'BANGKA BELITUNG', 'kategori1', 3827000, 2838000, 1957000, 622000, 622000, 622000),
(29, 'BANGKA BELITUNG', 'kategori2', 3000000, 1000000, 700000, 300000, 300000, 0),
(30, 'BANGKA BELITUNG', 'kategori3', 2500000, 800000, 500000, 0, 0, 0),
(31, 'BANTEN', 'kategori1', 5725000, 2373000, 1000000, 718000, 718000, 718000),
(32, 'BANTEN', 'kategori2', 3500000, 1000000, 700000, 500000, 500000, 300000),
(33, 'BANTEN', 'kategori3', 2500000, 800000, 500000, 0, 0, 0),
(34, 'JAWA BARAT', 'kategori1', 5381000, 2755000, 1006000, 570000, 570000, 570000),
(35, 'JAWA BARAT', 'kategori2', 3500000, 1000000, 700000, 300000, 300000, 300000),
(36, 'JAWA BARAT', 'kategori3', 2500000, 800000, 500000, 0, 0, 0),
(37, 'D.K.I JAKARTA', 'kategori1', 5850000, 1490000, 992000, 730000, 730000, 730000),
(38, 'D.K.I JAKARTA', 'kategori2', 4500000, 1200000, 900000, 600000, 600000, 600000),
(39, 'D.K.I JAKARTA', 'kategori3', 3000000, 900000, 750000, 500000, 500000, 500000),
(40, 'JAWA TENGAH', 'kategori1', 4242000, 1480000, 954000, 600000, 600000, 600000),
(41, 'JAWA TENGAH', 'kategori2', 3500000, 1000000, 700000, 300000, 300000, 300000),
(42, 'JAWA TENGAH', 'kategori3', 2500000, 800000, 500000, 0, 0, 0),
(43, 'D.I YOGYAKARTA', 'kategori1', 5017000, 2695000, 1384000, 845000, 845000, 845000),
(44, 'D.I YOGYAKARTA', 'kategori2', 3500000, 1000000, 700000, 400000, 400000, 300000),
(45, 'D.I YOGYAKARTA', 'kategori3', 2500000, 800000, 500000, 300000, 300000, 0),
(46, 'JAWA TIMUR', 'kategori1', 4400000, 1605000, 1076000, 664000, 664000, 664000),
(47, 'JAWA TIMUR', 'kategori2', 3500000, 1000000, 700000, 400000, 400000, 400000),
(48, 'JAWA TIMUR', 'kategori3', 2500000, 800000, 500000, 0, 0, 0),
(49, 'BALI', 'kategori1', 4890000, 1946000, 990000, 910000, 910000, 910000),
(50, 'BALI', 'kategori2', 3500000, 1000000, 800000, 700000, 700000, 700000),
(51, 'BALI', 'kategori3', 2500000, 800000, 600000, 500000, 500000, 500000),
(52, 'NUSA TENGGARA BARAT', 'kategori1', 3500000, 2648000, 1418000, 580000, 580000, 580000),
(53, 'NUSA TENGGARA BARAT', 'kategori2', 3000000, 1000000, 700000, 300000, 300000, 300000),
(54, 'NUSA TENGGARA BARAT', 'kategori3', 2500000, 800000, 500000, 0, 0, 0),
(55, 'NUSA TENGGARA TIMUR', 'kategori1', 3000000, 1493000, 1355000, 550000, 550000, 550000),
(56, 'NUSA TENGGARA TIMUR', 'kategori2', 2500000, 800000, 700000, 300000, 300000, 0),
(57, 'NUSA TENGGARA TIMUR', 'kategori3', 2000000, 600000, 500000, 0, 0, 0),
(58, 'KALIMANTAN BARAT', 'kategori1', 2654000, 1538000, 1125000, 538000, 538000, 538000),
(59, 'KALIMANTAN BARAT', 'kategori2', 1500000, 1000000, 800000, 300000, 300000, 300000),
(60, 'KALIMANTAN BARAT', 'kategori3', 1000000, 800000, 600000, 0, 0, 0),
(61, 'KALIMANTAN TENGAH', 'kategori1', 4901000, 3391000, 1160000, 659000, 659000, 659000),
(62, 'KALIMANTAN TENGAH', 'kategori2', 2500000, 1000000, 600000, 300000, 300000, 300000),
(63, 'KALIMANTAN TENGAH', 'kategori3', 2000000, 800000, 400000, 0, 0, 0),
(64, 'KALIMANTAN SELATAN', 'kategori1', 4797000, 3316000, 1500000, 540000, 540000, 540000),
(65, 'KALIMANTAN SELATAN', 'kategori2', 3500000, 2000000, 800000, 300000, 300000, 300000),
(66, 'KALIMANTAN SELATAN', 'kategori3', 2500000, 1000000, 500000, 0, 0, 0),
(67, 'KALIMANTAN TIMUR', 'kategori1', 4000000, 2188000, 1507000, 804000, 804000, 804000),
(68, 'KALIMANTAN TIMUR', 'kategori2', 3500000, 1000000, 800000, 300000, 300000, 300000),
(69, 'KALIMANTAN TIMUR', 'kategori3', 2500000, 800000, 600000, 0, 0, 0),
(70, 'KALIMANTAN UTARA', 'kategori1', 4000000, 2188000, 1507000, 804000, 804000, 804000),
(71, 'KALIMANTAN UTARA', 'kategori2', 3500000, 1000000, 800000, 300000, 300000, 300000),
(72, 'KALIMANTAN UTARA', 'kategori3', 2500000, 800000, 600000, 0, 0, 0),
(73, 'SULAWESI UTARA', 'kategori1', 4919000, 2290000, 924000, 782000, 782000, 782000),
(74, 'SULAWESI UTARA', 'kategori2', 2500000, 1000000, 600000, 300000, 300000, 300000),
(75, 'SULAWESI UTARA', 'kategori3', 2000000, 800000, 400000, 0, 0, 0),
(76, 'GORONTALO', 'kategori1', 4168000, 2549000, 1431000, 764000, 764000, 764000),
(77, 'GORONTALO', 'kategori2', 3000000, 1000000, 800000, 500000, 500000, 0),
(78, 'GORONTALO', 'kategori3', 2000000, 800000, 600000, 0, 0, 0),
(79, 'SULAWESI BARAT', 'kategori1', 4076000, 2581000, 1075000, 704000, 704000, 704000),
(80, 'SULAWESI BARAT', 'kategori2', 3000000, 700000, 600000, 450000, 450000, 400000),
(81, 'SULAWESI BARAT', 'kategori3', 2000000, 500000, 300000, 200000, 200000, 0),
(82, 'SULAWESI SELATAN', 'kategori1', 4820000, 1550000, 1020000, 732000, 732000, 732000),
(83, 'SULAWESI SELATAN', 'kategori2', 3500000, 1000000, 800000, 600000, 600000, 600000),
(84, 'SULAWESI SELATAN', 'kategori3', 2000000, 800000, 700000, 500000, 500000, 500000),
(85, 'SULAWESI TENGAH', 'kategori1', 2309000, 2027000, 1567000, 951000, 951000, 951000),
(86, 'SULAWESI TENGAH', 'kategori2', 1500000, 1000000, 800000, 600000, 600000, 600000),
(87, 'SULAWESI TENGAH', 'kategori3', 1000000, 800000, 600000, 0, 0, 0),
(88, 'SULAWESI TENGGARA', 'kategori1', 2475000, 2059000, 1297000, 786000, 786000, 786000),
(89, 'SULAWESI TENGGARA', 'kategori2', 1500000, 1000000, 700000, 500000, 500000, 500000),
(90, 'SULAWESI TENGGARA', 'kategori3', 1000000, 800000, 400000, 0, 0, 0),
(91, 'MALUKU', 'kategori1', 3457000, 3240000, 1048000, 667000, 667000, 667000),
(92, 'MALUKU', 'kategori2', 2500000, 800000, 600000, 400000, 400000, 400000),
(93, 'MALUKU', 'kategori3', 2000000, 600000, 400000, 0, 0, 0),
(94, 'MALUKU UTARA', 'kategori1', 3440000, 3175000, 1073000, 600000, 600000, 600000),
(95, 'MALUKU UTARA', 'kategori2', 2500000, 1000000, 500000, 300000, 300000, 300000),
(96, 'MALUKU UTARA', 'kategori3', 2000000, 800000, 300000, 0, 0, 0),
(97, 'PAPUA', 'kategori1', 3859000, 3318000, 2521000, 829000, 829000, 829000),
(98, 'PAPUA', 'kategori2', 2500000, 1000000, 600000, 300000, 300000, 300000),
(99, 'PAPUA', 'kategori3', 2000000, 800000, 400000, 0, 0, 0),
(100, 'PAPUA BARAT', 'kategori1', 3872000, 3212000, 2056000, 718000, 718000, 718000),
(101, 'PAPUA BARAT', 'kategori2', 2500000, 1000000, 600000, 300000, 300000, 300000),
(102, 'PAPUA BARAT', 'kategori3', 2000000, 800000, 400000, 0, 0, 0);

-- --------------------------------------------------------

--
-- Struktur dari tabel `biaya_representasi`
--

CREATE TABLE `biaya_representasi` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `jabatan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `luar_daerah` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `dalam_daerah` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `biaya_representasi`
--

INSERT INTO `biaya_representasi` (`id`, `jabatan`, `luar_daerah`, `dalam_daerah`) VALUES
(1, 'Gubernur / Wakil Gubernur dan Pimpinan DPRD', '250000', '125000'),
(2, 'Eselon I', '200000', '100000'),
(3, 'Pejabat Eselon II, Anggota DPRD', '150000', '75000');

-- --------------------------------------------------------

--
-- Struktur dari tabel `dasar_peraturan`
--

CREATE TABLE `dasar_peraturan` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `kategori` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `deskripsi` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `dasar_peraturan`
--

INSERT INTO `dasar_peraturan` (`id`, `kategori`, `deskripsi`, `created_at`, `updated_at`) VALUES
(1, 'Peraturan Daerah Provinsi Sulawesi Barat', 'Nomor 8 Tahun 2022 tentang Anggaran Pendapatan dan Belanja Daerah Provinsi Sulawesi Barat Tahun Anggaran 2023', '2021-11-25 20:42:04', '2023-02-13 21:35:13'),
(2, 'Peraturan Gubernur Sulawesi Barat', 'Nomor 28 Tahun 2022 tentang Standar Harga Satuan Tahun Anggaran 2023', '2021-11-25 20:42:05', '2023-02-13 21:35:56'),
(3, 'Peraturan Gubernur Sulawesi Barat', 'Nomor 49 Tahun 2022 tentang Penjabaran Anggaran Pendapatan dan Belanja Daerah Provinsi Sulawesi Barat Tahun Anggaran 2023', '2021-11-25 20:42:05', '2023-02-13 21:36:21'),
(4, 'Dokumen Pelaksanaan Anggaran (DPA)', '', '2023-05-19 06:22:31', '2023-05-19 06:22:31');

-- --------------------------------------------------------

--
-- Struktur dari tabel `detail_surat`
--

CREATE TABLE `detail_surat` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `surat_tugas_id` bigint(20) NOT NULL,
  `no_sppd` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nip` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `detail_surat`
--

INSERT INTO `detail_surat` (`id`, `surat_tugas_id`, `no_sppd`, `nip`, `created_at`, `updated_at`) VALUES
(1, 2, '0002 /SPPD/DISKOMINFO-V/2023', 'Mustari Mula, S.SOS, M.A.P', '2023-05-21 22:45:29', '2023-05-21 22:45:29'),
(3, 3, '234.1 /SPPD/DISNAKER-V/2023', 'Idhan Haliq, S.E.', '2023-05-22 19:13:41', '2023-05-22 19:13:41'),
(4, 3, '234.2 /SPPD/DISNAKER-V/2023', 'H. Andi Farid Amri, S.Sos., M.M.', '2023-05-22 19:13:41', '2023-05-22 19:13:41'),
(6, 7, '0002.1 /SPPD/TRANS-V/2023', 'JUMARDIN, A.Md.Pi, SE', '2023-05-22 19:13:59', '2023-05-22 19:13:59'),
(7, 8, '0003 /SPPD/DISNAKER-V/2023', 'H. Andi Farid Amri, S.Sos., M.M.', '2023-05-22 20:03:05', '2023-05-22 20:03:05'),
(8, 8, '0003.1 /SPPD/DISNAKER-V/2023', 'Idhan Haliq, S.E.', '2023-05-22 20:03:05', '2023-05-22 20:03:05'),
(9, 9, '0003 /SPPD/TRANS-V/2023', 'H. IBRAHIM, S.Pd, M.Si', '2023-05-22 23:44:22', '2023-05-22 23:44:22'),
(10, 10, '0004 /SPPD/DISNAKER-V/2023', 'Qamaruddin Kamil, S.STP.', '2023-05-22 23:49:04', '2023-05-22 23:49:04'),
(11, 4, '0001 /SPPD/SATPOL-V/2023', 'Drs.Suardi Mappeabang', '2023-05-23 00:37:36', '2023-05-23 00:37:36');

-- --------------------------------------------------------

--
-- Struktur dari tabel `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `kepala_dinas`
--

CREATE TABLE `kepala_dinas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama_lengkap` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nip` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jabatan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `golongan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pangkat` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `unit` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tingkat_biaya` enum('A','B','C','D','E','F') COLLATE utf8mb4_unicode_ci NOT NULL,
  `foto` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `id_skpd` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `kepala_dinas`
--

INSERT INTO `kepala_dinas` (`id`, `nama_lengkap`, `nip`, `jabatan`, `golongan`, `pangkat`, `unit`, `tingkat_biaya`, `foto`, `created_at`, `updated_at`, `id_skpd`) VALUES
(1, 'Mustari Mula, S.SOS, M.A.P', '19680424 198810 1 001', 'Kepala Dinas', 'IV.c', 'Pembina Utama Muda', 'Dinas Komunikasi Informatika Persandian dan Statistik', 'B', '1684852363.png', '2023-05-21 22:19:26', '2023-05-23 06:32:43', 1),
(2, 'H. Andi Farid Amri, S.Sos., MM', '19810311 200604 1 017', 'Kepala Dinas', 'IV.b', 'Pembina Tk.I', 'Dinas Tenaga Kerja', 'B', '1684852328.png', '2023-05-22 18:39:11', '2023-05-23 06:32:08', 2),
(3, 'H. Ibrahim , S.Pd., M.Si', '19700501 199107 1 002', 'Kepala Dinas', 'IV.d', 'Pembina Utama Madya', 'Dinas Transmigrasi', 'B', '1684852277.png', '2023-05-22 18:41:01', '2023-05-23 06:31:17', 4),
(4, 'Bujaeramy Hassan, SH., M.Si', '19770512 201001 1 021', 'Kasatpol PP & DAMKAR', 'IV.c', 'Pembina Utama', 'SATPOLL PP & DAMKAR', 'B', '1684852297.png', '2023-05-22 18:51:43', '2023-05-23 06:31:37', 3),
(5, 'Drs. AMUJIB, MM', '19720511 199303 1 010', 'Kepala Badan', 'IV.c', 'Pembina Utama Muda', 'Badan Pengelolaan Keuangan dan Pendapatan Daerah', 'B', '1684852198.png', '2023-05-23 06:29:58', '2023-05-23 06:29:58', 5),
(6, 'Dr. Junda Maulana, M.Si', '19730219 200801 2 006', 'Kepala Badan', 'IV.c', 'Pembina Utama Muda', 'Badan Perencanaan Pembangunan Daerah', 'B', '1684853385.png', '2023-05-23 06:45:03', '2023-05-23 06:49:45', 6);

-- --------------------------------------------------------

--
-- Struktur dari tabel `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '2014_10_12_000000_create_users_table', 1),
(2, '2014_10_12_100000_create_password_resets_table', 1),
(3, '2019_08_19_000000_create_failed_jobs_table', 1),
(4, '2021_06_03_023258_create_kepala_dinas_table', 1),
(5, '2021_06_03_023258_create_pegawai_table', 1),
(6, '2021_06_03_043513_create_dasar_peraturan_table', 1),
(7, '2021_06_03_044544_create_tanda_tangan_dokumen_table', 1),
(8, '2021_06_07_044456_create_surat_tugas_kepala_table', 1),
(9, '2021_06_07_044456_create_surat_tugas_table', 1),
(10, '2021_06_12_054305_create_detail_surat_table', 1),
(11, '2021_06_16_044405_create_program_kerja_table', 1),
(12, '2021_06_21_074412_create_transportasi_to_bandara_table', 1),
(13, '2021_06_21_074701_create_transportasi_to_terminal_table', 1),
(14, '2021_06_25_082049_create_biaya_hotel_table', 1),
(15, '2021_06_28_072745_create_uang_harian_luar_table', 1),
(16, '2021_06_28_072941_create_uang_harian_dalam_table', 1),
(17, '2021_06_29_041015_create_biaya_representasi_table', 1),
(18, '2021_07_01_081805_create_program_kerja_kepala_table', 1),
(19, '2021_07_01_093546_create_spj_staff_table', 1),
(20, '2021_07_01_093628_create_spj_kepala_table', 1),
(21, '2021_11_26_091807_create_tipe_user_table', 2),
(22, '2021_11_27_031549_add_id_tipe_to_users_table', 3),
(23, '2021_11_27_035123_add_id_user_to_spj_kepala_table', 4),
(24, '2021_11_27_044431_add_id_user_to_spj_staff_table', 5),
(25, '2021_11_27_084609_add_id_user_to_surat_tugas_kepala_table', 6),
(26, '2021_11_28_042404_add_id_user_to_surat_tugas_table', 7);

-- --------------------------------------------------------

--
-- Struktur dari tabel `password_resets`
--

CREATE TABLE `password_resets` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `pegawai`
--

CREATE TABLE `pegawai` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama_lengkap` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nip` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jabatan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `golongan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pangkat` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `unit` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tingkat_biaya` enum('A','B','C','D','E','F') COLLATE utf8mb4_unicode_ci NOT NULL,
  `foto` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `id_skpd` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `pegawai`
--

INSERT INTO `pegawai` (`id`, `nama_lengkap`, `nip`, `jabatan`, `golongan`, `pangkat`, `unit`, `tingkat_biaya`, `foto`, `created_at`, `updated_at`, `id_skpd`) VALUES
(1, 'Mustari Mula, S.SOS, M.A.P', '19680424 198810 1 001', 'Kepala Dinas Komunikasi, Informatika, Persandian dan Statistik', 'IV.c', 'Pembina Utama Muda', '16', 'B', '1684810634.png', '2023-05-21 22:23:36', '2023-05-22 18:57:14', 1),
(2, 'Andi Hidayah Arif, S.Ksi., M.Si', '19790917 200604 2 015', 'Sekretaris Dinas', 'IV.a', 'Pembina', '16', 'C', '1684768162.jpg', '2023-05-21 22:24:38', '2023-05-22 07:09:22', 1),
(3, 'H. Andi Farid Amri, S.Sos., M.M.', '19810311 200604 1 017', 'Kepala Dinas Tenaga Kerja Daerah', 'IV.b', 'Pembina Tk.I', '9', 'B', '1684810589.jpg', '2023-05-22 18:48:30', '2023-05-22 18:56:29', 2),
(4, 'Bujaeramy Hassan, SH.,M.Si', '19750630 200212 1 010', 'Kasat Pol PP dan Damkar Prov.Sulbar', 'IV.c', 'Pembina Utama Muda', '7', 'B', '1684810458.jpg', '2023-05-22 18:54:18', '2023-05-22 18:54:18', 3),
(5, 'Jumardin, A.Md.Pi, SE', '198201272014031001', 'Bendahara Pengeluaran', 'III.b', 'Penata Muda Tingkat I', '27', 'D', '1684828698.png', '2023-05-22 18:54:20', '2023-05-22 23:58:18', 4),
(6, 'H. Ibrahim, S.Pd, M.Si', '19700501 199107 1 002', 'Kepala Dinas', 'IV.d', 'Pembina Utama Madya', '27', 'B', '1684828720.png', '2023-05-22 18:55:06', '2023-05-22 23:58:40', 4),
(7, 'Idhan Haliq, S.E.', '19820802 201410 1 999', 'Plt. Kepala Sub Bagian Umum dan Kepegawaian', 'III.b', 'Penata Muda Tk.I', '9', 'D', '1684818261.jpg', '2023-05-22 18:58:21', '2023-05-22 21:04:21', 2),
(8, 'Drs.Suardi Mappeabang', '19660305 199308 1 001', 'sekretaris', 'IV.b', 'Pembina Tingkat I', '7', 'C', '1684810806.png', '2023-05-22 19:00:06', '2023-05-22 19:00:06', 3),
(9, 'Lasmar, S.Pd', '19671215 198612 1 002', 'Kabid. Perlindungan Masyarakat', 'IV.b', 'Pembina Tingkat I', '7', 'C', '1684810958.png', '2023-05-22 19:02:38', '2023-05-22 19:02:38', 3),
(10, 'Muhammad, S.kep.,M.Kes', '19720715 199203 1 013', 'Kabid. Pemadam Kebakaran', 'IV.b', 'Pembina Tingkat I', '7', 'C', '1684811205.png', '2023-05-22 19:06:45', '2023-05-22 19:06:45', 3),
(11, 'Drs.Asyraf', '19660310 200604 1 021', 'Kabid.Penegakan Perundang-undangan Daeerah', 'IV.a', 'Pembina', '7', 'C', '1684811367.png', '2023-05-22 19:09:27', '2023-05-22 19:09:27', 3),
(12, 'H.Hidayat Rachman, SE., M.Si', '19810203 200212 1 003', 'Kabid. Tibum Tranmas', 'IV.a', 'Pembina', '7', 'C', '1684811528.png', '2023-05-22 19:12:08', '2023-05-22 19:12:08', 3),
(13, 'Muhammad Hasyim Saenong, S.Pd', '19650804 198604 1 002', 'Pol PP Ahli Muda', 'IV.a', 'Pembina', '7', 'D', '1684811776.png', '2023-05-22 19:16:16', '2023-05-22 19:16:16', 3),
(14, 'Agus Salim Machmud, SE.,M.A.P', '19750814 200604 1 010', 'Kasi.Satuan Linmas', 'IV.a', 'Pembina', '7', 'D', '1684812003.png', '2023-05-22 19:20:03', '2023-05-22 19:20:03', 3),
(15, 'Irwan Hidayat, S.Kom.,M.M', '19780119 200604 1 010', 'Kasi.Operasi dan Pengendalian', 'IV.a', 'Pembina', '7', 'D', '1684812172.png', '2023-05-22 19:22:52', '2023-05-22 19:22:52', 3),
(16, 'Abd. Muttalib, SH', '197110092006041017', 'Kasi. Kerjasama', 'III.d', 'Penata Tingkat I', '7', 'D', '1684813250.png', '2023-05-22 19:40:50', '2023-05-22 19:40:50', 3),
(17, 'Herman, SE', '197305152001121014', 'Kepala Subbagian Umum dan Kepegawaian', 'III.d', 'Penata Tingkat I', '7', 'D', '1684813354.png', '2023-05-22 19:42:34', '2023-05-22 19:42:34', 3),
(18, 'Achmad Ridha Pababari, S.IP', '198112312002121008', 'Kasi. Pengendalian dan Pengamanan', 'III.d', 'Penata Tingkat I', '7', 'D', '1684813456.png', '2023-05-22 19:44:16', '2023-05-22 19:44:16', 3),
(19, 'Patmawati, S.Sos', '197610062008042003', 'Kepala Subbagian Keuangan dan Aset', 'III.d', 'Penata Tingkat I', '7', 'D', '1684813591.jpg', '2023-05-22 19:46:31', '2023-05-22 19:46:31', 3),
(20, 'Nursyamsi, S.Sos', '198102282001122001', 'Kepala Subbagian Program dan Pelaporan', 'III.d', 'Penata Tingkat I', '7', 'D', '1684813735.png', '2023-05-22 19:48:55', '2023-05-22 19:48:55', 3),
(21, 'Darwis, S.Sos', '197402242010011005', 'Kasi. Evaluasi dan Pengawasan', 'III.c', 'Penata', '7', 'D', '1684813854.png', '2023-05-22 19:50:54', '2023-05-22 19:50:54', 3),
(22, 'Andi Juandi, SE', '197701072010011013', 'Kasi. Sarana dan Prasarana Operasiona', 'III.c', 'Penata', '7', 'D', '1684813949.png', '2023-05-22 19:52:29', '2023-05-22 19:52:29', 3),
(23, 'Asnovian G, SH', '198011082002121003', 'Kasi.Penyelidikan dan Penyidikan', 'III.c', 'Penata', '7', 'D', '1684814101.png', '2023-05-22 19:55:01', '2023-05-22 19:55:01', 3),
(24, 'Achmad Munandar M. Nadir, S.STP., M.Ec.Dev.', '199102042012061004', 'Kasi. Koordinasi dan Kerjasama antar Wilayah', 'III.c', 'Penata', '7', 'D', '1684814205.png', '2023-05-22 19:56:45', '2023-05-22 19:56:45', 3),
(25, 'Masdopir, S.Ag', '197508072010011021', 'Analis Kebijakan Ahli Muda', 'III.c', 'Penata', '7', 'D', '1684814307.png', '2023-05-22 19:58:27', '2023-05-22 19:58:27', 3),
(26, 'Mahput, SE', '197808292010011017', 'Penyusun Rencana Kebutuhan Sarana dan Prasarana', 'III.c', 'Penata', '7', 'E', '1684815207.png', '2023-05-22 20:00:42', '2023-05-22 20:13:27', 3),
(27, 'Muhbar, S.IP', '197508052008011013', 'Analis Pengembangan  SDM Aparatur', 'III.c', 'Penata', '7', 'E', '1684815448.png', '2023-05-22 20:02:40', '2023-05-22 20:17:28', 3),
(28, 'Rini Astutik, S.H.', '197906162011012008', 'Penyidik', 'III.c', 'Penata', '7', 'E', '1684814661.png', '2023-05-22 20:04:21', '2023-05-22 20:04:21', 3),
(29, 'Alwi, S.Pd., M.A.P.', '19691231 199106 1 003', 'Sekretaris Dinas Tenaga Kerja Daerah', 'IV.b', 'Pembina Tk.I', '9', 'F', '1684818400.jpg', '2023-05-22 21:06:40', '2023-05-22 21:06:40', 2),
(30, 'H. Andi Farid Kusno, S.Sos., M.Si.', '19690517 199003 1 013', 'Kepala UPTD BLK', 'IV.b', 'Pembina Tk.I', '9', 'F', '1684818533.jpg', '2023-05-22 21:08:53', '2023-05-22 21:08:53', 2),
(31, 'Sandy, S.E., M.A.P.', '19780124 200604 1 015', 'Kepala Bidang Pelatihan dan Penempatan Tenaga Kerja', 'IV.a', 'Pembina', '9', 'F', '1684818671.jpg', '2023-05-22 21:11:11', '2023-05-22 21:11:11', 2),
(32, 'Qamaruddin Kamil, S.STP.', '19860414 200602 1 001', 'Kepala Bidang Pembinaan Pengawasan Ketenagakerjaan dan K3', 'IV.a', 'Pembina', '9', 'F', '1684818771.jpg', '2023-05-22 21:12:51', '2023-05-22 21:12:51', 2),
(33, 'Muhammadong, S.E., M.A.P.', '19721017 200902 1 001', 'Kepala Bidang Hubungan Industrial dan Jaminan Sosial Tenaga Kerja', 'III.d', 'Penata Tk.I', '9', 'F', '1684818870.jpg', '2023-05-22 21:14:30', '2023-05-22 21:14:30', 2),
(34, 'Hj. Aristiani Maulana, S.E., M.Si.', '19681109 198903 2 004', 'Kepala UPTD Pengawasan Ketenagakerjaan Wilayah II', 'IV.a', 'Pembina', '9', 'F', '1684820887.jpg', '2023-05-22 21:19:18', '2023-05-22 21:48:07', 2),
(35, 'Mesra Yasin, S.Pd., M.Si.', '19691231 199203 1 166', 'Kepala Seksi Penyelenggaraan dan Pemasaran & Latihan UPTD BLK', 'IV.a', 'Pembina', '9', 'F', '1684819452.png', '2023-05-22 21:24:12', '2023-05-22 21:24:12', 2),
(36, 'Maman Suparman, A.Ma.Pd.', '19650615 198808 1 002', 'Kepala Sub Bagian Tata Usaha UPTD BLK', 'III.d', 'Penata Tk.I', '9', 'F', '1684819614.jpg', '2023-05-22 21:26:54', '2023-05-22 21:26:54', 2),
(37, 'Mansur, S.E.', '19681231 199103 1 133', 'Kepala Seksi Norma Kerja & Jamsostek Bidang Binwasnaker & K3', 'III.d', 'Penata Tk.I', '9', 'F', '1684819749.jpg', '2023-05-22 21:29:09', '2023-05-22 21:29:09', 2),
(38, 'Nursyamsi A, S.K.M., M.Tr.Adm.Kes.', '19800410 200604 2 026', 'Pengawas Ketenagakerjaan Ahli Muda', 'III.d', 'Penata Tk.I', '9', 'F', '1684819895.jpg', '2023-05-22 21:31:35', '2023-05-22 21:31:35', 2),
(39, 'Dermawan, S.IP.', '198303062010011028', 'Pol PP Ahli Muda', 'III.b', 'Penata Muda Tingkat I', '7', 'E', '1684819916.png', '2023-05-22 21:31:56', '2023-05-22 21:31:56', 3),
(40, 'Andi Daswadi, S.E.', '198411192010011018', 'Pol PP Ahli Muda', 'III.b', 'Penata Muda Tingkat I', '7', 'E', '1684820040.png', '2023-05-22 21:34:00', '2023-05-22 21:34:00', 3),
(41, 'Muh Yahya, S.IP.', '19840226 200901 1 007', 'Kepala Seksi Pengawasan Norma Kerja Perempuan dan Anak Bidang Binwasnaker & K3', 'III.c', 'Penata', '9', 'F', '1684820066.jpg', '2023-05-22 21:34:26', '2023-05-22 21:34:26', 2),
(42, 'Yuliana K. Manengkey, S.E., M.Si.', '19850423 200701 2 002', 'Kepala Seksi Pengupahan dan Jamsostek Bidang HI & Jamsostek', 'III.c', 'Penata', '9', 'F', '1684821177.jpg', '2023-05-22 21:36:03', '2023-05-22 21:52:57', 2),
(43, 'Otniel, S.IP', '198503132010011031', 'Pol PP Ahli Muda', 'III.c', 'Penata', '7', 'E', '1684820241.png', '2023-05-22 21:37:21', '2023-05-22 21:37:21', 3),
(44, 'Muh Taufik B, S.E.', '19800708 200701 1 010', 'Plt. Kepala Seksi Program dan Evaluasi UPTD BLK', 'III.c', 'Penata', '9', 'F', '1684820287.jpg', '2023-05-22 21:38:07', '2023-05-22 21:38:07', 2),
(45, 'Idrus S, S.IP', '198103312010011021', 'Pengendali Teknis Keamanan', 'III.c', 'Penata', '7', 'E', '1684820371.png', '2023-05-22 21:39:31', '2023-05-22 21:39:31', 3),
(46, 'Irsan Ariansyah, S.IP.', '19850701 201001 1 023', 'Kepala Seksi Pengembangan Perluasan Kesempatan Kerja Bidang P2TK', 'III.c', 'Penata', '9', 'F', '1684820453.jpg', '2023-05-22 21:40:53', '2023-05-22 21:40:53', 2),
(47, 'Iskandar, S.Ip', '198302122010011019', 'Analis Kebakaran', 'III.c', 'Penata', '7', 'E', '1684820584.png', '2023-05-22 21:43:04', '2023-05-22 21:43:04', 3),
(48, 'Hj. Wardani AM, S.E.', '19800616 201408 2 001', 'Kepala UPTD Pengawasan Ketenagakerjaan Wilayah I', 'III.b', 'Penata Muda Tk.I', '9', 'F', '1684820934.jpg', '2023-05-22 21:44:30', '2023-05-22 21:48:54', 2),
(49, 'Hambali, S.IP', '198110232010011015', 'Penata Teknis Keamanan', 'III.c', 'Penata', '7', 'E', '1684820764.png', '2023-05-22 21:46:04', '2023-05-22 21:46:04', 3),
(50, 'Muh Yusrifan Isra, S.STP., M.Si.', '19920604 201507 1 001', 'Kepala Sub Bagian Tata Usaha UPTD Pengawasan Ketenagakerjaan Wilayah I', 'III.b', 'Penata Muda Tk.I', '9', 'F', '1684820800.jpg', '2023-05-22 21:46:40', '2023-05-22 21:46:40', 2),
(51, 'M. Kadir, S.IP.', '197802012010011021', 'Analis Kebakaran Ahli Muda', 'III.b', 'Penata Muda Tingkat I', '7', 'D', '1684820897.png', '2023-05-22 21:48:17', '2023-05-22 21:48:17', 3),
(52, 'Supriadi A, S.IP', '197101312010011004', 'Pol PP Pertama', 'III.b', 'Penata Muda Tingkat I', '7', 'E', '1684821073.png', '2023-05-22 21:51:13', '2023-05-22 21:51:13', 3),
(53, 'Abdul Majid, S.STP.', '19931202 201609 1 003', 'Kepala Seksi Persyaratan Kerja Kelembagaan & Kerjasama HI Bidang HI & Jamsostek', 'III.b', 'Penata Muda Tk.I', '9', 'F', '1684821137.jpg', '2023-05-22 21:52:17', '2023-05-22 21:52:17', 2),
(54, 'Muhammad Abdu, S.IP', '197708132010011017', 'Pol PP Pertama', 'III.b', 'Penata Muda Tingkat I', '7', 'E', '1684821169.png', '2023-05-22 21:52:49', '2023-05-22 21:52:49', 3),
(55, 'A.M. Arnas Patonangi M, S.E., M.Si.', '19770209 201410 1 001', 'Kepala Seksi Pelatihan dan Produktivitas Bidang P2TK', 'III.c', 'Penata', '9', 'F', '1684821304.jpg', '2023-05-22 21:55:04', '2023-05-22 21:55:04', 2),
(56, 'H. Yuswanto, S.E.', '19640627 198603 1 013', 'Mediator Hubungan Industrial Ahli Madya', 'IV.a', 'Pembina', '9', 'F', '1684821501.jpg', '2023-05-22 21:58:21', '2023-05-22 21:58:21', 2),
(57, 'Hikmawati, S.Sos.', '19751231 200701 2 076', 'Pengantar Kerja Ahli Muda', 'III.d', 'Penata Tk.I', '9', 'F', '1684821575.jpg', '2023-05-22 21:59:35', '2023-05-22 21:59:35', 2),
(58, 'Emilia, S.E.', '19771201 200902 2 002', 'Mediator Hubungan Industrial Ahli Muda', 'III.d', 'Penata Tk.I', '9', 'F', '1684821668.jpg', '2023-05-22 22:01:08', '2023-05-22 22:01:08', 2),
(59, 'M. Ismail Malik, S.E.', '19710128 200312 1 003', 'Analis Bahan Persyaratan Kerja', 'III.d', 'Penata Tk.I', '9', 'F', '1684821760.png', '2023-05-22 22:02:40', '2023-05-22 22:02:40', 2),
(60, 'Epath Rarukan, S.Pd.', '19790615 200604 1 029', 'Instruktur Ahli Muda', 'III.d', 'Penata Tk.I', '9', 'F', '1684821845.png', '2023-05-22 22:04:05', '2023-05-22 22:04:05', 2),
(61, 'Iskandar Anggar Kusuma, S.E.', '19840824 200604 1 004', 'Pengantar Kerja Ahli Muda', 'III.d', 'Penata Tk.I', '9', 'F', '1684822186.jpg', '2023-05-22 22:09:46', '2023-05-22 22:09:46', 2),
(62, 'Dwi Elineng Fitrianingsih, S.IP., M.Si.', '19880519 200701 2 001', 'Analis Kinerja', 'III.d', 'Penata Tk.I', '9', 'F', '1684822282.png', '2023-05-22 22:11:22', '2023-05-22 22:11:22', 2),
(63, 'Suriya Handayani, S.Kom.', '19810215 201001 2 010', 'Pengantar Kerja Ahli Muda', 'III.d', 'Penata Tk.I', '9', 'F', '1684822358.jpg', '2023-05-22 22:12:38', '2023-05-22 22:12:38', 2),
(64, 'Herlina, S.E.', '19850505 201001 2 031', 'Arsiparis Ahli Muda', 'III.c', 'Penata', '9', 'F', '1684822455.jpg', '2023-05-22 22:14:15', '2023-05-22 22:14:15', 2),
(65, 'Palalunan, S.Sos.', '19850905 201001 1 014', 'Pengawas Ketenagakerjaan Ahli Muda', 'III.c', 'Penata', '9', 'F', '1684822520.jpg', '2023-05-22 22:15:20', '2023-05-22 22:15:20', 2),
(66, 'Muhammad Abdu, S.IP', '197708132010011017', 'Pol PP Pertama', 'III.b', 'Penata Muda Tingkat I', '7', 'E', '1684824341.png', '2023-05-22 22:45:41', '2023-05-22 22:45:41', 3),
(67, 'Damsyir Achyadi Umar, S.IP', '198007152010011026', 'Pol PP Pertama', 'III.b', 'Penata Muda Tingkat I', '7', 'E', '1684824637.png', '2023-05-22 22:50:37', '2023-05-22 22:50:37', 3),
(68, 'Awaluddin, S.IP', '198304122010011045', 'Pol PP Pertama', 'III.b', 'Penata Muda Tingkat I', '7', 'E', '1684824750.png', '2023-05-22 22:52:30', '2023-05-22 22:52:30', 3),
(69, 'Nasaruddin Badawi, S.IP', '197405012010011007', 'Pol PP Pertama', 'III.b', 'Penata Muda Tingkat I', '7', 'E', '1684824833.png', '2023-05-22 22:53:53', '2023-05-22 22:53:53', 3),
(70, 'Ahmad, S.IP', '198409232010011029', 'Pol PP Pertama', 'III.b', 'Penata Muda Tingkat I', '7', 'E', '1684824971.png', '2023-05-22 22:56:11', '2023-05-22 22:56:11', 3),
(71, 'Mustafa, S.E', '198112102010011015', 'Pol PP Pertama', 'III.b', 'Penata Muda Tingkat I', '7', 'E', '1684825119.png', '2023-05-22 22:58:39', '2023-05-22 22:58:39', 3),
(72, 'Karman, S.IP.', '197502192010011008', 'Pol PP Pertama', 'III.b', 'Penata Muda Tingkat I', '7', 'E', '1684825218.png', '2023-05-22 23:00:18', '2023-05-22 23:00:18', 3),
(73, 'Abd. Salim, S.IP.', '198006282010011014', 'Pol PP Pertama', 'III.b', 'Penata Muda Tingkat I', '7', 'E', '1684825386.png', '2023-05-22 23:03:06', '2023-05-22 23:03:06', 3),
(74, 'Andi Sumadi, S.E.', '198202202010011020', 'Pengendali Teknis Keamanan', 'III.b', 'Penata Muda Tingkat I', '7', 'E', '1684825486.png', '2023-05-22 23:04:46', '2023-05-22 23:04:46', 3),
(75, 'Rudianto, S.IP', '198403152010011029', 'Penata Teknis Keamanan', 'III.b', 'Penata Muda Tingkat I', '7', 'E', '1684825574.png', '2023-05-22 23:06:14', '2023-05-22 23:06:14', 3),
(76, 'Muh. Yusuf, S.IP', '197412312010011052', 'Penata Teknis Keamanan', 'III.b', 'Penata Muda Tingkat I', '7', 'E', '1684825712.png', '2023-05-22 23:08:32', '2023-05-22 23:08:32', 3),
(77, 'Rudi Wibowo, S.E.', '197812072010011012', 'Analis Laporan Hasil Pengawasan', 'III.b', 'Penata Muda Tingkat I', '7', 'E', '1684825807.png', '2023-05-22 23:10:07', '2023-05-22 23:10:07', 3),
(80, 'Hendranata, S.E.', '198404232010011030', 'Analis Perencanaan dan Kerjasama', 'III.b', 'Penata Muda Tingkat I', '7', 'E', '1684826423.png', '2023-05-22 23:20:23', '2023-05-22 23:20:23', 3),
(81, 'Subhan Sofyan Suri, S.IP', '198606282010011014', 'Analis Keamanan', 'III.b', 'Penata Muda Tingkat I', '7', 'E', '1684826492.png', '2023-05-22 23:21:32', '2023-05-22 23:21:32', 3),
(82, 'Komeni Muhiddin, S.IP', '198210042010011018', 'Penata Teknis Keamanan', 'III.b', 'Penata Muda Tingkat I', '7', 'E', '1684826624.png', '2023-05-22 23:23:44', '2023-05-22 23:23:44', 3),
(83, 'Sugianto, S.E.Sy', '198305042010011029', 'Penyusun Rencana Pengawasan', 'III.b', 'Penata Muda Tingkat I', '7', 'E', '1684826737.png', '2023-05-22 23:25:37', '2023-05-22 23:25:37', 3),
(84, 'Gunawan Y, S.E', '196707252010011003', 'Analis Perlindungan Masyarakat', 'III.b', 'Penata Muda Tingkat I', '7', 'E', '1684826937.png', '2023-05-22 23:28:57', '2023-05-22 23:28:57', 3),
(85, 'Supardi, S.IP.', '197704152010011017', 'Pengendali Teknis Keamanan', 'III.b', 'Penata Muda Tingkat I', '7', 'E', '1684827145.png', '2023-05-22 23:32:25', '2023-05-22 23:32:25', 3),
(86, 'Edy Syam, S.IP.', '198206132014111001', 'Kustodian Barang Milik Negara', 'III.b', 'Penata Muda Tingkat I', '7', 'E', '1684827472.png', '2023-05-22 23:37:52', '2023-05-22 23:37:52', 3),
(87, 'Muh. Dadang, S.IP.', '198206232010011028', 'Penata Laporan Keuangan', 'III.b', 'Penata Muda Tingkat I', '7', 'E', '1684827738.png', '2023-05-22 23:42:18', '2023-05-22 23:42:18', 3);

-- --------------------------------------------------------

--
-- Struktur dari tabel `program_kerja`
--

CREATE TABLE `program_kerja` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `kode_kegiatan` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_kegiatan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jenis_perjalanan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nilai` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_rekening` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `unit` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_skpd` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `program_kerja`
--

INSERT INTO `program_kerja` (`id`, `kode_kegiatan`, `nama_kegiatan`, `jenis_perjalanan`, `nilai`, `kode_rekening`, `unit`, `id_skpd`, `created_at`, `updated_at`) VALUES
(1, '2.16.01.1.01.01 / 5.1.02.04.01.0003', 'Penyusunan Dokumen Perencanaan Perangkat Daerah', 'Dinas Dalam Daerah', '11734020', '0', '16', 1, '2023-05-21 22:28:53', '2023-05-21 22:28:53'),
(2, '2.16.01.1.01.01 / 5.1.02.04.01.0001', 'Penyusunan Dokumen Perencanaan Perangkat Daerah', 'Dinas Luar Daerah', '11744000', '0', '16', 1, '2023-05-21 22:29:30', '2023-05-21 22:29:30'),
(3, '3.32.01.1.01.07 / 5.1.02.04.01.0003', 'Evaluasi Kinerja Perangkat Daerah', 'Dinas Dalam Daerah', '325708980', '0', '27', 4, '2023-05-22 19:02:15', '2023-05-22 19:02:15'),
(4, '1.32.01.01.05 / 5.1.02.02.09.0004', 'Pengawasan Ketenagakerjaan', 'Dinas Dalam Daerah', '95560000', '0', '9', 2, '2023-05-22 19:06:35', '2023-05-22 19:06:35');

-- --------------------------------------------------------

--
-- Struktur dari tabel `program_kerja_kepala`
--

CREATE TABLE `program_kerja_kepala` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `kode_kegiatan` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_kegiatan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jenis_perjalanan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nilai` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_rekening` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `unit` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `id_skpd` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `skpd`
--

CREATE TABLE `skpd` (
  `id_skpd` bigint(20) NOT NULL,
  `nama_skpd` varchar(255) NOT NULL,
  `alamat_skpd` text NOT NULL,
  `email_skpd` varchar(255) NOT NULL,
  `web_skpd` varchar(255) NOT NULL,
  `bendahara` varchar(255) NOT NULL,
  `nip_bend` varchar(225) NOT NULL,
  `no_surat` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data untuk tabel `skpd`
--

INSERT INTO `skpd` (`id_skpd`, `nama_skpd`, `alamat_skpd`, `email_skpd`, `web_skpd`, `bendahara`, `nip_bend`, `no_surat`) VALUES
(1, 'Dinas Komunikasi, Informatika, Persandian dan Statistik', 'Jl. Abdul Malik Pattana Endeng Komp. Perkantoran Gubernur Sulbar Mamuju 91511', 'kominfo@sulbarprov.go.id', 'https://kominfo.sulbarprov.go.id', 'Yerianto, A.Md Kom', '19870428 201001 1 003', 'KOMINFO'),
(2, 'Dinas Tenaga Kerja', 'Jl. Abdul Malik Pattana Endeng Komp. Perkantoran Gubernur Sulbar Mamuju 91511', 'disnaker@sulbarprov.go.id', 'https://disnaker.sulbarprov.go.id', 'Suprianto, S.IP', '19821117 201010 1 031', 'DISNAKER'),
(3, 'Satuan Polisi Pamong Praja dan Pemadam Kebakaran', 'Jl. Abdul Malik Pattana Endeng Komp. Perkantoran Gubernur Sulbar Mamuju 91511', 'satpolpp@sulbarprov.go.id', 'https://satpolpp.sulbarprov.go.id', 'Muhammad Yasin, S.IP', '19770512 201001 1 021', 'SATPOL'),
(4, 'Dinas Transmigrasi', 'Jl. Abdul Malik Pattana Endeng Komp. Perkantoran Gubernur Sulbar Mamuju 91511', 'transmigrasi@sulbarprov.go.id', 'https://transmigarasi.sulbarprov.go.id', 'Jumardin, SE', '19820127 201403 1 001', 'TRANS'),
(5, 'Badan Pengelolaan Keuangan dan Pendapatan Daerah', 'Jl. Abdul Malik Pattana Endeng Komp. Perkantoran Gubernur Sulbar Mamuju 91511', 'bpkpd@sulbarprov.go.id', 'https://bpkpd.sulbarprov.go.id', 'NURHAYATI, SE., MM', '1986000009390311', 'BPKPD'),
(6, 'Badan Perencanaan Pembangunan Daerah', 'Jl. Abdul Malik Pattana Endeng Komp. Perkantoran Gubernur Sulbar Mamuju 91511', 'bappeda@sulbarprov.go.id', 'https://bappeda.sulbarprov.go.id', 'abc', '1986000009390311', 'BAPPEDA');

-- --------------------------------------------------------

--
-- Struktur dari tabel `spj_kepala`
--

CREATE TABLE `spj_kepala` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tanggal` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `no_sppd` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_lengkap` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nip` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jabatan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pangkat` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `golongan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `unit` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tingkat_biaya` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tanggal_berangkat` date NOT NULL,
  `tanggal_kembali` date NOT NULL,
  `selama` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tinggal_to_bandara_terminal` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `bandara_terminal_to_tujuan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tujuan_bandara_terminal` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `bandara_terminal_tinggal` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `biaya_hotel` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `belanja_bbm` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `transport_pp` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `medical_checkup` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_riil` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `uang_harian` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `biaya_transportasi_darat` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `biaya_tiket_pesawat` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `biaya_bahan_bakar` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `biaya_penginapan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `biaya_representase` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `daftar_pernyataan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_perjalanan_dinas` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_kegiatan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nilai_kegiatan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sisa_nilai_kegiatan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_rekening` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `keperluan` varchar(1000) COLLATE utf8mb4_unicode_ci NOT NULL,
  `daerah_tujuan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `instansi_tujuan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `keberangkatan_nama_pesawat_ka_bus_kapal_lainnya` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `keberangkatan_kode_booking` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `keberangkatan_nomor_tiket` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `keberangkatan_nomor_seat` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `keberangkatan_nomor_flight` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kedatangan_nama_pesawat_ka_bus_kapal_lainnya` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kedatangan_kode_booking` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kedatangan_nomor_tiket` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kedatangan_nomor_seat` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kedatangan_nomor_flight` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_hotel` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nomor_kamar` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tgl_checkin` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tgl_checkout` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `telp_hotel` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `alamat_hotel` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `dokumen_pendukung` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jumlah_total` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `id_user` int(11) NOT NULL,
  `id_skpd` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `spj_staff`
--

CREATE TABLE `spj_staff` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tanggal` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `no_sppd` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_lengkap` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nip` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jabatan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pangkat` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `golongan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `unit` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tingkat_biaya` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tanggal_berangkat` date NOT NULL,
  `tanggal_kembali` date NOT NULL,
  `selama` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tinggal_to_bandara_terminal` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bandara_terminal_to_tujuan` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tujuan_bandara_terminal` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bandara_terminal_tinggal` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `biaya_hotel` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `belanja_bbm` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `transport_pp` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `medical_checkup` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `total_riil` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `uang_harian` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `biaya_transportasi_darat` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `biaya_tiket_pesawat` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `biaya_bahan_bakar` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `biaya_penginapan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `biaya_representase` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `daftar_pernyataan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_perjalanan_dinas` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_kegiatan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nilai_kegiatan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sisa_nilai_kegiatan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kode_rekening` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `keperluan` varchar(1000) COLLATE utf8mb4_unicode_ci NOT NULL,
  `daerah_tujuan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `instansi_tujuan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `keberangkatan_nama_pesawat_ka_bus_kapal_lainnya` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `keberangkatan_kode_booking` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `keberangkatan_nomor_tiket` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `keberangkatan_nomor_seat` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `keberangkatan_nomor_flight` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kedatangan_nama_pesawat_ka_bus_kapal_lainnya` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kedatangan_kode_booking` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kedatangan_nomor_tiket` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kedatangan_nomor_seat` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `kedatangan_nomor_flight` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nama_hotel` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nomor_kamar` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tgl_checkin` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tgl_checkout` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `telp_hotel` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `alamat_hotel` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `dokumen_pendukung` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jumlah_total` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `id_user` int(11) NOT NULL,
  `id_skpd` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `spj_staff`
--

INSERT INTO `spj_staff` (`id`, `tanggal`, `no_sppd`, `nama_lengkap`, `nip`, `jabatan`, `pangkat`, `golongan`, `unit`, `tingkat_biaya`, `tanggal_berangkat`, `tanggal_kembali`, `selama`, `tinggal_to_bandara_terminal`, `bandara_terminal_to_tujuan`, `tujuan_bandara_terminal`, `bandara_terminal_tinggal`, `biaya_hotel`, `belanja_bbm`, `transport_pp`, `medical_checkup`, `total_riil`, `uang_harian`, `biaya_transportasi_darat`, `biaya_tiket_pesawat`, `biaya_bahan_bakar`, `biaya_penginapan`, `biaya_representase`, `daftar_pernyataan`, `total_perjalanan_dinas`, `kode_kegiatan`, `nilai_kegiatan`, `sisa_nilai_kegiatan`, `kode_rekening`, `keperluan`, `daerah_tujuan`, `instansi_tujuan`, `keberangkatan_nama_pesawat_ka_bus_kapal_lainnya`, `keberangkatan_kode_booking`, `keberangkatan_nomor_tiket`, `keberangkatan_nomor_seat`, `keberangkatan_nomor_flight`, `kedatangan_nama_pesawat_ka_bus_kapal_lainnya`, `kedatangan_kode_booking`, `kedatangan_nomor_tiket`, `kedatangan_nomor_seat`, `kedatangan_nomor_flight`, `nama_hotel`, `nomor_kamar`, `tgl_checkin`, `tgl_checkout`, `email`, `telp_hotel`, `alamat_hotel`, `dokumen_pendukung`, `jumlah_total`, `created_at`, `updated_at`, `id_user`, `id_skpd`) VALUES
(1, '2023-05-22', '0002 /SPPD/DISKOMINFO-V/2023', 'Mustari Mula, S.SOS, M.A.P', '19680424 198810 1 001', 'Kepala Dinas', 'Pembina Utama Muda', 'IV.c', 'DINAS KOMUNIKASI, INFORMATIKA, PERSANDIAN DAN STATISTIK', 'B', '2023-05-22', '2023-05-25', '4', '0', '0', '0', '0', '900000', '0', '0', '0', '900000', '1720000', '0', '0', '1000000', '3000000', '600000', '900000', '6320000', '2.16.01.1.01.01 / 5.1.02.04.01.0001', '19864000', '11744000', '0', 'Melakukan Koordinasi Terkait TTE di Makassar pada tanggal 23 s/d 24 Mei 2023', 'Makassar', 'DISKOMINFO SULSEL', '-', '-', '-', '-', '-', '-', '-', '-', '-', '-', 'MALEO', '222', '2023-05-23', '2023-05-25', 'maleo@gmail.com', '04113898392', 'Makassar', '1684739316Book1.pdf', '7220000', '2023-05-21 23:08:36', '2023-05-21 23:08:36', 53, 1),
(2, '2023-05-23', '0002 /SPPD/TRANS-V/2023', 'H. IBRAHIM, S.Pd, M.Si', '19700501 199107 1 002', 'Kepala Dinas', 'Pembina Utama Madya', 'IV.d', 'Dinas Transmigrasi', 'B', '2023-05-23', '2023-05-25', '3', '0', '0', '0', '0', '600000', '0', '0', '0', '600000', '1290000', '1000000', '0', '0', '0', '450000', '600000', '2740000', '3.32.01.1.01.07 / 5.1.02.04.01.0003', '329648980', '325708980', '0', 'Mengikuti Rapat Sinkronisasi ...... di Makassar pada tanggal 24 Mei 2023', 'Makassar', 'Transmigrasi Kota Makassar', '-', '-', '-', '-', '-', '-', '-', '-', '-', '-', 'MALEO', '203', '2023-05-24', '2023-05-25', 'maleo@gmail.com', '04113898392', 'Makassar', '1684812677Book1.pdf', '3340000', '2023-05-22 19:31:17', '2023-05-22 19:31:17', 60, 4),
(3, '2023-05-23', '234.1 /SPPD/DISNAKER-V/2023', 'Idhan Haliq, S.E.', '19820802 201410 1 002', 'Plt. Kepala Sub Bagian Umum dan Kepegawaian', 'Penata Muda Tk.I', 'III.b', 'Dinas Tenaga Kerja', 'D', '2023-05-22', '2023-05-24', '3', '0', '0', '0', '0', '240000', '0', '0', '0', '240000', '1230000', '270000', '0', '0', '240000', '0', '240000', '1740000', '1.32.01.01.05 / 5.1.02.02.09.0004', '100000000', '97780000', '0', 'Melakukan Koordinasi Terkait TTE di Makassar pada tanggal 23 s/d 24 Mei 2023', 'Makassar', 'Dinas Transmigrasi Kota Makassar', '-', '-', '-', '-', '-', '-', '-', '-', '-', '-', '-', '-', '2023-05-23', '2023-05-25', '-', '-', '-', '1684813219SDM NAKER.pdf', '1980000', '2023-05-22 19:40:19', '2023-05-22 19:40:19', 54, 2),
(4, '2023-05-23', '234.1 /SPPD/DISNAKER-V/2023', 'Idhan Haliq, S.E.', '19820802 201410 1 002', 'Plt. Kepala Sub Bagian Umum dan Kepegawaian', 'Penata Muda Tk.I', 'III.b', 'Dinas Tenaga Kerja', 'D', '2023-05-22', '2023-05-24', '3', '0', '0', '0', '0', '14000', '0', '0', '0', '14000', '1230000', '270000', '0', '0', '240000', '0', '240000', '1980000', '1.32.01.01.05 / 5.1.02.02.09.0004', '95560000', '93566000', '0', 'Melakukan Koordinasi Terkait TTE di Makassar pada tanggal 23 s/d 24 Mei 2023', 'Makassar', 'Dinas Transmigrasi Kota Makassar', '-', '-', '-', '-', '-', '-', '-', '-', '-', '-', '-', '-', '2023-05-24', '2023-05-25', '-', '-', '-', '16848243881313.jpg', '1994000', '2023-05-22 19:42:52', '2023-05-22 22:46:28', 55, 2);

-- --------------------------------------------------------

--
-- Struktur dari tabel `surat_tugas`
--

CREATE TABLE `surat_tugas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `no_surat_tugas` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tanggal` date NOT NULL,
  `tanggal_berangkat` date NOT NULL,
  `tanggal_kembali` date NOT NULL,
  `selama` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `alat_angkutan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tempat_berangkat` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tempat_tujuan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `dasar_surat` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `telaah` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `uraian` varchar(1500) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sumber_anggaran` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `mulai_berlaku` date NOT NULL,
  `tanda_tangan_dokumen_id` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `id_user` int(11) NOT NULL,
  `id_skpd` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `surat_tugas`
--

INSERT INTO `surat_tugas` (`id`, `no_surat_tugas`, `tanggal`, `tanggal_berangkat`, `tanggal_kembali`, `selama`, `alat_angkutan`, `tempat_berangkat`, `tempat_tujuan`, `dasar_surat`, `telaah`, `uraian`, `sumber_anggaran`, `mulai_berlaku`, `tanda_tangan_dokumen_id`, `created_at`, `updated_at`, `id_user`, `id_skpd`) VALUES
(2, '0002/ST/KOMINFO-V/2023', '2023-05-22', '2023-05-22', '2023-05-25', '4', 'Kendaraan Dinas', 'Mamuju', 'Makassar', '-', '-', 'Melakukan Koordinasi Terkait TTE di Makassar pada tanggal 23 s/d 24 Mei 2023', 'Anggaran Dinas Komunikasi, Informatika, Persandian dan Statistik Tahun Anggaran 2023', '2023-05-22', 1, '2023-05-21 22:43:40', '2023-05-22 01:15:16', 52, 1),
(3, '0002/ST/NAKER-V/2023', '2023-05-22', '2023-05-22', '2023-05-24', '3', 'Kendaraan Dinas', 'Mamuju', 'Makassar', '-', '-', 'Melakukan Koordinasi Terkait TTE di Makassar pada tanggal 23 s/d 24 Mei 2023', 'Anggaran Dinas Tenaga Kerja Tahun Anggaran 2023', '2023-05-22', 5, '2023-05-22 15:36:00', '2023-05-22 19:14:55', 54, 2),
(4, '0001/ST/SATPOL-V/2023', '2023-05-22', '2023-05-22', '2023-05-24', '3', 'Kendaraan Dinas', 'Mamuju', 'Makassar', '-', '-', 'Melakukan Koordinasi Terkait TTE di Makassar pada tanggal 23 s/d 24 Mei 2023', 'Anggaran Satuan Polisi Pamong Praja dan Pemadam Kebakaran Tahun Anggaran 2023', '2023-05-22', 2, '2023-05-22 15:36:00', '2023-05-22 17:54:34', 56, 3),
(6, '0001/ST/TRANS-V/2023', '2023-05-23', '2023-05-23', '2023-05-27', '4', 'Kendaraan Dinas', 'Mamuju', 'Makassar', '-', '-', '-', 'Anggaran Dinas Transmigrasi Tahun Anggaran 2023', '2023-05-23', 1, '2023-05-23 02:47:03', '2023-05-23 02:47:03', 58, 4),
(7, '0002/ST/TRANS-V/2023', '2023-05-23', '2023-05-23', '2023-05-25', '3', 'Kendaraan Umum', 'Mamuju', 'Makassar', '-', '-', 'Mengikuti Rapat Sinkronisasi ...... di Makassar pada tanggal 24 Mei 2023', 'Anggaran Dinas Transmigrasi Tahun Anggaran 2023', '2023-05-23', 3, '2023-05-22 19:12:54', '2023-05-22 23:40:32', 58, 4),
(8, '0003/ST/DISNAKER-V/2023', '2023-05-23', '2023-05-23', '2023-05-26', '4', 'Kendaraan Umum', 'Mamuju', 'Mamuju Tengah', '-', '-', '-', 'Anggaran Dinas Tenaga Kerja Tahun Anggaran 2023', '2023-05-23', 5, '2023-05-22 20:02:01', '2023-05-22 20:02:01', 54, 2),
(9, '0003/ST/TRANS-V/2023', '2023-05-23', '2023-05-24', '2023-05-26', '3', 'Kendaraan Dinas', 'Mamuju', 'Makassar', '-', '-', '-', 'Anggaran Dinas Transmigrasi Tahun Anggaran 2023', '2023-05-23', 4, '2023-05-22 23:43:39', '2023-05-22 23:43:39', 58, 4),
(10, '0004/ST/DISNAKER-V/2023', '2023-05-23', '2023-05-23', '2023-05-26', '4', 'Kendaraan Dinas', 'Mamuju', 'Makassar', '-', '-', '-', 'Anggaran Dinas Tenaga Kerja Tahun Anggaran 2023', '2023-05-23', 8, '2023-05-22 23:48:12', '2023-05-22 23:48:12', 54, 2),
(11, '0001/ST/BAPPEDA-V/2023', '2023-05-23', '2023-05-23', '2023-05-27', '4', 'Kendaraan Dinas', 'Mamuju', 'Makassar', '-', '-', '-', 'Anggaran Badan Perencanaan Pembangunan Daerah Tahun Anggaran 2023', '2023-05-23', 10, '2023-05-23 02:47:03', '2023-05-23 02:47:03', 64, 6);

-- --------------------------------------------------------

--
-- Struktur dari tabel `surat_tugas_kepala`
--

CREATE TABLE `surat_tugas_kepala` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `no_surat_tugas` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `no_sppd` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nip` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tanggal` date NOT NULL,
  `tanggal_berangkat` date NOT NULL,
  `tanggal_kembali` date NOT NULL,
  `selama` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `alat_angkutan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tempat_berangkat` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tempat_tujuan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `dasar_surat` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `uraian` varchar(1500) COLLATE utf8mb4_unicode_ci NOT NULL,
  `sumber_anggaran` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `tipe_perjalanan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `mulai_berlaku` date NOT NULL,
  `tanda_tangan_dokumen_id` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `id_user` int(11) DEFAULT NULL,
  `id_skpd` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Struktur dari tabel `tanda_tangan_dokumen`
--

CREATE TABLE `tanda_tangan_dokumen` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama_lengkap` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nip` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jabatan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `golongan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `pangkat` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status_jabatan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `id_skpd` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `tanda_tangan_dokumen`
--

INSERT INTO `tanda_tangan_dokumen` (`id`, `nama_lengkap`, `nip`, `jabatan`, `golongan`, `pangkat`, `status_jabatan`, `id_skpd`, `created_at`, `updated_at`) VALUES
(1, 'Mustari Mula, S.SOS, M.A.P', '19680424 198810 1 001', 'Kepala Dinas', 'IV.c', 'Pembina Utama Muda', 'Pengguna Anggaran', 1, '2023-05-21 22:25:43', '2023-05-21 22:25:43'),
(2, 'Muhammad Idris, M.Si', '19641115 199303 1 001', 'Sekretaris Daerah', 'IV.e', 'Pembina Utama', 'Sekretaris Daerah', 1, '2023-05-21 22:26:51', '2023-05-21 22:26:51'),
(3, 'H. Ibrahim, S.Pd, M.Si', '19700501 199107 1 002', 'Kepala Dinas Transmigrasi', 'IV.d', 'Pembina Utama Madya', 'Pengguna Anggaran', 4, '2023-05-22 18:47:56', '2023-05-22 23:57:33'),
(4, 'Dr. Muhammad Idris M.Si', '19641115 199303 1 001', 'Sekretaris Daerah', 'IV.e', 'Pembina Utama', 'Sekretaris Daerah', 4, '2023-05-22 18:50:49', '2023-05-23 00:00:13'),
(5, 'H. Andi Farid Amri, S.Sos., M.M.', '19810311 200604 1 017', 'Kepala Dinas Tenaga Kerja Daerah', 'IV.b', 'Pembina Tk.I', 'Pengguna Anggaran', 2, '2023-05-22 18:59:28', '2023-05-22 18:59:28'),
(6, 'Dr. Muhammad Idris, M,Si', '19641115 199303 1 001', 'Sekretaris Daerah', 'IV.e', 'Pembina Utama', 'Sekretaris Daerah', 3, '2023-05-22 19:31:42', '2023-05-22 19:32:06'),
(7, 'Bujaeramy Hassan, SH.,M.Si', '19750630 200212 1 010', 'Kasat Pol PP dan Damkar Prov.Sulbar', 'IV.c', 'Pembina Utama Muda', 'Pengguna Anggaran', 3, '2023-05-22 19:34:39', '2023-05-22 19:34:39'),
(8, 'Muhammad Idris, M.Si', '19641115 199303 1 001', 'Sekretaris Daerah', 'IV.e', 'Pembina Utama', 'Sekretaris Daerah', 2, '2023-05-22 23:47:31', '2023-05-22 23:47:31'),
(9, 'Dr. H. Muh. Jamil Barambangi, M.Pd', '19631120 199203 1 001', 'Asisten Bidang Administrasi Umum', 'IV.d', 'Pembina Utama Madya', 'Asisten III', 4, '2023-05-23 00:06:08', '2023-05-23 00:06:08'),
(10, 'Dr. Junda Maulana, M.Si', '19730219 200801 2 006', 'Kepala Badan', 'IV.c', 'Pembina Utama Muda', 'Pengguna Anggaran', 6, '2023-05-23 06:58:20', '2023-05-23 06:58:20');

-- --------------------------------------------------------

--
-- Struktur dari tabel `tipe_user`
--

CREATE TABLE `tipe_user` (
  `id_tipe` bigint(20) UNSIGNED NOT NULL,
  `user_tipe` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `tipe_user`
--

INSERT INTO `tipe_user` (`id_tipe`, `user_tipe`) VALUES
(1, 'Dinas Pendidikan dan Kebudayaan'),
(2, 'Dinas Kesehatan'),
(3, 'Rumah Sakit Umum Daerah'),
(4, 'Dinas Pekerjaan Umum dan Penataan Ruang'),
(5, 'Dinas Perumahan dan Kawasan Pemukiman'),
(6, 'Badan Kesatuan Bangsa dan Politik'),
(7, 'Satuan Polisi Pamong Praja dan Pemadam Kebakaran'),
(8, 'Dinas Sosial'),
(9, 'Dinas Tenaga Kerja'),
(10, 'Dinas Pemberdayaan Perempuan, Perlindungan Anak, Pengendalian Penduduk dan Keluarga Berencana'),
(11, 'Dinas Ketahanan Pangan'),
(12, 'Dinas Lingkungan Hidup'),
(13, 'Dinas Kependudukan dan Pencatatan Sipil'),
(14, 'Dinas Pemberdayaan Masyarakat dan Desa'),
(15, 'Dinas Perhubungan'),
(16, 'Dinas Komunikasi, Informatika, Persandian dan Statistik'),
(17, 'Dinas Penanaman Modal dan Layanan Terpadu Satu Pintu'),
(18, 'Dinas Kependudukan dan Olahraga'),
(19, 'Dinas Perpustakaan dan Kearsipan'),
(20, 'Dinas Kelautan dan Perikanan'),
(21, 'Dinas Pariwisata'),
(22, 'Dinas Tanaman Pangan, Hortikultura dan Peternakan'),
(23, 'Dinas Perkebunan'),
(24, 'Dinas Kehutanan'),
(25, 'Dinas Energi dan Sumber Daya Mineral'),
(26, 'Dinas Perdagangan, Perindustrian, Koperasi dan UKM'),
(27, 'Dinas Transmigrasi'),
(28, 'Dewan Perwakilan Rakyat Daerah'),
(29, 'Kepala Daerah dan Wakil Kepala Daerah'),
(30, 'Biro Tata Pemerintahan'),
(31, 'Biro Hukum'),
(32, 'Biro Kesejahteraan Rakyat'),
(33, 'Biro Perekonomian dan Pembangunan'),
(34, 'Biro Organisasi dan Tata Laksanan'),
(35, 'Biro Umum, Perlengkapan dan Protokol'),
(36, 'Sekretariat DPRD'),
(37, 'Badan Penghubung Provinsi'),
(38, 'Badan Penanggulangan Bencana Daerah'),
(39, 'Inspektorat Daerah'),
(40, 'Badan Perencanaan Pembangunan Daerah'),
(41, 'Pejabat Pengelola Keuangan Daerah (PPKD)'),
(42, 'Badan Pengelolaan Keuangan dan Pendapatan Daerah'),
(43, 'Badan Kepegawaian Daerah'),
(44, 'Badan Pengembangan Sumber Daya Manusia'),
(45, 'Badan Penelitian dan Pengembangan Daerah'),
(46, 'Biro Pengadaan Barang dan Jasa');

-- --------------------------------------------------------

--
-- Struktur dari tabel `transportasi_to_bandara`
--

CREATE TABLE `transportasi_to_bandara` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `provinsi` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `satuan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `besaran` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `transportasi_to_bandara`
--

INSERT INTO `transportasi_to_bandara` (`id`, `provinsi`, `satuan`, `besaran`) VALUES
(1, 'ACEH', 'Org/Kali', 123000),
(2, 'SUMATERA UTARA', 'Org/Kali', 232000),
(3, 'RIAU', 'Org/Kali', 94000),
(4, 'KEPULAUAN RIAU', 'Org/Kali', 137000),
(5, 'JAMBI', 'Org/Kali', 147000),
(6, 'SUMATERA BARAT', 'Org/Kali', 190000),
(7, 'SUMATERA SELATAN', 'Org/Kali', 128000),
(8, 'LAMPUNG', 'Org/Kali', 167000),
(9, 'BENGKULU', 'Org/Kali', 109000),
(10, 'BANGKA BELITUNG', 'Org/Kali', 90000),
(11, 'BANTEN', 'Org/Kali', 446000),
(12, 'JAWA BARAT', 'Org/Kali', 166000),
(13, 'D.K.I JAKARTA', 'Org/Kali', 256000),
(14, 'JAWA TENGAH', 'Org/Kali', 75000),
(15, 'D.I YOGYAKARTA', 'Org/Kali', 118000),
(16, 'JAWA TIMUR', 'Org/Kali', 194000),
(17, 'BALI', 'Org/Kali', 159000),
(18, 'NUSA TENGGARA BARAT', 'Org/Kali', 231000),
(19, 'NUSA TENGGARA TIMUR', 'Org/Kali', 108000),
(20, 'KALIMANTAN BARAT', 'Org/Kali', 135000),
(21, 'KALIMANTAN TENGAH', 'Org/Kali', 111000),
(22, 'KALIMANTAN SELATAN', 'Org/Kali', 150000),
(23, 'KALIMANTAN TIMUR', 'Org/Kali', 450000),
(24, 'KALIMANTAN UTARA', 'Org/Kali', 102000),
(25, 'SULAWESI UTARA', 'Org/Kali', 138000),
(26, 'GORONTALO', 'Org/Kali', 240000),
(27, 'SULAWESI BARAT', 'Org/Kali', 165000),
(28, 'SULAWESI SELATAN', 'Org/Kali', 145000),
(29, 'SULAWESI TENGAH', 'Org/Kali', 165000),
(30, 'SULAWESI TENGGARA', 'Org/Kali', 171000),
(31, 'MALUKU', 'Org/Kali', 240000),
(32, 'MALUKU UTARA', 'Org/Kali', 215000),
(33, 'PAPUA', 'Org/Kali', 431000),
(34, 'PAPUA BARAT', 'Org/Kali', 182000);

-- --------------------------------------------------------

--
-- Struktur dari tabel `transportasi_to_terminal`
--

CREATE TABLE `transportasi_to_terminal` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `provinsi` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `satuan` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `besaran` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `transportasi_to_terminal`
--

INSERT INTO `transportasi_to_terminal` (`id`, `provinsi`, `satuan`, `besaran`) VALUES
(1, 'SULAWESI BARAT', 'Org/Kali', 50000);

-- --------------------------------------------------------

--
-- Struktur dari tabel `uang_harian_dalam`
--

CREATE TABLE `uang_harian_dalam` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `provinsi` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `harga` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `uang_harian_dalam`
--

INSERT INTO `uang_harian_dalam` (`id`, `provinsi`, `harga`) VALUES
(1, 'Seluruh Kabupaten dan/atau Dalam Kota', '410000');

-- --------------------------------------------------------

--
-- Struktur dari tabel `uang_harian_luar`
--

CREATE TABLE `uang_harian_luar` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `provinsi` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `harga` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `uang_harian_luar`
--

INSERT INTO `uang_harian_luar` (`id`, `provinsi`, `harga`) VALUES
(1, 'ACEH', '360000'),
(2, 'SUMATERA UTARA', '370000'),
(3, 'RIAU', '370000'),
(4, 'KEPULAUAN RIAU', '370000'),
(5, 'JAMBI', '370000'),
(6, 'SUMATERA BARAT', '380000'),
(7, 'SUMATERA SELATAN', '380000'),
(8, 'LAMPUNG', '380000'),
(9, 'BENGKULU', '380000'),
(10, 'BANGKA BELITUNG', '410000'),
(11, 'BANTEN', '370000'),
(12, 'JAWA BARAT', '430000'),
(13, 'D.K.I JAKARTA', '530000'),
(14, 'JAWA TENGAH', '370000'),
(15, 'D.I YOGYAKARTA', '420000'),
(16, 'JAWA TIMUR', '410000'),
(17, 'BALI', '480000'),
(18, 'NUSA TENGGARA BARAT', '440000'),
(19, 'NUSA TENGGARA TIMUR', '430000'),
(20, 'KALIMANTAN BARAT', '380000'),
(21, 'KALIMANTAN TENGAH', '360000'),
(22, 'KALIMANTAN SELATAN', '380000'),
(23, 'KALIMANTAN TIMUR', '430000'),
(24, 'KALIMANTAN UTARA', '430000'),
(25, 'SULAWESI UTARA', '370000'),
(26, 'GORONTALO', '370000'),
(27, 'SULAWESI SELATAN', '430000'),
(28, 'SULAWESI TENGAH', '370000'),
(29, 'SULAWESI TENGGARA', '380000'),
(30, 'MALUKU', '380000'),
(31, 'MALUKU UTARA', '430000'),
(32, 'PAPUA', '580000'),
(33, 'PAPUA BARAT', '480000');

-- --------------------------------------------------------

--
-- Struktur dari tabel `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `username` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `alamat` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `nomor_hp` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `gambar` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'admin.jpg',
  `status` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `id_tipe` int(11) DEFAULT NULL,
  `id_skpd` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `users`
--

INSERT INTO `users` (`id`, `nama`, `username`, `email_verified_at`, `password`, `alamat`, `nomor_hp`, `gambar`, `status`, `remember_token`, `created_at`, `updated_at`, `id_tipe`, `id_skpd`) VALUES
(1, 'ADMIN', 'admin', NULL, '$2y$10$x7qQDbx61tn9V5UBMsxxB.2T2Jj/lk7712xvmwaRgrtCQppOHRIgG', 'Pemerintah Provinsi Sulawesi Barat', '-', 'admin.jpg', 'admin', NULL, NULL, '2022-02-05 15:53:55', 0, 0),
(52, 'KOMINFO', 'kominfo1', NULL, '$2y$10$dD8LDZPFkiNvYAKgHJv/0eK8iDxs8ZFgJfc4ylLccD.MH3ZlM/98i', 'Jl. H. Abd. Malik Pattana Endeng, Rangas Baru - Mamuju', '-', 'admin.jpg', 'surat_tugas', NULL, '2023-05-21 22:20:16', '2023-05-23 05:53:25', 16, 1),
(53, 'KOMINFO', 'kominfo2', NULL, '$2y$10$W983UYYI8afY8s88Kgp1ReTJuWJwKg5ArZ4OW1CWXrjj.KkQIUfvy', 'Jl. H. Abd. Malik Pattana Endeng, Rangas Baru - Mamuju', '-', 'admin.jpg', 'kwitansi', NULL, '2023-05-21 22:20:48', '2023-05-23 05:53:54', 16, 1),
(54, 'DISNAKER', 'naker1', NULL, '$2y$10$MV27ZP7XRgNAOD9piuHnK.1hXScq4wG8uOwo/BQSo9JisyW6uaeLy', 'Jl. H. Abd. Malik Pattana Endeng, Rangas Baru - Mamuju', '0426 2325282', 'admin.jpg', 'surat_tugas', NULL, '2023-05-22 07:49:32', '2023-05-23 05:52:27', 9, 2),
(55, 'DISNAKER', 'naker2', NULL, '$2y$10$pOmJJ1Ncm9KxZVtuyTxPju/VvOVk0D3Ec3lIXfZeVDgVfpKnIrv7W', 'Jl. H. Abd. Malik Pattana Endeng, Rangas Baru - Mamuju', '0426 2325282', 'admin.jpg', 'kwitansi', NULL, '2023-05-22 07:50:07', '2023-05-23 05:52:56', 9, 2),
(56, 'SATPOL PP & DAMKAR', 'satpol1', NULL, '$2y$10$qC7FfJHZ9ydbURGj7Jpm4uw.4oRtOXaEtxcpGXpoOMTk3k3Wplr4m', 'Jl. Abd. Malik Pattana Endeng - Rangas , Mamuju', '-', 'admin.jpg', 'surat_tugas', NULL, '2023-05-22 17:50:24', '2023-05-23 05:54:26', 7, 3),
(57, 'SATPOL PP & DAMKAR', 'satpol2', NULL, '$2y$10$8vs9mt37qx0.7OeW1mWtxejlZvh29vTQ/2BG2T86OMr0eiewEsAom', 'Jl. Abd. Malik Pattana Endeng - Rangas , Mamuju', '-', 'admin.jpg', 'kwitansi', NULL, '2023-05-22 17:52:07', '2023-05-23 05:54:49', 7, 3),
(58, 'TRANSMIGRASI', 'trans1', NULL, '$2y$10$0r12ERm9WVtWtfhaWipHWOAg9GWbwKIg31uIvlSZUL6pIccIcJqQ2', 'Jl. H. Abd. Malik Pattana Endeng, Rangas Baru - Mamuju', '-', 'admin.jpg', 'surat_tugas', NULL, '2023-05-22 18:42:22', '2023-05-23 05:55:26', 27, 4),
(60, 'TRANSMIGRASI', 'trans2', NULL, '$2y$10$yBbSpQtgJ/GmGcMNBy4uVe1U6e1LRHQDKxa.z1QL90FqGp9Yv7ZLC', 'Jl. H. Abd. Malik Pattana Endeng, Rangas Baru - Mamuju', '-', 'admin.jpg', 'kwitansi', NULL, '2023-05-22 18:42:48', '2023-05-23 05:55:49', 27, 4),
(61, 'Develop', 'develop', NULL, '$2y$10$ZN6QG84K234VgkJSB2EWYOWiPZKDKaiCPB.rgcv/Id1p6Klxo6g9S', 'Jl. H. Abd. Malik Pattana Endeng, Rangas Baru - Mamuju', '-', 'admin.jpg', 'admin', NULL, '2023-05-23 06:10:08', '2023-05-23 06:10:08', 0, 0),
(62, 'BPKPD', 'bpkpd1', NULL, '$2y$10$WXOXey3/OaFrzsR2vWuqfey1fYIIC6Rm.KY/X5qnms/s6BNBRFwxG', 'Jl. H. Abd. Malik Pattana Endeng, Rangas Baru - Mamuju', '-', 'admin.jpg', 'surat_tugas', NULL, '2023-05-23 06:34:27', '2023-05-23 06:34:27', 42, 5),
(63, 'BPKPD', 'bpkpd2', NULL, '$2y$10$Vb0eZd5wL/Qm5Pl54pMaxO44IMiqTe2397ImZ5i2Qp2B558bcbdtS', 'Jl. H. Abd. Malik Pattana Endeng, Rangas Baru - Mamuju', '-', 'admin.jpg', 'kwitansi', NULL, '2023-05-23 06:35:11', '2023-05-23 06:35:11', 42, 5),
(64, 'BAPPEDA', 'bappeda1', NULL, '$2y$10$9dmLBjhcWrm.K/D9LUlNIOAu4qpX0fAtgj6PvjiEGRneZp1ElRaY6', 'Jl. H. Abd. Malik Pattana Endeng, Rangas Baru - Mamuju', '-', 'admin.jpg', 'surat_tugas', NULL, '2023-05-23 06:50:36', '2023-05-23 06:50:36', 40, 6),
(65, 'BAPPEDA', 'bappeda2', NULL, '$2y$10$Y8SsTu29Wa/zNgOGbwa4DO0sLV0LrVC8hCF/87FbjZ4VZHihmG67G', 'Jl. H. Abd. Malik Pattana Endeng, Rangas Baru - Mamuju', '-', 'admin.jpg', 'kwitansi', NULL, '2023-05-23 06:51:25', '2023-05-23 06:51:25', 40, 6);

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `biaya_hotel`
--
ALTER TABLE `biaya_hotel`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `biaya_representasi`
--
ALTER TABLE `biaya_representasi`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `dasar_peraturan`
--
ALTER TABLE `dasar_peraturan`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `detail_surat`
--
ALTER TABLE `detail_surat`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indeks untuk tabel `kepala_dinas`
--
ALTER TABLE `kepala_dinas`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `password_resets`
--
ALTER TABLE `password_resets`
  ADD KEY `password_resets_email_index` (`email`);

--
-- Indeks untuk tabel `pegawai`
--
ALTER TABLE `pegawai`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `program_kerja`
--
ALTER TABLE `program_kerja`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `program_kerja_kepala`
--
ALTER TABLE `program_kerja_kepala`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `skpd`
--
ALTER TABLE `skpd`
  ADD PRIMARY KEY (`id_skpd`);

--
-- Indeks untuk tabel `spj_kepala`
--
ALTER TABLE `spj_kepala`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `spj_staff`
--
ALTER TABLE `spj_staff`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `surat_tugas`
--
ALTER TABLE `surat_tugas`
  ADD PRIMARY KEY (`id`,`no_surat_tugas`) USING BTREE,
  ADD UNIQUE KEY `no_surat_tugas` (`no_surat_tugas`);

--
-- Indeks untuk tabel `surat_tugas_kepala`
--
ALTER TABLE `surat_tugas_kepala`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `tanda_tangan_dokumen`
--
ALTER TABLE `tanda_tangan_dokumen`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `tipe_user`
--
ALTER TABLE `tipe_user`
  ADD PRIMARY KEY (`id_tipe`);

--
-- Indeks untuk tabel `transportasi_to_bandara`
--
ALTER TABLE `transportasi_to_bandara`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `transportasi_to_terminal`
--
ALTER TABLE `transportasi_to_terminal`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `uang_harian_dalam`
--
ALTER TABLE `uang_harian_dalam`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `uang_harian_luar`
--
ALTER TABLE `uang_harian_luar`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_username_unique` (`username`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `biaya_hotel`
--
ALTER TABLE `biaya_hotel`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=103;

--
-- AUTO_INCREMENT untuk tabel `biaya_representasi`
--
ALTER TABLE `biaya_representasi`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT untuk tabel `dasar_peraturan`
--
ALTER TABLE `dasar_peraturan`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `detail_surat`
--
ALTER TABLE `detail_surat`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `kepala_dinas`
--
ALTER TABLE `kepala_dinas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT untuk tabel `pegawai`
--
ALTER TABLE `pegawai`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=88;

--
-- AUTO_INCREMENT untuk tabel `program_kerja`
--
ALTER TABLE `program_kerja`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `program_kerja_kepala`
--
ALTER TABLE `program_kerja_kepala`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `skpd`
--
ALTER TABLE `skpd`
  MODIFY `id_skpd` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT untuk tabel `spj_kepala`
--
ALTER TABLE `spj_kepala`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `spj_staff`
--
ALTER TABLE `spj_staff`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT untuk tabel `surat_tugas`
--
ALTER TABLE `surat_tugas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT untuk tabel `surat_tugas_kepala`
--
ALTER TABLE `surat_tugas_kepala`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `tanda_tangan_dokumen`
--
ALTER TABLE `tanda_tangan_dokumen`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT untuk tabel `tipe_user`
--
ALTER TABLE `tipe_user`
  MODIFY `id_tipe` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=47;

--
-- AUTO_INCREMENT untuk tabel `transportasi_to_bandara`
--
ALTER TABLE `transportasi_to_bandara`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT untuk tabel `transportasi_to_terminal`
--
ALTER TABLE `transportasi_to_terminal`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `uang_harian_dalam`
--
ALTER TABLE `uang_harian_dalam`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT untuk tabel `uang_harian_luar`
--
ALTER TABLE `uang_harian_luar`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=34;

--
-- AUTO_INCREMENT untuk tabel `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=66;
--
-- Database: `phpmyadmin`
--
CREATE DATABASE IF NOT EXISTS `phpmyadmin` DEFAULT CHARACTER SET utf8 COLLATE utf8_bin;
USE `phpmyadmin`;

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__bookmark`
--

CREATE TABLE `pma__bookmark` (
  `id` int(10) UNSIGNED NOT NULL,
  `dbase` varchar(255) COLLATE utf8_bin NOT NULL DEFAULT '',
  `user` varchar(255) COLLATE utf8_bin NOT NULL DEFAULT '',
  `label` varchar(255) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `query` text COLLATE utf8_bin NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Bookmarks';

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__central_columns`
--

CREATE TABLE `pma__central_columns` (
  `db_name` varchar(64) COLLATE utf8_bin NOT NULL,
  `col_name` varchar(64) COLLATE utf8_bin NOT NULL,
  `col_type` varchar(64) COLLATE utf8_bin NOT NULL,
  `col_length` text COLLATE utf8_bin DEFAULT NULL,
  `col_collation` varchar(64) COLLATE utf8_bin NOT NULL,
  `col_isNull` tinyint(1) NOT NULL,
  `col_extra` varchar(255) COLLATE utf8_bin DEFAULT '',
  `col_default` text COLLATE utf8_bin DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Central list of columns';

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__column_info`
--

CREATE TABLE `pma__column_info` (
  `id` int(5) UNSIGNED NOT NULL,
  `db_name` varchar(64) COLLATE utf8_bin NOT NULL DEFAULT '',
  `table_name` varchar(64) COLLATE utf8_bin NOT NULL DEFAULT '',
  `column_name` varchar(64) COLLATE utf8_bin NOT NULL DEFAULT '',
  `comment` varchar(255) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `mimetype` varchar(255) CHARACTER SET utf8 NOT NULL DEFAULT '',
  `transformation` varchar(255) COLLATE utf8_bin NOT NULL DEFAULT '',
  `transformation_options` varchar(255) COLLATE utf8_bin NOT NULL DEFAULT '',
  `input_transformation` varchar(255) COLLATE utf8_bin NOT NULL DEFAULT '',
  `input_transformation_options` varchar(255) COLLATE utf8_bin NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Column information for phpMyAdmin';

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__designer_settings`
--

CREATE TABLE `pma__designer_settings` (
  `username` varchar(64) COLLATE utf8_bin NOT NULL,
  `settings_data` text COLLATE utf8_bin NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Settings related to Designer';

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__export_templates`
--

CREATE TABLE `pma__export_templates` (
  `id` int(5) UNSIGNED NOT NULL,
  `username` varchar(64) COLLATE utf8_bin NOT NULL,
  `export_type` varchar(10) COLLATE utf8_bin NOT NULL,
  `template_name` varchar(64) COLLATE utf8_bin NOT NULL,
  `template_data` text COLLATE utf8_bin NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Saved export templates';

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__favorite`
--

CREATE TABLE `pma__favorite` (
  `username` varchar(64) COLLATE utf8_bin NOT NULL,
  `tables` text COLLATE utf8_bin NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Favorite tables';

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__history`
--

CREATE TABLE `pma__history` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(64) COLLATE utf8_bin NOT NULL DEFAULT '',
  `db` varchar(64) COLLATE utf8_bin NOT NULL DEFAULT '',
  `table` varchar(64) COLLATE utf8_bin NOT NULL DEFAULT '',
  `timevalue` timestamp NOT NULL DEFAULT current_timestamp(),
  `sqlquery` text COLLATE utf8_bin NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='SQL history for phpMyAdmin';

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__navigationhiding`
--

CREATE TABLE `pma__navigationhiding` (
  `username` varchar(64) COLLATE utf8_bin NOT NULL,
  `item_name` varchar(64) COLLATE utf8_bin NOT NULL,
  `item_type` varchar(64) COLLATE utf8_bin NOT NULL,
  `db_name` varchar(64) COLLATE utf8_bin NOT NULL,
  `table_name` varchar(64) COLLATE utf8_bin NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Hidden items of navigation tree';

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__pdf_pages`
--

CREATE TABLE `pma__pdf_pages` (
  `db_name` varchar(64) COLLATE utf8_bin NOT NULL DEFAULT '',
  `page_nr` int(10) UNSIGNED NOT NULL,
  `page_descr` varchar(50) CHARACTER SET utf8 NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='PDF relation pages for phpMyAdmin';

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__recent`
--

CREATE TABLE `pma__recent` (
  `username` varchar(64) COLLATE utf8_bin NOT NULL,
  `tables` text COLLATE utf8_bin NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Recently accessed tables';

--
-- Dumping data untuk tabel `pma__recent`
--

INSERT INTO `pma__recent` (`username`, `tables`) VALUES
('root', '[{\"db\":\"newsppd\",\"table\":\"tanda_tangan_dokumen\"},{\"db\":\"newsppd\",\"table\":\"surat_tugas\"},{\"db\":\"newsppd\",\"table\":\"skpd\"},{\"db\":\"newsppd\",\"table\":\"users\"},{\"db\":\"newsppd\",\"table\":\"kepala_dinas\"},{\"db\":\"newsppd\",\"table\":\"detail_surat\"},{\"db\":\"newsppd\",\"table\":\"pegawai\"},{\"db\":\"newsppd\",\"table\":\"spj_staff\"},{\"db\":\"newsppd\",\"table\":\"program_kerja\"},{\"db\":\"newsppd\",\"table\":\"tipe_user\"}]');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__relation`
--

CREATE TABLE `pma__relation` (
  `master_db` varchar(64) COLLATE utf8_bin NOT NULL DEFAULT '',
  `master_table` varchar(64) COLLATE utf8_bin NOT NULL DEFAULT '',
  `master_field` varchar(64) COLLATE utf8_bin NOT NULL DEFAULT '',
  `foreign_db` varchar(64) COLLATE utf8_bin NOT NULL DEFAULT '',
  `foreign_table` varchar(64) COLLATE utf8_bin NOT NULL DEFAULT '',
  `foreign_field` varchar(64) COLLATE utf8_bin NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Relation table';

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__savedsearches`
--

CREATE TABLE `pma__savedsearches` (
  `id` int(5) UNSIGNED NOT NULL,
  `username` varchar(64) COLLATE utf8_bin NOT NULL DEFAULT '',
  `db_name` varchar(64) COLLATE utf8_bin NOT NULL DEFAULT '',
  `search_name` varchar(64) COLLATE utf8_bin NOT NULL DEFAULT '',
  `search_data` text COLLATE utf8_bin NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Saved searches';

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__table_coords`
--

CREATE TABLE `pma__table_coords` (
  `db_name` varchar(64) COLLATE utf8_bin NOT NULL DEFAULT '',
  `table_name` varchar(64) COLLATE utf8_bin NOT NULL DEFAULT '',
  `pdf_page_number` int(11) NOT NULL DEFAULT 0,
  `x` float UNSIGNED NOT NULL DEFAULT 0,
  `y` float UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Table coordinates for phpMyAdmin PDF output';

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__table_info`
--

CREATE TABLE `pma__table_info` (
  `db_name` varchar(64) COLLATE utf8_bin NOT NULL DEFAULT '',
  `table_name` varchar(64) COLLATE utf8_bin NOT NULL DEFAULT '',
  `display_field` varchar(64) COLLATE utf8_bin NOT NULL DEFAULT ''
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Table information for phpMyAdmin';

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__table_uiprefs`
--

CREATE TABLE `pma__table_uiprefs` (
  `username` varchar(64) COLLATE utf8_bin NOT NULL,
  `db_name` varchar(64) COLLATE utf8_bin NOT NULL,
  `table_name` varchar(64) COLLATE utf8_bin NOT NULL,
  `prefs` text COLLATE utf8_bin NOT NULL,
  `last_update` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Tables'' UI preferences';

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__tracking`
--

CREATE TABLE `pma__tracking` (
  `db_name` varchar(64) COLLATE utf8_bin NOT NULL,
  `table_name` varchar(64) COLLATE utf8_bin NOT NULL,
  `version` int(10) UNSIGNED NOT NULL,
  `date_created` datetime NOT NULL,
  `date_updated` datetime NOT NULL,
  `schema_snapshot` text COLLATE utf8_bin NOT NULL,
  `schema_sql` text COLLATE utf8_bin DEFAULT NULL,
  `data_sql` longtext COLLATE utf8_bin DEFAULT NULL,
  `tracking` set('UPDATE','REPLACE','INSERT','DELETE','TRUNCATE','CREATE DATABASE','ALTER DATABASE','DROP DATABASE','CREATE TABLE','ALTER TABLE','RENAME TABLE','DROP TABLE','CREATE INDEX','DROP INDEX','CREATE VIEW','ALTER VIEW','DROP VIEW') COLLATE utf8_bin DEFAULT NULL,
  `tracking_active` int(1) UNSIGNED NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Database changes tracking for phpMyAdmin';

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__userconfig`
--

CREATE TABLE `pma__userconfig` (
  `username` varchar(64) COLLATE utf8_bin NOT NULL,
  `timevalue` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `config_data` text COLLATE utf8_bin NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='User preferences storage for phpMyAdmin';

--
-- Dumping data untuk tabel `pma__userconfig`
--

INSERT INTO `pma__userconfig` (`username`, `timevalue`, `config_data`) VALUES
('root', '2023-05-23 15:01:52', '{\"Console\\/Mode\":\"collapse\",\"lang\":\"id\"}');

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__usergroups`
--

CREATE TABLE `pma__usergroups` (
  `usergroup` varchar(64) COLLATE utf8_bin NOT NULL,
  `tab` varchar(64) COLLATE utf8_bin NOT NULL,
  `allowed` enum('Y','N') COLLATE utf8_bin NOT NULL DEFAULT 'N'
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='User groups with configured menu items';

-- --------------------------------------------------------

--
-- Struktur dari tabel `pma__users`
--

CREATE TABLE `pma__users` (
  `username` varchar(64) COLLATE utf8_bin NOT NULL,
  `usergroup` varchar(64) COLLATE utf8_bin NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_bin COMMENT='Users and their assignments to user groups';

--
-- Indexes for dumped tables
--

--
-- Indeks untuk tabel `pma__bookmark`
--
ALTER TABLE `pma__bookmark`
  ADD PRIMARY KEY (`id`);

--
-- Indeks untuk tabel `pma__central_columns`
--
ALTER TABLE `pma__central_columns`
  ADD PRIMARY KEY (`db_name`,`col_name`);

--
-- Indeks untuk tabel `pma__column_info`
--
ALTER TABLE `pma__column_info`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `db_name` (`db_name`,`table_name`,`column_name`);

--
-- Indeks untuk tabel `pma__designer_settings`
--
ALTER TABLE `pma__designer_settings`
  ADD PRIMARY KEY (`username`);

--
-- Indeks untuk tabel `pma__export_templates`
--
ALTER TABLE `pma__export_templates`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `u_user_type_template` (`username`,`export_type`,`template_name`);

--
-- Indeks untuk tabel `pma__favorite`
--
ALTER TABLE `pma__favorite`
  ADD PRIMARY KEY (`username`);

--
-- Indeks untuk tabel `pma__history`
--
ALTER TABLE `pma__history`
  ADD PRIMARY KEY (`id`),
  ADD KEY `username` (`username`,`db`,`table`,`timevalue`);

--
-- Indeks untuk tabel `pma__navigationhiding`
--
ALTER TABLE `pma__navigationhiding`
  ADD PRIMARY KEY (`username`,`item_name`,`item_type`,`db_name`,`table_name`);

--
-- Indeks untuk tabel `pma__pdf_pages`
--
ALTER TABLE `pma__pdf_pages`
  ADD PRIMARY KEY (`page_nr`),
  ADD KEY `db_name` (`db_name`);

--
-- Indeks untuk tabel `pma__recent`
--
ALTER TABLE `pma__recent`
  ADD PRIMARY KEY (`username`);

--
-- Indeks untuk tabel `pma__relation`
--
ALTER TABLE `pma__relation`
  ADD PRIMARY KEY (`master_db`,`master_table`,`master_field`),
  ADD KEY `foreign_field` (`foreign_db`,`foreign_table`);

--
-- Indeks untuk tabel `pma__savedsearches`
--
ALTER TABLE `pma__savedsearches`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `u_savedsearches_username_dbname` (`username`,`db_name`,`search_name`);

--
-- Indeks untuk tabel `pma__table_coords`
--
ALTER TABLE `pma__table_coords`
  ADD PRIMARY KEY (`db_name`,`table_name`,`pdf_page_number`);

--
-- Indeks untuk tabel `pma__table_info`
--
ALTER TABLE `pma__table_info`
  ADD PRIMARY KEY (`db_name`,`table_name`);

--
-- Indeks untuk tabel `pma__table_uiprefs`
--
ALTER TABLE `pma__table_uiprefs`
  ADD PRIMARY KEY (`username`,`db_name`,`table_name`);

--
-- Indeks untuk tabel `pma__tracking`
--
ALTER TABLE `pma__tracking`
  ADD PRIMARY KEY (`db_name`,`table_name`,`version`);

--
-- Indeks untuk tabel `pma__userconfig`
--
ALTER TABLE `pma__userconfig`
  ADD PRIMARY KEY (`username`);

--
-- Indeks untuk tabel `pma__usergroups`
--
ALTER TABLE `pma__usergroups`
  ADD PRIMARY KEY (`usergroup`,`tab`,`allowed`);

--
-- Indeks untuk tabel `pma__users`
--
ALTER TABLE `pma__users`
  ADD PRIMARY KEY (`username`,`usergroup`);

--
-- AUTO_INCREMENT untuk tabel yang dibuang
--

--
-- AUTO_INCREMENT untuk tabel `pma__bookmark`
--
ALTER TABLE `pma__bookmark`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `pma__column_info`
--
ALTER TABLE `pma__column_info`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `pma__export_templates`
--
ALTER TABLE `pma__export_templates`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `pma__history`
--
ALTER TABLE `pma__history`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `pma__pdf_pages`
--
ALTER TABLE `pma__pdf_pages`
  MODIFY `page_nr` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `pma__savedsearches`
--
ALTER TABLE `pma__savedsearches`
  MODIFY `id` int(5) UNSIGNED NOT NULL AUTO_INCREMENT;
--
-- Database: `test`
--
CREATE DATABASE IF NOT EXISTS `test` DEFAULT CHARACTER SET latin1 COLLATE latin1_swedish_ci;
USE `test`;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
