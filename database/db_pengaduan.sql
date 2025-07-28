-- --------------------------------------------------------
-- Host:                         127.0.0.1
-- Server version:               8.0.30 - MySQL Community Server - GPL
-- Server OS:                    Win64
-- HeidiSQL Version:             12.1.0.6537
-- --------------------------------------------------------

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET NAMES utf8 */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

-- Dumping structure for table apps_pengaduan.absensi
DROP TABLE IF EXISTS `absensi`;
CREATE TABLE IF NOT EXISTS `absensi` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `id_karyawan` bigint unsigned NOT NULL,
  `tgl_masuk` datetime NOT NULL,
  `tgl_keluar` datetime DEFAULT NULL,
  `status` enum('h','i','a','s','c','o','k') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `keterangan` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `absensi_id_karyawan_foreign` (`id_karyawan`),
  CONSTRAINT `absensi_id_karyawan_foreign` FOREIGN KEY (`id_karyawan`) REFERENCES `karyawan` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=10051 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table apps_pengaduan.absensi: ~9.782 rows (approximately)
INSERT INTO `absensi` (`id`, `id_karyawan`, `tgl_masuk`, `tgl_keluar`, `status`, `keterangan`, `created_at`, `updated_at`) VALUES
	(10045, 1004, '2025-07-26 19:07:08', NULL, 'k', NULL, '2025-07-27 12:07:08', '2025-07-27 12:07:08'),
	(10046, 1004, '2025-07-25 19:09:40', NULL, 'o', NULL, '2025-07-27 12:09:40', '2025-07-27 12:09:40'),
	(10047, 1004, '2025-07-24 19:10:38', '2025-07-27 19:10:56', 'h', NULL, '2025-07-27 12:10:38', '2025-07-27 12:10:56'),
	(10048, 1004, '2025-07-23 19:17:51', '2025-07-27 19:17:54', 'h', NULL, '2025-07-27 12:17:51', '2025-07-27 12:17:54'),
	(10049, 1004, '2025-07-22 19:33:00', NULL, 's', NULL, '2025-07-27 12:33:00', '2025-07-27 12:33:00'),
	(10050, 1004, '2025-07-21 22:00:07', '2025-07-27 22:32:26', 'h', NULL, '2025-07-27 15:00:07', '2025-07-27 15:32:26');

