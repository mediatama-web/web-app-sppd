-- phpMyAdmin SQL Dump
-- version 5.1.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Waktu pembuatan: 25 Bulan Mei 2023 pada 17.23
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
(11, 4, '0001 /SPPD/SATPOL-V/2023', 'Drs.Suardi Mappeabang', '2023-05-23 00:37:36', '2023-05-23 00:37:36'),
(14, 14, '003.07.06/53 /SPPD/2023', 'Muh. Darwis Damir, SE., MM', '2023-05-23 22:56:36', '2023-05-23 22:56:36'),
(15, 14, '003.07.06/53.1 /SPPD/2023', 'Hasanuddin, SE., M.Si', '2023-05-23 22:56:36', '2023-05-23 22:56:36'),
(16, 15, '003.07.06/54 /SPPD/2023', 'Dr. Junda Maulana, M.Si', '2023-05-23 23:02:55', '2023-05-23 23:02:55'),
(17, 10, '123 /SPPD/DISNAKER-V/2023', 'Aswad', '2023-05-24 22:26:47', '2023-05-24 22:26:47'),
(18, 10, '123.3 /SPPD/DISNAKER-V/2023', 'Muh Iqbal, S.T.', '2023-05-24 22:27:06', '2023-05-24 22:27:06'),
(19, 8, 'qa /SPPD/DISNAKER-V/2023', 'Qamaruddin Kamil, S.STP.', '2023-05-24 22:28:39', '2023-05-24 22:28:39'),
(20, 8, 'id /SPPD/DISNAKER-V/2023', 'Idhan Haliq, S.E.', '2023-05-24 22:28:39', '2023-05-24 22:28:39');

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
(5, 'Drs. Amujib, MM', '19720511 199303 1 010', 'Kepala Badan', 'IV.d', 'Pembina Utama Madya', 'Badan Pengelolaan Keuangan dan Pendapatan Daerah', 'B', '1684886962.png', '2023-05-23 06:29:58', '2023-05-23 16:09:22', 5),
(6, 'Dr. Junda Maulana, M.Si', '19710608 199101 1 001', 'Kepala Badan', 'IV.d', 'Pembina Utama Madya', 'Badan Perencanaan Pembangunan Daerah', 'B', '1684909949.png', '2023-05-23 06:45:03', '2023-05-23 22:32:29', 6),
(7, 'Drs. H. Farid Wajdi, M.Pd', '19690610 199503 1 012', 'Kepala Badan', 'IV.d', 'Pembina Utama Madya', 'Badan Pengembangan Sumber Daya Manusia', 'B', '1684895627.png', '2023-05-23 16:48:31', '2023-05-23 18:33:47', 7);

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
(1, 'Mustari Mula, S.SOS, M.A.P', '19680424 198810 1 001', 'Kepala Dinas Komunikasi, Informatika, Persandian dan Statistik Provinsi Sulawesi Barat', 'IV.c', 'Pembina Utama Muda', '16', 'B', '1684972607.png', '2023-05-21 22:23:36', '2023-05-24 15:56:47', 1),
(2, 'Andi Hidayah Arif, S.Ksi., M.Si', '19790917 200604 2 015', 'Sekretaris Dinas', 'IV.a', 'Pembina', '16', 'C', '1684768162.jpg', '2023-05-21 22:24:38', '2023-05-22 07:09:22', 1),
(3, 'H. Andi Farid Amri, S.Sos., M.M.', '19810311 200604 1 017', 'Kepala Dinas Tenaga Kerja Daerah', 'IV.b', 'Pembina Tk.I', '9', 'B', '1684810589.jpg', '2023-05-22 18:48:30', '2023-05-22 18:56:29', 2),
(4, 'Bujaeramy Hassan, SH.,M.Si', '19750630 200212 1 010', 'Kasat Pol PP dan Damkar Prov.Sulbar', 'IV.c', 'Pembina Utama Muda', '7', 'B', '1684810458.jpg', '2023-05-22 18:54:18', '2023-05-22 18:54:18', 3),
(6, 'H. Ibrahim, S.Pd, M.Si', '19700501 199107 1 002', 'Kepala Dinas Transmigrasi Provinsi Sulawesi Barat', 'IV.d', 'Pembina Utama Madya', '27', 'B', '1684972710.png', '2023-05-22 18:55:06', '2023-05-24 15:58:30', 4),
(7, 'Idhan Haliq, S.E.', '19820802 201410 1 002', 'Plt. Kepala Sub Bagian Umum dan Kepegawaian', 'III.b', 'Penata Muda Tk.I', '9', 'D', '1684996247.jpg', '2023-05-22 18:58:21', '2023-05-24 22:30:47', 2),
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
(29, 'Alwi, S.Pd., M.A.P.', '19691231 199106 1 003', 'Sekretaris Dinas Tenaga Kerja Daerah', 'IV.b', 'Pembina Tk.I', '9', 'C', '1684975751.jpg', '2023-05-22 21:06:40', '2023-05-24 16:49:11', 2),
(30, 'H. Andi Farid Kusno, S.Sos., M.Si.', '19690517 199003 1 013', 'Kepala UPTD BLK', 'IV.b', 'Pembina Tk.I', '9', 'C', '1684975778.jpg', '2023-05-22 21:08:53', '2023-05-24 16:49:38', 2),
(31, 'Sandy, S.E., M.A.P.', '19780124 200604 1 015', 'Kepala Bidang Pelatihan dan Penempatan Tenaga Kerja', 'IV.a', 'Pembina', '9', 'C', '1684975802.jpg', '2023-05-22 21:11:11', '2023-05-24 16:50:02', 2),
(32, 'Qamaruddin Kamil, S.STP.', '19860414 200602 1 001', 'Kepala Bidang Pembinaan Pengawasan Ketenagakerjaan dan K3', 'IV.a', 'Pembina', '9', 'C', '1684975826.jpg', '2023-05-22 21:12:51', '2023-05-24 16:50:26', 2),
(33, 'Muhammadong, S.E., M.A.P.', '19721017 200902 1 001', 'Kepala Bidang Hubungan Industrial dan Jaminan Sosial Tenaga Kerja', 'III.d', 'Penata Tk.I', '9', 'C', '1684975866.jpg', '2023-05-22 21:14:30', '2023-05-24 16:51:06', 2),
(34, 'Hj. Aristiani Maulana, S.E., M.Si.', '19681109 198903 2 004', 'Kepala UPTD Pengawasan Ketenagakerjaan Wilayah II', 'IV.a', 'Pembina', '9', 'D', '1684975949.jpg', '2023-05-22 21:19:18', '2023-05-24 16:52:29', 2),
(35, 'Mesra Yasin, S.Pd., M.Si.', '19691231 199203 1 166', 'Kepala Seksi Penyelenggaraan dan Pemasaran & Latihan UPTD BLK', 'IV.a', 'Pembina', '9', 'D', '1684976039.png', '2023-05-22 21:24:12', '2023-05-24 16:53:59', 2),
(36, 'Maman Suparman, A.Ma.Pd.', '19650615 198808 1 002', 'Kepala Sub Bagian Tata Usaha UPTD BLK', 'III.d', 'Penata Tk.I', '9', 'D', '1684976068.jpg', '2023-05-22 21:26:54', '2023-05-24 16:54:28', 2),
(37, 'Mansur, S.E.', '19681231 199103 1 133', 'Kepala Seksi Norma Kerja & Jamsostek Bidang Binwasnaker & K3', 'III.d', 'Penata Tk.I', '9', 'D', '1684976128.jpg', '2023-05-22 21:29:09', '2023-05-24 16:55:28', 2),
(38, 'Nursyamsi A, S.K.M., M.Tr.Adm.Kes.', '19800410 200604 2 026', 'Pengawas Ketenagakerjaan Ahli Muda', 'III.d', 'Penata Tk.I', '9', 'D', '1684976170.jpg', '2023-05-22 21:31:35', '2023-05-24 16:56:10', 2),
(39, 'Dermawan, S.IP.', '198303062010011028', 'Pol PP Ahli Muda', 'III.b', 'Penata Muda Tingkat I', '7', 'E', '1684819916.png', '2023-05-22 21:31:56', '2023-05-22 21:31:56', 3),
(40, 'Andi Daswadi, S.E.', '198411192010011018', 'Pol PP Ahli Muda', 'III.b', 'Penata Muda Tingkat I', '7', 'E', '1684820040.png', '2023-05-22 21:34:00', '2023-05-22 21:34:00', 3),
(41, 'Muh Yahya, S.IP.', '19840226 200901 1 007', 'Kepala Seksi Pengawasan Norma Kerja Perempuan dan Anak Bidang Binwasnaker & K3', 'III.c', 'Penata', '9', 'D', '1684976195.jpg', '2023-05-22 21:34:26', '2023-05-24 16:56:35', 2),
(42, 'Yuliana K. Manengkey, S.E., M.Si.', '19850423 200701 2 002', 'Kepala Seksi Pengupahan dan Jamsostek Bidang HI & Jamsostek', 'III.c', 'Penata', '9', 'D', '1684976217.jpg', '2023-05-22 21:36:03', '2023-05-24 16:56:57', 2),
(43, 'Otniel, S.IP', '198503132010011031', 'Pol PP Ahli Muda', 'III.c', 'Penata', '7', 'E', '1684820241.png', '2023-05-22 21:37:21', '2023-05-22 21:37:21', 3),
(44, 'Muh Taufik B, S.E.', '19800708 200701 1 010', 'Plt. Kepala Seksi Program dan Evaluasi UPTD BLK', 'III.c', 'Penata', '9', 'F', '1684820287.jpg', '2023-05-22 21:38:07', '2023-05-22 21:38:07', 2),
(45, 'Idrus S, S.IP', '198103312010011021', 'Pengendali Teknis Keamanan', 'III.c', 'Penata', '7', 'E', '1684820371.png', '2023-05-22 21:39:31', '2023-05-22 21:39:31', 3),
(46, 'Irsan Ariansyah, S.IP.', '19850701 201001 1 023', 'Kepala Seksi Pengembangan Perluasan Kesempatan Kerja Bidang P2TK', 'III.c', 'Penata', '9', 'D', '1684976415.jpg', '2023-05-22 21:40:53', '2023-05-24 17:00:15', 2),
(47, 'Iskandar, S.Ip', '198302122010011019', 'Analis Kebakaran', 'III.c', 'Penata', '7', 'E', '1684820584.png', '2023-05-22 21:43:04', '2023-05-22 21:43:04', 3),
(48, 'Hj. Wardani AM, S.E.', '19800616 201408 2 001', 'Kepala UPTD Pengawasan Ketenagakerjaan Wilayah I', 'III.b', 'Penata Muda Tk.I', '9', 'D', '1684976438.jpg', '2023-05-22 21:44:30', '2023-05-24 17:00:38', 2),
(49, 'Hambali, S.IP', '198110232010011015', 'Penata Teknis Keamanan', 'III.c', 'Penata', '7', 'E', '1684820764.png', '2023-05-22 21:46:04', '2023-05-22 21:46:04', 3),
(50, 'Muh Yusrifan Isra, S.STP., M.Si.', '19920604 201507 1 001', 'Kepala Sub Bagian Tata Usaha UPTD Pengawasan Ketenagakerjaan Wilayah I', 'III.b', 'Penata Muda Tk.I', '9', 'D', '1684976462.jpg', '2023-05-22 21:46:40', '2023-05-24 17:01:02', 2),
(51, 'M. Kadir, S.IP.', '197802012010011021', 'Analis Kebakaran Ahli Muda', 'III.b', 'Penata Muda Tingkat I', '7', 'D', '1684820897.png', '2023-05-22 21:48:17', '2023-05-22 21:48:17', 3),
(52, 'Supriadi A, S.IP', '197101312010011004', 'Pol PP Pertama', 'III.b', 'Penata Muda Tingkat I', '7', 'E', '1684821073.png', '2023-05-22 21:51:13', '2023-05-22 21:51:13', 3),
(53, 'Abdul Majid, S.STP.', '19931202 201609 1 003', 'Kepala Seksi Persyaratan Kerja Kelembagaan & Kerjasama HI Bidang HI & Jamsostek', 'III.b', 'Penata Muda Tk.I', '9', 'D', '1684976490.jpg', '2023-05-22 21:52:17', '2023-05-24 17:01:30', 2),
(54, 'Muhammad Abdu, S.IP', '197708132010011017', 'Pol PP Pertama', 'III.b', 'Penata Muda Tingkat I', '7', 'E', '1684821169.png', '2023-05-22 21:52:49', '2023-05-22 21:52:49', 3),
(55, 'A.M. Arnas Patonangi M, S.E., M.Si.', '19770209 201410 1 001', 'Kepala Seksi Pelatihan dan Produktivitas Bidang P2TK', 'III.c', 'Penata', '9', 'D', '1684976517.jpg', '2023-05-22 21:55:04', '2023-05-24 17:01:57', 2),
(56, 'H. Yuswanto, S.E.', '19640627 198603 1 013', 'Mediator Hubungan Industrial Ahli Madya', 'IV.a', 'Pembina', '9', 'E', '1684976559.jpg', '2023-05-22 21:58:21', '2023-05-24 17:02:39', 2),
(57, 'Hikmawati, S.Sos.', '19751231 200701 2 076', 'Pengantar Kerja Ahli Muda', 'III.d', 'Penata Tk.I', '9', 'D', '1684976596.jpg', '2023-05-22 21:59:35', '2023-05-24 17:03:16', 2),
(58, 'Emilia, S.E.', '19771201 200902 2 002', 'Mediator Hubungan Industrial Ahli Muda', 'III.d', 'Penata Tk.I', '9', 'D', '1684976623.jpg', '2023-05-22 22:01:08', '2023-05-24 17:03:43', 2),
(59, 'M. Ismail Malik, S.E.', '19710128 200312 1 003', 'Analis Bahan Persyaratan Kerja', 'III.d', 'Penata Tk.I', '9', 'E', '1684976649.png', '2023-05-22 22:02:40', '2023-05-24 17:04:09', 2),
(60, 'Epath Rarukan, S.Pd.', '19790615 200604 1 029', 'Instruktur Ahli Muda', 'III.d', 'Penata Tk.I', '9', 'E', '1684976737.png', '2023-05-22 22:04:05', '2023-05-24 17:05:37', 2),
(61, 'Iskandar Anggar Kusuma, S.E.', '19840824 200604 1 004', 'Pengantar Kerja Ahli Muda', 'III.d', 'Penata Tk.I', '9', 'E', '1684976772.jpg', '2023-05-22 22:09:46', '2023-05-24 17:06:12', 2),
(62, 'Dwi Elineng Fitrianingsih, S.IP., M.Si.', '19880519 200701 2 001', 'Analis Kinerja', 'III.d', 'Penata Tk.I', '9', 'E', '1684976806.png', '2023-05-22 22:11:22', '2023-05-24 17:06:46', 2),
(63, 'Suriya Handayani, S.Kom.', '19810215 201001 2 010', 'Pengantar Kerja Ahli Muda', 'III.d', 'Penata Tk.I', '9', 'E', '1684976832.jpg', '2023-05-22 22:12:38', '2023-05-24 17:07:12', 2),
(64, 'Herlina, S.E.', '19850505 201001 2 031', 'Arsiparis Ahli Muda', 'III.c', 'Penata', '9', 'E', '1684976855.jpg', '2023-05-22 22:14:15', '2023-05-24 17:07:35', 2),
(65, 'Palalunan, S.Sos.', '19850905 201001 1 014', 'Pengawas Ketenagakerjaan Ahli Muda', 'III.c', 'Penata', '9', 'E', '1684976880.jpg', '2023-05-22 22:15:20', '2023-05-24 17:08:00', 2),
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
(87, 'Muh. Dadang, S.IP.', '198206232010011028', 'Penata Laporan Keuangan', 'III.b', 'Penata Muda Tingkat I', '7', 'E', '1684827738.png', '2023-05-22 23:42:18', '2023-05-22 23:42:18', 3),
(88, 'Nur Rahmad, S.IP.', '198504192010011021', 'Penyusun Program, Pembinaan,Pendidikan Masyarakat/', 'III.b', 'Penata Muda Tingkat I', '7', 'E', '1684887732.png', '2023-05-23 16:22:12', '2023-05-23 16:22:12', 3),
(89, 'Armin, S.IP.', '198612312010011015', 'Analis Organisasi Masyarakat', 'III.b', 'Penata Muda Tingkat I', '7', 'E', '1684887894.png', '2023-05-23 16:24:55', '2023-05-23 16:24:55', 3),
(90, 'Edwin Awal Futra Ahmad, S.E.', '198505152010011029', 'Penata Teknis Keamanan', 'III.b', 'Penata Muda Tingkat I', '7', 'E', '1684888073.png', '2023-05-23 16:27:53', '2023-05-23 16:27:53', 3),
(91, 'Nirwanamas Y. Tabombang, S.E, M.M', '197811202010012015', 'Penyusun Laporan Keuangan', 'III.b', 'Penata Muda Tingkat I', '7', 'E', '1684888229.png', '2023-05-23 16:30:29', '2023-05-23 16:30:29', 3),
(92, 'Moh. Sahil, S.E., M.M', '197402012010011004', 'Analis Kinerja', 'III.b', 'Penata Muda Tingkat I', '7', 'E', '1684888415.png', '2023-05-23 16:33:35', '2023-05-23 16:33:35', 3),
(93, 'Abdul Asis C, S.E.', '198201012014101006', 'Pengendali Teknis Keamanan', 'III.b', 'Penata Muda Tingkat I', '7', 'E', '1684888549.png', '2023-05-23 16:35:49', '2023-05-23 16:35:49', 3),
(94, 'Alfian, S.IP.', '198205162010011032', 'Analis Keamanan', 'III.b', 'Penata Muda Tingkat I', '7', 'E', '1684888640.png', '2023-05-23 16:37:20', '2023-05-23 16:37:20', 3),
(95, 'Rina Kurniawati, S.Sos', '198603122010012038', 'Pol PP Pertama', 'III.a', 'Penata Muda', '7', 'E', '1684888715.png', '2023-05-23 16:38:35', '2023-05-23 16:38:35', 3),
(96, 'Yusran, S.I.P.', '198308152010011038', 'Pol PP Pertama', 'III.a', 'Penata Muda', '7', 'E', '1684888785.png', '2023-05-23 16:39:45', '2023-05-23 16:39:45', 3),
(97, 'St. Aminah, S.E.', '198207152010012041', 'Pol PP Pertama', 'III.a', 'Penata Muda', '7', 'E', '1684888867.png', '2023-05-23 16:41:07', '2023-05-23 16:41:07', 3),
(98, 'Sachrir R, S.IP', '198311012010011023', 'Pol PP Pertama', 'III.a', 'Penata Muda', '7', 'E', '1684888988.png', '2023-05-23 16:43:08', '2023-05-23 16:43:08', 3),
(99, 'Syarmila S, S.I.P.', '197611182010012013', 'Pol PP Pertama', 'III.a', 'Penata Muda', '7', 'E', '1684889073.png', '2023-05-23 16:44:33', '2023-05-23 16:44:33', 3),
(100, 'Nadiman, S.E.', '198104302010011026', 'Analis Keamanan', 'III.a', 'Penata Muda', '7', 'E', '1684889197.png', '2023-05-23 16:46:37', '2023-05-23 16:46:37', 3),
(101, 'Muhammad Yasin, S.I.P.', '197705122010011021', 'Bendahara', 'III.a', 'Penata Muda', '7', 'E', '1684889295.png', '2023-05-23 16:48:15', '2023-05-23 16:48:15', 3),
(102, 'Yusniati, S.I.P.', '198103042010012022', 'Analis Perencanaan, Evaluasi dan Pelaporan', 'III.a', 'Penata Muda', '7', 'E', '1684889471.png', '2023-05-23 16:51:11', '2023-05-23 16:51:11', 3),
(103, 'Kalsum H, S.I.P', '197810052010012023', 'Pol PP Pertama', 'III.a', 'Penata Muda', '7', 'E', '1684889586.png', '2023-05-23 16:53:06', '2023-05-23 16:53:06', 3),
(104, 'Hasnawati Anas, S.I.P', '198105272010012033', 'Pol PP Pertama', 'III.a', 'Penata Muda', '7', 'E', '1684889667.png', '2023-05-23 16:54:27', '2023-05-23 16:54:27', 3),
(105, 'Mahfud, S.I.P', '198305222010011020', 'Pengevaluasi Program dan Kinerja', 'III.a', 'Penata Muda', '7', 'E', '1684889874.png', '2023-05-23 16:57:54', '2023-05-23 16:57:54', 3),
(106, 'Budi Utomo, S.IP', '198410102010011042', 'Penyusun Program Perencanan Diklat', 'III.a', 'Penata Muda', '7', 'E', '1684890046.png', '2023-05-23 17:00:46', '2023-05-23 17:00:46', 3),
(107, 'Muhammad Nurhidayat, S.E.', '198704132022031001', 'Ahli Pertama Pol PP', 'III.a', 'Penata Muda', '7', 'E', '1684890175.png', '2023-05-23 17:02:55', '2023-05-23 17:02:55', 3),
(108, 'Suryadi Nur Putra, S.E.', '198711082022031002', 'Ahli Pertama Pol PP', 'III.a', 'Penata Muda', '7', 'E', '1684890279.png', '2023-05-23 17:04:39', '2023-05-23 17:04:39', 3),
(109, 'Suhardi, S.IP', '199002182022031001', 'Ahli Pertama Pol PP', 'III.a', 'Penata Muda', '7', 'E', '1684890400.png', '2023-05-23 17:06:40', '2023-05-23 17:06:40', 3),
(110, 'Fitriadi, S.IP', '199103252022031002', 'Ahli Pertama Pol PP', 'III.a', 'Penata Muda', '7', 'E', '1684890519.png', '2023-05-23 17:08:39', '2023-05-23 17:08:39', 3),
(111, 'Hans Rulis Matanga, S.E', '199806302022031006', 'Ahli Pertama Pol PP', 'III.a', 'Penata Muda', '7', 'E', '1684890646.png', '2023-05-23 17:10:46', '2023-05-23 17:10:46', 3),
(112, 'Najib Bahar', '198209092010011029', 'Pol PP Pelaksana', 'III.a', 'Penata Muda', '7', 'E', '1684890811.png', '2023-05-23 17:13:31', '2023-05-23 17:13:31', 3),
(113, 'Syarif', '198305282010011023', 'Pranata Pasukan  Pengamanan Dalam', 'III.a', 'Penata Muda', '7', 'E', '1684890924.png', '2023-05-23 17:15:24', '2023-05-23 17:15:24', 3),
(114, 'Sahrir B', '198512312014101003', 'Pengadministrasi Umum', 'III.a', 'Penata Muda', '7', 'E', '1684891061.png', '2023-05-23 17:17:41', '2023-05-23 17:17:41', 3),
(115, 'Jalaluddin', '197203202010011004', 'Pol PP Pelaksana', 'II.d', 'Pengatur Tk.I', '7', 'F', '1684891164.png', '2023-05-23 17:19:24', '2023-05-23 17:19:24', 3),
(116, 'Sattar', '197412312010011055', 'Pol PP Pelaksana', 'II.d', 'Pengatur Tk.I', '7', 'F', '1684891281.png', '2023-05-23 17:21:21', '2023-05-23 17:21:21', 3),
(117, 'Putu Suwintara', '197902222010011020', 'Pol PP Pelaksana', 'II.d', 'Pengatur Tk.I', '7', 'F', '1684891412.png', '2023-05-23 17:23:32', '2023-05-23 17:23:32', 3),
(118, 'Muh. Rifai', '197812172010011011', 'Pol PP Pelaksana', 'II.d', 'Pengatur Tk.I', '7', 'F', '1684891505.png', '2023-05-23 17:25:05', '2023-05-23 17:25:05', 3),
(119, 'Ikbal', '198102162010011031', 'Pol PP Pelaksana', 'II.d', 'Pengatur Tk.I', '7', 'F', '1684891603.png', '2023-05-23 17:26:43', '2023-05-23 17:26:43', 3),
(120, 'Arni', '198501012010011041', 'Pol PP Pelaksana', 'II.d', 'Pengatur Tk.I', '7', 'F', '1684891727.png', '2023-05-23 17:28:47', '2023-05-23 17:28:47', 3),
(121, 'Abdul Rahman Hamzah', '198402012010011026', 'Pol PP Pelaksana', 'II.d', 'Pengatur Tk.I', '7', 'F', '1684891835.png', '2023-05-23 17:30:35', '2023-05-23 17:30:35', 3),
(122, 'M. Irwan Aris', '198306282010011023', 'Pol PP Pelaksana', 'II.d', 'Pengatur Tk.I', '7', 'F', '1684892107.png', '2023-05-23 17:35:07', '2023-05-23 17:35:07', 3),
(123, 'Mas\'ud', '198001042010011017', 'Pol PP Pelaksana', 'II.d', 'Pengatur Tk.I', '7', 'F', '1684892200.png', '2023-05-23 17:36:40', '2023-05-23 17:36:40', 3),
(124, 'Makmur', '198312312010011056', 'Pol PP Pelaksana', 'II.d', 'Pengatur Tk.I', '7', 'F', '1684892331.png', '2023-05-23 17:38:51', '2023-05-23 17:38:51', 3),
(125, 'Udin Najay', '198407072010011035', 'Pol PP Pelaksana', 'II.d', 'Pengatur Tk.I', '7', 'F', '1684892412.png', '2023-05-23 17:40:12', '2023-05-23 17:40:12', 3),
(126, 'Muh. Rusli', '198201012010011056', 'Pol PP Pelaksana', 'II.d', 'Pengatur Tk.I', '7', 'F', '1684892533.png', '2023-05-23 17:42:13', '2023-05-23 17:42:13', 3),
(127, 'Murgan', '198404102010011044', 'Pol PP Pelaksana', 'II.d', 'Pengatur Tk.I', '7', 'F', '1684892638.png', '2023-05-23 17:43:58', '2023-05-23 17:43:58', 3),
(128, 'Ridwan', '197910122010011023', 'Pol PP Pelaksana', 'II.d', 'Pengatur Tk.I', '7', 'F', '1684892729.png', '2023-05-23 17:45:29', '2023-05-23 17:45:29', 3),
(129, 'Muhammad Tasran', '197803132006041017', 'Pol PP Pelaksana', 'II.d', 'Pengatur Tk.I', '7', 'F', '1684892911.png', '2023-05-23 17:48:31', '2023-05-23 17:48:31', 3),
(130, 'Ramli', '198006122010011030', 'Pol PP Pelaksana', 'II.d', 'Pengatur Tk.I', '7', 'F', '1684892990.png', '2023-05-23 17:49:50', '2023-05-23 17:49:50', 3),
(131, 'Syahrang', '197806302010011015', 'Pol PP Pelaksana', 'II.d', 'Pengatur Tk.I', '7', 'F', '1684893080.png', '2023-05-23 17:51:20', '2023-05-23 17:51:20', 3),
(132, 'Wahida', '197512312010012036', 'Pengadministrasi Umum', 'II.d', 'Pengatur Tk.I', '7', 'F', '1684893184.png', '2023-05-23 17:53:04', '2023-05-23 17:53:04', 3),
(133, 'Sukma', '198206092010011030', 'Pengadministrasi Sarana dan Prasarana', 'II.d', 'Pengatur Tk.I', '7', 'F', '1684893282.png', '2023-05-23 17:54:42', '2023-05-23 17:54:42', 3),
(134, 'Tasmin', '197706102010011020', 'Pengadministrasi Persuratan', 'II.d', 'Pengatur Tk.I', '7', 'F', '1684893374.png', '2023-05-23 17:56:14', '2023-05-23 17:56:14', 3),
(135, 'Abu Bakar A', '197204192010011007', 'Pranata Pasukan  Pengamanan Dalam', 'II.d', 'Pengatur Tk.I', '7', 'F', '1684893463.png', '2023-05-23 17:57:43', '2023-05-23 17:57:43', 3),
(136, 'Ashar Hamzah', '197608302010011015', 'Pranata Pasukan  Pengamanan Dalam', 'II.d', 'Pengatur Tk.I', '7', 'F', '1684893562.png', '2023-05-23 17:59:22', '2023-05-23 17:59:22', 3),
(137, 'Muh. Arsyad', '198012122010011039', 'Pranata Pasukan  Pengamanan Dalam', 'II.d', 'Pengatur Tk.I', '7', 'F', '1684893650.png', '2023-05-23 18:00:50', '2023-05-23 18:00:50', 3),
(138, 'Husein', '197612172010011015', 'Pranata Pasukan  Pengamanan Dalam', 'II.d', 'Pengatur Tk.I', '7', 'F', '1684893732.png', '2023-05-23 18:02:12', '2023-05-23 18:02:12', 3),
(139, 'Imanuel', '198310102010011044', 'Pranata Pasukan  Pengamanan Dalam', 'II.d', 'Pengatur Tk.I', '7', 'F', '1684893835.png', '2023-05-23 18:03:55', '2023-05-23 18:03:55', 3),
(140, 'Amiruddin L', '197106152010011007', 'Pranata Pasukan  Pengamanan Dalam', 'II.c', 'Pengatur', '7', 'F', '1684893996.png', '2023-05-23 18:06:36', '2023-05-23 18:06:36', 3),
(141, 'Asywaril Syamsuddin', '197212122010011015', 'Pranata Pasukan  Pengamanan Dalam', 'II.d', 'Pengatur Tk.I', '7', 'F', '1684894242.png', '2023-05-23 18:10:42', '2023-05-23 18:10:42', 3),
(142, 'Muhammad Mahvud', '197607132010011013', 'Pranata Pasukan  Pengamanan Dalam', 'II.d', 'Pengatur Tk.I', '7', 'F', '1684894326.png', '2023-05-23 18:12:06', '2023-05-23 18:12:06', 3),
(143, 'Zet Rambalangi', '197709192010011015', 'Pranata Pasukan  Pengamanan Dalam', 'II.d', 'Pengatur Tk.I', '7', 'F', '1684894420.png', '2023-05-23 18:13:40', '2023-05-23 18:13:40', 3),
(144, 'Arbi Ruben', '197301092010011009', 'Pranata Pasukan  Pengamanan Dalam', 'II.d', 'Pengatur Tk.I', '7', 'F', '1684894522.png', '2023-05-23 18:15:22', '2023-05-23 18:15:22', 3),
(145, 'Rudalno', '198408222010011031', 'Pranata Pasukan  Pengamanan Dalam', 'II.d', 'Pengatur Tk.I', '7', 'F', '1684894613.png', '2023-05-23 18:16:53', '2023-05-23 18:16:53', 3),
(146, 'Rusman', '198310282010011037', 'Pranata Pasukan  Pengamanan Dalam', 'II.d', 'Pengatur Tk.I', '7', 'F', '1684894716.png', '2023-05-23 18:18:36', '2023-05-23 18:18:36', 3),
(147, 'Mardianto Arruanbanga T', '197803132010011019', 'Pranata Pasukan  Pengamanan Dalam', 'II.d', 'Pengatur Tk.I', '7', 'F', '1684894813.png', '2023-05-23 18:20:13', '2023-05-23 18:20:13', 3),
(148, 'Hasbullah', '197211292010011008', 'Pranata Pasukan  Pengamanan Dalam', 'II.d', 'Pengatur Tk.I', '7', 'F', '1684894891.png', '2023-05-23 18:21:31', '2023-05-23 18:21:31', 3),
(149, 'M. Asdar', '197705292010011012', 'Pranata Pasukan  Pengamanan Dalam', 'II.d', 'Pengatur Tk.I', '7', 'F', '1684894969.png', '2023-05-23 18:22:49', '2023-05-23 18:22:49', 3),
(150, 'Abdul Rauf', '197812142010011017', 'Pranata Pasukan  Pengamanan Dalam', 'II.d', 'Pengatur Tk.I', '7', 'F', '1684895054.png', '2023-05-23 18:24:14', '2023-05-23 18:24:14', 3),
(151, 'Muhammad Syahrir A', '198205252010011035', 'Pranata Pasukan  Pengamanan Dalam', 'II.d', 'Pengatur Tk.I', '7', 'F', '1684895129.png', '2023-05-23 18:25:29', '2023-05-23 18:25:29', 3),
(152, 'Budi Susilo', '198508252010011026', 'Pol PP Pelaksana', 'III.a', 'Penata Muda', '7', 'E', '1684896292.png', '2023-05-23 18:27:17', '2023-05-23 18:44:52', 3),
(153, 'Muhammad Andi Akbar', '198105022010011040', 'Pol PP Pelaksana', 'II.c', 'Pengatur', '7', 'F', '1684895367.png', '2023-05-23 18:29:27', '2023-05-23 18:29:27', 3),
(154, 'Apriyanto', '198304212010011024', 'Pol PP Pelaksana', 'II.c', 'Pengatur', '7', 'F', '1684895455.png', '2023-05-23 18:30:55', '2023-05-23 18:30:55', 3),
(155, 'DIAN AFRIANTY, S.Ksi.,M.Si', '198204052010012030', 'Kepala Bidang Informasi dan Komunikasi Publik', 'III.d', 'Penata Tk.I', '16', 'C', '1684895525.jpg', '2023-05-23 18:32:05', '2023-05-23 18:32:05', 1),
(156, 'Kuba', '197304092010011006', 'Pol PP Pelaksana', 'II.c', 'Pengatur', '7', 'F', '1684895579.png', '2023-05-23 18:32:59', '2023-05-23 18:32:59', 3),
(157, 'Amiluddin', '198006272010011018', 'Pol PP Pelaksana', 'II.c', 'Pengatur', '7', 'F', '1684895659.png', '2023-05-23 18:34:19', '2023-05-23 18:34:19', 3),
(158, 'Sujatmiko', '198507052010011028', 'Pol PP Pelaksana', 'II.c', 'Pengatur', '7', 'F', '1684895730.png', '2023-05-23 18:35:30', '2023-05-23 18:35:30', 3),
(159, 'Sudarmono', '198508172010011034', 'Pranata Pasukan  Pengamanan Dalam', 'II.c', 'Pengatur', '7', 'F', '1684895814.png', '2023-05-23 18:36:54', '2023-05-23 18:36:54', 3),
(161, 'Irwan Borahima, A.Md', '197306232010011005', 'Pengelola Data Keamanan dan Ketertiban', 'II.c', 'Pengatur', '7', 'F', '1684895939.png', '2023-05-23 18:38:59', '2023-05-23 18:38:59', 3),
(162, 'Hamzah T', '198111112010011026', 'Pengadministrasi Umum', 'II.c', 'Pengatur', '7', 'F', '1684896027.png', '2023-05-23 18:40:27', '2023-05-23 18:40:27', 3),
(163, 'Muh. Marjuki, S.I.P', '198612312014101001', 'Pol PP Pelaksana', 'II.b', 'Pengatur Muda Tk.I', '7', 'F', '1684896172.png', '2023-05-23 18:42:52', '2023-05-23 18:42:52', 3),
(164, 'Drs.H. Farid Wajdi, M.Pd', '19690610 199503 1 012', 'Kepala badan pengembangan sumber daya manusia', 'IV.d', 'Pembina Utama Madya', '44', 'B', '1684914871.jpg', '2023-05-23 18:45:29', '2023-05-23 23:54:31', 7),
(165, 'Sugeng Irianto, S.Pd.,M.A.P', '19710327 199702 1 003', 'Sekretaris badan', 'IV.d', 'Pembina Utama Madya', '44', 'C', '1684914386.jpg', '2023-05-23 18:51:56', '2023-05-23 23:46:26', 7),
(166, 'Drs. Wahyu', '19660324 199002 1 004', 'Kepala Bidang Pengembangan Kompetensi Manajerial dan Fungsional', 'IV.b', 'Pembina Tk.I', '44', 'C', '1684980764.jpg', '2023-05-23 20:16:47', '2023-05-24 18:12:44', 7),
(167, 'Bardianto, S.Sos', '19661001 199107 1 001', 'Kepala Bidang Pengembangan Kompetensi Teknis', 'IV.a', 'Pembina', 'Pilih Status', 'C', '1684902112.png', '2023-05-23 20:18:30', '2023-05-23 20:21:52', 7),
(168, 'Bardianto, S.Sos', '19661001 199107 1 001', 'Kepala Bidang Pengembangan Kompetensi Teknis', 'IV.a', 'Pembina', '44', 'C', '1684989558.jpg', '2023-05-23 20:20:59', '2023-05-24 20:39:18', 7),
(169, 'Saldan Paputungan, S.Sos., M.Si', '19700717 201001 1 002', 'Pengembang Teknologi Pembelajaran Ahli Muda', 'IV.a', 'Pembina', '44', 'D', '1684990059.jpg', '2023-05-23 20:23:53', '2023-05-24 20:47:39', 7),
(170, 'Rahmat Kaco, SE.,M.A.P', '19731231 200701 1 189', 'Analis Pengembangan Kompetensi Ahli Muda', 'IV.a', 'Pembina', '44', 'D', '1684990423.jpg', '2023-05-23 20:25:19', '2023-05-24 20:53:43', 7),
(171, 'Muh. Saifuddin M, SE.,MSi', '19760312 200212 1 007', 'Analis Pengembangan Kompetensi Ahli Muda', 'IV.a', 'Pembina', '44', 'D', '1684990665.jpg', '2023-05-23 20:27:53', '2023-05-24 20:57:45', 7),
(172, 'Ardi M, S.Sos', '19691231 200902 1 001', 'Analis Pengembangan Kompetensi Ahli Muda', 'III.d', 'Penata Tk.I', '44', 'D', '1684990784.jpg', '2023-05-23 20:30:15', '2023-05-24 20:59:44', 7),
(173, 'Hj. Masita Fatima, ST., MM', '19730801 201001 2 001', 'Asessor SDM Aparatur Ahli Muda', 'III.d', 'Penata Tk.I', '44', 'D', '1684991014.jpg', '2023-05-23 20:31:46', '2023-05-24 21:03:34', 7),
(174, 'Muhammad Fajri, SE', '19821028 200312 1 006', 'Ka. Subbagian Umum dan Kepegawaian', 'III.d', 'Penata Tk.I', '44', 'D', '1684991162.jpg', '2023-05-23 20:33:12', '2023-05-24 21:06:02', 7),
(175, 'Ernawati, S.Kom.,M.A.P', '19800424 200902 2 004', 'Ka. Subbagian Umum dan Kepegawaian', 'III.d', 'Penata Tk.I', '44', 'D', '1684991283.png', '2023-05-23 20:34:33', '2023-05-24 21:08:03', 7),
(176, 'Kariadi, S.S', '19820914 201001 1 013', 'Ka. Subbagian Program dan Keuangan', 'III.d', 'Penata Tk.I', '44', 'D', '1684991513.jpg', '2023-05-23 20:36:33', '2023-05-24 21:11:53', 7),
(177, 'Hidayat, SE., M.Si', '19820216 201101 1 011', 'Analis Pengembangan Kompetensi Ahli Muda', 'III.d', 'Penata Tk.I', '44', 'D', '1684991656.jpg', '2023-05-23 20:37:54', '2023-05-24 21:14:16', 7),
(178, 'Suryadi Suking, S.Pd', '19780622 201001 1 013', 'Asessor SDM Aparatur Ahli Muda', 'III.c', 'Penata', '44', 'D', '1684991882.jpg', '2023-05-23 20:39:43', '2023-05-24 21:18:02', 7),
(179, 'dr. H. Achmad Azis, M.Kes', '19590515 198903 1 016', 'Widyaiswara Ahli Utama', 'IV.d', 'Pembina Utama Madya', '44', 'B', '1684992009.png', '2023-05-23 20:41:16', '2023-05-24 21:20:09', 7),
(180, 'Jumail, S.Pd.,M.Si', '19691101 199301 1 001', 'Widyaiswara Ahli Madya', 'IV.b', 'Pembina Tk.I', '44', 'B', '1684992254.jpg', '2023-05-23 20:43:10', '2023-05-24 21:24:14', 7),
(181, 'Sahabuddin, SKM.,M.Kes', '19780118 200604 1 013', 'Widyaiswara Madya', 'IV.b', 'Pembina Tk.I', '44', 'C', '1684992386.jpg', '2023-05-23 20:44:50', '2023-05-24 21:26:26', 7),
(182, 'H. Taufiq, S.Ag., MM', '19690815 200604 1 016', 'Widyaiswara Madya', 'III.d', 'Penata Tk.I', '44', 'C', '1684998757.jpg', '2023-05-23 20:46:34', '2023-05-24 23:12:37', 7),
(183, 'Nurbayani, SKM., SE.,M.Kes', '19781231 201101 2 009', 'Widyaiswara Ahli Muda', 'IV.a', 'Pembina', '44', 'C', '1684992609.jpg', '2023-05-23 20:48:51', '2023-05-24 21:30:09', 7),
(184, 'ABD. Kadir, SE.,M.A.P', '19700920 200604 1 012', 'Widyaiswara Ahli Muda', 'IV.a', 'Pembina', '44', 'C', '1684998810.jpg', '2023-05-23 20:52:47', '2023-05-24 23:13:30', 7),
(185, 'Nurul Fibrianti, S.IP.,M.Si', '19920212 2020012 2 011', 'Widyaiswara Ahli Pertama', 'III.b', 'Penata Muda Tk.I', '44', 'D', '1684992856.jpg', '2023-05-23 20:54:23', '2023-05-24 21:34:16', 7),
(186, 'Muchlis, M.Si', '19930514 202203 1 002', 'Widyaiswara Ahli Pertama', 'III.b', 'Penata Muda Tk.I', '44', 'D', '1684993080.jpg', '2023-05-23 20:57:49', '2023-05-24 21:38:00', 7),
(187, 'Ajeng Ayu Adhisty, S.IP.,MA', '19940612 202203 2 003', 'Widyaiswara Ahli Pertama', 'III.b', 'Penata Muda Tk.I', '44', 'D', '1684993311.jpg', '2023-05-23 21:00:34', '2023-05-24 21:41:51', 7),
(188, 'Sukmawati S, S.Sos., M.M', '19750319 201001 2 010', 'Penyusun Laporan Keuangan', 'III.d', 'Penata Tk.I', '44', 'E', '1684993490.jpg', '2023-05-23 21:19:52', '2023-05-24 21:44:50', 7),
(189, 'Rakhmat, SE', '19780408 202001 1 012', 'Analis Perencanaan Sumber Daya Manusia Aparatur', 'III.d', 'Penata Tk.I', '44', 'E', '1684993650.jpg', '2023-05-23 21:25:24', '2023-05-24 21:47:30', 7),
(190, 'Kornelius  Pallunan, SE, MM', '19770601 200604 1 030', 'Bendahara', 'III.c', 'Penata', '44', 'E', '1684993729.jpg', '2023-05-23 21:27:24', '2023-05-24 21:48:49', 7),
(191, 'Muhammad Daali, S.Sos', '19810605 201101 1 006', 'Analis Data dan Kerjasama Diklat', 'III.c', 'Penata', '44', 'E', '1684993927.jpg', '2023-05-23 21:34:12', '2023-05-24 21:52:07', 7),
(192, 'Muhammad Wisuda, SE', '19771219 201001 1 010', 'Analis Kompetensi', 'III.c', 'Penata', '44', 'E', '1684994152.jpg', '2023-05-23 21:38:11', '2023-05-24 21:55:52', 7),
(193, 'Rahmawati, SE', '19820716 201001 2 009', 'Penyusun Teknis Pelatihan Fungsional bagi Aparatur dan Non Aparatur', 'III.b', 'Penata Muda Tk.I', '44', 'E', '1684994260.jpg', '2023-05-23 21:40:21', '2023-05-24 21:57:40', 7),
(194, 'Firman, S.IP', '19831115 201001 1 025', 'Penyusun Program, Anggaran dan  Pelaporan', 'III.b', 'Penata Muda Tk.I', '44', 'E', '1684994411.jpg', '2023-05-23 21:42:55', '2023-05-24 22:00:11', 7),
(195, 'Setiawan, S.A.P', '19840713 201212 1 003', 'Analis Pengembangan Kompetensi', 'III.b', 'Penata Muda Tk.I', '44', 'E', '1684994578.jpg', '2023-05-23 21:44:53', '2023-05-24 22:02:58', 7),
(196, 'Muliyanti Basri, SE', '19851124 201001 2 024', 'Penyusun Laporan Keuangan', 'III.b', 'Penata Muda Tk.I', '44', 'E', '1684994669.jpg', '2023-05-23 21:47:02', '2023-05-24 22:04:29', 7),
(197, 'Delima, SE', '19851204 201001 2 039', 'Penyusun Laporan Keuangan', 'III.b', 'Penata Muda Tk.I', '44', 'E', '1684994736.jpg', '2023-05-23 21:50:55', '2023-05-24 22:05:36', 7),
(198, 'Hillery Olivia Rusung, S.STP', '19951210 201708 2 001', 'Analis SDM Aparatur Pengembangan', 'III.b', 'Penata Muda Tk.I', '44', 'E', '1684994813.jpg', '2023-05-23 21:52:40', '2023-05-24 22:06:53', 7),
(199, 'Abu Bakar Husain, A.Md', '19761222 201001 1 016', 'Kustodian Barang Milik Negara', 'III.a', 'Penata Muda', '44', 'E', '1684994901.jpg', '2023-05-23 21:54:51', '2023-05-24 22:08:21', 7),
(200, 'Umar, SE', '19770325 201001 1 010', 'Kustodian Barang Milik Negara', 'III.a', 'Penata Muda', '44', 'E', '1684995065.jpg', '2023-05-23 21:57:12', '2023-05-24 22:11:05', 7),
(201, 'A.M.Rum Sati Mareo HC, SE', '19860409 201001 2037', 'Analis Kelembagaan', 'III.a', 'Penata Muda', '44', 'E', '1684995176.jpg', '2023-05-23 22:09:35', '2023-05-24 22:12:56', 7),
(202, 'Hasri, SE', '19841205 201503 1 001', 'Pengelola Penyelenggaraan Diklat', 'III.a', 'Penata Muda', '44', 'E', '1684995315.jpg', '2023-05-23 22:19:59', '2023-05-24 22:15:15', 7),
(203, 'Dr. Junda Maulana, M.Si', '19710608 199101 1 001', 'Kepala Badan Perencanaan Pembangunan Daerah Provinsi Sulawesi Barat', 'IV.d', 'Pembina Utama Madya', '40', 'B', '1684972773.png', '2023-05-23 22:36:10', '2023-05-24 15:59:33', 6),
(204, 'Muh. Darwis Damir, SE., MM', '19760215 200604 1 023', 'Sekretaris Badan', 'IV.b', 'Pembina Tk.I', '40', 'C', '1684910264.png', '2023-05-23 22:37:44', '2023-05-23 22:37:44', 6),
(205, 'Yeni Lies', '19830327 201001 2 030', 'Pengadministrasi Keuangan', 'II.c', 'Pengatur', '44', 'E', '1684995382.jpg', '2023-05-23 22:38:06', '2023-05-24 22:16:22', 7),
(206, 'Hasanuddin, SE., M.Si', '19690627 200112 1 004', 'Kabid. Perencanaan Pengendalian dan Evaluasi Pembangunan', 'IV.b', 'Pembina Tk.I', '40', 'C', '1684910350.png', '2023-05-23 22:39:10', '2023-05-23 22:39:10', 6),
(207, 'Mus Muliadi Mashura', '19760804 201001 1 012', 'Pengadministrasi Pelatihan Jabatan Adminsitrasi', 'II.b', 'Pengatur Muda Tk.I', '44', 'E', '1684995465.jpg', '2023-05-24 00:14:03', '2023-05-24 22:17:45', 7),
(208, 'Nurrahmah, A.Ma', '-', '-', 'Golongan', '-', '44', 'E', '1684916097.jpg', '2023-05-24 00:14:57', '2023-05-24 00:14:57', 7),
(209, 'Kalsum, SE', '-', '-', '-', '-', '44', 'E', '1685001215.jpg', '2023-05-24 00:15:45', '2023-05-24 23:53:35', 7),
(210, 'Fitra Dewi', '-', '-', '-', '-', '44', 'E', '1684999767.jpg', '2023-05-24 00:16:11', '2023-05-24 23:29:27', 7),
(211, 'Merlian Puspita Sari, SE', '-', 'TATT', 'Golongan', '-', '44', 'E', '1684916274.jpg', '2023-05-24 00:17:54', '2023-05-24 00:17:54', 7),
(212, 'Rachmawati', '-', 'TATT', '-', '-', '44', 'E', '1684998867.jpg', '2023-05-24 00:20:39', '2023-05-24 23:14:27', 7),
(213, 'Herlina, SE', '-', 'TATT', 'Golongan', '-', '44', 'E', '1684916577.jpg', '2023-05-24 00:22:57', '2023-05-24 00:22:57', 7),
(214, 'ST. Aminah', '-', 'TATT', 'Golongan', '-', '44', 'E', '1684916641.jpg', '2023-05-24 00:24:01', '2023-05-24 00:24:01', 7),
(215, 'Andi Sultan', '-', 'TATT', 'Golongan', '-', '44', 'E', '1684916697.png', '2023-05-24 00:24:57', '2023-05-24 00:24:57', 7),
(216, 'Muh. Taufik. S.IP', '-', 'TATT', '-', '-', '44', 'E', '1684998938.jpg', '2023-05-24 00:26:18', '2023-05-24 23:15:38', 7),
(217, 'Firmansyah, SE', '-', 'TATT', 'Golongan', '-', '44', 'E', '1684916867.png', '2023-05-24 00:27:47', '2023-05-24 00:27:47', 7),
(218, 'Samsiah', '-', 'TATT', 'Golongan', '-', '44', 'E', '1684917085.jpg', '2023-05-24 00:31:25', '2023-05-24 00:31:25', 7),
(219, 'Armayustika, A.Md  Keb', '-', 'TATT', 'Golongan', '-', '44', 'E', '1684917209.jpg', '2023-05-24 00:33:29', '2023-05-24 00:33:29', 7),
(220, 'Suprianto Manda', '-', 'TATT', '-', '-', '44', 'E', '1684998597.jpg', '2023-05-24 00:34:31', '2023-05-24 23:09:57', 7),
(221, 'Eka Trisnawati, SE', '-', 'TATT', '-', '-', '44', 'E', '1684918123.jpg', '2023-05-24 00:35:57', '2023-05-24 00:48:43', 7),
(222, 'Supriadi, SE', '-', 'TATT', 'Golongan', '-', '44', 'E', '1684917441.jpg', '2023-05-24 00:37:21', '2023-05-24 00:37:21', 7),
(223, 'Endang Sarjiaty, SE', '-', 'TATT', 'Golongan', '-', '44', 'E', '1684917508.jpg', '2023-05-24 00:38:28', '2023-05-24 00:38:28', 7),
(224, 'Hasriawan', '-', 'TATT', 'Golongan', '-', '44', 'E', '1684917561.jpg', '2023-05-24 00:39:21', '2023-05-24 00:39:21', 7),
(225, 'Drs. Amujib, MM', '19720511 199303 1 010', 'Kepala Badan Pengelolaan Keuangan dan Pendapatan Daerah Provinsi Sulawesi Barat', 'IV.d', 'Pembina Utama Madya', '42', 'B', '1684972401.png', '2023-05-24 15:53:21', '2023-05-24 15:53:21', 5),
(226, 'Fahri Yusuf, S.Ag., M.Si', '19720215 199402 1 001', 'Sekretaris BPKPD Prov. Sulbar', 'IV.b', 'Pembina Tk.I', '42', 'C', '1684973040.png', '2023-05-24 16:04:00', '2023-05-24 16:04:00', 5),
(227, 'Nuruddin Rachman, S.Sos., M.AP', '19740916 200312 1 007', 'Kepala Bidang Pendapatan Daerah', 'IV.b', 'Pembina Tk.I', '42', 'C', '1684973875.png', '2023-05-24 16:17:55', '2023-05-24 16:17:55', 5),
(228, 'Faika Kadriana Ishak, S.Si., M.Si', '19801011 200312 2 007', 'Kepala Bidang Perencanaan Pendapatan & Teknologi Informasi', 'IV.b', 'Pembina Tk.I', '42', 'C', '1684973939.png', '2023-05-24 16:18:59', '2023-05-24 16:18:59', 5),
(229, 'Andi Muh. Bisyri Nur, S.STP., M.Si', '19830728 200212 1 004', 'Kepala Bidang Pengelolaan Barang Milik Daerah', 'IV.b', 'Pembina Tk.I', '42', 'C', '1684974037.png', '2023-05-24 16:20:37', '2023-05-24 16:20:37', 5),
(230, 'Muhammad, SE., MM', '19810915 200804 1 004', 'Kepala Bidang Akuntansi dan Pelaporan Keuangan', 'IV.a', 'Pembina', '42', 'C', '1684974153.png', '2023-05-24 16:22:33', '2023-05-24 16:22:33', 5),
(231, 'Murdanil, SE., M.AP', '19810110 200902 1 003', 'Kepala Bidang Anggaran & Bina Kabupaten', 'IV.a', 'Pembina', '42', 'C', '1684974189.png', '2023-05-24 16:23:09', '2023-05-24 16:23:09', 5),
(232, 'Andi Purnama, S.Kom., M.Si', '19681231 200212 2 146', 'Kepala Bidang Penatausahaan & Kas Daerah', 'IV.a', 'Pembina', '42', 'C', '1684974280.png', '2023-05-24 16:23:49', '2023-05-24 16:24:40', 5),
(233, 'Hj. Darmi, SE., MM', '19681231 200212 2 146', 'Kepala Sub Bidang Penatausahaan Belanja Operasi', 'IV.a', 'Pembina', '42', 'D', '1684974353.png', '2023-05-24 16:25:53', '2023-05-24 16:25:53', 5),
(234, 'Rizal Muhammad, SE., MM', '19790401 200312 1 010', 'Kepala Sub Bidang Perencanaan Kebutuhan dan Penganggaran', 'IV.a', 'Pembina', '42', 'D', '1684974395.png', '2023-05-24 16:26:35', '2023-05-24 16:26:35', 5),
(235, 'A. Nursyadana, S.Sos., M.Si', '19800817 200604 2 043', 'Kepala Sub Bidang Pendapatan Retibusi Daerah', 'IV.a', 'Pembina', '42', 'D', '1684974441.png', '2023-05-24 16:27:21', '2023-05-24 16:27:21', 5),
(236, 'Khairani, SE., M.Si', '19770220 201001 2 004', 'Kepala Sub Bidang Penganggaran Pendapatan dan Belanja Operasi', 'IV.a', 'Pembina', '42', 'D', '1684974481.png', '2023-05-24 16:28:01', '2023-05-24 16:28:01', 5),
(237, 'Syamsul Bahri, SE., M.Si', '19710623 200604 1 012', 'Analis Keuangan Pusat & Daerah Ahli Muda', 'IV.a', 'Pembina', '42', 'D', '1684974520.png', '2023-05-24 16:28:40', '2023-05-24 16:28:40', 5),
(238, 'H. Muhammad Syukri Sutari, SE', '19711231 199703 1 030', 'Kepala Sub Bidang Pengelolaan Kas Daerah', 'III.d', 'Penata Tk.I', '42', 'D', '1684974593.png', '2023-05-24 16:29:53', '2023-05-24 16:29:53', 5),
(239, 'Hj. Armina, SH', '19811011 200604 2 039', 'Kepala Sub Bidang Pemanfaatan Pemindahtanganan dan Penghapusan', 'III.d', 'Penata Tk.I', '42', 'D', '1684974630.png', '2023-05-24 16:30:30', '2023-05-24 16:30:30', 5),
(240, 'Abdul Kuddus, SE', '19790424 200604 1 027', 'Analis Keuangan Pusat dan Daerah Ahli Muda', 'III.d', 'Penata Tk.I', '42', 'D', '1684974665.png', '2023-05-24 16:31:05', '2023-05-24 16:31:05', 5),
(241, 'Syaharuddin, SE., M.Si', '19770110 201101 1 011', 'Analis Keuangan Pusat dan Daerah Ahli Muda', 'III.d', 'Penata Tk.I', '42', 'D', '1684974697.png', '2023-05-24 16:31:37', '2023-05-24 16:31:37', 5),
(242, 'Zani Harny HZ, SE., MM', '19790126 200312 2 012', 'Kepala Sub Bagian Umum dan Kepegawaian', 'III.d', 'Penata Tk.I', '42', 'D', '1684974731.png', '2023-05-24 16:32:11', '2023-05-24 16:32:11', 5),
(243, 'Gaffar, SE., M.Si', '19820403 201001 1 014', 'Analis Keuangan Pusat & Daerah Ahli Muda', 'III.d', 'Penata Tk.I', '42', 'D', '1684974767.png', '2023-05-24 16:32:47', '2023-05-24 16:32:47', 5),
(244, 'Sri Reski Gani, SE., MM', '19801016 200902 2 003', 'Kepala Sub Bidang Akuntansi Barang Milik Daerah', 'III.d', 'Penata Tk.I', '42', 'D', '1684974799.png', '2023-05-24 16:33:19', '2023-05-24 16:33:19', 5),
(245, 'Rosianah M Nadir, SE., MM', '19851119 201101 2 012', 'Kepala Sub Bidang Teknologi Informasi Pendapatan dan Keuangan', 'III.d', 'Penata Tk.I', '42', 'D', '1684974831.png', '2023-05-24 16:33:51', '2023-05-24 16:33:51', 5),
(246, 'Jufrisal Palimbuan, SE., MM', '19770418 200801 1 006', 'Analis Keuangan Pusat dan Daerah Ahli Muda', 'III.d', 'Penata Tk.I', '42', 'D', '1684974868.png', '2023-05-24 16:34:28', '2023-05-24 16:34:28', 5),
(247, 'Haeruddin, SE., MM', '19710707 201101 1 001', 'Kepala Sub Bidang Perencanaan Pendapatan', 'III.d', 'Penata Tk.I', '42', 'D', '1684974896.png', '2023-05-24 16:34:56', '2023-05-24 16:34:56', 5),
(248, 'Amir Hamzah, SE., MM', '19840811 201101 1 017', 'Kasubid. Bina Kabupaten', 'III.d', 'Penata Tk.I', '42', 'D', '1684974929.png', '2023-05-24 16:35:29', '2023-05-24 16:35:29', 5),
(249, 'Indah Mustika Sari, SE., M.Ec.Dev', '19850925 201101 2 021', 'Kepala Sub Bidang Akuntansi Keuangan & TGR', 'III.d', 'Penata Tk.I', '42', 'D', '1684974961.png', '2023-05-24 16:36:01', '2023-05-24 16:36:01', 5),
(250, 'Syamsul Arifin, S.Sos', '19800224 200312 1 003', 'Analis Keuangan Pusat dan Daerah Ahli Muda', 'III.d', 'Penata Tk.I', '42', 'D', '1684974992.png', '2023-05-24 16:36:32', '2023-05-24 16:36:32', 5),
(251, 'Arya Syafruddin, SE', '19760213 201001 1 009', 'Analis Keuangan Pusat dan Daerah Ahli Muda', 'III.d', 'Penata Tk.I', '42', 'D', '1684975023.png', '2023-05-24 16:37:03', '2023-05-24 16:37:03', 5),
(252, 'Fauzan, S.IP', '19800705 200901 1 014', 'Kepala Sub Bidang Pajak Daerah', 'III.c', 'Penata', '42', 'D', '1684975054.png', '2023-05-24 16:37:34', '2023-05-24 16:37:34', 5),
(253, 'Ibnu Munandar, S.STP', '19930815 201507 1 001', 'Perencana Ahli Muda', 'III.b', 'Penata Muda Tk.I', '42', 'D', '1684975086.png', '2023-05-24 16:38:06', '2023-05-24 16:38:06', 5),
(254, 'H. Arjanto, ST, MT', '197004072005021003', 'Kepala Bidang Infrastruktur dan kewilayahan', 'IV.b', 'Pembina Tk.I', 'Pilih Status', 'C', '1684975783.png', '2023-05-24 16:42:58', '2023-05-24 16:49:43', 6),
(255, 'H. Arjanto, ST, MT', '19700407 200502 1 003', 'Kepala Bidang Infrastruktur dan kewilayahan', 'IV.b', 'Pembina Tk.I', '40', 'C', '1684992068.png', '2023-05-24 16:53:58', '2023-05-24 21:21:08', 6),
(256, 'Dr. Muhammad Nur Dadjwi, ST, MT', '19740427 200604 1 021', 'Kepala Bidang Perekonomian & Sumber  Daya Alam', 'IV.a', 'Pembina', '40', 'C', '1684992132.png', '2023-05-24 17:00:31', '2023-05-24 21:22:12', 6),
(257, 'Andi Almah Aliuddin, S.Pd, M.Si', '19740508 200902 2 001', 'Kepala Bidang Pemerintahan & Pembangunan Manusia', 'IV.a', 'Pembina', '40', 'C', '1684992189.png', '2023-05-24 17:10:31', '2023-05-24 21:23:09', 6),
(258, 'Andi Alamsyah, S.Pd.', '19790508 201001 1 009', 'Pengawas Ketenagakerjaan Ahli Muda', 'III.d', 'Penata Tk.I', '9', 'E', '1684977167.jpg', '2023-05-24 17:12:47', '2023-05-24 17:12:47', 2),
(259, 'Andi Alma Mutia, S.E.', '19790819 201001 2 011', 'Pengawas Ketenagakerjaan Ahli Muda', 'III.c', 'Penata', '9', 'E', '1684977263.jpg', '2023-05-24 17:14:24', '2023-05-24 17:14:24', 2),
(260, 'Aswar Tahir, S.STP., M.Si.', '19890429 201001 1 001', 'Penyusun Program Anggaran dan Pelaporan', 'III.c', 'Penata', '9', 'E', '1684979309.png', '2023-05-24 17:16:11', '2023-05-24 17:48:29', 2),
(261, 'Hj. Musrifa Hamzah, SE', '19710816 200112 2 003', 'Perencana Ahli Muda Perekonomian dan Sumber Daya Alam', 'III.d', 'Pembina Tk.I', '40', 'D', '1684992356.png', '2023-05-24 17:17:23', '2023-05-24 21:25:56', 6),
(262, 'Adyaksa Prasetya, S.Sos.', '19860411 201101 1 014', 'Pengawas Ketenagakerjaan Ahli Muda', 'III.d', 'Penata Tk.I', '9', 'E', '1684993221.jpg', '2023-05-24 17:20:20', '2023-05-24 21:40:21', 2),
(263, 'Muhammad Rizal, S.Sos.', '19801010 200801 1 015', 'Mediator Hubungan Industrial Ahli Muda', 'III.c', 'Penata', '9', 'E', '1684977720.jpg', '2023-05-24 17:22:00', '2023-05-24 17:22:00', 2),
(264, 'Sulkarnain, S.Sos.', '19861007 201001 1 006', 'Perencana Ahli Muda', 'III.c', 'Penata', '9', 'D', '1684977981.png', '2023-05-24 17:26:21', '2023-05-24 17:26:21', 2),
(265, 'Mardiah, S.E.', '19850926 201001 2 034', 'Arsiparis Ahli Pertama', 'III.b', 'Penata Muda Tk.I', '9', 'E', '1684978203.png', '2023-05-24 17:30:03', '2023-05-24 17:30:03', 2),
(266, 'Candra Diana, S.E.', '19750108 201001 2 013', 'Analis Bahan Pelatihan dan Produktifitas Tenaga Kerja', 'III.b', 'Penata Muda Tk.I', '9', 'E', '1684978415.jpg', '2023-05-24 17:33:35', '2023-05-24 17:33:35', 2),
(267, 'Dewi Sartika Tanggura, S.E.', '19841110 201001 2 047', 'Pengawas Ketenagakerjaan Ahli Pertama', 'III.b', 'Penata Muda Tk.I', '9', 'E', '1684978544.jpg', '2023-05-24 17:35:44', '2023-05-24 17:35:44', 2),
(268, 'Afrisal Djufri, S.IP.', '19840920 200801 1 006', 'Analis Bahan Pengembangan Informasi Pasar Kerja', 'III.b', 'Penata Muda Tk.I', '9', 'E', '1684978671.png', '2023-05-24 17:37:51', '2023-05-24 17:37:51', 2),
(269, 'Arfan H, S.IP.', '19840716 201001 1 025', 'Penyusun Program Anggaran dan Pelaporan', 'III.b', 'Penata Muda Tk.I', '9', 'E', '1684978756.png', '2023-05-24 17:39:16', '2023-05-24 17:39:16', 2),
(270, 'Sinta Matandung, A.Md.', '19770812 201001 2 002', 'Pengelola Bahan Hubungan Industrial dan Jaminan Sosial', 'III.b', 'Penata Muda Tk.I', '9', 'E', '1684978841.png', '2023-05-24 17:40:41', '2023-05-24 17:40:41', 2),
(271, 'Iswadi, S.IP.', '19851210 201504 1 002', 'Analis Pelaporan dan Transaksi Keuangan', 'III.b', 'Penata Muda Tk.I', '9', 'E', '1684978979.png', '2023-05-24 17:42:59', '2023-05-24 17:42:59', 2),
(272, 'Suprianto, S.IP.', '19821117 201001 1 031', 'Bendahara APBD', 'III.a', 'Penata Muda', '9', 'E', '1684979038.png', '2023-05-24 17:43:58', '2023-05-24 17:43:58', 2),
(273, 'Dominggus Kiding, A.Md.', '19800125 201001 1 016', 'Pengelola Data', 'III.b', 'Penata Muda Tk.I', '9', 'E', '1684979118.jpg', '2023-05-24 17:45:18', '2023-05-24 17:45:18', 2),
(274, 'Kamri Jafar, A.Md.', '19760310 201101 1 011', 'Pengelola Kepegawaian', 'III.a', 'Penata Muda', '9', 'E', '1684979194.png', '2023-05-24 17:46:34', '2023-05-24 17:46:34', 2);
INSERT INTO `pegawai` (`id`, `nama_lengkap`, `nip`, `jabatan`, `golongan`, `pangkat`, `unit`, `tingkat_biaya`, `foto`, `created_at`, `updated_at`, `id_skpd`) VALUES
(275, 'Muh Rafli, S.IP.', '19790209 201504 1 001', 'Penyusun Program Anggaran dan Pelaporan', 'III.a', 'Penata Muda', '9', 'E', '1684979275.png', '2023-05-24 17:47:55', '2023-05-24 17:47:55', 2),
(276, 'Selfiani Jufri, S.K.M.', '19940913 201903 2 010', 'Pembimbing Kesehatan Kerja', 'III.a', 'Penata Muda', '9', 'E', '1684980035.jpg', '2023-05-24 18:00:35', '2023-05-24 18:00:35', 2),
(277, 'M. Muhazil Amshari, S.T.', '19870510 202012 1 007', 'Pengawas Ketenagakerjaan Ahli Pertama', 'III.a', 'Penata Muda', '9', 'E', '1684980110.png', '2023-05-24 18:01:50', '2023-05-24 18:01:50', 2),
(278, 'Mustakin', '19680905 200604 1 020', 'Pengadministrasi Umum', 'III.a', 'Penata Muda', '9', 'E', '1684980193.png', '2023-05-24 18:03:13', '2023-05-24 18:03:13', 2),
(279, 'Kasman', '19790629 201001 1 014', 'Kustodian Barang MilikNegara', 'III.a', 'Penata Muda', '9', 'E', '1684980253.png', '2023-05-24 18:04:13', '2023-05-24 18:04:13', 2),
(280, 'Hj. Nur Sehan ,ST', '19780218 200312 2 005', 'Perencana Ahli Muda Pemerintahan dan Pembangunan Manusia', 'III.d', 'Penata Tk.I', '40', 'D', '1684992601.png', '2023-05-24 19:14:50', '2023-05-24 21:30:01', 6),
(281, 'Putri Anindy, S.STP, M.Si', '19870914 200602 2 001', 'Perencana Ahli Muda Sekretariat', 'IV.a', 'Pembina', '40', 'D', '1684992656.png', '2023-05-24 19:18:10', '2023-05-24 21:30:56', 6),
(282, 'Andi Muh. Fachrul Odang, S.pi', '19850304 200801 1 001', 'Perencana Ahli Muda Perekonomian & Sumber Daya Alam', 'III.d', 'Penata Tk.I', '40', 'D', '1684992846.png', '2023-05-24 19:27:10', '2023-05-24 21:34:06', 6),
(283, 'Misrina, SE', '19750508 200902 2 001', 'Sekretariat Kasubag Umum dan Kepegawaian', 'III.d', 'Penata Tk.I', '40', 'D', '1684985694.png', '2023-05-24 19:34:54', '2023-05-24 19:34:54', 6),
(290, 'Muh. Saleh, SE', '19830414 201101 1 010', 'Perencana Ahli Muda Perekonomian dan Sumber  Daya Alam', 'III.d', 'Penata Tk.I', '40', 'D', '1684992935.png', '2023-05-24 20:18:23', '2023-05-24 21:35:35', 6),
(291, 'Zuhria AR Lery, SE.,M.AP', '19780821 201101 2 006', 'Perencana Ahli Muda Infrastruktur Kewilayahan', 'III.d', 'Penata Tk.I', '40', 'D', '1684988513.png', '2023-05-24 20:21:53', '2023-05-24 20:21:53', 6),
(292, 'Yanuar Fahd, ST, M.Si', '19850210 201101 1 010', 'Perencana Ahli Muda Pemerintahan dan Pembangunan Manusia', 'III.d', 'Penata Tk.I', '40', 'D', '1684988623.png', '2023-05-24 20:23:43', '2023-05-24 20:23:43', 6),
(293, 'Muhammad Athar, SE, M.Ec.Dev', '19820320 201101 1 004', 'Perencana Ahli Muda Perencanaan, Pengendalian, Evaluasi Pembangunan Daerah', 'III.d', 'Penata Tk.I', '40', 'D', '1684990277.png', '2023-05-24 20:30:46', '2023-05-24 20:51:17', 6),
(294, 'Masita Pratiwi Husni, ST', '19861003 201101 2 021', 'Perencana Ahli Muda Pemerintahan dan Pembangunan manusia', 'III.d', 'Penata Tk.I', '40', 'D', '1684989165.png', '2023-05-24 20:32:45', '2023-05-24 20:32:45', 6),
(295, 'Angga Tirta Wijaya G, S.STP,M.Ec.Dev', '19930414 201406 1 001', 'Perencana Ahli Muda Perencanaan, Pengendalian, Evaluasi Pembangunan Daerah', 'III.c', 'Penata', '40', 'D', '1684993122.png', '2023-05-24 21:38:42', '2023-05-24 21:38:42', 6),
(296, 'Muh. Faried Fadal, S.STP, M.Si', '19920213 201406 1 002', 'Perencana Ahli Muda Perencanaan, Pengendalian, Evaluasi Pembangunan Daerah', 'III.b', 'Penata Muda Tk.I', '40', 'D', '1684993315.png', '2023-05-24 21:41:56', '2023-05-24 21:41:56', 6),
(297, 'Chasri, S.T.', '19880618 202203 1 001', 'Pengawas Ketenagakerjaan Ahli Pertama', 'III.a', 'Penata Muda', '9', 'E', '1684993475.jpg', '2023-05-24 21:44:35', '2023-05-24 21:44:35', 2),
(298, 'Aris Munandar Al-Ayubi, S.T.', '19901106 202203 1 003', 'Pengawas Ketenagakerjaan Ahli Pertama', 'III.a', 'Penata Muda', '9', 'E', '1684993547.jpg', '2023-05-24 21:45:47', '2023-05-24 21:45:47', 2),
(299, 'Muh Iqbal, S.T.', '19941107 202203 1 003', 'Pengawas Ketenagakerjaan Ahli Pertama', 'III.a', 'Penata Muda', '9', 'E', '1684993613.jpg', '2023-05-24 21:46:53', '2023-05-24 21:46:53', 2),
(300, 'Abdillah Makkarana, SE, M.I.Kom', '19860525 201001 1 014', 'Perencana Ahli Muda Perekonomian & Sumber Daya Alam', 'III.c', 'Penata', '40', 'D', '1684993685.png', '2023-05-24 21:48:05', '2023-05-24 21:48:05', 6),
(301, 'Syamsidar, S.E.', '19931020 202203 2 005', 'Pengantar Kerja Ahli Pertama', 'III.a', 'Penata Muda', '9', 'E', '1684993747.jpg', '2023-05-24 21:49:07', '2023-05-24 21:49:07', 2),
(302, 'Haryati, ST', '19760226 200902 2 003', 'Analis Pembangunan Infrastruktur dan Kewilayahan', 'III.d', 'Penata Tk.I', '40', 'E', '1684993792.png', '2023-05-24 21:49:52', '2023-05-24 21:49:52', 6),
(303, 'Debby Fachrunnisa Sumardi, S.E.', '19950517 202203 2 012', 'Pengantar Kerja Ahli Pertama', 'III.a', 'Penata Muda', '9', 'E', '1684993843.jpg', '2023-05-24 21:50:43', '2023-05-24 21:50:43', 2),
(304, 'Hj. Ermayanti, ST', '19781119 201001 2 009', 'Pj. Kasubag Keuangan dan Aset Sekretariat', 'III.d', 'Penata Tk.I', '40', 'D', '1684993960.png', '2023-05-24 21:52:40', '2023-05-24 21:52:40', 6),
(305, 'Andi Bau Kasturi Lestari, S.E.', '19960709 202203 2 004', 'Pengantar Kerja Ahli Pertama', 'III.a', 'Penata Muda', '9', 'E', '1684994142.jpg', '2023-05-24 21:55:42', '2023-05-24 21:55:42', 2),
(306, 'Firman, SE, MM', '19791231 201001 1 041', 'Penelaah Teknis Kebijakan Perekonomian dan Sumber Daya Alam', 'III.d', 'Penata Tk.I', '40', 'E', '1684994223.png', '2023-05-24 21:57:03', '2023-05-24 21:57:03', 6),
(307, 'Andi Muh Dayri Satriawan, S.T.', '19960314 202203 1 003', 'Pengawas Ketenagakerjaan Ahli Pertama', 'III.a', 'Penata Muda', '9', 'E', '1684994243.jpg', '2023-05-24 21:57:23', '2023-05-24 21:57:23', 2),
(308, 'Leo Waldiansyah, S.Hum.', '19980212 202203 1 004', 'Pengantar Kerja Ahli Pertama', 'III.a', 'Penata Muda', '9', 'E', '1684994392.jpg', '2023-05-24 21:59:52', '2023-05-24 21:59:52', 2),
(309, 'Hasmuni, S.Si', '19801006 201001 2 011', 'Pengadministrasi Pekantoran Sub. Bagian Program dan Pelaporan Sektretariat', 'III.d', 'Penata Tk.I', '40', 'E', '1684994429.png', '2023-05-24 22:00:29', '2023-05-24 22:00:29', 6),
(310, 'Muhammad Idham, S.S.', '19980428 202203 1 005', 'Pengantar Kerja Ahli Pertama', 'III.a', 'Penata Muda', '9', 'E', '1684994552.png', '2023-05-24 22:02:32', '2023-05-24 22:02:32', 2),
(311, 'Fatmawati, SE', '19801230 201001 2 020', 'Pasilitator Pemerintahan Perekonomian dan Sumber Daya Alam', 'III.d', 'Penata Tk.I', '40', 'E', '1684994569.png', '2023-05-24 22:02:49', '2023-05-24 22:02:49', 6),
(312, 'Harianto', '19860609 201001 1 011', 'Penyusun Program Anggaran dan Pelaporan', 'II.c', 'Pengatur', '9', 'E', '1684994610.png', '2023-05-24 22:03:30', '2023-05-24 22:03:30', 2),
(313, 'Renni Juita, ST', '19801102 201001 2 006', 'Penelaah Teknis Kebijakan Infrastruktur dan Kewilayahan', 'III.d', 'Penata Tk.I', '40', 'E', '1684994665.png', '2023-05-24 22:04:25', '2023-05-24 22:04:25', 6),
(314, 'Muhammad Rum', '19750731 201001 1 010', 'Pengadministrasi Kepegawaian', 'II.b', 'Pengatur Muda Tk.I', '9', 'E', '1684994698.png', '2023-05-24 22:04:58', '2023-05-24 22:04:58', 2),
(315, 'Gusnawati', '19730511 201410 2 002', 'Pengadministrasi Kepegawaian', 'II.c', 'Pengatur', '9', 'E', '1684994752.png', '2023-05-24 22:05:52', '2023-05-24 22:05:52', 2),
(316, 'Sukardi Muchlis', '19840603 201410 1 002', 'Pengadministrasi Kerjasama Pelatihan', 'II.b', 'Pengatur Muda Tk.I', '9', 'E', '1684994829.png', '2023-05-24 22:07:09', '2023-05-24 22:07:09', 2),
(317, 'Muhammad Arfah, ST', '19750630 201001 1 018', 'Penata  Bangunan Gedung dan Pemukiman Infrastruktur Kewilayahan', 'III.d', 'Penata Tk.I', '40', 'E', '1684994865.png', '2023-05-24 22:07:45', '2023-05-24 22:07:45', 6),
(318, 'Luqman Tanggura', '19820625 201001 1 038', 'Pengadministrasi Kepegawaian', 'II.a', 'Pengatur Muda', '9', 'E', '1684994976.png', '2023-05-24 22:09:36', '2023-05-24 22:09:36', 2),
(320, 'Hermin Billan, S.E.', '-', 'Tenaga Administrasi', '-', '-', '9', 'F', '1684996315.jpg', '2023-05-24 22:17:32', '2023-05-24 22:31:55', 2),
(321, 'Sukmawati Sukardi, S.E.', '-', 'Tenaga Administrasi', '-', '-', '9', 'F', '1684996341.jpg', '2023-05-24 22:19:02', '2023-05-24 22:32:21', 2),
(322, 'Sarman', '-', 'TTAT', 'Golongan', '-', '44', 'E', '1684995660.jpg', '2023-05-24 22:21:00', '2023-05-24 22:21:00', 7),
(323, 'Aswad', '-', 'Tenaga Administrasi', '-', '-', '9', 'F', '1684996362.jpg', '2023-05-24 22:21:15', '2023-05-24 22:32:42', 2),
(324, 'Iis Sugianti', '-', 'Tenaga Administrasi', '-', '-', '9', 'F', '1684996381.jpg', '2023-05-24 22:22:03', '2023-05-24 22:33:01', 2),
(325, 'Masturi, S.Sos.', '-', 'Tenaga Administrasi', '-', '-', '9', 'F', '1684996403.jpg', '2023-05-24 22:23:42', '2023-05-24 22:33:23', 2),
(326, 'Hermawati', '-', 'Tenaga Administrasi', '-', '-', '9', 'F', '1684996577.jpg', '2023-05-24 22:34:16', '2023-05-24 22:36:17', 2),
(327, 'Eva Muliana, S.Sos.', '-', 'Operator Komputer', '-', '-', '9', 'F', '1684996599.jpg', '2023-05-24 22:34:56', '2023-05-24 22:36:39', 2),
(328, 'Gustita', '-', 'Operator Komputer', '-', '-', '9', 'F', '1684996669.jpg', '2023-05-24 22:37:49', '2023-05-24 22:37:49', 2),
(329, 'Hasniah, S.E.', '-', 'Operator', '-', '-', '9', 'F', '1684996714.jpg', '2023-05-24 22:38:34', '2023-05-24 22:38:34', 2),
(330, 'Muhammad Zesar, S.Pd.', '-', 'Operator', '-', '-', '9', 'F', '1684996758.jpg', '2023-05-24 22:39:18', '2023-05-24 22:39:18', 2),
(331, 'Azwar Asmar, SE', '19810130 200604 1 005', 'Pengadministrasi Perkantoran Sub Bagian Keuangan dan aset Sekretariat', 'III.d', 'Penata Tk.I', '40', 'E', '1684996759.png', '2023-05-24 22:39:19', '2023-05-24 22:39:19', 6),
(332, 'Asmawati Umar, S.Pd.', '-', 'Operator', '-', '-', '9', 'F', '1684996807.jpg', '2023-05-24 22:40:07', '2023-05-24 22:40:07', 2),
(333, 'Adriyani Rauf, S.Kep.', '-', 'Operator', '-', '-', '9', 'F', '1684996853.jpg', '2023-05-24 22:40:53', '2023-05-24 22:40:53', 2),
(334, 'Ruswadi, A.Md.Kom.', '-', 'Tenaga Administrasi', '-', '-', '9', 'F', '1684996930.jpg', '2023-05-24 22:42:10', '2023-05-24 22:42:10', 2),
(335, 'Nurasiah, S. IP', '19820919 200701 2 013', 'Pengadministrasi Perkantoran Sub Bagian Keuangan dan aset Sekretariat', 'III.d', 'Penata Tk.I', '40', 'E', '1684996939.png', '2023-05-24 22:42:19', '2023-05-24 22:42:19', 6),
(336, 'Mushaf Darusman Bundu, S.Kel.', '-', 'Tenaga Administrasi', '-', '-', '9', 'F', '1684996977.jpg', '2023-05-24 22:42:57', '2023-05-24 22:42:57', 2),
(337, 'Muh Aswad Arif, S.Kom.', '-', 'Tenaga Administrasi', '-', '-', '9', 'F', '1684997016.jpg', '2023-05-24 22:43:36', '2023-05-24 22:43:36', 2),
(338, 'Nurbaeti', '-', 'Tenaga Administrasi', '-', '-', '9', 'F', '1684997040.jpg', '2023-05-24 22:44:00', '2023-05-24 22:44:00', 2),
(339, 'Sri Rahayu Indah Ashari, S.E.', '-', 'Tenaga Administrasi', '-', '-', '9', 'F', '1684997073.jpg', '2023-05-24 22:44:33', '2023-05-24 22:44:33', 2),
(340, 'Diana', '-', 'Tenaga Administrasi', '-', '-', '9', 'F', '1684997110.jpg', '2023-05-24 22:45:10', '2023-05-24 22:45:10', 2),
(341, 'Andi Ilang', '-', 'Tenaga Administrasi', '-', '-', '9', 'F', '1684997137.jpg', '2023-05-24 22:45:37', '2023-05-24 22:45:37', 2),
(342, 'Tendri Pakkua, S. Pt', '19790214 201001 2 005', 'Pasilitator Pemerintahan  Pemerintahan Pembangunan Manusia', 'III.d', 'Penata Tk.I', '40', 'E', '1684997167.png', '2023-05-24 22:46:07', '2023-05-24 22:46:07', 6),
(343, 'Anas Ardiansyah', '-', 'Tenaga Administrasi', '-', '-', '9', 'F', '1684997201.jpg', '2023-05-24 22:46:41', '2023-05-24 22:46:41', 2),
(344, 'Hendrik Gunawan', '-', 'Tenaga Administrasi', '-', '-', '9', 'F', '1684997275.jpg', '2023-05-24 22:47:55', '2023-05-24 22:47:55', 2),
(345, 'Rafli Wirawan, S.E.', '-', 'Tenaga Administrasi', '-', '-', '9', 'F', '1684997328.jpg', '2023-05-24 22:48:48', '2023-05-24 22:48:48', 2),
(346, 'Marni, S.E.', '-', 'Tenaga Administrasi', '-', '-', '9', 'F', '1684997355.jpg', '2023-05-24 22:49:15', '2023-05-24 22:49:15', 2),
(347, 'Sapri', '-', 'Operator Komputer', '-', '-', '9', 'F', '1684997388.jpg', '2023-05-24 22:49:48', '2023-05-24 22:49:48', 2),
(348, 'Arniati, S.Ak.', '-', 'Tenaga Administrasi', '-', '-', '9', 'F', '1684997450.jpg', '2023-05-24 22:50:50', '2023-05-24 22:50:50', 2),
(349, 'Muhammad Nurwahid Saputra, S.Ak.', '-', 'Tenaga Administrasi', '-', '-', '9', 'F', '1684997490.jpg', '2023-05-24 22:51:30', '2023-05-24 22:51:30', 2),
(350, 'Muh Ihsan B', '-', 'Tenaga Administrasi', '-', '-', '9', 'F', '1684997533.jpg', '2023-05-24 22:52:13', '2023-05-24 22:52:13', 2),
(351, 'Nuzul Fitra Ramadhan', '-', 'Tenaga Administrasi', '-', '-', '9', 'F', '1684997594.jpg', '2023-05-24 22:53:14', '2023-05-24 22:53:14', 2),
(352, 'Andi Herawati Zainal, SE.,MM', '19760912 201101 2 009', 'Pengadministrasi Perkantoran Perencanaan, Pengendalian dan Evaluasi Pembangunan  Daerah', 'III.d', 'Penata Tk.I', '40', 'E', '1684997600.png', '2023-05-24 22:53:20', '2023-05-24 22:53:20', 6),
(353, 'Arianto', '-', 'Tenaga Administrasi', '-', '-', '9', 'F', '1684997626.jpg', '2023-05-24 22:53:46', '2023-05-24 22:53:46', 2),
(354, 'Arifin', '-', '-', '-', '-', '9', 'F', '1684997667.jpg', '2023-05-24 22:54:27', '2023-05-24 22:54:27', 2),
(355, 'Herdiana, SE', '19840403 201101 2 021', 'Pengadministrasi Perkantoran Perencanaan, Pengendalian dan Evaluasi Pembangunan  Daerah', 'III.d', 'Penata Tk.I', '40', 'E', '1684997731.png', '2023-05-24 22:55:31', '2023-05-24 22:55:31', 6),
(356, 'Muhtar', '-', 'Petugas Keamanan', '-', '-', '9', 'F', '1684997991.jpg', '2023-05-24 22:55:37', '2023-05-24 22:59:51', 2),
(357, 'Supriadi D', '-', 'Petugas Keamanan', '-', '-', '9', 'F', '1684998021.jpg', '2023-05-24 22:56:30', '2023-05-24 23:00:21', 2),
(358, 'Jamruddin', '-', 'Petugas Kebersihan', '-', '-', '9', 'F', '1684997960.jpg', '2023-05-24 22:57:10', '2023-05-24 22:59:20', 2),
(359, 'Lulu Frilliani', '-', 'Petugas Kebersihan', '-', '-', '9', 'F', '1684997876.jpg', '2023-05-24 22:57:56', '2023-05-24 22:57:56', 2),
(360, 'Hamzah Zumar', '-', 'Petugas Kebersihan', '-', '-', '9', 'F', '1684997908.jpg', '2023-05-24 22:58:28', '2023-05-24 22:58:28', 2),
(361, 'Milka', '-', 'Petugas Kebersihan', '-', '-', '9', 'F', '1684997933.jpg', '2023-05-24 22:58:53', '2023-05-24 22:58:53', 2),
(362, 'Rosminar, SE', '19830524 201101 2 014', 'Penelaah Teknis Kebijakan Perekonomian dan Sumber Daya Alam', 'III.d', 'Penata Tk.I', '40', 'E', '1684997990.png', '2023-05-24 22:59:50', '2023-05-24 22:59:50', 6),
(363, 'M. Nasir, S. Kom.,M.A.P', '19800323 2006041016', 'Sekteris Dinas', 'IV.a', 'Pembina', '27', 'C', '1684998022.png', '2023-05-24 23:00:22', '2023-05-24 23:00:22', 4),
(364, 'Zaehu M, SE.,M.Si', '197107171991031007', 'Kepala Bidang Perncanaan Teknis Kawasan Transmigrasi', 'IV.b', 'Pembina Tk.I', '27', 'C', '1684998109.png', '2023-05-24 23:01:49', '2023-05-24 23:01:49', 4),
(365, 'Mardawiah, SE', '19720405 200701 2 031', 'Pengadministrasi Perkantoran Sub. Bid. Pembangunan Manusia dan Kebudayaan', 'III.d', 'Penata Tk.I', '40', 'E', '1684998133.png', '2023-05-24 23:02:13', '2023-05-24 23:02:13', 6),
(366, 'Darmawati Jusuf, S.Pd.,M.A.P', '197204181998032005', 'Kepala Bidang Pembangunan Pemukiman dan Penempatan Transmigrasi', 'IV.b', 'Pembina Tk.I', '27', 'C', '1684998213.png', '2023-05-24 23:03:33', '2023-05-24 23:03:33', 4),
(367, 'Zulkarnain B, S.Sos', '19831225 201101 1 017', 'Penilai Aset Sub.Bag. Keaungan dan Aset Sekretariat', 'III.d', 'Penata Tk.I', '40', 'E', '1684998285.png', '2023-05-24 23:04:45', '2023-05-24 23:04:45', 6),
(368, 'Ruslan Jabbar, SE.,M.A.P', '197607192008041003', 'Kepala Bidang Pengembangan Kawasan Transmigrasi', 'IV.a', 'Pembina', '27', 'C', '1684998306.png', '2023-05-24 23:05:06', '2023-05-24 23:05:06', 4),
(369, 'Warda Husain, SE', '197810142008042003', 'Kepala Bidang Fasilitasi Pertanahan Transmigrasi', 'III.d', 'Penata Tk.I', '27', 'C', '1684998391.png', '2023-05-24 23:06:31', '2023-05-24 23:06:31', 4),
(370, 'Tuti Dermawaty, SE.,M.I.Kom', '19810810 201101 2 015', 'Pengadministrasi Perkantoran Sub.bag. Umum dan Kepagawaian Sekretariat', 'III.d', 'Penata Tk.I', '40', 'E', '1684998492.png', '2023-05-24 23:08:12', '2023-05-24 23:08:12', 6),
(371, 'Hasmawadi, S.Pd, M.Pd', '19781007 200801 1 008', 'Kasub Bagian Umum dan Kepegawaian', 'IV.a', 'Pembina', '27', 'D', '1684998530.png', '2023-05-24 23:08:50', '2023-05-24 23:08:50', 4),
(372, 'Muhammad Ramli, S.Sos', '19661126 199103 1 009', 'JF. Analisis Kebijakan Ahli Muda', 'III.d', 'Penata Tk.I', '27', 'D', '1684998619.png', '2023-05-24 23:10:19', '2023-05-24 23:10:19', 4),
(373, 'Bajuri Hendrik Sirari, SE', '19670302 198703 1 007', 'JF. Analisis Kebijakan Ahli Muda', 'III.d', 'Penata Tk.I', '27', 'D', '1684998704.png', '2023-05-24 23:11:44', '2023-05-24 23:11:44', 4),
(374, 'Awaluddin A, S. IP.,M.Si', '19851129 200901 1 003', 'Pamong Pemerintahan Pemerintahan Pembangunan Manusia', 'III.d', 'Penata Tk.I', '40', 'E', '1684998877.png', '2023-05-24 23:14:37', '2023-05-24 23:14:37', 6),
(375, 'Rasmah,SE', '19680601 200112 2 004', 'JF. Analisis  keuangan dan asset Daerah', 'III.d', 'Penata Tk.I', '27', 'D', '1684998939.png', '2023-05-24 23:15:39', '2023-05-24 23:15:39', 4),
(376, 'Nursalam, S. Ip', '19820606 201001 2 017', 'Pengadministrasi Perkantoran Sub. Bag. Keuangan dan Aset Sekretariat', 'III.c', 'Penata', '40', 'E', '1684999025.png', '2023-05-24 23:17:05', '2023-05-24 23:17:05', 6),
(377, 'Saidiman Jabba, SH', '19700108 200604 1 003', 'JF. Perencanaan Ahli Muda', 'III.d', 'Penata Tk.I', '27', 'D', '1684999041.png', '2023-05-24 23:17:21', '2023-05-24 23:17:21', 4),
(378, 'HJ. Masrawati Sudirman, SE', '19770925 201001 2 017', 'Pengadministrasi Perkantoran Sub. Bag. Keuangan dan Aset Sekretariat', 'III.c', 'Penata', '40', 'E', '1684999122.png', '2023-05-24 23:18:42', '2023-05-24 23:18:42', 6),
(379, 'Darwis Batjo, S.Sos', '19711231 200604 1 163', 'JF. Penggerak Swuadaya masyarakat', 'III.d', 'Penata Tk.I', '27', 'D', '1684999301.png', '2023-05-24 23:21:41', '2023-05-24 23:21:41', 4),
(380, 'Ajulawati B, SH', '19770925 201001 2 007', 'Pengolah Data dan Informasi', 'III.c', 'Penata', '40', 'E', '1684999405.png', '2023-05-24 23:23:25', '2023-05-24 23:23:25', 6),
(381, 'Nurlina, S.HUM', '19750612 200112 2 006', 'JF. Penggerak Swuadaya Masyarakat', 'III.d', 'Penata Tk.I', '27', 'D', '1684999423.png', '2023-05-24 23:23:43', '2023-05-24 23:23:43', 4),
(382, 'Ummi Alim Naim, SE', '19790531 200604 2 026', 'JF. Perencanaan Ahli Muda', 'III.d', 'Penata Tk.I', '27', 'D', '1684999489.png', '2023-05-24 23:24:49', '2023-05-24 23:24:49', 4),
(383, 'Syamsyir, SE, M.A.P', '19751231 200604 1 071', 'JF. Analisis SDM Aparatur', 'III.d', 'Penata Tk.I', '27', 'D', '1684999554.png', '2023-05-24 23:25:54', '2023-05-24 23:25:54', 4),
(384, 'Dewi Kusuma Ningrum , S.T', '19880528 201403 2 003', 'Pengadminisi Perkantoran Sub. Bag. Umum dan Kepegawaian Sekretariat', 'III.c', 'Penata', '40', 'E', '1684999589.png', '2023-05-24 23:26:29', '2023-05-24 23:26:29', 6),
(385, 'Nasrud, SE', '19760212 200902 1 004', 'JF. Perencanaan Ahli Muda', 'III.d', 'Penata Tk.I', '27', 'D', '1684999642.png', '2023-05-24 23:27:22', '2023-05-24 23:27:22', 4),
(386, 'Sahruni, SE', '19780616 201101 1 015', 'JF. Penggerak Swuadaya Masyarakat', 'III.d', 'Penata Tk.I', '27', 'D', '1684999947.png', '2023-05-24 23:32:27', '2023-05-24 23:32:27', 4),
(387, 'Andi Ahmad Siswanto Taufan, SE', '19820221 201001 1 006', 'JF. Analisis Kebijakan Ahli Muda', 'III.c', 'Penata', '27', 'D', '1685000012.png', '2023-05-24 23:33:32', '2023-05-24 23:33:32', 4),
(388, 'Nyoman Wirantaka, SE', '19820821 201001 1 017', 'JF. Penataan Pertanahan  Ahli Muda', 'III.c', 'Penata', '27', 'D', '1685000070.png', '2023-05-24 23:34:30', '2023-05-24 23:34:30', 4),
(389, 'Bayu Widiyanto, SE', '19830309 201001 1 039', 'JF. Perencanaan Ahli Muda', 'III.c', 'Penata', '27', 'D', '1685000138.png', '2023-05-24 23:35:38', '2023-05-24 23:35:38', 4),
(390, 'Sitti Nurbaya, SE', '19700503 198901 2 002', 'Penata Ketransmigrasian', 'III.d', 'Penata Tk.I', 'Pilih Status', 'E', '1685000428.png', '2023-05-24 23:36:38', '2023-05-24 23:40:28', 4),
(392, 'Andi Faiz Al-Farisi, S.Tr.IP', '199910212022081001', 'Analisis Politik Pemerintahan', 'III.a', 'Penata Muda', '44', 'E', '1685000655.jpg', '2023-05-24 23:44:15', '2023-05-24 23:44:15', 7),
(393, 'Sitti Nurbaya, SE', '19700503 198901 2 002', 'Penata Ketransmigrasian', 'III.d', 'Penata Tk.I', '27', 'E', '1685000675.png', '2023-05-24 23:44:35', '2023-05-24 23:44:35', 4),
(394, 'Abdul. Rachman, SS', '19711117 201101 1 001', 'Pemeriksa Ketransmigrasian', 'III.d', 'Penata Tk.I', '27', 'E', '1685000753.png', '2023-05-24 23:45:53', '2023-05-24 23:45:53', 4),
(395, 'Selvianty Aryani, SE', '19780823 201001 2 013', 'Analis data dan informasi', 'III.d', 'Penata Tk.I', '27', 'E', '1685000814.png', '2023-05-24 23:46:54', '2023-05-24 23:46:54', 4),
(396, 'Selvianty Aryani, SE', '19780823 201001 2 013', 'Analis data dan informasi', 'III.d', 'Penata Tk.I', '27', 'E', '1685000815.png', '2023-05-24 23:46:55', '2023-05-24 23:46:55', 4),
(397, 'Nurmiati, SE', '19840117 201001 2 027', 'Penyusun Laporan Keuangan', 'III.c', 'Penata', '27', 'E', '1685000884.png', '2023-05-24 23:48:04', '2023-05-24 23:48:04', 4),
(398, 'Sriastuti, SE', '\'19851226 201001 2 029', 'Analis Kawasan Transmigrasi', 'III.c', 'Penata', '27', 'E', '1685000950.png', '2023-05-24 23:49:10', '2023-05-24 23:49:10', 4),
(399, 'Khaerati, SE', '19700222 201001 2 003', 'Pranata Ketransmigrasian', 'III.b', 'Penata Muda Tk.I', '27', 'E', '1685001352.png', '2023-05-24 23:52:40', '2023-05-24 23:55:52', 4),
(400, 'Faried Bainta, ST, M.Si', '19880309 201403 2 002', 'Pranata Kewilayahan Infrastruktur Kewilayahan', 'III.c', 'Penata', '40', 'E', '1685001196.png', '2023-05-24 23:53:16', '2023-05-24 23:53:16', 6),
(401, 'Edy, SE', '19731209 201001 1 008', 'Analis Pengelola Barang Milik Negara', 'III.b', 'Penata Muda Tk.I', '27', 'E', '1685001241.png', '2023-05-24 23:54:01', '2023-05-24 23:54:01', 4),
(402, 'Hasnawati, ST.,M.SP', '19780523 201408 2 002', 'Pranata Kewilayahan Infrastruktur Kewilayahan', 'III.c', 'Penata', '40', 'E', '1685001362.png', '2023-05-24 23:56:02', '2023-05-24 23:56:02', 6),
(403, 'Rahmat, SE', '19741231 201001 1 054', 'Analis Perencanaan Wilayah Perumahan', 'III.b', 'Penata Muda Tk.I', '27', 'E', '1685001429.png', '2023-05-24 23:57:09', '2023-05-24 23:57:09', 4),
(404, 'Abd. Rasyak S, SE', '19751230 201001 1 010', 'Pengukuran dan Pemetaan', 'III.b', 'Penata Muda Tk.I', '27', 'E', '1685001483.png', '2023-05-24 23:58:03', '2023-05-24 23:58:03', 4),
(405, 'Abdullah Muqsith Mubarak, S.Tr.IP', '199911142022081002', 'Analisis Politik Pemerintahan', 'III.a', 'Penata Muda', '44', 'E', '1685001671.jpg', '2023-05-24 23:58:55', '2023-05-25 00:01:11', 7),
(406, 'Asbi Samli, ST,M.Si', '19881104 201403 1 002', 'Pranata Laksana Agraria dan Tata Ruang Infrastruktur dan Kewilayahan', 'III.c', 'Penata', '40', 'E', '1685001564.png', '2023-05-24 23:59:24', '2023-05-24 23:59:24', 6),
(407, 'Irham Nahka, S.Ip', '19790624 201001 1 009', 'Penyususn Program Pembinaan Pendidikan Masyarakat', 'III.b', 'Penata Muda Tk.I', '27', 'E', '1685001570.png', '2023-05-24 23:59:30', '2023-05-24 23:59:30', 4),
(408, 'Eniati Ibrahim, A.Md', '19790708 201001 2 020', 'Analis Pengembangan Sumber Daya Manusia', 'III.b', 'Penata Muda Tk.I', '27', 'E', '1685001648.png', '2023-05-25 00:00:48', '2023-05-25 00:00:48', 4),
(409, 'Arifuddin, S.Sos', '19810101 201410 1 005', 'Analis Pengembangan sarana dan prasarana', 'III.b', 'Penata Muda Tk.I', '27', 'E', '1685001708.png', '2023-05-25 00:01:48', '2023-05-25 00:01:48', 4),
(410, 'Ni Kadek Suriani, S.Ip.,M.A.P', '19810130 201001 2 015', 'JF Arsiparis Ahli Pertama', 'III.b', 'Penata Muda Tk.I', '27', 'E', '1685001779.png', '2023-05-25 00:02:59', '2023-05-25 00:02:59', 4),
(411, 'Julianti, SE', '19830725 200701 2 003', 'Pengadministrasi Perkantoran Perekonomian dan Sumber Daya Alam', 'III.b', 'Penata Muda Tk.I', '40', 'E', '1685001872.png', '2023-05-25 00:04:32', '2023-05-25 00:04:32', 6),
(412, 'Aswin Budianto, SE', '19810902 201001 1 025', 'AnalisPerencanaan wilayah perumahan', 'III.b', 'Penata Muda Tk.I', '27', 'E', '1685002270.png', '2023-05-25 00:11:10', '2023-05-25 00:11:10', 4),
(413, 'Jumardin, SE', '19820127 201403 1 001', 'Bendahara pengeluaran', 'III.b', 'Penata Muda Tk.I', '27', 'E', '1685002377.png', '2023-05-25 00:12:57', '2023-05-25 00:12:57', 4),
(414, 'Risto Semris M, SE', '\'19820710 201410 1 001', 'Penyusun program anggaran dan pelaporan', 'III.b', 'Penata Muda Tk.I', '27', 'E', '1685002442.png', '2023-05-25 00:14:02', '2023-05-25 00:14:02', 4),
(415, 'Nurul Jamal Idris, SH', '\'19850804 201410 1 004', 'Analis Perencana dan Program', 'III.b', 'Penata Muda Tk.I', '27', 'E', '1685002598.png', '2023-05-25 00:16:38', '2023-05-25 00:16:38', 4),
(416, 'Astuti', '19850902 201410 2 001', 'Pengadministrasi Keuagan', 'I.d', 'Juru Tk.I', '27', 'E', '1685002689.png', '2023-05-25 00:18:09', '2023-05-25 00:18:09', 4),
(417, 'Muhammad Haekal Ansyar, S.STP', '19940615 201609 1 001', 'Pasilitator Sub.Bid. Kesejahteraan Rakyat dan Kependudukan Pemerintahan dan Pembangunan Manusia', 'III.b', 'Penata Muda Tk.I', '40', 'E', '1685002837.png', '2023-05-25 00:20:37', '2023-05-25 00:20:37', 6),
(418, 'DARWIN BINSAL,SE', '-', '-', 'Golongan', '-', '27', 'F', '1685002948.png', '2023-05-25 00:22:28', '2023-05-25 00:22:28', 4),
(419, 'MUHAMMAD JUFRI. R, S.Ip', '-', '-', 'Golongan', '-', '27', 'F', '1685002997.png', '2023-05-25 00:23:17', '2023-05-25 00:23:17', 4),
(420, 'THOMAS, SE', '-', '-', 'Golongan', '-', '27', 'F', '1685003049.png', '2023-05-25 00:24:09', '2023-05-25 00:24:09', 4),
(421, 'AFRIANTI, S.Sos', '-', '-', 'Golongan', '-', '27', 'F', '1685003117.png', '2023-05-25 00:25:17', '2023-05-25 00:25:17', 4),
(422, 'ADARIAH', '-', '-', 'Golongan', '-', '27', 'F', '1685003169.png', '2023-05-25 00:26:09', '2023-05-25 00:26:09', 4),
(423, 'HAJRAH', '-', '-', 'Golongan', '-', '27', 'F', '1685003221.png', '2023-05-25 00:27:01', '2023-05-25 00:27:01', 4),
(424, 'FERAWATI, A.Md.Kom', '-', '-', 'Golongan', '-', '27', 'F', '1685003288.png', '2023-05-25 00:28:08', '2023-05-25 00:28:08', 4),
(425, 'NOVIANTI, S.Pd', '-', '-', 'Golongan', '-', '27', 'F', '1685003353.png', '2023-05-25 00:29:13', '2023-05-25 00:29:13', 4),
(426, 'MIRANTHI OLIVIA TOMBI, S.M', '-', '-', 'Golongan', '-', '27', 'F', '1685003419.png', '2023-05-25 00:30:19', '2023-05-25 00:30:19', 4),
(427, 'ANDI FIRDA WAHYUNI. A.R', '-', '-', 'Golongan', '-', '27', 'F', '1685003478.png', '2023-05-25 00:31:18', '2023-05-25 00:31:18', 4),
(428, 'TRI RAMADANI', '-', '-', 'Golongan', '-', '27', 'F', '1685003527.png', '2023-05-25 00:32:07', '2023-05-25 00:32:07', 4),
(429, 'NURFADILAH DARWIS, S.Ip', '-', '-', 'Golongan', '-', '27', 'F', '1685003581.png', '2023-05-25 00:33:01', '2023-05-25 00:33:01', 4),
(430, 'SINDY APRILIANTI, SH', '-', '-', 'Golongan', '-', '27', 'F', '1685003627.png', '2023-05-25 00:33:47', '2023-05-25 00:33:47', 4),
(431, 'Muhaimim Indra Mansyur. S.STP', '19930515 201609 1 001', 'Fasilitator Pemerintahan Sub.Bid. Kesejahteraan Rakyat dan Kependudukan Pemerintahan dan Pembangunan Manusia', 'III.b', 'Penata Muda Tk.I', '40', 'E', '1685003629.png', '2023-05-25 00:33:49', '2023-05-25 00:33:49', 6),
(432, 'SAHABUDDIN', '-', '-', 'Golongan', '-', '27', 'F', '1685003674.png', '2023-05-25 00:34:34', '2023-05-25 00:34:34', 4),
(433, 'MASHUR JUHARI', '-', '-', 'Golongan', '-', '27', 'F', '1685003716.png', '2023-05-25 00:35:16', '2023-05-25 00:35:16', 4),
(434, 'INDRA MZ', '-', '-', 'Golongan', '-', '27', 'F', '1685003775.png', '2023-05-25 00:36:15', '2023-05-25 00:36:15', 4),
(435, 'M. Junaid A, S.STP', '19940128 201507 1 004', 'Penelaah Teknis Kebijakan Sub. Bag. Program dan Pelaporan Sekretariat', 'III.b', 'Penata Muda Tk.I', '40', 'E', '1685003777.png', '2023-05-25 00:36:17', '2023-05-25 00:36:17', 6),
(436, 'AHADAI', '-', '-', 'Golongan', '-', '27', 'F', '1685003823.png', '2023-05-25 00:37:03', '2023-05-25 00:37:03', 4),
(437, 'IRWAN HIDAYAT, SE., M.Ak', '-', '-', 'Golongan', '-', '27', 'F', '1685003872.png', '2023-05-25 00:37:52', '2023-05-25 00:37:52', 4),
(438, 'NURHIDAYA', '-', '-', 'Golongan', '-', '27', 'F', '1685003914.png', '2023-05-25 00:38:34', '2023-05-25 00:38:34', 4),
(439, 'HAJRAH', '-', '-', 'Golongan', '-', '27', 'F', '1685003951.png', '2023-05-25 00:39:11', '2023-05-25 00:39:11', 4),
(440, 'IIN INDRAWATI, S.Pd', '-', '-', 'Golongan', '-', '27', 'F', '1685003997.png', '2023-05-25 00:39:57', '2023-05-25 00:39:57', 4),
(441, 'HERSANTO', '-', '-', 'Golongan', '-', '27', 'F', '1685004036.png', '2023-05-25 00:40:36', '2023-05-25 00:40:36', 4),
(442, 'MUH. SAUQI, SE', '-', '-', 'Golongan', '-', '27', 'F', '1685004081.png', '2023-05-25 00:41:21', '2023-05-25 00:41:21', 4),
(443, 'Zulfahmi Lutfi A. Lopa, S.STP.,M.A.P', '19930919 201609 1 001', 'Penelaah Teknis Kebijakan Perencanaan Pengendalian dan Evaluasi Pembangunan Daerah', 'III.b', 'Penata Muda Tk.I', '40', 'E', '1685004115.png', '2023-05-25 00:41:55', '2023-05-25 00:41:55', 6),
(444, 'ILMAYANTI SAFITRI', '-', '-', 'Golongan', '-', '27', 'F', '1685004143.png', '2023-05-25 00:42:23', '2023-05-25 00:42:23', 4),
(445, 'ZULFI HIKMAYANTI, S.AP., M.A.P', '-', '-', 'Golongan', '-', '27', 'F', '1685004190.png', '2023-05-25 00:43:10', '2023-05-25 00:43:10', 4),
(446, 'NURFITRIANI', '-', '-', 'Golongan', '-', '27', 'F', '1685004232.png', '2023-05-25 00:43:52', '2023-05-25 00:43:52', 4),
(447, 'ALAN BUDI, SP', '-', '-', 'Golongan', '-', '27', 'F', '1685004278.png', '2023-05-25 00:44:38', '2023-05-25 00:44:38', 4),
(448, 'ASRIADI ALIMUDDIN', '-', '-', 'Golongan', '-', '27', 'F', '1685004323.png', '2023-05-25 00:45:23', '2023-05-25 00:45:23', 4),
(449, 'NOVI MARSELLA', '-', '-', 'Golongan', '-', '27', 'F', '1685004361.png', '2023-05-25 00:46:01', '2023-05-25 00:46:01', 4),
(450, 'Suci Yanti, A. Md', '19840904 201101 2 023', 'Pengadministrasi Perkantoran Perekonomian dan Sumber Daya Alam', 'III.b', 'Penata Muda Tk.I', '40', 'E', '1685004370.png', '2023-05-25 00:46:10', '2023-05-25 00:46:10', 6),
(451, 'REZA FAJRIANTI', '-', '-', 'Golongan', '-', '27', 'F', '1685004395.png', '2023-05-25 00:46:35', '2023-05-25 00:46:35', 4),
(452, 'ISNA, SE', '-', '-', 'Golongan', '-', '27', 'F', '1685004430.png', '2023-05-25 00:47:10', '2023-05-25 00:47:10', 4),
(453, 'MISNAWATI', '-', '-', 'Golongan', '-', '27', 'F', '1685004465.png', '2023-05-25 00:47:45', '2023-05-25 00:47:45', 4),
(454, 'ULFA GITA CAHYANI, S.P', '-', '-', 'Golongan', '-', '27', 'F', '1685004502.png', '2023-05-25 00:48:22', '2023-05-25 00:48:22', 4),
(455, 'JIRANA ARFAH, A.Ma', '-', '-', 'Golongan', '-', '27', 'F', '1685004555.png', '2023-05-25 00:49:15', '2023-05-25 00:49:15', 4),
(456, 'I Ketut Wibawa Bagianadi, S.T', '19960707 202012 1 2 023', 'Perencana Ahli Pertama Infrastruktur Kewilayahan', 'III.a', 'Penata Muda', '40', 'E', '1685004743.png', '2023-05-25 00:52:23', '2023-05-25 00:52:23', 6);

