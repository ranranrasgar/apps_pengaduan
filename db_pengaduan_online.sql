-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Jul 25, 2025 at 03:54 AM
-- Server version: 10.11.10-MariaDB
-- PHP Version: 7.2.34

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `u121698679_app_pengaduan`
--

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `photo`, `created_at`, `updated_at`) VALUES
(1, 'administrator', 'super_admin@admin.com', '2025-07-16 18:40:27', '$2y$12$PkYsv28.N/2Nm9YqcG/9v.XaJyfEZMqyiIdmy/.eEGXb/aUZ/nKrS', '2TkE1vZfn7UewN9JW4SOjfVe5HQSAL8VGuA2zaqfaMKd1uuF7U7LLvoGsuG1', NULL, '2025-07-16 18:40:27', '2025-07-25 01:13:33'),
(2, 'Karyawan', 'karyawan@gmail.com', '2025-07-16 18:40:27', '$2y$12$eXG5rHsKHfp2wB93YvFtiORj4OUz6mlZSLAMalTedNuN3dYZ8oxPG', 'SoMxDzECcSHN6A97NuxLYjUQ3NljKPGoU2RllTU01QjkFs7dFuyP1wzL9L7k', NULL, '2025-07-16 18:40:27', '2025-07-23 19:06:19'),
(3, 'Staff', 'staff@gmail.com', '2025-07-16 18:40:27', '$2y$12$J9HzQjmIyZ8Fy72XyML5..lgrOsY6LoPjCGdo/roglnj81AeelqdO', 'SZO1t4HxrilNqzbiBEaTA0J8jeMkyRb5hPxBqPmX7wY5rmdEYg3hvW09xZsj', NULL, '2025-07-16 18:40:27', '2025-07-24 23:24:11'),
(1009, 'Administrator', 'admin@admin.com', NULL, '$2y$12$7qOBjC4ruLzG7FElf6De0eTaXdeMa.FyCxbNQBaUdRtP3eNIyL5UK', 'OWotLws96Sy0PbWxM1MvGveJbWlMro3RW3p71KXn9VdYMtvfzv0laYlQNCAq', NULL, '2025-07-25 01:01:38', '2025-07-25 01:14:40'),
(1011, 'RISA LUSIANA', 'lusianarisa13@gmail.com', NULL, '$2y$12$WFEMwfVpug07OZO8o7yTcuYf3qFppUEOQvI5bFhmKMXft2LXi4DeC', '0vupZgO51ABoZmGbDUIgNPGO24wLh5mLZEGsrkS4dc1wDmaXPc5AOWthTMAk', NULL, '2025-07-25 08:27:59', '2025-07-25 08:27:59'),
(1012, 'NORHAYATI', 'tiwhayati@gmail.com', NULL, '$2y$12$uSNMgtNexqA.2QTlZlmp/uC02RmLGe2Os.ESQ8zLF5hHELZVzsqgK', NULL, NULL, '2025-07-25 08:36:13', '2025-07-25 08:36:13'),
(1013, 'MUHAMMAD RAFI\'E', 'rafibawisa1993@gmail.com', NULL, '$2y$12$4eI.GHv5SFOTYVa4L2fLnupWgtBFgl5940Do9TGNtW7gE9Jj3oTzW', NULL, NULL, '2025-07-25 08:37:05', '2025-07-25 08:37:05'),
(1014, 'SUBRIANI', 'msubriani@gmail.com', NULL, '$2y$12$U4BjkCtA4vpvIXDg7p5lqu06Cw6szeuPjmb.4pn6lZFG.9XVbu.iW', NULL, NULL, '2025-07-25 08:44:14', '2025-07-25 08:44:14'),
(1015, 'AL RAJIB', 'alrajibrajib4433@gmail.com', NULL, '$2y$12$bBfbXkxtcrTm2R8BnlnnfepdYl432RTc7Igj3B7Gsf.1.oLJi3gFO', NULL, NULL, '2025-07-25 08:51:15', '2025-07-25 08:51:15'),
(1016, 'EDY HERMAWAN', 'edy.hermawan.199@gmail.com', NULL, '$2y$12$y7X/g4l/pzVawT3gMai1Puer2B1dJv7RnqCwzQaCXp9TL2mhNgXoW', NULL, NULL, '2025-07-25 08:55:17', '2025-07-25 08:55:17'),
(1017, 'DAUD WARTEPIAN', 'wartepiand@gmail.com', NULL, '$2y$12$lUcUeKsf7al1hPyLrd2EeO/PBUZIuaEa9NeD2cE6M1uAi4fGTzwhG', NULL, NULL, '2025-07-25 08:56:33', '2025-07-25 08:56:33'),
(1018, 'RAHMIYADI', 'rrahmiyadi1983@gmail.com', NULL, '$2y$12$MYBhz.AaKcUhSEC8UOfYvuTGvpgttlU.fnakJZQYdNXkXtMXPRhfW', NULL, NULL, '2025-07-25 09:01:25', '2025-07-25 09:01:25'),
(1019, 'HUSNI', 'dlakembardiba@gmail.com', NULL, '$2y$12$vUnO2anh8cHZpL2DLlMTourL7ICrpsxqdRB11a8T7ThKlF4AUfVri', NULL, NULL, '2025-07-25 09:07:42', '2025-07-25 09:07:42'),
(1020, 'MUHAMMAD YUSUF', 'muhammad.yusuf5175@gmail.com', NULL, '$2y$12$8Hzbw10Aa3O0ykU.s.JkK.MXvKm58PZxmAoKXEv1YTKooAOWMXsNe', NULL, NULL, '2025-07-25 09:07:55', '2025-07-25 09:07:55'),
(1021, 'MUHAMMAD NASRUL', 'nasrulacung6567@gmail.com', NULL, '$2y$12$VW/EzY9jERnkIPHtcH9uc.N8RNr5ashRSSttyJOgW55c7pMUmOx6W', NULL, NULL, '2025-07-25 09:13:52', '2025-07-25 09:13:52'),
(1022, 'MURJANI', 'masrezja@gmail.com', NULL, '$2y$12$7dJU6Gu0O6zS6v2rjzAUueHhVdiKr0e4UgBH9QGVD946l/Qlr0xMu', NULL, NULL, '2025-07-25 09:14:08', '2025-07-25 09:14:08'),
(1023, 'HUSNI NAPARIN', 'husninaparin370@gmail.com', NULL, '$2y$12$EbyaBD6A7GXlXg2RUlb4zuDFD/cvqjkdZWy2RwRgItK/5jnH6YEGW', NULL, NULL, '2025-07-25 09:18:34', '2025-07-25 09:18:34'),
(1024, 'YUDI TRIANTO', 'yuditriant@gmail.com', NULL, '$2y$12$jK6KzvxtdofmFXZ9e2O6q.nrC6FViQkqrQFMkFpJLu88cgUoiy1re', NULL, NULL, '2025-07-25 09:19:31', '2025-07-25 09:20:07'),
(1025, 'BURHANUDIN', 'burhannudiien@gmail.com', NULL, '$2y$12$l1qrK1O20/orxLx3u6scoecYLaUSAZaNDNCn4m77tbsFFtTaPAYz.', NULL, NULL, '2025-07-25 09:22:55', '2025-07-25 09:22:55'),
(1026, 'DEDY INDRABUDI', 'dedyindrabudi2148@gmail.com', NULL, '$2y$12$X8dYODq.iK3qv76dgv563OcfgchVKjwUeBqYJybvMoOzoS0t6ATxO', NULL, NULL, '2025-07-25 09:25:01', '2025-07-25 09:25:01'),
(1027, 'AKLI MUBARAK', 'aklymubarak24@gmail.com', NULL, '$2y$12$p96ZvOb8Aw/MsxWtuHf5b.ZOnF6bNNALQp//wVbx0qUFGQl5TeaPm', NULL, NULL, '2025-07-25 09:27:06', '2025-07-25 09:27:06'),
(1028, 'SYAHRIAL', 'mabuun08@gmail.com', NULL, '$2y$12$WT.E/1/DLHz95vZu9wKW8.dkFdcE4xNHg/4ksafH/1NDLL8laTeyS', NULL, NULL, '2025-07-25 09:31:14', '2025-07-25 09:31:14'),
(1029, 'PUCUK', 'rerestidwiha@gmail.com', NULL, '$2y$12$nbtkf6IFbkvMBNTU6rvf4Oi4dYVwGPEJmgJwXPBzr7m86kxtOQEXq', NULL, NULL, '2025-07-25 09:34:02', '2025-07-25 09:34:02'),
(1030, 'MUJIBURAHMAN', 'mujibb355@gmail.com', NULL, '$2y$12$illAF9RpC5cAlQJaYWMv4eahFTGGmnk1XZg1f.0b5IRnvzi2Fnuoe', NULL, NULL, '2025-07-25 09:34:49', '2025-07-25 09:34:49'),
(1031, 'NIKI HASBIANOR', 'nickyhasbinor@gmail.com', NULL, '$2y$12$ivLBOeBqsqfB24aP6QQUXO08VSNlKTEg4RRX89LWhQjbE9j1zt6xW', NULL, NULL, '2025-07-25 09:38:36', '2025-07-25 09:38:36'),
(1032, 'SAIRAJI', 'aji.balo51232@gmail.com', NULL, '$2y$12$kDB09n.Cng6E9sHj3iudB..5aWqz5sUm3ksIIys3SK0U0p6W61VmW', NULL, NULL, '2025-07-25 09:39:14', '2025-07-25 09:39:14'),
(1033, 'HARTOYO', 'mr.hartoyo37@gmail.com', NULL, '$2y$12$rBCwxJHxk34hprdJGvgtyuIPbBcHTrvnMxn07bmOC5LN.Y1oLYFbu', NULL, NULL, '2025-07-25 09:42:03', '2025-07-25 09:42:03'),
(1034, 'AKHMAD JAILANI', 'jaelany003lima@gmail.com', NULL, '$2y$12$encruhZet3rwnkCxpHVXzeujt87blp8Wkc/uPa3044wjXKWhewC9.', NULL, NULL, '2025-07-25 09:46:04', '2025-07-25 09:46:04'),
(1035, 'M.SAYUTI', 'msayuti2001@gmail.com', NULL, '$2y$12$/n5jMBe7BfCM/6IUmxHi2usFZqeoFFzPE8uGOy9aAilKbOaC6rwMy', NULL, NULL, '2025-07-25 09:48:09', '2025-07-25 09:48:09'),
(1036, 'MUHAMMAD SYAIBI', 'utuheby@gmail.com', NULL, '$2y$12$4mBeX6PuncqvPrqqH7Ch2O7S1qzr1DKnt3rcem0Jrys9CC1An5MTG', NULL, NULL, '2025-07-25 09:49:36', '2025-07-25 09:49:36'),
(1037, 'HERY SUSANO', 'herysusanomery@gmail.com', NULL, '$2y$12$Z9Wk5EfvZYfBJ0yp4I9nh.vpFmb3qUstJsVbcAhwSU4BW2oy9E1ya', NULL, NULL, '2025-07-25 09:53:41', '2025-07-25 09:53:41'),
(1038, 'YONIUS LIE', 'yuniuslie@gmail.com', NULL, '$2y$12$SZigLn9gb08LCu5Nmh8GvusihkeB5lVsMmVma6av.QocK9Y1eoNrW', NULL, NULL, '2025-07-25 09:54:07', '2025-07-25 09:54:07'),
(1039, 'FENDY RAHMADI', 'fendy.rahmadi91@gmail.com', NULL, '$2y$12$15yflWlc8o0SXLJdfpqYRO1UL4QsdPe/vIvWfmLbOs5B6ujPKbr/q', NULL, NULL, '2025-07-25 09:57:31', '2025-07-25 09:57:31'),
(1040, 'AMALIA NOR SAPITRI', 'amalianorsafitri@gmail.com', NULL, '$2y$12$Xzr68i0vuY2n7qwWFm6fZurnZklT1zTNshVqiUIDe7R35XG0AeaKu', NULL, NULL, '2025-07-25 09:59:26', '2025-07-25 09:59:26'),
(1041, 'HERI', 'herisurveyblast7@gmail.com', NULL, '$2y$12$Y.pjAazLlYTTk4MUNgRzKuaIHxrRGUHNFsHI1UhMC3ecQzOrfohSG', NULL, NULL, '2025-07-25 10:02:03', '2025-07-25 10:02:03'),
(1042, 'MUHAMMAD ZULKIFLI', 'izulizul883@gmail.com', NULL, '$2y$12$KI4xqp6JSMHeGaQqjWulf.VumTClbVup2z/Q4s5zXTt3EFEnzIfFm', NULL, NULL, '2025-07-25 10:02:13', '2025-07-25 10:02:13'),
(1043, 'HADIANNOR', 'hadiannor@gmail.com', NULL, '$2y$12$atR4sOjt6.l1Ecb6jNlQKu.4Vbfw0DQDyW93BkW/tHRE.MiM2FskO', 'qQ3Gm2ttGf1OTiZNEdgNUwCKLo9xFiI9HcWPYm6zJeugkL9EOGXw1lKjZVlg', NULL, '2025-07-25 10:04:57', '2025-07-25 10:04:57'),
(1044, 'SAHRI RAMADHAN', 'ayiew.lita@gmail.com', NULL, '$2y$12$.nxMC34sf4cyvBug08JnOOZVBB7QhfPQ69My0PoYa.F5HAi4E2.Da', NULL, NULL, '2025-07-25 10:05:56', '2025-07-25 10:05:56'),
(1045, 'SYAHBANI', 'Syahbani388@gmail.com', NULL, '$2y$12$jRubi.ScDqYKo4Uqco/ytejFegVH.bLCb4S9No96iGfNjIxaE5une', NULL, NULL, '2025-07-25 10:08:30', '2025-07-25 10:08:30'),
(1046, 'HALIMAH', 'halimahv31@gmail.com', NULL, '$2y$12$CYao6/LZUgIXH7GE5zg75uBP2GfVwIPWonSTpk4pcSF0ITIIdDveS', NULL, NULL, '2025-07-25 10:09:37', '2025-07-25 10:09:37'),
(1047, 'ABDUL HADI', 'abdulhadiblg7@gmail.com', NULL, '$2y$12$8Y8T57cHzm050rj1/h0eyeU0Tyr/0J3Y2bGjvplWMzuUeG1lh1icu', NULL, NULL, '2025-07-25 10:12:54', '2025-07-25 10:12:54'),
(1048, 'MUHAMMAD IKHSAN RIYADI', 'riyadiikhsan58@gmail.com', NULL, '$2y$12$m/eqoxb2ohjU.oqJw06/au5UE/5gResG3LV1K3lEHa83LcpAAaRgS', NULL, NULL, '2025-07-25 10:13:01', '2025-07-25 10:13:01'),
(1049, 'ANDRIAN DWI WAHYU', 'dwiwahyuandrian77@gmail.com', NULL, '$2y$12$nvzEq.yW5iYlzsdTtrQxOutx5/Z7emOQci4V8BzcNXEII3IG6K21e', NULL, NULL, '2025-07-25 10:16:41', '2025-07-25 10:16:41'),
(1050, 'MUHAMMAD RIZALDI', 'rizaldimrmr@gmail.com', NULL, '$2y$12$BysfrzMvcI2MT0uKt/SqXuD8AulErhADkAYRQFoTcaEZmnQFR2zR.', NULL, NULL, '2025-07-25 10:16:52', '2025-07-25 10:16:52'),
(1051, 'RIYAN', 'riyanriyan00017@gmail.com', NULL, '$2y$12$dupjwTLgSj.7P4S4qcnsw.3cqJTJPY6sIUjLLSM8u210.YljAb.x6', NULL, NULL, '2025-07-25 10:20:11', '2025-07-25 10:20:11'),
(1052, 'MARIANI', 'marianianii2708@gmail.com', NULL, '$2y$12$h7qT/vYZp1ZXtYwgGhEQXec4c5mr7MyhzbIFiBfZZ4oUC5VlW0cJa', NULL, NULL, '2025-07-25 10:20:37', '2025-07-25 10:20:37'),
(1053, 'MUHAMMAD YUSUF', 'yusufmuhammad1234556789@gmail.com', NULL, '$2y$12$GknY/wNWZkNsGxyRP5iovOs4jRPhITcQolIGt2k1tIFXJuwwVYBvO', NULL, NULL, '2025-07-25 10:23:31', '2025-07-25 10:23:31'),
(1054, 'YUDHI CRISTIAN HARYADI', 'yudhichristianharyadi@gmail.com', NULL, '$2y$12$LRzF3BvhPlr.tiNnU72LZec45k2fRuvS.NnQCJ5H6N0mwwghXXt/y', NULL, NULL, '2025-07-25 10:25:45', '2025-07-25 10:25:45'),
(1055, 'BERY KARUNIANU', 'berykarunianu@gmail.com', NULL, '$2y$12$zRMzB6Pl/xJLUEh68OqhaOEaZqlFKWt8kNpBYCxY90QJhKKnulLfe', NULL, NULL, '2025-07-25 10:26:44', '2025-07-25 10:26:44'),
(1056, 'NADYA GINA FEBRYNA', 'nadyaginafebryna.gynha@gmail.com', NULL, '$2y$12$W1GuVjPVGPLZ3yJ2mMXdcuFkpKOfILD12N7UN76sssCokitDy1VKC', NULL, NULL, '2025-07-25 10:29:36', '2025-07-25 10:29:36'),
(1057, 'SAMSUDIN', 'Samsudinkasia72@gmail.com', NULL, '$2y$12$lX7FDhJCFrVaHEaiDQT4i.fR6y5PbJuzCUkS97EPIiaieps1irjFy', NULL, NULL, '2025-07-25 10:30:14', '2025-07-25 10:30:14'),
(1058, 'RAHMAD REZEKI', 'rahmad.rezeki7@gmail.com', NULL, '$2y$12$f1aHqo21MIDx6zGP5riYKuOUIbB3x7ifKlYm.8jsyjzUnYAWJBlJi', 'yPSB9zmlIiNfVMCo8B8W4i5DJck8wbX3GqKHQqGOelV9YwvPb2g0ijCPPYZS', NULL, '2025-07-25 10:31:29', '2025-07-25 10:31:29'),
(1059, 'MUHAMAD NAHDI', 'm.nahdibrb@gmail.com', NULL, '$2y$12$rrSnma60G.MUuBKgxE7XV.yEng2j/.UBEz0Pye4D42HQAIaSRBhb6', NULL, NULL, '2025-07-25 10:32:26', '2025-07-25 10:32:26'),
(1060, 'RILO SETYANTO', 'rilosetyanto@gmail.com', NULL, '$2y$12$e6oCf.UnNoRNTrzLIeg/wO0xgyNpeIhrcu4KPVQhipyHHHZlRcdqS', NULL, NULL, '2025-07-25 10:34:15', '2025-07-25 10:34:15'),
(1061, 'AIDI NORMANSYAH', 'aidinormansyah1001@gmail.com', NULL, '$2y$12$L56aHfNmOeOVvHlggaVT/e4rl/D/Kdd8r8K5vjZMe7R7fSJ8R4hXa', NULL, NULL, '2025-07-25 10:36:02', '2025-07-25 10:36:02'),
(1062, 'A ARISANDI', 'arisandi3719@gmail.com', NULL, '$2y$12$OHt971hwXF0Lc7KjQttmsOrJuHTCs/jjvT2HPJUvImrMNb/wmb5.K', NULL, NULL, '2025-07-25 10:38:31', '2025-07-25 10:38:31'),
(1063, 'YUDI AHMAD', 'yudibajut@gmail.com', NULL, '$2y$12$DXXcch39dN8OmDOWHv2eCeh3YkCS55YKLiigXYYBDHqfMkaxOWNX6', NULL, NULL, '2025-07-25 10:38:54', '2025-07-25 10:38:54'),
(1064, 'ACEP HERMAWAN', 'acephermawan880@gmail.com', NULL, '$2y$12$wbt8A6nrczg9PUCBM8jvw.xXzNFDYVrXtkCCRWx9Rtxjbt7hICA9C', NULL, NULL, '2025-07-25 10:41:30', '2025-07-25 10:41:30'),
(1065, 'MUHAMMAD ALI', 'alimuhammad21882@gmail.com', NULL, '$2y$12$30Kg3V4Uum5PBVWO488Ww.ejQAZ.bdcBHwI1csV2f06ENNnEyxceC', NULL, NULL, '2025-07-25 10:42:22', '2025-07-25 10:42:22'),
(1066, 'SURYA NOOR ADHA', 'Suryanooradha563@gmail.com', NULL, '$2y$12$Dfqmvg2hVpGVCuBRbxpFm.hwPup3ZYqTst481xiGg.dU12pvPGGTm', NULL, NULL, '2025-07-25 10:45:26', '2025-07-25 10:45:26'),
(1067, 'RINI HERA WATI', 'ririnhrw0303@gmail.com', NULL, '$2y$12$9V/ELStHOefiUBRY7SzdRO5pBbagq93Xm1u1CSx/x3c9RbM7.3ocC', NULL, NULL, '2025-07-25 10:46:21', '2025-07-25 10:46:21'),
(1068, 'FIKRI', 'channfikry11@gmail.com', NULL, '$2y$12$eukDXCs4IgIhq6Mn4gjpvu92JREXmQO8XKxCXRanCy2/DuhkYQO5W', NULL, NULL, '2025-07-25 10:49:21', '2025-07-25 10:49:21'),
(1069, 'HARIS NURWIJAYA KUSUMAH', 'harisnor99@gmail.com', NULL, '$2y$12$AUNJxDMrQbjKhqkZjgwqEeSdAGWNXmsY6GDeU52HECc.oXTrJGbwW', NULL, NULL, '2025-07-25 10:50:07', '2025-07-25 10:50:07'),
(1070, 'MONNICA MANINGKE', 'maningkemonnica@gmail.com', NULL, '$2y$12$8LZyRM6Ao8XZUHeakyRpfOUSPqG5VkR2ZlnWX3vDwZ1GESPCKLWDK', NULL, NULL, '2025-07-25 10:51:55', '2025-07-25 10:51:55');

--
-- Indexes for dumped tables
--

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
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1071;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
