-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 10, 2026 at 04:24 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `cobalagi`
--

-- --------------------------------------------------------

--
-- Table structure for table `app_settings`
--

CREATE TABLE `app_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `key` varchar(255) NOT NULL,
  `value` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `app_settings`
--

INSERT INTO `app_settings` (`id`, `key`, `value`, `created_at`, `updated_at`) VALUES
(1, 'active_measurement_mode', 'non_target', '2025-08-07 01:52:05', '2026-04-09 10:01:20'),
(2, 'active_target_value', '0', '2025-08-07 01:52:05', '2026-04-09 10:01:20'),
(3, 'active_nama_pengukur', 'pegawai 1', '2025-08-07 01:52:05', '2026-04-09 10:01:20'),
(4, 'active_measurer_user_id', '5', '2025-08-07 01:52:05', '2026-04-09 10:01:20'),
(5, 'active_jenis_kain_id', '3', '2025-08-07 01:52:05', '2026-04-09 07:59:57'),
(6, 'active_job_order', 'ORD-0003', '2025-10-13 06:11:08', '2026-04-09 07:59:57'),
(7, 'active_customer_id', '5', '2026-04-09 08:24:29', '2026-04-09 10:00:06');

-- --------------------------------------------------------

--
-- Table structure for table `bahan_baku`
--

CREATE TABLE `bahan_baku` (
  `bahan_baku_id` bigint(20) UNSIGNED NOT NULL,
  `nama_bahan_baku` enum('Katun 20/2','Katun 20/2 hitam','Katun 20 s','Katun 20 s hitam') NOT NULL,
  `satuan` varchar(10) NOT NULL,
  `stok` decimal(10,2) NOT NULL DEFAULT 0.00,
  `stok_minimum` decimal(10,2) NOT NULL DEFAULT 0.00,
  `total_nilai_stok` decimal(15,2) NOT NULL DEFAULT 0.00,
  `harga_terakhir_masuk` decimal(10,2) DEFAULT NULL,
  `harga_pembelian_satuan` decimal(10,2) DEFAULT NULL,
  `supplier_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `bahan_baku`
--

INSERT INTO `bahan_baku` (`bahan_baku_id`, `nama_bahan_baku`, `satuan`, `stok`, `stok_minimum`, `total_nilai_stok`, `harga_terakhir_masuk`, `harga_pembelian_satuan`, `supplier_id`, `created_at`, `updated_at`) VALUES
(1, 'Katun 20/2', 'kg', 45.00, 50.00, 6270000.00, 33000.00, 33000.00, 2, '2025-09-06 05:40:54', '2026-04-09 04:33:59'),
(2, 'Katun 20/2 hitam', 'kg', 190.00, 50.00, 8930000.00, 47000.00, 47000.00, 3, '2025-10-01 03:48:01', '2026-02-08 08:41:38'),
(3, 'Katun 20 s', 'kg', 190.00, 50.00, 5320000.00, 28000.00, 28000.00, 2, '2026-01-18 07:55:13', '2026-02-08 08:41:18'),
(4, 'Katun 20 s hitam', 'kg', 190.00, 50.00, 7600000.00, 40000.00, 40000.00, 3, '2026-01-18 07:56:00', '2026-02-08 08:41:25');

-- --------------------------------------------------------

--
-- Table structure for table `bahan_bakus`
--

CREATE TABLE `bahan_bakus` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nama_bahan_baku` varchar(20) NOT NULL,
  `stok_kg` decimal(10,2) NOT NULL DEFAULT 0.00,
  `harga_per_kg` decimal(12,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `bahan_bakus`
--

INSERT INTO `bahan_bakus` (`id`, `nama_bahan_baku`, `stok_kg`, `harga_per_kg`, `created_at`, `updated_at`) VALUES
(1, 'Benang Katun 20/2', 1.00, 33000.00, '2025-08-13 00:53:44', '2025-08-18 23:48:22'),
(2, 'Katun 20/2 hitam', 1.00, 47000.00, '2025-08-18 23:48:53', '2025-08-18 23:48:53'),
(3, 'Katun 20 s', 1.00, 28000.00, '2025-08-18 23:49:20', '2025-08-18 23:49:20'),
(4, 'Katun 20 s hitam', 1.00, 40000.00, '2025-08-18 23:49:57', '2025-08-18 23:49:57'),
(6, 'Benang Katun 20/2', 10.00, 33000.00, '2025-09-06 04:01:46', '2025-09-06 04:01:46');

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
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `customers_id` bigint(20) UNSIGNED NOT NULL,
  `nama_customer` varchar(20) NOT NULL,
  `email` varchar(30) DEFAULT NULL,
  `alamat` varchar(50) DEFAULT NULL,
  `telepon` varchar(15) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`customers_id`, `nama_customer`, `email`, `alamat`, `telepon`, `created_at`, `updated_at`) VALUES
(1, 'Sarda', 'Sarda@gmail.com', 'Lebak', '089789678567', '2025-09-14 10:11:48', '2025-09-14 10:11:48'),
(4, 'Jali', 'Jali@gmail.com', 'lebak', '089789678876', '2025-09-20 05:39:23', '2025-09-20 05:39:23'),
(5, 'Arsid', 'arsid@gmail.com', 'Serang', '085678876543', '2026-01-18 07:43:53', '2026-01-18 07:43:53'),
(6, 'Sena', 'sena@gmail.com', 'Serang', '081675432123', '2026-01-18 07:50:20', '2026-01-18 07:50:20');

-- --------------------------------------------------------

--
-- Table structure for table `data_gaji`
--

CREATE TABLE `data_gaji` (
  `data_gaji_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `nama_pengukur_payroll` varchar(20) DEFAULT NULL,
  `gaji_pokok` decimal(10,2) NOT NULL,
  `is_expense_recorded` tinyint(1) NOT NULL DEFAULT 0,
  `komponen_gaji_id` int(10) UNSIGNED NOT NULL,
  `periode_start_date` date DEFAULT NULL,
  `periode_end_date` date DEFAULT NULL,
  `jumlah_meter_non_target` decimal(10,2) DEFAULT NULL,
  `harga_per_meter` decimal(12,2) DEFAULT NULL,
  `estimasi_gaji_pokok` decimal(12,2) DEFAULT NULL,
  `tanggal_gaji` date DEFAULT NULL,
  `periode` varchar(15) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `data_gaji`
--

INSERT INTO `data_gaji` (`data_gaji_id`, `user_id`, `nama_pengukur_payroll`, `gaji_pokok`, `is_expense_recorded`, `komponen_gaji_id`, `periode_start_date`, `periode_end_date`, `jumlah_meter_non_target`, `harga_per_meter`, `estimasi_gaji_pokok`, `tanggal_gaji`, `periode`, `created_at`, `updated_at`) VALUES
(4, 3, 'pegawai 1', 102100.00, 1, 1, '2025-08-04', '2025-08-10', 7.70, 10000.00, NULL, '2025-08-07', NULL, '2025-08-07 02:07:44', '2025-08-14 00:49:51'),
(5, 3, 'pegawai 2', 77000.00, 1, 1, '2025-08-04', '2025-08-10', 7.70, 10000.00, NULL, '2025-08-07', NULL, '2025-08-07 02:07:44', '2025-08-14 00:49:51'),
(6, 3, 'pegawai 2', 625000.00, 1, 1, '2025-08-11', '2025-08-17', 25.00, 25000.00, NULL, '2025-08-14', NULL, '2025-08-14 00:17:50', '2025-08-14 00:49:51'),
(7, 3, 'pegawai 1', 40000.00, 1, 1, '2025-08-18', '2025-08-24', 10.00, 4000.00, NULL, '2025-08-19', NULL, '2025-08-19 02:32:18', '2025-08-19 02:32:41'),
(8, 3, 'pegawai 1', 320000.00, 1, 1, '2025-09-15', '2025-09-21', 80.00, 4000.00, NULL, '2025-09-20', NULL, '2025-09-20 04:12:37', '2025-09-20 04:18:43'),
(9, 6, 'pegawai 2', 166240.00, 1, 1, '2025-12-29', '2026-01-04', 41.56, 4000.00, NULL, '2026-01-04', NULL, '2026-01-03 21:38:14', '2026-01-03 21:38:42'),
(10, 5, 'pegawai 1', 20838.00, 1, 1, '2026-01-12', '2026-01-18', 34.73, 600.00, NULL, '2026-01-18', NULL, '2026-01-18 07:53:18', '2026-01-18 07:53:54'),
(11, 6, 'pegawai 2', 100400.00, 1, 1, '2026-01-12', '2026-01-18', 25.10, 4000.00, NULL, '2026-01-18', NULL, '2026-01-18 07:53:18', '2026-01-18 07:53:54');

-- --------------------------------------------------------

--
-- Table structure for table `employee_ids`
--