-- Dumping structure for table apps_pengaduan.cache
DROP TABLE IF EXISTS `cache`;
CREATE TABLE IF NOT EXISTS `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table apps_pengaduan.cache: ~5 rows (approximately)
INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
	('rrm-cache-admin@gmail.com|127.0.0.1', 'i:1;', 1753677889),
	('rrm-cache-admin@gmail.com|127.0.0.1:timer', 'i:1753677889;', 1753677889),
	('rrm-cache-livewire-rate-limiter:a17961fa74e9275d529f489537f179c05d50c2f3', 'i:1;', 1753692888),
	('rrm-cache-livewire-rate-limiter:a17961fa74e9275d529f489537f179c05d50c2f3:timer', 'i:1753692888;', 1753692888),
	('rrm-cache-spatie.permission.cache', 'a:3:{s:5:"alias";a:4:{s:1:"a";s:2:"id";s:1:"b";s:4:"name";s:1:"c";s:10:"guard_name";s:1:"r";s:5:"roles";}s:11:"permissions";a:185:{i:0;a:4:{s:1:"a";i:1;s:1:"b";s:12:"view_absensi";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:1;a:4:{s:1:"a";i:2;s:1:"b";s:16:"view_any_absensi";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:2;a:4:{s:1:"a";i:3;s:1:"b";s:14:"create_absensi";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:3;a:4:{s:1:"a";i:4;s:1:"b";s:14:"update_absensi";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:4;a:4:{s:1:"a";i:5;s:1:"b";s:15:"restore_absensi";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:5;a:4:{s:1:"a";i:6;s:1:"b";s:19:"restore_any_absensi";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:6;a:4:{s:1:"a";i:7;s:1:"b";s:17:"replicate_absensi";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:7;a:4:{s:1:"a";i:8;s:1:"b";s:15:"reorder_absensi";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:8;a:4:{s:1:"a";i:9;s:1:"b";s:14:"delete_absensi";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:9;a:4:{s:1:"a";i:10;s:1:"b";s:18:"delete_any_absensi";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:10;a:4:{s:1:"a";i:11;s:1:"b";s:20:"force_delete_absensi";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:11;a:4:{s:1:"a";i:12;s:1:"b";s:24:"force_delete_any_absensi";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:12;a:4:{s:1:"a";i:13;s:1:"b";s:11:"view_kantor";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:13;a:4:{s:1:"a";i:14;s:1:"b";s:15:"view_any_kantor";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:14;a:4:{s:1:"a";i:15;s:1:"b";s:13:"create_kantor";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:15;a:4:{s:1:"a";i:16;s:1:"b";s:13:"update_kantor";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:16;a:4:{s:1:"a";i:17;s:1:"b";s:14:"restore_kantor";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:17;a:4:{s:1:"a";i:18;s:1:"b";s:18:"restore_any_kantor";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:18;a:4:{s:1:"a";i:19;s:1:"b";s:16:"replicate_kantor";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:19;a:4:{s:1:"a";i:20;s:1:"b";s:14:"reorder_kantor";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:20;a:4:{s:1:"a";i:21;s:1:"b";s:13:"delete_kantor";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:21;a:4:{s:1:"a";i:22;s:1:"b";s:17:"delete_any_kantor";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:22;a:4:{s:1:"a";i:23;s:1:"b";s:19:"force_delete_kantor";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:23;a:4:{s:1:"a";i:24;s:1:"b";s:23:"force_delete_any_kantor";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:24;a:4:{s:1:"a";i:25;s:1:"b";s:13:"view_karyawan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:25;a:4:{s:1:"a";i:26;s:1:"b";s:17:"view_any_karyawan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:26;a:4:{s:1:"a";i:27;s:1:"b";s:15:"create_karyawan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:27;a:4:{s:1:"a";i:28;s:1:"b";s:15:"update_karyawan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:28;a:4:{s:1:"a";i:29;s:1:"b";s:16:"restore_karyawan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:29;a:4:{s:1:"a";i:30;s:1:"b";s:20:"restore_any_karyawan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:30;a:4:{s:1:"a";i:31;s:1:"b";s:18:"replicate_karyawan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:31;a:4:{s:1:"a";i:32;s:1:"b";s:16:"reorder_karyawan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:32;a:4:{s:1:"a";i:33;s:1:"b";s:15:"delete_karyawan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:33;a:4:{s:1:"a";i:34;s:1:"b";s:19:"delete_any_karyawan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:34;a:4:{s:1:"a";i:35;s:1:"b";s:21:"force_delete_karyawan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:35;a:4:{s:1:"a";i:36;s:1:"b";s:25:"force_delete_any_karyawan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:36;a:4:{s:1:"a";i:37;s:1:"b";s:14:"view_pengaduan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:37;a:4:{s:1:"a";i:38;s:1:"b";s:18:"view_any_pengaduan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:38;a:4:{s:1:"a";i:39;s:1:"b";s:16:"create_pengaduan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:39;a:4:{s:1:"a";i:40;s:1:"b";s:16:"update_pengaduan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:40;a:4:{s:1:"a";i:41;s:1:"b";s:17:"restore_pengaduan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:41;a:4:{s:1:"a";i:42;s:1:"b";s:21:"restore_any_pengaduan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:42;a:4:{s:1:"a";i:43;s:1:"b";s:19:"replicate_pengaduan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:43;a:4:{s:1:"a";i:44;s:1:"b";s:17:"reorder_pengaduan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:44;a:4:{s:1:"a";i:45;s:1:"b";s:16:"delete_pengaduan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:45;a:4:{s:1:"a";i:46;s:1:"b";s:20:"delete_any_pengaduan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:46;a:4:{s:1:"a";i:47;s:1:"b";s:22:"force_delete_pengaduan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:47;a:4:{s:1:"a";i:48;s:1:"b";s:26:"force_delete_any_pengaduan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:48;a:4:{s:1:"a";i:49;s:1:"b";s:21:"view_pengaduan::jenis";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:49;a:4:{s:1:"a";i:50;s:1:"b";s:25:"view_any_pengaduan::jenis";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:50;a:4:{s:1:"a";i:51;s:1:"b";s:23:"create_pengaduan::jenis";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:51;a:4:{s:1:"a";i:52;s:1:"b";s:23:"update_pengaduan::jenis";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:52;a:4:{s:1:"a";i:53;s:1:"b";s:24:"restore_pengaduan::jenis";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:53;a:4:{s:1:"a";i:54;s:1:"b";s:28:"restore_any_pengaduan::jenis";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:54;a:4:{s:1:"a";i:55;s:1:"b";s:26:"replicate_pengaduan::jenis";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:55;a:4:{s:1:"a";i:56;s:1:"b";s:24:"reorder_pengaduan::jenis";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:56;a:4:{s:1:"a";i:57;s:1:"b";s:23:"delete_pengaduan::jenis";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:57;a:4:{s:1:"a";i:58;s:1:"b";s:27:"delete_any_pengaduan::jenis";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:58;a:4:{s:1:"a";i:59;s:1:"b";s:29:"force_delete_pengaduan::jenis";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:59;a:4:{s:1:"a";i:60;s:1:"b";s:33:"force_delete_any_pengaduan::jenis";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:60;a:4:{s:1:"a";i:61;s:1:"b";s:15:"view_permission";s:1:"c";s:3:"web";s:1:"r";a:2:{i:0;i:1;i:1;i:4;}}i:61;a:4:{s:1:"a";i:62;s:1:"b";s:19:"view_any_permission";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:1;}}i:62;a:4:{s:1:"a";i:63;s:1:"b";s:17:"create_permission";s:1:"c";s:3:"web";s:1:"r";a:2:{i:0;i:1;i:1;i:3;}}i:63;a:4:{s:1:"a";i:64;s:1:"b";s:17:"update_permission";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:1;}}i:64;a:4:{s:1:"a";i:65;s:1:"b";s:18:"restore_permission";s:1:"c";s:3:"web";s:1:"r";a:2:{i:0;i:1;i:1;i:3;}}i:65;a:4:{s:1:"a";i:66;s:1:"b";s:22:"restore_any_permission";s:1:"c";s:3:"web";s:1:"r";a:2:{i:0;i:1;i:1;i:3;}}i:66;a:4:{s:1:"a";i:67;s:1:"b";s:20:"replicate_permission";s:1:"c";s:3:"web";s:1:"r";a:2:{i:0;i:1;i:1;i:3;}}i:67;a:4:{s:1:"a";i:68;s:1:"b";s:18:"reorder_permission";s:1:"c";s:3:"web";s:1:"r";a:2:{i:0;i:1;i:1;i:3;}}i:68;a:4:{s:1:"a";i:69;s:1:"b";s:17:"delete_permission";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:69;a:4:{s:1:"a";i:70;s:1:"b";s:21:"delete_any_permission";s:1:"c";s:3:"web";s:1:"r";a:2:{i:0;i:1;i:1;i:3;}}i:70;a:4:{s:1:"a";i:71;s:1:"b";s:23:"force_delete_permission";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:71;a:4:{s:1:"a";i:72;s:1:"b";s:27:"force_delete_any_permission";s:1:"c";s:3:"web";s:1:"r";a:2:{i:0;i:1;i:1;i:3;}}i:72;a:4:{s:1:"a";i:73;s:1:"b";s:21:"view_rekap::kehadiran";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:73;a:4:{s:1:"a";i:74;s:1:"b";s:25:"view_any_rekap::kehadiran";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:74;a:4:{s:1:"a";i:75;s:1:"b";s:23:"create_rekap::kehadiran";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:75;a:4:{s:1:"a";i:76;s:1:"b";s:23:"update_rekap::kehadiran";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:76;a:4:{s:1:"a";i:77;s:1:"b";s:24:"restore_rekap::kehadiran";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:77;a:4:{s:1:"a";i:78;s:1:"b";s:28:"restore_any_rekap::kehadiran";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:78;a:4:{s:1:"a";i:79;s:1:"b";s:26:"replicate_rekap::kehadiran";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:79;a:4:{s:1:"a";i:80;s:1:"b";s:24:"reorder_rekap::kehadiran";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:80;a:4:{s:1:"a";i:81;s:1:"b";s:23:"delete_rekap::kehadiran";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:81;a:4:{s:1:"a";i:82;s:1:"b";s:27:"delete_any_rekap::kehadiran";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:82;a:4:{s:1:"a";i:83;s:1:"b";s:29:"force_delete_rekap::kehadiran";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:83;a:4:{s:1:"a";i:84;s:1:"b";s:33:"force_delete_any_rekap::kehadiran";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:84;a:4:{s:1:"a";i:85;s:1:"b";s:9:"view_role";s:1:"c";s:3:"web";s:1:"r";a:2:{i:0;i:1;i:1;i:4;}}i:85;a:4:{s:1:"a";i:86;s:1:"b";s:13:"view_any_role";s:1:"c";s:3:"web";s:1:"r";a:2:{i:0;i:1;i:1;i:4;}}i:86;a:4:{s:1:"a";i:87;s:1:"b";s:11:"create_role";s:1:"c";s:3:"web";s:1:"r";a:2:{i:0;i:1;i:1;i:3;}}i:87;a:4:{s:1:"a";i:88;s:1:"b";s:11:"update_role";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:1;}}i:88;a:4:{s:1:"a";i:89;s:1:"b";s:12:"restore_role";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:89;a:4:{s:1:"a";i:90;s:1:"b";s:16:"restore_any_role";s:1:"c";s:3:"web";s:1:"r";a:2:{i:0;i:1;i:1;i:3;}}i:90;a:4:{s:1:"a";i:91;s:1:"b";s:14:"replicate_role";s:1:"c";s:3:"web";s:1:"r";a:2:{i:0;i:1;i:1;i:3;}}i:91;a:4:{s:1:"a";i:92;s:1:"b";s:12:"reorder_role";s:1:"c";s:3:"web";s:1:"r";a:2:{i:0;i:1;i:1;i:3;}}i:92;a:4:{s:1:"a";i:93;s:1:"b";s:11:"delete_role";s:1:"c";s:3:"web";s:1:"r";a:2:{i:0;i:1;i:1;i:3;}}i:93;a:4:{s:1:"a";i:94;s:1:"b";s:15:"delete_any_role";s:1:"c";s:3:"web";s:1:"r";a:2:{i:0;i:1;i:1;i:3;}}i:94;a:4:{s:1:"a";i:95;s:1:"b";s:17:"force_delete_role";s:1:"c";s:3:"web";s:1:"r";a:2:{i:0;i:1;i:1;i:3;}}i:95;a:4:{s:1:"a";i:96;s:1:"b";s:21:"force_delete_any_role";s:1:"c";s:3:"web";s:1:"r";a:2:{i:0;i:1;i:1;i:3;}}i:96;a:4:{s:1:"a";i:97;s:1:"b";s:15:"view_slip::gaji";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:97;a:4:{s:1:"a";i:98;s:1:"b";s:19:"view_any_slip::gaji";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:98;a:4:{s:1:"a";i:99;s:1:"b";s:17:"create_slip::gaji";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:99;a:4:{s:1:"a";i:100;s:1:"b";s:17:"update_slip::gaji";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:100;a:4:{s:1:"a";i:101;s:1:"b";s:18:"restore_slip::gaji";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:101;a:4:{s:1:"a";i:102;s:1:"b";s:22:"restore_any_slip::gaji";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:102;a:4:{s:1:"a";i:103;s:1:"b";s:20:"replicate_slip::gaji";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:103;a:4:{s:1:"a";i:104;s:1:"b";s:18:"reorder_slip::gaji";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:104;a:4:{s:1:"a";i:105;s:1:"b";s:17:"delete_slip::gaji";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:105;a:4:{s:1:"a";i:106;s:1:"b";s:21:"delete_any_slip::gaji";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:106;a:4:{s:1:"a";i:107;s:1:"b";s:23:"force_delete_slip::gaji";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:107;a:4:{s:1:"a";i:108;s:1:"b";s:27:"force_delete_any_slip::gaji";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:108;a:4:{s:1:"a";i:109;s:1:"b";s:23:"view_status::pernikahan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:109;a:4:{s:1:"a";i:110;s:1:"b";s:27:"view_any_status::pernikahan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:110;a:4:{s:1:"a";i:111;s:1:"b";s:25:"create_status::pernikahan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:111;a:4:{s:1:"a";i:112;s:1:"b";s:25:"update_status::pernikahan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:112;a:4:{s:1:"a";i:113;s:1:"b";s:26:"restore_status::pernikahan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:113;a:4:{s:1:"a";i:114;s:1:"b";s:30:"restore_any_status::pernikahan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:114;a:4:{s:1:"a";i:115;s:1:"b";s:28:"replicate_status::pernikahan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:115;a:4:{s:1:"a";i:116;s:1:"b";s:26:"reorder_status::pernikahan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:116;a:4:{s:1:"a";i:117;s:1:"b";s:25:"delete_status::pernikahan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:117;a:4:{s:1:"a";i:118;s:1:"b";s:29:"delete_any_status::pernikahan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:118;a:4:{s:1:"a";i:119;s:1:"b";s:31:"force_delete_status::pernikahan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:119;a:4:{s:1:"a";i:120;s:1:"b";s:35:"force_delete_any_status::pernikahan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:120;a:4:{s:1:"a";i:121;s:1:"b";s:9:"view_user";s:1:"c";s:3:"web";s:1:"r";a:2:{i:0;i:1;i:1;i:4;}}i:121;a:4:{s:1:"a";i:122;s:1:"b";s:13:"view_any_user";s:1:"c";s:3:"web";s:1:"r";a:2:{i:0;i:1;i:1;i:4;}}i:122;a:4:{s:1:"a";i:123;s:1:"b";s:11:"create_user";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:123;a:4:{s:1:"a";i:124;s:1:"b";s:11:"update_user";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:124;a:4:{s:1:"a";i:125;s:1:"b";s:12:"restore_user";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:125;a:4:{s:1:"a";i:126;s:1:"b";s:16:"restore_any_user";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:126;a:4:{s:1:"a";i:127;s:1:"b";s:14:"replicate_user";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:127;a:4:{s:1:"a";i:128;s:1:"b";s:12:"reorder_user";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:128;a:4:{s:1:"a";i:129;s:1:"b";s:11:"delete_user";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:129;a:4:{s:1:"a";i:130;s:1:"b";s:15:"delete_any_user";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:130;a:4:{s:1:"a";i:131;s:1:"b";s:17:"force_delete_user";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:131;a:4:{s:1:"a";i:132;s:1:"b";s:21:"force_delete_any_user";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:132;a:4:{s:1:"a";i:133;s:1:"b";s:15:"view_pendidikan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:133;a:4:{s:1:"a";i:134;s:1:"b";s:19:"view_any_pendidikan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:134;a:4:{s:1:"a";i:135;s:1:"b";s:17:"create_pendidikan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:135;a:4:{s:1:"a";i:136;s:1:"b";s:17:"update_pendidikan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:136;a:4:{s:1:"a";i:137;s:1:"b";s:18:"restore_pendidikan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:137;a:4:{s:1:"a";i:138;s:1:"b";s:22:"restore_any_pendidikan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:138;a:4:{s:1:"a";i:139;s:1:"b";s:20:"replicate_pendidikan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:139;a:4:{s:1:"a";i:140;s:1:"b";s:18:"reorder_pendidikan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:140;a:4:{s:1:"a";i:141;s:1:"b";s:17:"delete_pendidikan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:141;a:4:{s:1:"a";i:142;s:1:"b";s:21:"delete_any_pendidikan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:142;a:4:{s:1:"a";i:143;s:1:"b";s:23:"force_delete_pendidikan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:143;a:4:{s:1:"a";i:144;s:1:"b";s:27:"force_delete_any_pendidikan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:144;a:4:{s:1:"a";i:145;s:1:"b";s:12:"view_jabatan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:145;a:4:{s:1:"a";i:146;s:1:"b";s:16:"view_any_jabatan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:146;a:4:{s:1:"a";i:147;s:1:"b";s:14:"create_jabatan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:147;a:4:{s:1:"a";i:148;s:1:"b";s:14:"update_jabatan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:148;a:4:{s:1:"a";i:149;s:1:"b";s:15:"restore_jabatan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:149;a:4:{s:1:"a";i:150;s:1:"b";s:19:"restore_any_jabatan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:150;a:4:{s:1:"a";i:151;s:1:"b";s:17:"replicate_jabatan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:151;a:4:{s:1:"a";i:152;s:1:"b";s:15:"reorder_jabatan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:152;a:4:{s:1:"a";i:153;s:1:"b";s:14:"delete_jabatan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:153;a:4:{s:1:"a";i:154;s:1:"b";s:18:"delete_any_jabatan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:154;a:4:{s:1:"a";i:155;s:1:"b";s:20:"force_delete_jabatan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:155;a:4:{s:1:"a";i:156;s:1:"b";s:24:"force_delete_any_jabatan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:156;a:4:{s:1:"a";i:157;s:1:"b";s:15:"view_penggajian";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:157;a:4:{s:1:"a";i:158;s:1:"b";s:19:"view_any_penggajian";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:158;a:4:{s:1:"a";i:159;s:1:"b";s:17:"create_penggajian";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:159;a:4:{s:1:"a";i:160;s:1:"b";s:17:"update_penggajian";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:160;a:4:{s:1:"a";i:161;s:1:"b";s:18:"restore_penggajian";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:161;a:4:{s:1:"a";i:162;s:1:"b";s:22:"restore_any_penggajian";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:162;a:4:{s:1:"a";i:163;s:1:"b";s:20:"replicate_penggajian";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:163;a:4:{s:1:"a";i:164;s:1:"b";s:18:"reorder_penggajian";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:164;a:4:{s:1:"a";i:165;s:1:"b";s:17:"delete_penggajian";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:165;a:4:{s:1:"a";i:166;s:1:"b";s:21:"delete_any_penggajian";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:166;a:4:{s:1:"a";i:167;s:1:"b";s:23:"force_delete_penggajian";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:167;a:4:{s:1:"a";i:168;s:1:"b";s:27:"force_delete_any_penggajian";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:168;a:4:{s:1:"a";i:169;s:1:"b";s:26:"widget_GrafikAbsensiHarian";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:169;a:4:{s:1:"a";i:170;s:1:"b";s:20:"widget_GrafikAbsensi";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:170;a:4:{s:1:"a";i:171;s:1:"b";s:22:"widget_GrafikPengaduan";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:171;a:4:{s:1:"a";i:172;s:1:"b";s:31:"widget_GrafikPengaduanPerKantor";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:172;a:4:{s:1:"a";i:173;s:1:"b";s:18:"access_admin_panel";s:1:"c";s:3:"web";s:1:"r";a:3:{i:0;i:1;i:1;i:3;i:2;i:4;}}i:173;a:4:{s:1:"a";i:174;s:1:"b";s:13:"view_himbauan";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:1;}}i:174;a:4:{s:1:"a";i:175;s:1:"b";s:17:"view_any_himbauan";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:1;}}i:175;a:4:{s:1:"a";i:176;s:1:"b";s:15:"create_himbauan";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:1;}}i:176;a:4:{s:1:"a";i:177;s:1:"b";s:15:"update_himbauan";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:1;}}i:177;a:4:{s:1:"a";i:178;s:1:"b";s:16:"restore_himbauan";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:1;}}i:178;a:4:{s:1:"a";i:179;s:1:"b";s:20:"restore_any_himbauan";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:1;}}i:179;a:4:{s:1:"a";i:180;s:1:"b";s:18:"replicate_himbauan";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:1;}}i:180;a:4:{s:1:"a";i:181;s:1:"b";s:16:"reorder_himbauan";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:1;}}i:181;a:4:{s:1:"a";i:182;s:1:"b";s:15:"delete_himbauan";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:1;}}i:182;a:4:{s:1:"a";i:183;s:1:"b";s:19:"delete_any_himbauan";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:1;}}i:183;a:4:{s:1:"a";i:184;s:1:"b";s:21:"force_delete_himbauan";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:1;}}i:184;a:4:{s:1:"a";i:185;s:1:"b";s:25:"force_delete_any_himbauan";s:1:"c";s:3:"web";s:1:"r";a:1:{i:0;i:1;}}}s:5:"roles";a:3:{i:0;a:3:{s:1:"a";i:1;s:1:"b";s:11:"super_admin";s:1:"c";s:3:"web";}i:1;a:3:{s:1:"a";i:3;s:1:"b";s:5:"Staff";s:1:"c";s:3:"web";}i:2;a:3:{s:1:"a";i:4;s:1:"b";s:5:"Admin";s:1:"c";s:3:"web";}}}', 1753763490),
	('rrm-cache-super_admin@admin.com|127.0.0.1', 'i:2;', 1753677898),
	('rrm-cache-super_admin@admin.com|127.0.0.1:timer', 'i:1753677898;', 1753677898),
	('rrm-cache-super_admin@gmail.com|127.0.0.1', 'i:1;', 1753677894),
	('rrm-cache-super_admin@gmail.com|127.0.0.1:timer', 'i:1753677894;', 1753677894);

-- Dumping structure for table apps_pengaduan.cache_locks
DROP TABLE IF EXISTS `cache_locks`;
CREATE TABLE IF NOT EXISTS `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL,
  PRIMARY KEY (`key`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table apps_pengaduan.cache_locks: ~0 rows (approximately)

-- Dumping structure for table apps_pengaduan.failed_jobs
DROP TABLE IF EXISTS `failed_jobs`;
CREATE TABLE IF NOT EXISTS `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table apps_pengaduan.failed_jobs: ~0 rows (approximately)

-- Dumping structure for table apps_pengaduan.himbauan
DROP TABLE IF EXISTS `himbauan`;
CREATE TABLE IF NOT EXISTS `himbauan` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `id_under` bigint unsigned DEFAULT NULL,
  `judul` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `isi` text COLLATE utf8mb4_unicode_ci,
  `file` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT '0',
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `himbauan_id_under_foreign` (`id_under`),
  CONSTRAINT `himbauan_id_under_foreign` FOREIGN KEY (`id_under`) REFERENCES `kantor` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table apps_pengaduan.himbauan: ~2 rows (approximately)
INSERT INTO `himbauan` (`id`, `id_under`, `judul`, `isi`, `file`, `created_at`, `is_active`, `updated_at`) VALUES
	(3, 1, 'Halo sahabat BUMA 👋🏻', 'SEMANGAT PAGI !\n\nHalo sahabat BUMA 👋🏻\n\nCuaca sekarang lagi panas banget ya ☀️🥵 \n\nSahabat BUMA yang bekerja di luar ruangan jangan lupa minum air agar tetap terhidrasi ya.. 💧\n\nKarena itu Minkes membagikan buletin kesehatan tentang "Heat Stroke"  yuk dibaca dan pahami agar kita mengerti cara pencegahan dan penanganan apabila ada yang terkena Heat Stroke\n\nSalam Sehat 💪🏻', 'himbauan/d7a87965-46de-4093-8418-0da5e3c61744.jpeg', '2025-07-27 13:26:54', 1, '2025-07-27 17:41:58'),
	(4, 1, 'Beberapa Kerusakan Kantor', 'Silahkan kumpul di kantor pusat hari ini ..', 'himbauan/1749118429319_8103631.webp', '2025-07-27 17:43:03', 0, '2025-07-28 05:51:10');

-- Dumping structure for table apps_pengaduan.jabatan
DROP TABLE IF EXISTS `jabatan`;
CREATE TABLE IF NOT EXISTS `jabatan` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nama` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table apps_pengaduan.jabatan: ~9 rows (approximately)
INSERT INTO `jabatan` (`id`, `nama`, `created_at`, `updated_at`) VALUES
	(1, 'Direktur Utama', NULL, NULL),
	(2, 'Direktur Operasional', NULL, NULL),
	(3, 'Direktur Keuangan', NULL, NULL),
	(4, 'General Manager', NULL, NULL),
	(5, 'Manager Produksi', NULL, NULL),
	(6, 'Kepala Bagian HRD', NULL, NULL),
	(7, 'Staf Administrasi', NULL, NULL),
	(8, 'Staf Keuangan', NULL, NULL),
	(9, 'Staf HRD', NULL, NULL),
	(10, 'Petugas Kebersihan', NULL, NULL),
	(11, 'Security', NULL, NULL);

-- Dumping structure for table apps_pengaduan.jobs
DROP TABLE IF EXISTS `jobs`;
CREATE TABLE IF NOT EXISTS `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table apps_pengaduan.jobs: ~0 rows (approximately)

-- Dumping structure for table apps_pengaduan.job_batches
DROP TABLE IF EXISTS `job_batches`;
CREATE TABLE IF NOT EXISTS `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table apps_pengaduan.job_batches: ~0 rows (approximately)

-- Dumping structure for table apps_pengaduan.kantor
DROP TABLE IF EXISTS `kantor`;
CREATE TABLE IF NOT EXISTS `kantor` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nama` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `alamat` text COLLATE utf8mb4_unicode_ci,
  `kota` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `no_telp` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nama_cp` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `no_telp_cp` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `kantor_nama_unique` (`nama`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table apps_pengaduan.kantor: ~2 rows (approximately)
INSERT INTO `kantor` (`id`, `nama`, `alamat`, `kota`, `no_telp`, `nama_cp`, `no_telp_cp`, `is_active`, `created_at`, `updated_at`) VALUES
	(1, 'Sis', 'Jr. Sukajadi No. 143, Blitar 65353, NTB', 'Bandar Lampung', '0826 916 736', 'Salimah Nurdiyanti', '028 0893 8404', 1, '2025-07-16 18:40:27', '2025-07-16 18:40:27'),
	(2, 'Office', 'Ki. Sudirman No. 384, Padangsidempuan 85372, Kalteng', 'Ambon', '(+62) 26 2445 6980', 'Jasmin Farida S.IP', '(+62) 837 6248 0941', 1, '2025-07-16 18:40:27', '2025-07-16 18:40:27'),
	(3, 'Buma', 'Ds. Ki Hajar Dewantara No. 118, Manado 11198, DKI', 'Ambon', '(+62) 231 3821 5231', 'Karen Nuraini', '0929 3259 9754', 1, '2025-07-16 18:40:27', '2025-07-16 18:40:27');

-- Dumping structure for table apps_pengaduan.karyawan
DROP TABLE IF EXISTS `karyawan`;
CREATE TABLE IF NOT EXISTS `karyawan` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `id_user` bigint unsigned NOT NULL,
  `id_status_pernikahan` bigint unsigned NOT NULL,
  `id_pendidikan` bigint unsigned NOT NULL,
  `id_kantor` bigint unsigned NOT NULL,
  `id_jabatan` bigint unsigned DEFAULT NULL,
  `nik` varchar(16) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nrp` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `lokasi_kerja` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `nama` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `no_hp` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `alamat` text COLLATE utf8mb4_unicode_ci,
  `kota` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tanggal_lahir` date DEFAULT NULL,
  `jenis_kelamin` varchar(1) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `agama` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `foto` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `file_slip_gaji` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `no_bpjs_tk` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `no_bpjs_kes` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `no_rekening` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tanggal_masuk` date DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `karyawan_nik_unique` (`nik`),
  UNIQUE KEY `karyawan_email_unique` (`email`),
  UNIQUE KEY `nrp` (`nrp`),
  KEY `karyawan_id_pendidikan_foreign` (`id_pendidikan`),
  KEY `karyawan_id_status_pernikahan_foreign` (`id_status_pernikahan`),
  KEY `karyawan_id_kantor_foreign` (`id_kantor`),
  KEY `karyawan_id_jabatan_foreign` (`id_jabatan`),
  KEY `karyawan_id_user_foreign` (`id_user`),
  CONSTRAINT `karyawan_id_jabatan_foreign` FOREIGN KEY (`id_jabatan`) REFERENCES `jabatan` (`id`) ON DELETE SET NULL,
  CONSTRAINT `karyawan_id_kantor_foreign` FOREIGN KEY (`id_kantor`) REFERENCES `kantor` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `karyawan_id_pendidikan_foreign` FOREIGN KEY (`id_pendidikan`) REFERENCES `pendidikan` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `karyawan_id_status_pernikahan_foreign` FOREIGN KEY (`id_status_pernikahan`) REFERENCES `status_pernikahan` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `karyawan_id_user_foreign` FOREIGN KEY (`id_user`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=1005 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table apps_pengaduan.karyawan: ~4 rows (approximately)
INSERT INTO `karyawan` (`id`, `id_user`, `id_status_pernikahan`, `id_pendidikan`, `id_kantor`, `id_jabatan`, `nik`, `nrp`, `lokasi_kerja`, `nama`, `email`, `no_hp`, `alamat`, `kota`, `tanggal_lahir`, `jenis_kelamin`, `agama`, `foto`, `file_slip_gaji`, `no_bpjs_tk`, `no_bpjs_kes`, `no_rekening`, `tanggal_masuk`, `is_active`, `created_at`, `updated_at`) VALUES
	(1, 1, 1, 4, 1, 3, '3278470729699097', '412341231231', 'Jakarta', 'Julia Rahmawati M.Kom.', 'aryani.latika@example.org', '(+62) 980 9841 539', 'Psr. Moch. Ramdan No. 230, Palu 74497, Kepri', NULL, '1997-01-18', 'P', 'Islam', 'karyawan_fotos/01K0G7CMWKC8CKQFN9RAW0VR4X.jpg', 'slip-gaji/01K15ZGV0529E1QGMY05YQ5NBX.pdf', '1181242597236013', '2823529859579294', '1927392765971979', '1973-09-13', 1, '2025-07-16 18:40:32', '2025-07-27 13:00:28'),
	(2, 2, 2, 5, 3, 11, '7716933836466693', '21235212222', 'Jakarta', 'Limar Widodo', 'owacana@example.org', '0326 8590 297', 'Ki. Abang No. 209, Palangka Raya 59293, Kalbar', NULL, '1982-10-11', 'P', 'Budha', 'karyawan_fotos/01K0TCZ7WTD2R73BEVFPP9V9Y6.jpg', NULL, '1698455035909519', '7940378041351157', '1473018013712278', '1980-03-28', 1, '2025-07-16 18:40:32', '2025-07-27 12:59:36'),
	(3, 3, 5, 5, 1, NULL, '4760377540559542', NULL, NULL, 'Among Wahyudin M.TI.', 'purwanti.arta@example.net', '021 5708 1731', 'Gg. Kebangkitan Nasional No. 648, Surakarta 78214, Babel', NULL, '1998-05-02', 'L', 'Hindu', 'karyawan_fotos/01K0G7D6XX6M9RMXXHECCVDNYE.jpg', NULL, '0628786875744552', '9412674744634402', '5376676404040472', '1975-02-21', 1, '2025-07-16 18:40:32', '2025-07-19 02:15:00'),
	(1004, 1004, 2, 7, 1, 1, '8787876765656545', '23123123123213232', 'Jakarta', 'Cita Citata', 'ranran250880@gmail.com', '02157081731', 'Gg. Bakti No. 20, Bekasi 38170, Babel', 'Bandung', '2025-07-24', 'L', 'Kristen', 'karyawan_fotos/01K1635EAW84CFST3KC1FSYSQ8.jpg', 'slip-gaji/01K1699NNDDSJM6XFVNA21X2Z1.pdf', '1698455035909519', '7940378041351157', '1473018013712278', NULL, 1, '2025-07-24 09:34:00', '2025-07-27 15:51:19');

-- Dumping structure for table apps_pengaduan.migrations
DROP TABLE IF EXISTS `migrations`;
CREATE TABLE IF NOT EXISTS `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table apps_pengaduan.migrations: ~17 rows (approximately)
INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
	(1, '0001_01_01_000000_create_users_table', 1),
	(2, '0001_01_01_000001_create_cache_table', 1),
	(3, '0001_01_01_000002_create_jobs_table', 1),
	(4, '2025_07_09_010920_create_pendidikans_table', 1),
	(5, '2025_07_09_010921_create_status_pernikahans_table', 1),
	(6, '2025_07_09_010922_create_karyawans_table', 1),
	(7, '2025_07_09_084601_create_absensis_table', 1),
	(8, '2025_07_10_002720_create_pengaduan_jenis_table', 1),
	(9, '2025_07_10_002721_create_pengaduans_table', 1),
	(10, '2025_07_10_005324_create_pengaduan_fotos_table', 1),
	(11, '2025_07_10_022055_add_ket_to_pengaduan_foto_table', 1),
	(12, '2025_07_10_053101_create_kantors_table', 1),
	(13, '2025_07_10_053102_add_id_kantor', 1),
	(14, '2025_07_10_155419_create_permission_tables', 1),
	(15, '2025_07_22_162404_create_penggajians_table', 2),
	(16, '2025_07_23_091754_add_to_kry_nrp_jabatan_lokasi_kerja', 3),
	(17, '2025_07_23_092355_create_jabatans_table', 4),
	(18, '2025_07_23_092512_add_id_karyawan_to_karyawan', 5),
	(19, '2025_07_24_162727_add_kota_to_karyawan', 6),
	(20, '2025_07_27_145450_create_himbauans_table', 7),
	(21, '2025_07_27_201053_add_id_under_di_himbauan', 8),
	(22, '2025_07_27_201054_add_id_under_di_himbauan', 9);

-- Dumping structure for table apps_pengaduan.model_has_permissions
DROP TABLE IF EXISTS `model_has_permissions`;
CREATE TABLE IF NOT EXISTS `model_has_permissions` (
  `permission_id` bigint unsigned NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`),
  CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table apps_pengaduan.model_has_permissions: ~0 rows (approximately)

-- Dumping structure for table apps_pengaduan.model_has_roles
DROP TABLE IF EXISTS `model_has_roles`;
CREATE TABLE IF NOT EXISTS `model_has_roles` (
  `role_id` bigint unsigned NOT NULL,
  `model_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`),
  CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table apps_pengaduan.model_has_roles: ~7 rows (approximately)
INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
	(1, 'App\\Models\\User', 1),
	(4, 'App\\Models\\User', 2),
	(3, 'App\\Models\\User', 3),
	(3, 'App\\Models\\User', 4),
	(1, 'App\\Models\\User', 1004),
	(2, 'App\\Models\\User', 1004),
	(2, 'App\\Models\\User', 1008);

-- Dumping structure for table apps_pengaduan.password_reset_tokens
DROP TABLE IF EXISTS `password_reset_tokens`;
CREATE TABLE IF NOT EXISTS `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table apps_pengaduan.password_reset_tokens: ~0 rows (approximately)

-- Dumping structure for table apps_pengaduan.pendidikan
DROP TABLE IF EXISTS `pendidikan`;
CREATE TABLE IF NOT EXISTS `pendidikan` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nama` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table apps_pengaduan.pendidikan: ~10 rows (approximately)
INSERT INTO `pendidikan` (`id`, `nama`, `created_at`, `updated_at`) VALUES
	(1, 'S1', '2025-07-16 18:40:27', '2025-07-16 18:40:27'),
	(2, 'D2', '2025-07-16 18:40:27', '2025-07-16 18:40:27'),
	(3, 'D4', '2025-07-16 18:40:27', '2025-07-16 18:40:27'),
	(4, 'S3', '2025-07-16 18:40:27', '2025-07-16 18:40:27'),
	(5, 'SMA', '2025-07-16 18:40:27', '2025-07-16 18:40:27'),
	(6, 'D1', '2025-07-16 18:40:27', '2025-07-16 18:40:27'),
	(7, 'D3', '2025-07-16 18:40:27', '2025-07-16 18:40:27'),
	(8, 'SD', '2025-07-16 18:40:27', '2025-07-16 18:40:27'),
	(9, 'SMP', '2025-07-16 18:40:27', '2025-07-16 18:40:27'),
	(10, 'S2', '2025-07-16 18:40:27', '2025-07-16 18:40:27');

-- Dumping structure for table apps_pengaduan.pengaduan
DROP TABLE IF EXISTS `pengaduan`;
CREATE TABLE IF NOT EXISTS `pengaduan` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `id_karyawan` bigint unsigned NOT NULL,
  `id_jns_pengaduan` bigint unsigned NOT NULL,
  `no_pengaduan` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `tgl_pengaduan` datetime DEFAULT NULL,
  `judul` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deskripsi` text COLLATE utf8mb4_unicode_ci,
  `lokasi` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `pengaduan_no_pengaduan_unique` (`no_pengaduan`),
  KEY `pengaduan_id_jns_pengaduan_foreign` (`id_jns_pengaduan`),
  KEY `pengaduan_id_karyawan_foreign` (`id_karyawan`),
  CONSTRAINT `pengaduan_id_jns_pengaduan_foreign` FOREIGN KEY (`id_jns_pengaduan`) REFERENCES `pengaduan_jenis` (`id`) ON DELETE RESTRICT ON UPDATE RESTRICT,
  CONSTRAINT `pengaduan_id_karyawan_foreign` FOREIGN KEY (`id_karyawan`) REFERENCES `karyawan` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=119 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table apps_pengaduan.pengaduan: ~13 rows (approximately)
INSERT INTO `pengaduan` (`id`, `id_karyawan`, `id_jns_pengaduan`, `no_pengaduan`, `tgl_pengaduan`, `judul`, `deskripsi`, `lokasi`, `status`, `is_active`, `created_at`, `updated_at`) VALUES
	(105, 2, 1, 'P-23072025-0002', '2025-07-23 15:45:00', 'Gangguan internet tidak stabil', 'Sejak pagi koneksi RT/RW net sering putus nyambung. Mohon perbaikan.', 'Jl. Melati RT 03 RW 04', 'Proses', 1, '2025-07-23 08:45:51', '2025-07-28 04:47:15'),
	(107, 2, 1, 'P-23072025-0004', '2025-07-23 16:32:00', 'Kabel putus kena pohon tumbang', 'Kabel utama putus karena pohon tumbang saat hujan deras malam tadi.', 'Jl. Mawar RT 05 RW 02', 'Proses', 1, '2025-07-23 09:32:49', '2025-07-23 09:32:49'),
	(108, 2, 1, 'P-23072025-0005', '2025-07-23 16:36:00', 'Speed internet sangat lambat', 'Koneksi internet hanya dapat 0.5 Mbps padahal langganan 10 Mbps', 'Jl. Kenanga RT 02 RW 01', 'Baru', 1, '2025-07-23 09:36:14', '2025-07-23 09:36:14'),
	(109, 1004, 1, 'P-24072025-0001', '2025-07-24 18:41:00', 'Router tidak menyala', 'Router pelanggan mati total, sudah dicoba ganti kabel power.', 'Jl. Dahlia RT 04 RW 03', 'Proses', 0, '2025-07-24 11:42:39', '2025-07-28 09:41:25'),
	(110, 1004, 2, 'P-24072025-0002', '2025-07-24 20:06:00', 'Tidak ada internet sejak kemarin', 'Koneksi tidak ada sejak 23 Juli pagi. Tidak bisa akses sama sekali.', 'Jl. Anggrek RT 01 RW 05', 'Proses', 0, '2025-07-24 13:06:52', '2025-07-28 09:27:53'),
	(111, 1004, 1, 'P-24072025-0003', '2025-07-24 20:14:00', 'Gangguan Gg Imi Rumah Pak Rohman', 'Kabel putus karna badai', 'Jl. Sembarangan no.; 120 Jkpus', 'Baru', 0, '2025-07-24 13:14:44', '2025-07-28 09:27:55'),
	(112, 1004, 1, 'P-24072025-0004', '2025-07-24 21:58:00', 'Daftar Ulang Atas Nama Ibrohim', 'Tarikan kabel yang pertama di tarik ulang', 'Jl. Cicadas No. 17', 'Selesai', 0, '2025-07-24 14:59:22', '2025-07-28 06:03:31'),
	(113, 1004, 2, 'P-25072025-0001', '2025-07-25 02:31:00', 'Mac Kekunci BIOS', 'Perbaikan ke service senter MAC', 'Jl. Sembarangan no.; 120 Jkpus', 'Proses', 0, '2025-07-24 19:32:17', '2025-07-28 09:27:32'),
	(114, 1004, 1, 'P-25072025-0002', '2025-07-25 03:02:00', 'Pengecekan Jaringan Curug', 'gangguan masalah kabel putus', 'Jl. Sembarangan no.; 120 Jkpus', 'Selesai', 0, '2025-07-24 20:03:29', '2025-07-28 09:27:50'),
	(115, 1004, 1, 'P-25072025-0003', '2025-07-25 03:06:00', 'Testing Buat laporan', 'asdasdsad', 'Jl. Sembarangan', 'Baru', 0, '2025-07-24 20:08:08', '2025-07-27 17:51:08'),
	(116, 1004, 1, 'P-25072025-0004', '2025-07-25 03:11:00', 'Testing Buat laporan', 'asdsad', 'sadsadsadas', 'Baru', 0, '2025-07-24 20:13:18', '2025-07-27 17:50:38'),
	(117, 1004, 1, 'P-25072025-0005', '2025-07-25 03:38:00', 'Testing Buat laporan', 'asdasd', 'asdasd', 'Baru', 0, '2025-07-24 20:39:03', '2025-07-27 17:50:33'),
	(118, 1004, 2, 'P-25072025-0006', '2025-07-25 08:40:00', 'Kumpulan Gadis Desa', 'Dijual', 'Jl. Sembarangan no.; 120 Jkpus', 'Baru', 0, '2025-07-25 01:41:32', '2025-07-27 17:48:49');

-- Dumping structure for table apps_pengaduan.pengaduan_foto
DROP TABLE IF EXISTS `pengaduan_foto`;
CREATE TABLE IF NOT EXISTS `pengaduan_foto` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `id_pengaduan` bigint unsigned NOT NULL,
  `foto` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `keterangan` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `pengaduan_foto_id_pengaduan_foreign` (`id_pengaduan`),
  CONSTRAINT `pengaduan_foto_id_pengaduan_foreign` FOREIGN KEY (`id_pengaduan`) REFERENCES `pengaduan` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=74 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table apps_pengaduan.pengaduan_foto: ~22 rows (approximately)
INSERT INTO `pengaduan_foto` (`id`, `id_pengaduan`, `foto`, `created_at`, `updated_at`, `keterangan`) VALUES
	(33, 105, 'pengaduan_fotos/6880a50c13f01.jpg', '2025-07-23 09:02:04', '2025-07-23 09:02:04', NULL),
	(39, 108, 'pengaduan_fotos/6880ad0e4742c.jpg', '2025-07-23 09:36:14', '2025-07-23 09:36:14', NULL),
	(40, 109, 'pengaduan_fotos/68821c2fe8ef7.jpeg', '2025-07-24 11:42:39', '2025-07-24 11:42:39', NULL),
	(41, 110, 'pengaduan_fotos/68822fec8d604.jpg', '2025-07-24 13:06:52', '2025-07-24 13:06:52', NULL),
	(42, 111, 'pengaduan_fotos/688231c45000f.jpg', '2025-07-24 13:14:44', '2025-07-24 13:14:44', NULL),
	(43, 109, 'pengaduan_fotos/688238665e135.jpg', '2025-07-24 13:43:02', '2025-07-24 13:43:02', NULL),
	(44, 112, 'pengaduan_fotos/68824a4ae032d.jpg', '2025-07-24 14:59:22', '2025-07-24 14:59:22', NULL),
	(45, 112, 'pengaduan_fotos/68827c0831363.png', '2025-07-24 18:31:36', '2025-07-24 18:31:36', NULL),
	(46, 112, 'pengaduan_fotos/68827c0833fb0.jpg', '2025-07-24 18:31:36', '2025-07-24 18:31:36', NULL),
	(47, 113, 'pengaduan_fotos/68828a898b20a.jpg', '2025-07-24 19:33:29', '2025-07-24 19:33:29', NULL),
	(48, 113, 'pengaduan_fotos/68828b24773c6.jpg', '2025-07-24 19:36:04', '2025-07-24 19:36:04', NULL),
	(49, 114, 'pengaduan_fotos/688291aa1021d.png', '2025-07-24 20:03:54', '2025-07-24 20:03:54', NULL),
	(50, 114, 'pengaduan_fotos/688291aa12769.jpeg', '2025-07-24 20:03:54', '2025-07-24 20:03:54', NULL),
	(51, 115, 'pengaduan_fotos/688292ca53b43.png', '2025-07-24 20:08:42', '2025-07-24 20:08:42', NULL),
	(52, 115, 'pengaduan_fotos/688292ca55d6e.png', '2025-07-24 20:08:42', '2025-07-24 20:08:42', NULL),
	(53, 116, 'pengaduan_fotos/688293de27315.png', '2025-07-24 20:13:18', '2025-07-24 20:13:18', NULL),
	(54, 116, 'pengaduan_fotos/688293de2973d.jpeg', '2025-07-24 20:13:18', '2025-07-24 20:13:18', NULL),
	(55, 116, 'pengaduan_fotos/68829506d69b9.jpg', '2025-07-24 20:18:14', '2025-07-24 20:18:14', NULL),
	(70, 117, 'pengaduan_fotos/68865bac7477d.jpeg', '2025-07-27 17:02:36', '2025-07-27 17:02:36', NULL),
	(71, 117, 'pengaduan_fotos/68865bac76ad8.jpeg', '2025-07-27 17:02:36', '2025-07-27 17:02:36', NULL),
	(72, 118, 'pengaduan_fotos/68865bcea1087.jpeg', '2025-07-27 17:03:10', '2025-07-27 17:03:10', NULL),
	(73, 118, 'pengaduan_fotos/68865bcea1e57.jpeg', '2025-07-27 17:03:10', '2025-07-27 17:03:10', NULL);

-- Dumping structure for table apps_pengaduan.pengaduan_jenis
DROP TABLE IF EXISTS `pengaduan_jenis`;
CREATE TABLE IF NOT EXISTS `pengaduan_jenis` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nama` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table apps_pengaduan.pengaduan_jenis: ~2 rows (approximately)
INSERT INTO `pengaduan_jenis` (`id`, `nama`, `created_at`, `updated_at`) VALUES
	(1, 'Kondisi Tidak Aman', '2025-07-16 18:40:35', '2025-07-16 18:40:35'),
	(2, 'Tindakan Tidak Aman', '2025-07-16 18:40:35', '2025-07-16 18:40:35');

-- Dumping structure for table apps_pengaduan.penggajian
DROP TABLE IF EXISTS `penggajian`;
CREATE TABLE IF NOT EXISTS `penggajian` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `id_karyawan` bigint unsigned NOT NULL,
  `periode` date NOT NULL,
  `gaji_pokok` int NOT NULL DEFAULT '0',
  `tunjangan` int NOT NULL DEFAULT '0',
  `potongan` int NOT NULL DEFAULT '0',
  `file_pdf` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `keterangan` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `penggajian_id_karyawan_foreign` (`id_karyawan`),
  CONSTRAINT `penggajian_id_karyawan_foreign` FOREIGN KEY (`id_karyawan`) REFERENCES `karyawan` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table apps_pengaduan.penggajian: ~2 rows (approximately)
INSERT INTO `penggajian` (`id`, `id_karyawan`, `periode`, `gaji_pokok`, `tunjangan`, `potongan`, `file_pdf`, `keterangan`, `created_at`, `updated_at`) VALUES
	(1, 1, '2025-07-25', 6500000, 750000, 500000, NULL, NULL, '2025-07-24 22:30:33', '2025-07-24 22:30:33'),
	(2, 3, '2025-07-25', 5000000, 250000, 250000, NULL, NULL, '2025-07-24 22:30:58', '2025-07-24 22:31:23');

-- Dumping structure for table apps_pengaduan.permissions
DROP TABLE IF EXISTS `permissions`;
CREATE TABLE IF NOT EXISTS `permissions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`)
) ENGINE=InnoDB AUTO_INCREMENT=186 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table apps_pengaduan.permissions: ~185 rows (approximately)
INSERT INTO `permissions` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
	(1, 'view_absensi', 'web', '2025-07-16 18:41:47', '2025-07-16 18:41:47'),
	(2, 'view_any_absensi', 'web', '2025-07-16 18:41:47', '2025-07-16 18:41:47'),
	(3, 'create_absensi', 'web', '2025-07-16 18:41:47', '2025-07-16 18:41:47'),
	(4, 'update_absensi', 'web', '2025-07-16 18:41:47', '2025-07-16 18:41:47'),
	(5, 'restore_absensi', 'web', '2025-07-16 18:41:47', '2025-07-16 18:41:47'),
	(6, 'restore_any_absensi', 'web', '2025-07-16 18:41:47', '2025-07-16 18:41:47'),
	(7, 'replicate_absensi', 'web', '2025-07-16 18:41:47', '2025-07-16 18:41:47'),
	(8, 'reorder_absensi', 'web', '2025-07-16 18:41:47', '2025-07-16 18:41:47'),
	(9, 'delete_absensi', 'web', '2025-07-16 18:41:47', '2025-07-16 18:41:47'),
	(10, 'delete_any_absensi', 'web', '2025-07-16 18:41:47', '2025-07-16 18:41:47'),
	(11, 'force_delete_absensi', 'web', '2025-07-16 18:41:47', '2025-07-16 18:41:47'),
	(12, 'force_delete_any_absensi', 'web', '2025-07-16 18:41:47', '2025-07-16 18:41:47'),
	(13, 'view_kantor', 'web', '2025-07-16 18:41:47', '2025-07-16 18:41:47'),
	(14, 'view_any_kantor', 'web', '2025-07-16 18:41:47', '2025-07-16 18:41:47'),
	(15, 'create_kantor', 'web', '2025-07-16 18:41:47', '2025-07-16 18:41:47'),
	(16, 'update_kantor', 'web', '2025-07-16 18:41:47', '2025-07-16 18:41:47'),
	(17, 'restore_kantor', 'web', '2025-07-16 18:41:47', '2025-07-16 18:41:47'),
	(18, 'restore_any_kantor', 'web', '2025-07-16 18:41:47', '2025-07-16 18:41:47'),
	(19, 'replicate_kantor', 'web', '2025-07-16 18:41:47', '2025-07-16 18:41:47'),
	(20, 'reorder_kantor', 'web', '2025-07-16 18:41:47', '2025-07-16 18:41:47'),
	(21, 'delete_kantor', 'web', '2025-07-16 18:41:47', '2025-07-16 18:41:47'),
	(22, 'delete_any_kantor', 'web', '2025-07-16 18:41:47', '2025-07-16 18:41:47'),
	(23, 'force_delete_kantor', 'web', '2025-07-16 18:41:47', '2025-07-16 18:41:47'),
	(24, 'force_delete_any_kantor', 'web', '2025-07-16 18:41:47', '2025-07-16 18:41:47'),
	(25, 'view_karyawan', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(26, 'view_any_karyawan', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(27, 'create_karyawan', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(28, 'update_karyawan', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(29, 'restore_karyawan', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(30, 'restore_any_karyawan', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(31, 'replicate_karyawan', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(32, 'reorder_karyawan', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(33, 'delete_karyawan', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(34, 'delete_any_karyawan', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(35, 'force_delete_karyawan', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(36, 'force_delete_any_karyawan', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(37, 'view_pengaduan', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(38, 'view_any_pengaduan', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(39, 'create_pengaduan', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(40, 'update_pengaduan', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(41, 'restore_pengaduan', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(42, 'restore_any_pengaduan', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(43, 'replicate_pengaduan', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(44, 'reorder_pengaduan', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(45, 'delete_pengaduan', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(46, 'delete_any_pengaduan', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(47, 'force_delete_pengaduan', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(48, 'force_delete_any_pengaduan', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(49, 'view_pengaduan::jenis', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(50, 'view_any_pengaduan::jenis', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(51, 'create_pengaduan::jenis', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(52, 'update_pengaduan::jenis', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(53, 'restore_pengaduan::jenis', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(54, 'restore_any_pengaduan::jenis', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(55, 'replicate_pengaduan::jenis', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(56, 'reorder_pengaduan::jenis', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(57, 'delete_pengaduan::jenis', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(58, 'delete_any_pengaduan::jenis', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(59, 'force_delete_pengaduan::jenis', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(60, 'force_delete_any_pengaduan::jenis', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(61, 'view_permission', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(62, 'view_any_permission', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(63, 'create_permission', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(64, 'update_permission', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(65, 'restore_permission', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(66, 'restore_any_permission', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(67, 'replicate_permission', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(68, 'reorder_permission', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(69, 'delete_permission', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(70, 'delete_any_permission', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(71, 'force_delete_permission', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(72, 'force_delete_any_permission', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(73, 'view_rekap::kehadiran', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(74, 'view_any_rekap::kehadiran', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(75, 'create_rekap::kehadiran', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(76, 'update_rekap::kehadiran', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(77, 'restore_rekap::kehadiran', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(78, 'restore_any_rekap::kehadiran', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(79, 'replicate_rekap::kehadiran', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(80, 'reorder_rekap::kehadiran', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(81, 'delete_rekap::kehadiran', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(82, 'delete_any_rekap::kehadiran', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(83, 'force_delete_rekap::kehadiran', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(84, 'force_delete_any_rekap::kehadiran', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(85, 'view_role', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(86, 'view_any_role', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(87, 'create_role', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(88, 'update_role', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(89, 'restore_role', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(90, 'restore_any_role', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(91, 'replicate_role', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(92, 'reorder_role', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(93, 'delete_role', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(94, 'delete_any_role', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(95, 'force_delete_role', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(96, 'force_delete_any_role', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(97, 'view_slip::gaji', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(98, 'view_any_slip::gaji', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(99, 'create_slip::gaji', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(100, 'update_slip::gaji', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(101, 'restore_slip::gaji', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(102, 'restore_any_slip::gaji', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(103, 'replicate_slip::gaji', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(104, 'reorder_slip::gaji', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(105, 'delete_slip::gaji', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(106, 'delete_any_slip::gaji', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(107, 'force_delete_slip::gaji', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(108, 'force_delete_any_slip::gaji', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(109, 'view_status::pernikahan', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(110, 'view_any_status::pernikahan', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(111, 'create_status::pernikahan', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(112, 'update_status::pernikahan', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(113, 'restore_status::pernikahan', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(114, 'restore_any_status::pernikahan', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(115, 'replicate_status::pernikahan', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(116, 'reorder_status::pernikahan', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(117, 'delete_status::pernikahan', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(118, 'delete_any_status::pernikahan', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(119, 'force_delete_status::pernikahan', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(120, 'force_delete_any_status::pernikahan', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(121, 'view_user', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(122, 'view_any_user', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(123, 'create_user', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(124, 'update_user', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(125, 'restore_user', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(126, 'restore_any_user', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(127, 'replicate_user', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(128, 'reorder_user', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(129, 'delete_user', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(130, 'delete_any_user', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(131, 'force_delete_user', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(132, 'force_delete_any_user', 'web', '2025-07-16 18:41:48', '2025-07-16 18:41:48'),
	(133, 'view_pendidikan', 'web', '2025-07-21 03:16:09', '2025-07-21 03:16:09'),
	(134, 'view_any_pendidikan', 'web', '2025-07-21 03:16:09', '2025-07-21 03:16:09'),
	(135, 'create_pendidikan', 'web', '2025-07-21 03:16:09', '2025-07-21 03:16:09'),
	(136, 'update_pendidikan', 'web', '2025-07-21 03:16:09', '2025-07-21 03:16:09'),
	(137, 'restore_pendidikan', 'web', '2025-07-21 03:16:09', '2025-07-21 03:16:09'),
	(138, 'restore_any_pendidikan', 'web', '2025-07-21 03:16:09', '2025-07-21 03:16:09'),
	(139, 'replicate_pendidikan', 'web', '2025-07-21 03:16:09', '2025-07-21 03:16:09'),
	(140, 'reorder_pendidikan', 'web', '2025-07-21 03:16:09', '2025-07-21 03:16:09'),
	(141, 'delete_pendidikan', 'web', '2025-07-21 03:16:09', '2025-07-21 03:16:09'),
	(142, 'delete_any_pendidikan', 'web', '2025-07-21 03:16:09', '2025-07-21 03:16:09'),
	(143, 'force_delete_pendidikan', 'web', '2025-07-21 03:16:09', '2025-07-21 03:16:09'),
	(144, 'force_delete_any_pendidikan', 'web', '2025-07-21 03:16:09', '2025-07-21 03:16:09'),
	(145, 'view_jabatan', 'web', '2025-07-23 02:51:06', '2025-07-23 02:51:06'),
	(146, 'view_any_jabatan', 'web', '2025-07-23 02:51:06', '2025-07-23 02:51:06'),
	(147, 'create_jabatan', 'web', '2025-07-23 02:51:06', '2025-07-23 02:51:06'),
	(148, 'update_jabatan', 'web', '2025-07-23 02:51:06', '2025-07-23 02:51:06'),
	(149, 'restore_jabatan', 'web', '2025-07-23 02:51:06', '2025-07-23 02:51:06'),
	(150, 'restore_any_jabatan', 'web', '2025-07-23 02:51:06', '2025-07-23 02:51:06'),
	(151, 'replicate_jabatan', 'web', '2025-07-23 02:51:06', '2025-07-23 02:51:06'),
	(152, 'reorder_jabatan', 'web', '2025-07-23 02:51:06', '2025-07-23 02:51:06'),
	(153, 'delete_jabatan', 'web', '2025-07-23 02:51:06', '2025-07-23 02:51:06'),
	(154, 'delete_any_jabatan', 'web', '2025-07-23 02:51:06', '2025-07-23 02:51:06'),
	(155, 'force_delete_jabatan', 'web', '2025-07-23 02:51:06', '2025-07-23 02:51:06'),
	(156, 'force_delete_any_jabatan', 'web', '2025-07-23 02:51:06', '2025-07-23 02:51:06'),
	(157, 'view_penggajian', 'web', '2025-07-23 02:51:07', '2025-07-23 02:51:07'),
	(158, 'view_any_penggajian', 'web', '2025-07-23 02:51:07', '2025-07-23 02:51:07'),
	(159, 'create_penggajian', 'web', '2025-07-23 02:51:07', '2025-07-23 02:51:07'),
	(160, 'update_penggajian', 'web', '2025-07-23 02:51:07', '2025-07-23 02:51:07'),
	(161, 'restore_penggajian', 'web', '2025-07-23 02:51:07', '2025-07-23 02:51:07'),
	(162, 'restore_any_penggajian', 'web', '2025-07-23 02:51:07', '2025-07-23 02:51:07'),
	(163, 'replicate_penggajian', 'web', '2025-07-23 02:51:07', '2025-07-23 02:51:07'),
	(164, 'reorder_penggajian', 'web', '2025-07-23 02:51:07', '2025-07-23 02:51:07'),
	(165, 'delete_penggajian', 'web', '2025-07-23 02:51:07', '2025-07-23 02:51:07'),
	(166, 'delete_any_penggajian', 'web', '2025-07-23 02:51:07', '2025-07-23 02:51:07'),
	(167, 'force_delete_penggajian', 'web', '2025-07-23 02:51:07', '2025-07-23 02:51:07'),
	(168, 'force_delete_any_penggajian', 'web', '2025-07-23 02:51:07', '2025-07-23 02:51:07'),
	(169, 'widget_GrafikAbsensiHarian', 'web', '2025-07-23 02:51:07', '2025-07-23 02:51:07'),
	(170, 'widget_GrafikAbsensi', 'web', '2025-07-23 02:51:08', '2025-07-23 02:51:08'),
	(171, 'widget_GrafikPengaduan', 'web', '2025-07-23 02:51:08', '2025-07-23 02:51:08'),
	(172, 'widget_GrafikPengaduanPerKantor', 'web', '2025-07-23 02:51:08', '2025-07-23 02:51:08'),
	(173, 'access_admin_panel', 'web', '2025-07-23 06:11:51', '2025-07-23 06:11:51'),
	(174, 'view_himbauan', 'web', '2025-07-27 08:27:13', '2025-07-27 08:27:13'),
	(175, 'view_any_himbauan', 'web', '2025-07-27 08:27:13', '2025-07-27 08:27:13'),
	(176, 'create_himbauan', 'web', '2025-07-27 08:27:13', '2025-07-27 08:27:13'),
	(177, 'update_himbauan', 'web', '2025-07-27 08:27:13', '2025-07-27 08:27:13'),
	(178, 'restore_himbauan', 'web', '2025-07-27 08:27:13', '2025-07-27 08:27:13'),
	(179, 'restore_any_himbauan', 'web', '2025-07-27 08:27:13', '2025-07-27 08:27:13'),
	(180, 'replicate_himbauan', 'web', '2025-07-27 08:27:13', '2025-07-27 08:27:13'),
	(181, 'reorder_himbauan', 'web', '2025-07-27 08:27:13', '2025-07-27 08:27:13'),
	(182, 'delete_himbauan', 'web', '2025-07-27 08:27:13', '2025-07-27 08:27:13'),
	(183, 'delete_any_himbauan', 'web', '2025-07-27 08:27:13', '2025-07-27 08:27:13'),
	(184, 'force_delete_himbauan', 'web', '2025-07-27 08:27:13', '2025-07-27 08:27:13'),
	(185, 'force_delete_any_himbauan', 'web', '2025-07-27 08:27:13', '2025-07-27 08:27:13');

-- Dumping structure for table apps_pengaduan.roles
DROP TABLE IF EXISTS `roles`;
CREATE TABLE IF NOT EXISTS `roles` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table apps_pengaduan.roles: ~4 rows (approximately)
INSERT INTO `roles` (`id`, `name`, `guard_name`, `created_at`, `updated_at`) VALUES
	(1, 'super_admin', 'web', '2025-07-16 18:41:47', '2025-07-16 18:41:47'),
	(2, 'Karyawan', 'web', '2025-07-18 17:05:24', '2025-07-18 17:05:24'),
	(3, 'Staff', 'web', '2025-07-18 17:05:34', '2025-07-18 17:05:34'),
	(4, 'Admin', 'web', '2025-07-24 16:18:33', '2025-07-24 16:18:33');

-- Dumping structure for table apps_pengaduan.role_has_permissions
DROP TABLE IF EXISTS `role_has_permissions`;
CREATE TABLE IF NOT EXISTS `role_has_permissions` (
  `permission_id` bigint unsigned NOT NULL,
  `role_id` bigint unsigned NOT NULL,
  PRIMARY KEY (`permission_id`,`role_id`),
  KEY `role_has_permissions_role_id_foreign` (`role_id`),
  CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table apps_pengaduan.role_has_permissions: ~505 rows (approximately)
INSERT INTO `role_has_permissions` (`permission_id`, `role_id`) VALUES
	(1, 1),
	(2, 1),
	(3, 1),
	(4, 1),
	(5, 1),
	(6, 1),
	(7, 1),
	(8, 1),
	(9, 1),
	(10, 1),
	(11, 1),
	(12, 1),
	(13, 1),
	(14, 1),
	(15, 1),
	(16, 1),
	(17, 1),
	(18, 1),
	(19, 1),
	(20, 1),
	(21, 1),
	(22, 1),
	(23, 1),
	(24, 1),
	(25, 1),
	(26, 1),
	(27, 1),
	(28, 1),
	(29, 1),
	(30, 1),
	(31, 1),
	(32, 1),
	(33, 1),
	(34, 1),
	(35, 1),
	(36, 1),
	(37, 1),
	(38, 1),
	(39, 1),
	(40, 1),
	(41, 1),
	(42, 1),
	(43, 1),
	(44, 1),
	(45, 1),
	(46, 1),
	(47, 1),
	(48, 1),
	(49, 1),
	(50, 1),
	(51, 1),
	(52, 1),
	(53, 1),
	(54, 1),
	(55, 1),
	(56, 1),
	(57, 1),
	(58, 1),
	(59, 1),
	(60, 1),
	(61, 1),
	(62, 1),
	(63, 1),
	(64, 1),
	(65, 1),
	(66, 1),
	(67, 1),
	(68, 1),
	(69, 1),
	(70, 1),
	(71, 1),
	(72, 1),
	(73, 1),
	(74, 1),
	(75, 1),
	(76, 1),
	(77, 1),
	(78, 1),
	(79, 1),
	(80, 1),
	(81, 1),
	(82, 1),
	(83, 1),
	(84, 1),
	(85, 1),
	(86, 1),
	(87, 1),
	(88, 1),
	(89, 1),
	(90, 1),
	(91, 1),
	(92, 1),
	(93, 1),
	(94, 1),
	(95, 1),
	(96, 1),
	(97, 1),
	(98, 1),
	(99, 1),
	(100, 1),
	(101, 1),
	(102, 1),
	(103, 1),
	(104, 1),
	(105, 1),
	(106, 1),
	(107, 1),
	(108, 1),
	(109, 1),
	(110, 1),
	(111, 1),
	(112, 1),
	(113, 1),
	(114, 1),
	(115, 1),
	(116, 1),
	(117, 1),
	(118, 1),
	(119, 1),
	(120, 1),
	(121, 1),
	(122, 1),
	(123, 1),
	(124, 1),
	(125, 1),
	(126, 1),
	(127, 1),
	(128, 1),
	(129, 1),
	(130, 1),
	(131, 1),
	(132, 1),
	(133, 1),
	(134, 1),
	(135, 1),
	(136, 1),
	(137, 1),
	(138, 1),
	(139, 1),
	(140, 1),
	(141, 1),
	(142, 1),
	(143, 1),
	(144, 1),
	(145, 1),
	(146, 1),
	(147, 1),
	(148, 1),
	(149, 1),
	(150, 1),
	(151, 1),
	(152, 1),
	(153, 1),
	(154, 1),
	(155, 1),
	(156, 1),
	(157, 1),
	(158, 1),
	(159, 1),
	(160, 1),
	(161, 1),
	(162, 1),
	(163, 1),
	(164, 1),
	(165, 1),
	(166, 1),
	(167, 1),
	(168, 1),
	(169, 1),
	(170, 1),
	(171, 1),
	(172, 1),
	(173, 1),
	(174, 1),
	(175, 1),
	(176, 1),
	(177, 1),
	(178, 1),
	(179, 1),
	(180, 1),
	(181, 1),
	(182, 1),
	(183, 1),
	(184, 1),
	(185, 1),
	(1, 3),
	(2, 3),
	(3, 3),
	(4, 3),
	(5, 3),
	(6, 3),
	(7, 3),
	(8, 3),
	(9, 3),
	(10, 3),
	(11, 3),
	(12, 3),
	(13, 3),
	(14, 3),
	(15, 3),
	(16, 3),
	(17, 3),
	(18, 3),
	(19, 3),
	(20, 3),
	(21, 3),
	(22, 3),
	(23, 3),
	(24, 3),
	(25, 3),
	(26, 3),
	(27, 3),
	(28, 3),
	(29, 3),
	(30, 3),
	(31, 3),
	(32, 3),
	(33, 3),
	(34, 3),
	(35, 3),
	(36, 3),
	(37, 3),
	(38, 3),
	(39, 3),
	(40, 3),
	(41, 3),
	(42, 3),
	(43, 3),
	(44, 3),
	(45, 3),
	(46, 3),
	(47, 3),
	(48, 3),
	(49, 3),
	(50, 3),
	(51, 3),
	(52, 3),
	(53, 3),
	(54, 3),
	(55, 3),
	(56, 3),
	(57, 3),
	(58, 3),
	(59, 3),
	(60, 3),
	(63, 3),
	(65, 3),
	(66, 3),
	(67, 3),
	(68, 3),
	(69, 3),
	(70, 3),
	(71, 3),
	(72, 3),
	(73, 3),
	(74, 3),
	(75, 3),
	(76, 3),
	(77, 3),
	(78, 3),
	(79, 3),
	(80, 3),
	(81, 3),
	(82, 3),
	(83, 3),
	(84, 3),
	(87, 3),
	(89, 3),
	(90, 3),
	(91, 3),
	(92, 3),
	(93, 3),
	(94, 3),
	(95, 3),
	(96, 3),
	(97, 3),
	(98, 3),
	(99, 3),
	(100, 3),
	(101, 3),
	(102, 3),
	(103, 3),
	(104, 3),
	(105, 3),
	(106, 3),
	(107, 3),
	(108, 3),
	(109, 3),
	(110, 3),
	(111, 3),
	(112, 3),
	(113, 3),
	(114, 3),
	(115, 3),
	(116, 3),
	(117, 3),
	(118, 3),
	(119, 3),
	(120, 3),
	(123, 3),
	(124, 3),
	(125, 3),
	(126, 3),
	(127, 3),
	(128, 3),
	(129, 3),
	(130, 3),
	(131, 3),
	(132, 3),
	(133, 3),
	(134, 3),
	(135, 3),
	(136, 3),
	(137, 3),
	(138, 3),
	(139, 3),
	(140, 3),
	(141, 3),
	(142, 3),
	(143, 3),
	(144, 3),
	(145, 3),
	(146, 3),
	(147, 3),
	(148, 3),
	(149, 3),
	(150, 3),
	(151, 3),
	(152, 3),
	(153, 3),
	(154, 3),
	(155, 3),
	(156, 3),
	(157, 3),
	(158, 3),
	(159, 3),
	(160, 3),
	(161, 3),
	(162, 3),
	(163, 3),
	(164, 3),
	(165, 3),
	(166, 3),
	(167, 3),
	(168, 3),
	(169, 3),
	(170, 3),
	(171, 3),
	(172, 3),
	(173, 3),
	(1, 4),
	(2, 4),
	(3, 4),
	(4, 4),
	(5, 4),
	(6, 4),
	(7, 4),
	(8, 4),
	(9, 4),
	(10, 4),
	(11, 4),
	(12, 4),
	(13, 4),
	(14, 4),
	(15, 4),
	(16, 4),
	(17, 4),
	(18, 4),
	(19, 4),
	(20, 4),
	(21, 4),
	(22, 4),
	(23, 4),
	(24, 4),
	(25, 4),
	(26, 4),
	(27, 4),
	(28, 4),
	(29, 4),
	(30, 4),
	(31, 4),
	(32, 4),
	(33, 4),
	(34, 4),
	(35, 4),
	(36, 4),
	(37, 4),
	(38, 4),
	(39, 4),
	(40, 4),
	(41, 4),
	(42, 4),
	(43, 4),
	(44, 4),
	(45, 4),
	(46, 4),
	(47, 4),
	(48, 4),
	(49, 4),
	(50, 4),
	(51, 4),
	(52, 4),
	(53, 4),
	(54, 4),
	(55, 4),
	(56, 4),
	(57, 4),
	(58, 4),
	(59, 4),
	(60, 4),
	(61, 4),
	(69, 4),
	(71, 4),
	(73, 4),
	(74, 4),
	(75, 4),
	(76, 4),
	(77, 4),
	(78, 4),
	(79, 4),
	(80, 4),
	(81, 4),
	(82, 4),
	(83, 4),
	(84, 4),
	(85, 4),
	(86, 4),
	(89, 4),
	(97, 4),
	(98, 4),
	(99, 4),
	(100, 4),
	(101, 4),
	(102, 4),
	(103, 4),
	(104, 4),
	(105, 4),
	(106, 4),
	(107, 4),
	(108, 4),
	(109, 4),
	(110, 4),
	(111, 4),
	(112, 4),
	(113, 4),
	(114, 4),
	(115, 4),
	(116, 4),
	(117, 4),
	(118, 4),
	(119, 4),
	(120, 4),
	(121, 4),
	(122, 4),
	(123, 4),
	(124, 4),
	(125, 4),
	(126, 4),
	(127, 4),
	(128, 4),
	(129, 4),
	(130, 4),
	(131, 4),
	(132, 4),
	(133, 4),
	(134, 4),
	(135, 4),
	(136, 4),
	(137, 4),
	(138, 4),
	(139, 4),
	(140, 4),
	(141, 4),
	(142, 4),
	(143, 4),
	(144, 4),
	(145, 4),
	(146, 4),
	(147, 4),
	(148, 4),
	(149, 4),
	(150, 4),
	(151, 4),
	(152, 4),
	(153, 4),
	(154, 4),
	(155, 4),
	(156, 4),
	(157, 4),
	(158, 4),
	(159, 4),
	(160, 4),
	(161, 4),
	(162, 4),
	(163, 4),
	(164, 4),
	(165, 4),
	(166, 4),
	(167, 4),
	(168, 4),
	(169, 4),
	(170, 4),
	(171, 4),
	(172, 4),
	(173, 4);

-- Dumping structure for table apps_pengaduan.sessions
DROP TABLE IF EXISTS `sessions`;
CREATE TABLE IF NOT EXISTS `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table apps_pengaduan.sessions: ~2 rows (approximately)
INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
	('07pqB4DclmfJo6etxrB2SDDXSPcgk92g4JbPDjPh', 1004, '127.0.0.1', 'Mozilla/5.0 (iPhone; CPU iPhone OS 15_0 like Mac OS X) AppleWebKit/603.1.30 (KHTML, like Gecko) Version/17.5 Mobile/15A5370a Safari/602.1', 'YTo1OntzOjY6Il90b2tlbiI7czo0MDoieTRNeUt3M1kyNHg1SURaWGFFSTN3VGp2Q2pMdVV2WXQ4bHRPeDBIeCI7czo5OiJfcHJldmlvdXMiO2E6MTp7czozOiJ1cmwiO3M6MzE6Imh0dHA6Ly8xMjcuMC4wLjE6ODAwMC9kYXNoYm9hcmQiO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxMDA0O3M6MjE6ImhpbWJhdWFuX2Rpc21pc3NlZF9hdCI7TzoyNToiSWxsdW1pbmF0ZVxTdXBwb3J0XENhcmJvbiI6Mzp7czo0OiJkYXRlIjtzOjI2OiIyMDI1LTA3LTI4IDE2OjQxOjQ0LjE5NDIxOSI7czoxMzoidGltZXpvbmVfdHlwZSI7aTozO3M6ODoidGltZXpvbmUiO3M6MTI6IkFzaWEvSmFrYXJ0YSI7fX0=', 1753695714),
	('K1fGayJ6Bc1vp8prmIntX6cn6SxsZHgKVhQyBMSd', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/138.0.0.0 Safari/537.36', 'YTo3OntzOjY6Il90b2tlbiI7czo0MDoiellzTmRIS3JiNUJuS3RZdHVubEpXbjFhQWZCWG1Ia0NqTGQ3SnNVTCI7czozOiJ1cmwiO2E6MDp7fXM6OToiX3ByZXZpb3VzIjthOjE6e3M6MzoidXJsIjtzOjQyOiJodHRwOi8vMTI3LjAuMC4xOjgwMDAvYWRtaW4vZGF0YS1wZWxhcG9yYW4iO31zOjY6Il9mbGFzaCI7YToyOntzOjM6Im9sZCI7YTowOnt9czozOiJuZXciO2E6MDp7fX1zOjUwOiJsb2dpbl93ZWJfNTliYTM2YWRkYzJiMmY5NDAxNTgwZjAxNGM3ZjU4ZWE0ZTMwOTg5ZCI7aToxO3M6MTc6InBhc3N3b3JkX2hhc2hfd2ViIjtzOjYwOiIkMnkkMTIkY1Q1a2Fyd0FSZDlCL2ouMld3LlpiLjJzLnNyTWR4OEc2WTJXcFMzRFViTU5UZDZmNE5EcGkiO3M6ODoiZmlsYW1lbnQiO2E6MDp7fX0=', 1753695346);

-- Dumping structure for table apps_pengaduan.status_pernikahan
DROP TABLE IF EXISTS `status_pernikahan`;
CREATE TABLE IF NOT EXISTS `status_pernikahan` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `nama` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table apps_pengaduan.status_pernikahan: ~6 rows (approximately)
INSERT INTO `status_pernikahan` (`id`, `nama`, `created_at`, `updated_at`) VALUES
	(1, 'K/0', '2025-07-16 18:40:27', '2025-07-16 18:40:27'),
	(2, 'K/1', '2025-07-16 18:40:27', '2025-07-16 18:40:27'),
	(3, 'TK/1', '2025-07-16 18:40:27', '2025-07-16 18:40:27'),
	(4, 'TK/0', '2025-07-16 18:40:27', '2025-07-16 18:40:27'),
	(5, 'K/2', '2025-07-16 18:40:27', '2025-07-16 18:40:27'),
	(6, 'K/3', '2025-07-16 18:40:27', '2025-07-16 18:40:27');

-- Dumping structure for table apps_pengaduan.users
DROP TABLE IF EXISTS `users`;
CREATE TABLE IF NOT EXISTS `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `photo` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=1009 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- Dumping data for table apps_pengaduan.users: ~4 rows (approximately)
INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `photo`, `created_at`, `updated_at`) VALUES
	(1, 'Super Admin', 'admin@admin.com', '2025-07-16 18:40:27', '$2y$12$cT5karwARd9B/j.2Ww.Zb.2s.srMdx8G6Y2WpS3DUbMNTd6f4NDpi', 'lr1a7wNPv9keyxDZc5o2P3i3DWFEruoeypvK7kDeQiqVBmGnAmEk1oRnLNpo', 'user-photos/01K0ZQEWS70QVWX6AKK00W2781.jpg', '2025-07-16 18:40:27', '2025-07-25 02:57:54'),
	(2, 'Admin', 'admin@gmail.com', '2025-07-16 18:40:27', '$2y$12$BljZz1xtWUBnGvaUnS0IHu93oYNQVCOj/2FiSeXT4luUG24w/5eOW', 'A3uKUqS8FL7FoTHNRi3Sxybtj1irfH7tgIoa4QaviZfdH38TNYwMAMsk5WRe', 'user-photos/01K0ZN8QBYYRKDNA2KBA5WFMJP.jpg', '2025-07-16 18:40:27', '2025-07-25 02:05:50'),
	(3, 'Among Wahyudin M.TI.', 'staff@gmail.com', '2025-07-16 18:40:27', '$2y$12$J9HzQjmIyZ8Fy72XyML5..lgrOsY6LoPjCGdo/roglnj81AeelqdO', '9al6IOmxpF39iwXNPz7daVTTsQ1L6xYBpQtGgmI43FqN3Qyv6M9cu7pwG060', NULL, '2025-07-16 18:40:27', '2025-07-23 07:04:58'),
	(1004, 'Ceu Tita', 'karyawan@gmail.com', NULL, '$2y$12$bvdD4TDbUJV.4IzSttkaOe7FUsnTO8vl4eQm9cPyEdDySS18WtEZq', NULL, NULL, '2025-07-24 09:13:41', '2025-07-27 13:01:45');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