-- --------------------------------------------------------

--
-- Struktur dari tabel `program_kerja`
--

CREATE TABLE `program_kerja` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `kode_kegiatan` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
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
(3, '3.32.01.1.01.07 / 5.1.02.04.01.0003', 'Evaluasi Kinerja Perangkat Daerah', 'Dinas Dalam Daerah', '298862980', '0', '27', 4, '2023-05-22 19:02:15', '2023-05-22 19:02:15'),
(4, '1.32.01.01.05 / 5.1.02.02.09.0004', 'Pengawasan Ketenagakerjaan', 'Dinas Dalam Daerah', '95560000', '0', '9', 2, '2023-05-22 19:06:35', '2023-05-22 19:06:35'),
(6, '5.04.0.00.0.00.32.0000.5.04.01.1.06.09/5.1.02.04.01.0003', 'Penyelenggaraan rapat koordinasi dan konsultasi SKPD', 'Dinas Dalam Daerah', '98179350', '0', '44', 7, '2023-05-23 19:10:13', '2023-05-23 19:10:13'),
(7, '5.04.0.00.0.00.32.0000.5.04.01.1.06.09/5.1.02.04.01.0001', 'Penyelenggaraan rapat koordinasi dan konsultasi SKPD', 'Dinas Luar Daerah', '122674000', '0', '44', 7, '2023-05-23 19:11:22', '2023-05-23 19:11:22'),
(8, '5.01.0.00.0.00.29.0000.5.01.01.1.01.01/5.1.02.04.01.0001', 'Penyusunan Dokumen Perencanaan Perangkat Daerah', 'Dinas Luar Daerah', '9858332', '0', '40', 6, '2023-05-23 22:49:22', '2023-05-23 22:49:22'),
(9, '5.01.0.00.0.00.29.0000.5.01.01.1.01.01/5.1.02.04.01.0003', 'Penyusunan Dokumen Perencanaan Perangkat Daerah', 'Dinas Dalam Daerah', '21902015', '0', '40', 6, '2023-05-23 22:50:36', '2023-05-23 22:50:36'),
(10, '5.01.0.00.0.00.29.0000.5.01.01.1.01.02/5.1.02.04.01.0003', 'Penyelenggaraan Rapat Koordinasi dan Konsultasi SKPD', 'Dinas Dalam Daerah', '987590000', '0', '40', 6, '2023-05-23 23:35:38', '2023-05-23 23:35:38'),
(11, '1.05.01.1.06.09', 'tes', 'Dinas Dalam Daerah', '10000000', '0', '27', 4, '2023-05-24 00:45:45', '2023-05-24 00:45:45'),
(12, '5.01.0.00.0.00.29.0000.5.5.01.03.1.02.01/5.1.02.04.01.0001', 'Koordinasi Penyusunan Dokumen Perencanaan Pembangunan Daerah Bidang Perekonomian (RPJPD, RPJMD, RKPD)', 'Dinas Luar Daerah', '86926000', '0', '40', 6, '2023-05-24 06:43:53', '2023-05-24 06:59:21'),
(13, '5.01.0.00.0.00.29.0000.5.5.01.03.1.02.01/5.1.02.04.01.0003', 'Koordinasi Penyusunan Dokumen Perencanaan Pembangunan Daerah Bidang Perekonomian (RPJPD, RPJMD, RKPD)', 'Dinas Dalam Daerah', '41204020', '0', '40', 6, '2023-05-24 06:55:54', '2023-05-24 07:00:21'),
(14, '5.01.0.00.0.00.29.0000.5.5.01.03.1.02.03/5.1.02.04.01.0003', 'Pelaksanaan Monitoring dan Evaluasi Penyusunan Dokumen Perencanaan Pembangunan Perangkat Daerah Bidang Perekonomian', 'Dinas Dalam Daerah', '37276680', '0', '40', 6, '2023-05-24 06:58:30', '2023-05-24 07:01:04'),
(15, '5.01.0.00.0.00.29.0000.5.5.01.03.1.02.04/5.1.02.04.01.0003', 'Koordinasi Pelaksanaan Sinergitas dan Harmonisasi Perencanaan Pembangunan Daerah Bidang Perekonomian', 'Dinas Dalam Daerah', '44228500', '0', '40', 6, '2023-05-24 07:04:22', '2023-05-24 07:04:22'),
(16, '5.01.0.00.0.00.29.0000.5.5.01.03.1.02.05/5.1.02.04.01.0001', 'Koordinasi Penyusunan Dokumen Perencanaan Pembangunan Daerah Bidang SDA (RPJPD, RPJMD, RKPD)', 'Dinas Luar Daerah', '18459720', '0', '40', 6, '2023-05-24 07:06:47', '2023-05-24 07:06:47'),
(17, '5.01.0.00.0.00.29.0000.5.5.01.03.1.02.05/5.1.02.04.01.0003', 'Koordinasi Penyusunan Dokumen Perencanaan Pembangunan Daerah Bidang SDA (RPJPD, RPJMD, RKPD)', 'Dinas Dalam Daerah', '44228500', '0', '40', 6, '2023-05-24 07:08:07', '2023-05-24 07:08:07'),
(18, '5.01.0.00.0.00.29.0000.5.5.01.03.1.02.07/5.1.02.04.01.0003', 'Pelaksanaan Monitoring dan Evaluasi Penyusunan Dokumen Perencanaan Pembangunan Perangkat Daerah Bidang SDA', 'Dinas Dalam Daerah', '47276500', '0', '40', 6, '2023-05-24 07:10:04', '2023-05-24 07:10:04'),
(19, '5.01.0.00.0.00.29.0000.5.5.01.03.1.02.08/5.1.02.04.01.0001', 'Koordinasi Pelaksanaan Sinergitas dan Harmonisasi Perencanaan Pembangunan Daerah Bidang SDA', 'Dinas Luar Daerah', '15175280', '0', '40', 6, '2023-05-24 07:13:26', '2023-05-24 07:13:26'),
(20, '5.01.0.00.0.00.29.0000.5.5.01.03.1.02.08/5.1.02.04.01.0003', 'Koordinasi Pelaksanaan Sinergitas dan Harmonisasi Perencanaan Pembangunan Daerah Bidang SDA', 'Dinas Dalam Daerah', '33724500', '0', '40', 6, '2023-05-24 07:14:15', '2023-05-24 07:14:15'),
(21, '5.02.0.00.0.00.30.0000.5.02.01.1.01.01/5.1.02.04.01.0001', 'Penyusunan Dokumen Perencanaan Perangkat Daerah', 'Dinas Luar Daerah', '56192000', '0', '42', 5, '2023-05-24 17:27:19', '2023-05-24 17:27:19'),
(22, '5.02.0.00.0.00.30.0000.5.02.01.1.01.01/5.1.02.04.01.0003', 'Penyusunan Dokumen Perencanaan Perangkat Daerah', 'Dinas Dalam Daerah', '34346000', '0', '42', 5, '2023-05-24 17:28:33', '2023-05-24 17:28:33'),
(23, '5.02.0.00.0.00.30.0000.5.02.01.1.01.02/5.1.02.04.01.0001', 'Koordinasi dan Penyusunan Dokumen RKA- SKPD', 'Dinas Luar Daerah', '16598000', '0', '42', 5, '2023-05-24 17:29:41', '2023-05-24 17:29:41'),
(24, '5.02.0.00.0.00.30.0000.5.02.01.1.01.07/5.1.02.04.01.0001', 'Evaluasi Kinerja Perangkat Daerah', 'Dinas Luar Daerah', '36928000', '0', '42', 5, '2023-05-24 17:31:43', '2023-05-24 17:31:43'),
(25, '5.02.0.00.0.00.30.0000.5.02.01.1.01.07/5.1.02.04.01.0003', 'Evaluasi Kinerja Perangkat Daerah', 'Dinas Dalam Daerah', '54665000', '0', '42', 5, '2023-05-24 17:32:24', '2023-05-24 17:32:24');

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
(5, 'Badan Pengelolaan Keuangan dan Pendapatan Daerah', 'Jl. Abdul Malik Pattana Endeng Komp. Perkantoran Gubernur Sulbar Mamuju 91511', 'bpkpd@sulbarprov.go.id', 'https://bpkpd.sulbarprov.go.id', 'Nurhayati, SE., MM', '19861110 201001 2 051', 'BPKPD'),
(6, 'Badan Perencanaan Pembangunan Daerah', 'Jl. Abdul Malik Pattana Endeng Komp. Perkantoran Gubernur Sulbar Mamuju 91511', 'bappeda@sulbarprov.go.id', 'https://bappeda.sulbarprov.go.id', 'Azwar Asmar, SE', '19810130 200604 1 005', 'BAPPEDA'),
(7, 'Badan Pengembangan Sumber Daya Manusia', 'Jl. Abdul Malik Pattana Endeng Komp. Perkantoran Gubernur Sulbar Mamuju 91511', 'bpsdm@sulbarprov.go.id', 'https://bpsdm.sulbarprov.go.id', 'Kornelius Pallunan, SE., MM', '19770601 200604 1 030', 'BPSDM');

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
  `tgl_checkin` date DEFAULT NULL,
  `tgl_checkout` date DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `telp_hotel` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `alamat_hotel` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `dokumen_pendukung` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `jumlah_total` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `id_user` int(11) NOT NULL,
  `id_skpd` int(11) NOT NULL,
  `nama_kegiatan` varchar(225) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data untuk tabel `spj_staff`
