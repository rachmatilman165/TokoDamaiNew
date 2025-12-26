-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 25, 2025 at 03:41 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `toko_damai`
--

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `konsumens`
--

CREATE TABLE `konsumens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama_konsumen` varchar(255) NOT NULL,
  `alamat` text NOT NULL,
  `telepon` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `konsumens`
--

INSERT INTO `konsumens` (`id`, `nama_konsumen`, `alamat`, `telepon`, `created_at`, `updated_at`) VALUES
(1, 'ssacsc', 'scscs', '3567289', '2025-06-14 04:59:16', '2025-06-14 04:59:16');

-- --------------------------------------------------------

--
-- Table structure for table `laporan_pendapatan_lain`
--

CREATE TABLE `laporan_pendapatan_lain` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `kode` varchar(255) NOT NULL,
  `sumber_pendapatan` varchar(255) NOT NULL,
  `harga` decimal(15,2) NOT NULL,
  `keterangan` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `laporan_pengeluaran`
--

CREATE TABLE `laporan_pengeluaran` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `kode` varchar(255) NOT NULL,
  `kategori` varchar(255) NOT NULL,
  `total` decimal(15,2) NOT NULL,
  `keterangan` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `laporan_penjualan`
--

CREATE TABLE `laporan_penjualan` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `transaksi_id` varchar(255) NOT NULL,
  `tanggal` date NOT NULL,
  `konsumen_id` bigint(20) UNSIGNED NOT NULL,
  `produk_id` varchar(255) NOT NULL,
  `produk` varchar(255) NOT NULL,
  `total` decimal(15,2) NOT NULL,
  `keuntungan` decimal(15,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `laporan_penjualan`
--

INSERT INTO `laporan_penjualan` (`id`, `transaksi_id`, `tanggal`, `konsumen_id`, `produk_id`, `produk`, `total`, `keuntungan`, `created_at`, `updated_at`) VALUES
(9, '', '2025-07-16', 0, '42', '', 30.00, 0.00, NULL, NULL),
(10, '', '2025-07-15', 0, '44', '', 20.00, 30.00, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `laporan_penjualan_barang`
--

CREATE TABLE `laporan_penjualan_barang` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `kode` varchar(255) NOT NULL,
  `nama` varchar(255) NOT NULL,
  `jumlah_terjual` int(11) NOT NULL,
  `harga_satuan` decimal(15,2) NOT NULL,
  `total` decimal(15,2) NOT NULL,
  `keuntungan` decimal(15,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `laporan_penjualan_barang`
--

INSERT INTO `laporan_penjualan_barang` (`id`, `kode`, `nama`, `jumlah_terjual`, `harga_satuan`, `total`, `keuntungan`, `created_at`, `updated_at`) VALUES
(1, '3556', 'aaaa', 44, 233.00, 10252.00, 666.00, '2025-06-18 09:23:08', '2025-06-18 09:23:08'),
(2, 'h6788', 'aaaaa', 30, 20000.00, 600000.00, 20.00, '2025-07-02 08:32:22', '2025-07-02 08:32:22');

-- --------------------------------------------------------

--
-- Table structure for table `laporan_stoks`
--

CREATE TABLE `laporan_stoks` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `kode` varchar(255) NOT NULL,
  `nama_produk` varchar(255) NOT NULL,
  `stok_awal` int(11) NOT NULL,
  `barang_masuk` int(11) NOT NULL,
  `barang_keluar` int(11) NOT NULL,
  `stok_akhir` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `laporan_stoks`
--

INSERT INTO `laporan_stoks` (`id`, `kode`, `nama_produk`, `stok_awal`, `barang_masuk`, `barang_keluar`, `stok_akhir`, `created_at`, `updated_at`) VALUES
(2, 'hjvhb5282', 'indomilk', 20, 0, 5, 15, '2025-07-03 06:04:09', '2025-07-03 06:04:09'),
(4, 'hjvhb5282', 'indomilk', 40, 30, 0, 70, '2025-07-03 06:15:59', '2025-07-03 06:15:59'),
(5, 'hjvhb5282', 'indomilk', 70, 0, 25, 45, '2025-07-03 06:19:16', '2025-07-03 06:19:16'),
(6, 'hwg6362', 'beng beng', 79, 1, 0, 80, '2025-07-03 06:51:45', '2025-07-03 06:51:45'),
(8, 'bhu367', 'sprite', 30, 5, 0, 35, '2025-12-25 06:32:52', '2025-12-25 06:32:52'),
(9, 'bhu367', 'sprite', 35, 6, 0, 41, '2025-12-25 06:33:22', '2025-12-25 06:33:22'),
(10, 'bhu367', 'sprite', 30, 10, 0, 40, '2025-12-25 06:36:02', '2025-12-25 06:36:02'),
(11, 'bhu367', 'sprite', 40, 0, 20, 20, '2025-12-25 06:36:36', '2025-12-25 06:36:36');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2024_06_01_000001_create_produk_table', 1),
(5, '2024_06_01_000002_create_suppliers_table', 1),
(6, '2024_06_01_000003_create_konsumens_table', 1),
(7, '2024_06_01_000005_create_laporan_penjualan_table', 1),
(8, '2024_06_01_000006_create_laporan_pengeluaran_table', 1),
(9, '2024_06_01_000007_create_laporan_pendapatan_lain_table', 1),
(10, '2024_06_10_000000_create_laporan_stoks_table', 1),
(11, '2024_06_11_000000_create_laporan_penjualan_barang_table', 1),
(12, '2025_06_13_105846_create_transactions_table', 2),
(13, '2025_06_15_141223_create_personal_access_tokens_table', 3),
(14, '2025_06_16_035831_modify_produk_table', 4),
(15, '2025_06_19_191242_change_harga_type_in_produk', 5),
(16, '2025_06_20_162756_add_column_gambar_to_produk_table', 6),
(17, '2025_06_25_230327_add_url_to_produk_table', 7),
(18, '2025_07_02_175931_create_transaksi_pembelians_table', 8),
(19, '2025_07_03_072909_add_tanggal_to_transactions', 9);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `produk`
--

CREATE TABLE `produk` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `kode_produk` varchar(255) NOT NULL,
  `nama_produk` varchar(255) NOT NULL,
  `harga` int(11) NOT NULL,
  `stok` int(11) NOT NULL,
  `gambar` varchar(255) DEFAULT NULL,
  `supplier_id` bigint(20) UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `url` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `produk`
--

INSERT INTO `produk` (`id`, `kode_produk`, `nama_produk`, `harga`, `stok`, `gambar`, `supplier_id`, `created_at`, `updated_at`, `url`) VALUES
(41, 'hceu8362', 'Coca - Cola', 15000, 34, NULL, 1, '2025-06-25 20:21:03', '2025-07-03 07:21:50', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSGpg1pj_lUWQhwhVWFKGZ_JjAhBUgpxkY9Tg&s'),
(42, 'hwg6362', 'beng beng', 20000, 92, NULL, 2, '2025-06-25 20:21:43', '2025-07-03 07:52:57', 'https://sukli.com/cdn/shop/products/Beng-Beng-Shareit-WaferCaramelCrispyChocolate-10Pack-3.35OZ.jpg?v=1749670039'),
(43, 'hjvhb5282', 'indomilk', 30000, 82, NULL, 3, '2025-06-25 20:22:30', '2025-07-03 07:22:28', 'https://raisa.aeonstore.id/wp-content/uploads/2023/04/1207750.jpg'),
(44, 'bhu367', 'sprite', 15000, 20, NULL, 3, '2025-06-25 21:56:37', '2025-12-25 06:36:36', 'https://digitalcontent.api.tesco.com/v2/media/ghs/0d76d3a0-87f6-40d9-b599-e5e3ca890835/748904f7-f240-487e-9f57-d05cec049a3c_1513652958.jpeg?h=960&w=960'),
(50, 'surr363', 'suryaa', 30000, 30, 'suryaac715l.jpg', 1, '2025-06-25 23:34:56', '2025-06-25 23:34:56', 'https://www.winecartel.id/cdn/shop/files/8d7c4213-ac9f-4a30-b45d-d9c24302c78f.jpg?v=1736495428'),
(53, 'mx75263', 'indomie', 20000, 28, 'indomieA93v8.jpg', 1, '2025-06-29 17:14:24', '2025-09-01 08:05:42', 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTJd9CeIml7AerXO6hGONCpVAR6LXS4YBvM2Q&s');

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('eYlWAazP3KRwefmXoRVa2GlpRt51IM2dKLp6dCv3', 20, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/143.0.0.0 Safari/537.36', 'YTo0OntzOjY6Il90b2tlbiI7czo0MDoiYlJuZ0c3UkE3MXFGR0VPWm1rQ2VZS1pNMEU5S2luQnN0Q2FaMzhLbiI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9kYXNoYm9hcmQiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToyMDt9', 1766673590);

-- --------------------------------------------------------

--
-- Table structure for table `suppliers`
--

CREATE TABLE `suppliers` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama_supplier` varchar(255) NOT NULL,
  `alamat` text NOT NULL,
  `telepon` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `suppliers`
--

INSERT INTO `suppliers` (`id`, `nama_supplier`, `alamat`, `telepon`, `created_at`, `updated_at`) VALUES
(1, 'joko', 'jl.magelang km 7', '085839288761', '2025-06-13 04:08:01', '2025-06-13 04:08:01'),
(2, 'irwan', 'gunungkidul', '081334543421', '2025-06-13 04:11:58', '2025-06-13 04:11:58'),
(3, 'burhan', 'bantul', '08975432455', '2025-06-13 04:24:54', '2025-06-13 04:24:54');

-- --------------------------------------------------------

--
-- Table structure for table `transactions`
--

CREATE TABLE `transactions` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `transaksi_id` varchar(255) NOT NULL,
  `tanggal` date DEFAULT NULL,
  `produk_id` bigint(20) UNSIGNED NOT NULL,
  `jumlah` int(11) NOT NULL,
  `total` decimal(10,2) NOT NULL,
  `sub_total` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `transactions`
--

INSERT INTO `transactions` (`id`, `transaksi_id`, `tanggal`, `produk_id`, `jumlah`, `total`, `sub_total`, `created_at`, `updated_at`) VALUES
(13, 'gd4Hc', NULL, 44, 10, 15000.00, 150000.00, '2025-06-29 17:38:50', '2025-06-29 17:38:50'),
(18, 'zoC52', '2025-07-25', 41, 20, 15000.00, 300000.00, '2025-07-03 05:58:58', '2025-07-03 05:58:58'),
(23, 'C38AW', '2025-12-25', 44, 20, 15000.00, 300000.00, '2025-12-25 06:36:36', '2025-12-25 06:36:36');

-- --------------------------------------------------------

--
-- Table structure for table `transaksi_pembelian`
--

CREATE TABLE `transaksi_pembelian` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `produk_id` varchar(255) NOT NULL,
  `jumlah` int(11) NOT NULL,
  `harga` int(11) NOT NULL,
  `total` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `transaksi_pembelian`
--

INSERT INTO `transaksi_pembelian` (`id`, `produk_id`, `jumlah`, `harga`, `total`, `created_at`, `updated_at`) VALUES
(2, '41', 10, 15000, 150000, '2025-07-02 10:45:20', '2025-07-02 10:45:20'),
(3, '43', 20, 30000, 600000, '2025-07-03 06:12:32', '2025-07-03 06:12:32'),
(4, '43', 30, 30000, 900000, '2025-07-03 06:15:59', '2025-07-03 06:15:59'),
(5, '42', 1, 30000, 30000, '2025-07-03 06:51:45', '2025-07-03 06:51:45'),
(8, '44', 10, 10000, 100000, '2025-12-25 06:36:02', '2025-12-25 06:36:02');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `username` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(1, 'irsyad', 'immanuelijad@gmail.com', NULL, '$2y$12$wZQlP02P.ZtWBW2UAcTrLOxuv.kwXbXdmr3C5s5fAVBR9kqKUnnaO', NULL, '2025-06-13 03:47:53', '2025-06-13 03:47:53'),
(2, 'jogg', 'jogg@gmail.com', NULL, '$2y$12$gXZ3yoOfKESRWZOyb.c.feskR8JIHRQAFhT79nPHw.TO35SlN9toK', NULL, '2025-06-14 02:09:45', '2025-06-14 02:09:45'),
(3, 'akulaku', 'aww@gmail.com', NULL, '$2y$12$.fHp/sbyrRwh0I3B2CJ.6.fOaS6z8LH5PXfzMfVQCfAjvu5jmDpsa', NULL, '2025-08-10 01:43:13', '2025-08-10 01:43:13'),
(4, 'uspass', 'uspass@gmail.com', NULL, '$2y$12$AcxDkJrksUNS8C5C1MHkUOfrVGY/DVmteil5yt01BtFlraz5QA1GC', NULL, '2025-08-10 05:47:26', '2025-08-10 05:47:26'),
(5, 'ulang', 'ulang@gmail.com', NULL, '$2y$12$PS0EFQBAyB3Gec.N6gnFUOi5MErdvGi0rKwFGlX73yAIHtj2Lfkb2', NULL, '2025-08-10 05:50:55', '2025-08-10 05:50:55'),
(6, 'ulanglagi', 'ulanglagi@gmail.com', NULL, '$2y$12$PZ0ymlRKBYSUZOX4c8Vyv.U1FREbyyW06OYf27f0LkEd.NbN4kqxC', NULL, '2025-08-10 05:53:47', '2025-08-10 05:53:47'),
(7, 'dicoba', 'dicoba@gmail.com', NULL, '$2y$12$ISnwYCRIx38HrgsyTNCPv.wLxgjKhRvpbyqKrot1WXe4JuVqMmS2O', NULL, '2025-08-10 05:57:39', '2025-08-10 05:57:39'),
(8, 'cobail', 'cobail@gmail.com', NULL, '$2y$12$T1TjX/714Pc3AvyJ4RTaBOPTvJW4kTw1Ga4wyuoVAR2KEbaC3wCGC', NULL, '2025-08-10 05:59:34', '2025-08-10 05:59:34'),
(9, 'ayoo', 'ayoo@gmail.com', NULL, '$2y$12$LSKsLPJBr0dIxvzw8z3vIedxmLrmDFGXRUmJ0HOVjjNMT2YSHkdCS', NULL, '2025-08-10 06:00:41', '2025-08-10 06:00:41'),
(18, 'tess1234', 'tess@gmail.com', NULL, '5b24e4445d6643d644aa198ad9e0984effbd2bead91059d70c906c873ebff99c', NULL, '2025-08-10 20:22:09', '2025-08-10 20:22:09'),
(19, 'tess123', 'tessa@gmail.com', NULL, '54023319b8afc69596e8dde75689be45e0176e2897482778a15335c97d8a2fe1', NULL, '2025-08-10 20:23:11', '2025-08-10 20:23:11'),
(20, 'coba', 'cobailer@gmail.com', NULL, '6e380e77cdf3002d7dd1b84fd64511ceb675aa6e85f0fa9c93991af3f90ca5f2', 'g8uEiooic6ixRafOdMK8n77si52Vq2DYrkgHxCDihvLLDl4n3QTXeXfFGXOr', '2025-08-31 08:17:57', '2025-08-31 08:17:57'),
(21, 'uyee123', 'uyee@gmail.com', NULL, 'uyee123', NULL, '2025-09-21 08:38:44', '2025-09-21 08:38:44'),
(22, 'metss', 'mets@gmail.com', NULL, 'e87e6518ce3a3c9e913bc3b86dbdf401bd93188a0f76fe1e819734001b2ad4b0', NULL, '2025-09-21 09:54:03', '2025-09-21 09:54:03'),
(23, 'aaaa', 'aaa@gmail.com', NULL, '72db16a30e6c4104011fc3157061ecbfdf86482952969f9fc30a0116f5e72abf', NULL, '2025-09-21 09:57:00', '2025-09-21 09:57:00'),
(24, 'bbbb', 'bbbb@gmail.com', NULL, '1b45d8af50781af16b085b72c436a739566ceb38f9be33648b13872b7fe63178', NULL, '2025-09-21 09:59:12', '2025-09-21 09:59:12'),
(25, 'usernamebaru', 'usernamebaru@gmail.com', NULL, '7b3b7b780fa4131bbe28ed92cd5cea7143902ea8825ab182d94c15c4bcadf847', '2NvT2KtM5BtdmY2rLkYw56JFc2IwdnUCqeQfz2tIGuIMZyS1hcfrySO57Z2M', '2025-09-21 10:02:00', '2025-09-21 10:02:00');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Indexes for table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `konsumens`
--
ALTER TABLE `konsumens`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `laporan_pendapatan_lain`
--
ALTER TABLE `laporan_pendapatan_lain`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `laporan_pengeluaran`
--
ALTER TABLE `laporan_pengeluaran`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `laporan_penjualan`
--
ALTER TABLE `laporan_penjualan`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `laporan_penjualan_barang`
--
ALTER TABLE `laporan_penjualan_barang`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `laporan_stoks`
--
ALTER TABLE `laporan_stoks`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `produk`
--
ALTER TABLE `produk`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `suppliers`
--
ALTER TABLE `suppliers`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `transactions`
--
ALTER TABLE `transactions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `transactions_transaksi_id_unique` (`transaksi_id`);

--
-- Indexes for table `transaksi_pembelian`
--
ALTER TABLE `transaksi_pembelian`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `konsumens`
--
ALTER TABLE `konsumens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `laporan_pendapatan_lain`
--
ALTER TABLE `laporan_pendapatan_lain`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `laporan_pengeluaran`
--
ALTER TABLE `laporan_pengeluaran`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `laporan_penjualan`
--
ALTER TABLE `laporan_penjualan`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `laporan_penjualan_barang`
--
ALTER TABLE `laporan_penjualan_barang`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `laporan_stoks`
--
ALTER TABLE `laporan_stoks`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `produk`
--
ALTER TABLE `produk`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=58;

--
-- AUTO_INCREMENT for table `suppliers`
--
ALTER TABLE `suppliers`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `transactions`
--
ALTER TABLE `transactions`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `transaksi_pembelian`
--
ALTER TABLE `transaksi_pembelian`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