CREATE TABLE `employee_ids` (
  `employee_id` bigint(20) UNSIGNED NOT NULL,
  `employee_id_code` varchar(20) NOT NULL,
  `description` varchar(60) DEFAULT NULL,
  `is_available` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `employee_ids`
--

INSERT INTO `employee_ids` (`employee_id`, `employee_id_code`, `description`, `is_available`, `created_at`, `updated_at`) VALUES
(1, 'EMP-001', 'Otomatis dibuat untuk operator pengukuran', 0, '2025-08-07 01:48:55', '2025-08-07 01:48:55'),
(2, 'EMP-002', 'Otomatis dibuat untuk pegawai 1', 0, '2025-08-07 01:49:30', '2025-08-07 01:49:30'),
(3, 'EMP-003', 'Otomatis dibuat untuk pegawai 2', 0, '2025-08-07 01:49:53', '2025-08-07 01:49:53'),
(4, 'EMP-004', 'Otomatis dibuat untuk operator', 1, '2025-09-01 04:30:56', '2025-09-01 04:39:03'),
(5, 'EMP-005', 'Otomatis dibuat untuk operator pengukuran 2', 1, '2025-09-01 04:51:11', '2025-09-01 04:51:25'),
(6, 'EMP-006', 'Otomatis dibuat untuk operator pengukuran 2', 0, '2025-09-01 05:02:01', '2025-09-01 05:02:01'),
(7, 'EMP-007', 'Otomatis dibuat untuk pegawai 3', 0, '2026-04-08 01:14:00', '2026-04-08 01:14:00'),
(8, 'EMP-008', 'Otomatis dibuat untuk pegawai 4', 1, '2026-04-08 01:51:39', '2026-04-08 01:51:55');

-- --------------------------------------------------------

--
-- Table structure for table `erp`
--

CREATE TABLE `erp` (
  `erp_id` int(10) UNSIGNED NOT NULL,
  `stok_kain_id` bigint(20) UNSIGNED NOT NULL,
  `data_gaji_id` bigint(20) UNSIGNED NOT NULL,
  `laporan_produksi_id` int(10) UNSIGNED NOT NULL,
  `pengeluaran_id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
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

--
-- Dumping data for table `failed_jobs`
--

INSERT INTO `failed_jobs` (`id`, `uuid`, `connection`, `queue`, `payload`, `exception`, `failed_at`) VALUES
(1, 'e9cdc1af-736e-4030-a72e-8f4a053a8a1d', 'database', 'default', '{\"uuid\":\"e9cdc1af-736e-4030-a72e-8f4a053a8a1d\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1754638334,\"delay\":null}', 'Illuminate\\Broadcasting\\BroadcastException: Pusher error: Timestamp expired: Given timestamp (2025-08-08T07:32:18Z) not within 600s of server time (2025-09-08T07:32:28Z)\n. in D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Broadcasting\\Broadcasters\\PusherBroadcaster.php:163\nStack trace:\n#0 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Broadcasting\\BroadcastEvent.php(93): Illuminate\\Broadcasting\\Broadcasters\\PusherBroadcaster->broadcast()\n#1 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(36): Illuminate\\Broadcasting\\BroadcastEvent->handle()\n#2 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\Util.php(43): Illuminate\\Container\\BoundMethod::{closure:Illuminate\\Container\\BoundMethod::call():35}()\n#3 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#4 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#5 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\Container.php(780): Illuminate\\Container\\BoundMethod::call()\n#6 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Bus\\Dispatcher.php(132): Illuminate\\Container\\Container->call()\n#7 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Pipeline\\Pipeline.php(169): Illuminate\\Bus\\Dispatcher->{closure:Illuminate\\Bus\\Dispatcher::dispatchNow():129}()\n#8 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Pipeline\\Pipeline.php(126): Illuminate\\Pipeline\\Pipeline->{closure:Illuminate\\Pipeline\\Pipeline::prepareDestination():167}()\n#9 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Bus\\Dispatcher.php(136): Illuminate\\Pipeline\\Pipeline->then()\n#10 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\CallQueuedHandler.php(134): Illuminate\\Bus\\Dispatcher->dispatchNow()\n#11 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Pipeline\\Pipeline.php(169): Illuminate\\Queue\\CallQueuedHandler->{closure:Illuminate\\Queue\\CallQueuedHandler::dispatchThroughMiddleware():127}()\n#12 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Pipeline\\Pipeline.php(126): Illuminate\\Pipeline\\Pipeline->{closure:Illuminate\\Pipeline\\Pipeline::prepareDestination():167}()\n#13 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\CallQueuedHandler.php(127): Illuminate\\Pipeline\\Pipeline->then()\n#14 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\CallQueuedHandler.php(68): Illuminate\\Queue\\CallQueuedHandler->dispatchThroughMiddleware()\n#15 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Jobs\\Job.php(102): Illuminate\\Queue\\CallQueuedHandler->call()\n#16 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Worker.php(444): Illuminate\\Queue\\Jobs\\Job->fire()\n#17 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Worker.php(394): Illuminate\\Queue\\Worker->process()\n#18 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Worker.php(180): Illuminate\\Queue\\Worker->runJob()\n#19 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Console\\WorkCommand.php(148): Illuminate\\Queue\\Worker->daemon()\n#20 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Console\\WorkCommand.php(131): Illuminate\\Queue\\Console\\WorkCommand->runWorker()\n#21 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(36): Illuminate\\Queue\\Console\\WorkCommand->handle()\n#22 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\Util.php(43): Illuminate\\Container\\BoundMethod::{closure:Illuminate\\Container\\BoundMethod::call():35}()\n#23 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#24 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#25 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\Container.php(780): Illuminate\\Container\\BoundMethod::call()\n#26 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Console\\Command.php(211): Illuminate\\Container\\Container->call()\n#27 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\symfony\\console\\Command\\Command.php(318): Illuminate\\Console\\Command->execute()\n#28 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Console\\Command.php(180): Symfony\\Component\\Console\\Command\\Command->run()\n#29 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\symfony\\console\\Application.php(1092): Illuminate\\Console\\Command->run()\n#30 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\symfony\\console\\Application.php(341): Symfony\\Component\\Console\\Application->doRunCommand()\n#31 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\symfony\\console\\Application.php(192): Symfony\\Component\\Console\\Application->doRun()\n#32 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Foundation\\Console\\Kernel.php(197): Symfony\\Component\\Console\\Application->run()\n#33 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Foundation\\Application.php(1234): Illuminate\\Foundation\\Console\\Kernel->handle()\n#34 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\artisan(16): Illuminate\\Foundation\\Application->handleCommand()\n#35 {main}', '2025-08-08 00:32:19'),
(2, '1dd2fd4f-a03a-466a-8c5f-791975c26109', 'database', 'default', '{\"uuid\":\"1dd2fd4f-a03a-466a-8c5f-791975c26109\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1754638489,\"delay\":null}', 'Illuminate\\Broadcasting\\BroadcastException: Pusher error: Timestamp expired: Given timestamp (2025-08-08T07:34:51Z) not within 600s of server time (2025-09-08T07:35:00Z)\n. in D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Broadcasting\\Broadcasters\\PusherBroadcaster.php:163\nStack trace:\n#0 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Broadcasting\\BroadcastEvent.php(93): Illuminate\\Broadcasting\\Broadcasters\\PusherBroadcaster->broadcast()\n#1 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(36): Illuminate\\Broadcasting\\BroadcastEvent->handle()\n#2 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\Util.php(43): Illuminate\\Container\\BoundMethod::{closure:Illuminate\\Container\\BoundMethod::call():35}()\n#3 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#4 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#5 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\Container.php(780): Illuminate\\Container\\BoundMethod::call()\n#6 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Bus\\Dispatcher.php(132): Illuminate\\Container\\Container->call()\n#7 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Pipeline\\Pipeline.php(169): Illuminate\\Bus\\Dispatcher->{closure:Illuminate\\Bus\\Dispatcher::dispatchNow():129}()\n#8 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Pipeline\\Pipeline.php(126): Illuminate\\Pipeline\\Pipeline->{closure:Illuminate\\Pipeline\\Pipeline::prepareDestination():167}()\n#9 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Bus\\Dispatcher.php(136): Illuminate\\Pipeline\\Pipeline->then()\n#10 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\CallQueuedHandler.php(134): Illuminate\\Bus\\Dispatcher->dispatchNow()\n#11 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Pipeline\\Pipeline.php(169): Illuminate\\Queue\\CallQueuedHandler->{closure:Illuminate\\Queue\\CallQueuedHandler::dispatchThroughMiddleware():127}()\n#12 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Pipeline\\Pipeline.php(126): Illuminate\\Pipeline\\Pipeline->{closure:Illuminate\\Pipeline\\Pipeline::prepareDestination():167}()\n#13 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\CallQueuedHandler.php(127): Illuminate\\Pipeline\\Pipeline->then()\n#14 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\CallQueuedHandler.php(68): Illuminate\\Queue\\CallQueuedHandler->dispatchThroughMiddleware()\n#15 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Jobs\\Job.php(102): Illuminate\\Queue\\CallQueuedHandler->call()\n#16 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Worker.php(444): Illuminate\\Queue\\Jobs\\Job->fire()\n#17 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Worker.php(394): Illuminate\\Queue\\Worker->process()\n#18 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Worker.php(180): Illuminate\\Queue\\Worker->runJob()\n#19 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Console\\WorkCommand.php(148): Illuminate\\Queue\\Worker->daemon()\n#20 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Queue\\Console\\WorkCommand.php(131): Illuminate\\Queue\\Console\\WorkCommand->runWorker()\n#21 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(36): Illuminate\\Queue\\Console\\WorkCommand->handle()\n#22 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\Util.php(43): Illuminate\\Container\\BoundMethod::{closure:Illuminate\\Container\\BoundMethod::call():35}()\n#23 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(96): Illuminate\\Container\\Util::unwrapIfClosure()\n#24 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\BoundMethod.php(35): Illuminate\\Container\\BoundMethod::callBoundMethod()\n#25 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Container\\Container.php(780): Illuminate\\Container\\BoundMethod::call()\n#26 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Console\\Command.php(211): Illuminate\\Container\\Container->call()\n#27 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\symfony\\console\\Command\\Command.php(318): Illuminate\\Console\\Command->execute()\n#28 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Console\\Command.php(180): Symfony\\Component\\Console\\Command\\Command->run()\n#29 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\symfony\\console\\Application.php(1092): Illuminate\\Console\\Command->run()\n#30 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\symfony\\console\\Application.php(341): Symfony\\Component\\Console\\Application->doRunCommand()\n#31 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\symfony\\console\\Application.php(192): Symfony\\Component\\Console\\Application->doRun()\n#32 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Foundation\\Console\\Kernel.php(197): Symfony\\Component\\Console\\Application->run()\n#33 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\vendor\\laravel\\framework\\src\\Illuminate\\Foundation\\Application.php(1234): Illuminate\\Foundation\\Console\\Kernel->handle()\n#34 D:\\23-08-2025 webiot aktif\\laraveldashboard-pusher\\artisan(16): Illuminate\\Foundation\\Application->handleCommand()\n#35 {main}', '2025-08-08 00:34:51');

-- --------------------------------------------------------

--
-- Table structure for table `jenis_kain`
--

CREATE TABLE `jenis_kain` (
  `jenis_kain_id` bigint(20) UNSIGNED NOT NULL,
  `nama_kain` enum('Aros','Bodasan','Kayuan','Telekung','Samping Loreng','Solendang','Samping Kotak') NOT NULL,
  `harga_jual_per_meter` decimal(10,2) NOT NULL DEFAULT 0.00,
  `harga_per_meter` decimal(10,2) NOT NULL DEFAULT 0.00,
  `rasio_konversi` decimal(10,2) NOT NULL DEFAULT 0.00,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `jenis_kain`
--

INSERT INTO `jenis_kain` (`jenis_kain_id`, `nama_kain`, `harga_jual_per_meter`, `harga_per_meter`, `rasio_konversi`, `created_at`, `updated_at`) VALUES
(1, 'Aros', 50000.00, 4000.00, 8.00, '2025-08-06 01:07:33', '2025-10-13 03:50:35'),
(2, 'Bodasan', 12500.00, 600.00, 8.00, '2025-08-06 01:07:33', '2025-10-13 03:51:13'),
(3, 'Kayuan', 13000.00, 600.00, 8.00, '2025-08-06 01:07:33', '2025-10-13 03:51:22'),
(4, 'Telekung', 15000.00, 600.00, 8.00, '2025-08-06 01:07:33', '2025-10-13 03:51:29'),
(5, 'Samping Loreng', 50000.00, 4000.00, 8.00, '2025-08-19 02:23:15', '2025-10-13 03:51:42'),
(8, 'Solendang', 13000.00, 600.00, 8.00, '2026-01-03 20:50:53', '2026-01-03 20:51:02'),
(9, 'Samping Kotak', 50000.00, 4000.00, 8.00, '2026-01-03 20:56:00', '2026-01-03 20:56:00');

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

--
-- Dumping data for table `jobs`
--

INSERT INTO `jobs` (`id`, `queue`, `payload`, `attempts`, `reserved_at`, `available_at`, `created_at`) VALUES
(269, 'default', '{\"uuid\":\"1fe129f7-1151-449f-b509-36d7fae9c6a5\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:15:\\\"setting_updated\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"16\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1763020046,\"delay\":null}', 0, NULL, 1763020046, 1763020046),
(270, 'default', '{\"uuid\":\"0497d683-6c9c-45fa-96c8-d9e4e1d16620\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"16\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1763020057,\"delay\":null}', 0, NULL, 1763020057, 1763020057),
(271, 'default', '{\"uuid\":\"44632710-0cf0-4e6e-a507-38933ef26f13\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:15:\\\"setting_updated\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"16\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1763020096,\"delay\":null}', 0, NULL, 1763020096, 1763020096),
(272, 'default', '{\"uuid\":\"eadb35dd-5e92-4693-a804-99326989256c\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"16\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1763020106,\"delay\":null}', 0, NULL, 1763020106, 1763020106),
(273, 'default', '{\"uuid\":\"8c9ab23d-a540-4afb-8df6-14c412c16581\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:15:\\\"setting_updated\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"16\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1763020209,\"delay\":null}', 0, NULL, 1763020209, 1763020209),
(274, 'default', '{\"uuid\":\"32421b33-ecb9-4941-a2c2-7162feea7c8c\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"16\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1763020215,\"delay\":null}', 0, NULL, 1763020215, 1763020215),
(275, 'default', '{\"uuid\":\"5bf95552-8eee-4449-8d6e-876e88d1b8db\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:15:\\\"setting_updated\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"16\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1763020622,\"delay\":null}', 0, NULL, 1763020622, 1763020622),
(276, 'default', '{\"uuid\":\"5cce02d7-aa1b-49a4-9364-bb5166c72778\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"16\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1763020630,\"delay\":null}', 0, NULL, 1763020630, 1763020630),
(277, 'default', '{\"uuid\":\"c00738f3-fa9e-4c76-b7f8-a95f9f61d58a\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:15:\\\"setting_updated\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"16\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1763020686,\"delay\":null}', 0, NULL, 1763020686, 1763020686),
(278, 'default', '{\"uuid\":\"94ada9c5-814a-41ff-a7e7-33ba34d601c0\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"16\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1763020696,\"delay\":null}', 0, NULL, 1763020696, 1763020696),
(279, 'default', '{\"uuid\":\"f3431e1d-3025-4f28-9f9c-9768fca98b59\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:15:\\\"setting_updated\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"17\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1763021159,\"delay\":null}', 0, NULL, 1763021159, 1763021159),
(280, 'default', '{\"uuid\":\"8801bc0e-641a-4b2d-ab12-ba8bedd459c1\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"17\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1763021166,\"delay\":null}', 0, NULL, 1763021166, 1763021166),
(281, 'default', '{\"uuid\":\"d0859346-9f69-482d-b674-d0f7182a80e5\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"17\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1763021215,\"delay\":null}', 0, NULL, 1763021215, 1763021215),
(282, 'default', '{\"uuid\":\"af4a0f82-549e-48b5-a06a-bf5351663fed\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:15:\\\"setting_updated\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"17\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1763021597,\"delay\":null}', 0, NULL, 1763021597, 1763021597),
(283, 'default', '{\"uuid\":\"a76541f5-8d2c-4d00-abf4-00e8b34d14de\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"17\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1763021606,\"delay\":null}', 0, NULL, 1763021606, 1763021606),
(284, 'default', '{\"uuid\":\"3de071bb-e786-446b-88ca-5046fe1ddc67\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"17\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1763021630,\"delay\":null}', 0, NULL, 1763021630, 1763021630),
(285, 'default', '{\"uuid\":\"a0e3e332-af73-4fd0-b21b-427c97bef2fa\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:15:\\\"setting_updated\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"17\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1763021665,\"delay\":null}', 0, NULL, 1763021665, 1763021665),
(286, 'default', '{\"uuid\":\"d886da52-a43b-4799-b946-0d4333238c66\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"17\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1763021672,\"delay\":null}', 0, NULL, 1763021672, 1763021672),
(287, 'default', '{\"uuid\":\"dac16f71-447a-4945-ae94-d4662b9fcfaf\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:15:\\\"setting_updated\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"17\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1763021949,\"delay\":null}', 0, NULL, 1763021949, 1763021949),
(288, 'default', '{\"uuid\":\"a8e0f83a-d697-489c-b47d-df20b5e4a6c3\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"17\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1763021957,\"delay\":null}', 0, NULL, 1763021957, 1763021957),
(289, 'default', '{\"uuid\":\"07030995-3403-4667-878d-506692d1ad46\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:15:\\\"setting_updated\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"16\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1763022023,\"delay\":null}', 0, NULL, 1763022023, 1763022023),
(290, 'default', '{\"uuid\":\"6e5e2cbf-4e48-4e29-9aef-090d5271e128\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"16\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1763022032,\"delay\":null}', 0, NULL, 1763022032, 1763022032),
(291, 'default', '{\"uuid\":\"a82f24d4-250d-49ad-bb3f-a9fcbd508b47\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:15:\\\"setting_updated\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"18\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1763109988,\"delay\":null}', 0, NULL, 1763109988, 1763109988),
(292, 'default', '{\"uuid\":\"b9ae9a6a-7007-45f7-8b69-ed7fe144c806\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"18\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1763109995,\"delay\":null}', 0, NULL, 1763109995, 1763109995),
(293, 'default', '{\"uuid\":\"bf7d5d11-8270-4373-b135-0e94862c8f0e\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:15:\\\"setting_updated\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"18\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1763110053,\"delay\":null}', 0, NULL, 1763110053, 1763110053),
(294, 'default', '{\"uuid\":\"bcb7e249-3b7c-48ad-be7c-a41f960a983b\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"18\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1763110062,\"delay\":null}', 0, NULL, 1763110062, 1763110062),
(295, 'default', '{\"uuid\":\"05da6d64-04e2-4a68-bb13-7396f4bd24b8\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:5;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1763110146,\"delay\":null}', 0, NULL, 1763110146, 1763110146),
(296, 'default', '{\"uuid\":\"69676cd1-4236-470a-bc9c-b6d8d7565e0a\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:5;s:8:\\\"jobOrder\\\";s:2:\\\"18\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1763110155,\"delay\":null}', 0, NULL, 1763110155, 1763110155),
(297, 'default', '{\"uuid\":\"c5656922-f5b1-40c2-ac9e-00162762a047\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";i:5;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:5;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1763110167,\"delay\":null}', 0, NULL, 1763110167, 1763110167),
(298, 'default', '{\"uuid\":\"40bf6b20-389c-4202-93c6-25d718cd96a6\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:15:\\\"setting_updated\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"18\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1763111512,\"delay\":null}', 0, NULL, 1763111512, 1763111512),
(299, 'default', '{\"uuid\":\"7ebc397d-bf26-4fc9-ba01-af68e15d5900\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"18\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1763111522,\"delay\":null}', 0, NULL, 1763111522, 1763111522),
(300, 'default', '{\"uuid\":\"7bf56513-6735-4691-aa29-36866e95eee0\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"18\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1766398694,\"delay\":null}', 0, NULL, 1766398695, 1766398695),
(301, 'default', '{\"uuid\":\"ba23e1b5-8566-4c86-b56d-0e311ec3297b\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"18\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1766560606,\"delay\":null}', 0, NULL, 1766560606, 1766560606),
(302, 'default', '{\"uuid\":\"4b23c40a-f1a5-4902-93bd-656f99b6fbf4\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"18\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1766560657,\"delay\":null}', 0, NULL, 1766560657, 1766560657),
(303, 'default', '{\"uuid\":\"8e9dd8e3-b88f-4765-914e-041fc593307d\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"18\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1766560742,\"delay\":null}', 0, NULL, 1766560742, 1766560742),
(304, 'default', '{\"uuid\":\"edfb56d0-f004-4bd2-86d2-1e9bf1ce95c2\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"18\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1766560812,\"delay\":null}', 0, NULL, 1766560812, 1766560812),
(305, 'default', '{\"uuid\":\"db8e2332-d9b0-4c33-a55e-e01a70fd2195\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"18\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1766560834,\"delay\":null}', 0, NULL, 1766560834, 1766560834),
(306, 'default', '{\"uuid\":\"4d7adc52-753b-4aca-b905-85abd3f9e218\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"18\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1766560839,\"delay\":null}', 0, NULL, 1766560839, 1766560839),
(307, 'default', '{\"uuid\":\"1d32d061-d05d-4622-b113-30e774f8f96d\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"18\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1766560845,\"delay\":null}', 0, NULL, 1766560845, 1766560845),
(308, 'default', '{\"uuid\":\"c7a2f6b7-cdeb-42d0-a3f7-7897fafe4bfa\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"18\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1766561289,\"delay\":null}', 0, NULL, 1766561290, 1766561290),
(309, 'default', '{\"uuid\":\"b3a33fda-60f8-412d-9d56-2363d7d5da27\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"18\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1766561369,\"delay\":null}', 0, NULL, 1766561369, 1766561369),
(310, 'default', '{\"uuid\":\"373f7c0c-c0b5-47a0-bbb4-594b028f166d\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"18\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1766561411,\"delay\":null}', 0, NULL, 1766561411, 1766561411),
(311, 'default', '{\"uuid\":\"1f01cb0a-394b-4f6e-97d8-678cf57d2631\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"18\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1766563156,\"delay\":null}', 0, NULL, 1766563156, 1766563156),
(312, 'default', '{\"uuid\":\"0cbcce15-9d8e-47bf-8b90-08fb13c0e5dc\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"18\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1766563229,\"delay\":null}', 0, NULL, 1766563229, 1766563229),
(313, 'default', '{\"uuid\":\"fb4eb945-d1f4-416c-967c-0883df4d5b0c\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"18\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1766563467,\"delay\":null}', 0, NULL, 1766563467, 1766563467);
INSERT INTO `jobs` (`id`, `queue`, `payload`, `attempts`, `reserved_at`, `available_at`, `created_at`) VALUES
(314, 'default', '{\"uuid\":\"30b188ff-71e4-4338-8f9a-284c03dfefa7\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"18\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1766564603,\"delay\":null}', 0, NULL, 1766564603, 1766564603),
(315, 'default', '{\"uuid\":\"8b788251-bbef-4bfd-90d5-581e1cd3ed7d\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"18\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1766564659,\"delay\":null}', 0, NULL, 1766564659, 1766564659),
(316, 'default', '{\"uuid\":\"cac5a8cb-e3e7-4e00-b50f-315d414c0df4\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"18\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1766564790,\"delay\":null}', 0, NULL, 1766564790, 1766564790),
(317, 'default', '{\"uuid\":\"5dc3d3f1-9721-4303-a8f0-7d9cc35e3d4e\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"18\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1766564885,\"delay\":null}', 0, NULL, 1766564885, 1766564885),
(318, 'default', '{\"uuid\":\"67aa097a-4864-471f-ad8d-b09247e99fe5\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"18\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1766564914,\"delay\":null}', 0, NULL, 1766564914, 1766564914),
(319, 'default', '{\"uuid\":\"8e13e102-4e72-4d4b-af81-09d3d7c8ab7a\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"18\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1766565033,\"delay\":null}', 0, NULL, 1766565033, 1766565033),
(320, 'default', '{\"uuid\":\"f17d3679-322c-4a64-99b2-db1831c71754\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"18\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1766565074,\"delay\":null}', 0, NULL, 1766565074, 1766565074),
(321, 'default', '{\"uuid\":\"52bd60f2-eccd-4eb8-820b-854c6384b6ff\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"18\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1766565162,\"delay\":null}', 0, NULL, 1766565162, 1766565162),
(322, 'default', '{\"uuid\":\"ba04bf5b-970c-4e6a-bf4c-42c16ec95631\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"18\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1766566100,\"delay\":null}', 0, NULL, 1766566100, 1766566100),
(323, 'default', '{\"uuid\":\"7dbb96fa-61bc-4ee6-b2fb-3932715da0ac\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"18\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1766566137,\"delay\":null}', 0, NULL, 1766566137, 1766566137),
(324, 'default', '{\"uuid\":\"3343eade-7178-447d-a306-16f8f063b21b\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"18\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1766567775,\"delay\":null}', 0, NULL, 1766567775, 1766567775),
(325, 'default', '{\"uuid\":\"a24144c6-1585-4850-9cc8-08a77ef6360d\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"18\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1766567839,\"delay\":null}', 0, NULL, 1766567839, 1766567839),
(326, 'default', '{\"uuid\":\"52303fe6-7de3-4e81-8f8c-727cb2aa1756\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"18\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1766567903,\"delay\":null}', 0, NULL, 1766567903, 1766567903),
(327, 'default', '{\"uuid\":\"9e42145c-15d3-4f26-b288-3e4f6f453e60\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"18\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1766567961,\"delay\":null}', 0, NULL, 1766567961, 1766567961),
(328, 'default', '{\"uuid\":\"9fc91bf8-b868-4ece-bfd4-951906e8276b\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"18\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1766567996,\"delay\":null}', 0, NULL, 1766567996, 1766567996),
(329, 'default', '{\"uuid\":\"a848ec5b-5bf3-459e-8e13-24699848c7c2\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"18\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1766568047,\"delay\":null}', 0, NULL, 1766568047, 1766568047),
(330, 'default', '{\"uuid\":\"0b70ec9e-353f-45ba-a2ac-295de8c224e9\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"18\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1766568385,\"delay\":null}', 0, NULL, 1766568385, 1766568385),
(331, 'default', '{\"uuid\":\"c4b686ce-0bc5-4723-8458-3c0acc3cc3ca\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"18\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1766568455,\"delay\":null}', 0, NULL, 1766568455, 1766568455),
(332, 'default', '{\"uuid\":\"5f29ced2-ede8-4dcb-8a5e-fccdd9099aa8\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"18\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1766568471,\"delay\":null}', 0, NULL, 1766568471, 1766568471),
(333, 'default', '{\"uuid\":\"b9cf99d3-bbdd-4239-ae3f-4350923b5558\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"18\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1766568480,\"delay\":null}', 0, NULL, 1766568480, 1766568480),
(334, 'default', '{\"uuid\":\"17c9c374-4983-473e-b023-63320e5020f8\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"18\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1766568484,\"delay\":null}', 0, NULL, 1766568484, 1766568484),
(335, 'default', '{\"uuid\":\"308122c3-b7bf-4d8e-9bf5-1f40f8309dfc\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"18\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1766568604,\"delay\":null}', 0, NULL, 1766568604, 1766568604),
(336, 'default', '{\"uuid\":\"61b33884-cefe-4db2-a3dd-0d5ed7d0b859\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"18\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1766568649,\"delay\":null}', 0, NULL, 1766568649, 1766568649),
(337, 'default', '{\"uuid\":\"9e4c75e4-a3bc-49e5-ae9f-bd2a1dd2c5ac\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"18\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1766568698,\"delay\":null}', 0, NULL, 1766568698, 1766568698),
(338, 'default', '{\"uuid\":\"3501c20d-dcaa-4ef7-88c9-e60eb563d096\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"18\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1766568716,\"delay\":null}', 0, NULL, 1766568716, 1766568716),
(339, 'default', '{\"uuid\":\"e774ab83-f925-45a7-8fb1-2e4bd5de21eb\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"18\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1766568722,\"delay\":null}', 0, NULL, 1766568722, 1766568722),
(340, 'default', '{\"uuid\":\"a6340576-66d0-47de-9d53-470e3110c2a8\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"18\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1766568761,\"delay\":null}', 0, NULL, 1766568761, 1766568761),
(341, 'default', '{\"uuid\":\"6379c470-870a-434d-9118-0ec2ffda9ed2\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:15:\\\"setting_updated\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"18\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1767500637,\"delay\":null}', 0, NULL, 1767500637, 1767500637),
(342, 'default', '{\"uuid\":\"ce83f703-f0f8-43e4-822f-e32c1ec4dc2b\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"18\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1767500667,\"delay\":null}', 0, NULL, 1767500667, 1767500667),
(343, 'default', '{\"uuid\":\"76fd842f-a824-42c4-931a-8284e025b849\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:15:\\\"setting_updated\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"16\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1767502677,\"delay\":null}', 0, NULL, 1767502677, 1767502677),
(344, 'default', '{\"uuid\":\"e62226ee-5ad2-4519-b79f-8a1905c2c368\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"16\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1767502686,\"delay\":null}', 0, NULL, 1767502686, 1767502686),
(345, 'default', '{\"uuid\":\"34c71342-c620-4099-8e9a-cb911bbca0ad\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:15:\\\"setting_updated\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"19\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1767502888,\"delay\":null}', 0, NULL, 1767502888, 1767502888),
(346, 'default', '{\"uuid\":\"192c0787-7adc-41da-a972-9e7ca25f14f2\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"19\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1767502897,\"delay\":null}', 0, NULL, 1767502897, 1767502897),
(347, 'default', '{\"uuid\":\"0f8198b6-36c5-4967-b706-7ed18991d053\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:15:\\\"setting_updated\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"19\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1768282187,\"delay\":null}', 0, NULL, 1768282187, 1768282187),
(348, 'default', '{\"uuid\":\"de0a226c-19a9-44b6-871c-74640156d673\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"19\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1768282244,\"delay\":null}', 0, NULL, 1768282244, 1768282244),
(349, 'default', '{\"uuid\":\"f93f8e8f-fa75-4a03-9462-5e8fa3bee46a\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:15:\\\"setting_updated\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"19\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1768282328,\"delay\":null}', 0, NULL, 1768282328, 1768282328),
(350, 'default', '{\"uuid\":\"19dfbb79-cd8a-43c0-970e-28a452328562\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"19\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1768282353,\"delay\":null}', 0, NULL, 1768282353, 1768282353),
(351, 'default', '{\"uuid\":\"6c3ca9a2-9001-424d-a199-2be4c9bb97b3\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:15:\\\"setting_updated\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"19\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1768282402,\"delay\":null}', 0, NULL, 1768282402, 1768282402),
(352, 'default', '{\"uuid\":\"12316661-1f67-44e3-8515-2167485c6c82\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"19\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1768282480,\"delay\":null}', 0, NULL, 1768282480, 1768282480),
(353, 'default', '{\"uuid\":\"0d687bfd-da8d-402f-9fc3-e628c9f7cbc4\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:15:\\\"setting_updated\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"19\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1768282761,\"delay\":null}', 0, NULL, 1768282761, 1768282761),
(354, 'default', '{\"uuid\":\"9366eae0-f1eb-4139-bec9-71b19ee888bc\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:15:\\\"setting_updated\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"19\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1768747208,\"delay\":null}', 0, NULL, 1768747208, 1768747208),
(355, 'default', '{\"uuid\":\"c75b5b68-9363-458e-95f1-b8a0b7afe07b\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"19\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1768747216,\"delay\":null}', 0, NULL, 1768747216, 1768747216),
(356, 'default', '{\"uuid\":\"34235241-b10f-4638-a11c-e1f5af0c5e91\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:15:\\\"setting_updated\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"20\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1768747324,\"delay\":null}', 0, NULL, 1768747324, 1768747324),
(357, 'default', '{\"uuid\":\"fd1e951b-fee5-4b75-aef2-c00e9a6e22d9\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"20\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1768747330,\"delay\":null}', 0, NULL, 1768747330, 1768747330),
(358, 'default', '{\"uuid\":\"c145758a-bb1e-49f0-a184-c23e20d5b52b\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:15:\\\"setting_updated\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"20\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1768747491,\"delay\":null}', 0, NULL, 1768747491, 1768747491);
INSERT INTO `jobs` (`id`, `queue`, `payload`, `attempts`, `reserved_at`, `available_at`, `created_at`) VALUES
(359, 'default', '{\"uuid\":\"ca3b36b2-c569-4960-b6f3-552d6f34d8ff\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"20\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1768747500,\"delay\":null}', 0, NULL, 1768747500, 1768747500),
(360, 'default', '{\"uuid\":\"0529fc2c-daf2-48a9-971d-7dceb116ab77\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:5;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1768747590,\"delay\":null}', 0, NULL, 1768747590, 1768747590),
(361, 'default', '{\"uuid\":\"4dd9c2a3-d23b-4c9c-9f1d-ae6050506cb0\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:5;s:8:\\\"jobOrder\\\";s:2:\\\"20\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1768747605,\"delay\":null}', 0, NULL, 1768747605, 1768747605),
(362, 'default', '{\"uuid\":\"af92b5a7-de8f-43f1-ac51-7b7ed987a930\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";i:5;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:5;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1768747618,\"delay\":null}', 0, NULL, 1768747618, 1768747618),
(363, 'default', '{\"uuid\":\"e3d66257-fd70-49d1-9662-56e1203650bb\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:7;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1768747637,\"delay\":null}', 0, NULL, 1768747637, 1768747637),
(364, 'default', '{\"uuid\":\"5f181362-adfa-4757-87fb-fa4b5b6f3cc6\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:7;s:8:\\\"jobOrder\\\";s:2:\\\"20\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1768747666,\"delay\":null}', 0, NULL, 1768747666, 1768747666),
(365, 'default', '{\"uuid\":\"0ade8e2d-b150-426e-84fa-622e244e84d6\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";i:7;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:7;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1768747687,\"delay\":null}', 0, NULL, 1768747687, 1768747687),
(366, 'default', '{\"uuid\":\"390fbbb2-0b3d-42aa-b5d0-c4d3ff7e837b\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:10;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1768747726,\"delay\":null}', 0, NULL, 1768747726, 1768747726),
(367, 'default', '{\"uuid\":\"0d329c15-c8db-484c-ad55-bd523c9e14ee\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:10;s:8:\\\"jobOrder\\\";s:2:\\\"20\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1768747741,\"delay\":null}', 0, NULL, 1768747741, 1768747741),
(368, 'default', '{\"uuid\":\"860db567-342f-40aa-b8cd-c35f2ef1c41b\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";d:4.69;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:10;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1768747761,\"delay\":null}', 0, NULL, 1768747761, 1768747761),
(369, 'default', '{\"uuid\":\"3d03e358-7497-4309-8db1-44fbdc5a5ca9\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:10;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1768747840,\"delay\":null}', 0, NULL, 1768747840, 1768747840),
(370, 'default', '{\"uuid\":\"6df9ea3a-1545-40dc-a61f-42c3ad64aaf8\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:10;s:8:\\\"jobOrder\\\";s:2:\\\"20\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1768747850,\"delay\":null}', 0, NULL, 1768747850, 1768747850),
(371, 'default', '{\"uuid\":\"97b9ecb1-0444-47f7-9a40-9fa6f056956b\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";d:2.16;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:10;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1768747863,\"delay\":null}', 0, NULL, 1768747863, 1768747863),
(372, 'default', '{\"uuid\":\"edb43a79-a48b-4e20-ac9a-75eec1a097d9\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:10;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1768747887,\"delay\":null}', 0, NULL, 1768747887, 1768747887),
(373, 'default', '{\"uuid\":\"9f8d231e-7533-45d6-82e2-698bda2e9494\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:10;s:8:\\\"jobOrder\\\";s:2:\\\"20\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1768747906,\"delay\":null}', 0, NULL, 1768747906, 1768747906),
(374, 'default', '{\"uuid\":\"7d0d2b32-4fd9-4ffa-b68f-8d7f9c03a8e3\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";d:4.76;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:10;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1768747925,\"delay\":null}', 0, NULL, 1768747925, 1768747925),
(375, 'default', '{\"uuid\":\"b53aac71-f2a8-4f91-8bfa-711dc505583e\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:15:\\\"setting_updated\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"19\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1768992171,\"delay\":null}', 0, NULL, 1768992172, 1768992172),
(376, 'default', '{\"uuid\":\"f3b62494-3bda-4e14-8d2e-6c0dba120503\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"19\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1768992188,\"delay\":null}', 0, NULL, 1768992188, 1768992188),
(377, 'default', '{\"uuid\":\"6ae3f592-0791-4960-9b9c-5f203032a6f4\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"19\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1768992376,\"delay\":null}', 0, NULL, 1768992376, 1768992376),
(378, 'default', '{\"uuid\":\"2b9b7f24-a45a-4a32-8992-7bcfeb222faa\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"19\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1768992465,\"delay\":null}', 0, NULL, 1768992465, 1768992465),
(379, 'default', '{\"uuid\":\"db5c36dd-95ac-469c-89fe-4b4f808d7f1e\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"19\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1768992533,\"delay\":null}', 0, NULL, 1768992533, 1768992533),
(380, 'default', '{\"uuid\":\"961cf739-4690-45fd-9427-775f2e562c99\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"19\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769679345,\"delay\":null}', 0, NULL, 1769679345, 1769679345),
(381, 'default', '{\"uuid\":\"70994ea1-c0f6-420a-b14c-b069bc136fc8\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"19\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769679508,\"delay\":null}', 0, NULL, 1769679508, 1769679508),
(382, 'default', '{\"uuid\":\"e7d64136-bfaf-4449-89f5-d374c48f6e55\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"19\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769679657,\"delay\":null}', 0, NULL, 1769679657, 1769679657),
(383, 'default', '{\"uuid\":\"c3a89b19-8e11-428d-b6df-6cea3ec8001d\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"19\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769679666,\"delay\":null}', 0, NULL, 1769679666, 1769679666),
(384, 'default', '{\"uuid\":\"4924dacc-7492-43e9-ad09-7df59772904f\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"19\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769679713,\"delay\":null}', 0, NULL, 1769679713, 1769679713),
(385, 'default', '{\"uuid\":\"6c5744bb-5dc0-4e16-9216-0ef91a8e27bb\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"19\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769679881,\"delay\":null}', 0, NULL, 1769679881, 1769679881),
(386, 'default', '{\"uuid\":\"db623877-0bf7-44b5-9033-f501cd583fd3\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:15:\\\"setting_updated\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"20\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769680336,\"delay\":null}', 0, NULL, 1769680336, 1769680336),
(387, 'default', '{\"uuid\":\"8027a33c-1a94-4710-8f9e-41bbc83c1435\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"20\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769680420,\"delay\":null}', 0, NULL, 1769680420, 1769680420),
(388, 'default', '{\"uuid\":\"bff78432-57fd-4c41-a497-b83d0b333d16\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"20\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769680525,\"delay\":null}', 0, NULL, 1769680525, 1769680525),
(389, 'default', '{\"uuid\":\"a0e55f49-1630-4d49-af0c-6d6c79dbdd10\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"20\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769680537,\"delay\":null}', 0, NULL, 1769680537, 1769680537),
(390, 'default', '{\"uuid\":\"19228c64-e6c4-480c-b37b-499ef56ad7ca\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"20\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769680666,\"delay\":null}', 0, NULL, 1769680666, 1769680666),
(391, 'default', '{\"uuid\":\"f4834790-a372-4f89-8dde-5c1c304eb47e\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:5;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769681795,\"delay\":null}', 0, NULL, 1769681795, 1769681795),
(392, 'default', '{\"uuid\":\"b38fad33-2ed5-4bb0-9002-5cc171cb40c7\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:5;s:8:\\\"jobOrder\\\";s:2:\\\"20\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769681818,\"delay\":null}', 0, NULL, 1769681818, 1769681818),
(393, 'default', '{\"uuid\":\"7ad1210b-69a1-47b0-b420-67e630d31e22\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";i:5;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:5;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769681827,\"delay\":null}', 0, NULL, 1769681827, 1769681827),
(394, 'default', '{\"uuid\":\"9f10a645-6006-4732-86f0-7a6d49707fce\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:1;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769682133,\"delay\":null}', 0, NULL, 1769682133, 1769682133),
(395, 'default', '{\"uuid\":\"2efdab7e-b591-47e3-97eb-ff24592fabe4\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:1;s:8:\\\"jobOrder\\\";s:2:\\\"20\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769682150,\"delay\":null}', 0, NULL, 1769682150, 1769682150),
(396, 'default', '{\"uuid\":\"fb1704a0-1292-44b9-9b86-b8d91b769eaa\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";i:1;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:1;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769682153,\"delay\":null}', 0, NULL, 1769682153, 1769682153),
(397, 'default', '{\"uuid\":\"7fd31047-1061-4a90-85cd-7b7e6ee5ce6d\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:1;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769682173,\"delay\":null}', 0, NULL, 1769682173, 1769682173),
(398, 'default', '{\"uuid\":\"95dadfb7-d60a-4542-af8f-301c2026d2a9\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:1;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769682216,\"delay\":null}', 0, NULL, 1769682216, 1769682216),
(399, 'default', '{\"uuid\":\"c0dadac7-89b3-466b-9839-21df8201dbb6\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:1;s:8:\\\"jobOrder\\\";s:2:\\\"20\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769682235,\"delay\":null}', 0, NULL, 1769682235, 1769682235),
(400, 'default', '{\"uuid\":\"2fa1d4da-363a-46fb-bf43-923f46569e87\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";i:1;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:1;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769682237,\"delay\":null}', 0, NULL, 1769682237, 1769682237),
(401, 'default', '{\"uuid\":\"ae1741ae-6f4c-4b9a-9a01-1b2b8e0b4c78\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:3;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769683723,\"delay\":null}', 0, NULL, 1769683723, 1769683723),
(402, 'default', '{\"uuid\":\"505e3f75-823e-4e05-868f-ee1717871260\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:3;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769683792,\"delay\":null}', 0, NULL, 1769683792, 1769683792),
(403, 'default', '{\"uuid\":\"800255f2-7466-40a1-97b6-bae1aab43a5e\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:3;s:8:\\\"jobOrder\\\";s:2:\\\"20\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769683804,\"delay\":null}', 0, NULL, 1769683804, 1769683804),
(404, 'default', '{\"uuid\":\"d9457720-371c-447e-80d5-bf7c484caf47\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";d:3.02;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:3;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769683811,\"delay\":null}', 0, NULL, 1769683811, 1769683811);
INSERT INTO `jobs` (`id`, `queue`, `payload`, `attempts`, `reserved_at`, `available_at`, `created_at`) VALUES
(405, 'default', '{\"uuid\":\"7c60764c-d014-4e5f-a76e-763379adddd5\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:10;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769686306,\"delay\":null}', 0, NULL, 1769686306, 1769686306),
(406, 'default', '{\"uuid\":\"af20c4d7-e35d-4868-93df-17a658a360f8\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:10;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769686355,\"delay\":null}', 0, NULL, 1769686355, 1769686355),
(407, 'default', '{\"uuid\":\"b70cb76b-ac1f-4011-bb15-ef4d4a41ad1c\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:10;s:8:\\\"jobOrder\\\";s:2:\\\"20\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769686362,\"delay\":null}', 0, NULL, 1769686362, 1769686362),
(408, 'default', '{\"uuid\":\"d7244869-e4b7-404e-a722-231c36609dbe\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";d:10.02;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:10;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769686367,\"delay\":null}', 0, NULL, 1769686367, 1769686367),
(409, 'default', '{\"uuid\":\"335ac321-2911-4f9d-b5f0-69bc759cad6c\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:10;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769686652,\"delay\":null}', 0, NULL, 1769686652, 1769686652),
(410, 'default', '{\"uuid\":\"b72ba45c-b780-48e7-a63e-2c27b1acae98\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:10;s:8:\\\"jobOrder\\\";s:2:\\\"20\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769686671,\"delay\":null}', 0, NULL, 1769686671, 1769686671),
(411, 'default', '{\"uuid\":\"5fe4a768-4c5b-41cc-9107-8fe976b4a3a8\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:10;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769686680,\"delay\":null}', 0, NULL, 1769686680, 1769686680),
(412, 'default', '{\"uuid\":\"58920031-e820-4601-b891-d46647e0eb89\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:10;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769686717,\"delay\":null}', 0, NULL, 1769686717, 1769686717),
(413, 'default', '{\"uuid\":\"5e2769c7-82e3-49dc-a427-2bfd94ffc47f\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:10;s:8:\\\"jobOrder\\\";s:2:\\\"20\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769686748,\"delay\":null}', 0, NULL, 1769686748, 1769686748),
(414, 'default', '{\"uuid\":\"84b65ca7-aa76-461a-808c-4640df8191fb\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:10;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769686761,\"delay\":null}', 0, NULL, 1769686761, 1769686761),
(415, 'default', '{\"uuid\":\"40031d95-34c2-4066-89ee-e5e2284cf2fa\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:10;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769686844,\"delay\":null}', 0, NULL, 1769686844, 1769686844),
(416, 'default', '{\"uuid\":\"cc11885c-55dd-42aa-9be3-5b98a69362e1\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:10;s:8:\\\"jobOrder\\\";s:2:\\\"20\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769686858,\"delay\":null}', 0, NULL, 1769686858, 1769686858),
(417, 'default', '{\"uuid\":\"c8160777-2e18-4480-ab46-42a123ed4b00\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:10;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769686869,\"delay\":null}', 0, NULL, 1769686869, 1769686869),
(418, 'default', '{\"uuid\":\"95ebce8f-6359-4616-a548-4deb7789fbce\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:1;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769687602,\"delay\":null}', 0, NULL, 1769687602, 1769687602),
(419, 'default', '{\"uuid\":\"bfd7a185-a017-4c5f-a88e-a680c2e9a1cc\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:1;s:8:\\\"jobOrder\\\";s:2:\\\"20\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769687638,\"delay\":null}', 0, NULL, 1769687638, 1769687638),
(420, 'default', '{\"uuid\":\"60df29fd-bae8-4ca2-85ba-7af3da629c53\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";i:1;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:1;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769687645,\"delay\":null}', 0, NULL, 1769687645, 1769687645),
(421, 'default', '{\"uuid\":\"f3993fd8-7dc0-49b1-9da5-255bf8892e29\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:1;s:8:\\\"jobOrder\\\";s:2:\\\"20\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769688475,\"delay\":null}', 0, NULL, 1769688475, 1769688475),
(422, 'default', '{\"uuid\":\"042a03ed-5ff3-46da-b8ac-6d387227df60\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";d:9.73;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:1;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769688476,\"delay\":null}', 0, NULL, 1769688476, 1769688476),
(423, 'default', '{\"uuid\":\"ecb0c8ce-9ffc-466e-aa6f-5ba833c704c9\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:1;s:8:\\\"jobOrder\\\";s:2:\\\"20\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769688478,\"delay\":null}', 0, NULL, 1769688478, 1769688478),
(424, 'default', '{\"uuid\":\"240a387a-084f-44bb-be03-9060bd6130f9\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";d:1.03;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:1;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769688479,\"delay\":null}', 0, NULL, 1769688479, 1769688479),
(425, 'default', '{\"uuid\":\"2e7b2aef-09f9-43be-84f9-6594b9f7edbb\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:1;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769688490,\"delay\":null}', 0, NULL, 1769688490, 1769688490),
(426, 'default', '{\"uuid\":\"8ae1312f-ccc4-4223-a7bc-a7deb55d1797\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:1;s:8:\\\"jobOrder\\\";s:2:\\\"20\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769688500,\"delay\":null}', 0, NULL, 1769688500, 1769688500),
(427, 'default', '{\"uuid\":\"17f5cb07-e5bc-4b90-b686-4073d6d6cce1\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";d:1.02;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:1;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769688501,\"delay\":null}', 0, NULL, 1769688501, 1769688501),
(428, 'default', '{\"uuid\":\"d2285db4-6ec4-4cab-9769-335dca12427b\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:1;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769688815,\"delay\":null}', 0, NULL, 1769688815, 1769688815),
(429, 'default', '{\"uuid\":\"38c4a71a-3a96-43db-9063-a56905a93a72\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:1;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769688862,\"delay\":null}', 0, NULL, 1769688862, 1769688862),
(430, 'default', '{\"uuid\":\"b3a39bb2-a740-442f-a376-8729a7373bef\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:1;s:8:\\\"jobOrder\\\";s:2:\\\"20\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769688873,\"delay\":null}', 0, NULL, 1769688873, 1769688873),
(431, 'default', '{\"uuid\":\"ef1b3ee9-1087-499e-b74f-f6a577364647\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";i:1;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:1;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769688875,\"delay\":null}', 0, NULL, 1769688875, 1769688875),
(432, 'default', '{\"uuid\":\"62ff2fa6-b641-4100-a732-9a4c40a77f1d\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:5;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769689074,\"delay\":null}', 0, NULL, 1769689074, 1769689074),
(433, 'default', '{\"uuid\":\"9c3bb2e2-5167-4f0e-b9e5-54e82b178f36\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:5;s:8:\\\"jobOrder\\\";s:2:\\\"20\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769689123,\"delay\":null}', 0, NULL, 1769689123, 1769689123),
(434, 'default', '{\"uuid\":\"bd195619-dba7-480d-a73c-53646d53c40d\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";i:5;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:5;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769689132,\"delay\":null}', 0, NULL, 1769689132, 1769689132),
(435, 'default', '{\"uuid\":\"7d505f70-4993-4d3b-8304-bb50f01baa1d\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:5;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769689756,\"delay\":null}', 0, NULL, 1769689756, 1769689756),
(436, 'default', '{\"uuid\":\"bd3175d0-ad9f-4d42-aa2f-86ee36825425\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:5;s:8:\\\"jobOrder\\\";s:2:\\\"20\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769689788,\"delay\":null}', 0, NULL, 1769689788, 1769689788),
(437, 'default', '{\"uuid\":\"4e0d6f2c-e81f-403a-a436-85ace5cd210e\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";i:5;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:5;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769689796,\"delay\":null}', 0, NULL, 1769689796, 1769689796),
(438, 'default', '{\"uuid\":\"6a9c1db9-bf06-4eb4-aa04-2068bf708364\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:3;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769690224,\"delay\":null}', 0, NULL, 1769690224, 1769690224),
(439, 'default', '{\"uuid\":\"1a3a23e2-4dcb-4913-a1a5-e0f9495cd9db\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:3;s:8:\\\"jobOrder\\\";s:2:\\\"20\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769690350,\"delay\":null}', 0, NULL, 1769690350, 1769690350),
(440, 'default', '{\"uuid\":\"bd5d3f04-9bda-41d1-946d-aa5211410673\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";i:3;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:3;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769690358,\"delay\":null}', 0, NULL, 1769690358, 1769690358),
(441, 'default', '{\"uuid\":\"51c1104a-4306-4ef8-b2d9-52b3fb2bd202\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:15:\\\"setting_updated\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"21\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769690821,\"delay\":null}', 0, NULL, 1769690821, 1769690821),
(442, 'default', '{\"uuid\":\"fb41764f-9288-4cfc-bae1-524241cef46d\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"21\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769690885,\"delay\":null}', 0, NULL, 1769690885, 1769690885),
(443, 'default', '{\"uuid\":\"4c4807a7-b932-4dd2-9a80-da58a5daebb6\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:15:\\\"setting_updated\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"21\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769691330,\"delay\":null}', 0, NULL, 1769691330, 1769691330),
(444, 'default', '{\"uuid\":\"e816741d-9892-49eb-b532-efc165b904eb\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"21\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769691338,\"delay\":null}', 0, NULL, 1769691338, 1769691338),
(445, 'default', '{\"uuid\":\"a9e8aa40-15be-4d56-bebd-f3d6d63eba1c\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"21\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769691357,\"delay\":null}', 0, NULL, 1769691357, 1769691357),
(446, 'default', '{\"uuid\":\"2a71d569-e687-47e7-9f3f-0cb845ab7ce5\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:15:\\\"setting_updated\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"21\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769691437,\"delay\":null}', 0, NULL, 1769691437, 1769691437),
(447, 'default', '{\"uuid\":\"c39aae4c-fb88-4d5b-9888-2526d9e5bbfc\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"21\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769691455,\"delay\":null}', 0, NULL, 1769691455, 1769691455),
(448, 'default', '{\"uuid\":\"021b315f-3567-46a6-b0fa-486c677b4fcf\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:15:\\\"setting_updated\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"21\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769691617,\"delay\":null}', 0, NULL, 1769691617, 1769691617),
(449, 'default', '{\"uuid\":\"76027336-bf4b-4f46-a599-9e36fcf8a3b4\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:2:\\\"21\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1769691630,\"delay\":null}', 0, NULL, 1769691630, 1769691630),
(450, 'default', '{\"uuid\":\"852d9c42-3b3a-438e-b064-40bfea4f1eeb\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:15:\\\"setting_updated\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:8:\\\"ORD-0001\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1773851732,\"delay\":null}', 0, NULL, 1773851733, 1773851733);
INSERT INTO `jobs` (`id`, `queue`, `payload`, `attempts`, `reserved_at`, `available_at`, `created_at`) VALUES
(451, 'default', '{\"uuid\":\"b5640493-fc2e-4fb7-97bd-b9dbcf6b36bc\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:15:\\\"setting_updated\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:8:\\\"ORD-0003\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1775746800,\"delay\":null}', 0, NULL, 1775746800, 1775746800),
(452, 'default', '{\"uuid\":\"871ec832-79c6-4438-9d42-94374741da1e\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:3;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1775748269,\"delay\":null}', 0, NULL, 1775748269, 1775748269),
(453, 'default', '{\"uuid\":\"aed5df6b-6cab-4476-8f90-adfc8cce2e60\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:3;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1775748611,\"delay\":null}', 0, NULL, 1775748611, 1775748611),
(454, 'default', '{\"uuid\":\"8edef53a-b70d-406d-9c8d-3e8ca7f5fd81\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:15:\\\"setting_updated\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:8:\\\"ORD-0003\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1775748679,\"delay\":null}', 0, NULL, 1775748679, 1775748679),
(455, 'default', '{\"uuid\":\"8a47dae7-4442-4a73-b3e3-310b53984179\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:3;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1775750744,\"delay\":null}', 0, NULL, 1775750744, 1775750744),
(456, 'default', '{\"uuid\":\"a6d3b13b-c9b5-49d8-8003-ef771798b6ee\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:3;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1775752906,\"delay\":null}', 0, NULL, 1775752906, 1775752906),
(457, 'default', '{\"uuid\":\"d40c63bc-7018-4a56-b212-4d0797a88ca2\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:3;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1775753151,\"delay\":null}', 0, NULL, 1775753151, 1775753151),
(458, 'default', '{\"uuid\":\"bd45c655-5b42-4944-993d-0d212dbb9ad4\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:3;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1775753320,\"delay\":null}', 0, NULL, 1775753320, 1775753320),
(459, 'default', '{\"uuid\":\"95bb2911-fbff-4799-a54c-73ed5cecb1ab\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:3;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1775753525,\"delay\":null}', 0, NULL, 1775753525, 1775753525),
(460, 'default', '{\"uuid\":\"ab52fe1f-63bd-45eb-b656-89dc365e7c07\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":3:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:3;}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1775754006,\"delay\":null}', 0, NULL, 1775754006, 1775754006),
(461, 'default', '{\"uuid\":\"df43977c-3592-427b-aa6c-d5a72e106677\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:3;s:8:\\\"jobOrder\\\";s:8:\\\"ORD-0003\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1775754012,\"delay\":null}', 0, NULL, 1775754012, 1775754012),
(462, 'default', '{\"uuid\":\"507a3888-8c69-4ba6-b5e1-1fc3cb74124e\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:6:\\\"target\\\";s:12:\\\"targetLength\\\";i:3;s:8:\\\"jobOrder\\\";s:8:\\\"ORD-0003\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1775754018,\"delay\":null}', 0, NULL, 1775754018, 1775754018),
(463, 'default', '{\"uuid\":\"812a15fc-786e-44e3-b44c-b0366d460f33\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:15:\\\"setting_updated\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:8:\\\"ORD-0003\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1775754080,\"delay\":null}', 0, NULL, 1775754080, 1775754080),
(464, 'default', '{\"uuid\":\"38271f38-d936-4afd-9edb-444087c6793f\",\"displayName\":\"App\\\\Events\\\\MeasurementUpdated\",\"job\":\"Illuminate\\\\Queue\\\\CallQueuedHandler@call\",\"maxTries\":null,\"maxExceptions\":null,\"failOnTimeout\":false,\"backoff\":null,\"timeout\":null,\"retryUntil\":null,\"data\":{\"commandName\":\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\",\"command\":\"O:38:\\\"Illuminate\\\\Broadcasting\\\\BroadcastEvent\\\":14:{s:5:\\\"event\\\";O:29:\\\"App\\\\Events\\\\MeasurementUpdated\\\":4:{s:13:\\\"currentLength\\\";i:0;s:15:\\\"measurementType\\\";s:10:\\\"non_target\\\";s:12:\\\"targetLength\\\";i:0;s:8:\\\"jobOrder\\\";s:8:\\\"ORD-0003\\\";}s:5:\\\"tries\\\";N;s:7:\\\"timeout\\\";N;s:7:\\\"backoff\\\";N;s:13:\\\"maxExceptions\\\";N;s:10:\\\"connection\\\";N;s:5:\\\"queue\\\";N;s:5:\\\"delay\\\";N;s:11:\\\"afterCommit\\\";N;s:10:\\\"middleware\\\";a:0:{}s:7:\\\"chained\\\";a:0:{}s:15:\\\"chainConnection\\\";N;s:10:\\\"chainQueue\\\";N;s:19:\\\"chainCatchCallbacks\\\";N;}\"},\"createdAt\":1775754347,\"delay\":null}', 0, NULL, 1775754347, 1775754347);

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
-- Table structure for table `kebutuhan_bahan_baku`
--

CREATE TABLE `kebutuhan_bahan_baku` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `jenis_kain_id` bigint(20) UNSIGNED NOT NULL,
  `bahan_baku_id` bigint(20) UNSIGNED NOT NULL,
  `jumlah_per_meter_kain` decimal(10,2) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `komponen_gaji`
--

CREATE TABLE `komponen_gaji` (
  `komponen_gaji_id` int(10) UNSIGNED NOT NULL,
  `nama_komponen` varchar(30) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `komponen_gaji`
--

INSERT INTO `komponen_gaji` (`komponen_gaji_id`, `nama_komponen`, `created_at`, `updated_at`) VALUES
(1, 'Gaji Pegawai', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `laporan_produksi`
--

CREATE TABLE `laporan_produksi` (
  `laporan_produksi_id` int(10) UNSIGNED NOT NULL,
  `jenis_kain_id` bigint(20) UNSIGNED NOT NULL,
  `nama_pegawai` varchar(30) NOT NULL,
  `panjang_kain` decimal(10,2) NOT NULL,
  `jumlah_produksi` int(11) NOT NULL,
  `biaya_produksi` decimal(15,2) NOT NULL DEFAULT 0.00,
  `tanggal` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `manufacturing_jobs`
--

CREATE TABLE `manufacturing_jobs` (
  `manufacturing_job_id` bigint(20) UNSIGNED NOT NULL,
  `job_order` varchar(20) NOT NULL,
  `bahan_baku_id` bigint(20) UNSIGNED DEFAULT NULL,
  `jumlah_bahan_baku` decimal(8,2) NOT NULL DEFAULT 0.00,
  `jenis_kain_id` bigint(20) UNSIGNED DEFAULT NULL,
  `panjang_kain_produksi` decimal(8,2) DEFAULT NULL,
  `status` varchar(255) NOT NULL DEFAULT 'pending',
  `tanggal_mulai` date DEFAULT NULL,
  `tanggal_selesai` date DEFAULT NULL,
  `catatan` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `manufacturing_jobs`
--

INSERT INTO `manufacturing_jobs` (`manufacturing_job_id`, `job_order`, `bahan_baku_id`, `jumlah_bahan_baku`, `jenis_kain_id`, `panjang_kain_produksi`, `status`, `tanggal_mulai`, `tanggal_selesai`, `catatan`, `created_at`, `updated_at`) VALUES
(2, '2', 1, 100.00, 1, 0.00, 'in_progress', '2025-09-29', NULL, NULL, '2025-09-29 04:53:53', '2025-10-31 02:43:47'),
(3, '3', 2, 50.00, 4, 0.00, 'in_progress', '2025-10-13', NULL, NULL, '2025-10-13 04:12:12', '2025-10-30 02:58:17'),
(4, '4', 2, 100.00, 1, 0.00, 'in_progress', '2025-10-13', NULL, NULL, '2025-10-13 04:18:31', '2025-10-31 02:44:55'),
(5, '1', 1, 50.00, 2, 0.00, 'in_progress', '2025-10-13', NULL, NULL, '2025-10-13 04:19:10', '2025-10-30 03:12:09'),
(6, '5', 1, 25.00, 1, 0.00, 'in_progress', '2025-10-15', NULL, NULL, '2025-10-15 03:46:20', '2025-10-30 02:25:04'),
(7, '6', 1, 25.00, 5, 0.00, 'in_progress', '2025-10-30', NULL, NULL, '2025-10-29 23:43:12', '2025-10-30 01:44:03'),
(8, '7', 2, 50.00, 5, 200.00, 'Dalam Pengukuran', '2025-10-30', NULL, NULL, '2025-10-30 00:23:37', '2025-10-31 01:29:33'),
(9, '8', 2, 10.00, 3, 0.00, 'Dalam Pengukuran', '2025-10-31', NULL, NULL, '2025-10-31 01:59:52', '2025-11-01 01:38:45'),
(10, '9', 2, 20.00, 3, 0.00, 'in_progress', '2025-10-31', NULL, NULL, '2025-10-31 02:20:39', '2025-10-31 02:45:48'),
(11, '10', 2, 10.00, 2, 0.00, 'Selesai', '2025-11-01', '2025-11-12', NULL, '2025-11-01 01:47:01', '2025-11-12 02:00:58'),
(12, '11', 2, 10.00, 4, 0.00, 'Selesai', '2025-11-03', '2025-11-05', NULL, '2025-11-03 00:33:37', '2025-11-05 00:09:34'),
(13, '12', 2, 5.00, 2, 0.00, 'Selesai', '2025-11-03', '2025-11-05', NULL, '2025-11-03 00:41:24', '2025-11-05 00:56:32'),
(14, '13', 2, 5.00, 4, 0.00, 'Selesai', '2025-11-03', '2025-11-05', NULL, '2025-11-03 00:47:16', '2025-11-05 00:56:37'),
(15, '15', 2, 5.00, 3, 0.00, 'Selesai', '2025-11-03', '2025-11-05', NULL, '2025-11-03 01:08:26', '2025-11-05 00:56:41'),
(16, '16', 2, 5.00, 3, 0.00, 'Dalam Pengukuran', '2025-11-13', NULL, NULL, '2025-11-13 00:47:01', '2025-11-13 00:47:23'),
(17, '17', 2, 5.00, 4, 0.00, 'Dalam Pengukuran', '2025-11-13', NULL, NULL, '2025-11-13 01:05:45', '2025-11-13 01:05:59'),
(18, '18', 2, 5.00, 1, 0.00, 'Dalam Pengukuran', '2025-11-14', NULL, NULL, '2025-11-14 01:46:04', '2025-11-14 01:46:25'),
(19, '19', 2, 10.00, 8, 0.00, 'Dalam Pengukuran', '2026-01-04', NULL, NULL, '2026-01-03 22:01:07', '2026-01-03 22:01:27'),
(20, '20', 2, 5.00, 9, 0.00, 'Dalam Pengukuran', '2026-01-18', NULL, NULL, '2026-01-18 07:41:43', '2026-01-18 07:42:04'),
(21, '21', 2, 5.00, 4, 0.00, 'Dalam Pengukuran', '2026-01-29', NULL, NULL, '2026-01-29 05:45:32', '2026-01-29 05:47:01'),
(24, 'ORD-0001', 4, 10.00, 5, 0.00, 'Dalam Pengukuran', '2026-02-08', NULL, NULL, '2026-02-08 07:52:58', '2026-03-18 09:35:31'),
(25, 'ORD-0002', 1, 140.00, 5, 0.00, 'in_progress', '2026-02-08', NULL, NULL, '2026-02-08 08:42:04', '2026-02-08 08:42:04'),
(26, 'ORD-0003', 1, 5.00, 3, 0.00, 'Dalam Pengukuran', '2026-04-09', NULL, NULL, '2026-04-09 04:33:59', '2026-04-09 07:59:57');

-- --------------------------------------------------------

--
-- Table structure for table `manufaktur_records`
--

CREATE TABLE `manufaktur_records` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nomor_manufaktur` varchar(10) NOT NULL,
  `bahan_baku_id` bigint(20) UNSIGNED NOT NULL,
  `jumlah_bahan_baku` decimal(8,2) NOT NULL,
  `jenis_kain_id` bigint(20) UNSIGNED NOT NULL,
  `panjang_kain_produksi` decimal(8,2) NOT NULL DEFAULT 0.00,
  `status` varchar(20) NOT NULL DEFAULT 'in_progress',
  `tanggal_mulai` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `manufaktur_records`
--

INSERT INTO `manufaktur_records` (`id`, `nomor_manufaktur`, `bahan_baku_id`, `jumlah_bahan_baku`, `jenis_kain_id`, `panjang_kain_produksi`, `status`, `tanggal_mulai`, `created_at`, `updated_at`) VALUES
(1, '1', 2, 50.00, 3, 0.00, 'in_progress', '2025-10-15', '2025-10-15 03:03:23', '2025-10-15 03:03:23');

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
(4, '2025_06_03_162043_create_jenis_kain_table', 1),
(5, '2025_06_03_200436_create_riwayat_pengukuran_table', 1),
(6, '2025_06_04_153838_create_pengukuran_dengan_target_table', 1),
(7, '2025_06_04_153850_create_pengukuran_non_target_table', 1),
(8, '2025_06_17_133136_create_stok_kain_table', 1),
(9, '2025_06_17_135733_create_komponen_gaji_table', 1),
(10, '2025_06_17_135902_create_laporan_produksi_table', 1),
(11, '2025_06_17_140744_create_pengeluaran_table', 1),
(12, '2025_06_17_142314_create_data_gaji_table', 1),
(13, '2025_06_17_142447_create_erp_table', 1),
(14, '2025_06_24_144829_create_penjualan_table', 1),
(15, '2025_06_30_164430_create_app_settings_table', 1),
(16, '2025_07_09_174443_add_role_to_users_table', 1),
(17, '2025_07_09_181225_create_personal_access_tokens_table', 1),
(18, '2025_07_11_102039_add_harga_per_meter_to_jenis_kain_table', 1),
(19, '2025_07_11_120003_remove_jumlah_kain_from_stok_kain_table', 1),
(20, '2025_07_11_125645_add_harga_jual_per_meter_to_jenis_kain_table', 1),
(21, '2025_07_13_161552_add_measurement_type_to_riwayat_pengukuran_table', 1),
(22, '2025_07_14_075717_create_employee_ids_table', 1),
(23, '2025_07_16_122949_add_user_id_to_pengukuran_tables', 1),
(24, '2025_07_27_074011_add_gaji_calculated_at_to_pengukuran_non_target_table', 1),
(25, '2025_07_27_084348_add_periode_to_data_gaji_table', 1),
(26, '2025_07_27_084907_add_weekly_period_to_data_gaji_table', 1),
(27, '2025_07_27_085421_add_payroll_details_to_data_gaji_table', 1),
(28, '2025_07_27_085651_add_tanggal_gaji_to_data_gaji_table', 1),
(29, '2025_07_27_091156_add_nama_komponen_to_komponen_gaji_table', 1),
(30, '2025_07_27_091610_remove_irrelevant_columns_from_komponen_gaji_table', 1),
(31, '2025_07_27_101923_add_nama_pengukur_payroll_to_data_gaji_table', 1),
(32, '2025_07_27_103753_add_stok_tersedia_to_jenis_kain_table', 1),
(33, '2025_08_13_040641_create_suppliers_table', 2),
(34, '2025_08_13_040945_create_products_table', 2),
(35, '2025_08_13_053848_create_manufacturing_jobs_table', 3),
(38, '2025_08_13_063254_create_bahan_bakus_table', 4),
(40, '2025_08_13_063326_create_perhitungan_prediksis_table', 5),
(41, '2025_08_13_075746_add_jenis_kain_id_to_perhitungan_prediksis_table', 5),
(42, '2025_08_14_074331_add_is_expense_recorded_to_data_gaji_table', 6),
(43, '2025_08_19_083903_add_rasio_konversi_to_jenis_kain_table', 7),
(44, '2025_09_01_104347_create_customers_table', 8),
(45, '2025_09_01_104651_add_customer_id_to_penjualan_table', 9),
(46, '2025_09_03_094148_add_biaya_produksi_to_laporan_produksi_table', 10),
(47, '2025_09_06_092639_create_produksi_forecasts_table', 11),
(48, '2025_09_06_110221_create_bahan_baku_table', 12),
(49, '2025_09_06_110245_create_kebutuhan_bahan_baku_table', 12),
(50, '2025_09_14_165514_add_telepon_to_customers_table', 13),
(51, '2025_09_15_084510_add_customer_id_to_pengukuran_dengan_target_table', 14),
(52, '2025_09_15_084731_remove_nama_pengukur_from_pengukuran_dengan_target_table', 15),
(53, '2025_09_17_101414_create_riwayat_gajis_table', 16),
(54, '2025_09_20_075351_update_manufacturing_jobs_table', 17),
(55, '2025_09_20_084629_update_jenis_kain_table_for_erp', 18),
(56, '2025_09_20_111917_add_manufacturing_job_id_to_pengukuran_non_target_table', 19),
(57, '2025_09_29_101648_modify_jenis_kain_in_manufacturing_jobs_table', 20),
(58, '2025_10_01_102048_add_purchase_price_to_bahan_baku_table', 21),
(63, '2025_10_01_103406_add_cost_fields_to_bahan_baku_table', 22),
(64, '2025_10_02_085028_create_riwayat_penerimaan_bahans_table', 22),
(65, '2025_10_02_094318_add_nama_pembeli_to_riwayat_pengukuran_table', 23),
(66, '2025_10_03_090723_add_kategori_to_pengeluaran_table', 24),
(67, '2025_10_13_104302_add_rasio_konversi_to_jenis_kain_table', 25),
(68, '2025_10_15_093855_create_manufaktur_records_table', 26),
(69, '2025_10_15_101640_add_manufaktur_record_id_to_pengukuran_non_target_table', 27),
(70, '2025_11_12_094241_add_paid_at_to_pengukuran_non_target_table', 28),
(71, '2026_02_08_145920_add_stok_minimum_to_bahan_baku_table', 29);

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
-- Table structure for table `pengeluaran`
--

CREATE TABLE `pengeluaran` (
  `pengeluaran_id` bigint(20) UNSIGNED NOT NULL,
  `deskripsi` varchar(255) NOT NULL,
  `jumlah` decimal(10,2) NOT NULL,
  `kategori` varchar(50) DEFAULT NULL,
  `tanggal` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pengeluaran`
--

INSERT INTO `pengeluaran` (`pengeluaran_id`, `deskripsi`, `jumlah`, `kategori`, `tanggal`, `created_at`, `updated_at`) VALUES
(2, 'Pembayaran Gaji Periode 11 Aug 2025 s.d. 14 Aug 2025', 625000.00, NULL, '2025-08-14', '2025-08-14 00:45:23', '2025-08-14 00:45:23'),
(3, 'Pembayaran Gaji Periode 04 Aug 2025 s.d. 14 Aug 2025', 804100.00, NULL, '2025-08-14', '2025-08-14 00:49:51', '2025-08-14 00:49:51'),
(4, 'Pembayaran Gaji Periode 18 Aug 2025 s.d. 19 Aug 2025', 40000.00, NULL, '2025-08-19', '2025-08-19 02:32:41', '2025-08-19 02:32:41'),
(5, 'Pembayaran Gaji Periode 15 Sep 2025 s.d. 20 Sep 2025', 320000.00, NULL, '2025-09-20', '2025-09-20 04:18:43', '2025-09-20 04:18:43'),
(6, 'Pembelian Bahan Baku: Katun 20/2 hitam (50 kg)', 2350000.00, 'Pembelian Bahan Baku', '2025-10-03', '2025-10-03 02:07:56', '2025-10-03 02:07:56'),
(7, 'Pembelian Bahan Baku: Katun 20/2 hitam (50 kg)', 2350000.00, 'Pembelian Bahan Baku', '2025-10-03', '2025-10-03 02:11:20', '2025-10-03 02:11:20'),
(8, 'Pembelian Bahan Baku: Benang Katun 20/2 (20 kg)', 660000.00, 'Pembelian Bahan Baku', '2025-10-03', '2025-10-03 02:12:22', '2025-10-03 02:12:22'),
(9, 'Pembayaran Gaji Periode 04 Jan 2026 s.d. 04 Jan 2026', 166240.00, NULL, '2026-01-04', '2026-01-03 21:38:42', '2026-01-03 21:38:42'),
(10, 'Pembayaran Gaji Periode 18 Jan 2026 s.d. 18 Jan 2026', 121238.00, NULL, '2026-01-18', '2026-01-18 07:53:54', '2026-01-18 07:53:54'),
(11, 'Pembelian Bahan Baku: Katun 20/2 (50 kg)', 1650000.00, 'Pembelian Bahan Baku', '2026-01-18', '2026-01-18 07:58:18', '2026-01-18 07:58:18'),
(13, 'Pembelian Bahan Baku: Katun 20 s hitam (50 kg)', 2000000.00, 'Pembelian Bahan Baku', '2026-01-18', '2026-01-18 08:12:27', '2026-01-18 08:12:27'),
(15, 'Pembelian Awal Bahan Baku: Benang Katun (11 kg)', 110000.00, 'Pembelian Bahan Baku', '2026-01-18', '2026-01-18 08:24:54', '2026-01-18 08:24:54'),
(16, 'Pembelian Awal Bahan Baku: Benang Katun (12 kg)', 120000.00, 'Pembelian Bahan Baku', '2026-01-18', '2026-01-18 08:38:47', '2026-01-18 08:38:47');

-- --------------------------------------------------------

--
-- Table structure for table `pengukuran_dengan_target`
--

CREATE TABLE `pengukuran_dengan_target` (
  `pengukuran_dengan_target_id` bigint(20) UNSIGNED NOT NULL,
  `users_id` bigint(20) UNSIGNED DEFAULT NULL,
  `jenis_kain_id` bigint(20) UNSIGNED NOT NULL,
  `customers_id` bigint(20) UNSIGNED DEFAULT NULL,
  `target_meter` decimal(10,2) NOT NULL,
  `tanggal` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pengukuran_dengan_target`
--

INSERT INTO `pengukuran_dengan_target` (`pengukuran_dengan_target_id`, `users_id`, `jenis_kain_id`, `customers_id`, `target_meter`, `tanggal`, `created_at`, `updated_at`) VALUES
(1, NULL, 1, NULL, 2.00, '2025-08-07', '2025-08-07 05:24:52', '2025-08-07 05:24:52'),
(2, NULL, 2, NULL, 5.00, '2025-08-08', '2025-08-08 06:50:59', '2025-08-08 06:50:59'),
(3, NULL, 2, NULL, 2.00, '2025-08-08', '2025-08-08 06:52:31', '2025-08-08 06:52:31'),
(4, NULL, 4, NULL, 5.00, '2025-08-11', '2025-08-10 21:05:28', '2025-08-10 21:05:28'),
(5, NULL, 2, NULL, 5.00, '2025-08-11', '2025-08-10 21:29:09', '2025-08-10 21:29:09'),
(6, NULL, 5, NULL, 2.00, '2025-08-28', '2025-08-28 00:30:43', '2025-08-28 00:30:43'),
(7, NULL, 5, 1, 5.00, '2025-09-15', '2025-09-15 01:48:19', '2025-09-15 01:48:19'),
(8, NULL, 3, 1, 5.00, '2025-09-20', '2025-09-20 04:50:31', '2025-09-20 04:50:31'),
(9, NULL, 1, 1, 5.00, '2025-09-20', '2025-09-20 05:06:47', '2025-09-20 05:06:47'),
(10, NULL, 3, 1, 5.00, '2025-09-20', '2025-09-20 05:26:49', '2025-09-20 05:26:49'),
(11, NULL, 1, 1, 5.00, '2025-09-20', '2025-09-20 05:38:11', '2025-09-20 05:38:11'),
(12, NULL, 2, 4, 3.00, '2025-09-20', '2025-09-20 05:39:49', '2025-09-20 05:39:49'),
(13, NULL, 2, 4, 15.00, '2025-09-20', '2025-09-20 06:34:35', '2025-09-20 06:34:35'),
(14, NULL, 1, 4, 110.00, '2025-10-02', '2025-10-02 03:35:37', '2025-10-02 03:35:37'),
(15, NULL, 1, 1, 2.00, '2025-10-02', '2025-10-02 03:40:14', '2025-10-02 03:40:14'),
(16, NULL, 1, 1, 2.00, '2025-10-02', '2025-10-02 03:41:03', '2025-10-02 03:41:03'),
(17, NULL, 1, 4, 2.00, '2025-10-02', '2025-10-02 03:53:07', '2025-10-02 03:53:07'),
(18, NULL, 1, 1, 105.00, '2025-10-02', '2025-10-02 03:53:55', '2025-10-02 03:53:55'),
(19, NULL, 2, 4, 20.00, '2025-11-12', '2025-11-12 02:01:38', '2025-11-12 02:01:38'),
(20, NULL, 2, 4, 5.00, '2025-11-12', '2025-11-12 02:09:45', '2025-11-12 02:09:45'),
(21, NULL, 2, 4, 3.00, '2025-11-12', '2025-11-12 02:10:53', '2025-11-12 02:10:53'),
(22, NULL, 2, 4, 3.00, '2025-11-12', '2025-11-12 02:21:04', '2025-11-12 02:21:04'),
(23, NULL, 2, 4, 4.00, '2025-11-12', '2025-11-12 02:22:05', '2025-11-12 02:22:05'),
(24, NULL, 1, 1, 3.00, '2025-11-12', '2025-11-12 02:25:57', '2025-11-12 02:25:57'),
(25, NULL, 1, 1, 5.00, '2025-11-14', '2025-11-14 01:49:06', '2025-11-14 01:49:06'),
(26, NULL, 9, 1, 5.00, '2026-01-18', '2026-01-18 07:46:30', '2026-01-18 07:46:30'),
(27, NULL, 3, 4, 7.00, '2026-01-18', '2026-01-18 07:47:17', '2026-01-18 07:47:17'),
(28, NULL, 5, 5, 10.00, '2026-01-18', '2026-01-18 07:48:46', '2026-01-18 07:48:46'),
(29, NULL, 2, 6, 10.00, '2026-01-18', '2026-01-18 07:50:40', '2026-01-18 07:50:40'),
(30, NULL, 2, 6, 10.00, '2026-01-18', '2026-01-18 07:51:27', '2026-01-18 07:51:27'),
(31, NULL, 3, 6, 5.00, '2026-01-29', '2026-01-29 03:16:35', '2026-01-29 03:16:35'),
(32, NULL, 3, 5, 1.00, '2026-01-29', '2026-01-29 03:22:13', '2026-01-29 03:22:13'),
(33, NULL, 2, 1, 1.00, '2026-01-29', '2026-01-29 03:22:53', '2026-01-29 03:22:53'),
(34, NULL, 2, 5, 1.00, '2026-01-29', '2026-01-29 03:23:36', '2026-01-29 03:23:36'),
(35, NULL, 1, 4, 3.00, '2026-01-29', '2026-01-29 03:48:43', '2026-01-29 03:48:43'),
(36, NULL, 1, 1, 3.00, '2026-01-29', '2026-01-29 03:49:52', '2026-01-29 03:49:52'),
(37, NULL, 4, 4, 10.00, '2026-01-29', '2026-01-29 04:31:46', '2026-01-29 04:31:46'),
(38, NULL, 4, 1, 10.00, '2026-01-29', '2026-01-29 04:32:35', '2026-01-29 04:32:35'),
(39, NULL, 2, 6, 10.00, '2026-01-29', '2026-01-29 04:37:31', '2026-01-29 04:37:31'),
(40, NULL, 2, 4, 10.00, '2026-01-29', '2026-01-29 04:38:37', '2026-01-29 04:38:37'),
(41, NULL, 2, 5, 10.00, '2026-01-29', '2026-01-29 04:40:44', '2026-01-29 04:40:44'),
(42, NULL, 2, 4, 1.00, '2026-01-29', '2026-01-29 04:53:22', '2026-01-29 04:53:22'),
(43, NULL, 2, 1, 1.00, '2026-01-29', '2026-01-29 05:08:10', '2026-01-29 05:08:10'),
(44, NULL, 2, 4, 1.00, '2026-01-29', '2026-01-29 05:13:35', '2026-01-29 05:13:35'),
(45, NULL, 3, 5, 1.00, '2026-01-29', '2026-01-29 05:14:22', '2026-01-29 05:14:22'),
(46, NULL, 3, 4, 5.00, '2026-01-29', '2026-01-29 05:17:54', '2026-01-29 05:17:54'),
(47, NULL, 3, 5, 5.00, '2026-01-29', '2026-01-29 05:29:16', '2026-01-29 05:29:16'),
(48, NULL, 3, 6, 3.00, '2026-01-29', '2026-01-29 05:37:04', '2026-01-29 05:37:04'),
(49, NULL, 3, 4, 3.00, '2026-04-09', '2026-04-09 08:24:29', '2026-04-09 08:24:29'),
(50, NULL, 3, 5, 3.00, '2026-04-09', '2026-04-09 08:30:11', '2026-04-09 08:30:11'),
(51, NULL, 3, 4, 3.00, '2026-04-09', '2026-04-09 09:05:44', '2026-04-09 09:05:44'),
(52, NULL, 3, 5, 3.00, '2026-04-09', '2026-04-09 09:41:46', '2026-04-09 09:41:46'),
(53, NULL, 3, 4, 3.00, '2026-04-09', '2026-04-09 09:45:50', '2026-04-09 09:45:50'),
(54, NULL, 3, 4, 3.00, '2026-04-09', '2026-04-09 09:48:40', '2026-04-09 09:48:40'),
(55, NULL, 3, 4, 3.00, '2026-04-09', '2026-04-09 09:52:05', '2026-04-09 09:52:05'),
(56, NULL, 3, 5, 3.00, '2026-04-09', '2026-04-09 10:00:06', '2026-04-09 10:00:06');

-- --------------------------------------------------------

--
-- Table structure for table `pengukuran_non_target`
--

CREATE TABLE `pengukuran_non_target` (
  `pengukuran_non_target_id` bigint(20) UNSIGNED NOT NULL,
  `users_id` bigint(20) UNSIGNED NOT NULL,
  `nama_pengukur` varchar(30) DEFAULT NULL,
  `jenis_kain_id` bigint(20) UNSIGNED NOT NULL,
  `panjang_kain_aktual` decimal(10,2) NOT NULL DEFAULT 0.00,
  `paid_at` timestamp NULL DEFAULT NULL,
  `tanggal` date NOT NULL,
  `gaji_calculated_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `manufacturing_job_id` bigint(20) UNSIGNED DEFAULT NULL,
  `manufaktur_record_id` bigint(20) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `pengukuran_non_target`
--

INSERT INTO `pengukuran_non_target` (`pengukuran_non_target_id`, `users_id`, `nama_pengukur`, `jenis_kain_id`, `panjang_kain_aktual`, `paid_at`, `tanggal`, `gaji_calculated_at`, `created_at`, `updated_at`, `manufacturing_job_id`, `manufaktur_record_id`) VALUES
(1, 5, 'pegawai 1', 1, 0.00, NULL, '2025-08-07', NULL, '2025-08-07 01:52:05', '2025-08-07 01:52:05', NULL, NULL),
(2, 3, 'pegawai 1', 1, 10.21, NULL, '2025-08-07', '2025-08-07 02:07:44', '2025-08-07 01:52:14', '2025-08-07 02:07:44', NULL, NULL),
(3, 6, 'pegawai 2', 1, 0.00, NULL, '2025-08-07', NULL, '2025-08-07 01:54:00', '2025-08-07 01:54:00', NULL, NULL),
(4, 3, 'pegawai 2', 1, 7.70, NULL, '2025-08-07', '2025-08-07 02:07:44', '2025-08-07 01:54:24', '2025-08-07 02:07:44', NULL, NULL),
(6, 6, 'pegawai 2', 1, 0.00, NULL, '2025-08-07', NULL, '2025-08-07 04:15:33', '2025-08-07 04:15:33', NULL, NULL),
(7, 3, 'pegawai 2', 1, 3.48, NULL, '2025-08-07', NULL, '2025-08-07 04:15:41', '2025-08-07 04:17:55', NULL, NULL),
(8, 6, 'pegawai 2', 1, 0.00, NULL, '2025-08-07', NULL, '2025-08-07 04:17:42', '2025-08-07 04:17:42', NULL, NULL),
(9, 6, 'pegawai 2', 1, 0.00, NULL, '2025-08-07', NULL, '2025-08-07 04:58:07', '2025-08-07 04:58:07', NULL, NULL),
(10, 3, 'pegawai 2', 1, 10.00, NULL, '2025-08-07', NULL, '2025-08-07 04:58:11', '2025-08-07 04:58:54', NULL, NULL),
(11, 6, 'pegawai 2', 2, 0.00, NULL, '2025-08-07', NULL, '2025-08-07 05:22:07', '2025-08-07 05:22:07', NULL, NULL),
(12, 3, 'pegawai 2', 2, 17.00, NULL, '2025-08-07', NULL, '2025-08-07 05:22:10', '2025-08-07 05:22:50', NULL, NULL),
(13, 5, 'pegawai 1', 2, 0.00, NULL, '2025-08-08', NULL, '2025-08-08 06:43:16', '2025-08-08 06:43:16', NULL, NULL),
(14, 3, 'pegawai 1', 2, 108.45, NULL, '2025-08-08', NULL, '2025-08-08 06:43:31', '2025-08-08 06:48:41', NULL, NULL),
(15, 6, 'pegawai 2', 4, 0.00, NULL, '2025-08-11', NULL, '2025-08-10 21:02:04', '2025-08-10 21:02:04', NULL, NULL),
(16, 3, 'pegawai 2', 4, 25.00, NULL, '2025-08-11', '2025-08-14 00:17:50', '2025-08-10 21:02:22', '2025-08-14 00:17:50', NULL, NULL),
(17, 5, 'pegawai 1', 5, 0.00, NULL, '2025-08-19', NULL, '2025-08-19 02:29:21', '2025-08-19 02:29:21', NULL, NULL),
(18, 3, 'pegawai 1', 5, 10.00, NULL, '2025-08-19', '2025-08-19 02:32:18', '2025-08-19 02:29:26', '2025-08-19 02:32:18', NULL, NULL),
(19, 3, 'Manajer Produksi', 3, 8.00, NULL, '2025-08-23', NULL, '2025-08-23 04:27:57', '2025-08-23 04:28:49', NULL, NULL),
(20, 3, 'Manajer Produksi', 3, 8.37, NULL, '2025-08-23', NULL, '2025-08-23 04:34:42', '2025-08-23 04:35:26', NULL, NULL),
(21, 4, 'operator pengukuran', 5, 0.00, NULL, '2025-08-23', NULL, '2025-08-23 04:38:07', '2025-08-23 04:38:07', NULL, NULL),
(22, 3, 'operator pengukuran', 5, 4.71, NULL, '2025-08-23', NULL, '2025-08-23 04:38:15', '2025-08-23 04:38:37', NULL, NULL),
(23, 4, 'operator pengukuran', 3, 0.00, NULL, '2025-08-23', NULL, '2025-08-23 04:43:31', '2025-08-23 04:43:31', NULL, NULL),
(24, 3, 'operator pengukuran', 3, 2.46, NULL, '2025-08-23', NULL, '2025-08-23 04:43:37', '2025-08-23 04:43:54', NULL, NULL),
(25, 3, 'operator pengukuran', 3, 1.81, NULL, '2025-08-23', NULL, '2025-08-23 04:45:44', '2025-08-23 04:45:54', NULL, NULL),
(26, 5, 'pegawai 1', 5, 0.00, NULL, '2025-08-23', NULL, '2025-08-23 05:06:50', '2025-08-23 05:06:50', NULL, NULL),
(27, 3, 'pegawai 1', 5, 11.00, NULL, '2025-08-23', NULL, '2025-08-23 05:06:57', '2025-08-23 05:07:48', NULL, NULL),
(28, 6, 'pegawai 2', 3, 0.00, NULL, '2025-09-06', NULL, '2025-09-06 06:48:17', '2025-09-06 06:48:17', NULL, NULL),
(29, 3, 'pegawai 2', 3, 2.47, NULL, '2025-10-01', NULL, '2025-09-06 06:49:52', '2025-10-01 04:15:52', NULL, NULL),
(30, 5, 'pegawai 1', 1, 0.00, NULL, '2025-09-06', NULL, '2025-09-06 06:58:50', '2025-09-06 06:58:50', NULL, NULL),
(31, 3, 'pegawai 1', 1, 8.82, NULL, '2025-09-15', '2025-09-20 03:42:58', '2025-09-06 06:59:02', '2025-09-20 03:42:58', NULL, NULL),
(32, 9, 'operator pengukuran 2', 3, 0.00, NULL, '2025-08-08', NULL, '2025-08-08 00:32:13', '2025-08-08 00:32:13', NULL, NULL),
(33, 5, 'pegawai 1', 5, 0.00, NULL, '2025-09-08', NULL, '2025-09-08 01:05:25', '2025-09-08 01:05:25', NULL, NULL),
(34, 3, 'pegawai 1', 5, 6.44, NULL, '2025-10-31', NULL, '2025-09-08 01:05:32', '2025-10-31 03:31:50', 8, NULL),
(35, 4, 'operator pengukuran', 5, 0.00, NULL, '2025-09-14', NULL, '2025-09-14 12:47:32', '2025-09-14 12:47:32', NULL, NULL),
(36, 4, 'operator pengukuran', 5, 0.00, NULL, '2025-09-15', NULL, '2025-09-15 01:46:12', '2025-09-15 01:46:12', NULL, NULL),
(37, 5, 'pegawai 1', 5, 0.00, NULL, '2025-09-15', NULL, '2025-09-15 02:09:18', '2025-09-15 02:09:18', NULL, NULL),
(38, 5, 'pegawai 1', 1, 0.00, NULL, '2025-09-15', NULL, '2025-09-15 02:18:13', '2025-09-15 02:18:13', NULL, NULL),
(39, 5, 'pegawai 1', 1, 0.00, NULL, '2025-09-20', NULL, '2025-09-20 03:52:25', '2025-09-20 03:52:25', NULL, NULL),
(40, 3, 'pegawai 1', 1, 80.00, NULL, '2025-09-20', '2025-09-20 04:12:37', '2025-09-20 04:00:00', '2025-09-20 04:12:37', NULL, NULL),
(41, 5, 'pegawai 1', 3, 0.00, NULL, '2025-10-01', NULL, '2025-10-01 04:15:20', '2025-10-01 04:15:20', NULL, NULL),
(42, 5, 'pegawai 1', 1, 0.00, NULL, '2025-10-02', NULL, '2025-10-02 03:19:01', '2025-10-02 03:19:01', NULL, NULL),
(43, 3, 'pegawai 1', 1, 1.35, NULL, '2025-10-02', NULL, '2025-10-02 03:25:07', '2025-10-02 03:25:21', NULL, NULL),
(44, 3, 'pegawai 1', 1, 150.00, NULL, '2025-10-02', NULL, '2025-10-02 03:30:23', '2025-10-02 03:35:10', NULL, NULL),
(45, 5, 'pegawai 1', 1, 0.00, NULL, '2025-10-13', NULL, '2025-10-13 05:07:57', '2025-10-13 05:07:57', NULL, NULL),
(46, 3, 'pegawai 1', 1, 120.00, NULL, '2025-10-13', NULL, '2025-10-13 05:08:28', '2025-10-13 05:11:33', NULL, NULL),
(48, 3, 'pegawai 2', 1, 2.61, NULL, '2025-10-13', NULL, '2025-10-13 06:11:38', '2025-10-13 06:11:52', NULL, NULL),
(49, 3, 'pegawai 2', 1, 2.21, NULL, '2025-10-13', NULL, '2025-10-13 06:12:43', '2025-10-13 06:12:54', NULL, NULL),
(50, 3, 'pegawai 2', 1, 4.42, NULL, '2025-10-13', NULL, '2025-10-13 06:14:12', '2025-10-13 06:14:32', NULL, NULL),
(51, 3, 'pegawai 2', 1, 20.00, NULL, '2025-10-13', NULL, '2025-10-13 06:20:39', '2025-10-13 06:21:35', NULL, NULL),
(52, 3, 'pegawai 1', 1, 10.00, NULL, '2025-10-13', NULL, '2025-10-13 06:32:15', '2025-10-13 06:32:56', NULL, NULL),
(54, 3, 'pegawai 1', 2, 10.00, NULL, '2025-10-13', NULL, '2025-10-13 06:59:41', '2025-10-13 07:00:17', NULL, NULL),
(55, 3, 'pegawai 1', 2, 130.00, NULL, '2025-10-14', NULL, '2025-10-14 02:46:00', '2025-10-14 02:49:17', NULL, NULL),
(57, 3, 'pegawai 2', 4, 5.67, NULL, '2025-10-14', NULL, '2025-10-14 03:12:26', '2025-10-14 03:12:44', NULL, NULL),
(58, 3, 'pegawai 2', 4, 3.46, NULL, '2025-10-14', NULL, '2025-10-14 04:11:55', '2025-10-14 04:12:08', NULL, NULL),
(59, 3, 'pegawai 2', 4, 10.00, NULL, '2025-10-15', NULL, '2025-10-15 01:58:49', '2025-10-15 01:59:17', NULL, NULL),
(60, 3, 'pegawai 2', 4, 0.75, NULL, '2025-10-15', NULL, '2025-10-15 02:23:27', '2025-10-15 02:23:35', NULL, NULL),
(61, 3, 'pegawai 2', 4, 40.00, NULL, '2025-10-15', NULL, '2025-10-15 02:29:23', '2025-10-15 02:30:42', NULL, NULL),
(62, 3, 'pegawai 2', 3, 33.90, NULL, '2025-10-15', NULL, '2025-10-15 03:30:50', '2025-10-15 03:31:46', NULL, NULL),
(65, 3, 'pegawai 1', 1, 10.00, NULL, '2025-10-30', NULL, '2025-10-30 00:21:14', '2025-10-30 00:21:44', NULL, NULL),
(66, 3, 'pegawai 2', 5, 10.00, NULL, '2025-10-30', NULL, '2025-10-30 01:44:27', '2025-10-30 01:46:03', NULL, NULL),
(67, 3, 'pegawai 2', 5, 50.00, NULL, '2025-10-30', NULL, '2025-10-30 01:56:28', '2025-10-30 01:57:44', NULL, NULL),
(68, 3, 'pegawai 2', 4, 20.00, NULL, '2025-10-30', NULL, '2025-10-30 03:01:33', '2025-10-30 03:02:10', NULL, NULL),
(69, 3, 'pegawai 2', 5, 50.00, NULL, '2025-10-30', NULL, '2025-10-30 03:09:26', '2025-10-30 03:10:41', NULL, NULL),
(70, 3, 'pegawai 2', 2, 10.00, NULL, '2025-10-30', NULL, '2025-10-30 03:12:18', '2025-10-30 03:12:44', NULL, NULL),
(71, 3, 'pegawai 2', 5, 10.00, NULL, '2025-10-31', NULL, '2025-10-31 01:00:10', '2025-10-31 01:00:35', NULL, NULL),
(72, 3, 'pegawai 2', 5, 5.00, NULL, '2025-10-31', NULL, '2025-10-31 01:07:24', '2025-10-31 01:07:46', NULL, NULL),
(73, 3, 'pegawai 2', 5, 2.32, NULL, '2025-10-31', NULL, '2025-10-31 01:37:58', '2025-10-31 01:38:09', NULL, NULL),
(74, 3, 'pegawai 2', 5, 3.92, NULL, '2025-10-31', NULL, '2025-10-31 01:59:14', '2025-10-31 01:59:27', NULL, NULL),
(76, 3, 'pegawai 2', 3, 10.00, NULL, '2025-10-31', NULL, '2025-10-31 02:02:55', '2025-10-31 02:03:17', NULL, NULL),
(77, 3, 'pegawai 2', 5, 7.86, NULL, '2025-10-31', NULL, '2025-10-31 02:12:42', '2025-10-31 02:12:58', NULL, NULL),
(78, 3, 'pegawai 2', 3, 3.73, NULL, '2025-10-31', NULL, '2025-10-31 02:21:11', '2025-10-31 02:21:21', NULL, NULL),
(79, 3, 'pegawai 2', 3, 3.29, NULL, '2025-10-31', NULL, '2025-10-31 02:43:10', '2025-10-31 02:43:21', NULL, NULL),
(80, 3, 'pegawai 2', 1, 5.61, NULL, '2025-10-31', NULL, '2025-10-31 02:43:57', '2025-10-31 02:44:10', NULL, NULL),
(82, 3, 'pegawai 2', 1, 5.59, NULL, '2025-10-31', NULL, '2025-10-31 02:45:02', '2025-10-31 02:45:13', NULL, NULL),
(84, 3, 'pegawai 2', 3, 8.42, NULL, '2025-10-31', NULL, '2025-10-31 02:45:57', '2025-10-31 02:46:14', NULL, NULL),
(85, 3, 'pegawai 1', 3, 4.34, NULL, '2025-10-31', NULL, '2025-10-31 02:57:53', '2025-10-31 02:58:27', NULL, NULL),
(86, 3, 'pegawai 1', 3, 5.66, NULL, '2025-10-31', NULL, '2025-10-31 03:05:03', '2025-10-31 03:05:19', NULL, NULL),
(87, 3, 'pegawai 1', 5, 4.30, NULL, '2025-10-31', NULL, '2025-10-31 03:07:19', '2025-10-31 03:07:33', NULL, NULL),
(88, 3, 'pegawai 1', 3, 3.06, NULL, '2025-10-31', NULL, '2025-10-31 03:11:04', '2025-10-31 03:11:15', NULL, NULL),
(89, 3, 'pegawai 1', 3, 3.11, NULL, '2025-10-31', NULL, '2025-10-31 03:29:59', '2025-10-31 03:30:10', NULL, NULL),
(90, 3, 'pegawai 2', 3, 3.13, NULL, '2025-10-31', NULL, '2025-10-31 03:41:08', '2025-10-31 03:41:17', NULL, NULL),
(91, 3, 'pegawai 2', 3, 4.61, NULL, '2025-10-31', NULL, '2025-10-31 03:42:46', '2025-10-31 03:43:00', NULL, NULL),
(92, 6, 'pegawai 2', 3, 20.36, NULL, '2025-11-05', NULL, '2025-11-01 01:38:45', '2025-11-05 01:50:22', 9, NULL),
(93, 6, 'pegawai 2', 2, 25.40, NULL, '2025-11-05', NULL, '2025-11-01 01:47:16', '2025-11-05 01:25:13', 11, NULL),
(94, 5, 'pegawai 1', 4, 163.72, NULL, '2025-11-03', NULL, '2025-11-03 00:33:54', '2025-11-03 00:37:20', 12, NULL),
(95, 5, 'pegawai 1', 2, 45.66, NULL, '2025-11-03', NULL, '2025-11-03 00:41:43', '2025-11-03 00:43:00', 13, NULL),
(96, 5, 'pegawai 1', 4, 46.80, NULL, '2025-11-03', NULL, '2025-11-03 00:47:34', '2025-11-03 00:49:33', 14, NULL),
(97, 5, 'pegawai 1', 3, 42.76, NULL, '2025-11-03', NULL, '2025-11-03 01:08:44', '2025-11-03 01:11:26', 15, NULL),
(98, 3, 'Admin Pengukuran', 2, 10.41, NULL, '2025-11-05', NULL, '2025-11-05 02:02:53', '2025-11-05 02:03:19', 11, NULL),
(99, 3, 'Admin Pengukuran', 2, 5.27, NULL, '2025-11-05', NULL, '2025-11-05 02:06:33', '2025-11-05 02:06:49', 11, NULL),
(100, 3, 'Admin Pengukuran', 2, 83.60, NULL, '2025-11-12', NULL, '2025-11-05 02:50:04', '2025-11-12 02:00:44', 11, NULL),
(101, 3, 'pegawai 2', 5, 15.44, NULL, '2025-11-12', NULL, '2025-11-12 03:00:53', '2025-11-12 03:01:46', 8, NULL),
(102, 3, 'pegawai 1', 5, 10.02, NULL, '2025-11-12', NULL, '2025-11-12 03:02:25', '2025-11-12 03:02:54', 8, NULL),
(103, 5, 'pegawai 1', 3, 10.00, NULL, '2025-11-13', NULL, '2025-11-13 00:47:23', '2025-11-13 00:48:02', 16, NULL),
(104, 3, 'pegawai 1', 3, 5.00, NULL, '2025-11-13', NULL, '2025-11-13 00:48:26', '2025-11-13 00:48:42', 16, NULL),
(105, 3, 'pegawai 1', 3, 10.00, NULL, '2025-11-13', NULL, '2025-11-13 00:50:15', '2025-11-13 00:50:50', 16, NULL),
(106, 3, 'pegawai 2', 3, 10.00, NULL, '2025-11-13', NULL, '2025-11-13 00:57:10', '2025-11-13 00:57:43', 16, NULL),
(107, 3, 'pegawai 2', 3, 17.11, NULL, '2026-01-04', NULL, '2025-11-13 00:58:16', '2026-01-03 21:58:31', 16, NULL),
(108, 6, 'pegawai 2', 4, 7.00, NULL, '2025-11-13', NULL, '2025-11-13 01:05:59', '2025-11-13 01:06:30', 17, NULL),
(109, 3, 'pegawai 2', 4, 3.00, NULL, '2025-11-13', NULL, '2025-11-13 01:06:55', '2025-11-13 01:07:12', 17, NULL),
(110, 3, 'pegawai 2', 4, 6.00, NULL, '2025-11-13', NULL, '2025-11-13 01:13:26', '2025-11-13 01:14:04', 17, NULL),
(111, 3, 'pegawai 2', 4, 19.00, NULL, '2025-11-13', NULL, '2025-11-13 01:14:32', '2025-11-13 01:20:01', 17, NULL),
(112, 6, 'pegawai 2', 1, 41.56, '2026-01-03 21:38:14', '2026-01-04', NULL, '2025-11-14 01:46:25', '2026-01-03 21:38:14', 18, NULL),
(113, 5, 'pegawai 1', 8, 34.73, '2026-01-18 07:53:18', '2026-01-18', NULL, '2026-01-03 22:01:27', '2026-01-18 07:53:18', 19, NULL),
(114, 6, 'pegawai 2', 9, 25.10, '2026-01-18 07:53:18', '2026-01-18', NULL, '2026-01-18 07:42:04', '2026-01-18 07:53:18', 20, NULL),
(115, 3, 'pegawai 1', 8, 2.12, NULL, '2026-01-29', NULL, '2026-01-21 03:43:08', '2026-01-29 02:44:45', 19, NULL),
(116, 3, 'pegawai 1', 9, 0.00, NULL, '2026-01-29', NULL, '2026-01-29 02:53:40', '2026-01-29 02:58:44', 20, NULL),
(117, 5, 'pegawai 1', 4, 24.51, NULL, '2026-01-29', NULL, '2026-01-29 05:47:01', '2026-01-29 06:01:54', 21, NULL),
(118, 5, 'pegawai 1', 4, 0.00, NULL, '2026-03-18', NULL, '2026-03-18 09:35:31', '2026-03-18 09:35:31', 24, NULL),
(119, 5, NULL, 3, 0.00, NULL, '2026-04-09', NULL, '2026-04-09 07:55:06', '2026-04-09 07:55:06', 26, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `penjualan`
--

CREATE TABLE `penjualan` (
  `penjualan_id` bigint(20) UNSIGNED NOT NULL,
  `users_id` bigint(20) UNSIGNED DEFAULT NULL,
  `jenis_kain_id` bigint(20) UNSIGNED NOT NULL,
  `customers_id` bigint(20) UNSIGNED DEFAULT NULL,
  `panjang_kain` decimal(10,2) NOT NULL,
  `jumlah_roll` int(11) NOT NULL,
  `harga_jual` decimal(10,2) NOT NULL,
  `total_harga_jual` decimal(10,2) NOT NULL,
  `tanggal_penjualan` date NOT NULL,
  `nama_pembeli` varchar(30) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `penjualan`
--

INSERT INTO `penjualan` (`penjualan_id`, `users_id`, `jenis_kain_id`, `customers_id`, `panjang_kain`, `jumlah_roll`, `harga_jual`, `total_harga_jual`, `tanggal_penjualan`, `nama_pembeli`, `created_at`, `updated_at`) VALUES
(3, 3, 1, NULL, 2.00, 1, 20000.00, 40000.00, '2025-08-07', 'Umum', '2025-08-07 05:27:56', '2025-08-07 05:47:41'),
(4, 3, 2, NULL, 5.00, 1, 25000.00, 125000.00, '2025-08-08', 'Umum', '2025-08-08 06:51:35', '2025-08-10 21:01:36'),
(5, 3, 2, NULL, 2.00, 1, 25000.00, 50000.00, '2025-08-08', 'Umum', '2025-08-08 06:52:48', '2025-08-10 21:01:40'),
(6, 3, 4, NULL, 5.00, 1, 35000.00, 175000.00, '2025-08-11', 'Umum', '2025-08-10 21:05:52', '2025-08-10 21:09:12'),
(7, 3, 2, NULL, 5.00, 1, 25000.00, 125000.00, '2025-08-11', 'Umum', '2025-08-10 21:29:31', '2025-08-10 22:12:12'),
(8, 3, 5, NULL, 2.00, 1, 50000.00, 100000.00, '2025-08-28', 'Umum', '2025-08-28 00:31:14', '2025-09-03 02:43:49'),
(10, 3, 1, NULL, 5.00, 1, 50000.00, 250000.00, '2025-09-20', 'Umum', '2025-09-20 05:07:04', '2025-09-20 05:07:04'),
(11, 3, 3, NULL, 5.00, 1, 13000.00, 65000.00, '2025-09-20', 'Umum', '2025-09-20 05:27:07', '2025-09-20 05:27:07'),
(12, 3, 1, 1, 5.00, 1, 50000.00, 250000.00, '2025-09-20', 'Umum', '2025-09-20 05:38:29', '2025-09-20 05:38:29'),
(13, 3, 2, 4, 3.00, 1, 12500.00, 37500.00, '2025-09-20', 'Umum', '2025-09-20 05:40:02', '2025-09-20 05:40:02'),
(14, 3, 2, 4, 15.00, 1, 12500.00, 187500.00, '2025-09-20', 'Umum', '2025-09-20 06:35:04', '2025-09-20 06:35:04'),
(15, 3, 1, 1, 2.00, 1, 50000.00, 100000.00, '2025-10-02', 'Umum', '2025-10-02 03:41:14', '2025-10-02 03:41:14'),
(16, 3, 1, 1, 2.02, 1, 50000.00, 101000.00, '2025-10-02', 'Umum', '2025-10-02 03:43:16', '2025-10-02 03:43:16'),
(17, 3, 1, 4, 2.00, 1, 50000.00, 100000.00, '2025-10-02', 'Jali', '2025-10-02 03:53:22', '2025-10-02 03:53:22'),
(18, 3, 1, 1, 105.00, 1, 50000.00, 5250000.00, '2025-10-02', 'Sarda', '2025-10-02 03:56:22', '2025-10-02 03:56:22'),
(19, NULL, 2, 4, 3.00, 1, 12500.00, 37500.00, '2025-11-12', 'Jali', '2025-11-12 02:21:18', '2025-11-12 02:21:18'),
(20, NULL, 2, 4, 4.00, 1, 12500.00, 50000.00, '2025-11-12', 'Jali', '2025-11-12 02:22:26', '2025-11-12 02:22:26'),
(21, NULL, 1, 1, 3.01, 1, 50000.00, 150500.00, '2025-11-12', 'Sarda', '2025-11-12 02:26:17', '2025-11-12 02:26:17'),
(22, NULL, 1, 1, 5.00, 1, 50000.00, 250000.00, '2025-11-14', 'Sarda', '2025-11-14 01:49:27', '2025-11-14 01:49:27'),
(23, NULL, 9, 1, 5.00, 1, 50000.00, 250000.00, '2026-01-18', 'Sarda', '2026-01-18 07:46:58', '2026-01-18 07:46:58'),
(24, NULL, 3, 4, 7.00, 1, 13000.00, 91000.00, '2026-01-18', 'Jali', '2026-01-18 07:48:07', '2026-01-18 07:48:07'),
(25, NULL, 5, 5, 4.69, 1, 50000.00, 234500.00, '2026-01-18', 'Arsid', '2026-01-18 07:49:21', '2026-01-18 07:49:21'),
(26, NULL, 2, 6, 2.16, 1, 12500.00, 27000.00, '2026-01-18', 'Sena', '2026-01-18 07:51:03', '2026-01-18 07:51:03'),
(27, NULL, 2, 6, 4.76, 1, 12500.00, 59500.00, '2026-01-18', 'Sena', '2026-01-18 07:52:05', '2026-01-18 07:52:05'),
(28, NULL, 3, 6, 5.00, 1, 13000.00, 65000.00, '2026-01-29', 'Sena', '2026-01-29 03:17:07', '2026-01-29 03:17:07'),
(29, NULL, 3, 5, 1.00, 1, 13000.00, 13000.00, '2026-01-29', 'Arsid', '2026-01-29 03:22:33', '2026-01-29 03:22:33'),
(30, NULL, 2, 5, 1.00, 1, 12500.00, 12500.00, '2026-01-29', 'Arsid', '2026-01-29 03:23:57', '2026-01-29 03:23:57'),
(31, NULL, 1, 1, 3.02, 1, 50000.00, 151000.00, '2026-01-29', 'Sarda', '2026-01-29 03:50:11', '2026-01-29 03:50:11'),
(32, NULL, 4, 1, 10.02, 1, 15000.00, 150300.00, '2026-01-29', 'Sarda', '2026-01-29 04:32:47', '2026-01-29 04:32:47'),
(33, NULL, 2, 6, 0.00, 1, 12500.00, 0.00, '2026-01-29', 'Sena', '2026-01-29 04:38:00', '2026-01-29 04:38:00'),
(34, NULL, 2, 4, 0.00, 1, 12500.00, 0.00, '2026-01-29', 'Jali', '2026-01-29 04:39:21', '2026-01-29 04:39:21'),
(35, NULL, 2, 5, 0.00, 1, 12500.00, 0.00, '2026-01-29', 'Arsid', '2026-01-29 04:41:09', '2026-01-29 04:41:09'),
(36, NULL, 2, 4, 1.00, 1, 12500.00, 12500.00, '2026-01-29', 'Jali', '2026-01-29 04:54:05', '2026-01-29 04:54:05'),
(37, NULL, 2, 4, 9.73, 1, 12500.00, 121625.00, '2026-01-29', 'Jali', '2026-01-29 05:07:56', '2026-01-29 05:07:56'),
(38, NULL, 2, 4, 1.03, 1, 12500.00, 12875.00, '2026-01-29', 'Jali', '2026-01-29 05:07:59', '2026-01-29 05:07:59'),
(39, NULL, 2, 1, 1.02, 1, 12500.00, 12750.00, '2026-01-29', 'Sarda', '2026-01-29 05:08:21', '2026-01-29 05:08:21'),
(40, NULL, 3, 5, 1.00, 1, 13000.00, 13000.00, '2026-01-29', 'Arsid', '2026-01-29 05:14:35', '2026-01-29 05:14:35'),
(41, NULL, 3, 4, 5.00, 1, 13000.00, 65000.00, '2026-01-29', 'Jali', '2026-01-29 05:18:52', '2026-01-29 05:18:52'),
(42, NULL, 3, 5, 5.00, 1, 13000.00, 65000.00, '2026-01-29', 'Arsid', '2026-01-29 05:29:56', '2026-01-29 05:29:56'),
(43, NULL, 3, 6, 3.00, 1, 13000.00, 39000.00, '2026-01-29', 'Sena', '2026-01-29 05:39:18', '2026-01-29 05:39:18');

-- --------------------------------------------------------

--
-- Table structure for table `personal_access_tokens`
--

CREATE TABLE `personal_access_tokens` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `tokenable_type` varchar(255) NOT NULL,
  `tokenable_id` bigint(20) UNSIGNED NOT NULL,
  `name` text NOT NULL,
  `token` varchar(64) NOT NULL,
  `abilities` text DEFAULT NULL,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `riwayat_gaji`
--

CREATE TABLE `riwayat_gaji` (
  `riwayat_gaji_id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `jenis_kain_id` bigint(20) UNSIGNED NOT NULL,
  `panjang_kain_non_target` decimal(8,2) NOT NULL,
  `rate_per_meter` decimal(8,2) NOT NULL,
  `estimasi_gaji` decimal(10,2) NOT NULL,
  `tanggal_hitung` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `riwayat_gaji`
--

INSERT INTO `riwayat_gaji` (`riwayat_gaji_id`, `user_id`, `jenis_kain_id`, `panjang_kain_non_target`, `rate_per_meter`, `estimasi_gaji`, `tanggal_hitung`, `created_at`, `updated_at`) VALUES
(1, 3, 1, 8.82, 0.00, 0.00, '2025-09-20', '2025-09-20 03:42:58', '2025-09-20 03:42:58');

-- --------------------------------------------------------

--
-- Table structure for table `riwayat_penerimaan_bahan`
--

CREATE TABLE `riwayat_penerimaan_bahan` (
  `riwayat_penerimaan_bahan_baku_id` bigint(20) UNSIGNED NOT NULL,
  `bahan_baku_id` bigint(20) UNSIGNED NOT NULL,
  `supplier_id` bigint(20) UNSIGNED NOT NULL,
  `jumlah_masuk` decimal(8,2) NOT NULL,
  `harga_beli_satuan` decimal(10,2) NOT NULL,
  `total_nilai_masuk` decimal(12,2) NOT NULL,
  `tanggal_masuk` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `riwayat_penerimaan_bahan`
--

INSERT INTO `riwayat_penerimaan_bahan` (`riwayat_penerimaan_bahan_baku_id`, `bahan_baku_id`, `supplier_id`, `jumlah_masuk`, `harga_beli_satuan`, `total_nilai_masuk`, `tanggal_masuk`, `created_at`, `updated_at`) VALUES
(1, 1, 2, 100.00, 33000.00, 3300000.00, '2025-10-02', '2025-10-02 02:54:42', '2025-10-02 02:54:42'),
(2, 2, 3, 150.00, 47000.00, 7050000.00, '2025-10-02', '2025-10-02 04:03:38', '2025-10-02 04:03:38'),
(3, 2, 3, 50.00, 47000.00, 2350000.00, '2025-10-03', '2025-10-03 02:11:20', '2025-10-03 02:11:20'),
(4, 1, 2, 20.00, 33000.00, 660000.00, '2025-10-03', '2025-10-03 02:12:22', '2025-10-03 02:12:22'),
(5, 1, 2, 50.00, 33000.00, 1650000.00, '2026-01-18', '2026-01-18 07:58:18', '2026-01-18 07:58:18'),
(6, 4, 3, 50.00, 40000.00, 2000000.00, '2026-01-18', '2026-01-18 08:12:27', '2026-01-18 08:12:27');

-- --------------------------------------------------------

--
-- Table structure for table `riwayat_pengukuran`
--

CREATE TABLE `riwayat_pengukuran` (
  `riwayat_pengukuran_id` bigint(20) UNSIGNED NOT NULL,
  `jenis_kain_id` bigint(20) UNSIGNED NOT NULL,
  `nama_pegawai` varchar(30) NOT NULL,
  `panjang_kain` decimal(10,2) NOT NULL,
  `tanggal` date NOT NULL,
  `measurement_type` enum('non_target','target','','') NOT NULL DEFAULT 'non_target',
  `nama_pembeli` varchar(30) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `riwayat_pengukuran`
--

INSERT INTO `riwayat_pengukuran` (`riwayat_pengukuran_id`, `jenis_kain_id`, `nama_pegawai`, `panjang_kain`, `tanggal`, `measurement_type`, `nama_pembeli`, `created_at`, `updated_at`) VALUES
(1, 1, 'pegawai 1', 10.21, '2025-08-07', 'non_target', NULL, '2025-08-07 01:52:59', '2025-08-07 01:52:59'),
(2, 1, 'pegawai 2', 7.70, '2025-08-07', 'non_target', NULL, '2025-08-07 01:55:07', '2025-08-07 01:55:07'),
(4, 1, 'pegawai 2', 3.48, '2025-08-07', 'non_target', NULL, '2025-08-07 04:17:55', '2025-08-07 04:17:55'),
(5, 1, 'pegawai 2', 10.00, '2025-08-07', 'non_target', NULL, '2025-08-07 04:58:54', '2025-08-07 04:58:54'),
(6, 2, 'pegawai 2', 17.00, '2025-08-07', 'non_target', NULL, '2025-08-07 05:22:50', '2025-08-07 05:22:50'),
(7, 1, 'operator pengukuran', 0.00, '2025-08-07', 'target', NULL, '2025-08-07 05:24:59', '2025-08-07 05:25:17'),
(8, 1, 'operator pengukuran', 0.00, '2025-08-07', 'target', NULL, '2025-08-07 05:25:59', '2025-08-07 05:26:11'),
(9, 1, 'operator pengukuran', 2.00, '2025-08-07', 'target', NULL, '2025-08-07 05:27:43', '2025-08-07 05:27:56'),
(10, 2, 'pegawai 1', 108.45, '2025-08-08', 'non_target', NULL, '2025-08-08 06:48:41', '2025-08-08 06:48:41'),
(11, 2, 'pegawai 1', 5.00, '2025-08-08', 'target', NULL, '2025-08-08 06:51:12', '2025-08-08 06:51:35'),
(12, 2, 'pegawai 1', 2.00, '2025-08-08', 'target', NULL, '2025-08-08 06:52:35', '2025-08-08 06:52:48'),
(13, 4, 'pegawai 2', 25.00, '2025-08-11', 'non_target', NULL, '2025-08-10 21:04:01', '2025-08-10 21:04:01'),
(14, 4, 'pegawai 2', 5.00, '2025-08-11', 'target', NULL, '2025-08-10 21:05:32', '2025-08-10 21:05:52'),
(15, 2, 'pegawai 2', 5.00, '2025-08-11', 'target', NULL, '2025-08-10 21:29:13', '2025-08-10 21:29:31'),
(16, 5, 'pegawai 1', 10.00, '2025-08-19', 'non_target', NULL, '2025-08-19 02:30:56', '2025-08-19 02:30:56'),
(17, 3, 'Manajer Produksi', 8.00, '2025-08-23', 'non_target', NULL, '2025-08-23 04:28:49', '2025-08-23 04:28:49'),
(18, 3, 'Manajer Produksi', 8.37, '2025-08-23', 'non_target', NULL, '2025-08-23 04:35:26', '2025-08-23 04:35:26'),
(19, 5, 'operator pengukuran', 4.71, '2025-08-23', 'non_target', NULL, '2025-08-23 04:38:37', '2025-08-23 04:38:37'),
(20, 3, 'operator pengukuran', 2.46, '2025-08-23', 'non_target', NULL, '2025-08-23 04:43:54', '2025-08-23 04:43:54'),
(21, 3, 'operator pengukuran', 1.81, '2025-08-23', 'non_target', NULL, '2025-08-23 04:45:54', '2025-08-23 04:45:54'),
(22, 5, 'pegawai 1', 11.00, '2025-08-23', 'non_target', NULL, '2025-08-23 05:07:48', '2025-08-23 05:07:48'),
(23, 5, 'pegawai 1', 2.00, '2025-08-28', 'target', NULL, '2025-08-28 00:30:52', '2025-08-28 00:31:14'),
(24, 5, 'pegawai 1', 0.00, '2025-09-06', 'target', NULL, '2025-09-06 06:47:34', '2025-09-06 06:47:34'),
(25, 3, 'pegawai 2', 0.00, '2025-09-06', 'non_target', NULL, '2025-09-06 06:49:58', '2025-09-06 06:49:58'),
(26, 3, 'pegawai 2', 0.00, '2025-09-06', 'non_target', NULL, '2025-09-06 06:50:40', '2025-09-06 06:50:40'),
(27, 3, 'pegawai 2', 0.00, '2025-09-06', 'non_target', NULL, '2025-09-06 06:51:59', '2025-09-06 06:51:59'),
(28, 3, 'pegawai 2', 0.00, '2025-09-06', 'non_target', NULL, '2025-09-06 06:54:14', '2025-09-06 06:54:14'),
(29, 3, 'pegawai 2', 0.00, '2025-09-06', 'non_target', NULL, '2025-09-06 06:58:23', '2025-09-06 06:58:23'),
(30, 1, 'pegawai 1', 0.00, '2025-09-06', 'non_target', NULL, '2025-09-06 06:59:07', '2025-09-06 06:59:07'),
(31, 1, 'pegawai 1', 0.00, '2025-09-06', 'non_target', NULL, '2025-09-06 07:00:42', '2025-09-06 07:00:42'),
(32, 3, 'pegawai 2', 0.00, '2025-09-06', 'non_target', NULL, '2025-08-08 00:35:05', '2025-08-08 00:35:05'),
(33, 3, 'pegawai 2', 0.00, '2025-09-06', 'non_target', NULL, '2025-09-08 01:04:48', '2025-09-08 01:04:48'),
(34, 5, 'pegawai 1', 0.00, '2025-09-08', 'non_target', NULL, '2025-09-08 01:05:47', '2025-09-08 01:05:47'),
(35, 1, 'pegawai 1', 0.00, '2025-09-06', 'non_target', NULL, '2025-09-15 02:18:48', '2025-09-15 02:18:48'),
(36, 1, 'pegawai 1', 8.82, '2025-09-15', 'non_target', NULL, '2025-09-15 02:22:49', '2025-09-15 02:22:49'),
(37, 1, 'pegawai 1', 80.00, '2025-09-20', 'non_target', NULL, '2025-09-20 04:02:14', '2025-09-20 04:02:14'),
(38, 3, 'N/A', 5.00, '2025-09-20', 'target', NULL, '2025-09-20 04:50:38', '2025-09-20 04:50:51'),
(39, 1, 'N/A', 5.00, '2025-09-20', 'target', NULL, '2025-09-20 05:06:54', '2025-09-20 05:07:04'),
(40, 3, 'N/A', 5.00, '2025-09-20', 'target', NULL, '2025-09-20 05:26:54', '2025-09-20 05:27:07'),
(41, 1, 'N/A', 5.00, '2025-09-20', 'target', NULL, '2025-09-20 05:38:19', '2025-09-20 05:38:29'),
(42, 2, 'N/A', 3.00, '2025-09-20', 'target', NULL, '2025-09-20 05:39:54', '2025-09-20 05:40:02'),
(43, 2, 'N/A', 15.00, '2025-09-20', 'target', NULL, '2025-09-20 06:34:43', '2025-09-20 06:35:04'),
(44, 3, 'pegawai 2', 2.47, '2025-10-01', 'non_target', NULL, '2025-10-01 04:15:52', '2025-10-01 04:15:52'),
(45, 1, 'pegawai 1', 1.35, '2025-10-02', 'non_target', '—', '2025-10-02 03:25:21', '2025-10-02 03:25:21'),
(46, 1, 'pegawai 1', 150.00, '2025-10-02', 'non_target', '—', '2025-10-02 03:35:10', '2025-10-02 03:35:10'),
(47, 1, 'N/A', 0.00, '2025-10-02', 'target', NULL, '2025-10-02 03:36:10', '2025-10-02 03:36:10'),
(48, 1, 'N/A', 0.00, '2025-10-02', 'target', NULL, '2025-10-02 03:40:23', '2025-10-02 03:40:23'),
(49, 1, 'N/A', 2.00, '2025-10-02', 'target', NULL, '2025-10-02 03:41:09', '2025-10-02 03:41:14'),
(50, 1, 'N/A', 2.02, '2025-10-02', 'target', NULL, '2025-10-02 03:43:11', '2025-10-02 03:43:16'),
(51, 1, '—', 2.00, '2025-10-02', 'target', 'Jali', '2025-10-02 03:53:16', '2025-10-02 03:53:22'),
(52, 1, '—', 105.00, '2025-10-02', 'target', 'Sarda', '2025-10-02 03:54:10', '2025-10-02 03:56:22'),
(53, 1, 'pegawai 1', 120.00, '2025-10-13', 'non_target', '—', '2025-10-13 05:11:33', '2025-10-13 05:11:33'),
(54, 1, 'pegawai 2', 2.61, '2025-10-13', 'non_target', '—', '2025-10-13 06:11:52', '2025-10-13 06:11:52'),
(55, 1, 'pegawai 2', 2.21, '2025-10-13', 'non_target', '—', '2025-10-13 06:12:54', '2025-10-13 06:12:54'),
(56, 1, 'pegawai 2', 4.42, '2025-10-13', 'non_target', '—', '2025-10-13 06:14:32', '2025-10-13 06:14:32'),
(57, 1, 'pegawai 2', 20.00, '2025-10-13', 'non_target', '—', '2025-10-13 06:21:35', '2025-10-13 06:21:35'),
(58, 1, 'pegawai 1', 10.00, '2025-10-13', 'non_target', '—', '2025-10-13 06:32:56', '2025-10-13 06:32:56'),
(59, 2, 'pegawai 1', 10.00, '2025-10-13', 'non_target', '—', '2025-10-13 07:00:17', '2025-10-13 07:00:17'),
(60, 2, 'pegawai 1', 130.00, '2025-10-14', 'non_target', '—', '2025-10-14 02:49:17', '2025-10-14 02:49:17'),
(61, 4, 'pegawai 2', 5.67, '2025-10-14', 'non_target', '—', '2025-10-14 03:12:44', '2025-10-14 03:12:44'),
(62, 4, 'pegawai 2', 3.46, '2025-10-14', 'non_target', '—', '2025-10-14 04:12:08', '2025-10-14 04:12:08'),
(63, 4, 'pegawai 2', 10.00, '2025-10-15', 'non_target', '—', '2025-10-15 01:59:17', '2025-10-15 01:59:17'),
(64, 4, 'pegawai 2', 0.75, '2025-10-15', 'non_target', '—', '2025-10-15 02:23:35', '2025-10-15 02:23:35'),
(65, 4, 'pegawai 2', 40.00, '2025-10-15', 'non_target', '—', '2025-10-15 02:30:42', '2025-10-15 02:30:42'),
(66, 3, 'pegawai 2', 33.90, '2025-10-15', 'non_target', '—', '2025-10-15 03:31:46', '2025-10-15 03:31:46'),
(67, 5, 'pegawai 1', 200.00, '2025-10-30', 'non_target', '—', '2025-10-30 00:00:49', '2025-10-30 00:00:49'),
(68, 1, 'pegawai 1', 10.00, '2025-10-30', 'non_target', '—', '2025-10-30 00:21:44', '2025-10-30 00:21:44'),
(69, 5, 'pegawai 2', 0.00, '2025-10-30', 'non_target', '—', '2025-10-30 01:44:41', '2025-10-30 01:44:41'),
(70, 5, 'pegawai 2', 10.00, '2025-10-30', 'non_target', '—', '2025-10-30 01:46:03', '2025-10-30 01:46:03'),
(71, 5, 'pegawai 2', 50.00, '2025-10-30', 'non_target', '—', '2025-10-30 01:57:44', '2025-10-30 01:57:44'),
(72, 4, 'pegawai 2', 20.00, '2025-10-30', 'non_target', '—', '2025-10-30 03:02:10', '2025-10-30 03:02:10'),
(73, 5, 'pegawai 2', 50.00, '2025-10-30', 'non_target', '—', '2025-10-30 03:10:41', '2025-10-30 03:10:41'),
(74, 2, 'pegawai 2', 10.00, '2025-10-30', 'non_target', '—', '2025-10-30 03:12:44', '2025-10-30 03:12:44'),
(75, 5, 'pegawai 2', 10.00, '2025-10-31', 'non_target', '—', '2025-10-31 01:00:35', '2025-10-31 01:00:35'),
(76, 5, 'pegawai 2', 5.00, '2025-10-31', 'non_target', '—', '2025-10-31 01:07:46', '2025-10-31 01:07:46'),
(77, 5, 'pegawai 1', 13.75, '2025-10-31', 'non_target', '—', '2025-10-31 01:30:05', '2025-10-31 01:30:05'),
(78, 5, 'pegawai 1', 200.00, '2025-10-31', 'non_target', '—', '2025-10-31 01:36:36', '2025-10-31 01:36:36'),
(79, 5, 'pegawai 2', 2.32, '2025-10-31', 'non_target', '—', '2025-10-31 01:38:09', '2025-10-31 01:38:09'),
(80, 5, 'pegawai 1', 3.16, '2025-10-31', 'non_target', '—', '2025-10-31 01:38:58', '2025-10-31 01:38:58'),
(81, 5, 'pegawai 2', 3.92, '2025-10-31', 'non_target', '—', '2025-10-31 01:59:27', '2025-10-31 01:59:27'),
(82, 3, 'pegawai 2', 10.00, '2025-10-31', 'non_target', '—', '2025-10-31 02:03:17', '2025-10-31 02:03:17'),
(83, 5, 'pegawai 1', 7.03, '2025-10-31', 'non_target', '—', '2025-10-31 02:04:09', '2025-10-31 02:04:09'),
(84, 5, 'pegawai 2', 7.86, '2025-10-31', 'non_target', '—', '2025-10-31 02:12:58', '2025-10-31 02:12:58'),
(85, 3, 'pegawai 2', 3.73, '2025-10-31', 'non_target', '—', '2025-10-31 02:21:21', '2025-10-31 02:21:21'),
(86, 5, 'pegawai 1', 2.52, '2025-10-31', 'non_target', '—', '2025-10-31 02:42:23', '2025-10-31 02:42:23'),
(87, 3, 'pegawai 2', 3.29, '2025-10-31', 'non_target', '—', '2025-10-31 02:43:22', '2025-10-31 02:43:22'),
(88, 1, 'pegawai 2', 5.61, '2025-10-31', 'non_target', '—', '2025-10-31 02:44:10', '2025-10-31 02:44:10'),
(89, 1, 'pegawai 2', 5.59, '2025-10-31', 'non_target', '—', '2025-10-31 02:45:13', '2025-10-31 02:45:13'),
(90, 3, 'pegawai 2', 8.42, '2025-10-31', 'non_target', '—', '2025-10-31 02:46:14', '2025-10-31 02:46:14'),
(91, 3, 'pegawai 1', 4.34, '2025-10-31', 'non_target', '—', '2025-10-31 02:58:27', '2025-10-31 02:58:27'),
(92, 5, 'pegawai 1', 8.69, '2025-10-31', 'non_target', '—', '2025-10-31 02:59:15', '2025-10-31 02:59:15'),
(93, 5, 'pegawai 1', 4.19, '2025-10-31', 'non_target', '—', '2025-10-31 03:04:26', '2025-10-31 03:04:26'),
(94, 3, 'pegawai 1', 5.66, '2025-10-31', 'non_target', '—', '2025-10-31 03:05:19', '2025-10-31 03:05:19'),
(95, 5, 'pegawai 1', 4.30, '2025-10-31', 'non_target', '—', '2025-10-31 03:07:33', '2025-10-31 03:07:33'),
(96, 3, 'pegawai 1', 3.06, '2025-10-31', 'non_target', '—', '2025-10-31 03:11:15', '2025-10-31 03:11:15'),
(97, 3, 'pegawai 1', 3.11, '2025-10-31', 'non_target', '—', '2025-10-31 03:30:10', '2025-10-31 03:30:10'),
(98, 5, 'pegawai 1', 6.44, '2025-10-31', 'non_target', '—', '2025-10-31 03:31:50', '2025-10-31 03:31:50'),
(99, 3, 'pegawai 2', 3.13, '2025-10-31', 'non_target', '—', '2025-10-31 03:41:17', '2025-10-31 03:41:17'),
(100, 3, 'pegawai 2', 4.61, '2025-10-31', 'non_target', '—', '2025-10-31 03:43:00', '2025-10-31 03:43:00'),
(101, 3, 'pegawai 2', 10.01, '2025-11-03', 'non_target', '—', '2025-11-03 00:29:27', '2025-11-03 00:29:27'),
(102, 2, 'pegawai 2', 12.51, '2025-11-03', 'non_target', '—', '2025-11-03 00:30:49', '2025-11-03 00:30:49'),
(103, 4, 'pegawai 1', 163.72, '2025-11-03', 'non_target', '—', '2025-11-03 00:37:20', '2025-11-03 00:37:20'),
(104, 2, 'pegawai 1', 45.66, '2025-11-03', 'non_target', '—', '2025-11-03 00:43:00', '2025-11-03 00:43:00'),
(105, 4, 'pegawai 1', 46.80, '2025-11-03', 'non_target', '—', '2025-11-03 00:49:33', '2025-11-03 00:49:33'),
(106, 3, 'pegawai 1', 42.76, '2025-11-03', 'non_target', '—', '2025-11-03 01:11:26', '2025-11-03 01:11:26'),
(107, 2, 'pegawai 2', 30.85, '2025-11-05', 'non_target', '—', '2025-11-05 00:39:35', '2025-11-05 00:39:35'),
(108, 2, 'pegawai 2', 50.41, '2025-11-05', 'non_target', '—', '2025-11-05 00:48:28', '2025-11-05 00:48:28'),
(109, 2, 'pegawai 2', 30.98, '2025-11-05', 'non_target', '—', '2025-11-05 01:00:22', '2025-11-05 01:00:22'),
(110, 2, 'pegawai 2', 20.60, '2025-11-05', 'non_target', '—', '2025-11-05 01:03:58', '2025-11-05 01:03:58'),
(111, 2, 'pegawai 2', 20.50, '2025-11-05', 'non_target', '—', '2025-11-05 01:11:15', '2025-11-05 01:11:15'),
(112, 2, 'pegawai 2', 10.23, '2025-11-05', 'non_target', '—', '2025-11-05 01:15:58', '2025-11-05 01:15:58'),
(113, 2, 'pegawai 2', 25.40, '2025-11-05', 'non_target', '—', '2025-11-05 01:25:13', '2025-11-05 01:25:13'),
(114, 3, 'pegawai 2', 20.36, '2025-11-05', 'non_target', '—', '2025-11-05 01:50:22', '2025-11-05 01:50:22'),
(115, 2, 'Admin Pengukuran', 10.41, '2025-11-05', 'non_target', '—', '2025-11-05 02:03:19', '2025-11-05 02:03:19'),
(116, 2, 'Admin Pengukuran', 5.27, '2025-11-05', 'non_target', '—', '2025-11-05 02:06:49', '2025-11-05 02:06:49'),
(117, 2, 'Admin Pengukuran', 20.22, '2025-11-05', 'non_target', '—', '2025-11-05 02:50:54', '2025-11-05 02:50:54'),
(118, 2, 'Admin Pengukuran', 2.45, '2025-11-05', 'non_target', '—', '2025-11-05 02:58:02', '2025-11-05 02:58:02'),
(119, 2, 'Admin Pengukuran', 10.00, '2025-11-12', 'non_target', '—', '2025-11-12 01:40:28', '2025-11-12 01:40:28'),
(120, 2, 'Admin Pengukuran', 5.00, '2025-11-12', 'non_target', '—', '2025-11-12 01:42:13', '2025-11-12 01:42:13'),
(121, 2, 'Admin Pengukuran', 10.00, '2025-11-12', 'non_target', '—', '2025-11-12 01:50:14', '2025-11-12 01:50:14'),
(122, 2, 'Admin Pengukuran', 68.60, '2025-11-12', 'non_target', '—', '2025-11-12 02:00:44', '2025-11-12 02:00:44'),
(123, 2, '—', 3.00, '2025-11-12', 'target', 'Jali', '2025-11-12 02:21:11', '2025-11-12 02:21:18'),
(124, 2, '—', 4.00, '2025-11-12', 'target', 'Jali', '2025-11-12 02:22:16', '2025-11-12 02:22:26'),
(125, 1, '—', 3.01, '2025-11-12', 'target', 'Sarda', '2025-11-12 02:26:09', '2025-11-12 02:26:17'),
(126, 5, 'pegawai 2', 15.44, '2025-11-12', 'non_target', '—', '2025-11-12 03:01:46', '2025-11-12 03:01:46'),
(127, 5, 'pegawai 1', 10.02, '2025-11-12', 'non_target', '—', '2025-11-12 03:02:54', '2025-11-12 03:02:54'),
(128, 3, 'pegawai 1', 10.00, '2025-11-13', 'non_target', '—', '2025-11-13 00:48:02', '2025-11-13 00:48:02'),
(129, 3, 'pegawai 1', 5.00, '2025-11-13', 'non_target', '—', '2025-11-13 00:48:42', '2025-11-13 00:48:42'),
(130, 3, 'pegawai 1', 10.00, '2025-11-13', 'non_target', '—', '2025-11-13 00:50:50', '2025-11-13 00:50:50'),
(131, 3, 'pegawai 2', 10.00, '2025-11-13', 'non_target', '—', '2025-11-13 00:57:43', '2025-11-13 00:57:43'),
(132, 3, 'pegawai 2', 5.00, '2025-11-13', 'non_target', '—', '2025-11-13 00:58:38', '2025-11-13 00:58:38'),
(133, 4, 'pegawai 2', 7.00, '2025-11-13', 'non_target', '—', '2025-11-13 01:06:30', '2025-11-13 01:06:30'),
(134, 4, 'pegawai 2', 3.00, '2025-11-13', 'non_target', '—', '2025-11-13 01:07:12', '2025-11-13 01:07:12'),
(135, 4, 'pegawai 2', 0.00, '2025-11-13', 'non_target', '—', '2025-11-13 01:13:27', '2025-11-13 01:13:27'),
(136, 4, 'pegawai 2', 6.00, '2025-11-13', 'non_target', '—', '2025-11-13 01:14:04', '2025-11-13 01:14:04'),
(137, 4, 'pegawai 2', 4.00, '2025-11-13', 'non_target', '—', '2025-11-13 01:14:51', '2025-11-13 01:14:51'),
(138, 4, 'pegawai 2', 15.00, '2025-11-13', 'non_target', '—', '2025-11-13 01:20:01', '2025-11-13 01:20:01'),
(139, 3, 'pegawai 2', 7.00, '2025-11-13', 'non_target', '—', '2025-11-13 01:21:01', '2025-11-13 01:21:01'),
(140, 1, 'pegawai 2', 10.00, '2025-11-14', 'non_target', '—', '2025-11-14 01:47:12', '2025-11-14 01:47:12'),
(141, 1, 'pegawai 2', 15.00, '2025-11-14', 'non_target', '—', '2025-11-14 01:48:23', '2025-11-14 01:48:23'),
(142, 1, '—', 5.00, '2025-11-14', 'target', 'Sarda', '2025-11-14 01:49:15', '2025-11-14 01:49:27'),
(143, 1, 'pegawai 2', 5.00, '2025-11-14', 'non_target', '—', '2025-11-14 02:12:22', '2025-11-14 02:12:22'),
(144, 1, 'pegawai 2', 0.00, '2025-12-24', 'non_target', '—', '2025-12-24 00:16:48', '2025-12-24 00:16:48'),
(145, 1, 'pegawai 2', 0.00, '2025-12-24', 'non_target', '—', '2025-12-24 00:17:42', '2025-12-24 00:17:42'),
(146, 1, 'pegawai 2', 0.32, '2025-12-24', 'non_target', '—', '2025-12-24 00:19:07', '2025-12-24 00:19:07'),
(147, 1, 'pegawai 2', 0.08, '2025-12-24', 'non_target', '—', '2025-12-24 00:20:19', '2025-12-24 00:20:19'),
(148, 1, 'pegawai 2', 0.00, '2025-12-24', 'non_target', '—', '2025-12-24 00:20:37', '2025-12-24 00:20:37'),
(149, 1, 'pegawai 2', 0.00, '2025-12-24', 'non_target', '—', '2025-12-24 00:20:43', '2025-12-24 00:20:43'),
(150, 1, 'pegawai 2', 0.00, '2025-12-24', 'non_target', '—', '2025-12-24 00:20:49', '2025-12-24 00:20:49'),
(151, 1, 'pegawai 2', 0.75, '2025-12-24', 'non_target', '—', '2025-12-24 00:29:36', '2025-12-24 00:29:36'),
(152, 1, 'pegawai 2', 0.33, '2025-12-24', 'non_target', '—', '2025-12-24 00:30:18', '2025-12-24 00:30:18'),
(153, 1, 'pegawai 2', 0.00, '2025-12-24', 'non_target', '—', '2025-12-24 00:59:23', '2025-12-24 00:59:23'),
(154, 1, 'pegawai 2', 0.00, '2025-12-24', 'non_target', '—', '2025-12-24 01:00:32', '2025-12-24 01:00:32'),
(155, 1, 'pegawai 2', 0.00, '2025-12-24', 'non_target', '—', '2025-12-24 01:04:29', '2025-12-24 01:04:29'),
(156, 1, 'pegawai 2', 0.00, '2025-12-24', 'non_target', '—', '2025-12-24 01:24:22', '2025-12-24 01:24:22'),
(157, 1, 'pegawai 2', 0.00, '2025-12-24', 'non_target', '—', '2025-12-24 01:26:34', '2025-12-24 01:26:34'),
(158, 1, 'pegawai 2', 0.00, '2025-12-24', 'non_target', '—', '2025-12-24 01:28:08', '2025-12-24 01:28:08'),
(159, 1, 'pegawai 2', 0.00, '2025-12-24', 'non_target', '—', '2025-12-24 01:28:38', '2025-12-24 01:28:38'),
(160, 1, 'pegawai 2', 0.00, '2025-12-24', 'non_target', '—', '2025-12-24 01:30:38', '2025-12-24 01:30:38'),
(161, 1, 'pegawai 2', 0.00, '2025-12-24', 'non_target', '—', '2025-12-24 01:31:23', '2025-12-24 01:31:23'),
(162, 1, 'pegawai 2', 0.00, '2025-12-24', 'non_target', '—', '2025-12-24 01:33:04', '2025-12-24 01:33:04'),
(163, 1, 'pegawai 2', 0.00, '2025-12-24', 'non_target', '—', '2025-12-24 01:48:22', '2025-12-24 01:48:22'),
(164, 1, 'pegawai 2', 0.00, '2025-12-24', 'non_target', '—', '2025-12-24 01:49:44', '2025-12-24 01:49:44'),
(165, 1, 'pegawai 2', 0.00, '2025-12-24', 'non_target', '—', '2025-12-24 02:16:18', '2025-12-24 02:16:18'),
(166, 1, 'pegawai 2', 0.00, '2025-12-24', 'non_target', '—', '2025-12-24 02:17:23', '2025-12-24 02:17:23'),
(167, 1, 'pegawai 2', 0.00, '2025-12-24', 'non_target', '—', '2025-12-24 02:18:28', '2025-12-24 02:18:28'),
(168, 1, 'pegawai 2', 0.00, '2025-12-24', 'non_target', '—', '2025-12-24 02:19:24', '2025-12-24 02:19:24'),
(169, 1, 'pegawai 2', 0.00, '2025-12-24', 'non_target', '—', '2025-12-24 02:20:03', '2025-12-24 02:20:03'),
(170, 1, 'pegawai 2', 0.00, '2025-12-24', 'non_target', '—', '2025-12-24 02:21:05', '2025-12-24 02:21:05'),
(171, 1, 'pegawai 2', 0.00, '2025-12-24', 'non_target', '—', '2025-12-24 02:26:28', '2025-12-24 02:26:28'),
(172, 1, 'pegawai 2', 0.00, '2025-12-24', 'non_target', '—', '2025-12-24 02:27:39', '2025-12-24 02:27:39'),
(173, 1, 'pegawai 2', 0.00, '2025-12-24', 'non_target', '—', '2025-12-24 02:27:57', '2025-12-24 02:27:57'),
(174, 1, 'pegawai 2', 0.00, '2025-12-24', 'non_target', '—', '2025-12-24 02:28:03', '2025-12-24 02:28:03'),
(175, 1, 'pegawai 2', 0.00, '2025-12-24', 'non_target', '—', '2025-12-24 02:28:08', '2025-12-24 02:28:08'),
(176, 1, 'pegawai 2', 0.00, '2025-12-24', 'non_target', '—', '2025-12-24 02:30:15', '2025-12-24 02:30:15'),
(177, 1, 'pegawai 2', 0.00, '2025-12-24', 'non_target', '—', '2025-12-24 02:31:00', '2025-12-24 02:31:00'),
(178, 1, 'pegawai 2', 0.00, '2025-12-24', 'non_target', '—', '2025-12-24 02:31:42', '2025-12-24 02:31:42'),
(179, 1, 'pegawai 2', 0.00, '2025-12-24', 'non_target', '—', '2025-12-24 02:31:58', '2025-12-24 02:31:58'),
(180, 1, 'pegawai 2', 0.00, '2025-12-24', 'non_target', '—', '2025-12-24 02:32:41', '2025-12-24 02:32:41'),
(181, 1, 'pegawai 2', 0.00, '2025-12-24', 'non_target', '—', '2025-12-24 02:32:45', '2025-12-24 02:32:45'),
(182, 1, 'pegawai 2', 10.08, '2026-01-04', 'non_target', '—', '2026-01-03 21:25:08', '2026-01-03 21:25:08'),
(183, 3, 'pegawai 2', 5.11, '2026-01-04', 'non_target', '—', '2026-01-03 21:58:31', '2026-01-03 21:58:31'),
(184, 8, 'pegawai 1', 10.05, '2026-01-04', 'non_target', '—', '2026-01-03 22:02:26', '2026-01-03 22:02:26'),
(185, 8, 'pegawai 1', 0.00, '2026-01-13', 'non_target', '—', '2026-01-12 22:30:56', '2026-01-12 22:30:56'),
(186, 8, 'pegawai 1', 2.76, '2026-01-13', 'non_target', '—', '2026-01-12 22:32:46', '2026-01-12 22:32:46'),
(187, 8, 'pegawai 1', 1.77, '2026-01-13', 'non_target', '—', '2026-01-12 22:34:50', '2026-01-12 22:34:50'),
(188, 8, 'pegawai 1', 20.15, '2026-01-18', 'non_target', '—', '2026-01-18 07:41:18', '2026-01-18 07:41:18'),
(189, 9, 'pegawai 2', 7.88, '2026-01-18', 'non_target', '—', '2026-01-18 07:42:35', '2026-01-18 07:42:35'),
(190, 9, 'pegawai 2', 17.22, '2026-01-18', 'non_target', '—', '2026-01-18 07:45:50', '2026-01-18 07:45:50'),
(191, 9, '—', 5.00, '2026-01-18', 'target', 'Sarda', '2026-01-18 07:46:45', '2026-01-18 07:46:58'),
(192, 3, '—', 7.00, '2026-01-18', 'target', 'Jali', '2026-01-18 07:47:46', '2026-01-18 07:48:07'),
(193, 5, '—', 4.69, '2026-01-18', 'target', 'Arsid', '2026-01-18 07:49:01', '2026-01-18 07:49:21'),
(194, 2, '—', 2.16, '2026-01-18', 'target', 'Sena', '2026-01-18 07:50:50', '2026-01-18 07:51:03'),
(195, 2, '—', 4.76, '2026-01-18', 'target', 'Sena', '2026-01-18 07:51:46', '2026-01-18 07:52:05'),
(196, 8, 'pegawai 1', 0.00, '2026-01-21', 'non_target', '—', '2026-01-21 03:43:17', '2026-01-21 03:43:17'),
(197, 8, 'pegawai 1', 0.00, '2026-01-21', 'non_target', '—', '2026-01-21 03:46:22', '2026-01-21 03:46:22'),
(198, 8, 'pegawai 1', 0.00, '2026-01-21', 'non_target', '—', '2026-01-21 03:48:01', '2026-01-21 03:48:01'),
(199, 8, 'pegawai 1', 0.00, '2026-01-21', 'non_target', '—', '2026-01-21 03:49:44', '2026-01-21 03:49:44'),
(200, 8, 'pegawai 1', 0.00, '2026-01-29', 'non_target', '—', '2026-01-29 02:37:25', '2026-01-29 02:37:25'),
(201, 8, 'pegawai 1', 0.00, '2026-01-29', 'non_target', '—', '2026-01-29 02:38:34', '2026-01-29 02:38:34'),
(202, 8, 'pegawai 1', 0.00, '2026-01-29', 'non_target', '—', '2026-01-29 02:41:03', '2026-01-29 02:41:03'),
(203, 8, 'pegawai 1', 1.98, '2026-01-29', 'non_target', '—', '2026-01-29 02:41:27', '2026-01-29 02:41:27'),
(204, 8, 'pegawai 1', 0.14, '2026-01-29', 'non_target', '—', '2026-01-29 02:42:00', '2026-01-29 02:42:00'),
(205, 8, 'pegawai 1', 0.00, '2026-01-29', 'non_target', '—', '2026-01-29 02:44:45', '2026-01-29 02:44:45'),
(206, 9, 'pegawai 1', 0.00, '2026-01-29', 'non_target', '—', '2026-01-29 02:53:45', '2026-01-29 02:53:45'),
(207, 9, 'pegawai 1', 0.00, '2026-01-29', 'non_target', '—', '2026-01-29 02:55:31', '2026-01-29 02:55:31'),
(208, 9, 'pegawai 1', 0.00, '2026-01-29', 'non_target', '—', '2026-01-29 02:55:40', '2026-01-29 02:55:40'),
(209, 9, 'pegawai 1', 0.00, '2026-01-29', 'non_target', '—', '2026-01-29 02:58:44', '2026-01-29 02:58:44'),
(210, 3, '—', 5.00, '2026-01-29', 'target', 'Sena', '2026-01-29 03:16:58', '2026-01-29 03:17:07'),
(211, 3, '—', 1.00, '2026-01-29', 'target', 'Arsid', '2026-01-29 03:22:30', '2026-01-29 03:22:33'),
(212, 2, '—', 1.00, '2026-01-29', 'target', 'Arsid', '2026-01-29 03:23:55', '2026-01-29 03:23:57'),
(213, 1, '—', 3.02, '2026-01-29', 'target', 'Sarda', '2026-01-29 03:50:04', '2026-01-29 03:50:11'),
(214, 4, '—', 10.02, '2026-01-29', 'target', 'Sarda', '2026-01-29 04:32:42', '2026-01-29 04:32:47'),
(215, 2, '—', 0.00, '2026-01-29', 'target', 'Sena', '2026-01-29 04:37:51', '2026-01-29 04:38:00'),
(216, 2, '—', 0.00, '2026-01-29', 'target', 'Jali', '2026-01-29 04:39:08', '2026-01-29 04:39:21'),
(217, 2, '—', 0.00, '2026-01-29', 'target', 'Arsid', '2026-01-29 04:40:58', '2026-01-29 04:41:09'),
(218, 2, '—', 1.00, '2026-01-29', 'target', 'Jali', '2026-01-29 04:53:58', '2026-01-29 04:54:05'),
(219, 2, '—', 9.73, '2026-01-29', 'target', 'Jali', '2026-01-29 05:07:55', '2026-01-29 05:07:56'),
(220, 2, '—', 1.03, '2026-01-29', 'target', 'Jali', '2026-01-29 05:07:58', '2026-01-29 05:07:59'),
(221, 2, '—', 1.02, '2026-01-29', 'target', 'Sarda', '2026-01-29 05:08:20', '2026-01-29 05:08:21'),
(222, 3, '—', 1.00, '2026-01-29', 'target', 'Arsid', '2026-01-29 05:14:33', '2026-01-29 05:14:34'),
(223, 3, '—', 5.00, '2026-01-29', 'target', 'Jali', '2026-01-29 05:18:43', '2026-01-29 05:18:52'),
(224, 3, '—', 5.00, '2026-01-29', 'target', 'Arsid', '2026-01-29 05:29:48', '2026-01-29 05:29:56'),
(225, 3, '—', 3.00, '2026-01-29', 'target', 'Sena', '2026-01-29 05:39:10', '2026-01-29 05:39:18'),
(226, 4, 'pegawai 1', 0.00, '2026-01-29', 'non_target', '—', '2026-01-29 05:49:20', '2026-01-29 05:49:20'),
(227, 4, 'pegawai 1', 0.00, '2026-01-29', 'non_target', '—', '2026-01-29 05:55:47', '2026-01-29 05:55:47'),
(228, 4, 'pegawai 1', 0.00, '2026-01-29', 'non_target', '—', '2026-01-29 05:56:02', '2026-01-29 05:56:02'),
(229, 4, 'pegawai 1', 0.00, '2026-01-29', 'non_target', '—', '2026-01-29 05:57:43', '2026-01-29 05:57:43'),
(230, 4, 'pegawai 1', 24.51, '2026-01-29', 'non_target', '—', '2026-01-29 06:01:54', '2026-01-29 06:01:54'),
(231, 3, 'Manajer Produksi', 0.00, '2026-04-10', 'target', 'Arsid', '2026-04-09 10:00:12', '2026-04-09 10:00:13'),
(232, 3, 'Manajer Produksi', 0.00, '2026-04-10', 'target', 'Arsid', '2026-04-09 10:00:18', '2026-04-09 10:00:19');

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
('DAdBuqNbQOrMr449YJEKzXsRBUb1tXFTpUr0rcZ0', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiY21ZWTcyamZvQXRKQ0JDa3d6bmZhcXpIdDhMQUxLdVdZc2lsTW5hVyI7czozOiJ1cmwiO2E6MDp7fXM6OToiX3ByZXZpb3VzIjthOjE6e3M6MzoidXJsIjtzOjI3OiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvaW5kZXgiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aTozO30=', 1775754347),
('ql6WfNeKlRreIS4pU66Fk680SUIkj8xydT2ozxd9', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiY3I0T2FrMkxpaFJWekV0a1R4ZnpJazk2bjJPS0ZvSFVabW5OOFY4eiI7czozOiJ1cmwiO2E6MDp7fXM6OToiX3ByZXZpb3VzIjthOjE6e3M6MzoidXJsIjtzOjQzOiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvcGVuZ2F0dXJhbl9wZW5ndWt1cmFuIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6Mzt9', 1775743237),
('XYA7mAN90coSUGwuM06e91YkbTui0uNJjR9OtwGS', 3, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/146.0.0.0 Safari/537.36', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoiSWtvZjU4b0RaQ3htbzhZRFpzUUFqWVRuVVhpSFczU093QnM4RVZheSI7czozOiJ1cmwiO2E6MDp7fXM6OToiX3ByZXZpb3VzIjthOjE6e3M6MzoidXJsIjtzOjMxOiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvZW1wbG95ZWVzIjt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6Mzt9', 1775638315);

-- --------------------------------------------------------

--
-- Table structure for table `stok_kain`
--

CREATE TABLE `stok_kain` (
  `stok_kain_id` bigint(20) UNSIGNED NOT NULL,
  `jenis_kain_id` bigint(20) UNSIGNED NOT NULL,
  `panjang_kain` decimal(10,2) NOT NULL,
  `tanggal` date NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `stok_kain`
--

INSERT INTO `stok_kain` (`stok_kain_id`, `jenis_kain_id`, `panjang_kain`, `tanggal`, `created_at`, `updated_at`) VALUES
(1, 1, 13.37, '2025-08-07', '2025-08-07 01:52:59', '2025-10-02 03:53:22'),
(2, 2, 2.00, '2025-08-07', '2025-08-07 05:22:50', '2025-09-20 05:40:02'),
(3, 2, 108.45, '2025-08-08', '2025-08-08 06:48:41', '2025-08-08 06:48:41'),
(4, 4, 20.00, '2025-08-11', '2025-08-10 21:04:01', '2025-08-10 21:05:52'),
(5, 5, 8.00, '2025-08-19', '2025-08-19 02:30:56', '2025-08-28 00:31:14'),
(6, 3, 10.64, '2025-08-23', '2025-08-23 04:28:49', '2025-09-20 05:27:07'),
(7, 5, 15.71, '2025-08-23', '2025-08-23 04:38:37', '2025-08-23 05:07:48'),
(8, 3, 0.00, '2025-09-06', '2025-09-06 06:49:58', '2025-09-08 01:04:48'),
(9, 1, 0.00, '2025-09-06', '2025-09-06 06:59:07', '2025-09-15 02:18:48'),
(10, 5, 0.00, '2025-09-08', '2025-09-08 01:05:47', '2025-09-08 01:05:47'),
(11, 1, 8.82, '2025-09-15', '2025-09-15 02:22:49', '2025-09-15 02:22:49'),
(12, 1, 80.00, '2025-09-20', '2025-09-20 04:02:14', '2025-09-20 04:02:14'),
(13, 3, 2.47, '2025-10-01', '2025-10-01 04:15:52', '2025-10-01 04:15:52'),
(14, 1, 151.35, '2025-10-02', '2025-10-02 03:25:21', '2025-10-02 03:35:10'),
(15, 1, 159.24, '2025-10-13', '2025-10-13 05:11:33', '2025-10-13 06:32:56'),
(16, 2, 10.00, '2025-10-13', '2025-10-13 07:00:17', '2025-10-13 07:00:17'),
(17, 2, 130.00, '2025-10-14', '2025-10-14 02:49:17', '2025-10-14 02:49:17'),
(18, 4, 9.13, '2025-10-14', '2025-10-14 03:12:44', '2025-10-14 04:12:08'),
(19, 4, 50.75, '2025-10-15', '2025-10-15 01:59:17', '2025-10-15 02:30:42'),
(20, 3, 33.90, '2025-10-15', '2025-10-15 03:31:46', '2025-10-15 03:31:46'),
(21, 5, 310.00, '2025-10-30', '2025-10-30 00:00:49', '2025-10-30 03:10:41'),
(22, 1, 10.00, '2025-10-30', '2025-10-30 00:21:44', '2025-10-30 00:21:44'),
(23, 4, 20.00, '2025-10-30', '2025-10-30 03:02:10', '2025-10-30 03:02:10'),
(24, 2, 10.00, '2025-10-30', '2025-10-30 03:12:44', '2025-10-30 03:12:44'),
(25, 5, 279.18, '2025-10-31', '2025-10-31 01:00:35', '2025-10-31 03:31:50'),
(26, 3, 49.35, '2025-10-31', '2025-10-31 02:03:17', '2025-10-31 03:43:00'),
(27, 1, 8.19, '2025-10-31', '2025-10-31 02:44:10', '2025-11-12 02:26:17'),
(28, 3, 52.77, '2025-11-03', '2025-11-03 00:29:27', '2025-11-03 01:11:26'),
(29, 2, 58.17, '2025-11-03', '2025-11-03 00:30:49', '2025-11-03 00:43:00'),
(30, 4, 210.52, '2025-11-03', '2025-11-03 00:37:20', '2025-11-03 00:49:33'),
(31, 2, 227.32, '2025-11-05', '2025-11-05 00:39:35', '2025-11-05 02:58:02'),
(32, 3, 20.36, '2025-11-05', '2025-11-05 01:50:22', '2025-11-05 01:50:22'),
(33, 2, 72.90, '2025-11-12', '2025-11-12 01:40:28', '2026-01-29 05:08:21'),
(34, 5, 20.77, '2025-11-12', '2025-11-12 03:01:46', '2026-01-18 07:49:21'),
(35, 3, 47.00, '2025-11-13', '2025-11-13 00:48:02', '2025-11-13 01:21:01'),
(36, 4, 24.98, '2025-11-13', '2025-11-13 01:06:30', '2026-01-29 04:32:47'),
(37, 1, 25.00, '2025-11-14', '2025-11-14 01:47:12', '2025-11-14 02:12:22'),
(38, 1, 1.48, '2025-12-24', '2025-12-24 00:16:48', '2025-12-24 00:30:18'),
(39, 1, 7.06, '2026-01-04', '2026-01-03 21:25:08', '2026-01-29 03:50:11'),
(40, 3, 0.11, '2026-01-04', '2026-01-03 21:58:31', '2026-04-09 10:00:19'),
(41, 8, 10.05, '2026-01-04', '2026-01-03 22:02:26', '2026-01-03 22:02:26'),
(42, 8, 4.53, '2026-01-13', '2026-01-12 22:30:56', '2026-01-12 22:34:50'),
(43, 8, 20.15, '2026-01-18', '2026-01-18 07:41:18', '2026-01-18 07:41:18'),
(44, 9, 20.10, '2026-01-18', '2026-01-18 07:42:35', '2026-01-18 07:46:58'),
(45, 8, 0.00, '2026-01-21', '2026-01-21 03:43:17', '2026-01-21 03:49:44'),
(46, 8, 2.12, '2026-01-29', '2026-01-29 02:37:25', '2026-01-29 02:42:00'),
(47, 9, 0.00, '2026-01-29', '2026-01-29 02:53:45', '2026-01-29 02:58:44'),
(48, 4, 24.51, '2026-01-29', '2026-01-29 05:49:20', '2026-01-29 06:01:54');

-- --------------------------------------------------------

--
-- Table structure for table `suppliers`
--

CREATE TABLE `suppliers` (
  `suppliers_id` bigint(20) UNSIGNED NOT NULL,
  `nama_supplier` varchar(30) NOT NULL,
  `alamat` varchar(60) DEFAULT NULL,
  `telepon` varchar(15) DEFAULT NULL,
  `email` varchar(30) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `suppliers`
--

INSERT INTO `suppliers` (`suppliers_id`, `nama_supplier`, `alamat`, `telepon`, `email`, `created_at`, `updated_at`) VALUES
(2, 'andi', 'ciparay', '0888888888', 'andi@gmail.com', '2025-08-12 22:23:02', '2025-08-12 22:23:02'),
(3, 'wiwi', 'www', '09090909', 'kakakak@gmail.com', '2025-09-06 04:28:37', '2025-09-06 04:28:37');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `users_id` bigint(20) UNSIGNED NOT NULL,
  `employee_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(50) NOT NULL,
  `email` varchar(50) NOT NULL,
  `role` enum('manajer_produksi','operator_pengukuran','pegawai','') NOT NULL DEFAULT 'pegawai',
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(100) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`users_id`, `employee_id`, `name`, `email`, `role`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(3, NULL, 'Manajer Produksi', 'manajer@example.com', 'manajer_produksi', NULL, '$2y$12$5cwlC.Y/hltbezxROC.0kO3GC/hKRtDaWPTWwcbBl6oLtsBh2I31e', NULL, '2025-08-06 01:07:32', '2025-08-06 01:07:32'),
(4, 1, 'operator pengukuran', 'operator@example.com', 'operator_pengukuran', NULL, '$2y$12$wfMfRCTAhlM10UgiXntslepNWgiUP7QDdIM0hkEItlDmR9vk6AikK', NULL, '2025-08-07 01:48:56', '2025-09-01 05:05:31'),
(5, 2, 'pegawai 1', 'pegawai1@example.com', 'pegawai', NULL, '$2y$12$IO3BHzjaciWVgvgZ3hy3juzVwP74khqhilY8m3Wp5Yzfe3f3kxhoq', NULL, '2025-08-07 01:49:30', '2025-08-07 01:49:30'),
(6, 3, 'pegawai 2', 'pegawai2@example.com', 'pegawai', NULL, '$2y$12$dTVFM8oTse5vvs6xWsocueP9VBu3jQ6VrKUWkqk7zcgDroP29QfQ.', NULL, '2025-08-07 01:49:54', '2025-08-07 01:49:54'),
(9, 6, 'operator pengukuran 2', 'operator2@example.com', 'operator_pengukuran', NULL, '$2y$12$D1OgQSCdKsAmegY81RszZepmjCGQn9m.vM2XSATNvEYOzR/K0jPxm', NULL, '2025-09-01 05:02:01', '2025-09-01 05:05:58');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `app_settings`
--
ALTER TABLE `app_settings`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `app_settings_key_unique` (`key`);

--
-- Indexes for table `bahan_baku`
--
ALTER TABLE `bahan_baku`
  ADD PRIMARY KEY (`bahan_baku_id`),
  ADD KEY `bahan_baku_supplier_id_foreign` (`supplier_id`);

--
-- Indexes for table `bahan_bakus`
--
ALTER TABLE `bahan_bakus`
  ADD PRIMARY KEY (`id`);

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
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`customers_id`),
  ADD UNIQUE KEY `customers_email_unique` (`email`);

--
-- Indexes for table `data_gaji`
--
ALTER TABLE `data_gaji`
  ADD PRIMARY KEY (`data_gaji_id`),
  ADD KEY `data_gaji_user_id_foreign` (`user_id`),
  ADD KEY `data_gaji_komponen_gaji_id_foreign` (`komponen_gaji_id`);

--
-- Indexes for table `employee_ids`
--
ALTER TABLE `employee_ids`
  ADD PRIMARY KEY (`employee_id`),
  ADD UNIQUE KEY `employee_ids_employee_id_code_unique` (`employee_id_code`);

--
-- Indexes for table `erp`
--
ALTER TABLE `erp`
  ADD PRIMARY KEY (`erp_id`),
  ADD KEY `erp_stok_kain_id_foreign` (`stok_kain_id`),
  ADD KEY `erp_data_gaji_id_foreign` (`data_gaji_id`),
  ADD KEY `erp_laporan_produksi_id_foreign` (`laporan_produksi_id`),
  ADD KEY `erp_pengeluaran_id_foreign` (`pengeluaran_id`);

--
-- Indexes for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Indexes for table `jenis_kain`
--
ALTER TABLE `jenis_kain`
  ADD PRIMARY KEY (`jenis_kain_id`);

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
-- Indexes for table `kebutuhan_bahan_baku`
--
ALTER TABLE `kebutuhan_bahan_baku`
  ADD PRIMARY KEY (`id`),
  ADD KEY `kebutuhan_bahan_baku_jenis_kain_id_foreign` (`jenis_kain_id`),
  ADD KEY `kebutuhan_bahan_baku_bahan_baku_id_foreign` (`bahan_baku_id`);

--
-- Indexes for table `komponen_gaji`
--
ALTER TABLE `komponen_gaji`
  ADD PRIMARY KEY (`komponen_gaji_id`);

--
-- Indexes for table `laporan_produksi`
--
ALTER TABLE `laporan_produksi`
  ADD PRIMARY KEY (`laporan_produksi_id`),
  ADD KEY `laporan_produksi_jenis_kain_id_foreign` (`jenis_kain_id`);

--
-- Indexes for table `manufacturing_jobs`
--
ALTER TABLE `manufacturing_jobs`
  ADD PRIMARY KEY (`manufacturing_job_id`),
  ADD UNIQUE KEY `manufacturing_jobs_job_order_unique` (`job_order`),
  ADD KEY `manufacturing_jobs_bahan_baku_id_foreign` (`bahan_baku_id`),
  ADD KEY `manufacturing_jobs_jenis_kain_id_foreign` (`jenis_kain_id`);

--
-- Indexes for table `manufaktur_records`
--
ALTER TABLE `manufaktur_records`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `manufaktur_records_nomor_manufaktur_unique` (`nomor_manufaktur`),
  ADD KEY `manufaktur_records_bahan_baku_id_foreign` (`bahan_baku_id`),
  ADD KEY `manufaktur_records_jenis_kain_id_foreign` (`jenis_kain_id`);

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
-- Indexes for table `pengeluaran`
--
ALTER TABLE `pengeluaran`
  ADD PRIMARY KEY (`pengeluaran_id`);

--
-- Indexes for table `pengukuran_dengan_target`
--
ALTER TABLE `pengukuran_dengan_target`
  ADD PRIMARY KEY (`pengukuran_dengan_target_id`),
  ADD KEY `pengukuran_dengan_target_jenis_kain_id_foreign` (`jenis_kain_id`),
  ADD KEY `pengukuran_dengan_target_user_id_foreign` (`users_id`),
  ADD KEY `pengukuran_dengan_target_customer_id_foreign` (`customers_id`);

--
-- Indexes for table `pengukuran_non_target`
--
ALTER TABLE `pengukuran_non_target`
  ADD PRIMARY KEY (`pengukuran_non_target_id`),
  ADD KEY `pengukuran_non_target_user_id_foreign` (`users_id`),
  ADD KEY `pengukuran_non_target_jenis_kain_id_foreign` (`jenis_kain_id`),
  ADD KEY `pengukuran_non_target_manufacturing_job_id_foreign` (`manufacturing_job_id`),
  ADD KEY `pengukuran_non_target_manufaktur_record_id_foreign` (`manufaktur_record_id`);

--
-- Indexes for table `penjualan`
--
ALTER TABLE `penjualan`
  ADD PRIMARY KEY (`penjualan_id`),
  ADD KEY `penjualan_jenis_kain_id_foreign` (`jenis_kain_id`),
  ADD KEY `penjualan_user_id_foreign` (`users_id`),
  ADD KEY `penjualan_customer_id_foreign` (`customers_id`);

--
-- Indexes for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  ADD KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`);

--
-- Indexes for table `riwayat_gaji`
--
ALTER TABLE `riwayat_gaji`
  ADD PRIMARY KEY (`riwayat_gaji_id`),
  ADD KEY `riwayat_gajis_user_id_foreign` (`user_id`),
  ADD KEY `riwayat_gajis_jenis_kain_id_foreign` (`jenis_kain_id`);

--
-- Indexes for table `riwayat_penerimaan_bahan`
--
ALTER TABLE `riwayat_penerimaan_bahan`
  ADD PRIMARY KEY (`riwayat_penerimaan_bahan_baku_id`),
  ADD KEY `riwayat_penerimaan_bahan_bahan_baku_id_foreign` (`bahan_baku_id`),
  ADD KEY `riwayat_penerimaan_bahan_supplier_id_foreign` (`supplier_id`);

--
-- Indexes for table `riwayat_pengukuran`
--
ALTER TABLE `riwayat_pengukuran`
  ADD PRIMARY KEY (`riwayat_pengukuran_id`),
  ADD KEY `riwayat_pengukuran_jenis_kain_id_foreign` (`jenis_kain_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `stok_kain`
--
ALTER TABLE `stok_kain`
  ADD PRIMARY KEY (`stok_kain_id`),
  ADD KEY `stok_kain_jenis_kain_id_foreign` (`jenis_kain_id`);

--
-- Indexes for table `suppliers`
--
ALTER TABLE `suppliers`
  ADD PRIMARY KEY (`suppliers_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`users_id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD KEY `users_employee_id_foreign` (`employee_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `app_settings`
--
ALTER TABLE `app_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `bahan_baku`
--
ALTER TABLE `bahan_baku`
  MODIFY `bahan_baku_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `bahan_bakus`
--
ALTER TABLE `bahan_bakus`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `customers_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `data_gaji`
--
ALTER TABLE `data_gaji`
  MODIFY `data_gaji_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `employee_ids`
--
ALTER TABLE `employee_ids`
  MODIFY `employee_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `erp`
--
ALTER TABLE `erp`
  MODIFY `erp_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `jenis_kain`
--
ALTER TABLE `jenis_kain`
  MODIFY `jenis_kain_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=465;

--
-- AUTO_INCREMENT for table `kebutuhan_bahan_baku`
--
ALTER TABLE `kebutuhan_bahan_baku`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `komponen_gaji`
--
ALTER TABLE `komponen_gaji`
  MODIFY `komponen_gaji_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `laporan_produksi`
--
ALTER TABLE `laporan_produksi`
  MODIFY `laporan_produksi_id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `manufacturing_jobs`
--
ALTER TABLE `manufacturing_jobs`
  MODIFY `manufacturing_job_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `manufaktur_records`
--
ALTER TABLE `manufaktur_records`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=72;

--
-- AUTO_INCREMENT for table `pengeluaran`
--
ALTER TABLE `pengeluaran`
  MODIFY `pengeluaran_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `pengukuran_dengan_target`
--
ALTER TABLE `pengukuran_dengan_target`
  MODIFY `pengukuran_dengan_target_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=57;

--
-- AUTO_INCREMENT for table `pengukuran_non_target`
--
ALTER TABLE `pengukuran_non_target`
  MODIFY `pengukuran_non_target_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=120;

--
-- AUTO_INCREMENT for table `penjualan`
--
ALTER TABLE `penjualan`
  MODIFY `penjualan_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT for table `personal_access_tokens`
--
ALTER TABLE `personal_access_tokens`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `riwayat_gaji`
--
ALTER TABLE `riwayat_gaji`
  MODIFY `riwayat_gaji_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `riwayat_penerimaan_bahan`
--
ALTER TABLE `riwayat_penerimaan_bahan`
  MODIFY `riwayat_penerimaan_bahan_baku_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `riwayat_pengukuran`
--
ALTER TABLE `riwayat_pengukuran`
  MODIFY `riwayat_pengukuran_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=233;

--
-- AUTO_INCREMENT for table `stok_kain`
--
ALTER TABLE `stok_kain`
  MODIFY `stok_kain_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT for table `suppliers`
--
ALTER TABLE `suppliers`
  MODIFY `suppliers_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `users_id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `bahan_baku`
--
ALTER TABLE `bahan_baku`
  ADD CONSTRAINT `bahan_baku_supplier_id_foreign` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`suppliers_id`) ON DELETE CASCADE;

--
-- Constraints for table `data_gaji`
--
ALTER TABLE `data_gaji`
  ADD CONSTRAINT `data_gaji_komponen_gaji_id_foreign` FOREIGN KEY (`komponen_gaji_id`) REFERENCES `komponen_gaji` (`komponen_gaji_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `data_gaji_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`users_id`) ON DELETE CASCADE;

--
-- Constraints for table `erp`
--
ALTER TABLE `erp`
  ADD CONSTRAINT `erp_data_gaji_id_foreign` FOREIGN KEY (`data_gaji_id`) REFERENCES `data_gaji` (`data_gaji_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `erp_laporan_produksi_id_foreign` FOREIGN KEY (`laporan_produksi_id`) REFERENCES `laporan_produksi` (`laporan_produksi_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `erp_pengeluaran_id_foreign` FOREIGN KEY (`pengeluaran_id`) REFERENCES `pengeluaran` (`pengeluaran_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `erp_stok_kain_id_foreign` FOREIGN KEY (`stok_kain_id`) REFERENCES `stok_kain` (`stok_kain_id`) ON DELETE CASCADE;

--
-- Constraints for table `kebutuhan_bahan_baku`
--
ALTER TABLE `kebutuhan_bahan_baku`
  ADD CONSTRAINT `kebutuhan_bahan_baku_bahan_baku_id_foreign` FOREIGN KEY (`bahan_baku_id`) REFERENCES `bahan_baku` (`bahan_baku_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `kebutuhan_bahan_baku_jenis_kain_id_foreign` FOREIGN KEY (`jenis_kain_id`) REFERENCES `jenis_kain` (`jenis_kain_id`) ON DELETE CASCADE;

--
-- Constraints for table `laporan_produksi`
--
ALTER TABLE `laporan_produksi`
  ADD CONSTRAINT `laporan_produksi_jenis_kain_id_foreign` FOREIGN KEY (`jenis_kain_id`) REFERENCES `jenis_kain` (`jenis_kain_id`) ON DELETE CASCADE;

--
-- Constraints for table `manufacturing_jobs`
--
ALTER TABLE `manufacturing_jobs`
  ADD CONSTRAINT `manufacturing_jobs_bahan_baku_id_foreign` FOREIGN KEY (`bahan_baku_id`) REFERENCES `bahan_bakus` (`id`),
  ADD CONSTRAINT `manufacturing_jobs_jenis_kain_id_foreign` FOREIGN KEY (`jenis_kain_id`) REFERENCES `jenis_kain` (`jenis_kain_id`);

--
-- Constraints for table `manufaktur_records`
--
ALTER TABLE `manufaktur_records`
  ADD CONSTRAINT `manufaktur_records_bahan_baku_id_foreign` FOREIGN KEY (`bahan_baku_id`) REFERENCES `bahan_bakus` (`id`),
  ADD CONSTRAINT `manufaktur_records_jenis_kain_id_foreign` FOREIGN KEY (`jenis_kain_id`) REFERENCES `jenis_kain` (`jenis_kain_id`);

--
-- Constraints for table `pengukuran_dengan_target`
--
ALTER TABLE `pengukuran_dengan_target`
  ADD CONSTRAINT `pengukuran_dengan_target_customer_id_foreign` FOREIGN KEY (`customers_id`) REFERENCES `customers` (`customers_id`),
  ADD CONSTRAINT `pengukuran_dengan_target_jenis_kain_id_foreign` FOREIGN KEY (`jenis_kain_id`) REFERENCES `jenis_kain` (`jenis_kain_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `pengukuran_dengan_target_user_id_foreign` FOREIGN KEY (`users_id`) REFERENCES `users` (`users_id`) ON DELETE SET NULL;

--
-- Constraints for table `pengukuran_non_target`
--
ALTER TABLE `pengukuran_non_target`
  ADD CONSTRAINT `pengukuran_non_target_jenis_kain_id_foreign` FOREIGN KEY (`jenis_kain_id`) REFERENCES `jenis_kain` (`jenis_kain_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `pengukuran_non_target_manufacturing_job_id_foreign` FOREIGN KEY (`manufacturing_job_id`) REFERENCES `manufacturing_jobs` (`manufacturing_job_id`),
  ADD CONSTRAINT `pengukuran_non_target_manufaktur_record_id_foreign` FOREIGN KEY (`manufaktur_record_id`) REFERENCES `manufaktur_records` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `pengukuran_non_target_user_id_foreign` FOREIGN KEY (`users_id`) REFERENCES `users` (`users_id`) ON DELETE CASCADE;

--
-- Constraints for table `penjualan`
--
ALTER TABLE `penjualan`
  ADD CONSTRAINT `penjualan_customer_id_foreign` FOREIGN KEY (`customers_id`) REFERENCES `customers` (`customers_id`) ON DELETE SET NULL,
  ADD CONSTRAINT `penjualan_jenis_kain_id_foreign` FOREIGN KEY (`jenis_kain_id`) REFERENCES `jenis_kain` (`jenis_kain_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `penjualan_user_id_foreign` FOREIGN KEY (`users_id`) REFERENCES `users` (`users_id`) ON DELETE SET NULL;

--
-- Constraints for table `riwayat_gaji`
--
ALTER TABLE `riwayat_gaji`
  ADD CONSTRAINT `riwayat_gajis_jenis_kain_id_foreign` FOREIGN KEY (`jenis_kain_id`) REFERENCES `jenis_kain` (`jenis_kain_id`),
  ADD CONSTRAINT `riwayat_gajis_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`users_id`);

--
-- Constraints for table `riwayat_penerimaan_bahan`
--
ALTER TABLE `riwayat_penerimaan_bahan`
  ADD CONSTRAINT `riwayat_penerimaan_bahan_bahan_baku_id_foreign` FOREIGN KEY (`bahan_baku_id`) REFERENCES `bahan_baku` (`bahan_baku_id`),
  ADD CONSTRAINT `riwayat_penerimaan_bahan_supplier_id_foreign` FOREIGN KEY (`supplier_id`) REFERENCES `suppliers` (`suppliers_id`);

--
-- Constraints for table `riwayat_pengukuran`
--
ALTER TABLE `riwayat_pengukuran`
  ADD CONSTRAINT `riwayat_pengukuran_jenis_kain_id_foreign` FOREIGN KEY (`jenis_kain_id`) REFERENCES `jenis_kain` (`jenis_kain_id`) ON DELETE CASCADE;

--
-- Constraints for table `stok_kain`
--
ALTER TABLE `stok_kain`
  ADD CONSTRAINT `stok_kain_jenis_kain_id_foreign` FOREIGN KEY (`jenis_kain_id`) REFERENCES `jenis_kain` (`jenis_kain_id`) ON DELETE CASCADE;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_employee_id_foreign` FOREIGN KEY (`employee_id`) REFERENCES `employee_ids` (`employee_id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