--

INSERT INTO `spj_staff` (`id`, `tanggal`, `no_sppd`, `nama_lengkap`, `nip`, `jabatan`, `pangkat`, `golongan`, `unit`, `tingkat_biaya`, `tanggal_berangkat`, `tanggal_kembali`, `selama`, `tinggal_to_bandara_terminal`, `bandara_terminal_to_tujuan`, `tujuan_bandara_terminal`, `bandara_terminal_tinggal`, `biaya_hotel`, `belanja_bbm`, `transport_pp`, `medical_checkup`, `total_riil`, `uang_harian`, `biaya_transportasi_darat`, `biaya_tiket_pesawat`, `biaya_bahan_bakar`, `biaya_penginapan`, `biaya_representase`, `daftar_pernyataan`, `total_perjalanan_dinas`, `kode_kegiatan`, `nilai_kegiatan`, `sisa_nilai_kegiatan`, `kode_rekening`, `keperluan`, `daerah_tujuan`, `instansi_tujuan`, `keberangkatan_nama_pesawat_ka_bus_kapal_lainnya`, `keberangkatan_kode_booking`, `keberangkatan_nomor_tiket`, `keberangkatan_nomor_seat`, `keberangkatan_nomor_flight`, `kedatangan_nama_pesawat_ka_bus_kapal_lainnya`, `kedatangan_kode_booking`, `kedatangan_nomor_tiket`, `kedatangan_nomor_seat`, `kedatangan_nomor_flight`, `nama_hotel`, `nomor_kamar`, `tgl_checkin`, `tgl_checkout`, `email`, `telp_hotel`, `alamat_hotel`, `dokumen_pendukung`, `jumlah_total`, `created_at`, `updated_at`, `id_user`, `id_skpd`, `nama_kegiatan`) VALUES
(1, '2023-05-22', '0002 /SPPD/DISKOMINFO-V/2023', 'Mustari Mula, S.SOS, M.A.P', '19680424 198810 1 001', 'Kepala Dinas', 'Pembina Utama Muda', 'IV.c', 'DINAS KOMUNIKASI, INFORMATIKA, PERSANDIAN DAN STATISTIK', 'B', '2023-05-22', '2023-05-25', '4', '0', '0', '0', '0', '900000', '0', '0', '0', '900000', '1720000', '0', '0', '1000000', '3000000', '600000', '900000', '6320000', '2.16.01.1.01.01 / 5.1.02.04.01.0001', '19864000', '11744000', '0', 'Melakukan Koordinasi Terkait TTE di Makassar pada tanggal 23 s/d 24 Mei 2023', 'Makassar', 'DISKOMINFO SULSEL', '-', '-', '-', '-', '-', '-', '-', '-', '-', '-', 'MALEO', '222', '2023-05-23', '2023-05-25', 'maleo@gmail.com', '04113898392', 'Makassar', '1684739316Book1.pdf', '7220000', '2023-05-21 23:08:36', '2023-05-21 23:08:36', 53, 1, NULL),
(2, '2023-05-23', '0002 /SPPD/TRANS-V/2023', 'H. IBRAHIM, S.Pd, M.Si', '19700501 199107 1 002', 'Kepala Dinas', 'Pembina Utama Madya', 'IV.d', 'Dinas Transmigrasi', 'B', '2023-05-23', '2023-05-25', '3', '0', '0', '0', '0', '600000', '0', '0', '0', '600000', '1290000', '1000000', '0', '0', '0', '450000', '600000', '2740000', '3.32.01.1.01.07 / 5.1.02.04.01.0003', '329648980', '325708980', '0', 'Mengikuti Rapat Sinkronisasi ...... di Makassar pada tanggal 24 Mei 2023', 'Makassar', 'Transmigrasi Kota Makassar', '-', '-', '-', '-', '-', '-', '-', '-', '-', '-', 'MALEO', '203', '2023-05-24', '2023-05-25', 'maleo@gmail.com', '04113898392', 'Makassar', '1684812677Book1.pdf', '3340000', '2023-05-22 19:31:17', '2023-05-22 19:31:17', 60, 4, NULL),
(3, '2023-05-23', '234.1 /SPPD/DISNAKER-V/2023', 'Idhan Haliq, S.E.', '19820802 201410 1 002', 'Plt. Kepala Sub Bagian Umum dan Kepegawaian', 'Penata Muda Tk.I', 'III.b', 'Dinas Tenaga Kerja', 'D', '2023-05-22', '2023-05-24', '3', '0', '0', '0', '0', '240000', '0', '0', '0', '240000', '1230000', '270000', '0', '0', '240000', '0', '240000', '1740000', '1.32.01.01.05 / 5.1.02.02.09.0004', '100000000', '97780000', '0', 'Melakukan Koordinasi Terkait TTE di Makassar pada tanggal 23 s/d 24 Mei 2023', 'Makassar', 'Dinas Transmigrasi Kota Makassar', '-', '-', '-', '-', '-', '-', '-', '-', '-', '-', '-', '-', '2023-05-23', '2023-05-25', '-', '-', '-', '1684813219SDM NAKER.pdf', '1980000', '2023-05-22 19:40:19', '2023-05-22 19:40:19', 54, 2, NULL),
(4, '2023-05-23', '234.1 /SPPD/DISNAKER-V/2023', 'Idhan Haliq, S.E.', '19820802 201410 1 002', 'Plt. Kepala Sub Bagian Umum dan Kepegawaian', 'Penata Muda Tk.I', 'III.b', 'Dinas Tenaga Kerja', 'D', '2023-05-22', '2023-05-24', '3', '0', '0', '0', '0', '14000', '0', '0', '0', '14000', '1230000', '270000', '0', '0', '240000', '0', '240000', '1980000', '1.32.01.01.05 / 5.1.02.02.09.0004', '95560000', '93566000', '0', 'Melakukan Koordinasi Terkait TTE di Makassar pada tanggal 23 s/d 24 Mei 2023', 'Makassar', 'Dinas Transmigrasi Kota Makassar', '-', '-', '-', '-', '-', '-', '-', '-', '-', '-', '-', '-', '2023-05-24', '2023-05-25', '-', '-', '-', '16848243881313.jpg', '1994000', '2023-05-22 19:42:52', '2023-05-22 22:46:28', 55, 2, NULL),
(6, '2023-05-24', '094/123 -SPPD.V/2023', 'Sugeng Irianto, S.Pd.,M.A.P', '19710327 199702 1 003', 'Sekretaris badan', 'Pembina Utama Madya', 'IV.d', 'Badan Pengembangan Sumber Daya Manusia', 'C', '2023-05-09', '2023-05-11', '3', '0', '0', '0', '0', '360000', '0', '0', '0', '360000', '1230000', '500000', '0', '0', '0', '0', '360000', '1730000', '5.04.0.00.0.00.32.0000.5.04.01.1.06.09/5.1.02.04.01.0003', '100629350', '98179350', '0', 'Konsultasi/koordinasi pelaksanaan diklat teknis ke BKPP Mamasa', 'Mamasa', 'BKPP Mamasa', '-', '-', '-', '-', '-', '-', '-', '-', '-', '-', '-', '-', '2023-05-09', '2023-05-11', '-', '-', '-', '1684900110Salinan UU Nomor 1 Tahun 2022 tentang HKPD (1).pdf', '2090000', '2023-05-23 19:48:30', '2023-05-23 19:48:30', 67, 7, 'Penyelenggaraan rapat koordinasi dan konsultasi SKPD'),
(7, '2023-05-24', '003.07.06/54 /SPPD/2023', 'Dr. Junda Maulana, M.Si', '19710608 199101 1 001', 'Kepala Badan Perencanaan Pembangunan Daerah', 'Pembina Utama Madya', 'IV.d', 'Badan Perencanaan Pembangunan Daerah', 'B', '2023-05-25', '2023-05-27', '3', '165000', '300000', '300000', '165000', '0', NULL, NULL, NULL, '0', '1590000', '0', '3000000', '0', '1700000', '450000', '0', '7670000', '5.01.0.00.0.00.29.0000.5.01.01.1.01.01/5.1.02.04.01.0001', '16598332', '9858332', '0', 'Melakukan ................', 'Jakarta', 'BAPPENAS', 'Garuda', 'SPF039388', '1012983', '17C', 'GA0720', 'Citylink', '98390180934', '894394', '18S', 'CT438', 'SULTAN HOTEL', '120', '2023-05-25', '2023-05-27', 'sultan@gmail.com', '0213898392', 'Jakarta', '1684975665download.png', '7670000', '2023-05-23 23:17:30', '2023-05-24 16:47:45', 65, 6, 'Penyusunan Dokumen Perencanaan Perangkat Daerah'),
(8, '2023-05-24', '003.07.06/53 /SPPD/2023', 'Muh. Darwis Damir, SE., MM', '19760215 200604 1 023', 'Sekretaris Badan', 'Pembina Tk.I', 'IV.b', 'Badan Perencanaan Pembangunan Daerah', 'C', '2023-03-02', '2023-03-06', '5', '0', '0', '0', '0', '720000', '0', '0', '0', '720000', '2050000', '270000', '0', '0', '0', '0', '720000', '2320000', '5.01.0.00.0.00.29.0000.5.01.01.1.01.01/5.1.02.04.01.0003', '25662015', '21902015', '0', 'Melaksankan Kegiatan Rapat ......', 'Pasangkayu', 'BAPPEDA Kab. Pasangkayu', '-', '-', '-', '-', '-', '-', '-', '-', '-', '-', '-', '-', '2023-05-24', '2023-05-24', '-', '-', '-', '1684913286Book1.pdf', '3040000', '2023-05-23 23:28:06', '2023-05-23 23:28:06', 65, 6, 'Penyusunan Dokumen Perencanaan Perangkat Daerah'),
(9, '2023-05-24', '003.07.06/53.1 /SPPD/2023', 'Hasanuddin, SE., M.Si', '19690627 200112 1 004', 'Kabid. Perencanaan Pengendalian dan Evaluasi Pembangunan', 'Pembina Tk.I', 'IV.b', 'Badan Perencanaan Pembangunan Daerah', 'C', '2023-03-02', '2023-03-06', '5', '0', '0', '0', '0', '0', '0', '0', '0', '0', '2050000', '270000', '0', '0', '90000', '0', '0', '2410000', '5.01.0.00.0.00.29.0000.5.01.01.1.01.02/5.1.02.04.01.0003', '990000000', '987590000', '0', 'Melaksankan Kegiatan Rapat ......', 'Pasangkayu', 'BAPPEDA Kab. Pasangkayu', '-', '-', '-', '-', '-', '-', '-', '-', '-', '-', 'Multazam', '143', '2023-05-25', '2023-05-26', '-', '02323898392', 'Pasangkayu', '1684914353Book1.pdf', '2410000', '2023-05-23 23:45:53', '2023-05-23 23:45:53', 65, 6, 'Penyelenggaraan Rapat Koordinasi dan Konsultasi SKPD'),
(10, '2023-05-24', '0002.1 /SPPD/TRANS-V/2023', 'Jumardin, A.Md.Pi, SE', '198201272014031001', 'Bendahara Pengeluaran', 'Penata Muda Tingkat I', 'III.b', 'Dinas Transmigrasi', 'D', '2023-05-23', '2023-05-25', '3', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '0', '3.32.01.1.01.07 / 5.1.02.04.01.0003', '325708980', '325708980', '0', 'Mengikuti Rapat Sinkronisasi ...... di Makassar pada tanggal 24 Mei 2023', 'Makassar', '-', '-', '-', '-', '--', '-', '--', '-', '-', '-', '-', '-', '-', '0000-00-00', '0000-00-00', '-', '-', '-', '1684919822Book1.pdf', '0', '2023-05-24 01:17:02', '2023-05-24 01:17:02', 60, 4, 'Evaluasi Kinerja Perangkat Daerah'),
(11, '2023-05-24', '0003 /SPPD/TRANS-V/2023', 'H. Ibrahim, S.Pd, M.Si', '19700501 199107 1 002', 'Kepala Dinas', 'Pembina Utama Madya', 'IV.d', 'Dinas Transmigrasi', 'B', '2023-05-24', '2023-05-26', '3', '50000', '123000', '123000', '50000', '0', NULL, NULL, NULL, '0', '1080000', '0', '3000000', '0', '4000000', '450000', '0', '8876000', '3.32.01.1.01.07 / 5.1.02.04.01.0003', '325708980', '316832980', '0', '-', 'Makassar', '-', 'Garuda', 'SPF039388', '1012983', '17C', 'GA0720', 'Citylink', '98390180934', '894394', '18S', 'CT438', 'SULTAN HOTEL', '222', '2023-05-24', '2023-05-26', 'sultan@gmail.com', '0213898392', 'Jl. H. Abd. Malik Pattana Endeng', '1684938338Book1.pdf', '8876000', '2023-05-24 06:25:38', '2023-05-24 06:25:38', 60, 4, 'Evaluasi Kinerja Perangkat Daerah'),
(12, '2023-05-24', '0003 /SPPD/TRANS-V/2023', 'H. Ibrahim, S.Pd, M.Si', '19700501 199107 1 002', 'Kepala Dinas', 'Pembina Utama Madya', 'IV.d', 'Dinas Transmigrasi', 'B', '2023-05-24', '2023-05-26', '3', '50000', '50000', '50000', '50000', '210000', NULL, NULL, NULL, '410000', '1080000', '100000', '3000000', '100000', '8840000', '450000', '410000', '13980000', '3.32.01.1.01.07 / 5.1.02.04.01.0003', '298862980', '284472980', '0', '-', 'Makassar', 'BAPPEDA', 'Garuda', 'SPF039388', '1012983', '17C', 'GA0720', 'Citylink', '98390180934', '894394', '18S', 'CT438', 'SULTAN HOTEL', '222', '2023-05-24', '2023-05-26', 'sultan@gmail.com', '02323898392', 'Jl. H. Abd. Malik Pattana Endeng', '1684942111Book1.pdf', '14390000', '2023-05-24 07:05:18', '2023-05-24 07:28:31', 60, 4, 'Evaluasi Kinerja Perangkat Daerah'),
(13, '2023-05-25', '003.07.06/54 /SPPD/2023', 'Dr. Junda Maulana, M.Si', '19710608 199101 1 001', 'Kepala Badan Perencanaan Pembangunan Daerah Provinsi Sulawesi Barat', 'Pembina Utama Madya', 'IV.d', 'Badan Perencanaan Pembangunan Daerah', 'B', '2023-05-25', '2023-05-27', '3', '50000', '50000', '50000', '50000', '2652000', NULL, NULL, NULL, '2652000', '50000', '100000', '3000000', '0', '1800000', '50000', '2652000', '5200000', '5.01.0.00.0.00.29.0000.5.5.01.03.1.02.08/5.1.02.04.01.0003', '44228500', '33724500', '0', 'Melakukan ................', 'Jakarta', 'BAPPEDA PEMPROV. SULBAR-HOTEL RATIH', '-', '-', '-', '-', '-', '-', '-', '-', '-', '-', '-', '-', NULL, NULL, '-', '-', '-', '1684979299Book1.pdf', '7852000', '2023-05-24 17:29:36', '2023-05-24 17:48:19', 65, 6, 'Koordinasi Pelaksanaan Sinergitas dan Harmonisasi Perencanaan Pembangunan Daerah Bidang SDA');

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
(11, '0001/ST/BAPPEDA-V/2023', '2023-05-23', '2023-05-23', '2023-05-27', '4', 'Kendaraan Dinas', 'Mamuju', 'Makassar', '-', '-', '-', 'Anggaran Badan Perencanaan Pembangunan Daerah Tahun Anggaran 2023', '2023-05-23', 10, '2023-05-23 02:47:03', '2023-05-23 02:47:03', 64, 6),
(14, '003.07.06/53/ST/2023', '2023-02-27', '2023-03-02', '2023-03-06', '5', 'Kendaraan Umum', 'Mamuju', 'Pasangkayu', 'Surat Kepala Badan Nomor 003.039948494', '-', 'Melaksankan Kegiatan Rapat ......', 'Anggaran Badan Perencanaan Pembangunan Daerah Tahun Anggaran 2023', '2023-03-02', 10, '2023-05-23 22:55:23', '2023-05-23 22:55:23', 64, 6),
(15, '003.07.06/54/ST/2023', '2023-05-24', '2023-05-25', '2023-05-27', '3', 'Pesawat', 'Mamuju', 'Jakarta', '-', '-', 'Melakukan ................', 'Anggaran Badan Perencanaan Pembangunan Daerah Tahun Anggaran 2023', '2023-05-25', 19, '2023-05-23 23:01:50', '2023-05-23 23:01:50', 64, 6),
(16, '003.07.06/63/ST/2023', '2023-02-27', '2023-03-02', '2023-03-06', '5', 'Kendaraan Umum', 'Mamuju', 'Pasangkayu', '-', '-', 'Mengikuti rapat pelaksanaan Reformasi Birokrasi, Identifikasi dan Penyusunan Manajemen Resiko bertempat di Hotel Multazam', 'Anggaran Badan Perencanaan Pembangunan Daerah Tahun Anggaran 2023', '2023-03-02', 10, '2023-05-24 07:31:25', '2023-05-24 07:31:25', 65, 6);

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
(10, 'Dr. Junda Maulana, M.Si', '19710608 199101 1 001', 'Kepala Badan', 'IV.d', 'Pembina Utama Muda', 'Pengguna Anggaran', 6, '2023-05-23 06:58:20', '2023-05-23 22:39:43'),
(11, 'Dr. Muhammad Idris, M.Si', '19641115 199303 1 001', 'Sekretaris Daerah', 'IV.e', 'Pembina Utama', 'Sekretaris Daerah', 5, '2023-05-23 16:14:07', '2023-05-23 16:14:07'),
(12, 'Drs. Amujib, MM', '19720511 199303 1 010', 'Kepala Badan', 'IV.d', 'Pembina Utama Madya', 'Pengguna Anggaran', 5, '2023-05-23 16:15:07', '2023-05-23 16:15:07'),
(13, 'Dr. H. Muh. Jamil Barambangi, M.Pd', '19631120 199203 1 001', 'Asisten Bidang Administrasi Umum', 'IV.d', 'Pembina Utama Madya', 'Asisten III', 5, '2023-05-23 16:16:08', '2023-05-23 16:16:08'),
(14, 'Fahri Yusuf, S.Ag., M.Si', '19720215 199402 1 001', 'Sekretaris BPKPD', 'IV.b', 'Pembina Tingkat I', 'PPK SKPD', 5, '2023-05-23 16:17:38', '2023-05-23 16:17:38'),
(16, 'Drs.H. Farid Wajdi, M.Pd', '19690610 199503 1 012', 'Kepala badan', 'IV.d', 'Pembina Utama Madya', 'Pengguna Anggaran', 7, '2023-05-23 18:53:34', '2023-05-23 18:53:34'),
(17, 'Dr. Muhammad Idris, M.Si', '19641115 199303 1 001', 'Sekertaris Daerah', 'IV.e', 'Pembina Utama', 'Sekretaris Daerah', 7, '2023-05-23 18:55:33', '2023-05-23 18:55:33'),
(18, 'Sugeng Irianto, S.Pd.,M.A.P', '19710327 199702 1 003', 'Sekretaris badan', 'IV.b', 'Pembina Utama Madya', 'PPK SKPD', 7, '2023-05-23 18:57:46', '2023-05-23 18:58:58'),
(19, 'Muhammad Idris, M.Si', '19641115 199303 1 001', 'Sekretaris Daerah', 'IV.e', 'Pembina Utama', 'Sekretaris Daerah', 6, '2023-05-23 22:40:39', '2023-05-23 22:40:39'),
(20, 'Muh. Darwis Damir, SE., MM', '19760215 200604 1 023', 'Sekretaris Badan', 'IV.b', 'Pembina Tk.I', 'PPK SKPD', 6, '2023-05-23 22:41:14', '2023-05-23 22:41:14');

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
(1, 'ADMIN', 'cobahackbeng', NULL, '$2y$10$x7qQDbx61tn9V5UBMsxxB.2T2Jj/lk7712xvmwaRgrtCQppOHRIgG', 'Pemerintah Provinsi Sulawesi Barat', '-', 'admin.jpg', 'admin', NULL, NULL, '2022-02-05 15:53:55', 0, 0),
(52, 'KOMINFO', 'kominfo1', NULL, '$2y$10$dD8LDZPFkiNvYAKgHJv/0eK8iDxs8ZFgJfc4ylLccD.MH3ZlM/98i', 'Jl. H. Abd. Malik Pattana Endeng, Rangas Baru - Mamuju', '-', 'admin.jpg', 'surat_tugas', NULL, '2023-05-21 22:20:16', '2023-05-23 05:53:25', 16, 1),
(53, 'KOMINFO', 'kominfo2', NULL, '$2y$10$W983UYYI8afY8s88Kgp1ReTJuWJwKg5ArZ4OW1CWXrjj.KkQIUfvy', 'Jl. H. Abd. Malik Pattana Endeng, Rangas Baru - Mamuju', '-', 'admin.jpg', 'kwitansi', NULL, '2023-05-21 22:20:48', '2023-05-23 05:53:54', 16, 1),
(54, 'DISNAKER', 'naker1', NULL, '$2y$10$sLl3KRa7eywX9PZb2E44m.ARDiVAddPUrsIH0xCjajMkFDeWvqjfK', 'Jl. H. Abd. Malik Pattana Endeng, Rangas Baru - Mamuju', '0426 2325282', 'admin.jpg', 'surat_tugas', NULL, '2023-05-22 07:49:32', '2023-05-24 00:41:41', 9, 2),
(55, 'DISNAKER', 'naker2', NULL, '$2y$10$pOmJJ1Ncm9KxZVtuyTxPju/VvOVk0D3Ec3lIXfZeVDgVfpKnIrv7W', 'Jl. H. Abd. Malik Pattana Endeng, Rangas Baru - Mamuju', '0426 2325282', 'admin.jpg', 'kwitansi', NULL, '2023-05-22 07:50:07', '2023-05-23 05:52:56', 9, 2),
(56, 'SATPOL PP & DAMKAR', 'satpol1', NULL, '$2y$10$qC7FfJHZ9ydbURGj7Jpm4uw.4oRtOXaEtxcpGXpoOMTk3k3Wplr4m', 'Jl. Abd. Malik Pattana Endeng - Rangas , Mamuju', '-', 'admin.jpg', 'surat_tugas', NULL, '2023-05-22 17:50:24', '2023-05-23 05:54:26', 7, 3),
(57, 'SATPOL PP & DAMKAR', 'satpol2', NULL, '$2y$10$8vs9mt37qx0.7OeW1mWtxejlZvh29vTQ/2BG2T86OMr0eiewEsAom', 'Jl. Abd. Malik Pattana Endeng - Rangas , Mamuju', '-', 'admin.jpg', 'kwitansi', NULL, '2023-05-22 17:52:07', '2023-05-23 05:54:49', 7, 3),
(58, 'TRANSMIGRASI', 'trans1', NULL, '$2y$10$0r12ERm9WVtWtfhaWipHWOAg9GWbwKIg31uIvlSZUL6pIccIcJqQ2', 'Jl. H. Abd. Malik Pattana Endeng, Rangas Baru - Mamuju', '-', 'admin.jpg', 'surat_tugas', NULL, '2023-05-22 18:42:22', '2023-05-23 05:55:26', 27, 4),
(60, 'TRANSMIGRASI', 'trans2', NULL, '$2y$10$yBbSpQtgJ/GmGcMNBy4uVe1U6e1LRHQDKxa.z1QL90FqGp9Yv7ZLC', 'Jl. H. Abd. Malik Pattana Endeng, Rangas Baru - Mamuju', '-', 'admin.jpg', 'kwitansi', NULL, '2023-05-22 18:42:48', '2023-05-23 05:55:49', 27, 4),
(61, 'Develop', 'develop', NULL, '$2y$10$ZN6QG84K234VgkJSB2EWYOWiPZKDKaiCPB.rgcv/Id1p6Klxo6g9S', 'Jl. H. Abd. Malik Pattana Endeng, Rangas Baru - Mamuju', '-', 'admin.jpg', 'admin', NULL, '2023-05-23 06:10:08', '2023-05-23 06:10:08', 0, 0),
(62, 'BPKPD', 'bpkpd1', NULL, '$2y$10$WXOXey3/OaFrzsR2vWuqfey1fYIIC6Rm.KY/X5qnms/s6BNBRFwxG', 'Jl. H. Abd. Malik Pattana Endeng, Rangas Baru - Mamuju', '-', 'admin.jpg', 'surat_tugas', NULL, '2023-05-23 06:34:27', '2023-05-23 06:34:27', 42, 5),
(63, 'BPKPD', 'bpkpd2', NULL, '$2y$10$Vb0eZd5wL/Qm5Pl54pMaxO44IMiqTe2397ImZ5i2Qp2B558bcbdtS', 'Jl. H. Abd. Malik Pattana Endeng, Rangas Baru - Mamuju', '-', 'admin.jpg', 'kwitansi', NULL, '2023-05-23 06:35:11', '2023-05-23 06:35:11', 42, 5),
(64, 'BAPPEDA', 'bappeda1', NULL, '$2y$10$9dmLBjhcWrm.K/D9LUlNIOAu4qpX0fAtgj6PvjiEGRneZp1ElRaY6', 'Jl. H. Abd. Malik Pattana Endeng, Rangas Baru - Mamuju', '-', 'admin.jpg', 'surat_tugas', NULL, '2023-05-23 06:50:36', '2023-05-23 06:50:36', 40, 6),
(65, 'BAPPEDA', 'bappeda2', NULL, '$2y$10$Y8SsTu29Wa/zNgOGbwa4DO0sLV0LrVC8hCF/87FbjZ4VZHihmG67G', 'Jl. H. Abd. Malik Pattana Endeng, Rangas Baru - Mamuju', '-', 'admin.jpg', 'kwitansi', NULL, '2023-05-23 06:51:25', '2023-05-23 06:51:25', 40, 6),
(66, 'BPSDM', 'bpsdm1', NULL, '$2y$10$Rswf3RboLLrOUgyv3FlPlej/7LMH7ki4KDAHkvwNLC2BmsyqGS5a6', 'Jl. H. Abd. Malik Pattana Endeng, Rangas Baru - Mamuju', '-', 'admin.jpg', 'surat_tugas', NULL, '2023-05-23 16:18:02', '2023-05-23 16:18:02', 44, 7),
(67, 'BPSDM', 'bpsdm2', NULL, '$2y$10$v84pXk0T0Yg2qNJM/HnrEu3ihUmxHxY9qPOSS.z5.ssiuhR3pNpVS', 'Jl. H. Abd. Malik Pattana Endeng, Rangas Baru - Mamuju', '-', 'admin.jpg', 'kwitansi', NULL, '2023-05-23 16:18:36', '2023-05-23 16:18:36', 44, 7);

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT untuk tabel `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `kepala_dinas`
--
ALTER TABLE `kepala_dinas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT untuk tabel `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT untuk tabel `pegawai`
--
ALTER TABLE `pegawai`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=457;

--
-- AUTO_INCREMENT untuk tabel `program_kerja`
--
ALTER TABLE `program_kerja`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT untuk tabel `program_kerja_kepala`
--
ALTER TABLE `program_kerja_kepala`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `skpd`
--
ALTER TABLE `skpd`
  MODIFY `id_skpd` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT untuk tabel `spj_kepala`
--
ALTER TABLE `spj_kepala`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `spj_staff`
--
ALTER TABLE `spj_staff`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT untuk tabel `surat_tugas`
--
ALTER TABLE `surat_tugas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT untuk tabel `surat_tugas_kepala`
--
ALTER TABLE `surat_tugas_kepala`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT untuk tabel `tanda_tangan_dokumen`
--
ALTER TABLE `tanda_tangan_dokumen`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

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
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=68;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
