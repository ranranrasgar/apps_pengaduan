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

-- Dumping data for table apps_pengaduan.himbauan: ~0 rows (approximately)
INSERT INTO `himbauan` (`id`, `id_under`, `judul`, `isi`, `file`, `created_at`, `is_active`, `updated_at`) VALUES
	(3, 1, 'Halo sahabat BUMA 👋🏻', 'SEMANGAT PAGI !\n\nHalo sahabat BUMA 👋🏻\n\nCuaca sekarang lagi panas banget ya ☀️🥵 \n\nSahabat BUMA yang bekerja di luar ruangan jangan lupa minum air agar tetap terhidrasi ya.. 💧\n\nKarena itu Minkes membagikan buletin kesehatan tentang "Heat Stroke"  yuk dibaca dan pahami agar kita mengerti cara pencegahan dan penanganan apabila ada yang terkena Heat Stroke\n\nSalam Sehat 💪🏻', 'himbauan/d7a87965-46de-4093-8418-0da5e3c61744.jpeg', '2025-07-27 13:26:54', 1, '2025-07-27 17:41:58'),
	(4, 1, 'Beberapa Kerusakan Kantor', 'Silahkan kumpul di kantor pusat hari ini ..', 'himbauan/1749118429319_8103631.webp', '2025-07-27 17:43:03', 1, '2025-07-27 17:43:03');

/*!40103 SET TIME_ZONE=IFNULL(@OLD_TIME_ZONE, 'system') */;
/*!40101 SET SQL_MODE=IFNULL(@OLD_SQL_MODE, '') */;
/*!40014 SET FOREIGN_KEY_CHECKS=IFNULL(@OLD_FOREIGN_KEY_CHECKS, 1) */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40111 SET SQL_NOTES=IFNULL(@OLD_SQL_NOTES, 1) */;
