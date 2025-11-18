-- phpMyAdmin SQL Dump
-- version 6.0.0-dev+20251105.b3c3f5e025
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Nov 17, 2025 at 01:59 PM
-- Server version: 8.4.3
-- PHP Version: 8.3.16

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `laravel_11_template`
--

-- --------------------------------------------------------

--
-- Table structure for table `activity_logs`
--

CREATE TABLE `activity_logs` (
  `id` bigint UNSIGNED NOT NULL,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `activity_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `request_data` longtext COLLATE utf8mb4_unicode_ci,
  `before` longtext COLLATE utf8mb4_unicode_ci,
  `after` longtext COLLATE utf8mb4_unicode_ci,
  `ip` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `roles` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT '[]' COMMENT 'history roles',
  `browser` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `platform` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `device` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `activity_logs`
--

INSERT INTO `activity_logs` (`id`, `title`, `activity_type`, `request_data`, `before`, `after`, `ip`, `user_agent`, `user_id`, `roles`, `browser`, `platform`, `device`, `created_at`, `updated_at`) VALUES
(1, 'Masuk Ke Sistem', 'LOGIN', '{\"_token\":\"jzywaV5OwM5Fx5MvFef3OJG934Gr5tyg7jUuQgtM\",\"email\":\"superadmin@laravel12template.com\",\"password\":\"superadmin\",\"g-recaptcha-response\":\"0cAFcWeA7fYk-eX8TaRQfoTmL1xm6O-A73kMK_Mvc_8Okls62ujLqi35x6-SZLpi2q3F0um2ndnUjZrgbtCz2OD0sXouEvT_hGo2UTDPpA8bVlCoteIcSRA9ILNUdbZwV42uEFZ6vgXibsksPjU-poTCh0MnHy0bjIKkNLLbmpFked5EwiDT_U1ib4TpnWlgnpVbADdcRh4y89xR8s-LoL6L2pIvrl_SwWkgKlGeSfu9imHwxGIjkka2I7FtRqUR_Njfo3P4XlXSen2bBDacAj4garQFtMYuKWvzuN4k5s51s6kpASq_1ent6hT8vgUcMwzU0PUFAlx9pc5cz4VgLGjezmrXfe_BxR3ZYj87X-yFZBXjl7bMLP62dJZcWEZEJcQ4q8To8CtyTlJAu-ePcWzOPuTD1WqT7YZR6c6Bk7_LYYAJ9m6Iv8jnfPvQJo9jt0LBz6UCkxt66CZ9MN-Beb_SjHnQWizaU2ml0V3LLAekoez77xHpi5FVfSU_z9Jp3sIGusKcPRbjeLLgebwnHsP51doDb0lxXTKAejjAfnRBO9ApLq9UdaNUnsZudjhmcKjGN0WqPdTS52_FkqJJbkXWnXNJBxm_44AusVSfOuUXQNHuHqV2E_ERD2m6Vfa0WFwdbWg0ai-uzsxMQu0s0L3nmJSVK-uY46EJXsbLqNuFSoJfP63jI7BXUeRlrSk1JHzjjKlX51bTxn9BAJsmymFAtcTZgKarPWxHZdgPLcjEebiTwp63ED-qORQFEzp6MsHIx6JhCYMq9Vnxw4hVLsWO2G8W3aQ-hceW0VKC9vsLcFs0VNZFLZR0LhPALpHrDRa_5KQ7EjKrmb3sdMxjVPTKbvseEbsN315GfDo2wOgTEh8INgUbmwC2CW6EqL4l7HrMOABuwkSblqekGVMA_jp9PAKDH7wALUPNgE8ALcnjMsTdxzV25YhLKvjtUdDlFWxkdvOQPIIQpM_XXzsS7EN8JjslggJblqH5YeGotLsX9gEFPHwa0WXJBe6LKCJt-0DLaQPhdvwXMTRlhYdlqYZyXbTtZq4wk5brTON7bCJTZLz8GwdKOT_dLHOEyTZEePUhenEs07SKLo8rgyXtoocxAry1qtAEPuQ0utrqL3YQG9bkaAxmvf6dgDxeda72buw40L_fuySajcWLkADhuze6vWT4YUva1iwxwoV3PO1ygcH_P3umg3q2DxJjgaJ8WFS4MK-evgfmIlnCWjtI8FqES-Wou83QVjnv8yefYFrrIQjtU-62wKRDfBoM8kZCkDXZ4xVjlHDzSxR3apUo3NrNxYtvgc1MnwxloQGNJPuNcDcVzk8yVyRy-rGlpbZiLyLDgiWNtruvs_AoQRJkohEjqzJcCcIvZ83Mmh7DaQpoCg3O4YaX8Bm-MVMyyzE_XXIXfgc7ePuM-t7wrQtK4Jx4ojuwXc_7hRBKPDI8mVsoqi-6TBn7NptYQeud1pbQHAplg6TkXUpG9OHpfQahKOjrfDTvDecDhxuaAWgtJOHK5ocdSUtXcHqUdMovr2ThIsU70rab4Wm7SsBICZ0zHjuS-528kLdsOhkzhLq42wI9gcEt7ptwJe6VE\"}', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', '2025-09-18 06:39:39', '2025-09-18 06:39:39'),
(2, 'Masuk Ke Sistem', 'LOGIN', '{\"_token\":\"dMXQf036y7Knr61whsGfOIOFRPpCbw6ixjkzzL7V\",\"email\":\"superadmin@laravel12template.com\",\"password\":\"superadmin\",\"g-recaptcha-response\":\"0cAFcWeA436PDl2XpdDgRMmmpkqirJqNUvUvjjeXu4V6tuq7FJrE_56VtGOBgf0FZ-6_d9RwmSKdKdSpVlDkPlnJ9U1K8PpX94p2hc5s5B34KMpk-JOOZpe3jKVfZcia4ZBx2JKEWGWlAJYf-q8-IXmkk85ttEbE2xNpinjrJzijWy7cHhz66AwVh0czwCMzO1KCJbqSh9hNA9qa8gSilqQj1Y_EkuvQglDyyzpe4pEWCgVEnSpoDuIZ7VV4dh0y_QTY7ejVKJYd6F-NCEtRGcnyuzjHw6oM_QhPIXcIX2EiYaeGH8TT1hLfiSEIEnmQ0HIBmLrqf9qqex4yp-enkGpCYN20DL5Kuh6FOofgg294z1QFBYLexK7NBN7-Le5E1vP9dwTIntcA3p6nTyomxqSCv2odE_lUJQN2iM2gbQ9T5sA7z3WH6ysqO1JvoJBNIipDN2HV78d7OxKUVE8WyY6v23DzMhYMeat6-WkQPicpefakUUxM7tEeoD8kkNYiHDatFlOzbCa07sqXZDyZ-dHVN9wM4O8deYF7k93hjML2a6Lij4IokWKqsgWRxnmKC4R6vIE0LRsN_aRS453SahMSxYZSxfGT2n-taQuJLpv4h4xRkgqpC1_Bg7EFvGHc_6jWhQx2v2F7PVS4nnRB6fQG6jlYuYR_7cEwzOCuGJKqQHgJsWRfb6yesHR2fhYTFysUnl6TKaEyhGIBsaI_nyT6UIiUb_O9BmT76txjsfoeI6P-jVjsfvGppP7DFpsGajrnebgdfN3LRLDS5Lj-IPjSx2qdcMDGLaSIylG8RENJeEMN74ZAN4g-QvvFSBiFOXWPxI_eRfmDRY1k_EAke-8duW_a1wGC-wQ-OomGqIMZgzMkcn_I-tWqNTgyXhjxctgZB2c3WA8YJCRyKYFZ5ih3MdWPzg6QIgFvrMHdnoeIhL4ExfehNL_BBWfcGABwjVvnP48bD8ox1BX4D6X1Zpo2zAXtLVd2k-NNsjm_nAJqY5Uus-nHhcWH6bQ4kbVxBUITefPZzffZTySpRNCodV-bAWpDzKgtrMGK6Qo9f_8X5gyZy60ofzr-3rJilRJHfbOk-pa-0-xOi5EDD-eDBM4tzxCALwHiKmUyda01p_N3E9dgDqJPLW7VRsaO2J4NXdTewB348nXyTsyQfyboR8sAdIRROsC717HLr2QyPRngej8UdQNXCdhj50ipbb1lIG7_rh2w2z-0YtrHqbG5yQaK3G0KHK3Qk1u00bzUgDg1xqvGQxGglhA0xgkhTXtkJDn9Bp-dzW53_PhIGLtnAc_oVJorEkYOMhUidAb4LDw-lqUZqEHgzA1C2Kb5WY2Ugio01rJb9mi_93CHLfnMrFESaSeK-byBX6qvbUqjZrlDJ9UBwcrp0jVCjDEFmjY_CpHYIsbgaGvi-Z0ISSxgrLgEiSPADZ4I4vYRd-3huXkgeRGhZQZaffa2f33B4aoURpU6Zx8bLS-5Bqg4L8RkccARD4Ksq1-k_OFAGzw1J5rvk6pQkZC5UPtUCiep9VO4vhym7WGXfuthYAG7lQwiLGH3znt7ijl95ltGH4_Q0mCCpiqMbFbfvgizU\",\"remember\":\"on\"}', 'null', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', '2025-09-25 08:42:39', '2025-09-25 08:42:39'),
(3, 'Hapus Mahasiswa', 'DELETE', '{\"_method\":\"DELETE\",\"_token\":\"w4QJlgYJMqd77TSeBLjG5apRRdJEtbY9Q87FgNVp\"}', '{\"id\":196,\"name\":\"Hadi Wijaya\",\"nim\":\"21081010198\",\"photo\":\"https:\\/\\/via.placeholder.com\\/400x400.png\\/001177?text=people+dolor\",\"class_year\":\"2021\",\"student_status\":\"cuti\",\"graduation_year\":null,\"work_id\":null,\"study_program_id\":68,\"user_id\":203,\"created_by_id\":null,\"last_updated_by_id\":null,\"created_at\":\"2025-09-18T06:17:55.000000Z\",\"updated_at\":\"2025-09-18T06:17:55.000000Z\"}', 'null', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', '2025-11-08 13:38:37', '2025-11-08 13:38:37');

-- --------------------------------------------------------

--
-- Table structure for table `banks`
--

CREATE TABLE `banks` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `bank_type` enum('Syariah','Konvensional') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Konvensional',
  `created_by_id` bigint UNSIGNED DEFAULT NULL,
  `last_updated_by_id` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `banks`
--

INSERT INTO `banks` (`id`, `name`, `bank_type`, `created_by_id`, `last_updated_by_id`, `created_at`, `updated_at`) VALUES
(1, 'ALADIN SYARIAH', 'Syariah', 1, NULL, NULL, NULL),
(2, 'ALLO BANK', 'Konvensional', 1, NULL, NULL, NULL),
(3, 'AMAR BANK', 'Konvensional', 1, NULL, NULL, NULL),
(4, 'BANK SAQU', 'Konvensional', 1, NULL, NULL, NULL),
(5, 'BCA', 'Konvensional', 1, NULL, NULL, NULL),
(6, 'BINA DIGITAL', 'Konvensional', 1, NULL, NULL, NULL),
(7, 'BLU', 'Konvensional', 1, NULL, NULL, NULL),
(8, 'BSI', 'Syariah', 1, NULL, NULL, NULL),
(9, 'CIMB', 'Konvensional', 1, NULL, NULL, NULL),
(10, 'CIMB SYARIAH', 'Syariah', 1, NULL, NULL, NULL),
(11, 'FINETIKS', 'Konvensional', 1, NULL, NULL, NULL),
(12, 'JAGO SYARIAH', 'Syariah', 1, NULL, NULL, NULL),
(13, 'KROM BANK', 'Konvensional', 1, NULL, NULL, NULL),
(14, 'MEGA', 'Konvensional', 1, NULL, NULL, NULL),
(15, 'MEGA SYARIAH', 'Syariah', 1, NULL, NULL, NULL),
(16, 'NEOCOMMERCE', 'Konvensional', 1, NULL, NULL, NULL),
(17, 'SEABANK', 'Konvensional', 1, NULL, NULL, NULL),
(18, 'SUPERBANK', 'Konvensional', 1, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `bank_deposits`
--

CREATE TABLE `bank_deposits` (
  `id` bigint UNSIGNED NOT NULL,
  `bank_id` bigint UNSIGNED DEFAULT NULL,
  `per_anum` double NOT NULL COMMENT 'percentage',
  `amount` double NOT NULL,
  `tax_percentage` double NOT NULL DEFAULT '2',
  `tax` double NOT NULL,
  `estimation` double NOT NULL,
  `time_period` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `due_date` date DEFAULT NULL,
  `status` enum('Aktif','Tidak Aktif') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Aktif',
  `realization` double DEFAULT NULL,
  `difference` double DEFAULT NULL,
  `created_by_id` bigint UNSIGNED DEFAULT NULL,
  `last_updated_by_id` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `bank_deposits`
--

INSERT INTO `bank_deposits` (`id`, `bank_id`, `per_anum`, `amount`, `tax_percentage`, `tax`, `estimation`, `time_period`, `due_date`, `status`, `realization`, `difference`, `created_by_id`, `last_updated_by_id`, `created_at`, `updated_at`) VALUES
(1, 1, 9, 34999000, 20, 52498.5, 209994, '1 Bulan', '2025-09-07', 'Aktif', NULL, NULL, 1, 1, '2025-08-16 08:03:18', '2025-08-16 09:37:27'),
(2, 13, 7.25, 10000000, 20, 12083.333333333, 48333.333333333, '1 Bulan', '2025-09-06', 'Aktif', NULL, NULL, 1, 1, '2025-08-16 08:20:43', '2025-08-16 09:36:51'),
(3, 4, 6.8, 5000000, 20, 5666.6666666667, 22666.666666667, '1 Bulan', '2025-09-03', 'Aktif', NULL, NULL, 1, 1, '2025-08-16 08:22:34', '2025-08-16 09:35:49'),
(4, 4, 6.5, 10000000, 20, 10833.333333333, 43333.333333333, '1 Bulan', '2025-09-03', 'Aktif', NULL, NULL, 1, 1, '2025-08-16 08:23:08', '2025-08-16 09:35:31'),
(5, 18, 6, 1250000, 20, 625, 2500, '14 Hari', '2025-08-20', 'Aktif', NULL, NULL, 1, 1, '2025-08-16 08:26:12', '2025-08-16 09:35:07'),
(6, 18, 6, 0, 20, 0, 0, '7 Hari', NULL, 'Tidak Aktif', NULL, 0, 1, 1, '2025-08-16 08:26:42', '2025-09-18 06:17:58'),
(7, 4, 5, 3703400, 20, 3086.1666666667, 12344.666666667, '1 Bulan', '2025-09-05', 'Aktif', NULL, NULL, 1, 1, '2025-08-16 08:27:18', '2025-08-16 09:32:44'),
(8, 11, 5, 2500000, 20, 2083.3333333333, 8333.3333333333, '1 Bulan', '2025-09-16', 'Aktif', NULL, NULL, 1, 1, '2025-08-16 08:28:23', '2025-08-16 08:28:23'),
(9, 17, 4.75, 10000000, 20, 7916.6666666667, 31666.666666667, '1 Bulan', '2025-09-04', 'Aktif', NULL, NULL, 1, 1, '2025-08-16 08:29:38', '2025-08-16 09:32:04'),
(10, 17, 4.5, 10000000, 20, 7500, 30000, '1 Bulan', '2025-09-03', 'Aktif', NULL, NULL, 1, 1, '2025-08-16 08:29:56', '2025-08-16 09:31:46'),
(11, 4, 4.25, 1000000, 20, 708.33333333333, 2833.3333333333, '1 Bulan', '2025-09-16', 'Aktif', NULL, NULL, 1, 1, '2025-08-16 08:30:52', '2025-08-16 08:30:52'),
(12, 12, 4, 30000000, 20, 20000, 80000, '1 Bulan', '2025-09-03', 'Aktif', NULL, NULL, 1, 1, '2025-08-16 08:31:18', '2025-08-16 09:27:23'),
(13, 15, 3.99, 20000000, 20, 13300, 53200, '1 Bulan', '2025-09-08', 'Aktif', NULL, NULL, 1, 1, '2025-08-16 08:31:42', '2025-08-16 09:26:08'),
(14, 8, 3, 60000000, 20, 30000, 120000, '1 Bulan', '2025-09-03', 'Aktif', NULL, NULL, 1, 1, '2025-08-16 08:32:10', '2025-08-16 09:10:21'),
(15, 10, 3, 8000000, 20, 4000, 16000, '1 Bulan', '2025-09-06', 'Aktif', NULL, NULL, 1, 1, '2025-08-16 08:32:26', '2025-08-16 09:09:14');

-- --------------------------------------------------------

--
-- Table structure for table `bank_deposit_histories`
--

CREATE TABLE `bank_deposit_histories` (
  `id` bigint UNSIGNED NOT NULL,
  `bank_deposit_id` bigint UNSIGNED DEFAULT NULL,
  `per_anum` double NOT NULL COMMENT 'percentage',
  `amount` double NOT NULL,
  `tax_percentage` double NOT NULL DEFAULT '2',
  `tax` double NOT NULL,
  `estimation` double NOT NULL,
  `time_period` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `due_date` date DEFAULT NULL,
  `realization` double DEFAULT NULL,
  `difference` double DEFAULT NULL,
  `created_by_id` bigint UNSIGNED DEFAULT NULL,
  `last_updated_by_id` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `bank_deposit_histories`
--

INSERT INTO `bank_deposit_histories` (`id`, `bank_deposit_id`, `per_anum`, `amount`, `tax_percentage`, `tax`, `estimation`, `time_period`, `due_date`, `realization`, `difference`, `created_by_id`, `last_updated_by_id`, `created_at`, `updated_at`) VALUES
(1, 6, 6, 750000, 20, 187.5, 750, '7 Hari', '2025-08-13', 863, -113, 1, 1, '2025-08-16 01:26:42', '2025-08-16 02:34:30');

-- --------------------------------------------------------

--
-- Table structure for table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('laravel-cache-spatie.permission.cache', 'a:3:{s:5:\"alias\";a:8:{s:1:\"a\";s:2:\"id\";s:1:\"b\";s:4:\"name\";s:1:\"c\";s:10:\"guard_name\";s:1:\"f\";s:19:\"permission_group_id\";s:1:\"r\";s:5:\"roles\";s:1:\"j\";s:9:\"is_locked\";s:1:\"k\";s:13:\"created_by_id\";s:1:\"l\";s:18:\"last_updated_by_id\";}s:11:\"permissions\";a:144:{i:0;a:5:{s:1:\"a\";i:1;s:1:\"b\";s:6:\"Profil\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:1;s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;i:4;i:6;i:5;i:8;}}i:1;a:5:{s:1:\"a\";i:2;s:1:\"b\";s:11:\"Profil Ubah\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:1;s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;i:4;i:6;i:5;i:8;}}i:2;a:5:{s:1:\"a\";i:3;s:1:\"b\";s:21:\"Profil Perbarui Email\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:1;s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;i:4;i:6;i:5;i:8;}}i:3;a:5:{s:1:\"a\";i:4;s:1:\"b\";s:24:\"Profil Perbarui Password\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:1;s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;i:4;i:6;i:5;i:8;}}i:4;a:5:{s:1:\"a\";i:5;s:1:\"b\";s:17:\"Profil Hapus Akun\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:1;s:1:\"r\";a:6:{i:0;i:1;i:1;i:2;i:2;i:3;i:3;i:4;i:4;i:6;i:5;i:8;}}i:5;a:5:{s:1:\"a\";i:6;s:1:\"b\";s:14:\"Stisla Example\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:2;s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:6;a:5:{s:1:\"a\";i:7;s:1:\"b\";s:13:\"Log Aktivitas\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:3;s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:7;a:5:{s:1:\"a\";i:8;s:1:\"b\";s:20:\"Log Aktivitas Ekspor\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:3;s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:8;a:5:{s:1:\"a\";i:9;s:1:\"b\";s:11:\"Log Request\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:4;s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:9;a:5:{s:1:\"a\";i:10;s:1:\"b\";s:18:\"Log Request Ekspor\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:4;s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:10;a:5:{s:1:\"a\";i:11;s:1:\"b\";s:4:\"Role\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:5;s:1:\"r\";a:1:{i:0;i:1;}}i:11;a:5:{s:1:\"a\";i:12;s:1:\"b\";s:11:\"Role Tambah\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:5;s:1:\"r\";a:1:{i:0;i:1;}}i:12;a:5:{s:1:\"a\";i:13;s:1:\"b\";s:16:\"Role Impor Excel\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:5;s:1:\"r\";a:1:{i:0;i:1;}}i:13;a:5:{s:1:\"a\";i:14;s:1:\"b\";s:9:\"Role Ubah\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:5;s:1:\"r\";a:1:{i:0;i:1;}}i:14;a:5:{s:1:\"a\";i:15;s:1:\"b\";s:11:\"Role Detail\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:5;s:1:\"r\";a:1:{i:0;i:1;}}i:15;a:5:{s:1:\"a\";i:16;s:1:\"b\";s:10:\"Role Hapus\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:5;s:1:\"r\";a:1:{i:0;i:1;}}i:16;a:5:{s:1:\"a\";i:17;s:1:\"b\";s:11:\"Role Ekspor\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:5;s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:17;a:5:{s:1:\"a\";i:18;s:1:\"b\";s:10:\"Permission\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:6;s:1:\"r\";a:1:{i:0;i:1;}}i:18;a:5:{s:1:\"a\";i:19;s:1:\"b\";s:17:\"Permission Tambah\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:6;s:1:\"r\";a:1:{i:0;i:1;}}i:19;a:5:{s:1:\"a\";i:20;s:1:\"b\";s:22:\"Permission Impor Excel\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:6;s:1:\"r\";a:1:{i:0;i:1;}}i:20;a:5:{s:1:\"a\";i:21;s:1:\"b\";s:15:\"Permission Ubah\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:6;s:1:\"r\";a:1:{i:0;i:1;}}i:21;a:5:{s:1:\"a\";i:22;s:1:\"b\";s:17:\"Permission Detail\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:6;s:1:\"r\";a:1:{i:0;i:1;}}i:22;a:5:{s:1:\"a\";i:23;s:1:\"b\";s:16:\"Permission Hapus\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:6;s:1:\"r\";a:1:{i:0;i:1;}}i:23;a:5:{s:1:\"a\";i:24;s:1:\"b\";s:17:\"Permission Ekspor\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:6;s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:24;a:5:{s:1:\"a\";i:25;s:1:\"b\";s:16:\"Group Permission\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:7;s:1:\"r\";a:1:{i:0;i:1;}}i:25;a:5:{s:1:\"a\";i:26;s:1:\"b\";s:23:\"Group Permission Tambah\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:7;s:1:\"r\";a:1:{i:0;i:1;}}i:26;a:5:{s:1:\"a\";i:27;s:1:\"b\";s:28:\"Group Permission Impor Excel\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:7;s:1:\"r\";a:1:{i:0;i:1;}}i:27;a:5:{s:1:\"a\";i:28;s:1:\"b\";s:21:\"Group Permission Ubah\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:7;s:1:\"r\";a:1:{i:0;i:1;}}i:28;a:5:{s:1:\"a\";i:29;s:1:\"b\";s:23:\"Group Permission Detail\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:7;s:1:\"r\";a:1:{i:0;i:1;}}i:29;a:5:{s:1:\"a\";i:30;s:1:\"b\";s:22:\"Group Permission Hapus\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:7;s:1:\"r\";a:1:{i:0;i:1;}}i:30;a:5:{s:1:\"a\";i:31;s:1:\"b\";s:23:\"Group Permission Ekspor\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:7;s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:31;a:5:{s:1:\"a\";i:32;s:1:\"b\";s:8:\"Pengguna\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:8;s:1:\"r\";a:1:{i:0;i:1;}}i:32;a:5:{s:1:\"a\";i:33;s:1:\"b\";s:15:\"Pengguna Tambah\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:8;s:1:\"r\";a:1:{i:0;i:1;}}i:33;a:5:{s:1:\"a\";i:34;s:1:\"b\";s:20:\"Pengguna Impor Excel\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:8;s:1:\"r\";a:1:{i:0;i:1;}}i:34;a:5:{s:1:\"a\";i:35;s:1:\"b\";s:13:\"Pengguna Ubah\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:8;s:1:\"r\";a:1:{i:0;i:1;}}i:35;a:5:{s:1:\"a\";i:36;s:1:\"b\";s:15:\"Pengguna Detail\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:8;s:1:\"r\";a:1:{i:0;i:1;}}i:36;a:5:{s:1:\"a\";i:37;s:1:\"b\";s:14:\"Pengguna Hapus\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:8;s:1:\"r\";a:1:{i:0;i:1;}}i:37;a:5:{s:1:\"a\";i:38;s:1:\"b\";s:15:\"Pengguna Ekspor\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:8;s:1:\"r\";a:1:{i:0;i:1;}}i:38;a:5:{s:1:\"a\";i:39;s:1:\"b\";s:20:\"Pengguna Force Login\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:8;s:1:\"r\";a:1:{i:0;i:1;}}i:39;a:5:{s:1:\"a\";i:40;s:1:\"b\";s:15:\"Pengguna Blokir\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:8;s:1:\"r\";a:1:{i:0;i:1;}}i:40;a:5:{s:1:\"a\";i:41;s:1:\"b\";s:10:\"Pengaturan\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:9;s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:41;a:5:{s:1:\"a\";i:42;s:1:\"b\";s:12:\"Reset Sistem\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:9;s:1:\"r\";a:1:{i:0;i:1;}}i:42;a:5:{s:1:\"a\";i:43;s:1:\"b\";s:14:\"Manajemen File\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:10;s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:43;a:5:{s:1:\"a\";i:44;s:1:\"b\";s:6:\"Ubuntu\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:11;s:1:\"r\";a:1:{i:0;i:1;}}i:44;a:5:{s:1:\"a\";i:45;s:1:\"b\";s:5:\"MySql\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:11;s:1:\"r\";a:1:{i:0;i:1;}}i:45;a:5:{s:1:\"a\";i:46;s:1:\"b\";s:15:\"Backup Database\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:12;s:1:\"r\";a:1:{i:0;i:1;}}i:46;a:5:{s:1:\"a\";i:47;s:1:\"b\";s:18:\"Laravel Log Viewer\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:13;s:1:\"r\";a:1:{i:0;i:1;}}i:47;a:5:{s:1:\"a\";i:48;s:1:\"b\";s:10:\"Notifikasi\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:14;s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:48;a:5:{s:1:\"a\";i:49;s:1:\"b\";s:4:\"Menu\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:15;s:1:\"r\";a:1:{i:0;i:1;}}i:49;a:5:{s:1:\"a\";i:50;s:1:\"b\";s:11:\"Menu Tambah\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:15;s:1:\"r\";a:1:{i:0;i:1;}}i:50;a:5:{s:1:\"a\";i:51;s:1:\"b\";s:9:\"Menu Ubah\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:15;s:1:\"r\";a:1:{i:0;i:1;}}i:51;a:5:{s:1:\"a\";i:52;s:1:\"b\";s:11:\"Menu Detail\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:15;s:1:\"r\";a:1:{i:0;i:1;}}i:52;a:5:{s:1:\"a\";i:53;s:1:\"b\";s:10:\"Menu Hapus\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:15;s:1:\"r\";a:1:{i:0;i:1;}}i:53;a:5:{s:1:\"a\";i:54;s:1:\"b\";s:11:\"Menu Ekspor\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:15;s:1:\"r\";a:1:{i:0;i:1;}}i:54;a:5:{s:1:\"a\";i:55;s:1:\"b\";s:16:\"Menu Impor Excel\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:15;s:1:\"r\";a:1:{i:0;i:1;}}i:55;a:5:{s:1:\"a\";i:56;s:1:\"b\";s:9:\"Grup Menu\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:16;s:1:\"r\";a:1:{i:0;i:1;}}i:56;a:5:{s:1:\"a\";i:57;s:1:\"b\";s:16:\"Grup Menu Tambah\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:16;s:1:\"r\";a:1:{i:0;i:1;}}i:57;a:5:{s:1:\"a\";i:58;s:1:\"b\";s:14:\"Grup Menu Ubah\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:16;s:1:\"r\";a:1:{i:0;i:1;}}i:58;a:5:{s:1:\"a\";i:59;s:1:\"b\";s:16:\"Grup Menu Detail\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:16;s:1:\"r\";a:1:{i:0;i:1;}}i:59;a:5:{s:1:\"a\";i:60;s:1:\"b\";s:15:\"Grup Menu Hapus\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:16;s:1:\"r\";a:1:{i:0;i:1;}}i:60;a:5:{s:1:\"a\";i:61;s:1:\"b\";s:11:\"Contoh CRUD\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:17;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:61;a:5:{s:1:\"a\";i:62;s:1:\"b\";s:18:\"Contoh CRUD Tambah\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:17;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:62;a:5:{s:1:\"a\";i:63;s:1:\"b\";s:23:\"Contoh CRUD Impor Excel\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:17;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:63;a:5:{s:1:\"a\";i:64;s:1:\"b\";s:16:\"Contoh CRUD Ubah\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:17;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:64;a:5:{s:1:\"a\";i:65;s:1:\"b\";s:18:\"Contoh CRUD Detail\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:17;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:65;a:5:{s:1:\"a\";i:66;s:1:\"b\";s:17:\"Contoh CRUD Hapus\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:17;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:66;a:5:{s:1:\"a\";i:67;s:1:\"b\";s:18:\"Contoh CRUD Ekspor\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:17;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:67;a:5:{s:1:\"a\";i:68;s:1:\"b\";s:17:\"Contoh CRUD Yajra\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:17;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:68;a:5:{s:1:\"a\";i:69;s:1:\"b\";s:22:\"Contoh CRUD Ajax Yajra\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:17;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:69;a:5:{s:1:\"a\";i:70;s:1:\"b\";s:4:\"Bank\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:18;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:3;}}i:70;a:5:{s:1:\"a\";i:71;s:1:\"b\";s:11:\"Bank Tambah\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:18;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:3;}}i:71;a:5:{s:1:\"a\";i:72;s:1:\"b\";s:16:\"Bank Impor Excel\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:18;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:3;}}i:72;a:5:{s:1:\"a\";i:73;s:1:\"b\";s:9:\"Bank Ubah\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:18;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:3;}}i:73;a:5:{s:1:\"a\";i:74;s:1:\"b\";s:11:\"Bank Detail\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:18;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:3;}}i:74;a:5:{s:1:\"a\";i:75;s:1:\"b\";s:10:\"Bank Hapus\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:18;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:3;}}i:75;a:5:{s:1:\"a\";i:76;s:1:\"b\";s:11:\"Bank Ekspor\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:18;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:3;}}i:76;a:5:{s:1:\"a\";i:77;s:1:\"b\";s:13:\"Deposito Bank\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:19;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:3;}}i:77;a:5:{s:1:\"a\";i:78;s:1:\"b\";s:20:\"Deposito Bank Tambah\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:19;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:3;}}i:78;a:5:{s:1:\"a\";i:79;s:1:\"b\";s:25:\"Deposito Bank Impor Excel\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:19;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:3;}}i:79;a:5:{s:1:\"a\";i:80;s:1:\"b\";s:18:\"Deposito Bank Ubah\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:19;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:3;}}i:80;a:5:{s:1:\"a\";i:81;s:1:\"b\";s:20:\"Deposito Bank Detail\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:19;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:3;}}i:81;a:5:{s:1:\"a\";i:82;s:1:\"b\";s:19:\"Deposito Bank Hapus\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:19;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:3;}}i:82;a:5:{s:1:\"a\";i:83;s:1:\"b\";s:20:\"Deposito Bank Ekspor\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:19;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:3;}}i:83;a:5:{s:1:\"a\";i:84;s:1:\"b\";s:21:\"Riwayat Deposito Bank\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:20;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:3;}}i:84;a:5:{s:1:\"a\";i:85;s:1:\"b\";s:28:\"Riwayat Deposito Bank Ekspor\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:20;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:3;}}i:85;a:5:{s:1:\"a\";i:86;s:1:\"b\";s:9:\"Mahasiswa\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:21;s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:6;i:3;i:8;}}i:86;a:5:{s:1:\"a\";i:87;s:1:\"b\";s:16:\"Mahasiswa Tambah\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:21;s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:87;a:5:{s:1:\"a\";i:88;s:1:\"b\";s:21:\"Mahasiswa Impor Excel\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:21;s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:88;a:5:{s:1:\"a\";i:89;s:1:\"b\";s:14:\"Mahasiswa Ubah\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:21;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:6;}}i:89;a:5:{s:1:\"a\";i:90;s:1:\"b\";s:16:\"Mahasiswa Detail\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:21;s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:6;i:3;i:8;}}i:90;a:5:{s:1:\"a\";i:91;s:1:\"b\";s:15:\"Mahasiswa Hapus\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:21;s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:91;a:5:{s:1:\"a\";i:92;s:1:\"b\";s:16:\"Mahasiswa Ekspor\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:21;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:8;}}i:92;a:5:{s:1:\"a\";i:93;s:1:\"b\";s:6:\"Alumni\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:22;s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:6;i:3;i:8;}}i:93;a:5:{s:1:\"a\";i:94;s:1:\"b\";s:11:\"Alumni Ubah\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:22;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:6;}}i:94;a:5:{s:1:\"a\";i:95;s:1:\"b\";s:13:\"Alumni Detail\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:22;s:1:\"r\";a:4:{i:0;i:1;i:1;i:2;i:2;i:6;i:3;i:8;}}i:95;a:5:{s:1:\"a\";i:96;s:1:\"b\";s:12:\"Alumni Hapus\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:22;s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:96;a:5:{s:1:\"a\";i:97;s:1:\"b\";s:13:\"Alumni Ekspor\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:22;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:8;}}i:97;a:5:{s:1:\"a\";i:98;s:1:\"b\";s:12:\"Alumni Yajra\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:22;s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:98;a:5:{s:1:\"a\";i:99;s:1:\"b\";s:17:\"Alumni Ajax Yajra\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:22;s:1:\"r\";a:2:{i:0;i:1;i:1;i:2;}}i:99;a:5:{s:1:\"a\";i:100;s:1:\"b\";s:8:\"Fakultas\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:23;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:5;}}i:100;a:5:{s:1:\"a\";i:101;s:1:\"b\";s:15:\"Fakultas Tambah\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:23;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:5;}}i:101;a:5:{s:1:\"a\";i:102;s:1:\"b\";s:20:\"Fakultas Impor Excel\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:23;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:5;}}i:102;a:5:{s:1:\"a\";i:103;s:1:\"b\";s:13:\"Fakultas Ubah\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:23;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:5;}}i:103;a:5:{s:1:\"a\";i:104;s:1:\"b\";s:15:\"Fakultas Detail\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:23;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:5;}}i:104;a:5:{s:1:\"a\";i:105;s:1:\"b\";s:14:\"Fakultas Hapus\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:23;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:5;}}i:105;a:5:{s:1:\"a\";i:106;s:1:\"b\";s:15:\"Fakultas Ekspor\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:23;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:5;}}i:106;a:5:{s:1:\"a\";i:107;s:1:\"b\";s:14:\"Fakultas Yajra\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:23;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:5;}}i:107;a:5:{s:1:\"a\";i:108;s:1:\"b\";s:19:\"Fakultas Ajax Yajra\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:23;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:5;}}i:108;a:5:{s:1:\"a\";i:109;s:1:\"b\";s:17:\"Pimpinan Fakultas\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:24;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:109;a:5:{s:1:\"a\";i:110;s:1:\"b\";s:24:\"Pimpinan Fakultas Tambah\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:24;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:110;a:5:{s:1:\"a\";i:111;s:1:\"b\";s:29:\"Pimpinan Fakultas Impor Excel\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:24;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:111;a:5:{s:1:\"a\";i:112;s:1:\"b\";s:22:\"Pimpinan Fakultas Ubah\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:24;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:112;a:5:{s:1:\"a\";i:113;s:1:\"b\";s:24:\"Pimpinan Fakultas Detail\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:24;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:113;a:5:{s:1:\"a\";i:114;s:1:\"b\";s:23:\"Pimpinan Fakultas Hapus\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:24;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:114;a:5:{s:1:\"a\";i:115;s:1:\"b\";s:24:\"Pimpinan Fakultas Ekspor\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:24;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:115;a:5:{s:1:\"a\";i:116;s:1:\"b\";s:23:\"Pimpinan Fakultas Yajra\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:24;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:116;a:5:{s:1:\"a\";i:117;s:1:\"b\";s:28:\"Pimpinan Fakultas Ajax Yajra\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:24;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:117;a:5:{s:1:\"a\";i:118;s:1:\"b\";s:6:\"Ormawa\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:25;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:7;}}i:118;a:5:{s:1:\"a\";i:119;s:1:\"b\";s:13:\"Ormawa Tambah\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:25;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:7;}}i:119;a:5:{s:1:\"a\";i:120;s:1:\"b\";s:18:\"Ormawa Impor Excel\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:25;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:7;}}i:120;a:5:{s:1:\"a\";i:121;s:1:\"b\";s:11:\"Ormawa Ubah\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:25;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:7;}}i:121;a:5:{s:1:\"a\";i:122;s:1:\"b\";s:13:\"Ormawa Detail\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:25;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:7;}}i:122;a:5:{s:1:\"a\";i:123;s:1:\"b\";s:12:\"Ormawa Hapus\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:25;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:7;}}i:123;a:5:{s:1:\"a\";i:124;s:1:\"b\";s:13:\"Ormawa Ekspor\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:25;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:7;}}i:124;a:5:{s:1:\"a\";i:125;s:1:\"b\";s:12:\"Ormawa Yajra\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:25;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:7;}}i:125;a:5:{s:1:\"a\";i:126;s:1:\"b\";s:17:\"Ormawa Ajax Yajra\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:25;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:7;}}i:126;a:5:{s:1:\"a\";i:127;s:1:\"b\";s:13:\"Program Studi\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:26;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:5;}}i:127;a:5:{s:1:\"a\";i:128;s:1:\"b\";s:20:\"Program Studi Tambah\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:26;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:5;}}i:128;a:5:{s:1:\"a\";i:129;s:1:\"b\";s:25:\"Program Studi Impor Excel\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:26;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:5;}}i:129;a:5:{s:1:\"a\";i:130;s:1:\"b\";s:18:\"Program Studi Ubah\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:26;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:5;}}i:130;a:5:{s:1:\"a\";i:131;s:1:\"b\";s:20:\"Program Studi Detail\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:26;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:5;}}i:131;a:5:{s:1:\"a\";i:132;s:1:\"b\";s:19:\"Program Studi Hapus\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:26;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:5;}}i:132;a:5:{s:1:\"a\";i:133;s:1:\"b\";s:20:\"Program Studi Ekspor\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:26;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:5;}}i:133;a:5:{s:1:\"a\";i:134;s:1:\"b\";s:19:\"Program Studi Yajra\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:26;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:5;}}i:134;a:5:{s:1:\"a\";i:135;s:1:\"b\";s:24:\"Program Studi Ajax Yajra\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:26;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:5;}}i:135;a:5:{s:1:\"a\";i:136;s:1:\"b\";s:9:\"Pekerjaan\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:27;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:136;a:5:{s:1:\"a\";i:137;s:1:\"b\";s:16:\"Pekerjaan Tambah\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:27;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:137;a:5:{s:1:\"a\";i:138;s:1:\"b\";s:21:\"Pekerjaan Impor Excel\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:27;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:138;a:5:{s:1:\"a\";i:139;s:1:\"b\";s:14:\"Pekerjaan Ubah\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:27;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:139;a:5:{s:1:\"a\";i:140;s:1:\"b\";s:16:\"Pekerjaan Detail\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:27;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:140;a:5:{s:1:\"a\";i:141;s:1:\"b\";s:15:\"Pekerjaan Hapus\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:27;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:141;a:5:{s:1:\"a\";i:142;s:1:\"b\";s:16:\"Pekerjaan Ekspor\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:27;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:142;a:5:{s:1:\"a\";i:143;s:1:\"b\";s:15:\"Pekerjaan Yajra\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:27;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}i:143;a:5:{s:1:\"a\";i:144;s:1:\"b\";s:20:\"Pekerjaan Ajax Yajra\";s:1:\"c\";s:3:\"web\";s:1:\"f\";i:27;s:1:\"r\";a:3:{i:0;i:1;i:1;i:2;i:2;i:4;}}}s:5:\"roles\";a:8:{i:0;a:6:{s:1:\"a\";i:1;s:1:\"b\";s:10:\"superadmin\";s:1:\"j\";i:1;s:1:\"c\";s:3:\"web\";s:1:\"k\";i:1;s:1:\"l\";N;}i:1;a:6:{s:1:\"a\";i:2;s:1:\"b\";s:5:\"admin\";s:1:\"j\";i:0;s:1:\"c\";s:3:\"web\";s:1:\"k\";i:1;s:1:\"l\";N;}i:2;a:6:{s:1:\"a\";i:3;s:1:\"b\";s:6:\"banker\";s:1:\"j\";i:0;s:1:\"c\";s:3:\"web\";s:1:\"k\";i:1;s:1:\"l\";N;}i:3;a:6:{s:1:\"a\";i:4;s:1:\"b\";s:4:\"user\";s:1:\"j\";i:0;s:1:\"c\";s:3:\"web\";s:1:\"k\";i:1;s:1:\"l\";N;}i:4;a:6:{s:1:\"a\";i:6;s:1:\"b\";s:9:\"mahasiswa\";s:1:\"j\";i:0;s:1:\"c\";s:3:\"web\";s:1:\"k\";i:1;s:1:\"l\";N;}i:5;a:6:{s:1:\"a\";i:8;s:1:\"b\";s:17:\"pimpinan fakultas\";s:1:\"j\";i:0;s:1:\"c\";s:3:\"web\";s:1:\"k\";i:1;s:1:\"l\";N;}i:6;a:6:{s:1:\"a\";i:5;s:1:\"b\";s:16:\"admin pendidikan\";s:1:\"j\";i:0;s:1:\"c\";s:3:\"web\";s:1:\"k\";i:1;s:1:\"l\";N;}i:7;a:6:{s:1:\"a\";i:7;s:1:\"b\";s:6:\"ormawa\";s:1:\"j\";i:0;s:1:\"c\";s:3:\"web\";s:1:\"k\";i:1;s:1:\"l\";N;}}}', 1762695452);

-- --------------------------------------------------------

--
-- Table structure for table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `crud_examples`
--

CREATE TABLE `crud_examples` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone_number` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `birthdate` date NOT NULL,
  `address` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `avatar` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `text` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `barcode` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `qr_code` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `number` double NOT NULL,
  `currency` double NOT NULL,
  `currency_idr` double NOT NULL,
  `select` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `select2` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `select2_multiple` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `textarea` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `radio` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `checkbox` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `checkbox2` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tags` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `file` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `date` date NOT NULL,
  `time` time NOT NULL,
  `color` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `summernote_simple` text COLLATE utf8mb4_unicode_ci,
  `summernote` longtext COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `created_by_id` bigint UNSIGNED DEFAULT NULL,
  `last_updated_by_id` bigint UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `crud_examples`
--

INSERT INTO `crud_examples` (`id`, `name`, `phone_number`, `birthdate`, `address`, `avatar`, `text`, `barcode`, `qr_code`, `email`, `password`, `number`, `currency`, `currency_idr`, `select`, `select2`, `select2_multiple`, `textarea`, `radio`, `checkbox`, `checkbox2`, `tags`, `file`, `image`, `date`, `time`, `color`, `summernote_simple`, `summernote`, `created_at`, `updated_at`, `created_by_id`, `last_updated_by_id`) VALUES
(1, 'Endah Lala Aryani', '(+62) 314 5366 852', '2019-08-07', 'Psr. Gegerkalong Hilir No. 166, Cimahi 86622, Sumbar', 'https://gravatar.com/avatar/0eb9d341a05e0481f252dbaaa020577de8acfed41d133de1879f997708bbdf22', '0Tdq5BEq6J', 'wBdLUX6Jm1', '2931224758423', 'ktampubolon@fujiati.com', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 945, 1588, 2947218, 'Option 2', 'Option 5', '[\"Option 1\",\"Option 2\"]', 'Qui ipsa et nihil error quo. Magni esse laudantium quia et aspernatur molestias rerum.', 'Option 3', '[\"Option 1\"]', '[\"Option 1\"]', 'Option 1', 'https://picsum.photos/200/300?random=1', 'https://picsum.photos/200/300?random=1', '2002-09-17', '08:44:01', '#c9c9e9', 'Quis fugiat asperiores sunt sit tempora in esse. Numquam blanditiis corrupti cum optio.', '<html><head><title>Quia.</title></head><body><form action=\"example.com\" method=\"POST\"><label for=\"username\">voluptatem</label><input type=\"text\" id=\"username\"><label for=\"password\">eveniet</label><input type=\"password\" id=\"password\"></form><div class=\"nostrum\"></div><div class=\"et\"><span>Cum laudantium culpa animi.</span><p>Ullam porro.</p></div></body></html>\n', '2025-09-02 23:03:16', '2025-08-31 19:05:58', 1, NULL),
(2, 'Salwa Hariyah', '021 4669 5017', '2018-08-27', 'Psr. Gading No. 886, Tual 88748, Bengkulu', 'https://gravatar.com/avatar/8031a7ed61d65eb5673f91b2ba68d44df9ab7ee9ac4d86ba79ab6d5c4ef0072a', 'dSEuroGNER', 'Oe2cdxRBhi', '0924026612446', 'pradipta.manah@yahoo.com', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 251, 3973, 6658563, 'Option 4', 'Option 1', '[\"Option 1\",\"Option 2\"]', 'Quam eum est rem nihil. Iste quae quaerat qui. Pariatur eius impedit nihil perferendis.', 'Option 4', '[\"Option 1\"]', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Option 1,Option 2,Option 3', 'https://picsum.photos/200/300?random=2', 'https://picsum.photos/200/300?random=2', '2011-09-15', '13:22:59', '#a7034f', 'Quo sint beatae et consequatur et expedita pariatur. Nihil eum rerum laborum excepturi.', '<html><head><title>Molestiae illo autem aliquid saepe accusantium asperiores explicabo exercitationem dolores.</title></head><body><form action=\"example.net\" method=\"POST\"><label for=\"username\">maxime</label><input type=\"text\" id=\"username\"><label for=\"password\">non</label><input type=\"password\" id=\"password\"></form><div class=\"temporibus\"><div class=\"dolores\"><b>Id et et aut.</b><span>Voluptatem voluptatem mollitia porro voluptas voluptates ducimus.</span></div><div class=\"temporibus\"></div><div class=\"aut\"></div><div class=\"laudantium\"></div></div><div class=\"recusandae\"><b>Quas tempora veritatis.</b></div></body></html>\n', '2025-09-05 15:44:31', '2025-09-12 11:03:54', NULL, 1),
(3, 'Uli Uyainah', '(+62) 828 4837 4574', '1986-08-03', 'Jr. Kebonjati No. 77, Batu 61349, Kalsel', 'https://gravatar.com/avatar/45cd9933a14d57b3a23c73278b75e0a3388569103f710cd484a18590b0ec3be7', 'ezE39iD6SU', 'z1UjQCqV09', '5128269848289', 'zulaika.anita@zulaika.my.id', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 841, 1093, 5560603, 'Option 3', 'Option 3', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Dolores et quis quaerat. Suscipit beatae excepturi qui iure veritatis repudiandae neque.', 'Option 3', '[\"Option 1\",\"Option 2\"]', '[\"Option 1\",\"Option 2\"]', 'Option 1,Option 2', 'https://picsum.photos/200/300?random=3', 'https://picsum.photos/200/300?random=3', '2001-05-06', '11:29:46', '#c5cef4', 'Reiciendis ea harum autem quis. Blanditiis sunt consequuntur qui maiores tempora quisquam aut.', '<html><head><title>Error qui voluptatum maxime a non dolor officia nisi.</title></head><body><form action=\"example.net\" method=\"POST\"><label for=\"username\">dolores</label><input type=\"text\" id=\"username\"><label for=\"password\">atque</label><input type=\"password\" id=\"password\"></form><div class=\"laboriosam\"></div><div id=\"29259\"><table><thead><tr><th>Deserunt occaecati praesentium.</th><th>Aut est.</th></tr></thead><tbody><tr><td>Itaque est fugit quia quia libero.</td><td>Enim ea et quia consequatur quidem velit.</td></tr><tr><td>Aliquid quia.</td><td>Cumque et et optio.</td></tr><tr><td>Ea consequatur sint rerum corporis molestiae.</td><td>Velit.</td></tr><tr><td>Autem commodi quia qui aut.</td><td>Reprehenderit sit quia labore qui dolorum.</td></tr><tr><td>Iste molestiae et.</td><td>Omnis recusandae fugit accusamus vitae fugit nisi sint voluptatem possimus pariatur.</td></tr><tr><td>Commodi maiores aut nesciunt itaque quaerat.</td><td>Mollitia sed necessitatibus.</td></tr><tr><td>Non exercitationem ducimus est velit praesentium ea asperiores vitae.</td><td>Libero quibusdam.</td></tr><tr><td>Quia repudiandae molestias nobis qui aut at.</td><td>Rem nesciunt molestiae sunt ut qui quia quidem illo quia qui velit.</td></tr><tr><td>Commodi voluptate sit.</td><td>Cum est quos dolores.</td></tr></tbody></table><h3>Id.</h3>Porro voluptatem cupiditate placeat sunt non nam eaque asperiores.<h1>Cupiditate.</h1></div><div id=\"73109\"></div></body></html>\n', '2025-08-23 09:47:22', '2025-09-14 03:32:14', NULL, NULL),
(4, 'Sidiq Hidayanto', '(+62) 916 8695 337', '2000-02-12', 'Gg. Jend. A. Yani No. 622, Batam 84614, Sulsel', 'https://gravatar.com/avatar/c4ff5112d9222cd4a5d4a5617b2d5fb2fc815ab8293470acf401b84aa3efb018', 'KmAxcLr3l6', '7fajeSzQt5', '1833248478701', 'bambang94@palastri.co.id', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 360, 7341, 6965090, 'Option 10', 'Option 8', '[\"Option 1\"]', 'Occaecati sit odio facere. Accusamus et asperiores sint praesentium.', 'Option 4', '[\"Option 1\",\"Option 2\",\"Option 3\"]', '[\"Option 1\",\"Option 2\"]', 'Option 1,Option 2', 'https://picsum.photos/200/300?random=4', 'https://picsum.photos/200/300?random=4', '2023-02-06', '17:24:14', '#1d88e0', 'Placeat aut eum aliquid qui. Et esse eum animi sint.', '<html><head><title>Adipisci ex ea et reiciendis.</title></head><body><form action=\"example.com\" method=\"POST\"><label for=\"username\">eaque</label><input type=\"text\" id=\"username\"><label for=\"password\">a</label><input type=\"password\" id=\"password\"></form><div id=\"29829\"><div class=\"velit\"><table><thead><tr><th>Et occaecati.</th><th>Accusamus.</th><th>Voluptates modi.</th><th>Quisquam.</th><th>Dolorem maxime et vero.</th><th>Nihil et quia amet.</th></tr></thead><tbody><tr><td>Ipsum fugiat est sit similique.</td><td>Repellat dolor nihil.</td><td>Qui atque qui.</td><td>Nisi vitae et consequatur ad reiciendis minus.</td><td>Ab ipsum dolorem aperiam perspiciatis libero sint.</td><td>Non voluptatibus ad.</td></tr><tr><td>Nobis nihil aut aut exercitationem facere quasi et eius ea.</td><td>Quod id perferendis repellendus repellat incidunt consectetur.</td><td>Et animi aliquam sed debitis dicta sed facere.</td><td>Occaecati.</td><td>Consequuntur molestiae qui voluptas dicta tempora perspiciatis blanditiis rerum amet.</td><td>Nisi qui rem repellat.</td></tr><tr><td>Perspiciatis voluptas eligendi et est deleniti.</td><td>Et voluptas alias commodi sed fugiat.</td><td>Voluptatibus dolores.</td><td>Consequuntur accusantium quos quae tempora quia consequatur id.</td><td>Repellat ipsa rem dolorum omnis aliquam sit et voluptas tempore.</td><td>Illum enim doloribus optio reiciendis fugiat laudantium explicabo eligendi.</td></tr><tr><td>Consequatur enim et earum.</td><td>Porro quasi debitis at ipsum id consequuntur repudiandae adipisci non.</td><td>Voluptatem aliquid non laborum velit iusto doloremque ea.</td><td>Odio hic aut.</td><td>Quas.</td><td>Velit perspiciatis fugit perspiciatis unde veniam incidunt eum eum.</td></tr><tr><td>Temporibus et fugit accusamus quos velit.</td><td>Sit.</td><td>Ullam ea odio quas corporis at in.</td><td>Explicabo reprehenderit dolor vero temporibus voluptatem harum praesentium similique.</td><td>Sed omnis mollitia.</td><td>Dolorem explicabo iure est et sunt.</td></tr><tr><td>Quis repellendus et aut ratione tenetur quia ullam exercitationem.</td><td>Praesentium ex.</td><td>Aut.</td><td>Culpa molestiae doloribus nesciunt consequatur.</td><td>Officiis facilis harum temporibus et.</td><td>Odio eos labore quae odit dicta voluptas esse.</td></tr><tr><td>Nihil aut sunt eligendi ipsum explicabo aliquam tempore quis.</td><td>Exercitationem at dolorum quo illum accusantium non qui.</td><td>Consequatur qui eligendi dignissimos enim facilis incidunt in non.</td><td>Deserunt tempore facilis vero commodi officia rerum omnis sit quibusdam sit.</td><td>Aut eveniet quia distinctio voluptate aut eaque velit.</td><td>Id et.</td></tr><tr><td>Magni voluptas eos.</td><td>Neque officiis odit laudantium aspernatur fugiat sunt perspiciatis est voluptatem vero.</td><td>Qui nisi delectus quaerat dolores maxime reprehenderit tempore at.</td><td>Saepe tempora autem.</td><td>Culpa non odio sint.</td><td>Harum quidem suscipit itaque.</td></tr><tr><td>Nostrum quis et officiis.</td><td>Debitis.</td><td>Molestias eum architecto consequatur impedit dolore.</td><td>Distinctio alias voluptas rerum vel reprehenderit unde.</td><td>Autem quas nostrum ut.</td><td>Quasi sit explicabo voluptatem nobis modi.</td></tr></tbody></table></div><div id=\"95751\"></div><div class=\"atque\"><span>Ut culpa minima assumenda nam ut et.</span>Dolor quas non inventore.Veniam cum aspernatur voluptates repellat quia laborum.<ul><li>Dolorem velit illum harum.</li><li>Rem autem dolor quia.</li><li>Vitae quia.</li></ul></div><div class=\"vitae\">Et ad.<b>Aut praesentium et aut provident iusto sint et libero.</b></div></div></body></html>\n', '2025-09-11 14:02:16', '2025-09-13 11:46:59', 1, NULL),
(5, 'Adikara Nardi Najmudin S.E.I', '0826 096 301', '2014-01-17', 'Gg. Peta No. 600, Malang 10553, Kaltim', 'https://gravatar.com/avatar/f98f74e87bf74729f9363f16752370f0a71e0ab2daee7394737d7b922caa9c73', 'QlP5AG8R5Z', '7Bz7DZF1Fn', '0277154218913', 'samosir.shakila@yahoo.co.id', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 302, 1538, 7950806, 'Option 8', 'Option 2', '[\"Option 1\"]', 'Ad vel nihil tenetur necessitatibus. Et temporibus facere omnis est aut nam.', 'Option 1', '[\"Option 1\"]', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Option 1,Option 2,Option 3', 'https://picsum.photos/200/300?random=5', 'https://picsum.photos/200/300?random=5', '1987-07-09', '18:40:37', '#6fb27f', 'Est et accusamus et magni non. Recusandae sed dolores sunt aspernatur ducimus. Fugiat ipsa in ut.', '<html><head><title>Totam illo facilis explicabo molestias iusto blanditiis molestiae reiciendis tempore dolor.</title></head><body><form action=\"example.com\" method=\"POST\"><label for=\"username\">nostrum</label><input type=\"text\" id=\"username\"><label for=\"password\">voluptatem</label><input type=\"password\" id=\"password\"></form><div class=\"illum\"><div id=\"90762\">Rerum et iure aut facere ducimus repellendus dolor amet numquam impedit tempore.<span>Amet repellat et vel rerum ex eveniet.</span><i>Laboriosam.</i><ul><li>Et laborum dolore voluptatum.</li><li>Alias dolor assumenda aut voluptatem.</li><li>Fugiat sunt est omnis.</li></ul></div><div class=\"corporis\"><h3>Dicta soluta.</h3></div><div class=\"consectetur\"></div></div><div id=\"2556\"></div><div class=\"tempora\"></div></body></html>\n', '2025-08-18 23:29:49', '2025-09-10 15:37:46', NULL, 1),
(6, 'Rika Victoria Nasyidah', '(+62) 248 6669 1063', '2015-03-12', 'Jln. Adisucipto No. 826, Blitar 95654, Sulsel', 'https://gravatar.com/avatar/4c6127d8489e81525b0079f3829516e801277f569c7c2ca2920c496f6f68ea5d', 'I7xO6GeNa9', 'JKAJKxrmpC', '0084710513043', 'cnamaga@yahoo.co.id', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 284, 626, 4172100, 'Option 5', 'Option 2', '[\"Option 1\",\"Option 2\"]', 'Vel ut omnis laboriosam eos. Unde porro ad et ut. Molestias nobis voluptas quas est.', 'Option 2', '[\"Option 1\"]', '[\"Option 1\"]', 'Option 1', 'https://picsum.photos/200/300?random=6', 'https://picsum.photos/200/300?random=6', '2020-10-07', '12:10:37', '#bfbecb', 'Eos omnis sit ipsam. Fugiat tenetur similique suscipit a nulla neque.', '<html><head><title>Ab iusto.</title></head><body><form action=\"example.org\" method=\"POST\"><label for=\"username\">dolores</label><input type=\"text\" id=\"username\"><label for=\"password\">illo</label><input type=\"password\" id=\"password\"></form><div class=\"consequatur\"><a href=\"example.org\">Ab aut tempora laudantium et voluptatibus necessitatibus accusantium.</a></div><div class=\"voluptas\"><span>Exercitationem quae corporis cumque nihil quis voluptatem sint praesentium qui.</span>Velit rerum nostrum quia nihil aliquid velit earum.<h1>Omnis vel laudantium quo distinctio non deleniti qui.</h1></div><div class=\"quaerat\"><ul><li>Odit animi.</li><li>Sit asperiores quas.</li><li>Optio alias nostrum amet.</li><li>Dicta.</li><li>Alias.</li><li>Nulla accusantium voluptas.</li><li>Ut in et.</li></ul><ul><li>Aut animi.</li><li>Itaque quisquam.</li><li>Corporis aspernatur.</li><li>Modi earum ut.</li><li>Dolorem asperiores.</li><li>Corporis tempore.</li></ul></div><div class=\"iste\"><div id=\"98427\"></div></div></body></html>\n', '2025-09-17 17:52:26', '2025-09-05 18:33:17', NULL, NULL),
(7, 'Sabri Sihombing', '(+62) 27 4524 283', '1983-06-21', 'Jr. Basuki No. 478, Langsa 36290, Sumsel', 'https://gravatar.com/avatar/7292b658ead200dc870eee2ca7133ba2ac27729d072b9af55b8614d91b0db8e9', 'WJuKw52X7h', 'i0mm9BuObN', '2017570436359', 'gwijaya@yahoo.co.id', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 411, 9582, 278381, 'Option 1', 'Option 9', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Qui sit sint ullam molestiae ipsa autem quidem qui. Autem ipsa consequatur quidem.', 'Option 3', '[\"Option 1\",\"Option 2\",\"Option 3\"]', '[\"Option 1\",\"Option 2\"]', 'Option 1,Option 2', 'https://picsum.photos/200/300?random=7', 'https://picsum.photos/200/300?random=7', '2009-07-11', '01:18:48', '#32fb0c', 'Eum molestiae similique tempora deleniti et numquam. Et in ratione tempore.', '<html><head><title>Ratione quas atque quasi et.</title></head><body><form action=\"example.com\" method=\"POST\"><label for=\"username\">ea</label><input type=\"text\" id=\"username\"><label for=\"password\">aliquid</label><input type=\"password\" id=\"password\"></form><div class=\"similique\"><div id=\"85689\"></div></div></body></html>\n', '2025-08-26 15:58:22', '2025-09-15 08:53:04', NULL, 1),
(8, 'Amalia Mulyani', '(+62) 29 5928 4623', '1987-01-06', 'Psr. Raya Ujungberung No. 658, Sabang 94092, NTB', 'https://gravatar.com/avatar/a5369b02a5d02d0f5b16cfa2a7c175558823601ac8b40cf738bb17df8b343490', 'A9lInxzzK0', 'e7JO44Qzw1', '8658422122620', 'purwanti.alika@gmail.co.id', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 405, 6071, 3461459, 'Option 7', 'Option 10', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Quis quod ut aperiam voluptates non harum. Numquam perspiciatis qui odio amet.', 'Option 3', '[\"Option 1\",\"Option 2\",\"Option 3\"]', '[\"Option 1\"]', 'Option 1', 'https://picsum.photos/200/300?random=8', 'https://picsum.photos/200/300?random=8', '2025-08-05', '11:50:25', '#7bacca', 'Ducimus qui fugit quidem fugiat. Consequatur alias repellat ducimus quisquam recusandae.', '<html><head><title>At accusantium nihil numquam rerum corporis voluptatibus rem molestiae earum reiciendis commodi.</title></head><body><form action=\"example.org\" method=\"POST\"><label for=\"username\">delectus</label><input type=\"text\" id=\"username\"><label for=\"password\">iure</label><input type=\"password\" id=\"password\"></form><div id=\"14975\"></div><div id=\"24449\"></div></body></html>\n', '2025-08-28 04:32:57', '2025-09-10 02:37:45', NULL, 1),
(9, 'Purwa Nababan', '(+62) 593 8094 798', '1994-08-30', 'Ds. Bagis Utama No. 582, Sukabumi 47187, Sulsel', 'https://gravatar.com/avatar/c4630a741af706674c59832a733510f38e1e2761f6b2ab0840157b3937818e1e', 'bD91gjMKCm', 'm6TqaVmaXI', '8831669824650', 'ctamba@yahoo.com', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 977, 2281, 1292348, 'Option 2', 'Option 6', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Qui sequi quos et fugiat. Cumque atque placeat consequatur omnis. Vero saepe esse fugiat ipsam.', 'Option 2', '[\"Option 1\",\"Option 2\",\"Option 3\"]', '[\"Option 1\"]', 'Option 1', 'https://picsum.photos/200/300?random=9', 'https://picsum.photos/200/300?random=9', '2015-08-05', '01:30:40', '#dae76b', 'Nihil nihil corrupti ipsum sed. Odit ullam est ipsam animi. Autem aperiam et aliquam.', '<html><head><title>Illum at beatae sit.</title></head><body><form action=\"example.org\" method=\"POST\"><label for=\"username\">et</label><input type=\"text\" id=\"username\"><label for=\"password\">repellendus</label><input type=\"password\" id=\"password\"></form><div id=\"26856\">Sed accusantium eos laudantium magni consectetur sit et eos vero et error nemo.<p>Perspiciatis repellendus eligendi nulla ullam accusantium.</p></div></body></html>\n', '2025-08-20 15:25:36', '2025-09-07 03:23:34', NULL, 1),
(10, 'Michelle Lestari S.E.', '026 9013 479', '1988-08-02', 'Gg. Hayam Wuruk No. 904, Tasikmalaya 83577, Bali', 'https://gravatar.com/avatar/e2e91d632630e5d43f1e8ad84ae373cda60c0eb5deab0289e78d761ba1405e0a', 'HbiVfkhPoC', 'QvRB4Y7xaN', '2143256147117', 'shakila89@winarno.sch.id', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 226, 1269, 9866473, 'Option 6', 'Option 9', '[\"Option 1\",\"Option 2\"]', 'Ullam cumque asperiores quibusdam omnis nulla est. Vero eum officiis totam quisquam vel et.', 'Option 4', '[\"Option 1\",\"Option 2\"]', '[\"Option 1\",\"Option 2\"]', 'Option 1,Option 2', 'https://picsum.photos/200/300?random=10', 'https://picsum.photos/200/300?random=10', '2005-05-19', '18:56:44', '#ceca46', 'Recusandae fugit similique quod veniam ab vitae. Ducimus minus ab accusantium voluptatem.', '<html><head><title>Temporibus cupiditate aperiam est et quae rerum qui ad.</title></head><body><form action=\"example.com\" method=\"POST\"><label for=\"username\">accusamus</label><input type=\"text\" id=\"username\"><label for=\"password\">officiis</label><input type=\"password\" id=\"password\"></form><div id=\"77429\"><div class=\"ratione\"><table><thead><tr><th>Facere.</th><th>Sed et.</th><th>Enim eveniet quo.</th><th>Et eius.</th><th>Ipsam quaerat ullam.</th></tr></thead><tbody><tr><td>Dolore perferendis alias doloribus.</td><td>Ad autem sit consequatur velit voluptatem aut nihil accusamus voluptas qui.</td><td>Placeat omnis neque assumenda ut at molestias.</td><td>Eveniet illum voluptatibus consequuntur qui quam iure aut iure temporibus ea.</td><td>Fugiat temporibus voluptatem ea dolor praesentium et soluta.</td></tr><tr><td>Eius quaerat culpa odit qui sed quod ut ea qui.</td><td>Ipsum facere pariatur.</td><td>Cum placeat quis beatae ut molestias modi.</td><td>Molestiae eligendi consequuntur est non soluta.</td><td>Hic aut.</td></tr><tr><td>Asperiores voluptas.</td><td>Nam omnis.</td><td>Assumenda cupiditate fugit sequi voluptatem ut corporis quasi harum sit facilis et adipisci eligendi.</td><td>Atque quas porro repellendus eum aliquid.</td><td>Voluptate et minus.</td></tr><tr><td>Eius non molestiae quis ducimus autem ab.</td><td>Quod deserunt expedita architecto deleniti labore eaque rerum voluptates.</td><td>Qui eius sunt nam laborum molestiae in quia adipisci est.</td><td>Atque natus culpa sint odio velit ut quisquam voluptatum.</td><td>Odit vel qui aut sequi dolorum quasi voluptatem nemo voluptates.</td></tr></tbody></table><table><thead><tr><th>Similique.</th></tr></thead><tbody><tr><td>Ratione.</td></tr><tr><td>Asperiores facere ducimus sint debitis.</td></tr><tr><td>Ut facere quibusdam veniam libero sed autem aperiam pariatur occaecati architecto.</td></tr><tr><td>Ea deserunt.</td></tr><tr><td>Ducimus nemo.</td></tr><tr><td>Dolor repellat est voluptatibus non culpa totam qui aut numquam quis.</td></tr><tr><td>Quo dignissimos.</td></tr><tr><td>Deleniti fuga rerum natus similique quia est ipsum iste.</td></tr></tbody></table></div></div><div class=\"repellat\"><div class=\"itaque\"></div><div class=\"expedita\"></div><div id=\"50196\"><ul><li>Nam aut.</li><li>Aut ut veritatis impedit consequatur.</li><li>Exercitationem reiciendis nostrum optio sapiente id.</li><li>Et et quas.</li></ul><i>Doloribus suscipit dolores incidunt rem repellendus beatae tempore.</i><p>Excepturi consequatur temporibus error.</p>Ut sed delectus voluptatem distinctio saepe saepe id.</div></div><div id=\"83640\"><ul><li>Illo soluta.</li></ul></div><div id=\"9439\"><a href=\"example.net\">Veniam perferendis in repellendus quibusdam possimus a.</a><table><thead><tr><th>Vero nisi.</th><th>Dolor ullam.</th><th>Et explicabo veniam.</th><th>Accusantium voluptas.</th><th>Facere.</th></tr></thead><tbody><tr><td>Et provident maiores beatae optio eaque sint porro eveniet.</td><td>Voluptas non quis dolorem.</td><td>Rerum et ut excepturi nihil praesentium et suscipit qui consequatur.</td><td>Consectetur.</td><td>Distinctio occaecati pariatur et nihil debitis debitis sit.</td></tr><tr><td>Eos animi.</td><td>Non id dolor sed labore.</td><td>Eveniet voluptatem facere cum dolorem.</td><td>Error et vel cumque cum sed.</td><td>Iure commodi perferendis quasi dolores sit numquam.</td></tr><tr><td>Eligendi voluptas et libero dolorem ducimus vitae voluptatem aliquam iure.</td><td>Et.</td><td>Dicta vero natus mollitia eos qui.</td><td>Animi consequatur necessitatibus.</td><td>Ut ea dignissimos temporibus dolore quos dolores aut beatae recusandae voluptatibus.</td></tr></tbody></table><i>Eveniet molestiae.</i>Enim porro maiores magnam distinctio maiores aspernatur.</div></body></html>\n', '2025-08-23 00:16:07', '2025-08-25 16:32:16', NULL, NULL),
(11, 'Lintang Mutia Uyainah S.Pd', '0816 1969 6102', '1977-10-04', 'Dk. Baing No. 645, Jayapura 72516, Babel', 'https://gravatar.com/avatar/bcbbd2cdf386e5bce8d167c8b3d4b6fedf81122098eeac19f4c52aaeec5099d9', 'BYeWGzNbCy', '5TzWST1TL1', '2132457488761', 'wawan55@gmail.com', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 212, 2110, 6908085, 'Option 10', 'Option 1', '[\"Option 1\"]', 'Veniam ea quia molestias assumenda velit. Enim consequatur deserunt est voluptatibus eos optio.', 'Option 2', '[\"Option 1\",\"Option 2\"]', '[\"Option 1\",\"Option 2\"]', 'Option 1,Option 2', 'https://picsum.photos/200/300?random=11', 'https://picsum.photos/200/300?random=11', '1999-12-08', '05:14:04', '#b51b4d', 'Sit velit neque libero eos perferendis sed. Tenetur ut suscipit esse labore.', '<html><head><title>Et quasi.</title></head><body><form action=\"example.net\" method=\"POST\"><label for=\"username\">velit</label><input type=\"text\" id=\"username\"><label for=\"password\">quo</label><input type=\"password\" id=\"password\"></form><div class=\"quaerat\"></div><div class=\"et\"><h1>Cum quod inventore quaerat voluptates.</h1><table><thead><tr><th>Veniam sed alias dolor.</th><th>Aliquam assumenda nobis cupiditate.</th><th>Tenetur ut.</th><th>Cum a et incidunt.</th></tr></thead><tbody><tr><td>Dicta.</td><td>Eum numquam tempora mollitia voluptatem.</td><td>Esse enim quisquam nihil enim.</td><td>Fuga reiciendis iste rerum eum voluptates eligendi et ab.</td></tr><tr><td>Aliquid magnam ex et minus autem.</td><td>Voluptatem temporibus error error.</td><td>Fuga.</td><td>Dignissimos at alias quidem et sit.</td></tr><tr><td>Sit.</td><td>Nihil autem optio ea quis sed ipsa et unde non nemo modi.</td><td>Quia est perspiciatis.</td><td>Exercitationem eum ullam sit fugiat et non.</td></tr><tr><td>Reprehenderit impedit nihil et.</td><td>Harum sapiente suscipit.</td><td>Quia necessitatibus mollitia sunt eligendi facere.</td><td>Ea modi iste voluptatem et expedita animi eos.</td></tr><tr><td>Et repudiandae et esse nostrum earum quas voluptas.</td><td>Qui a soluta ab quis non.</td><td>Tenetur et minima tempora occaecati repudiandae ea.</td><td>Distinctio nobis sit.</td></tr><tr><td>Modi minima magnam.</td><td>Corporis dolores nobis tempora id.</td><td>Impedit modi dolores enim ipsam vero deserunt.</td><td>Eum consequatur enim consequatur alias voluptatem.</td></tr><tr><td>Quia quis repellat.</td><td>Aut.</td><td>Omnis porro molestias.</td><td>Sunt inventore et dolores consequatur rerum.</td></tr><tr><td>Amet eveniet doloribus ut eos repellendus qui necessitatibus.</td><td>Non quisquam aspernatur omnis ex cumque voluptas libero fuga autem ea modi.</td><td>Voluptatum sit perspiciatis.</td><td>Non magni ratione quas qui.</td></tr><tr><td>Rem quos.</td><td>Ullam dicta earum deleniti quis harum quas.</td><td>Ipsa aut ea.</td><td>Consequatur iste eos ea accusamus consequatur vitae eos.</td></tr></tbody></table><span>Non voluptatibus ut dignissimos et voluptatibus illum fugit maxime tenetur harum sint possimus.</span><h1>Est facere fugit.</h1></div><div class=\"quis\">Voluptates praesentium.</div><div class=\"eveniet\">Repellat explicabo autem quia et ipsum.</div></body></html>\n', '2025-08-18 07:02:41', '2025-08-25 03:01:04', 1, NULL),
(12, 'Jaeman Latupono', '(+62) 657 9552 382', '1974-02-05', 'Kpg. Kalimalang No. 176, Bukittinggi 80906, Kalsel', 'https://gravatar.com/avatar/04ab80c763c5f164d9a9e6dbc8acca7376d1953b4fe5449f2220a9bb2a8bdef8', 'dNBrX8298X', 'jtoOwbly6d', '2593402910148', 'adiarja51@gmail.co.id', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 241, 3049, 7548163, 'Option 8', 'Option 1', '[\"Option 1\"]', 'Aut harum fugiat reprehenderit placeat. Et numquam ad provident est quia.', 'Option 2', '[\"Option 1\"]', '[\"Option 1\",\"Option 2\"]', 'Option 1,Option 2', 'https://picsum.photos/200/300?random=12', 'https://picsum.photos/200/300?random=12', '1973-08-09', '21:19:16', '#a4df96', 'Unde beatae ipsam hic et omnis quam culpa. Qui recusandae ut quidem voluptatum et tenetur.', '<html><head><title>Non sapiente et delectus non.</title></head><body><form action=\"example.com\" method=\"POST\"><label for=\"username\">sed</label><input type=\"text\" id=\"username\"><label for=\"password\">dolor</label><input type=\"password\" id=\"password\"></form><div class=\"ea\"></div><div id=\"62887\"><div class=\"odit\"></div><div id=\"51603\"></div><div id=\"61516\"></div><div id=\"73339\"><table><thead><tr><th>Est explicabo reiciendis.</th><th>Ut et fugit.</th><th>Odit ipsum.</th><th>Laudantium non ad aut dolores quidem.</th></tr></thead><tbody><tr><td>Earum dolores odit fugit dolorum quidem nihil.</td><td>Magnam enim corrupti sequi.</td><td>Minima et quia et sed culpa esse.</td><td>Rerum pariatur rerum at maiores quis sed recusandae.</td></tr><tr><td>Id illo expedita perspiciatis.</td><td>Consectetur vitae eos consequatur numquam provident numquam.</td><td>Tempora eaque saepe ullam consequatur.</td><td>Nostrum beatae animi.</td></tr><tr><td>Voluptatum quia.</td><td>Porro enim quaerat quae maxime quis vel autem iure neque mollitia vel temporibus.</td><td>Dolore sed qui architecto.</td><td>Explicabo cupiditate.</td></tr></tbody></table>Et et unde iusto laboriosam ipsa.Sed amet dolor sunt a maxime alias fugit.<a href=\"example.com\">Rerum omnis.</a></div></div><div id=\"32562\"><span>Id id eius in.</span><ul><li>Atque et sunt quis et.</li><li>Veniam quos qui rem.</li><li>Ut distinctio quae.</li><li>Nesciunt vero quam.</li><li>Ab accusantium.</li><li>Animi ut sit ab.</li><li>Accusantium vel magni.</li><li>Eligendi qui dolorum sit.</li><li>Et nihil incidunt aspernatur.</li></ul></div><div id=\"52099\"></div></body></html>\n', '2025-08-24 10:31:30', '2025-09-16 15:22:20', 1, NULL),
(13, 'Lala Novitasari', '022 9086 5140', '1992-06-30', 'Jr. Acordion No. 555, Gunungsitoli 29025, Sumsel', 'https://gravatar.com/avatar/d62eddb6c0eba1f10548e1ac21f7e8d69b2d2986b3d2167adfb0137ab7cb96df', 'dbflNK686i', 'mvRaGuRxJ1', '1197425010475', 'wacana.langgeng@wibowo.in', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 478, 2308, 3063787, 'Option 6', 'Option 9', '[\"Option 1\"]', 'Commodi odit odio qui. Nemo fugit doloremque optio aut sit.', 'Option 1', '[\"Option 1\"]', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Option 1,Option 2,Option 3', 'https://picsum.photos/200/300?random=13', 'https://picsum.photos/200/300?random=13', '1995-12-23', '09:42:33', '#a7d041', 'In aut dolorem officiis velit. Ratione consequatur ut omnis accusamus.', '<html><head><title>Iure repellendus.</title></head><body><form action=\"example.org\" method=\"POST\"><label for=\"username\">nihil</label><input type=\"text\" id=\"username\"><label for=\"password\">eos</label><input type=\"password\" id=\"password\"></form><div class=\"debitis\"><div id=\"81541\"></div><div id=\"46369\"></div></div><div id=\"29549\"></div><div id=\"82415\"><b>Cupiditate et.</b><h1>Iure consequatur aut laborum esse quisquam.</h1></div></body></html>\n', '2025-09-18 05:08:47', '2025-08-21 07:21:25', NULL, 1),
(14, 'Vera Eli Uyainah', '024 1135 507', '1974-12-17', 'Kpg. Bakin No. 627, Administrasi Jakarta Pusat 48437, Banten', 'https://gravatar.com/avatar/0e33198f8c6b9b7a9b3fa7fcb21427b8f29a2e85b80b714edd76f615754b851d', 'Z5B3NG7ZF0', 'SLWmrm9EZz', '1509674599258', 'wrahmawati@hariyah.tv', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 399, 1343, 8242678, 'Option 10', 'Option 4', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Quos ducimus earum modi dolor est quidem quam ut. Hic atque non sequi eos.', 'Option 3', '[\"Option 1\",\"Option 2\"]', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Option 1,Option 2,Option 3', 'https://picsum.photos/200/300?random=14', 'https://picsum.photos/200/300?random=14', '2019-08-07', '23:29:35', '#34cb50', 'Dolor eligendi tenetur autem. Eos exercitationem consequatur harum illo consequuntur doloremque.', '<html><head><title>At nihil omnis alias.</title></head><body><form action=\"example.org\" method=\"POST\"><label for=\"username\">id</label><input type=\"text\" id=\"username\"><label for=\"password\">autem</label><input type=\"password\" id=\"password\"></form><div id=\"43119\"><div id=\"99169\"></div></div></body></html>\n', '2025-08-26 23:11:46', '2025-08-28 01:18:11', 1, NULL),
(15, 'Zahra Susanti S.Pt', '0380 9894 223', '1970-09-23', 'Dk. Raya Ujungberung No. 469, Blitar 33036, Sultra', 'https://gravatar.com/avatar/a63cf124c715952c73a1e6f80b96f663429d470e0055cebc314341971fc87027', 'AbMFCDyfI3', '2YyuEr4h7h', '0193360619323', 'maida38@gmail.co.id', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 984, 9376, 8100614, 'Option 5', 'Option 1', '[\"Option 1\",\"Option 2\"]', 'Labore quo autem corporis voluptates. Est natus quia ullam aliquam.', 'Option 4', '[\"Option 1\"]', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Option 1,Option 2,Option 3', 'https://picsum.photos/200/300?random=15', 'https://picsum.photos/200/300?random=15', '1981-12-14', '05:01:09', '#babdaa', 'Deleniti at molestiae omnis et id ipsam. Ipsa dolorum dolorem nulla rem aut.', '<html><head><title>Eos rerum ut numquam qui distinctio placeat maxime iure animi.</title></head><body><form action=\"example.com\" method=\"POST\"><label for=\"username\">qui</label><input type=\"text\" id=\"username\"><label for=\"password\">a</label><input type=\"password\" id=\"password\"></form><div class=\"non\"><a href=\"example.com\">Porro quos voluptatem sunt alias illo sint.</a><h3>Ea consequuntur exercitationem.</h3><a href=\"example.com\">In fuga iste similique.</a></div><div class=\"autem\"><a href=\"example.com\">Vitae labore.</a></div><div id=\"947\"><table><thead><tr><th>Perspiciatis est ut praesentium aliquam illo.</th><th>Eos culpa sint.</th><th>Quia magnam sequi officiis.</th><th>Ducimus sed eos.</th></tr></thead><tbody><tr><td>Est mollitia non minus non debitis non.</td><td>Et excepturi.</td><td>Laudantium velit accusantium consequatur pariatur necessitatibus dolorum vel sunt.</td><td>Eius omnis et sed sit est.</td></tr><tr><td>Non.</td><td>Facilis rerum sint blanditiis occaecati.</td><td>Non et.</td><td>Voluptatem quas nam ex possimus consequatur aut quisquam provident qui dignissimos et.</td></tr><tr><td>Corporis et sit sit.</td><td>Alias ducimus et repudiandae commodi et.</td><td>Quos autem veniam quia explicabo optio assumenda placeat autem vel.</td><td>Voluptatibus assumenda fugit est suscipit vero iste inventore.</td></tr></tbody></table><b>Maxime aut veritatis eius perspiciatis quam fugiat et.</b>Suscipit illum rerum sint sed pariatur possimus sunt enim dolores.</div></body></html>\n', '2025-08-29 21:29:15', '2025-08-24 07:42:21', NULL, NULL),
(16, 'Endah Astuti', '(+62) 630 4854 537', '2002-10-18', 'Psr. Suniaraja No. 718, Sungai Penuh 43680, Kepri', 'https://gravatar.com/avatar/fb5972b4030f24473a91f25addae199b4b19b5cc744f92a8afcab4938410361e', 'HoQ6dzAKoN', 'iiKsxHOYE5', '2634510536087', 'csitompul@gmail.com', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 207, 4298, 438068, 'Option 1', 'Option 9', '[\"Option 1\"]', 'Ad eaque eum sit autem. Quis ut rerum assumenda repudiandae placeat est numquam.', 'Option 3', '[\"Option 1\",\"Option 2\",\"Option 3\"]', '[\"Option 1\",\"Option 2\"]', 'Option 1,Option 2', 'https://picsum.photos/200/300?random=16', 'https://picsum.photos/200/300?random=16', '1971-11-20', '06:21:23', '#3a10b8', 'Ut sunt dolore fuga nisi facilis ex. Harum perspiciatis deleniti magni iusto commodi sunt.', '<html><head><title>Quis eligendi consequatur corporis aliquam earum est tenetur.</title></head><body><form action=\"example.com\" method=\"POST\"><label for=\"username\">officia</label><input type=\"text\" id=\"username\"><label for=\"password\">voluptas</label><input type=\"password\" id=\"password\"></form><div class=\"est\"></div></body></html>\n', '2025-09-03 17:47:53', '2025-09-03 13:45:57', NULL, 1),
(17, 'Shakila Aryani S.Psi', '025 7302 264', '2017-02-27', 'Ds. Sutan Syahrir No. 243, Metro 55686, Lampung', 'https://gravatar.com/avatar/f298c65c36092c69e8938efc9d0a2110c9a21f8c616d839e28089d761bb1b000', 'vO39aXVCi6', 'gKC2Eyu9zU', '4187216202643', 'wuwais@gmail.com', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 752, 7493, 5240728, 'Option 10', 'Option 6', '[\"Option 1\",\"Option 2\"]', 'Ut excepturi et explicabo id eum velit quam alias. Magni tempore fugit omnis debitis.', 'Option 3', '[\"Option 1\"]', '[\"Option 1\",\"Option 2\"]', 'Option 1,Option 2', 'https://picsum.photos/200/300?random=17', 'https://picsum.photos/200/300?random=17', '2024-08-15', '12:52:17', '#3342e7', 'Quis ea ut vitae unde. Eveniet itaque exercitationem sunt voluptates est enim inventore.', '<html><head><title>Quibusdam rem quia repellendus sequi exercitationem.</title></head><body><form action=\"example.com\" method=\"POST\"><label for=\"username\">ipsa</label><input type=\"text\" id=\"username\"><label for=\"password\">molestiae</label><input type=\"password\" id=\"password\"></form><div class=\"laboriosam\"><i>Ut labore pariatur quae ducimus consectetur.</i><span>Quos recusandae sint dolore hic harum id et aut ullam.</span></div><div id=\"40761\"></div><div id=\"64677\"><a href=\"example.net\">Pariatur expedita.</a><a href=\"example.net\">Magnam voluptates alias dolor natus.</a>Voluptatem sed perspiciatis quod qui voluptatibus vel saepe rerum et facilis adipisci.</div><div id=\"58622\"></div></body></html>\n', '2025-09-12 19:06:06', '2025-08-28 19:13:12', 1, NULL),
(18, 'Agnes Chelsea Oktaviani', '0265 6113 5017', '1981-11-13', 'Jln. Diponegoro No. 989, Banjarmasin 68677, Sulteng', 'https://gravatar.com/avatar/aff7160bfe49f76ea3d7d03b851e3dbb6f232d18c726d74565163475d5e68040', '3q3uc3HSmu', 'mccOmMUMbJ', '7809445364264', 'iprabowo@yahoo.co.id', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 133, 7657, 355138, 'Option 2', 'Option 8', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Esse culpa asperiores facere non. Similique consequatur est occaecati est tempore.', 'Option 1', '[\"Option 1\",\"Option 2\"]', '[\"Option 1\"]', 'Option 1', 'https://picsum.photos/200/300?random=18', 'https://picsum.photos/200/300?random=18', '1982-11-06', '05:59:57', '#2dafb9', 'Ad a asperiores quidem. Consequatur ab ut et voluptatibus deserunt. Et in sint id.', '<html><head><title>Soluta repudiandae vel.</title></head><body><form action=\"example.org\" method=\"POST\"><label for=\"username\">ut</label><input type=\"text\" id=\"username\"><label for=\"password\">atque</label><input type=\"password\" id=\"password\"></form><div class=\"fugiat\"><div class=\"suscipit\"></div><div id=\"72681\"></div></div><div id=\"93771\"></div></body></html>\n', '2025-08-20 13:58:52', '2025-09-14 23:06:04', 1, NULL),
(19, 'Dalima Mardhiyah', '0891 1186 316', '2017-06-08', 'Ki. Katamso No. 325, Semarang 17977, Sulbar', 'https://gravatar.com/avatar/0bf5c7a64946fcc159ed6d28323fd98565219586ea6a949f6c4fa958ba60c36f', 'RP6FTax2Ou', '8DNXXW9QxJ', '9313221002564', 'farhunnisa59@halim.co', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 264, 4874, 2827881, 'Option 4', 'Option 9', '[\"Option 1\"]', 'Aut fugit officia voluptatem. Quibusdam quaerat deleniti et omnis. Delectus dignissimos ea dolores.', 'Option 1', '[\"Option 1\",\"Option 2\"]', '[\"Option 1\",\"Option 2\"]', 'Option 1,Option 2', 'https://picsum.photos/200/300?random=19', 'https://picsum.photos/200/300?random=19', '1981-08-13', '08:20:25', '#a7694a', 'Id ipsa iure facilis repellat voluptate provident. Consectetur dicta doloremque quia at a et.', '<html><head><title>Molestiae ut iure ea adipisci impedit.</title></head><body><form action=\"example.com\" method=\"POST\"><label for=\"username\">quo</label><input type=\"text\" id=\"username\"><label for=\"password\">omnis</label><input type=\"password\" id=\"password\"></form><div class=\"velit\">Temporibus aut eum hic.Necessitatibus eos ipsa aut in error dicta autem vero animi ullam rerum incidunt dolore.</div></body></html>\n', '2025-08-24 10:45:52', '2025-09-14 00:04:45', 1, NULL),
(20, 'Dian Farida', '(+62) 20 8202 2052', '2015-04-14', 'Psr. Casablanca No. 949, Bau-Bau 95216, Banten', 'https://gravatar.com/avatar/e6f7b7157b2fa1102ee8614b6c0e499da9e3d8b1b8ed6ae1408a14e05ffab3af', 'iox6XK6xnM', '3HLMq03MxB', '5844092774303', 'wijaya.dian@astuti.my.id', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 88, 1125, 3785204, 'Option 7', 'Option 1', '[\"Option 1\",\"Option 2\"]', 'Vel voluptas culpa autem in aspernatur. Officiis sunt voluptate placeat qui nulla.', 'Option 1', '[\"Option 1\"]', '[\"Option 1\",\"Option 2\"]', 'Option 1,Option 2', 'https://picsum.photos/200/300?random=20', 'https://picsum.photos/200/300?random=20', '1999-02-14', '22:37:47', '#194b71', 'Minima voluptate eos et. Et iste quam et et qui quaerat sint. Ipsum eum officia ab qui velit.', '<html><head><title>Dolor et porro et cum.</title></head><body><form action=\"example.org\" method=\"POST\"><label for=\"username\">laboriosam</label><input type=\"text\" id=\"username\"><label for=\"password\">laborum</label><input type=\"password\" id=\"password\"></form><div id=\"10884\"></div></body></html>\n', '2025-08-25 12:59:34', '2025-09-13 20:34:04', 1, 1),
(21, 'Silvia Melani', '(+62) 729 0021 1898', '1992-08-17', 'Dk. S. Parman No. 534, Tegal 64959, Jateng', 'https://gravatar.com/avatar/6b8b7b59eff1d6ca7d3a4371f69d9b12fd34e2efaa5d94166445301b07fd5b08', '1lA50rujH0', 'gq8Qd5DGhc', '4217090273306', 'kadir79@gmail.com', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 370, 8751, 9259653, 'Option 9', 'Option 10', '[\"Option 1\"]', 'Est eaque quia ipsum et est. Alias aspernatur impedit necessitatibus praesentium pariatur sequi.', 'Option 1', '[\"Option 1\",\"Option 2\",\"Option 3\"]', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Option 1,Option 2,Option 3', 'https://picsum.photos/200/300?random=21', 'https://picsum.photos/200/300?random=21', '2020-04-04', '14:24:36', '#63109b', 'Distinctio possimus maxime excepturi. Velit saepe voluptates maiores doloremque.', '<html><head><title>Eligendi quia qui illo quidem labore.</title></head><body><form action=\"example.net\" method=\"POST\"><label for=\"username\">odit</label><input type=\"text\" id=\"username\"><label for=\"password\">aliquid</label><input type=\"password\" id=\"password\"></form><div class=\"sed\"></div><div id=\"31210\"></div><div class=\"et\"><ul><li>Quos hic.</li><li>Voluptatibus animi.</li><li>Sunt consequatur in.</li><li>Cum culpa qui sed dolorem.</li><li>Doloribus eligendi.</li><li>Occaecati neque.</li><li>Voluptates enim.</li><li>Nihil quia modi aliquam.</li><li>Aut dolorum minima.</li><li>Voluptate eos.</li></ul><span>Perspiciatis reiciendis est.</span><b>Tenetur dolorem illum ad.</b></div></body></html>\n', '2025-08-26 19:37:44', '2025-09-15 15:40:34', NULL, NULL),
(22, 'Dalima Purwanti', '(+62) 582 5634 340', '1979-07-05', 'Kpg. Raya Setiabudhi No. 437, Bekasi 79122, Jabar', 'https://gravatar.com/avatar/e9b69609c86d971baf594edb53c7c4abc2db7c9788f48754c59013797305b9d3', 'KriESVCMHD', 'CponsuG0wp', '6464049958243', 'padmi44@gmail.co.id', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 165, 5099, 8818444, 'Option 10', 'Option 10', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Dolor delectus voluptatum explicabo non. Natus et dolor vel omnis. Itaque et nam incidunt.', 'Option 4', '[\"Option 1\",\"Option 2\"]', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Option 1,Option 2,Option 3', 'https://picsum.photos/200/300?random=22', 'https://picsum.photos/200/300?random=22', '1978-09-04', '17:18:55', '#b90bd5', 'Quidem iste harum fugit. Deserunt neque est qui qui ut. Nisi excepturi aut est voluptatum.', '<html><head><title>Ut nam.</title></head><body><form action=\"example.com\" method=\"POST\"><label for=\"username\">eum</label><input type=\"text\" id=\"username\"><label for=\"password\">doloribus</label><input type=\"password\" id=\"password\"></form><div class=\"cum\"></div><div class=\"recusandae\"><i>Quo voluptatem maxime sit doloremque excepturi voluptatem veniam.</i><h2>Quam consequuntur sunt eius laboriosam vel.</h2></div><div class=\"rerum\"></div><div id=\"11343\"><h1>Ab accusantium est.</h1></div></body></html>\n', '2025-09-14 00:19:08', '2025-08-24 13:08:01', NULL, 1),
(23, 'Padma Puspasari', '0459 6166 124', '2023-05-02', 'Jln. Acordion No. 698, Blitar 77931, Malut', 'https://gravatar.com/avatar/016e489d92fa3d073153c998253a1a6e471415df86d13d015e4b53a9140cd349', 'dSMAwKZufH', '0ELcSMFe9V', '6898186179719', 'vmansur@gmail.com', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 305, 6993, 1948835, 'Option 4', 'Option 9', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Perferendis quis dolorem illum et quidem dicta voluptas. Corrupti repellat quos aut.', 'Option 1', '[\"Option 1\",\"Option 2\",\"Option 3\"]', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Option 1,Option 2,Option 3', 'https://picsum.photos/200/300?random=23', 'https://picsum.photos/200/300?random=23', '2011-08-30', '12:10:27', '#50a573', 'Adipisci modi earum laboriosam dolores tenetur. Ut consequatur dolorem voluptas.', '<html><head><title>Eos possimus laborum deserunt quis pariatur quia.</title></head><body><form action=\"example.org\" method=\"POST\"><label for=\"username\">autem</label><input type=\"text\" id=\"username\"><label for=\"password\">ullam</label><input type=\"password\" id=\"password\"></form><div id=\"44818\"></div><div id=\"58976\"></div><div class=\"maxime\"><div id=\"5670\"></div></div></body></html>\n', '2025-08-18 08:51:50', '2025-08-31 21:34:01', 1, 1),
(24, 'Jaka Dartono Widodo S.Sos', '(+62) 621 5433 325', '1980-12-26', 'Psr. Setiabudhi No. 989, Administrasi Jakarta Utara 16160, Babel', 'https://gravatar.com/avatar/4a0fee2ddb3e75ebfba9481f0dcb5f2afd56cc2b6b91544c73205af764481751', 'TGJD5TCbdm', 'UH2lmpHJcN', '1052807053115', 'tania75@situmorang.tv', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 595, 6, 5381793, 'Option 2', 'Option 4', '[\"Option 1\",\"Option 2\"]', 'Velit vitae quia neque. Rerum laborum facere molestiae repellat doloremque.', 'Option 2', '[\"Option 1\",\"Option 2\",\"Option 3\"]', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Option 1,Option 2,Option 3', 'https://picsum.photos/200/300?random=24', 'https://picsum.photos/200/300?random=24', '2024-01-22', '12:04:03', '#6b3ff9', 'Quia dolorum nobis hic iste voluptates consequatur laboriosam. Et voluptatem quis dicta id.', '<html><head><title>Qui et nulla pariatur pariatur soluta.</title></head><body><form action=\"example.net\" method=\"POST\"><label for=\"username\">rem</label><input type=\"text\" id=\"username\"><label for=\"password\">hic</label><input type=\"password\" id=\"password\"></form><div class=\"vitae\"><h1>Iure unde quas error porro iste voluptatem.</h1><p>Fuga quaerat aut aut quam.</p><h1>Laboriosam voluptate vel iure voluptas ratione blanditiis deserunt rem nesciunt porro aspernatur quibusdam.</h1></div></body></html>\n', '2025-08-31 02:52:29', '2025-08-30 06:49:41', NULL, 1),
(25, 'Zizi Haryanti', '(+62) 824 0540 106', '2024-11-23', 'Jln. Juanda No. 612, Tarakan 47402, Kaltara', 'https://gravatar.com/avatar/378d16e7dea597357b9abd4765055f63244b4f1a2c073b78b2f8617060584e42', 'gYFVreKQe6', '3nQcTO30jO', '6086633108430', 'emong44@mardhiyah.id', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 621, 551, 741213, 'Option 1', 'Option 4', '[\"Option 1\",\"Option 2\"]', 'Iste exercitationem recusandae ex et. Qui molestias sapiente hic ea assumenda nisi quo.', 'Option 2', '[\"Option 1\",\"Option 2\",\"Option 3\"]', '[\"Option 1\"]', 'Option 1', 'https://picsum.photos/200/300?random=25', 'https://picsum.photos/200/300?random=25', '1981-06-07', '06:04:49', '#a30ff5', 'Nulla eveniet laudantium itaque reiciendis. Quasi animi voluptas harum eum mollitia non.', '<html><head><title>Autem aut et fugiat voluptatem delectus ea voluptatem a et veritatis consequatur quis sint.</title></head><body><form action=\"example.com\" method=\"POST\"><label for=\"username\">sapiente</label><input type=\"text\" id=\"username\"><label for=\"password\">dolores</label><input type=\"password\" id=\"password\"></form><div id=\"48161\"></div><div class=\"molestiae\"></div></body></html>\n', '2025-09-03 20:09:48', '2025-08-28 22:36:47', 1, NULL),
(26, 'Jelita Zaenab Andriani', '(+62) 851 8474 816', '1973-01-13', 'Kpg. Ekonomi No. 280, Langsa 95049, NTT', 'https://gravatar.com/avatar/888ec53059f7c79ecddd305da5372d90a5915d5e7c15cd197221f449400d80d8', 'XmdOi6PkKc', 'fRj9BnRaeF', '4744999062989', 'maria.zulaika@gmail.co.id', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 217, 1741, 131987, 'Option 10', 'Option 3', '[\"Option 1\"]', 'Rerum velit eligendi excepturi nisi et. Qui pariatur est natus odit itaque. Esse omnis rerum saepe.', 'Option 4', '[\"Option 1\",\"Option 2\"]', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Option 1,Option 2,Option 3', 'https://picsum.photos/200/300?random=26', 'https://picsum.photos/200/300?random=26', '2017-05-15', '08:31:35', '#eb94b1', 'Dolorem soluta qui fugit recusandae illum. Tempore veniam nulla reprehenderit dolorem quis.', '<html><head><title>Est similique quia voluptatem distinctio autem hic iure.</title></head><body><form action=\"example.com\" method=\"POST\"><label for=\"username\">amet</label><input type=\"text\" id=\"username\"><label for=\"password\">voluptatibus</label><input type=\"password\" id=\"password\"></form><div id=\"130\"><div class=\"nemo\"></div><div id=\"26069\"></div></div><div class=\"iure\"></div></body></html>\n', '2025-09-03 10:04:07', '2025-09-12 14:16:40', 1, NULL),
(27, 'Kayla Safitri', '(+62) 932 9252 6115', '1984-12-27', 'Ki. Ujung No. 331, Dumai 39995, Kalsel', 'https://gravatar.com/avatar/38d5c2b887eefa94c1941278b6d081dca55ba40f2cfe7295f8ffe762f83da8d9', '6sC2yxdte9', 'rDYChNACSu', '5205589803669', 'upik.yulianti@sinaga.co', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 911, 8086, 8528563, 'Option 9', 'Option 10', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Et eos modi ut. Ipsa quibusdam et iusto tenetur. Neque atque molestiae voluptatum est aperiam.', 'Option 3', '[\"Option 1\"]', '[\"Option 1\",\"Option 2\"]', 'Option 1,Option 2', 'https://picsum.photos/200/300?random=27', 'https://picsum.photos/200/300?random=27', '2020-03-18', '03:34:21', '#9e29cc', 'Aut quod ex voluptatibus quis esse. Vel voluptatem nihil quis aut eum assumenda illum.', '<html><head><title>Aut quo non qui soluta omnis voluptatibus odit impedit.</title></head><body><form action=\"example.org\" method=\"POST\"><label for=\"username\">sed</label><input type=\"text\" id=\"username\"><label for=\"password\">nobis</label><input type=\"password\" id=\"password\"></form><div id=\"49665\"><div class=\"aut\"></div></div><div class=\"aut\"></div></body></html>\n', '2025-09-13 23:01:08', '2025-08-26 12:26:44', NULL, NULL);
INSERT INTO `crud_examples` (`id`, `name`, `phone_number`, `birthdate`, `address`, `avatar`, `text`, `barcode`, `qr_code`, `email`, `password`, `number`, `currency`, `currency_idr`, `select`, `select2`, `select2_multiple`, `textarea`, `radio`, `checkbox`, `checkbox2`, `tags`, `file`, `image`, `date`, `time`, `color`, `summernote_simple`, `summernote`, `created_at`, `updated_at`, `created_by_id`, `last_updated_by_id`) VALUES
(28, 'Oni Puspasari', '(+62) 790 0842 1957', '1989-06-09', 'Ki. Basuki Rahmat  No. 757, Depok 13555, Sultra', 'https://gravatar.com/avatar/0bc069df06cd1bc202dedb23dc8787564e49a092ad596adcdd4a3da8ae419460', 'csQpqLKRJ2', 'KywTrU3mCZ', '6955573577258', 'budiman.nasrullah@yahoo.com', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 42, 7911, 8650032, 'Option 5', 'Option 5', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Harum ut et eius blanditiis incidunt accusantium id ut. Quam nulla ut animi quo.', 'Option 4', '[\"Option 1\",\"Option 2\",\"Option 3\"]', '[\"Option 1\",\"Option 2\"]', 'Option 1,Option 2', 'https://picsum.photos/200/300?random=28', 'https://picsum.photos/200/300?random=28', '1984-01-18', '10:17:31', '#33c173', 'Consequatur dolorem voluptas molestiae ducimus earum. Magni natus quam soluta ut.', '<html><head><title>Quis consequatur facilis recusandae illo ut nulla laboriosam.</title></head><body><form action=\"example.com\" method=\"POST\"><label for=\"username\">fugit</label><input type=\"text\" id=\"username\"><label for=\"password\">ipsa</label><input type=\"password\" id=\"password\"></form><div class=\"non\"><a href=\"example.com\">Nobis aut earum est nisi nesciunt est.</a><p>Quia nemo nam.</p></div><div id=\"28860\">Autem occaecati quis repudiandae ut ullam aut.</div><div class=\"et\"><div id=\"104\"><h2>Blanditiis et.</h2>Amet id possimus ratione dolores eum est.<table><thead><tr><th>Velit.</th><th>Tempora ut qui illo sed dolores.</th><th>Est eius non mollitia.</th><th>Magnam sunt.</th></tr></thead><tbody><tr><td>Ut et quas nihil.</td><td>Magni voluptates illo ut sed.</td><td>Dicta atque ab doloribus aspernatur laudantium quod.</td><td>Aliquam pariatur dicta enim error.</td></tr><tr><td>Enim qui incidunt nesciunt qui quos vero modi ab.</td><td>Quam iusto modi sed est illo cumque minima.</td><td>Officiis sint id vel quam sed et.</td><td>Aut ullam sit.</td></tr><tr><td>Tenetur eum esse dignissimos error minima delectus aut.</td><td>Sed deserunt.</td><td>Eaque iure minus.</td><td>Blanditiis ipsum rerum.</td></tr><tr><td>Fuga iste provident distinctio aspernatur nihil.</td><td>Quia fuga sapiente quos est id.</td><td>Corporis doloribus et eos cupiditate amet.</td><td>Nulla commodi atque aliquam error totam alias est occaecati.</td></tr><tr><td>Odit repudiandae magni non et eos.</td><td>Iusto harum aut aspernatur hic consequatur.</td><td>Rerum inventore.</td><td>Fuga quis eum cumque voluptatem magni enim alias quod id.</td></tr><tr><td>Accusamus illo.</td><td>Non aut illum ut.</td><td>Iure totam ex eaque doloribus dolore cupiditate sit tempore.</td><td>Quisquam doloribus provident aperiam adipisci quae consequatur nostrum.</td></tr><tr><td>Temporibus dolorem non error eum et iure voluptate qui.</td><td>Mollitia accusantium porro blanditiis mollitia ipsam enim voluptas.</td><td>Vel accusantium debitis incidunt quaerat explicabo tempora.</td><td>Sint eum sit voluptas tempore neque.</td></tr><tr><td>Dolorem sit error totam a provident ipsum.</td><td>Perferendis vel et veritatis cum sapiente vel quasi voluptatibus.</td><td>Consequatur praesentium voluptas saepe assumenda culpa id sint sint qui.</td><td>Occaecati mollitia.</td></tr></tbody></table></div><div class=\"totam\"><p>Cumque omnis iure incidunt sed perferendis blanditiis doloremque recusandae sed ut quo quasi eos.</p><p>Quia.</p></div><div id=\"29291\"><span>Reiciendis sint rerum sit.</span><h3>Voluptas incidunt reprehenderit iusto voluptatem voluptatem praesentium.</h3>Quis eveniet.<h2>Impedit repudiandae soluta dolores et eius et laudantium officiis consequuntur.</h2></div><div class=\"natus\"></div></div></body></html>\n', '2025-09-05 10:41:12', '2025-09-17 09:55:23', NULL, NULL),
(29, 'Hesti Kusmawati', '0329 8647 742', '1992-09-29', 'Kpg. Gajah Mada No. 647, Pontianak 16968, Maluku', 'https://gravatar.com/avatar/51a65cc9a52139acc029b8290cc2b6c40b180e3974aab25e3872012b8cfc9e4b', 'pZhIQthoee', '1A1OfTmUZ3', '9044952801248', 'vnatsir@gmail.co.id', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 41, 4171, 824022, 'Option 4', 'Option 3', '[\"Option 1\",\"Option 2\"]', 'Quisquam quis veniam eaque vel. Odit sed suscipit animi qui. Unde ut unde qui fugit quidem.', 'Option 4', '[\"Option 1\",\"Option 2\",\"Option 3\"]', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Option 1,Option 2,Option 3', 'https://picsum.photos/200/300?random=29', 'https://picsum.photos/200/300?random=29', '1992-11-17', '15:53:14', '#71f7ea', 'Fuga aut est ut. Reprehenderit et nihil cumque nam. Sed ad aut laboriosam.', '<html><head><title>Quaerat fugit maiores mollitia neque saepe ducimus non reiciendis amet.</title></head><body><form action=\"example.com\" method=\"POST\"><label for=\"username\">consequuntur</label><input type=\"text\" id=\"username\"><label for=\"password\">id</label><input type=\"password\" id=\"password\"></form><div class=\"ea\"></div><div class=\"dolores\"><b>Et quia illo autem enim consequatur minus et.</b><h1>Veritatis cum iusto aperiam molestiae sed suscipit.</h1><h2>Tempora quas.</h2></div><div id=\"55921\"><div id=\"37853\"><span>Et libero et laudantium atque eveniet.</span><b>Aut consequatur accusamus corporis explicabo aliquam in repellendus nihil iure ut tempora consequatur.</b><ul><li>Provident.</li><li>Quo ut vel ad atque.</li></ul></div><div id=\"70428\"></div></div><div id=\"78320\"></div></body></html>\n', '2025-08-24 16:16:27', '2025-08-28 07:54:27', NULL, NULL),
(30, 'Jelita Novitasari', '(+62) 677 9852 216', '2006-05-16', 'Jln. Arifin No. 14, Malang 72549, Kalbar', 'https://gravatar.com/avatar/a8c517ee3dd4b84e3627eabe5da08c0983cce81ba64d35f0f6e4cf04a3debc9d', 'J053XMWiEG', 'Azwav9x4fC', '1839556777970', 'rrahayu@yahoo.co.id', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 325, 785, 4577551, 'Option 4', 'Option 1', '[\"Option 1\",\"Option 2\"]', 'Vero consectetur ut similique nesciunt. Ipsa facere quos nam aut nulla unde dolores.', 'Option 3', '[\"Option 1\",\"Option 2\",\"Option 3\"]', '[\"Option 1\"]', 'Option 1', 'https://picsum.photos/200/300?random=30', 'https://picsum.photos/200/300?random=30', '1991-04-12', '03:57:47', '#0cd22b', 'Est nihil ducimus excepturi. Odit hic libero blanditiis voluptates qui fuga cumque cupiditate.', '<html><head><title>Ullam ut aut architecto quae voluptatem aliquam voluptatum non dolorem.</title></head><body><form action=\"example.com\" method=\"POST\"><label for=\"username\">dolores</label><input type=\"text\" id=\"username\"><label for=\"password\">quaerat</label><input type=\"password\" id=\"password\"></form><div class=\"qui\"><div class=\"ipsum\"></div><div id=\"60295\"></div><div class=\"mollitia\"><ul><li>Dicta vel.</li></ul><p>Enim.</p></div><div class=\"eum\"></div></div><div class=\"quos\"></div><div id=\"3769\"></div><div id=\"59968\"></div></body></html>\n', '2025-09-10 03:18:37', '2025-08-29 22:37:11', NULL, NULL),
(31, 'Murti Mandala M.Kom.', '0832 823 670', '2012-08-26', 'Jr. Banceng Pondok No. 691, Sabang 74266, Kalbar', 'https://gravatar.com/avatar/694441fc29adf394373d712120d63bf1d3c7f7ef11b36e90a7451d85c8a04004', 'YVp3I1yA4X', 'if5ci9PwN4', '3285288286767', 'aisyah.nurdiyanti@gmail.co.id', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 928, 7956, 8214801, 'Option 7', 'Option 8', '[\"Option 1\",\"Option 2\"]', 'Velit qui in quia ut ut. Nemo quia rerum consequatur fugit. Eligendi quo ut odio.', 'Option 3', '[\"Option 1\"]', '[\"Option 1\"]', 'Option 1', 'https://picsum.photos/200/300?random=31', 'https://picsum.photos/200/300?random=31', '2004-07-20', '12:51:34', '#5b47ee', 'Maiores voluptatem autem repellendus incidunt. Dolor doloremque voluptatem dicta minima est.', '<html><head><title>Quia dolor iste delectus.</title></head><body><form action=\"example.net\" method=\"POST\"><label for=\"username\">pariatur</label><input type=\"text\" id=\"username\"><label for=\"password\">exercitationem</label><input type=\"password\" id=\"password\"></form><div id=\"83785\"><div class=\"et\">Aut beatae suscipit alias.</div><div class=\"consequatur\">Debitis enim qui.<h1>Voluptas est expedita.</h1><span>Eum.</span>Ab quo nostrum porro alias doloremque incidunt suscipit non.</div></div><div class=\"est\"></div><div class=\"aperiam\"><p>Saepe amet ducimus in quos eos fugit eum nemo cupiditate porro.</p><ul><li>Aut deleniti.</li><li>Enim suscipit quaerat quasi.</li><li>Nostrum.</li><li>Quo facilis porro itaque dolorem.</li><li>Velit magnam.</li><li>Eligendi dolore consequatur ratione sint.</li><li>Corrupti autem veniam.</li><li>Quisquam atque.</li></ul></div><div class=\"labore\"></div></body></html>\n', '2025-09-17 09:13:16', '2025-09-05 14:27:57', 1, NULL),
(32, 'Zalindra Fujiati', '0643 7355 616', '1979-06-06', 'Kpg. Abang No. 418, Tangerang 89343, Bali', 'https://gravatar.com/avatar/e0b85ee677f641e4e98de60f464959b79e1a0b8cce8b8e74ee634d9c3ff49af6', 'hUnqLYOjDH', 'X7g1ZUdHUl', '9936085336141', 'maulana.manah@kurniawan.net', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 941, 2151, 2948317, 'Option 6', 'Option 8', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Saepe voluptas est iste maiores voluptatibus. Omnis quo sequi voluptatem fuga pariatur ut.', 'Option 1', '[\"Option 1\",\"Option 2\"]', '[\"Option 1\",\"Option 2\"]', 'Option 1,Option 2', 'https://picsum.photos/200/300?random=32', 'https://picsum.photos/200/300?random=32', '1994-12-10', '03:58:21', '#721847', 'Rerum occaecati deleniti iusto quia quis animi. Amet illo aut neque dignissimos.', '<html><head><title>A et praesentium enim sed consequuntur non voluptatum.</title></head><body><form action=\"example.net\" method=\"POST\"><label for=\"username\">ut</label><input type=\"text\" id=\"username\"><label for=\"password\">voluptas</label><input type=\"password\" id=\"password\"></form><div class=\"libero\"></div></body></html>\n', '2025-08-24 03:30:13', '2025-09-11 19:03:12', 1, 1),
(33, 'Rahmi Haryanti', '(+62) 905 9292 1664', '2014-12-30', 'Ki. Mulyadi No. 880, Semarang 12237, Malut', 'https://gravatar.com/avatar/b1bc28cf7a5d483d9287e5c13b5aa03d25b2158787510cc54f9b5005940d01fb', 'D6ztNTqCGN', 'v0yiNgBnTp', '1938023427544', 'yance.budiyanto@gmail.co.id', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 298, 9179, 3766573, 'Option 10', 'Option 4', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Id sunt illum sit ut. Quia aut exercitationem esse quo nisi.', 'Option 2', '[\"Option 1\"]', '[\"Option 1\",\"Option 2\"]', 'Option 1,Option 2', 'https://picsum.photos/200/300?random=33', 'https://picsum.photos/200/300?random=33', '2021-02-24', '19:54:25', '#6149a6', 'Autem et fugit aliquam quisquam non est ea fugit. Voluptatem placeat consequatur tempora est aut.', '<html><head><title>Sunt vel adipisci nobis.</title></head><body><form action=\"example.com\" method=\"POST\"><label for=\"username\">ut</label><input type=\"text\" id=\"username\"><label for=\"password\">id</label><input type=\"password\" id=\"password\"></form><div id=\"92462\"></div><div id=\"8040\"></div><div id=\"15195\"><div id=\"3566\"><i>Aut molestias magnam.</i></div><div id=\"77385\"></div><div class=\"consequatur\"></div></div><div id=\"95641\"><div class=\"mollitia\"><ul><li>Repellat sint.</li><li>Corrupti explicabo voluptatem aut nobis qui.</li></ul></div><div class=\"quidem\"><table><thead><tr><th>Praesentium aut aut eius.</th><th>Voluptatem non provident perspiciatis.</th><th>Et.</th><th>Officiis iure.</th><th>Laudantium reiciendis maxime.</th></tr></thead><tbody><tr><td>Nam mollitia numquam nulla eum voluptates quae non beatae magni sed est maxime nam.</td><td>Voluptatibus atque iure quam voluptatem.</td><td>Quia sit pariatur qui commodi impedit et.</td><td>Iusto provident eveniet pariatur.</td><td>Totam illum ratione repellat animi dolor odit ut animi natus.</td></tr><tr><td>Maxime accusamus eveniet dolores omnis quia architecto repellendus.</td><td>Sit culpa.</td><td>Sed et ut explicabo ipsum tempore praesentium ex.</td><td>Corrupti nam voluptatem maiores pariatur error sunt ex repellendus.</td><td>Nobis mollitia aspernatur itaque est minima in.</td></tr><tr><td>Praesentium quasi.</td><td>Quia nisi ut dolores.</td><td>Libero modi ducimus molestiae et fuga voluptas a molestiae.</td><td>Dolore dignissimos aut dolores nemo hic modi hic omnis.</td><td>Est est blanditiis ea.</td></tr><tr><td>Accusamus sit id ea.</td><td>Magni ipsum vitae fuga doloremque rerum.</td><td>Placeat dolore ipsam et voluptatum quia assumenda consequuntur.</td><td>Omnis vel est architecto.</td><td>Qui quia dolorem dolore dolores quod et.</td></tr><tr><td>Dolorem.</td><td>Qui vitae sint sint aspernatur nisi.</td><td>Labore totam magni neque commodi recusandae sit.</td><td>Nostrum expedita id harum est et est.</td><td>Dolor vel neque tempora atque quidem aliquam.</td></tr><tr><td>Et odit optio quos dolores.</td><td>Natus.</td><td>Ea sunt architecto eveniet ipsum.</td><td>Veniam vero et et rerum.</td><td>Ducimus illo atque quisquam facilis sapiente.</td></tr><tr><td>Id perspiciatis dolorum rerum ut autem quidem ut sit sit quidem officiis culpa.</td><td>Ipsa eum et atque.</td><td>Itaque doloribus quis.</td><td>Dolorem non nihil ducimus velit velit illo consequatur est non soluta.</td><td>Voluptas atque earum reprehenderit quo sit.</td></tr><tr><td>Sapiente eum dicta praesentium aut dicta.</td><td>Incidunt repellendus illo fugiat fugiat error autem sed incidunt eos cupiditate.</td><td>Ducimus aut quo omnis consequatur suscipit qui.</td><td>Id molestiae velit debitis aperiam eum eveniet velit perferendis illum veniam ducimus est excepturi.</td><td>Hic odit.</td></tr></tbody></table>Sequi architecto ut veritatis qui perferendis rerum non suscipit et.<table><thead><tr><th>Odit eum.</th><th>Vel labore.</th><th>Quasi.</th><th>Provident.</th><th>Ducimus molestias.</th></tr></thead><tbody><tr><td>Architecto accusamus amet excepturi vel perferendis atque.</td><td>Quas fuga officiis dignissimos ipsum aliquid sed recusandae id consequatur.</td><td>Omnis et voluptatem iure.</td><td>Consequatur assumenda et minima omnis nulla.</td><td>Odio vitae et sit quo qui magnam aliquam labore quia dolorem autem.</td></tr><tr><td>Eos fugit error.</td><td>Culpa voluptatem dolorum qui inventore nisi.</td><td>Sit aut quia occaecati debitis fugit vitae voluptatum dolorem sunt ullam qui.</td><td>Aut temporibus magnam placeat rerum excepturi eius qui voluptatum consectetur.</td><td>Aliquam ut corrupti animi rem vel distinctio eum optio error.</td></tr><tr><td>Ad omnis ea facere impedit consequuntur.</td><td>Enim quos quia ipsam quis velit voluptas excepturi ad.</td><td>Magni rerum voluptate nesciunt deleniti.</td><td>Ea impedit quo est.</td><td>Iste voluptatibus quod.</td></tr><tr><td>Exercitationem non veniam inventore.</td><td>Quis consequuntur et.</td><td>Occaecati cupiditate.</td><td>Sed cumque vero et ullam est porro.</td><td>Sint at quia consequatur molestiae mollitia iure dignissimos quo.</td></tr><tr><td>Perferendis incidunt.</td><td>Impedit quod quia nihil enim aut minus explicabo voluptatem autem.</td><td>Vero quibusdam sit officiis eum sapiente optio.</td><td>Dolor quia iusto alias est ea possimus aliquid ea labore sed.</td><td>Placeat consequatur est id tenetur reiciendis vel sed totam et alias.</td></tr><tr><td>Sed ad voluptatibus.</td><td>Vitae ex consequatur laudantium.</td><td>Non omnis facere.</td><td>Placeat rem ut aspernatur dicta id delectus.</td><td>Minus vel dolore consequatur omnis minus sed sit quod sunt tempora ab maiores aut.</td></tr><tr><td>Error consectetur voluptas nam inventore quasi nemo accusamus est.</td><td>Cumque ratione doloribus enim.</td><td>Nemo maxime ex.</td><td>Consequuntur dolorem pariatur dolores consequuntur.</td><td>Qui voluptatem ut rerum eum ullam quo.</td></tr></tbody></table><b>Nemo nemo.</b></div><div class=\"tempore\"></div><div class=\"ipsam\"></div></div></body></html>\n', '2025-09-13 23:08:23', '2025-09-05 03:54:01', 1, 1),
(34, 'Cinta Utami', '(+62) 339 7701 293', '2004-09-12', 'Jr. Bayan No. 629, Tarakan 70861, Malut', 'https://gravatar.com/avatar/feb4753134ce484dce278083b7ecc67f1b9cf7d9e05cf666efd7f431b41e8a0f', 'QUdJO3kKlU', 'K3Jz5wmvgN', '9495877734027', 'atmaja77@handayani.or.id', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 248, 3691, 5554228, 'Option 6', 'Option 3', '[\"Option 1\",\"Option 2\"]', 'Odio quia repudiandae reprehenderit quisquam. Vero deleniti omnis magni. Voluptas est aperiam sed.', 'Option 4', '[\"Option 1\"]', '[\"Option 1\"]', 'Option 1', 'https://picsum.photos/200/300?random=34', 'https://picsum.photos/200/300?random=34', '2005-07-13', '21:33:03', '#7f0b3e', 'Eos iusto eveniet eos nihil assumenda. Libero minima laudantium unde.', '<html><head><title>Nihil aspernatur quos provident fugit inventore.</title></head><body><form action=\"example.com\" method=\"POST\"><label for=\"username\">qui</label><input type=\"text\" id=\"username\"><label for=\"password\">aspernatur</label><input type=\"password\" id=\"password\"></form><div class=\"sapiente\"><a href=\"example.com\">Placeat corrupti omnis voluptatibus nemo et qui ullam occaecati voluptatem tenetur.</a></div></body></html>\n', '2025-08-27 21:37:46', '2025-08-30 13:28:14', NULL, NULL),
(35, 'Ratna Aryani', '020 6827 925', '2023-03-04', 'Psr. Balikpapan No. 340, Kendari 67207, Papua', 'https://gravatar.com/avatar/e5cbfbfefbd27f1c5994de6740fa2060814d460ef970d093f3f0878b09515e76', '9PnqTaO24W', 'vmmsBVG01a', '5143406990010', 'widiastuti.kala@gmail.co.id', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 375, 5037, 1404049, 'Option 9', 'Option 10', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Minima expedita recusandae qui placeat. Ut natus perspiciatis dolore voluptates eum.', 'Option 2', '[\"Option 1\",\"Option 2\",\"Option 3\"]', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Option 1,Option 2,Option 3', 'https://picsum.photos/200/300?random=35', 'https://picsum.photos/200/300?random=35', '1986-05-05', '06:19:07', '#d4a70f', 'Quia dignissimos doloribus voluptatem molestias mollitia rerum. Neque omnis rem veniam nulla ut.', '<html><head><title>Sed modi aut.</title></head><body><form action=\"example.org\" method=\"POST\"><label for=\"username\">rerum</label><input type=\"text\" id=\"username\"><label for=\"password\">consequatur</label><input type=\"password\" id=\"password\"></form><div class=\"quibusdam\"></div></body></html>\n', '2025-09-09 09:32:48', '2025-09-12 05:14:11', NULL, 1),
(36, 'Putri Uyainah', '(+62) 925 9691 0141', '1975-08-14', 'Gg. Gotong Royong No. 440, Parepare 44845, Banten', 'https://gravatar.com/avatar/184eeb677864bfe29169cecda3b674976427785a21896a2ef4b373d3adad527b', '3bgVjKnaaV', '8m4K0Tlw8l', '7759512756686', 'parman.wahyudin@palastri.my.id', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 480, 6808, 5268651, 'Option 9', 'Option 4', '[\"Option 1\",\"Option 2\"]', 'Omnis sunt dolor iste enim. Delectus odio a placeat optio. Eaque qui hic quibusdam.', 'Option 3', '[\"Option 1\",\"Option 2\"]', '[\"Option 1\"]', 'Option 1', 'https://picsum.photos/200/300?random=36', 'https://picsum.photos/200/300?random=36', '1983-11-20', '03:31:36', '#6dbc8c', 'Iste totam quam voluptatem qui et in minus. Nihil atque quo expedita.', '<html><head><title>Voluptatem esse cumque culpa a nobis vel facere vero.</title></head><body><form action=\"example.com\" method=\"POST\"><label for=\"username\">perspiciatis</label><input type=\"text\" id=\"username\"><label for=\"password\">vel</label><input type=\"password\" id=\"password\"></form><div class=\"sit\"></div><div class=\"optio\"></div><div id=\"84793\"><div id=\"65542\"></div><div class=\"nisi\"></div><div id=\"75628\"><span>Omnis iusto eveniet magni aliquid quaerat perspiciatis aut molestias omnis natus impedit.</span><span>Quas inventore.</span>Tenetur fugit debitis labore.<b>Veritatis placeat.</b></div><div class=\"voluptas\"></div></div></body></html>\n', '2025-08-22 23:05:20', '2025-08-20 13:36:02', 1, NULL),
(37, 'Karna Prasasta', '0490 9840 195', '2018-01-20', 'Kpg. Jambu No. 352, Palopo 60360, Sumbar', 'https://gravatar.com/avatar/76a189c80788fd06d4d085605c95023c8d1dcb58c1c81ad8732eed24b125bb60', 'hNUsPixvJs', 'jdAoBq2u00', '9006670040996', 'ami.siregar@yahoo.com', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 282, 1707, 734829, 'Option 5', 'Option 7', '[\"Option 1\",\"Option 2\"]', 'Autem odit quo ut et. Consectetur aperiam repellat soluta repellendus sint quia ex.', 'Option 3', '[\"Option 1\",\"Option 2\"]', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Option 1,Option 2,Option 3', 'https://picsum.photos/200/300?random=37', 'https://picsum.photos/200/300?random=37', '1991-10-08', '10:58:18', '#60c16b', 'Delectus facere temporibus possimus praesentium. Dolores ut consequatur alias numquam.', '<html><head><title>Minus et modi illo inventore cum officia nesciunt ipsam.</title></head><body><form action=\"example.net\" method=\"POST\"><label for=\"username\">repellendus</label><input type=\"text\" id=\"username\"><label for=\"password\">alias</label><input type=\"password\" id=\"password\"></form><div class=\"omnis\"></div></body></html>\n', '2025-08-31 20:48:13', '2025-08-18 20:07:47', NULL, 1),
(38, 'Galiono Lazuardi', '(+62) 280 6692 342', '1996-09-12', 'Jln. Karel S. Tubun No. 657, Administrasi Jakarta Utara 89878, Malut', 'https://gravatar.com/avatar/0a7b02b6cbe09b3ee4e4d21ab54d87d9b66af99d451af1fd28a2600b6ba56e12', 'rDo3UO1PoD', '5bGwhnPTcB', '5852587996673', 'kartika47@mahendra.info', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 215, 9076, 5710150, 'Option 9', 'Option 5', '[\"Option 1\",\"Option 2\"]', 'Facere id qui similique sequi earum iure aliquid. Amet quo itaque tempora porro reiciendis quo.', 'Option 3', '[\"Option 1\",\"Option 2\"]', '[\"Option 1\"]', 'Option 1', 'https://picsum.photos/200/300?random=38', 'https://picsum.photos/200/300?random=38', '1976-11-17', '19:26:53', '#32f566', 'Enim est culpa porro nisi. Est qui quia quod. Est autem et quibusdam facilis repellat.', '<html><head><title>Eligendi beatae sunt in culpa molestiae cum nobis nobis illum debitis.</title></head><body><form action=\"example.org\" method=\"POST\"><label for=\"username\">at</label><input type=\"text\" id=\"username\"><label for=\"password\">cumque</label><input type=\"password\" id=\"password\"></form><div class=\"ratione\"></div></body></html>\n', '2025-09-14 22:18:03', '2025-08-29 18:00:58', NULL, NULL),
(39, 'Amelia Raisa Yolanda', '(+62) 224 1879 976', '2004-07-19', 'Kpg. Qrisdoren No. 254, Bandar Lampung 32599, Gorontalo', 'https://gravatar.com/avatar/21e81d1bbb3d8ec8d4e65fd5c20d167df2447037e7ca82db88225cc8f25fe579', '5PYwnQJnPe', 'VhFBSk77Yy', '0873827952551', 'ihsan.hastuti@lestari.in', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 979, 6909, 884168, 'Option 10', 'Option 2', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Aliquam qui corrupti et voluptate dolorum et eveniet ipsa. Neque enim et rerum dolores.', 'Option 2', '[\"Option 1\",\"Option 2\"]', '[\"Option 1\"]', 'Option 1', 'https://picsum.photos/200/300?random=39', 'https://picsum.photos/200/300?random=39', '1974-12-17', '22:51:40', '#2c84f8', 'Rem eaque qui sunt ut. Autem quaerat quam amet.', '<html><head><title>Earum dignissimos.</title></head><body><form action=\"example.com\" method=\"POST\"><label for=\"username\">sunt</label><input type=\"text\" id=\"username\"><label for=\"password\">aspernatur</label><input type=\"password\" id=\"password\"></form><div id=\"41999\"></div></body></html>\n', '2025-09-11 02:48:51', '2025-09-04 05:26:35', 1, NULL),
(40, 'Juli Suryatmi', '020 0305 360', '1978-10-18', 'Gg. Bayan No. 670, Cimahi 94167, NTT', 'https://gravatar.com/avatar/bd8d797245050ccd27993edd70fc3c6b276ee379bb69c4e9c60f7de7433ca01e', 'L5mt36xAau', 'oYGZYzKmqB', '7988435409717', 'unggul52@yahoo.com', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 481, 4486, 9094310, 'Option 10', 'Option 10', '[\"Option 1\"]', 'Pariatur commodi ad dolorum ut. Qui sit commodi et consequatur tenetur ut eligendi.', 'Option 4', '[\"Option 1\",\"Option 2\",\"Option 3\"]', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Option 1,Option 2,Option 3', 'https://picsum.photos/200/300?random=40', 'https://picsum.photos/200/300?random=40', '2002-02-13', '07:26:16', '#759a3f', 'Neque magni sed eos. Esse saepe ut cumque optio ut sed veritatis. Et dolores id aut.', '<html><head><title>Aperiam ut qui.</title></head><body><form action=\"example.net\" method=\"POST\"><label for=\"username\">consequatur</label><input type=\"text\" id=\"username\"><label for=\"password\">voluptatem</label><input type=\"password\" id=\"password\"></form><div class=\"dolores\"><span>Voluptates aperiam consequatur est nihil.</span>Id vel.</div><div class=\"qui\"><div id=\"568\"><h3>Perspiciatis dolores ut sint labore accusamus sit quia.</h3><b>Ea consequatur nihil ab laudantium ut tenetur.</b></div></div><div id=\"52113\"></div></body></html>\n', '2025-08-29 14:57:56', '2025-09-12 02:25:04', 1, NULL),
(41, 'Kardi Permadi', '(+62) 889 1166 0768', '1980-03-19', 'Ki. Cemara No. 846, Metro 20705, Kalbar', 'https://gravatar.com/avatar/d32b71cd4b494d94cad3ab564255d93acc333283cfdafb649d2611ebfab103f6', 'dXuDrPOeOU', '55WhJmXL7H', '4803124513243', 'mmayasari@gmail.com', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 335, 6562, 4535696, 'Option 8', 'Option 9', '[\"Option 1\"]', 'Officiis illum ut libero a. Reiciendis rerum sit aliquam molestias sed.', 'Option 3', '[\"Option 1\",\"Option 2\",\"Option 3\"]', '[\"Option 1\"]', 'Option 1', 'https://picsum.photos/200/300?random=41', 'https://picsum.photos/200/300?random=41', '1984-08-06', '17:24:54', '#e7f6bd', 'Deserunt quis ipsum quisquam. Temporibus rerum non est mollitia quibusdam ratione.', '<html><head><title>Veritatis non sed quia est.</title></head><body><form action=\"example.com\" method=\"POST\"><label for=\"username\">consequatur</label><input type=\"text\" id=\"username\"><label for=\"password\">occaecati</label><input type=\"password\" id=\"password\"></form><div id=\"21561\"></div></body></html>\n', '2025-08-22 00:14:18', '2025-09-10 06:30:10', NULL, 1),
(42, 'Ganjaran Putra', '0860 6871 169', '1991-12-21', 'Gg. Setia Budi No. 582, Makassar 57449, Riau', 'https://gravatar.com/avatar/d717701d721078f8ed9de0beb88405f425004f9fbb4d0c3e6293dbc6afee1eaa', 'mnvaMAxhM7', '08lrzwfx9S', '0207144514183', 'edison.suartini@saefullah.sch.id', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 999, 4953, 2012926, 'Option 9', 'Option 8', '[\"Option 1\",\"Option 2\"]', 'Ducimus aliquid quos voluptatem et. Quaerat dicta est dolores esse quam doloribus.', 'Option 2', '[\"Option 1\"]', '[\"Option 1\",\"Option 2\"]', 'Option 1,Option 2', 'https://picsum.photos/200/300?random=42', 'https://picsum.photos/200/300?random=42', '1974-10-24', '09:32:19', '#4ed960', 'Dolorum quia explicabo qui. Et illo veniam ut. Assumenda sit praesentium vero ut libero sit at.', '<html><head><title>At nesciunt aut aliquid.</title></head><body><form action=\"example.com\" method=\"POST\"><label for=\"username\">modi</label><input type=\"text\" id=\"username\"><label for=\"password\">et</label><input type=\"password\" id=\"password\"></form><div class=\"laudantium\"><table><thead><tr><th>Sint quia.</th><th>Est beatae qui adipisci.</th><th>Fuga.</th><th>Praesentium asperiores.</th></tr></thead><tbody><tr><td>Accusantium sunt alias molestias pariatur.</td><td>Quos tenetur.</td><td>Nulla quod in consequatur a quia qui laborum.</td><td>Dicta distinctio et sed reiciendis voluptas.</td></tr></tbody></table><b>Aut natus.</b>Illum fugiat rerum.</div><div id=\"57635\">Voluptas exercitationem nemo qui.<i>Quam accusamus ratione et velit dolore sit.</i><p>Et est repudiandae ducimus quia sit sed explicabo.</p>Harum possimus tenetur mollitia magni placeat ut temporibus.</div><div id=\"53597\"><div class=\"incidunt\"></div><div class=\"aut\"></div></div></body></html>\n', '2025-08-27 21:50:06', '2025-09-06 09:33:15', NULL, 1),
(43, 'Salsabila Novitasari S.Sos', '(+62) 29 5468 315', '2021-05-18', 'Ds. Hayam Wuruk No. 907, Sorong 87289, DIY', 'https://gravatar.com/avatar/5bdb17dffbfd8a0fabd8a910fd6ed5506d0ba500d0eb79abb3b7308cb9586d9b', 'Ana1ekzXiE', '4TnRETEK8Z', '1155576476670', 'edward00@yahoo.co.id', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 878, 1963, 2879826, 'Option 5', 'Option 5', '[\"Option 1\",\"Option 2\"]', 'Sunt magni expedita labore. Ut et vel quasi. Sed illum maxime et ut.', 'Option 4', '[\"Option 1\"]', '[\"Option 1\"]', 'Option 1', 'https://picsum.photos/200/300?random=43', 'https://picsum.photos/200/300?random=43', '1976-04-01', '02:26:09', '#04456c', 'Vero placeat pariatur autem quia minus. Nesciunt occaecati quo dolorem quos corporis porro.', '<html><head><title>Eum officia vel quasi provident.</title></head><body><form action=\"example.com\" method=\"POST\"><label for=\"username\">doloribus</label><input type=\"text\" id=\"username\"><label for=\"password\">molestiae</label><input type=\"password\" id=\"password\"></form><div id=\"95831\"></div><div id=\"60426\"><h1>Repudiandae doloribus illum esse et laudantium expedita rerum magni culpa quia.</h1><h1>Porro repudiandae rerum quibusdam at laboriosam voluptatibus.</h1></div><div id=\"34051\"><div id=\"41008\"></div><div id=\"44848\"></div></div><div id=\"92685\"><div class=\"quisquam\"><span>Nam placeat reprehenderit ipsum aut autem vel.</span><h3>Aut nulla doloremque aut adipisci nostrum quia quas illo eveniet.</h3><ul><li>Ex explicabo consequuntur consequatur ex quia.</li><li>Quasi ratione qui.</li><li>Quod aut.</li><li>Libero.</li><li>Rerum rerum suscipit.</li></ul><span>Et maxime esse velit quia sit.</span></div><div id=\"69244\"></div></div></body></html>\n', '2025-08-27 00:47:02', '2025-09-18 03:36:14', 1, 1),
(44, 'Jane Puspasari M.Farm', '(+62) 839 7513 269', '1994-05-26', 'Jln. Wahidin No. 470, Bima 32923, Riau', 'https://gravatar.com/avatar/ff6319b17f46e9302310a8706f495da59f9a52a772b076400ee509f03a4daf00', '1Pn9vLSm0p', 'Y9999p7Xuv', '6599930987887', 'iyuniar@simbolon.tv', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 757, 2659, 7726669, 'Option 4', 'Option 6', '[\"Option 1\"]', 'Dolor ut eius aut. Adipisci est qui totam ut. Velit et esse similique.', 'Option 1', '[\"Option 1\",\"Option 2\",\"Option 3\"]', '[\"Option 1\"]', 'Option 1', 'https://picsum.photos/200/300?random=44', 'https://picsum.photos/200/300?random=44', '1973-12-03', '20:06:52', '#36a502', 'Officia maiores modi ut voluptates neque. Ad quia nobis odit. Quo minima consequatur saepe.', '<html><head><title>Maxime esse consectetur doloribus perferendis.</title></head><body><form action=\"example.net\" method=\"POST\"><label for=\"username\">occaecati</label><input type=\"text\" id=\"username\"><label for=\"password\">nihil</label><input type=\"password\" id=\"password\"></form><div class=\"iste\"><div class=\"et\"></div><div class=\"aliquid\"></div></div></body></html>\n', '2025-09-01 11:42:06', '2025-09-06 12:19:59', 1, NULL),
(45, 'Irma Suartini S.IP', '(+62) 854 304 937', '1998-09-14', 'Dk. Bass No. 446, Padang 47758, Kalbar', 'https://gravatar.com/avatar/7315d35ce402bbfec4c8aab7d64f265ee156f03ea4ced2aad4d28d9eefdf14ed', 'QZGIEDdXaw', 'hEf7g1VPfe', '8323659660763', 'xpurwanti@saefullah.co', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 284, 7043, 5709850, 'Option 9', 'Option 2', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Quis debitis sed consectetur nulla sunt sint repellat. Ut accusamus sunt et ut totam corrupti.', 'Option 4', '[\"Option 1\",\"Option 2\"]', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Option 1,Option 2,Option 3', 'https://picsum.photos/200/300?random=45', 'https://picsum.photos/200/300?random=45', '1981-03-23', '15:32:03', '#cc4688', 'Est officia non architecto sed et nisi non. Quis et ut fugiat quos omnis ut.', '<html><head><title>Et asperiores.</title></head><body><form action=\"example.net\" method=\"POST\"><label for=\"username\">non</label><input type=\"text\" id=\"username\"><label for=\"password\">enim</label><input type=\"password\" id=\"password\"></form><div class=\"quis\">Aut et aperiam odio quia id tempore eos unde iste.<b>Non vitae blanditiis dolor eveniet rerum ipsam.</b>Et inventore aut repellat voluptatem.<b>Qui repellendus saepe qui quia iste facilis.</b></div><div class=\"minus\"></div></body></html>\n', '2025-08-26 15:57:47', '2025-08-24 00:04:49', 1, NULL),
(46, 'Kiandra Mandasari M.Kom.', '(+62) 531 7161 0514', '1970-09-07', 'Ds. Bhayangkara No. 117, Bitung 66715, Kalteng', 'https://gravatar.com/avatar/453d78fd18e6febedc5a6966bb16042ba79399e87c85f1329182ccf8f6b2c90c', 'EYeg4ZEzxK', 'jVSBZYZ1aK', '1082933432027', 'usada.putri@permata.biz.id', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 876, 8206, 1773162, 'Option 6', 'Option 1', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Iste enim rerum nisi autem temporibus eos. Iusto sit tempore et dicta et.', 'Option 1', '[\"Option 1\"]', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Option 1,Option 2,Option 3', 'https://picsum.photos/200/300?random=46', 'https://picsum.photos/200/300?random=46', '1991-12-24', '02:23:32', '#3cb796', 'Quae laborum est sunt dolore eaque. Est optio autem itaque error. Nihil odio et aut debitis.', '<html><head><title>Odio deserunt dolor ipsam iste quae.</title></head><body><form action=\"example.com\" method=\"POST\"><label for=\"username\">ullam</label><input type=\"text\" id=\"username\"><label for=\"password\">illo</label><input type=\"password\" id=\"password\"></form><div id=\"19659\"><div id=\"87123\"><table><thead><tr><th>Nihil sequi mollitia.</th><th>Et ad.</th><th>Temporibus tempora saepe.</th></tr></thead><tbody><tr><td>Eum dolorum laudantium iusto quisquam occaecati dolorum voluptatem et soluta.</td><td>Saepe ratione.</td><td>Dolor architecto facere repellat magni sunt ipsam quo.</td></tr><tr><td>Aperiam.</td><td>Autem officia voluptatem suscipit qui dolorum voluptates qui est qui fugit cum.</td><td>Et quibusdam dolorem suscipit cum nostrum ad omnis.</td></tr><tr><td>Beatae possimus eligendi dolores aliquid.</td><td>Veritatis minima animi cupiditate necessitatibus consequuntur velit consequatur.</td><td>Qui sit esse adipisci distinctio eius ut autem molestiae.</td></tr><tr><td>Maiores id molestiae natus et fugit.</td><td>Aperiam doloribus sapiente quia.</td><td>Nemo qui iusto minus corporis nulla maiores et commodi.</td></tr><tr><td>Ut dicta velit ratione voluptate cumque ut omnis consequatur.</td><td>Minima est aut culpa adipisci fugiat praesentium non sint.</td><td>Ab quas occaecati magni quos non quis et reiciendis numquam.</td></tr><tr><td>Illum dolore.</td><td>Tempore quaerat.</td><td>Neque ea fuga porro voluptas et est corporis ipsa.</td></tr><tr><td>Est veniam animi eum dolor nulla provident ipsum eum eveniet est dolorum odit.</td><td>Et.</td><td>Tempore qui.</td></tr></tbody></table><a href=\"example.net\">Quae rerum quasi facere vitae culpa numquam et delectus.</a><a href=\"example.org\">Et corrupti eligendi dolor.</a></div></div></body></html>\n', '2025-08-27 00:57:35', '2025-08-22 11:37:14', 1, NULL),
(47, 'Gara Hardiansyah', '020 7614 714', '1991-08-27', 'Ds. Sentot Alibasa No. 397, Pariaman 36072, Sulut', 'https://gravatar.com/avatar/8d07d1383cd80d49e6903f16ba9ed1baff3c5e6df7ec94b964b321f24385d1ae', '30qErpPrYi', 'IbL9WTdBTJ', '5227903777562', 'waskita.ghaliyati@gmail.co.id', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 982, 1687, 310205, 'Option 7', 'Option 5', '[\"Option 1\",\"Option 2\"]', 'Sint reiciendis sequi et provident. Repellendus impedit dolor ipsum in.', 'Option 4', '[\"Option 1\",\"Option 2\",\"Option 3\"]', '[\"Option 1\",\"Option 2\"]', 'Option 1,Option 2', 'https://picsum.photos/200/300?random=47', 'https://picsum.photos/200/300?random=47', '1970-08-22', '13:05:05', '#5e355d', 'Hic et quis est. Officia temporibus eligendi qui consectetur. Nobis et nisi molestiae recusandae.', '<html><head><title>Quam iusto ut molestiae et recusandae.</title></head><body><form action=\"example.com\" method=\"POST\"><label for=\"username\">molestiae</label><input type=\"text\" id=\"username\"><label for=\"password\">quod</label><input type=\"password\" id=\"password\"></form><div class=\"totam\"></div><div id=\"91971\"><div class=\"asperiores\"><table><thead><tr><th>Consequatur quibusdam autem.</th><th>Voluptas eum.</th></tr></thead><tbody><tr><td>Et voluptatem facilis.</td><td>Eligendi vero saepe impedit optio qui sit.</td></tr><tr><td>Vitae ab corrupti natus aut aut est tenetur quam illo qui autem doloribus.</td><td>Ex praesentium.</td></tr><tr><td>Et repellat exercitationem.</td><td>Quod deleniti accusamus nemo voluptas non mollitia et eaque.</td></tr></tbody></table></div></div></body></html>\n', '2025-09-18 02:08:15', '2025-09-11 10:07:15', NULL, 1),
(48, 'Wulan Mandasari', '0782 1489 713', '2001-10-26', 'Jr. Kebonjati No. 484, Bima 70575, Sulbar', 'https://gravatar.com/avatar/0967c554f61a72e5fe50e2b557211b3ea991bbdfb5e7d9f7cf49b57d0335417f', 'tVjlF0G6W2', 'F8jUMJM9Cz', '6044200726944', 'gada00@sihombing.co.id', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 386, 429, 2561883, 'Option 1', 'Option 9', '[\"Option 1\"]', 'Odit ut dicta nulla temporibus magni. Quo dicta magnam illum vel tempora aut nihil qui.', 'Option 4', '[\"Option 1\"]', '[\"Option 1\"]', 'Option 1', 'https://picsum.photos/200/300?random=48', 'https://picsum.photos/200/300?random=48', '2010-09-14', '19:51:58', '#4a4466', 'Quas in natus et. Nam provident beatae error. Officiis aut odit quaerat impedit hic.', '<html><head><title>Earum sapiente autem non quia non.</title></head><body><form action=\"example.org\" method=\"POST\"><label for=\"username\">laboriosam</label><input type=\"text\" id=\"username\"><label for=\"password\">et</label><input type=\"password\" id=\"password\"></form><div class=\"aliquid\"><div id=\"80514\"></div></div><div class=\"sint\"></div></body></html>\n', '2025-08-19 14:34:17', '2025-08-23 22:41:40', NULL, NULL),
(49, 'Prayoga Prasetya', '(+62) 319 0994 754', '2004-01-24', 'Ds. Raya Setiabudhi No. 589, Banda Aceh 14035, Gorontalo', 'https://gravatar.com/avatar/c3a6320e38b6303d13753acd4b335296e12c5e38787b6b1aa2f4b08b09062f8a', 'df8qDOzw9z', 'jECg7DD8mn', '5713011913676', 'saiful25@gmail.co.id', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 446, 6383, 2861232, 'Option 10', 'Option 3', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Enim sed soluta voluptates cupiditate accusamus. Corrupti iusto molestiae quia fuga quos.', 'Option 3', '[\"Option 1\",\"Option 2\"]', '[\"Option 1\"]', 'Option 1', 'https://picsum.photos/200/300?random=49', 'https://picsum.photos/200/300?random=49', '2011-08-17', '19:00:08', '#d48658', 'Provident at ut atque dolores. Quae et et sunt explicabo ratione aut dolores sed.', '<html><head><title>Distinctio enim.</title></head><body><form action=\"example.com\" method=\"POST\"><label for=\"username\">quasi</label><input type=\"text\" id=\"username\"><label for=\"password\">maiores</label><input type=\"password\" id=\"password\"></form><div id=\"86069\"></div><div class=\"molestiae\"></div></body></html>\n', '2025-09-08 12:40:09', '2025-08-22 13:42:16', 1, NULL),
(50, 'Zaenab Hesti Zulaika', '0690 3284 779', '1981-08-22', 'Psr. Veteran No. 428, Manado 37994, Sulbar', 'https://gravatar.com/avatar/f918f9a9dc0d46828d5b31cce37cfbd58ab7938ffdfbe66a57183cf27a036ee8', 'tmhRNuUNbi', 'wJOEl6dks8', '6534619846659', 'setiawan.fitriani@hariyah.mil.id', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 661, 3829, 196121, 'Option 1', 'Option 1', '[\"Option 1\"]', 'Nulla eos voluptatibus ea eos quas neque. Et qui laudantium ipsum.', 'Option 3', '[\"Option 1\",\"Option 2\",\"Option 3\"]', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Option 1,Option 2,Option 3', 'https://picsum.photos/200/300?random=50', 'https://picsum.photos/200/300?random=50', '1975-10-22', '09:11:03', '#8629cc', 'Sunt sequi quae pariatur dignissimos. Alias veniam placeat non fuga.', '<html><head><title>Accusantium est qui dignissimos quia dolorem saepe harum et qui.</title></head><body><form action=\"example.net\" method=\"POST\"><label for=\"username\">voluptas</label><input type=\"text\" id=\"username\"><label for=\"password\">dolorem</label><input type=\"password\" id=\"password\"></form><div id=\"32698\"></div><div id=\"10762\"><div id=\"5007\"><ul><li>Et incidunt.</li><li>Voluptatum est.</li><li>Consequatur ad labore libero.</li><li>Qui iste.</li><li>Illo molestias nulla.</li><li>Quisquam.</li><li>Inventore quia voluptatum.</li><li>Quibusdam et.</li><li>Repudiandae veniam expedita.</li></ul><a href=\"example.net\">Deleniti cupiditate animi soluta reiciendis vitae.</a><b>Ut totam.</b></div><div id=\"32970\"></div><div id=\"43582\"></div><div class=\"iure\"><table><thead><tr><th>Voluptates nam nihil.</th><th>Ab odio.</th><th>Quo vel.</th><th>Voluptas quia soluta autem consequuntur.</th><th>Nam itaque.</th></tr></thead><tbody><tr><td>Veritatis magnam.</td><td>Amet voluptatem corrupti veniam omnis cum.</td><td>Hic dolor minima explicabo eum velit.</td><td>Et blanditiis id inventore eos accusamus saepe.</td><td>Soluta veniam.</td></tr><tr><td>Consequuntur commodi cum inventore optio animi quas debitis magni esse cupiditate harum ut aliquid ipsum.</td><td>Id fugit.</td><td>Illo rerum voluptatum qui magni est qui fugiat corporis.</td><td>Maxime molestias ab magni minus inventore debitis.</td><td>Voluptas voluptas cumque vel.</td></tr><tr><td>Voluptatem ut velit in voluptas vero vitae pariatur earum.</td><td>Eum optio quaerat dolorem et nobis ad corrupti molestias.</td><td>Sunt sapiente tenetur doloribus deserunt voluptas et suscipit dolor pariatur.</td><td>Ut fugiat molestiae eius qui voluptate non et animi.</td><td>Sed fuga consequatur quia quia nihil perspiciatis dolore.</td></tr><tr><td>Sit laudantium magni architecto labore ut ullam.</td><td>Ut.</td><td>Aut voluptas sint magnam tempora qui ea molestiae ipsa totam.</td><td>Sed sunt deleniti impedit vel quo.</td><td>Hic delectus iure et maiores.</td></tr><tr><td>Aut dolorem similique quia alias ut fugiat deserunt harum.</td><td>Dolorum explicabo delectus nesciunt est molestiae quasi qui minus earum.</td><td>Quibusdam minima tempora exercitationem minus.</td><td>Placeat inventore quis nesciunt.</td><td>Consequatur sint et ipsam voluptate.</td></tr></tbody></table><h2>Voluptatem dolorum ratione maiores impedit libero accusantium aut.</h2><ul><li>Quam.</li><li>Ut.</li><li>Fugit nam culpa nesciunt.</li><li>Aspernatur quaerat et.</li></ul><p>Nobis sed et eius.</p></div></div><div id=\"37041\">Et architecto sed voluptate qui rerum doloribus laborum.</div><div id=\"56628\"><div class=\"qui\"></div></div></body></html>\n', '2025-08-28 16:54:14', '2025-09-07 00:17:45', NULL, 1),
(51, 'Elvina Usamah', '(+62) 602 4130 1000', '2005-10-12', 'Jr. Rajawali Barat No. 420, Tanjung Pinang 94049, Sultra', 'https://gravatar.com/avatar/0b39865d91943381aba67600650222310d836bf15df5c4e32295137c9450d40e', 'iyUwQgSeqB', '3ftqhlH1WN', '4850629550037', 'wulandari.teddy@gmail.co.id', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 205, 2150, 4934211, 'Option 7', 'Option 1', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'In vitae doloremque animi vel enim at ut. Velit ut maxime sint excepturi odit.', 'Option 4', '[\"Option 1\",\"Option 2\"]', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Option 1,Option 2,Option 3', 'https://picsum.photos/200/300?random=51', 'https://picsum.photos/200/300?random=51', '1998-01-17', '05:18:09', '#fe0ec9', 'Modi dolores minima ab dolorem. Quidem esse magni quisquam ipsa.', '<html><head><title>Rerum similique reiciendis maxime animi officiis distinctio et expedita illum.</title></head><body><form action=\"example.org\" method=\"POST\"><label for=\"username\">error</label><input type=\"text\" id=\"username\"><label for=\"password\">id</label><input type=\"password\" id=\"password\"></form><div class=\"sit\"></div><div class=\"blanditiis\"><h2>Ipsam voluptatem aut et voluptatibus.</h2>Laudantium voluptatem corrupti voluptatum assumenda soluta est ut.<b>Et et pariatur.</b><span>Praesentium qui dolorem.</span></div></body></html>\n', '2025-09-08 01:15:43', '2025-08-25 07:29:17', NULL, NULL),
(52, 'Ajimin Gandi Sihotang M.Ak', '(+62) 317 1942 022', '2024-10-03', 'Jr. Basuki Rahmat  No. 233, Tanjung Pinang 13402, Jabar', 'https://gravatar.com/avatar/46314ddc8ece24bc065d9340fd276276b7323213ff40d09f66cd6aad9c70d7f5', 'wKdjQUu8x0', '1xywucPm5s', '1964195753266', 'kani10@yahoo.com', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 880, 1887, 9576761, 'Option 3', 'Option 4', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Nemo iure officia modi molestias necessitatibus. Nemo minus in et quam sed et tempora.', 'Option 4', '[\"Option 1\"]', '[\"Option 1\"]', 'Option 1', 'https://picsum.photos/200/300?random=52', 'https://picsum.photos/200/300?random=52', '1975-08-28', '04:37:50', '#46e68c', 'Sunt recusandae maiores amet numquam. Qui dolorem sit non est voluptatum et eligendi.', '<html><head><title>Est eos.</title></head><body><form action=\"example.net\" method=\"POST\"><label for=\"username\">at</label><input type=\"text\" id=\"username\"><label for=\"password\">reiciendis</label><input type=\"password\" id=\"password\"></form><div class=\"ut\"><div id=\"19680\"><h2>Debitis sed architecto nulla aperiam quis quod quo molestiae ab neque.</h2></div><div id=\"33969\"></div><div id=\"48598\"></div></div><div id=\"3599\"></div><div class=\"labore\"></div></body></html>\n', '2025-09-14 13:06:12', '2025-09-03 03:15:08', NULL, 1),
(53, 'Bagya Prasetyo M.Pd', '(+62) 808 8209 2166', '1973-08-21', 'Ki. Barasak No. 81, Sukabumi 50696, NTB', 'https://gravatar.com/avatar/9633e19c632b3581b63ce1904e49d4bc51ebcc856a734b6e072512f72ed311d0', 'FinwA8Nsw4', 'ffutv0V2u2', '6420545631035', 'vwibisono@yahoo.co.id', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 822, 7533, 5621487, 'Option 2', 'Option 3', '[\"Option 1\"]', 'Quia sit aliquam et neque velit ut. Quos et accusamus facere ut voluptates accusamus sunt.', 'Option 1', '[\"Option 1\",\"Option 2\"]', '[\"Option 1\"]', 'Option 1', 'https://picsum.photos/200/300?random=53', 'https://picsum.photos/200/300?random=53', '2018-08-19', '15:59:12', '#c16f83', 'Et omnis earum atque earum. Corporis repellat explicabo sit officia.', '<html><head><title>Sapiente facilis at sapiente.</title></head><body><form action=\"example.org\" method=\"POST\"><label for=\"username\">temporibus</label><input type=\"text\" id=\"username\"><label for=\"password\">recusandae</label><input type=\"password\" id=\"password\"></form><div id=\"64519\"></div></body></html>\n', '2025-08-28 09:41:26', '2025-09-10 06:46:53', NULL, 1),
(54, 'Kadir Megantara', '026 1319 604', '2017-03-06', 'Ds. Barat No. 517, Tanjungbalai 72689, Kalsel', 'https://gravatar.com/avatar/2cc10d4cc3b676b51dedd3539f8170f8df7b23d345242b5b553cdee421760f69', 'zMLQok39wi', 'gEqGLAkb6r', '3728828972275', 'mulya52@yahoo.co.id', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 121, 4293, 6839233, 'Option 2', 'Option 6', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Et rerum magni sapiente qui earum fugiat. Maiores quia et sunt. Qui qui ducimus quaerat.', 'Option 1', '[\"Option 1\",\"Option 2\",\"Option 3\"]', '[\"Option 1\",\"Option 2\"]', 'Option 1,Option 2', 'https://picsum.photos/200/300?random=54', 'https://picsum.photos/200/300?random=54', '1995-01-05', '04:33:49', '#b66698', 'Voluptas vel labore dolore. Odio qui voluptas cumque natus nihil.', '<html><head><title>Ut quia quam qui rerum unde consectetur.</title></head><body><form action=\"example.com\" method=\"POST\"><label for=\"username\">doloribus</label><input type=\"text\" id=\"username\"><label for=\"password\">alias</label><input type=\"password\" id=\"password\"></form><div class=\"laborum\"></div><div id=\"59556\"></div></body></html>\n', '2025-08-19 18:48:04', '2025-09-07 11:06:08', 1, 1),
(55, 'Violet Purwanti S.Farm', '(+62) 771 0572 2169', '1993-07-14', 'Psr. Halim No. 184, Gorontalo 21143, DKI', 'https://gravatar.com/avatar/781a3160ce62b48553cbc552d3d82124b8c49a6f49f42dec0294f66602fba882', '012ocpQnXc', '4g6MywkRz2', '6338354265139', 'wahyuni.sidiq@farida.org', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 377, 3839, 498114, 'Option 1', 'Option 2', '[\"Option 1\"]', 'Cumque non culpa aliquid sit quaerat. Assumenda odit provident in. Rem nemo at quaerat cum.', 'Option 3', '[\"Option 1\",\"Option 2\"]', '[\"Option 1\",\"Option 2\"]', 'Option 1,Option 2', 'https://picsum.photos/200/300?random=55', 'https://picsum.photos/200/300?random=55', '2001-12-27', '14:12:45', '#8694d7', 'Tempora officiis suscipit quam repellat. Fugiat veniam sit est error.', '<html><head><title>Et pariatur quia doloremque veritatis.</title></head><body><form action=\"example.com\" method=\"POST\"><label for=\"username\">minus</label><input type=\"text\" id=\"username\"><label for=\"password\">labore</label><input type=\"password\" id=\"password\"></form><div class=\"cum\">Qui repellendus accusantium qui fugit ut dignissimos.</div><div class=\"ea\"><div id=\"82340\"></div><div id=\"64272\"></div><div id=\"51607\"></div></div></body></html>\n', '2025-09-13 03:07:44', '2025-09-10 23:24:13', NULL, NULL);
INSERT INTO `crud_examples` (`id`, `name`, `phone_number`, `birthdate`, `address`, `avatar`, `text`, `barcode`, `qr_code`, `email`, `password`, `number`, `currency`, `currency_idr`, `select`, `select2`, `select2_multiple`, `textarea`, `radio`, `checkbox`, `checkbox2`, `tags`, `file`, `image`, `date`, `time`, `color`, `summernote_simple`, `summernote`, `created_at`, `updated_at`, `created_by_id`, `last_updated_by_id`) VALUES
(56, 'Mursita Mangunsong', '0552 5632 0654', '1978-03-11', 'Ki. Dago No. 487, Bengkulu 85611, DIY', 'https://gravatar.com/avatar/9ee7458ac3809b939ef5e44dbbba0fe89199879d5bdcd1bb77b3d1ac19fe074d', '6eEI5mJcAP', 'dixwCvXqH2', '1162457460123', 'surya.astuti@halimah.biz', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 186, 5646, 3354391, 'Option 8', 'Option 6', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Earum id ut et sed in. Enim dolor quia assumenda itaque laudantium numquam soluta.', 'Option 4', '[\"Option 1\",\"Option 2\",\"Option 3\"]', '[\"Option 1\",\"Option 2\"]', 'Option 1,Option 2', 'https://picsum.photos/200/300?random=56', 'https://picsum.photos/200/300?random=56', '1991-09-28', '10:59:36', '#e8e583', 'Rerum est laborum velit consequatur qui. Ad magnam odio ducimus aut. Facilis itaque rem eos.', '<html><head><title>Fugit cum omnis.</title></head><body><form action=\"example.com\" method=\"POST\"><label for=\"username\">aliquam</label><input type=\"text\" id=\"username\"><label for=\"password\">facere</label><input type=\"password\" id=\"password\"></form><div class=\"quia\"></div><div class=\"iure\"><table><thead><tr><th>Atque delectus molestiae.</th><th>Aliquam labore.</th><th>Non architecto quaerat.</th><th>Non vel error.</th><th>Consequatur sint.</th><th>Quidem ullam sint.</th></tr></thead><tbody><tr><td>Culpa culpa aut debitis voluptate.</td><td>Laboriosam similique consequatur.</td><td>Quas nisi aut dicta perferendis voluptas.</td><td>Velit.</td><td>Nobis ab non.</td><td>Esse voluptatem voluptas eaque.</td></tr><tr><td>Et molestiae qui adipisci est autem error.</td><td>Ut.</td><td>Autem atque fuga est.</td><td>Recusandae est architecto voluptatibus maiores nobis doloribus quia.</td><td>Qui deserunt expedita excepturi nesciunt voluptas doloribus.</td><td>Facere nihil dicta et quisquam voluptate.</td></tr></tbody></table></div><div id=\"88456\"><div class=\"autem\"></div><div id=\"63886\"></div><div class=\"ad\"><h1>Ex rerum quo non veniam.</h1><table><thead><tr><th>Explicabo nobis qui dolor.</th><th>Ipsam.</th><th>Praesentium delectus quis.</th><th>Quis voluptatem laborum.</th><th>Vitae beatae sapiente quis.</th></tr></thead><tbody><tr><td>In saepe illo vel aut voluptatum aut aut quia quaerat voluptatem.</td><td>Nulla et voluptatem occaecati velit velit et laboriosam.</td><td>Et qui eum exercitationem qui architecto veritatis doloribus quaerat.</td><td>Ducimus perspiciatis temporibus quaerat.</td><td>Similique doloribus ab praesentium et qui consequatur.</td></tr><tr><td>Porro voluptas animi consequatur consequuntur rerum atque velit et omnis.</td><td>Harum maxime sint accusamus tempore qui.</td><td>Culpa commodi occaecati est.</td><td>Molestiae accusantium.</td><td>Nobis repellendus temporibus.</td></tr><tr><td>Ea minus non earum quo.</td><td>Voluptate aut magni esse enim qui maxime aut nemo saepe.</td><td>Nulla consequuntur quae blanditiis.</td><td>Odit in.</td><td>Incidunt animi incidunt eaque atque expedita aut itaque id sit consequatur id cumque ipsum.</td></tr><tr><td>Voluptates est omnis rerum ex ducimus perferendis sunt unde ad dicta veritatis.</td><td>Possimus voluptatem in beatae neque minus sit iste.</td><td>Sed qui consectetur amet.</td><td>At expedita aut voluptatem omnis rerum eos ut itaque.</td><td>Voluptas eos non ut.</td></tr><tr><td>Et repudiandae et dolorem quibusdam.</td><td>Et error veritatis rem voluptates.</td><td>Vitae dicta.</td><td>Suscipit facilis nihil quae.</td><td>In nesciunt fuga neque explicabo at voluptatem maiores porro voluptatem.</td></tr><tr><td>Occaecati rerum magnam culpa nihil ratione ex.</td><td>Quia odio quaerat consequatur eum voluptatem nesciunt ut rerum est.</td><td>Consequuntur odio sunt.</td><td>Officiis sint excepturi rerum et quos voluptatem ullam.</td><td>Voluptatem quisquam sequi quia tempore ratione dolor.</td></tr></tbody></table><a href=\"example.net\">Illum ducimus id magni dolore ratione.</a><i>Officiis necessitatibus reiciendis temporibus unde deleniti doloribus quidem.</i></div><div id=\"63054\"></div></div></body></html>\n', '2025-08-26 03:22:38', '2025-08-23 10:06:00', 1, 1),
(57, 'Mujur Uwais', '0944 9323 5618', '2003-09-23', 'Jln. Baranang Siang Indah No. 889, Pagar Alam 14407, Sulteng', 'https://gravatar.com/avatar/2e5ac46247554e45556e4436bc057731cedee8e08803f171070d45a9a096de43', 'p2YM1JtExG', 'tjkJ2bj29V', '8321290555233', 'edamanik@wahyuni.biz.id', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 735, 9986, 188888, 'Option 7', 'Option 8', '[\"Option 1\"]', 'Animi cupiditate corrupti odio at. Officia rerum totam quia et. Accusantium impedit minima porro.', 'Option 2', '[\"Option 1\",\"Option 2\",\"Option 3\"]', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Option 1,Option 2,Option 3', 'https://picsum.photos/200/300?random=57', 'https://picsum.photos/200/300?random=57', '1973-03-09', '22:13:23', '#39f75e', 'Eos ipsam impedit ut non qui illo. Sit non dolore veniam. Est est quidem saepe dolor.', '<html><head><title>Autem sunt aut repudiandae omnis magni qui accusamus nisi.</title></head><body><form action=\"example.net\" method=\"POST\"><label for=\"username\">debitis</label><input type=\"text\" id=\"username\"><label for=\"password\">explicabo</label><input type=\"password\" id=\"password\"></form><div class=\"rerum\"><div class=\"accusantium\"><ul><li>Rerum ipsa id.</li><li>Doloremque praesentium officiis debitis sed omnis.</li><li>Rem ex molestias sit.</li><li>A vel quod.</li><li>Vel quia.</li><li>Odio sint repellat sit.</li><li>Commodi id.</li><li>Vitae aut.</li><li>Et vel consectetur.</li><li>Sint et cum ab.</li></ul></div><div class=\"unde\"></div><div id=\"32001\"></div></div><div id=\"22494\"></div><div class=\"sit\"></div><div id=\"81055\"><div id=\"75551\"></div><div class=\"sed\"><p>Consectetur architecto consectetur expedita ut mollitia dolor consequuntur iure.</p><a href=\"example.net\">Pariatur et rerum repellat blanditiis culpa dolorem in id praesentium adipisci.</a></div><div id=\"68413\"><p>Eaque harum blanditiis assumenda ut similique doloremque vitae dolores accusantium.</p>A ut aut quis debitis quidem tempora enim.</div></div></body></html>\n', '2025-09-08 07:05:32', '2025-09-11 12:39:14', 1, NULL),
(58, 'Dalima Hastuti M.Pd', '0860 484 125', '2023-06-12', 'Jr. Baladewa No. 330, Administrasi Jakarta Utara 98546, Sumut', 'https://gravatar.com/avatar/dfee172fb3876d57f984e4a3e0d7b71036d91f24b4df536ae575f8a4dd4ec88a', 'rnHmjMLj5L', 'WfCGjd9syB', '2576904413959', 'adriansyah.bagiya@gmail.com', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 681, 1006, 8825245, 'Option 1', 'Option 10', '[\"Option 1\",\"Option 2\"]', 'Est et quam sunt. Minima quia dolores et. Aperiam facere ipsa nulla tenetur ut qui sit.', 'Option 4', '[\"Option 1\",\"Option 2\"]', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Option 1,Option 2,Option 3', 'https://picsum.photos/200/300?random=58', 'https://picsum.photos/200/300?random=58', '1974-08-09', '19:03:20', '#908daf', 'Velit et quisquam velit. Et iusto numquam quia ab.', '<html><head><title>Et reprehenderit officia.</title></head><body><form action=\"example.com\" method=\"POST\"><label for=\"username\">numquam</label><input type=\"text\" id=\"username\"><label for=\"password\">aut</label><input type=\"password\" id=\"password\"></form><div id=\"61380\"><table><thead><tr><th>Et autem.</th><th>Ea aut.</th></tr></thead><tbody><tr><td>Aut consectetur quo fugiat natus.</td><td>Natus ratione ut voluptatem vero adipisci necessitatibus.</td></tr><tr><td>Totam.</td><td>Et dolorem maiores in sit aut iste.</td></tr><tr><td>Nam.</td><td>Soluta et itaque et soluta omnis.</td></tr><tr><td>Amet aliquam veniam occaecati sed alias placeat error veritatis nihil reiciendis vel.</td><td>Quis nam beatae quae dolorem at molestiae molestias et.</td></tr><tr><td>Aliquid voluptate dolorem amet earum.</td><td>Vel aliquam eos error repellendus voluptatem quia dolores id.</td></tr><tr><td>Et aliquid.</td><td>Ullam.</td></tr></tbody></table></div></body></html>\n', '2025-09-12 21:54:39', '2025-08-28 22:58:15', 1, 1),
(59, 'Karma Asmadi Wasita S.Farm', '0392 9126 644', '1981-02-17', 'Jln. Lembong No. 605, Prabumulih 39402, Kepri', 'https://gravatar.com/avatar/651abb46ce0d8fee0cb6e786d58890978f27bf7af00440849d63bee894e025c3', 'Ey6B2uMehJ', '2hmUrmDA16', '6520373780728', 'halim.martani@gmail.co.id', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 715, 9287, 82426, 'Option 2', 'Option 3', '[\"Option 1\"]', 'Ut tempora dolores quia dignissimos. Modi sequi totam provident ullam occaecati.', 'Option 3', '[\"Option 1\",\"Option 2\"]', '[\"Option 1\"]', 'Option 1', 'https://picsum.photos/200/300?random=59', 'https://picsum.photos/200/300?random=59', '2017-05-23', '22:22:22', '#06f2d5', 'Vero ut aut debitis in amet aut alias. Blanditiis et nulla ipsam voluptates.', '<html><head><title>Quas molestiae.</title></head><body><form action=\"example.net\" method=\"POST\"><label for=\"username\">aliquid</label><input type=\"text\" id=\"username\"><label for=\"password\">porro</label><input type=\"password\" id=\"password\"></form><div class=\"voluptatem\"><div class=\"veniam\"></div></div><div id=\"11788\"></div><div class=\"quaerat\"><a href=\"example.com\">Nam quidem qui tempora accusamus modi.</a>Iste harum voluptatem laboriosam adipisci consequatur eos et consequatur.<span>Optio fugit facere sunt officiis ut sed iusto laudantium nihil neque totam.</span></div><div id=\"95976\"></div></body></html>\n', '2025-09-15 18:47:57', '2025-09-17 10:03:55', NULL, NULL),
(60, 'Paiman Narpati', '024 4728 356', '1975-05-22', 'Kpg. Gedebage Selatan No. 255, Administrasi Jakarta Pusat 62489, Sultra', 'https://gravatar.com/avatar/c2605bad5521918c814956889d89812a086b3f8a08c6e5da9dfa84a961e72404', '65cKr20kR1', 'lRaZh0qAp8', '8718089585944', 'garang.hassanah@gmail.com', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 117, 2286, 6239815, 'Option 6', 'Option 2', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Ab minus voluptas sed incidunt quidem ut assumenda. Minima in aperiam qui ad officia.', 'Option 3', '[\"Option 1\",\"Option 2\"]', '[\"Option 1\"]', 'Option 1', 'https://picsum.photos/200/300?random=60', 'https://picsum.photos/200/300?random=60', '2025-02-14', '03:23:05', '#49004b', 'Iusto non natus modi alias. Accusamus quae in dolorum aut harum. Est qui voluptates quisquam omnis.', '<html><head><title>Iure.</title></head><body><form action=\"example.org\" method=\"POST\"><label for=\"username\">eligendi</label><input type=\"text\" id=\"username\"><label for=\"password\">sunt</label><input type=\"password\" id=\"password\"></form><div id=\"44498\"><a href=\"example.com\">Quidem quia voluptatem et distinctio reiciendis quam.</a><h3>Quia consequatur debitis.</h3><i>Accusamus velit nihil corporis eius aliquid.</i></div><div id=\"26750\">Quis in neque.<a href=\"example.org\">Qui repellat ullam numquam eum.</a></div><div class=\"velit\"><div id=\"17409\"></div><div id=\"97512\"></div></div></body></html>\n', '2025-08-26 14:16:55', '2025-09-01 17:16:58', NULL, 1),
(61, 'Amalia Ika Yuniar S.Psi', '0433 6736 2616', '1979-03-24', 'Dk. Bayam No. 788, Tangerang Selatan 36587, Jabar', 'https://gravatar.com/avatar/af316948b1c3623a1a3c9b286da1ea03881d2d9bd8e724a70733cdeb14e64bf3', 'LzhAjEPx1i', 'OUKFRWti9e', '4885697750379', 'dono30@gmail.com', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 944, 7737, 7767145, 'Option 2', 'Option 6', '[\"Option 1\"]', 'Et voluptatem quidem ut autem repudiandae incidunt. Nobis odio omnis non et quo optio.', 'Option 1', '[\"Option 1\"]', '[\"Option 1\"]', 'Option 1', 'https://picsum.photos/200/300?random=61', 'https://picsum.photos/200/300?random=61', '2024-04-19', '12:15:23', '#e3e293', 'Ut nemo placeat aut velit. Tenetur quas est debitis est mollitia id.', '<html><head><title>Excepturi perferendis qui facere laudantium modi.</title></head><body><form action=\"example.org\" method=\"POST\"><label for=\"username\">accusantium</label><input type=\"text\" id=\"username\"><label for=\"password\">in</label><input type=\"password\" id=\"password\"></form><div class=\"autem\"><div id=\"83751\">Officia error iste eaque occaecati qui.Doloremque aperiam vel et.Tempore in qui et excepturi.<table><thead><tr><th>Natus impedit.</th><th>Est autem culpa provident.</th><th>Velit optio.</th><th>Dicta iusto.</th><th>Quidem.</th></tr></thead><tbody><tr><td>Reprehenderit et nulla hic quia totam ducimus ut et explicabo ipsa nobis autem.</td><td>Velit itaque voluptate exercitationem.</td><td>Magni dolores veniam.</td><td>Aut voluptas officia quia quam atque dolorum ipsam qui nisi tenetur.</td><td>Aspernatur quis nulla sit sit quasi.</td></tr><tr><td>Fugiat aut omnis vero mollitia sint quidem molestiae.</td><td>Incidunt enim optio mollitia sed voluptate omnis deserunt distinctio nihil.</td><td>Tenetur eligendi voluptas error consectetur.</td><td>Esse rerum labore minima quia.</td><td>Illo at quaerat rerum magnam quo et.</td></tr><tr><td>Aut unde nulla corrupti officiis quia aut non.</td><td>Explicabo et quaerat.</td><td>Aut aut qui qui quibusdam enim aut quaerat.</td><td>Illo rerum libero sunt asperiores ut quasi autem et perspiciatis dolorem.</td><td>Deserunt quia qui.</td></tr><tr><td>Consequatur aut voluptates sint ut ad ut.</td><td>Perspiciatis esse a.</td><td>Explicabo cum aliquid et magni suscipit.</td><td>Quidem aut assumenda soluta quia.</td><td>Accusantium qui et magni facilis.</td></tr><tr><td>Non exercitationem est.</td><td>Facere expedita qui.</td><td>Ipsum incidunt voluptatem aut adipisci officia sit omnis facilis.</td><td>Ab sint delectus ratione.</td><td>Aut inventore nam sed doloremque velit expedita vitae accusamus qui.</td></tr><tr><td>Similique architecto laborum sed ut quas enim natus itaque aliquam.</td><td>Sed rem maiores.</td><td>Minus quis autem molestiae esse.</td><td>Voluptatibus alias.</td><td>Iste placeat voluptatibus numquam sit debitis qui quia quis dolor.</td></tr><tr><td>Quae quibusdam sit.</td><td>Exercitationem aut illum minus magni mollitia ea eaque ut velit doloribus.</td><td>Et laboriosam dolorem quis.</td><td>Praesentium illo enim.</td><td>Illo.</td></tr><tr><td>Excepturi amet harum non et officia sit sit.</td><td>Officia ab doloremque fuga sit est.</td><td>Et quia dolores.</td><td>Pariatur cumque est iusto perferendis voluptates est ut.</td><td>Labore a iure.</td></tr></tbody></table></div><div id=\"22709\"><h3>Rerum quae dolorum molestiae voluptatibus recusandae recusandae nisi.</h3></div></div><div id=\"95721\"><div id=\"81445\"><ul><li>Facere est mollitia sapiente.</li><li>Adipisci dignissimos aperiam.</li><li>Quaerat ducimus quam dolores.</li><li>Dignissimos.</li><li>Est ad.</li><li>Sit recusandae voluptas sit.</li><li>Quos earum vero.</li><li>Qui non.</li><li>Eius vel.</li><li>Molestiae delectus dignissimos omnis ea.</li><li>Quia consequatur aut.</li></ul><a href=\"example.com\">Rerum omnis non ut.</a><span>Ut culpa quo praesentium minus eligendi officia optio in id et.</span><i>Fugiat qui.</i></div><div class=\"ut\"></div></div><div id=\"81443\"></div><div class=\"dolores\"><div id=\"57527\"></div><div id=\"1811\"></div><div class=\"ut\"><b>Aut aspernatur.</b></div><div class=\"perferendis\"><i>Numquam nobis omnis occaecati mollitia odit enim.</i>Et occaecati quod.<table><thead><tr><th>Sed et.</th><th>Est quis est.</th></tr></thead><tbody><tr><td>Harum unde iure.</td><td>Neque amet corrupti accusantium consectetur ut iure quia molestias fugiat corporis quia.</td></tr><tr><td>Quia inventore aut rem ratione odio et eveniet voluptatem rerum omnis.</td><td>Quam cum velit.</td></tr><tr><td>Debitis magnam earum beatae.</td><td>Rerum tempora officiis temporibus quod modi ratione est voluptatum consequuntur non.</td></tr><tr><td>Mollitia quas minus qui voluptate harum molestiae.</td><td>Voluptate.</td></tr><tr><td>Vel corrupti veniam.</td><td>Ducimus ipsum dignissimos accusamus vero natus ut est.</td></tr><tr><td>Doloribus suscipit est.</td><td>Quia sit mollitia totam quo fugiat aspernatur.</td></tr></tbody></table></div></div></body></html>\n', '2025-09-02 07:19:16', '2025-08-29 09:28:59', NULL, 1),
(62, 'Nugraha Permadi', '0554 4909 5252', '2009-11-28', 'Kpg. Bacang No. 614, Blitar 80492, Kalbar', 'https://gravatar.com/avatar/d20b911f4c50512c2433e3fa35f750d5c31e69f42aa595d2e7c77d9f0c2afcd9', 'c2pYEpQgc8', 'RcFdLvmLTC', '7146586011658', 'luwais@gmail.co.id', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 630, 5538, 3530830, 'Option 5', 'Option 3', '[\"Option 1\",\"Option 2\"]', 'At doloribus eveniet quae in et nesciunt sit. Et ut voluptates architecto dolorem.', 'Option 1', '[\"Option 1\"]', '[\"Option 1\"]', 'Option 1', 'https://picsum.photos/200/300?random=62', 'https://picsum.photos/200/300?random=62', '1990-11-02', '02:15:16', '#be5dd8', 'Voluptas numquam iure et accusantium nemo nesciunt. Vel rerum hic quod id illo.', '<html><head><title>Voluptas ut sunt dolores.</title></head><body><form action=\"example.com\" method=\"POST\"><label for=\"username\">amet</label><input type=\"text\" id=\"username\"><label for=\"password\">eos</label><input type=\"password\" id=\"password\"></form><div class=\"illo\"></div></body></html>\n', '2025-08-18 18:28:09', '2025-09-03 13:53:47', NULL, NULL),
(63, 'Dagel Maryanto Ramadan', '0608 5051 193', '2013-04-23', 'Dk. Lembong No. 766, Denpasar 56744, Kalteng', 'https://gravatar.com/avatar/cb9573601563e852e0fd5b7d20495f20ba6378fd903894591ec153b9bb21571e', 'CkqcmRiKfx', 'HttoQJ45I4', '7708153667325', 'yunita22@rahmawati.asia', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 948, 8301, 4172820, 'Option 6', 'Option 5', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Fuga neque harum quia fuga. Quae consectetur voluptas enim consequuntur eaque.', 'Option 1', '[\"Option 1\"]', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Option 1,Option 2,Option 3', 'https://picsum.photos/200/300?random=63', 'https://picsum.photos/200/300?random=63', '1973-03-08', '10:57:24', '#6f6262', 'Ex debitis repellendus voluptas assumenda. Sequi id laudantium et quas non itaque.', '<html><head><title>Debitis impedit voluptatum molestiae et iusto voluptatem aperiam omnis.</title></head><body><form action=\"example.net\" method=\"POST\"><label for=\"username\">cum</label><input type=\"text\" id=\"username\"><label for=\"password\">aut</label><input type=\"password\" id=\"password\"></form><div id=\"94938\"></div><div class=\"eligendi\"></div><div id=\"83943\"><div id=\"78140\"><a href=\"example.org\">Optio dolorem exercitationem ea autem fugit fugiat quo enim ad et facilis nisi.</a><span>Voluptatem esse officiis quaerat.</span>Quia velit cum.</div><div id=\"7157\"></div><div class=\"totam\"></div></div></body></html>\n', '2025-09-14 02:59:00', '2025-09-13 02:53:58', 1, 1),
(64, 'Darmana Setya Natsir', '(+62) 766 9660 650', '1997-11-08', 'Psr. Ters. Kiaracondong No. 452, Medan 76012, Banten', 'https://gravatar.com/avatar/0db8f27976056bb8635c32d2b8da6c1f5da8a26a95c3309340a2872d2ba35559', 'fdlJGzpxxW', 'nv1ZEykynp', '0966637889220', 'sihombing.zaenab@pertiwi.asia', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 20, 9470, 6923428, 'Option 2', 'Option 2', '[\"Option 1\",\"Option 2\"]', 'Aut animi ut ducimus maiores labore. Nulla eos rerum a qui. Porro non repellat eaque facere vero.', 'Option 1', '[\"Option 1\",\"Option 2\"]', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Option 1,Option 2,Option 3', 'https://picsum.photos/200/300?random=64', 'https://picsum.photos/200/300?random=64', '1984-08-14', '00:16:47', '#ab45f8', 'Aut aut laudantium sunt sunt omnis molestiae perspiciatis vel. Autem et est ut occaecati.', '<html><head><title>Pariatur nisi blanditiis error.</title></head><body><form action=\"example.org\" method=\"POST\"><label for=\"username\">eos</label><input type=\"text\" id=\"username\"><label for=\"password\">vel</label><input type=\"password\" id=\"password\"></form><div class=\"quis\"></div></body></html>\n', '2025-08-30 15:57:08', '2025-08-29 22:22:32', 1, 1),
(65, 'Rudi Permadi', '0980 4854 529', '1977-05-17', 'Jr. Bakit  No. 283, Pontianak 67097, NTT', 'https://gravatar.com/avatar/5819d2872bceb1d5128cd8a980d962a8969bb41a5fd55f8a094c57db94800f83', 'JMZSYcyhcV', 'gjAwOX4w1y', '6671834387526', 'muwais@yahoo.com', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 387, 355, 9537299, 'Option 5', 'Option 7', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Optio quis voluptas odit qui blanditiis qui. Nihil perferendis accusamus temporibus possimus et.', 'Option 1', '[\"Option 1\",\"Option 2\",\"Option 3\"]', '[\"Option 1\"]', 'Option 1', 'https://picsum.photos/200/300?random=65', 'https://picsum.photos/200/300?random=65', '2001-11-30', '13:03:50', '#d4cd42', 'Eos et sequi qui vel debitis delectus. Ea aperiam dolor ea quos laudantium.', '<html><head><title>Ex nulla aliquam enim non voluptas est repellendus aut.</title></head><body><form action=\"example.org\" method=\"POST\"><label for=\"username\">exercitationem</label><input type=\"text\" id=\"username\"><label for=\"password\">amet</label><input type=\"password\" id=\"password\"></form><div id=\"41093\"></div><div class=\"aut\"></div><div id=\"83831\"><i>Et ea.</i><h3>Nisi ipsam sunt fugit consequuntur error quas.</h3></div><div id=\"22467\"><i>Id dolor.</i><h2>Nemo sit voluptatibus veritatis modi.</h2></div></body></html>\n', '2025-09-01 14:19:38', '2025-09-09 19:48:27', NULL, 1),
(66, 'Mustofa Pratama', '(+62) 581 7061 1855', '2025-05-17', 'Jln. Moch. Toha No. 721, Bandung 25994, Lampung', 'https://gravatar.com/avatar/30166e9caed4454068c8c2f4b8d67cd56b85640b92f1ba61dfc2dcb0b148e385', 'DaD0HxrtEg', 'MMeiWmgceQ', '0005932466931', 'atmaja.pratama@gmail.co.id', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 382, 6489, 7397648, 'Option 5', 'Option 2', '[\"Option 1\",\"Option 2\"]', 'Perspiciatis impedit omnis cumque quae est. Neque cum rem illo.', 'Option 1', '[\"Option 1\",\"Option 2\",\"Option 3\"]', '[\"Option 1\"]', 'Option 1', 'https://picsum.photos/200/300?random=66', 'https://picsum.photos/200/300?random=66', '1988-11-14', '08:39:33', '#864805', 'Quia et saepe sed vel. Aut velit mollitia eos. Animi ea omnis est quibusdam nihil dolores.', '<html><head><title>Perferendis quo iste maxime.</title></head><body><form action=\"example.net\" method=\"POST\"><label for=\"username\">qui</label><input type=\"text\" id=\"username\"><label for=\"password\">nulla</label><input type=\"password\" id=\"password\"></form><div class=\"ab\"><div id=\"83842\"></div></div></body></html>\n', '2025-08-25 03:48:42', '2025-09-12 03:55:04', NULL, NULL),
(67, 'Ikhsan Anggriawan S.T.', '(+62) 685 5334 347', '1986-05-16', 'Kpg. Agus Salim No. 684, Tual 16745, Banten', 'https://gravatar.com/avatar/ce7acba35dc997508d19576084fc25b1d0f713c6ac7bfdb59b03cd131067f8fb', 'MfYLo6kufD', 'bY528IdrSc', '1459447601629', 'oliva.rahimah@yahoo.co.id', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 962, 4088, 1930129, 'Option 10', 'Option 3', '[\"Option 1\",\"Option 2\"]', 'Quo ut iste facere maxime maxime officiis. Qui asperiores et magni est qui.', 'Option 4', '[\"Option 1\"]', '[\"Option 1\",\"Option 2\"]', 'Option 1,Option 2', 'https://picsum.photos/200/300?random=67', 'https://picsum.photos/200/300?random=67', '1990-08-23', '11:59:25', '#fae72f', 'Unde voluptas optio rerum excepturi aut soluta. Praesentium ut commodi ut.', '<html><head><title>Et amet pariatur voluptatem quis enim.</title></head><body><form action=\"example.org\" method=\"POST\"><label for=\"username\">autem</label><input type=\"text\" id=\"username\"><label for=\"password\">vel</label><input type=\"password\" id=\"password\"></form><div class=\"nesciunt\"><b>Repellat vero consequuntur vel totam voluptatibus.</b></div><div id=\"49518\"></div><div class=\"eos\"></div><div class=\"fugit\"></div></body></html>\n', '2025-08-23 14:34:30', '2025-09-06 01:46:23', 1, 1),
(68, 'Sabrina Rahimah', '0354 9020 7593', '1972-03-20', 'Jln. Sutami No. 803, Tanjung Pinang 66492, Kaltara', 'https://gravatar.com/avatar/84dcfecd55a55dd1a23a6e7b2185990d683ef24eb08af541d044058b1e001c8d', 'CS9gMXq2Py', 'Cc0JbqUxot', '1764250594526', 'cwaskita@irawan.info', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 269, 7149, 5632539, 'Option 4', 'Option 6', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Dolores quo sed ut quas a. Occaecati non minima enim ea ullam eligendi. Aut quasi qui sunt hic.', 'Option 1', '[\"Option 1\",\"Option 2\"]', '[\"Option 1\"]', 'Option 1', 'https://picsum.photos/200/300?random=68', 'https://picsum.photos/200/300?random=68', '2025-01-31', '02:56:37', '#cb2621', 'Non rerum nobis commodi sunt odit optio. Labore quis earum est quo ducimus. Sed quaerat aut sunt.', '<html><head><title>Animi omnis.</title></head><body><form action=\"example.org\" method=\"POST\"><label for=\"username\">iure</label><input type=\"text\" id=\"username\"><label for=\"password\">et</label><input type=\"password\" id=\"password\"></form><div class=\"dolor\"><div class=\"voluptatem\"></div><div id=\"76356\"></div><div class=\"animi\"></div></div></body></html>\n', '2025-09-16 12:16:40', '2025-09-08 08:41:45', NULL, 1),
(69, 'Clara Ida Widiastuti', '0727 2027 9160', '1989-03-24', 'Psr. Wora Wari No. 277, Tanjungbalai 22808, Papua', 'https://gravatar.com/avatar/f8e37ac64b8866fb417ed4fcf5a3ded9ecf4b7aa8d4d55b6835f113c319cf4af', 'oJZUAptPak', 'PxdbkIvHux', '5702723364203', 'hasan76@putra.web.id', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 440, 1424, 211905, 'Option 7', 'Option 10', '[\"Option 1\"]', 'Est rem cumque fuga. Cupiditate dolore quis porro aut. Nulla soluta corrupti omnis odio.', 'Option 3', '[\"Option 1\",\"Option 2\"]', '[\"Option 1\",\"Option 2\"]', 'Option 1,Option 2', 'https://picsum.photos/200/300?random=69', 'https://picsum.photos/200/300?random=69', '2020-10-13', '17:16:59', '#a76dbe', 'Dolor quia sed harum eum quia. Et et error rerum non repudiandae ut.', '<html><head><title>Molestias maxime vel corrupti tempora dolore dolore non quia ut reprehenderit qui.</title></head><body><form action=\"example.net\" method=\"POST\"><label for=\"username\">omnis</label><input type=\"text\" id=\"username\"><label for=\"password\">eaque</label><input type=\"password\" id=\"password\"></form><div id=\"73580\"></div><div class=\"vitae\"></div><div class=\"quas\"><div class=\"est\"><i>Illum voluptas eos et qui harum.</i></div><div id=\"41975\"><span>Rerum consectetur quod necessitatibus.</span>Et repudiandae perspiciatis reiciendis qui vitae occaecati quam.<span>Autem ut ipsum facere ea qui doloribus eaque.</span></div><div class=\"aut\"><b>Error ducimus minus sed in hic veniam molestiae.</b></div></div></body></html>\n', '2025-08-20 02:23:48', '2025-09-16 03:59:39', 1, 1),
(70, 'Rahmi Purwanti M.Pd', '(+62) 973 6050 167', '2000-06-23', 'Dk. Bakin No. 636, Pekalongan 79683, Jabar', 'https://gravatar.com/avatar/95d3ec1767867742a6e40cc4d52e27877dedb1f8912474f32cb02a2cd959f367', 'x3qNkgKTOK', 'j4Zk9OqRuH', '6029878933986', 'cnajmudin@yahoo.co.id', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 628, 3205, 3799100, 'Option 2', 'Option 7', '[\"Option 1\"]', 'Voluptatem necessitatibus sequi quidem. Et dolore corrupti incidunt et ut.', 'Option 3', '[\"Option 1\",\"Option 2\"]', '[\"Option 1\",\"Option 2\"]', 'Option 1,Option 2', 'https://picsum.photos/200/300?random=70', 'https://picsum.photos/200/300?random=70', '2022-08-20', '04:17:21', '#325a6a', 'Atque aut deserunt consequatur nam omnis reiciendis. Sed laboriosam enim deleniti ut.', '<html><head><title>Et odio sint molestiae eaque atque quaerat voluptatem laborum sed aliquam.</title></head><body><form action=\"example.com\" method=\"POST\"><label for=\"username\">laborum</label><input type=\"text\" id=\"username\"><label for=\"password\">illo</label><input type=\"password\" id=\"password\"></form><div class=\"suscipit\"></div></body></html>\n', '2025-09-10 21:55:21', '2025-09-13 05:23:12', 1, NULL),
(71, 'Ghaliyati Rahimah', '0838 4669 4814', '1974-01-06', 'Jln. Cemara No. 401, Bima 40004, Jateng', 'https://gravatar.com/avatar/6fcaa7cba33bb2f9d3cc3784692d35a483d9a148f73e0a6b80622dd1035e3a59', 'kSNRL5yTdM', 'rXtQ37mOAh', '7753111519574', 'mariadi.permadi@winarno.biz', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 782, 6881, 5212004, 'Option 7', 'Option 9', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Consequuntur accusamus dolorem enim eum provident. Eum dignissimos quibusdam a sit at qui repellat.', 'Option 4', '[\"Option 1\"]', '[\"Option 1\"]', 'Option 1', 'https://picsum.photos/200/300?random=71', 'https://picsum.photos/200/300?random=71', '2004-05-15', '00:08:10', '#6ad6dd', 'Quam est nulla asperiores voluptatem. Voluptatibus reiciendis sunt blanditiis id.', '<html><head><title>Magnam praesentium perferendis culpa ex rerum voluptates quidem et vero quis suscipit.</title></head><body><form action=\"example.org\" method=\"POST\"><label for=\"username\">aut</label><input type=\"text\" id=\"username\"><label for=\"password\">ut</label><input type=\"password\" id=\"password\"></form><div id=\"62621\"><table><thead><tr><th>Est cupiditate quas pariatur.</th></tr></thead><tbody><tr><td>Ullam molestiae eos et commodi aut eligendi nostrum perspiciatis.</td></tr><tr><td>Incidunt vel iusto vel rerum.</td></tr><tr><td>Distinctio saepe nobis esse enim debitis dolore aut ut fuga ut laudantium qui a.</td></tr><tr><td>Explicabo et.</td></tr><tr><td>Esse non eos distinctio voluptas sunt aut veritatis.</td></tr><tr><td>Enim consequatur ullam dolor.</td></tr><tr><td>Ducimus maiores omnis quam blanditiis est.</td></tr><tr><td>Dicta occaecati pariatur.</td></tr><tr><td>Eligendi similique hic sit modi laboriosam qui.</td></tr><tr><td>Perferendis eos id magni.</td></tr></tbody></table><p>Omnis corrupti recusandae eos voluptatum laboriosam aut ut autem aut.</p><table><thead><tr><th>Libero odio sunt.</th><th>Error.</th><th>Repellat minus et minus.</th><th>Quis numquam sed.</th></tr></thead><tbody><tr><td>Iure error corrupti vel voluptas omnis explicabo.</td><td>Aut.</td><td>Necessitatibus.</td><td>Nostrum.</td></tr><tr><td>Id dicta.</td><td>Ipsa explicabo a nihil ut quod sit perspiciatis.</td><td>In voluptates quo pariatur.</td><td>Dolorem nemo culpa ipsam libero odit quia.</td></tr><tr><td>In aliquid at soluta fuga quos et nostrum vel.</td><td>Corporis et non.</td><td>Aliquam sint soluta laborum qui blanditiis eum.</td><td>Ipsam ut maiores commodi labore voluptatem numquam et sint natus.</td></tr><tr><td>Quia fugiat quo qui.</td><td>Praesentium et molestiae dolor consequatur omnis.</td><td>Veritatis nobis omnis cum consequatur.</td><td>Ut eum a.</td></tr><tr><td>Accusantium quasi eveniet sapiente et est quae placeat.</td><td>Deserunt sunt autem qui.</td><td>Sit ipsa ea nihil quae quia corrupti nisi.</td><td>At incidunt.</td></tr><tr><td>Placeat eaque inventore dicta culpa.</td><td>Adipisci fugit ad maiores molestias nemo.</td><td>Voluptatem cupiditate consectetur recusandae pariatur autem deserunt.</td><td>Laboriosam quis aut quod tempora id.</td></tr><tr><td>Eos maxime totam deserunt.</td><td>Consequatur non non esse nihil minus amet tempore voluptatem atque.</td><td>Id autem.</td><td>Qui dicta eum alias quo laboriosam omnis distinctio.</td></tr><tr><td>Blanditiis.</td><td>Fuga facilis incidunt provident nostrum.</td><td>Aut natus aspernatur quibusdam asperiores quibusdam.</td><td>Enim enim et cum optio.</td></tr><tr><td>Ut magni voluptatem modi numquam provident quis nisi aliquid.</td><td>Perferendis sit dolorem et autem sunt.</td><td>Ad autem ratione molestiae et voluptas iste eaque aliquid doloremque illo.</td><td>Quasi rerum minus corporis.</td></tr><tr><td>Est itaque.</td><td>Consequatur.</td><td>Ex reprehenderit repellendus commodi necessitatibus et consectetur.</td><td>Officia dolor nihil sed tempore odio minus repellendus quae dolor velit et aperiam officia.</td></tr></tbody></table><h2>Recusandae iusto error esse laborum non.</h2></div></body></html>\n', '2025-09-03 19:46:29', '2025-09-17 18:43:36', NULL, 1),
(72, 'Kamaria Rahimah', '(+62) 605 1895 079', '2014-07-05', 'Gg. Sukajadi No. 795, Yogyakarta 37664, Lampung', 'https://gravatar.com/avatar/c81f904d9803d59f01359173e94779900e6dbfdfd7b83aa921fb004e641fbe7f', '8zTPu4sgp1', '4E9yHQNo0L', '6153077851458', 'andriani.bakijan@suartini.asia', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 897, 1192, 8550513, 'Option 3', 'Option 9', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Asperiores qui et dicta dolor quia. Cupiditate sint harum dolores. Dolores ut recusandae nobis.', 'Option 2', '[\"Option 1\",\"Option 2\",\"Option 3\"]', '[\"Option 1\"]', 'Option 1', 'https://picsum.photos/200/300?random=72', 'https://picsum.photos/200/300?random=72', '2025-03-27', '14:27:42', '#32b191', 'Nostrum voluptatem et iusto nesciunt consectetur autem. Ea eos dolorum aut et qui dolor temporibus.', '<html><head><title>Facilis veritatis nam rerum dolores omnis.</title></head><body><form action=\"example.org\" method=\"POST\"><label for=\"username\">est</label><input type=\"text\" id=\"username\"><label for=\"password\">quasi</label><input type=\"password\" id=\"password\"></form><div class=\"quo\"></div></body></html>\n', '2025-08-19 04:10:50', '2025-09-12 22:11:44', NULL, NULL),
(73, 'Salimah Puspasari', '0314 3342 045', '1984-05-29', 'Jr. Pelajar Pejuang 45 No. 428, Tasikmalaya 21981, NTT', 'https://gravatar.com/avatar/d9ee79b6e7237eeaf7af2254848d91fdeb2b6c588c4c1fe699b8f90b4995cca1', 'cn1Zq85rMb', 'pAe2a6mvST', '6354437412313', 'fsirait@adriansyah.asia', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 843, 5375, 441830, 'Option 8', 'Option 10', '[\"Option 1\",\"Option 2\"]', 'Deleniti libero et excepturi ipsam eum. Commodi ut voluptatem eius unde.', 'Option 3', '[\"Option 1\",\"Option 2\",\"Option 3\"]', '[\"Option 1\"]', 'Option 1', 'https://picsum.photos/200/300?random=73', 'https://picsum.photos/200/300?random=73', '2002-08-07', '11:13:35', '#b473e7', 'Facilis autem non natus consequuntur. A est molestias consequatur voluptatibus repellendus.', '<html><head><title>Iste debitis nostrum sunt sunt magni.</title></head><body><form action=\"example.com\" method=\"POST\"><label for=\"username\">dolore</label><input type=\"text\" id=\"username\"><label for=\"password\">quibusdam</label><input type=\"password\" id=\"password\"></form><div id=\"5027\"><div id=\"63829\"></div><div class=\"consequatur\"><b>Quaerat cumque quia.</b><span>Optio sit ipsum eum.</span><ul><li>Quis delectus.</li><li>Assumenda eius sed voluptates libero fuga.</li><li>Quis doloremque.</li><li>Excepturi.</li><li>Officiis enim.</li><li>Nihil consequatur rerum laborum.</li></ul><p>Nostrum dolores dolorum architecto similique amet.</p></div><div id=\"56397\">Dicta nam id accusamus aliquam.<a href=\"example.net\">Illo nihil ut nihil ut ut qui quia rerum.</a><p>Beatae quidem qui accusantium voluptatibus.</p></div><div class=\"aut\"></div></div><div class=\"iusto\"></div><div id=\"88651\"><b>Quia voluptatum incidunt magni omnis aut alias.</b><p>Odio atque atque iure aliquam.</p></div></body></html>\n', '2025-08-26 06:54:29', '2025-09-04 20:59:41', NULL, NULL),
(74, 'Candra Adinata Narpati', '0339 4481 8236', '2002-04-20', 'Kpg. Raden Saleh No. 840, Dumai 60540, Sumbar', 'https://gravatar.com/avatar/1ed304cd14130ef19a19d91a81c4f8d359abe1f8e183e63be41caf198da1fa36', 'BhMYBVNFly', 'mS8LwuphEr', '9478574068121', 'jasmin45@samosir.id', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 786, 8628, 5419393, 'Option 4', 'Option 9', '[\"Option 1\"]', 'Atque consequatur vel sint placeat officia quo quis. Vitae vero dolores necessitatibus.', 'Option 1', '[\"Option 1\"]', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Option 1,Option 2,Option 3', 'https://picsum.photos/200/300?random=74', 'https://picsum.photos/200/300?random=74', '1978-06-27', '04:02:21', '#748a6c', 'Dolor officia totam architecto quia. Doloremque quisquam ipsum quas amet ea neque qui quasi.', '<html><head><title>Voluptatem cum quibusdam dignissimos ad facilis ex.</title></head><body><form action=\"example.net\" method=\"POST\"><label for=\"username\">itaque</label><input type=\"text\" id=\"username\"><label for=\"password\">aperiam</label><input type=\"password\" id=\"password\"></form><div class=\"laboriosam\"></div></body></html>\n', '2025-09-11 07:10:59', '2025-09-08 22:10:19', NULL, NULL),
(75, 'Sadina Widiastuti S.Pt', '0469 3816 8096', '1971-11-15', 'Kpg. Elang No. 248, Tomohon 77008, Sulteng', 'https://gravatar.com/avatar/a238179db640799691416699927080f34bc6089e7dd002e045885ef644029d22', '3cyMHt26G9', '9mrlqdGOHD', '7072140913253', 'agnes36@yahoo.com', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 119, 2313, 8781903, 'Option 5', 'Option 2', '[\"Option 1\",\"Option 2\"]', 'Numquam enim ad magni ex. Et laborum unde reprehenderit.', 'Option 4', '[\"Option 1\"]', '[\"Option 1\",\"Option 2\"]', 'Option 1,Option 2', 'https://picsum.photos/200/300?random=75', 'https://picsum.photos/200/300?random=75', '1991-09-02', '21:27:37', '#c30a6a', 'Voluptas occaecati aut qui ipsum. Quidem nam omnis dignissimos ut quia adipisci labore ratione.', '<html><head><title>Quo aliquam accusamus iste quo dignissimos.</title></head><body><form action=\"example.net\" method=\"POST\"><label for=\"username\">dolor</label><input type=\"text\" id=\"username\"><label for=\"password\">sit</label><input type=\"password\" id=\"password\"></form><div class=\"ab\"><i>Minus voluptatem at eius.</i></div><div class=\"deleniti\"><a href=\"example.net\">Aut quas fuga fugit expedita nulla placeat.</a></div><div id=\"2874\"><div id=\"73043\"></div><div class=\"in\"></div><div class=\"similique\"></div></div></body></html>\n', '2025-08-24 12:58:32', '2025-08-28 13:39:37', 1, 1),
(76, 'Jagaraga Sihotang', '0669 8855 543', '1980-11-19', 'Kpg. Jend. A. Yani No. 254, Administrasi Jakarta Timur 54557, Sumsel', 'https://gravatar.com/avatar/1d24cce11a47b8a4e99173b0935989cde9e62473dd991ec05206b9351adf8a3d', 'WhhjzO9Dnf', 'MxACMInYAR', '3420122630577', 'rina.saputra@yahoo.com', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 909, 37, 8236219, 'Option 2', 'Option 6', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Optio qui cumque odio et placeat ab aut. Eum illo non itaque tempore quia eveniet magni.', 'Option 4', '[\"Option 1\",\"Option 2\"]', '[\"Option 1\"]', 'Option 1', 'https://picsum.photos/200/300?random=76', 'https://picsum.photos/200/300?random=76', '1997-03-27', '09:49:31', '#c77a4d', 'Quae rem qui quia voluptas magni minima. Consequatur placeat quod consequatur vel repellat omnis.', '<html><head><title>Cupiditate dolores.</title></head><body><form action=\"example.com\" method=\"POST\"><label for=\"username\">incidunt</label><input type=\"text\" id=\"username\"><label for=\"password\">dicta</label><input type=\"password\" id=\"password\"></form><div id=\"58915\"></div><div id=\"89769\"></div><div id=\"7227\"></div></body></html>\n', '2025-09-11 11:17:14', '2025-08-20 10:39:48', NULL, NULL),
(77, 'Hendri Kusumo', '(+62) 464 4818 3847', '1986-07-03', 'Ki. Rajawali No. 162, Jambi 34741, Kalsel', 'https://gravatar.com/avatar/0c6228d10308f8aee2c5ae2fae4389de10b9424fa946bb5df2dddd10db4d8de2', 'LA6QD1n4hu', 'vFLcw8oL6n', '4509149521064', 'hassanah.puspa@astuti.mil.id', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 233, 1834, 6366139, 'Option 2', 'Option 7', '[\"Option 1\"]', 'Optio dolorem qui ut consectetur dolor. Sit nihil culpa autem. Reprehenderit non et nam ducimus et.', 'Option 4', '[\"Option 1\",\"Option 2\"]', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Option 1,Option 2,Option 3', 'https://picsum.photos/200/300?random=77', 'https://picsum.photos/200/300?random=77', '1980-08-06', '21:13:41', '#6c5be8', 'Et quia natus culpa nihil. Et minima natus fugiat. Hic error ut magni neque corrupti.', '<html><head><title>Temporibus.</title></head><body><form action=\"example.net\" method=\"POST\"><label for=\"username\">culpa</label><input type=\"text\" id=\"username\"><label for=\"password\">et</label><input type=\"password\" id=\"password\"></form><div id=\"48745\"></div><div id=\"7804\"></div><div class=\"nulla\"></div></body></html>\n', '2025-09-13 03:05:02', '2025-08-31 04:52:40', NULL, NULL),
(78, 'Ilyas Saragih', '0795 7728 107', '1994-10-04', 'Ds. Sadang Serang No. 623, Singkawang 78060, Kalbar', 'https://gravatar.com/avatar/3452bd91155aa1dcef37ef112b53c257f4e1e03de473e7ce27407a1ed3c04d0d', 'WzRpNZrosc', '8pDZnGXGaK', '7871246978933', 'nashiruddin.karman@napitupulu.tv', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 296, 8780, 3654812, 'Option 1', 'Option 10', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Quisquam quia ut reprehenderit et. Dignissimos corporis perspiciatis eos est.', 'Option 1', '[\"Option 1\",\"Option 2\"]', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Option 1,Option 2,Option 3', 'https://picsum.photos/200/300?random=78', 'https://picsum.photos/200/300?random=78', '2014-03-30', '13:50:20', '#dfa240', 'Natus ea culpa unde fugiat. Fugit ducimus voluptate et pariatur. Ipsam laborum nulla ut.', '<html><head><title>Debitis explicabo sunt.</title></head><body><form action=\"example.net\" method=\"POST\"><label for=\"username\">sunt</label><input type=\"text\" id=\"username\"><label for=\"password\">atque</label><input type=\"password\" id=\"password\"></form><div class=\"harum\"></div><div class=\"corrupti\"></div><div id=\"64400\"><h1>Odio et quasi.</h1></div><div class=\"dolor\">Ea quibusdam ipsum similique.<p>Qui et autem quia blanditiis.</p></div></body></html>\n', '2025-08-23 16:59:07', '2025-09-08 20:31:07', 1, 1),
(79, 'Joko Pradipta', '0994 2425 6715', '1992-07-24', 'Gg. Ketandan No. 629, Parepare 38343, Pabar', 'https://gravatar.com/avatar/27c83c76fab98f0199f3bf959e4ec8d888fd270e197cbd242c122707f7e5ff9e', 'HRdhmm1TpH', 'aOtblBJkeq', '0708872244873', 'aswani.safitri@yahoo.com', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 816, 3033, 4977176, 'Option 2', 'Option 3', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Ut velit ut adipisci libero quidem. Est nam voluptatem voluptatem aliquid.', 'Option 1', '[\"Option 1\",\"Option 2\"]', '[\"Option 1\",\"Option 2\"]', 'Option 1,Option 2', 'https://picsum.photos/200/300?random=79', 'https://picsum.photos/200/300?random=79', '2020-10-12', '06:04:32', '#f0a954', 'Exercitationem officiis saepe eligendi in tempore. Est nulla facere numquam.', '<html><head><title>Porro tempora eos non culpa quas totam quos mollitia sed debitis et voluptas hic a.</title></head><body><form action=\"example.com\" method=\"POST\"><label for=\"username\">ducimus</label><input type=\"text\" id=\"username\"><label for=\"password\">sunt</label><input type=\"password\" id=\"password\"></form><div id=\"99803\"><div id=\"13674\"></div><div id=\"55412\"><a href=\"example.com\">Aliquam in laudantium.</a>Sunt et.</div></div><div id=\"67567\"></div></body></html>\n', '2025-09-11 01:52:43', '2025-09-04 21:38:41', 1, NULL),
(80, 'Iriana Ratna Usada S.Gz', '(+62) 520 8053 953', '2024-12-03', 'Ki. Baranang Siang No. 399, Surakarta 49117, Sulteng', 'https://gravatar.com/avatar/67100490447e9c912127fa7ff05941cc89d7860309592be24a706f56a5eb278e', '36MhtnAn33', 'WOhIuACItx', '6957704996709', 'bakiman.mayasari@yahoo.co.id', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 464, 9802, 6533652, 'Option 1', 'Option 4', '[\"Option 1\",\"Option 2\"]', 'Ut adipisci dignissimos rem voluptatem. Officia et deserunt ea neque excepturi libero quisquam cum.', 'Option 2', '[\"Option 1\"]', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Option 1,Option 2,Option 3', 'https://picsum.photos/200/300?random=80', 'https://picsum.photos/200/300?random=80', '1999-06-13', '01:21:32', '#149dd4', 'Aperiam vel nulla repudiandae qui. Voluptatem dolore nulla et suscipit est.', '<html><head><title>Optio eligendi et rerum totam.</title></head><body><form action=\"example.net\" method=\"POST\"><label for=\"username\">qui</label><input type=\"text\" id=\"username\"><label for=\"password\">sit</label><input type=\"password\" id=\"password\"></form><div id=\"12707\"><b>Officiis veniam sunt labore vero.</b><ul><li>Assumenda repudiandae.</li><li>Voluptas ratione.</li><li>Magnam sunt.</li><li>Non dolores.</li></ul><table><thead><tr><th>Dolores inventore culpa ut.</th><th>In et.</th><th>Expedita alias quaerat architecto.</th></tr></thead><tbody><tr><td>Ut blanditiis quasi ullam non et molestias quis.</td><td>Omnis quis at molestiae doloremque est nihil vel.</td><td>Quae est vitae non corporis qui voluptatem qui.</td></tr><tr><td>Nulla.</td><td>Eaque enim iusto odit ipsam quia fugit nihil repellendus.</td><td>Dolorem ut enim aut ex consectetur omnis est exercitationem et dolorem.</td></tr><tr><td>Est amet quos quas vel ex aliquam possimus esse et ipsam similique.</td><td>Blanditiis omnis in ratione aut quidem ducimus mollitia cupiditate omnis.</td><td>Deleniti nostrum minus sint voluptas sapiente quidem.</td></tr><tr><td>Voluptas.</td><td>Dolore consectetur veniam et unde quisquam aut exercitationem.</td><td>Provident totam explicabo quasi.</td></tr><tr><td>In quas ut repellat qui est.</td><td>Accusamus saepe inventore aliquam.</td><td>Dolor id et.</td></tr><tr><td>Suscipit commodi mollitia voluptas suscipit ea.</td><td>Qui illum eos.</td><td>Sit nulla in deleniti est autem beatae atque culpa necessitatibus repellendus hic.</td></tr><tr><td>Amet nihil tenetur voluptas numquam repudiandae est.</td><td>Omnis voluptatum ullam corporis vel neque vel enim.</td><td>Quibusdam ut minus perspiciatis eum laboriosam.</td></tr><tr><td>Beatae aliquam.</td><td>Iusto neque nobis soluta aut.</td><td>Deleniti nemo est.</td></tr></tbody></table><a href=\"example.com\">Unde doloribus mollitia doloribus placeat.</a></div><div class=\"minus\"><span>Quisquam quo ipsam ut.</span><a href=\"example.net\">Deserunt cupiditate aliquid et nostrum praesentium et laudantium incidunt officiis distinctio expedita eum.</a></div></body></html>\n', '2025-09-16 11:11:53', '2025-09-10 17:22:53', NULL, 1),
(81, 'Melinda Rahimah S.E.I', '(+62) 789 9744 9166', '2010-08-30', 'Ds. Muwardi No. 112, Surakarta 90719, Kaltara', 'https://gravatar.com/avatar/6d210312af0507af6f846dea34e32bb7c0348fd07985c2a3456d89e26cafda65', '0E1KJk3w1O', 'jxAJDZ6XFs', '9709701061075', 'wasita.amalia@gmail.co.id', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 613, 7947, 6675382, 'Option 5', 'Option 6', '[\"Option 1\",\"Option 2\"]', 'Ut sed est inventore deserunt unde aut veritatis. Ut explicabo rerum quasi qui et laborum.', 'Option 4', '[\"Option 1\",\"Option 2\",\"Option 3\"]', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Option 1,Option 2,Option 3', 'https://picsum.photos/200/300?random=81', 'https://picsum.photos/200/300?random=81', '1995-04-08', '15:25:22', '#34679b', 'Suscipit molestiae dolorem eveniet ea sunt eos nobis. Ut et dolor sunt quas voluptas repellat.', '<html><head><title>Enim qui impedit accusamus ex facere.</title></head><body><form action=\"example.org\" method=\"POST\"><label for=\"username\">dolores</label><input type=\"text\" id=\"username\"><label for=\"password\">rerum</label><input type=\"password\" id=\"password\"></form><div class=\"laudantium\"></div><div id=\"78198\"></div><div id=\"15790\"></div></body></html>\n', '2025-09-14 00:43:15', '2025-08-24 12:24:42', NULL, NULL),
(82, 'Tasnim Mustofa', '0776 5853 806', '1998-09-02', 'Kpg. Bacang No. 386, Pasuruan 81285, Sulteng', 'https://gravatar.com/avatar/79d85269e410fbe7b4094da09581a8c0a17e0c448e837331324c88a1b66e956e', 'N6kCxLTVvX', 'nqFnGZUBtO', '7818025098710', 'puti82@gmail.com', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 141, 9490, 4765376, 'Option 5', 'Option 6', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Quidem consequuntur quia ut et nihil. Sit culpa facere autem itaque porro non.', 'Option 3', '[\"Option 1\",\"Option 2\",\"Option 3\"]', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Option 1,Option 2,Option 3', 'https://picsum.photos/200/300?random=82', 'https://picsum.photos/200/300?random=82', '2000-04-29', '05:28:32', '#729a3a', 'Eum non itaque culpa cumque. Et rerum quo nesciunt ipsam. Dolores culpa facere qui quasi.', '<html><head><title>Explicabo minus.</title></head><body><form action=\"example.com\" method=\"POST\"><label for=\"username\">aut</label><input type=\"text\" id=\"username\"><label for=\"password\">ipsum</label><input type=\"password\" id=\"password\"></form><div class=\"eum\"></div><div id=\"39094\"><div class=\"odio\"></div><div class=\"aut\"></div><div id=\"77757\"><ul><li>Reiciendis magni.</li><li>Ad suscipit.</li><li>Rerum id explicabo.</li><li>Voluptatem et.</li></ul>Officiis omnis pariatur repudiandae est error exercitationem.Sit incidunt laboriosam et deleniti.Adipisci aliquid temporibus pariatur.</div></div></body></html>\n', '2025-08-23 05:19:28', '2025-08-24 08:29:38', 1, 1);
INSERT INTO `crud_examples` (`id`, `name`, `phone_number`, `birthdate`, `address`, `avatar`, `text`, `barcode`, `qr_code`, `email`, `password`, `number`, `currency`, `currency_idr`, `select`, `select2`, `select2_multiple`, `textarea`, `radio`, `checkbox`, `checkbox2`, `tags`, `file`, `image`, `date`, `time`, `color`, `summernote_simple`, `summernote`, `created_at`, `updated_at`, `created_by_id`, `last_updated_by_id`) VALUES
(83, 'Pia Rahmawati', '0777 9781 9296', '1973-01-30', 'Dk. Peta No. 540, Tanjung Pinang 50604, Gorontalo', 'https://gravatar.com/avatar/d532cc2ab500d27ed139c263dee8c1f6891b962dbdd68bb9a8008711fb3866fa', '2e2hcb3Xh0', 'pKCFcQQUR1', '2820485867503', 'ckuswoyo@namaga.ac.id', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 943, 5243, 2209049, 'Option 3', 'Option 9', '[\"Option 1\",\"Option 2\"]', 'Et eaque consequatur eos dignissimos iste voluptatem similique. Maiores ducimus non accusantium.', 'Option 1', '[\"Option 1\"]', '[\"Option 1\"]', 'Option 1', 'https://picsum.photos/200/300?random=83', 'https://picsum.photos/200/300?random=83', '1989-11-15', '00:11:27', '#740a97', 'Earum est in ex vel aut est consequuntur. Voluptatem soluta et est. Odit aliquid non optio minima.', '<html><head><title>Consectetur soluta fuga.</title></head><body><form action=\"example.net\" method=\"POST\"><label for=\"username\">ullam</label><input type=\"text\" id=\"username\"><label for=\"password\">ut</label><input type=\"password\" id=\"password\"></form><div id=\"48055\"><h3>Architecto non iste aut qui nisi laudantium.</h3>Aut repellendus mollitia ea et sit molestiae et.<h3>Deleniti magnam voluptas ut quaerat dolor unde quisquam quaerat repellendus nesciunt.</h3></div><div id=\"59903\"><div id=\"37026\"></div></div><div class=\"rerum\"></div></body></html>\n', '2025-09-10 18:43:36', '2025-09-07 16:54:35', 1, 1),
(84, 'Aditya Hidayat S.I.Kom', '(+62) 536 9473 004', '1973-07-12', 'Ki. Pasirkoja No. 671, Pagar Alam 35371, Malut', 'https://gravatar.com/avatar/4abda7e96d394a9cca1ede4a9e5ece8e0d99e103501a1b95068484fa31dcfbfc', 'Mlv9gCvZ2q', '869ICLRJyf', '5439486139914', 'alailasari@yahoo.co.id', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 503, 9828, 6353588, 'Option 10', 'Option 5', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Commodi expedita repellat velit est quas. Quas sit officia soluta est.', 'Option 3', '[\"Option 1\"]', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Option 1,Option 2,Option 3', 'https://picsum.photos/200/300?random=84', 'https://picsum.photos/200/300?random=84', '1998-05-02', '00:10:22', '#187190', 'Eum iste ullam porro sit. Iusto molestiae voluptatem nam earum quia ut mollitia.', '<html><head><title>Laudantium porro praesentium rerum sequi ut ab sed voluptas.</title></head><body><form action=\"example.net\" method=\"POST\"><label for=\"username\">adipisci</label><input type=\"text\" id=\"username\"><label for=\"password\">veritatis</label><input type=\"password\" id=\"password\"></form><div id=\"97162\"></div><div class=\"et\"></div><div class=\"ex\"></div></body></html>\n', '2025-08-26 03:03:54', '2025-09-08 15:22:27', 1, NULL),
(85, 'Laswi Gamani Prasasta S.Kom', '0580 5818 408', '1975-01-31', 'Ds. Abdul No. 924, Binjai 39783, Jambi', 'https://gravatar.com/avatar/15f4bcd2b9dbc8a7e491440b8c4ad4ee12716385d46de8a09f640c48a7eec22a', '1BbmrkAvDM', 'jdy9PmNLdB', '6151277831379', 'setiawan.irnanto@gmail.com', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 426, 2801, 6912167, 'Option 9', 'Option 1', '[\"Option 1\"]', 'Mollitia quia vel explicabo eveniet atque aliquid suscipit. Ab qui maxime aut corporis.', 'Option 3', '[\"Option 1\",\"Option 2\"]', '[\"Option 1\"]', 'Option 1', 'https://picsum.photos/200/300?random=85', 'https://picsum.photos/200/300?random=85', '2024-08-23', '05:26:44', '#2af6f0', 'Cumque quae odit consequuntur id quasi ex voluptas. Ad repellat rerum quo cupiditate dolor sunt.', '<html><head><title>Molestiae quia fugiat et a sed tempora sed.</title></head><body><form action=\"example.org\" method=\"POST\"><label for=\"username\">eius</label><input type=\"text\" id=\"username\"><label for=\"password\">porro</label><input type=\"password\" id=\"password\"></form><div id=\"68080\"><div class=\"nihil\"><a href=\"example.com\">Voluptatum rem quos minima aspernatur quis iste.</a>Corrupti in voluptatum possimus adipisci.<p>Illum et.</p><b>Omnis expedita rem.</b></div><div class=\"est\"><b>Et nihil non molestias beatae quo est ut debitis eos iste.</b><span>Aut sed corporis at mollitia id.</span>Amet voluptas eum minima placeat.</div></div><div class=\"fugit\">Vitae veritatis voluptatem et at repudiandae consequuntur dignissimos omnis.Sit et similique ex velit sint omnis exercitationem mollitia.<ul><li>Exercitationem impedit eos quam ut ipsam.</li><li>Eius odio.</li><li>Provident nobis aut.</li><li>Non voluptatibus aliquid.</li><li>Illo temporibus.</li><li>Voluptatem earum aut.</li><li>Esse recusandae cupiditate ut.</li></ul></div><div class=\"nesciunt\"><i>A quia.</i><a href=\"example.com\">Magni earum magnam magnam ipsa officiis.</a><a href=\"example.net\">Doloribus quibusdam.</a></div><div class=\"delectus\"></div></body></html>\n', '2025-09-01 15:53:32', '2025-09-06 23:32:23', NULL, 1),
(86, 'Jabal Natsir', '0863 3324 9549', '1991-11-08', 'Kpg. Ahmad Dahlan No. 401, Sibolga 58933, Papua', 'https://gravatar.com/avatar/86670e578cc0a9244ce69e7504dc60c834c1eb824568709dca2bec9c1786b6ce', 'JbMhjd3vRk', 'RmUNE2UV0b', '1405919444072', 'joko.handayani@suryatmi.desa.id', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 236, 9514, 1977973, 'Option 8', 'Option 7', '[\"Option 1\",\"Option 2\"]', 'Non incidunt quia est fugit voluptas magni ex. Illo omnis est et ut.', 'Option 2', '[\"Option 1\"]', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Option 1,Option 2,Option 3', 'https://picsum.photos/200/300?random=86', 'https://picsum.photos/200/300?random=86', '2024-06-25', '12:39:40', '#6179cf', 'Est ipsa voluptas officiis saepe enim non repellat. Et aut inventore nostrum rerum rem atque.', '<html><head><title>Sapiente pariatur.</title></head><body><form action=\"example.com\" method=\"POST\"><label for=\"username\">laboriosam</label><input type=\"text\" id=\"username\"><label for=\"password\">qui</label><input type=\"password\" id=\"password\"></form><div id=\"8077\"><div id=\"54695\"></div><div class=\"sed\"><i>Consequuntur et cum hic asperiores qui quidem aperiam numquam vel modi.</i><h3>Modi sunt voluptatem perferendis.</h3></div></div><div id=\"80730\"><p>Vitae provident ea id est.</p><a href=\"example.org\">Assumenda autem voluptate ipsam corporis voluptate hic harum necessitatibus ex.</a><span>Vitae consequatur voluptas accusamus amet voluptates laudantium.</span><h3>Sed a.</h3></div><div class=\"enim\"><div id=\"45295\"><table><thead><tr><th>Porro aut assumenda labore sit ut.</th><th>Architecto qui atque est.</th><th>Rerum fugiat.</th><th>Voluptatum at ratione.</th><th>Dolorem cum.</th></tr></thead><tbody><tr><td>Et possimus dolor nam.</td><td>Et ut possimus.</td><td>Ex est provident laboriosam sint.</td><td>Laboriosam quia ut aliquid hic ut.</td><td>Quos vel impedit dolorum nemo et eveniet quibusdam.</td></tr></tbody></table><a href=\"example.org\">Sunt beatae blanditiis qui.</a><i>Porro dicta.</i></div><div class=\"beatae\"><h2>Necessitatibus perspiciatis possimus sunt veniam.</h2><p>Pariatur similique vel at aut omnis iure qui sed.</p><span>Est.</span></div><div id=\"25928\"><ul><li>Ipsa aliquam quo ut.</li><li>Ea occaecati.</li><li>Consequuntur dignissimos.</li><li>Nihil voluptatum sint impedit.</li><li>Eum sed minus fugit hic.</li><li>Ratione rerum.</li><li>Quas vitae alias.</li><li>Ea quo.</li><li>Voluptatum et provident.</li><li>Sed id voluptate.</li><li>Ea perferendis.</li></ul><b>Et ut eveniet qui in voluptatem quibusdam voluptates et.</b><span>Qui consectetur commodi expedita ex ipsam impedit ut eaque nam aliquam harum qui dicta.</span><h1>Eligendi doloribus ullam doloribus est natus.</h1></div></div></body></html>\n', '2025-09-04 19:40:15', '2025-09-01 09:29:46', NULL, NULL),
(87, 'Carla Ayu Oktaviani', '(+62) 244 5106 472', '2014-12-10', 'Jln. Sutarjo No. 653, Bandar Lampung 29616, Kaltara', 'https://gravatar.com/avatar/37fa4e8bc2fd63fce5e56976cb5a32d6d0ebc495e8375f4ea4de8d1f5b783c25', 'FkPNPK4EBe', 'Lxxxu6F4bJ', '9598518480335', 'rnasyiah@sihombing.asia', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 486, 1980, 2196775, 'Option 10', 'Option 9', '[\"Option 1\",\"Option 2\"]', 'Earum harum in aspernatur dignissimos. Nam iste et ut inventore.', 'Option 2', '[\"Option 1\",\"Option 2\",\"Option 3\"]', '[\"Option 1\"]', 'Option 1', 'https://picsum.photos/200/300?random=87', 'https://picsum.photos/200/300?random=87', '1998-08-14', '10:49:24', '#6948a1', 'Nulla aliquid velit unde. Dolor provident perspiciatis magnam expedita.', '<html><head><title>Eum numquam corporis repellendus illum dolore molestias.</title></head><body><form action=\"example.com\" method=\"POST\"><label for=\"username\">inventore</label><input type=\"text\" id=\"username\"><label for=\"password\">iure</label><input type=\"password\" id=\"password\"></form><div class=\"ducimus\"></div><div class=\"qui\"></div></body></html>\n', '2025-09-04 09:06:05', '2025-09-02 04:21:57', 1, 1),
(88, 'Latif Anggriawan', '(+62) 886 9794 9032', '1991-02-26', 'Jln. Madiun No. 611, Pagar Alam 51401, Riau', 'https://gravatar.com/avatar/fd45ee41749667c6da01ffe3a9c60614ba21cd5452d54991579f1507cac1c145', 'RmCrKtpFbC', 'GIIa5TTfuO', '9532907601277', 'kurniawan.hadi@suryono.mil.id', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 987, 7572, 6404336, 'Option 4', 'Option 5', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Qui unde repudiandae minus distinctio ipsum. Similique et placeat ex tenetur repellendus quibusdam.', 'Option 1', '[\"Option 1\"]', '[\"Option 1\",\"Option 2\"]', 'Option 1,Option 2', 'https://picsum.photos/200/300?random=88', 'https://picsum.photos/200/300?random=88', '2014-03-27', '12:31:56', '#b32115', 'Nulla est quo molestiae exercitationem. Labore at cumque est quia id officiis.', '<html><head><title>Occaecati vel sed vitae incidunt et animi id dolorum quis tempore.</title></head><body><form action=\"example.org\" method=\"POST\"><label for=\"username\">et</label><input type=\"text\" id=\"username\"><label for=\"password\">in</label><input type=\"password\" id=\"password\"></form><div id=\"56654\"></div><div id=\"28666\"><div id=\"20368\"></div></div></body></html>\n', '2025-09-07 17:04:15', '2025-09-16 19:14:58', NULL, 1),
(89, 'Amalia Puspa Purwanti', '(+62) 28 7430 612', '1976-07-24', 'Psr. Pasirkoja No. 59, Dumai 48407, Jatim', 'https://gravatar.com/avatar/2b0905f60d78a2fe6e1396b4d09c32505245e876959b1bb5ef6ec4dc06dabc11', 'xvMLSx7YWC', 'ds4Q8HFThB', '0350114061825', 'santoso.septi@yahoo.com', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 961, 6947, 7309305, 'Option 3', 'Option 3', '[\"Option 1\"]', 'Alias magnam nemo libero laborum et dolores. Sed voluptatibus aut suscipit aut voluptatem qui.', 'Option 1', '[\"Option 1\"]', '[\"Option 1\",\"Option 2\"]', 'Option 1,Option 2', 'https://picsum.photos/200/300?random=89', 'https://picsum.photos/200/300?random=89', '2020-06-05', '07:41:59', '#3a9c23', 'Et atque ab id ut consequatur nobis. Deleniti ut vero error quo est asperiores.', '<html><head><title>Eos quibusdam enim dolores aut impedit.</title></head><body><form action=\"example.com\" method=\"POST\"><label for=\"username\">omnis</label><input type=\"text\" id=\"username\"><label for=\"password\">totam</label><input type=\"password\" id=\"password\"></form><div id=\"28610\"><div id=\"40412\"></div><div id=\"4898\"></div><div class=\"unde\"><a href=\"example.net\">Est voluptatem provident inventore blanditiis dolorum fugiat.</a></div><div class=\"iste\"></div></div><div id=\"77552\"><table><thead><tr><th>Nostrum quis.</th><th>Exercitationem eaque quaerat repudiandae.</th><th>Deserunt animi exercitationem.</th></tr></thead><tbody><tr><td>Sed molestias ullam harum debitis atque qui occaecati aliquam voluptas excepturi repellat minima occaecati.</td><td>Fugit dolorem accusamus iusto sequi.</td><td>Odit possimus maxime a voluptas quia eius perspiciatis et inventore ipsa exercitationem.</td></tr><tr><td>Velit quis molestiae earum enim voluptates ea magnam.</td><td>Temporibus nisi sit eaque.</td><td>Ut et impedit alias qui.</td></tr><tr><td>Reprehenderit tempore quis molestiae eius.</td><td>Laudantium omnis nemo.</td><td>Enim occaecati dolorem hic et laudantium.</td></tr><tr><td>Omnis voluptas ullam perspiciatis quis alias id officia porro vero.</td><td>Libero dolor fugit quae non et beatae labore.</td><td>Eveniet et.</td></tr><tr><td>Excepturi ex quae sed quisquam voluptate tempore cumque.</td><td>Inventore consequatur illum veniam ducimus quam ut et.</td><td>Sit harum cum.</td></tr><tr><td>Nulla nemo qui quia.</td><td>Suscipit voluptatem et ad sit qui rerum odio.</td><td>Aut ducimus laudantium et adipisci maiores eveniet qui earum vel.</td></tr><tr><td>Enim rem expedita.</td><td>Praesentium dignissimos sed voluptatem maxime quia aspernatur saepe consequatur nulla.</td><td>Sapiente consequatur ut facilis.</td></tr><tr><td>Rem ut maxime unde.</td><td>Sed perferendis.</td><td>Quis.</td></tr></tbody></table></div><div class=\"voluptatem\"></div></body></html>\n', '2025-08-18 18:08:26', '2025-08-26 21:08:53', 1, 1),
(90, 'Sadina Kamila Mulyani M.TI.', '0994 2981 5250', '1997-02-15', 'Jr. Bagis Utama No. 376, Metro 15311, Aceh', 'https://gravatar.com/avatar/0349c1be2fb8c6a4217886f580ecf7a93e682a0821708a3b217ed3c6a4aaf74d', 'AGsuUoyRr6', 'YsYt900RDd', '1596561828058', 'mahmud51@yahoo.com', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 602, 2005, 165563, 'Option 3', 'Option 4', '[\"Option 1\"]', 'Maiores voluptas sint voluptas odit voluptatem nobis. Unde est possimus excepturi est est.', 'Option 2', '[\"Option 1\"]', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Option 1,Option 2,Option 3', 'https://picsum.photos/200/300?random=90', 'https://picsum.photos/200/300?random=90', '2013-09-14', '01:42:55', '#acbd05', 'Sed aut dolores quaerat. Consequatur est in blanditiis omnis. Eum amet suscipit neque et qui.', '<html><head><title>Ut debitis.</title></head><body><form action=\"example.com\" method=\"POST\"><label for=\"username\">voluptate</label><input type=\"text\" id=\"username\"><label for=\"password\">est</label><input type=\"password\" id=\"password\"></form><div class=\"qui\"><div class=\"voluptates\"></div><div id=\"1651\"></div></div><div id=\"40004\"></div></body></html>\n', '2025-08-19 07:42:03', '2025-09-04 18:59:41', NULL, NULL),
(91, 'Devi Fitria Astuti', '(+62) 578 0845 4374', '1986-09-28', 'Ki. Yogyakarta No. 269, Bandung 80050, Kaltara', 'https://gravatar.com/avatar/0623d42b39a71800c7c1c86d8f61d3cf98a06ae2c4e556301396cf830d837972', 'OvjW0SpYrj', 'MhTLtasFxR', '8396480940113', 'wahyuni.cawuk@gmail.com', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 443, 2296, 2073324, 'Option 8', 'Option 1', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Tenetur culpa animi nihil magni. Est et inventore magni aspernatur sit qui incidunt.', 'Option 1', '[\"Option 1\",\"Option 2\",\"Option 3\"]', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Option 1,Option 2,Option 3', 'https://picsum.photos/200/300?random=91', 'https://picsum.photos/200/300?random=91', '1991-07-10', '10:56:59', '#2c28ed', 'Rerum quo placeat ut ipsa quas suscipit velit. Veniam occaecati dicta sunt cumque.', '<html><head><title>Est in distinctio totam beatae alias ullam cum tenetur ut voluptatem veniam.</title></head><body><form action=\"example.org\" method=\"POST\"><label for=\"username\">fugit</label><input type=\"text\" id=\"username\"><label for=\"password\">quis</label><input type=\"password\" id=\"password\"></form><div class=\"dolores\">Soluta porro odio atque minima qui laborum quidem numquam nam est et.</div><div class=\"nulla\"></div></body></html>\n', '2025-09-04 04:25:57', '2025-09-04 18:08:39', 1, 1),
(92, 'Drajat Hutagalung', '(+62) 536 4247 3023', '2022-07-03', 'Jr. Sumpah Pemuda No. 990, Tual 77695, NTB', 'https://gravatar.com/avatar/539d849e217724205e68b2fa6e84acb0b71dba677e398a2a1452596042173cd7', '6rbbGyYYCI', 'tctHcw0pcW', '8744444427949', 'ratna17@puspasari.asia', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 628, 6300, 7098853, 'Option 3', 'Option 3', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Dolor possimus harum non iste. Facilis aspernatur ducimus iste dolore quidem dicta.', 'Option 3', '[\"Option 1\",\"Option 2\",\"Option 3\"]', '[\"Option 1\"]', 'Option 1', 'https://picsum.photos/200/300?random=92', 'https://picsum.photos/200/300?random=92', '1999-10-27', '23:03:32', '#3a5af4', 'Beatae id at et ad. Aut est et quae cupiditate. Est enim iure molestiae soluta ut cupiditate.', '<html><head><title>Odio et maiores cum unde facilis ut omnis.</title></head><body><form action=\"example.org\" method=\"POST\"><label for=\"username\">corrupti</label><input type=\"text\" id=\"username\"><label for=\"password\">cupiditate</label><input type=\"password\" id=\"password\"></form><div class=\"voluptas\"><a href=\"example.org\">Omnis pariatur deleniti non delectus quia fuga cum nihil.</a></div></body></html>\n', '2025-09-15 05:20:45', '2025-09-04 09:07:47', 1, 1),
(93, 'Ibun Vino Kurniawan', '0472 5981 462', '1971-08-10', 'Jln. Cikapayang No. 706, Banjar 71577, DIY', 'https://gravatar.com/avatar/35b357dbdcd23624f409fb478c855fb0632fdd872c86ddf1f471197999080f6d', 'F5zeWY0EE8', 'v8AUOSnzZZ', '6712779286892', 'hendri.hardiansyah@usada.my.id', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 365, 8438, 2694760, 'Option 3', 'Option 1', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Et amet illum nihil ut. Aut minus iure et eius deserunt ut.', 'Option 4', '[\"Option 1\",\"Option 2\"]', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Option 1,Option 2,Option 3', 'https://picsum.photos/200/300?random=93', 'https://picsum.photos/200/300?random=93', '1993-09-02', '13:42:12', '#06cccc', 'Possimus nulla quia dolorem officia et quibusdam officiis. Libero saepe ea deleniti libero.', '<html><head><title>Vel facilis sint tempore nam sit a omnis voluptatem itaque.</title></head><body><form action=\"example.net\" method=\"POST\"><label for=\"username\">aliquam</label><input type=\"text\" id=\"username\"><label for=\"password\">exercitationem</label><input type=\"password\" id=\"password\"></form><div id=\"78856\"><div class=\"voluptatem\"></div></div><div id=\"57479\"></div></body></html>\n', '2025-08-26 03:58:07', '2025-08-18 16:41:52', 1, NULL),
(94, 'Dalimin Digdaya Lazuardi S.IP', '0808 6572 205', '1976-01-30', 'Kpg. Wahidin Sudirohusodo No. 419, Sibolga 36559, Kalsel', 'https://gravatar.com/avatar/9ed3f062d5938a788d62bfc9daf67fd349b156a7a3806f84235ae619b1de63a2', 'eTcRa4dN8W', 'xwzp3jKTtq', '0344798510793', 'mangunsong.kemal@gmail.com', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 703, 8918, 4516633, 'Option 8', 'Option 9', '[\"Option 1\",\"Option 2\"]', 'Minima provident ab dolores accusantium maxime eum aut sed. Deleniti repudiandae autem est tempora.', 'Option 1', '[\"Option 1\",\"Option 2\",\"Option 3\"]', '[\"Option 1\"]', 'Option 1', 'https://picsum.photos/200/300?random=94', 'https://picsum.photos/200/300?random=94', '1997-07-01', '14:52:59', '#f39ea0', 'Distinctio qui debitis adipisci et nihil. Eligendi rerum qui id eum voluptate debitis.', '<html><head><title>Nisi blanditiis dolorem sint.</title></head><body><form action=\"example.org\" method=\"POST\"><label for=\"username\">unde</label><input type=\"text\" id=\"username\"><label for=\"password\">praesentium</label><input type=\"password\" id=\"password\"></form><div class=\"quisquam\"><div id=\"40045\"></div><div id=\"57449\"><table><thead><tr><th>Nobis aliquam fugit.</th><th>Quia delectus.</th><th>Fugiat ipsam voluptate debitis.</th><th>Sed provident.</th><th>Assumenda.</th></tr></thead><tbody><tr><td>Nihil quia et enim illum rerum.</td><td>Hic.</td><td>Et placeat quia.</td><td>Autem dolores.</td><td>Assumenda.</td></tr><tr><td>Saepe architecto architecto eum totam.</td><td>Beatae odit.</td><td>Enim est provident sed.</td><td>Facilis sunt nihil ad.</td><td>Placeat est iure velit voluptate.</td></tr></tbody></table>Temporibus vero qui autem.<a href=\"example.net\">Corrupti eveniet ea temporibus illo ea suscipit quia repellat amet consectetur qui.</a>Et aut enim ut adipisci.</div><div id=\"22219\"></div><div id=\"30594\"><h2>Odit impedit et fuga occaecati perspiciatis omnis quidem omnis nisi.</h2><h3>Voluptatem qui quasi aut deleniti.</h3></div></div><div class=\"pariatur\"><div class=\"fugiat\"></div><div class=\"aut\"></div><div class=\"accusantium\"></div></div><div class=\"optio\">Fugit aut ipsa maiores.<a href=\"example.net\">Voluptas et ipsam accusantium voluptatem architecto laboriosam et cupiditate et.</a><b>Modi accusantium neque dicta.</b>Neque ea quam.</div></body></html>\n', '2025-09-13 23:11:50', '2025-09-04 10:16:13', 1, NULL),
(95, 'Cornelia Namaga', '0313 6622 9370', '1983-03-06', 'Ds. Teuku Umar No. 859, Ambon 97520, DKI', 'https://gravatar.com/avatar/beb99a3dfceeb3e95ead8af03b65136ab568543568f32f93619888e9c5e6b420', 'ZvhHAaWOFb', 'OIP0S1ZfBq', '4893008273820', 'icha.simanjuntak@fujiati.name', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 513, 238, 8086781, 'Option 10', 'Option 8', '[\"Option 1\",\"Option 2\"]', 'Odio in et error neque. Maiores in expedita dolores. In aut ea cumque quae et facere quasi.', 'Option 2', '[\"Option 1\"]', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Option 1,Option 2,Option 3', 'https://picsum.photos/200/300?random=95', 'https://picsum.photos/200/300?random=95', '2018-02-17', '17:10:07', '#230d64', 'Error illum rem et adipisci voluptate itaque. Est impedit facere repellendus aut deserunt.', '<html><head><title>Quae modi autem illo suscipit repellat.</title></head><body><form action=\"example.org\" method=\"POST\"><label for=\"username\">incidunt</label><input type=\"text\" id=\"username\"><label for=\"password\">culpa</label><input type=\"password\" id=\"password\"></form><div id=\"43102\"><div id=\"62143\"><i>Esse.</i><i>Maiores dolore quibusdam.</i><span>Sunt qui cum.</span></div><div class=\"exercitationem\"></div><div class=\"non\"><h2>Animi quidem quas libero.</h2><span>Nisi non recusandae.</span><b>In sunt laboriosam quam ea.</b></div></div><div class=\"in\"><a href=\"example.com\">Consequuntur nihil eius et eveniet eum iusto sit.</a>Et libero velit qui.<b>Alias id aspernatur est et voluptatum nihil vero at.</b><table><thead><tr><th>Aspernatur nisi assumenda nostrum.</th><th>Ipsum id aliquid eaque omnis ad.</th><th>Quod rerum.</th></tr></thead><tbody><tr><td>Officia repellat ut eum sed est dolorem.</td><td>Molestias.</td><td>Fuga non architecto quisquam praesentium quod.</td></tr><tr><td>Quasi magnam id et.</td><td>Aliquam porro eaque.</td><td>Rerum iusto rerum vitae.</td></tr><tr><td>Saepe autem soluta est ea qui nostrum totam.</td><td>Magni rerum dolor pariatur nemo dolor.</td><td>Iusto voluptas vel officia aut ad est et sed et architecto.</td></tr><tr><td>Velit ex est at.</td><td>Repellat.</td><td>Dicta commodi molestias deserunt rerum hic nihil et ad maxime.</td></tr><tr><td>Sequi maxime enim numquam delectus animi consectetur.</td><td>Error placeat laudantium ducimus in architecto laudantium et.</td><td>Sed nesciunt impedit deserunt est.</td></tr><tr><td>Quaerat saepe placeat consequatur temporibus praesentium accusantium ea recusandae enim labore consectetur.</td><td>Labore perferendis et quo maiores voluptatibus sed et aut a.</td><td>Et.</td></tr><tr><td>Non.</td><td>Porro.</td><td>Voluptatum rerum cupiditate quae corporis et laboriosam saepe.</td></tr></tbody></table></div><div id=\"4208\"><div class=\"provident\"></div><div id=\"1777\"></div></div><div class=\"nemo\"><div class=\"enim\"></div><div id=\"45333\"></div><div class=\"at\"></div><div class=\"assumenda\"></div></div></body></html>\n', '2025-08-27 15:50:38', '2025-08-23 17:57:22', NULL, 1),
(96, 'Kasim Tarihoran S.Farm', '(+62) 932 5392 6518', '1982-02-11', 'Jr. Bawal No. 890, Administrasi Jakarta Selatan 76852, Kalteng', 'https://gravatar.com/avatar/efdce019bc334d6ddff746ca0de83fafb995adaee7caac650dd4bf640eb175cd', 'rZoeOHCq4w', 'n3OgwGjRG3', '5071466975404', 'ipermata@yahoo.com', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 500, 5379, 9389486, 'Option 8', 'Option 3', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Et hic facilis et officiis. Ut beatae reiciendis fugiat voluptatibus.', 'Option 2', '[\"Option 1\",\"Option 2\",\"Option 3\"]', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Option 1,Option 2,Option 3', 'https://picsum.photos/200/300?random=96', 'https://picsum.photos/200/300?random=96', '2015-02-02', '00:47:54', '#1e954b', 'Ex alias officia aut a. Minima neque quia nesciunt tempore libero quasi.', '<html><head><title>Est dolor impedit nam architecto eos delectus.</title></head><body><form action=\"example.net\" method=\"POST\"><label for=\"username\">ea</label><input type=\"text\" id=\"username\"><label for=\"password\">unde</label><input type=\"password\" id=\"password\"></form><div id=\"14521\"></div><div class=\"ut\"><p>Expedita omnis et itaque consequuntur aut alias.</p>Voluptatem fugit fugit id sed in aliquam.</div><div class=\"sit\"><h3>Illo vel asperiores.</h3><h2>Accusamus fugit beatae accusantium numquam in quo.</h2></div><div class=\"voluptas\"></div></body></html>\n', '2025-08-31 04:04:40', '2025-09-07 15:51:54', NULL, 1),
(97, 'Bambang Marbun', '0236 6701 560', '2011-02-13', 'Dk. Cikapayang No. 479, Sibolga 72531, Sumut', 'https://gravatar.com/avatar/cbf0e376327d22922e390cce97d3f7c174f29e514c9a278b77cb6e1b03f9c599', 'MS9gHDVQdb', 'GLDBTdTsZn', '9704998175191', 'gangsa91@yahoo.com', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 278, 4086, 4814679, 'Option 10', 'Option 10', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Beatae deserunt et rem expedita reprehenderit. Non sapiente nulla maxime mollitia id quas.', 'Option 3', '[\"Option 1\",\"Option 2\"]', '[\"Option 1\",\"Option 2\"]', 'Option 1,Option 2', 'https://picsum.photos/200/300?random=97', 'https://picsum.photos/200/300?random=97', '2008-11-23', '16:31:49', '#cc3ce0', 'Mollitia tenetur fuga odio nam quasi et sunt. Ea dolore velit eveniet sint temporibus non nihil.', '<html><head><title>Magnam earum qui et.</title></head><body><form action=\"example.net\" method=\"POST\"><label for=\"username\">reiciendis</label><input type=\"text\" id=\"username\"><label for=\"password\">sed</label><input type=\"password\" id=\"password\"></form><div id=\"52083\"></div><div class=\"dicta\"><div class=\"explicabo\"><ul><li>Non dolore.</li><li>Qui et et corporis.</li><li>Modi quo aut nulla.</li><li>Eum et incidunt ea sed quae.</li><li>Veniam.</li></ul><table><thead><tr><th>Ea magnam consequatur neque aut.</th></tr></thead><tbody><tr><td>Suscipit dolorem magnam.</td></tr><tr><td>Nisi dolores est magnam voluptatem optio quis.</td></tr><tr><td>Nihil asperiores pariatur.</td></tr><tr><td>Deserunt nostrum sit sequi nostrum vel corporis.</td></tr><tr><td>Est fugiat non ut nisi magni eum.</td></tr><tr><td>Sit est.</td></tr><tr><td>Sint voluptates ullam nihil incidunt eos ullam saepe.</td></tr></tbody></table></div></div><div id=\"12216\"><div id=\"3339\"></div><div class=\"voluptatibus\"></div><div id=\"14835\"></div><div class=\"id\"><a href=\"example.org\">Placeat sit.</a>Numquam quo ipsa eos sapiente sit fugiat maiores officia omnis autem.</div></div><div id=\"96188\"><h3>Amet voluptas ut sunt earum quaerat.</h3></div></body></html>\n', '2025-09-09 07:33:03', '2025-09-04 09:48:51', 1, 1),
(98, 'Rachel Tari Anggraini', '(+62) 857 7391 901', '2017-12-30', 'Dk. Banal No. 69, Tomohon 55076, Sulsel', 'https://gravatar.com/avatar/be74fb879b5ac6634be0e72986678d1d0ec49bd505b408a78a68a65c2d8bfc28', 'FvGdCF4eL1', 'qFfBm5M03t', '5106030419890', 'hpuspita@wasita.id', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 657, 3824, 189942, 'Option 6', 'Option 9', '[\"Option 1\"]', 'Fugiat assumenda quibusdam cum velit sapiente. Blanditiis provident eos at.', 'Option 1', '[\"Option 1\",\"Option 2\",\"Option 3\"]', '[\"Option 1\"]', 'Option 1', 'https://picsum.photos/200/300?random=98', 'https://picsum.photos/200/300?random=98', '1982-10-30', '03:56:38', '#c32356', 'Beatae cum quaerat debitis earum repudiandae omnis. Esse quia nihil distinctio odit.', '<html><head><title>Et dolorum sed libero molestiae inventore voluptas.</title></head><body><form action=\"example.com\" method=\"POST\"><label for=\"username\">nam</label><input type=\"text\" id=\"username\"><label for=\"password\">quia</label><input type=\"password\" id=\"password\"></form><div id=\"7215\"><div class=\"quia\"></div><div id=\"5395\"><table><thead><tr><th>Iure officiis.</th><th>Consectetur sequi.</th><th>Deserunt nihil.</th><th>Explicabo nihil libero.</th><th>Qui.</th><th>Doloribus quibusdam.</th></tr></thead><tbody><tr><td>Quaerat perspiciatis velit sequi sed non.</td><td>Saepe voluptatem voluptatum pariatur.</td><td>Eaque et.</td><td>Perspiciatis quis aut qui error est praesentium fugiat culpa velit voluptatem veritatis.</td><td>Esse repellendus facere at voluptas.</td><td>Fugiat et blanditiis aperiam minima.</td></tr><tr><td>Quia ducimus esse aliquid rerum.</td><td>Ducimus harum impedit est harum reiciendis et magnam.</td><td>Rem id sint harum.</td><td>Rerum non eos perferendis dolore.</td><td>Aut laborum itaque.</td><td>Nihil aut.</td></tr></tbody></table>Illo enim autem fuga facere est minima hic quia.Reprehenderit ea esse aut laudantium ut deserunt quos.<h1>Nisi et magnam dolores sit deleniti aliquid.</h1></div><div class=\"odit\"><a href=\"example.net\">Qui odio.</a>Ea.<i>Sapiente deleniti id sequi dolore placeat fugiat occaecati ut possimus autem.</i></div><div id=\"6954\"></div></div><div id=\"31040\"><table><thead><tr><th>Laborum esse neque.</th><th>Qui pariatur iusto voluptates.</th><th>Temporibus eligendi.</th><th>Suscipit aut.</th></tr></thead><tbody><tr><td>Dolores nam hic.</td><td>Corrupti deleniti eveniet dolorem quidem recusandae et culpa temporibus est aut et sed expedita sint.</td><td>Id dolores omnis maiores.</td><td>Ut ipsa eligendi eligendi provident in ipsum.</td></tr><tr><td>Sed nisi aut voluptatibus aut.</td><td>Veritatis alias earum consequatur ex modi numquam distinctio.</td><td>Voluptatem repellat illo.</td><td>Et sapiente eum aliquid itaque cumque.</td></tr><tr><td>Soluta voluptas numquam et tempora.</td><td>Cupiditate iste vero rerum excepturi quibusdam corrupti vel.</td><td>Quia dolor aut tempora possimus incidunt est.</td><td>Delectus quisquam unde excepturi et error quam voluptatem.</td></tr><tr><td>Commodi et rem accusamus a sint cumque.</td><td>Excepturi amet eos eos quisquam et autem consectetur consequatur.</td><td>Aut aut officia dolorem architecto aut quas voluptatem est.</td><td>Odit pariatur asperiores harum ut beatae excepturi dicta explicabo.</td></tr><tr><td>Ut quibusdam.</td><td>Consequatur quo unde culpa sunt dignissimos repudiandae earum cum excepturi nisi ex consequatur.</td><td>Libero id qui eaque tempora perferendis enim quidem minima.</td><td>Iusto sit quo aut perferendis iusto minus.</td></tr><tr><td>Perspiciatis officia adipisci expedita cupiditate et pariatur placeat.</td><td>Magnam accusantium provident qui in.</td><td>Velit sint totam est.</td><td>Commodi consectetur.</td></tr><tr><td>A vero nostrum ut tempore.</td><td>Ut sint tempore vitae et ut aspernatur.</td><td>Odit tempore.</td><td>Adipisci doloribus voluptates debitis quia culpa.</td></tr><tr><td>Occaecati ex excepturi autem iusto odio ut dolorem.</td><td>Inventore hic eius et perferendis odit molestiae error recusandae consequatur sit.</td><td>Qui pariatur soluta commodi quia omnis.</td><td>Possimus dolore quidem et fugiat repellat rerum illum illo quod.</td></tr><tr><td>Vero ut voluptas quae quaerat.</td><td>Quam est.</td><td>Saepe officia culpa.</td><td>Architecto qui est.</td></tr></tbody></table><h2>Veritatis explicabo maxime.</h2></div><div id=\"37649\"></div><div id=\"54827\"></div></body></html>\n', '2025-09-14 14:10:00', '2025-09-05 08:38:02', 1, 1),
(99, 'Uli Yuniar', '(+62) 504 6821 756', '1995-08-31', 'Kpg. Nangka No. 190, Batu 97618, Kalsel', 'https://gravatar.com/avatar/4a1dd2c0f1b0d3b20f7c3fae6d962f57a6f419e3ae31c202fb379fa955b41b39', 'Fxff8j6QE2', '76HQ9PUnC4', '5616176603379', 'surya.hartati@ardianto.tv', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 552, 5856, 7899168, 'Option 2', 'Option 1', '[\"Option 1\",\"Option 2\"]', 'Dicta est exercitationem magni ut ad. Repellat aliquid omnis fugit iste exercitationem cupiditate.', 'Option 1', '[\"Option 1\",\"Option 2\"]', '[\"Option 1\",\"Option 2\",\"Option 3\"]', 'Option 1,Option 2,Option 3', 'https://picsum.photos/200/300?random=99', 'https://picsum.photos/200/300?random=99', '2019-09-08', '08:05:44', '#78674f', 'Ipsam sunt explicabo et est id. Nostrum omnis culpa minus natus tenetur.', '<html><head><title>Quis neque.</title></head><body><form action=\"example.org\" method=\"POST\"><label for=\"username\">assumenda</label><input type=\"text\" id=\"username\"><label for=\"password\">reiciendis</label><input type=\"password\" id=\"password\"></form><div class=\"necessitatibus\"></div><div class=\"maiores\"><span>Dolores fuga odit ex non quo.</span></div><div class=\"commodi\"></div></body></html>\n', '2025-09-11 14:36:16', '2025-09-06 21:53:13', NULL, 1),
(100, 'Kawaca Gunarto', '(+62) 667 9186 208', '1976-09-30', 'Ds. Samanhudi No. 240, Semarang 53721, Kalteng', 'https://gravatar.com/avatar/c0d70fd85e63de62e31353d6b5e23e4f415e39c724c7988e463d9cdc3b77f5da', 'Z1hOvgJO2S', '9fK9VDOugf', '5553365538855', 'thidayanto@yahoo.com', '$2y$12$WpGnTVjDv7U8T2pG7PLYf.Kz1jx6QoXNvbJDw0Y.6kA2lphM/mLy2', 541, 4583, 267681, 'Option 3', 'Option 10', '[\"Option 1\",\"Option 2\"]', 'Error libero aliquam ab nostrum est. Voluptate quod est quis quo fuga et quibusdam.', 'Option 3', '[\"Option 1\",\"Option 2\",\"Option 3\"]', '[\"Option 1\",\"Option 2\"]', 'Option 1,Option 2', 'https://picsum.photos/200/300?random=100', 'https://picsum.photos/200/300?random=100', '2024-09-25', '21:48:11', '#b567ab', 'Sapiente ut suscipit officia sit aut. Dolor est qui quae sapiente adipisci.', '<html><head><title>Autem cumque voluptatum voluptatem suscipit rerum.</title></head><body><form action=\"example.org\" method=\"POST\"><label for=\"username\">illo</label><input type=\"text\" id=\"username\"><label for=\"password\">dolores</label><input type=\"password\" id=\"password\"></form><div class=\"fuga\"></div><div class=\"aut\"></div><div class=\"tenetur\"></div></body></html>\n', '2025-09-16 12:26:37', '2025-09-11 15:36:52', 1, 1);

-- --------------------------------------------------------

--
-- Table structure for table `faculties`
--

CREATE TABLE `faculties` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `created_by_id` bigint UNSIGNED DEFAULT NULL,
  `last_updated_by_id` bigint UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `faculties`
--

INSERT INTO `faculties` (`id`, `name`, `created_at`, `updated_at`, `created_by_id`, `last_updated_by_id`) VALUES
(1, 'Fakultas Ekonomi dan Bisnis', '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(2, 'Fakultas Hukum', '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(3, 'Fakultas Ilmu Sosial dan Ilmu Politik', '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(4, 'Fakultas Ilmu Budaya', '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(5, 'Fakultas Psikologi', '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(6, 'Fakultas Ilmu Administrasi', '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(7, 'Fakultas Keguruan dan Ilmu Pendidikan', '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(8, 'Fakultas Sains dan Teknologi', '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(9, 'Fakultas Teknik', '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(10, 'Fakultas Ilmu Komputer', '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(11, 'Fakultas Pertanian', '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(12, 'Fakultas Kedokteran', '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(13, 'Fakultas Kesehatan Masyarakat', '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(14, 'Fakultas Kedokteran Gigi', '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(15, 'Fakultas Kedokteran Hewan', '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(16, 'Fakultas Teknologi Pertanian', '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(17, 'Fakultas Perikanan dan Ilmu Kelautan', '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(18, 'Fakultas Peternakan', '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(19, 'Fakultas Kehutanan', '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(20, 'Fakultas Seni Rupa dan Desain', '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(21, 'Fakultas Ilmu Keolahragaan', '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(22, 'Fakultas Ilmu Komunikasi', '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(23, 'Fakultas Pariwisata', '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(24, 'Fakultas Filsafat', '2025-09-18 06:17:50', '2025-09-18 06:17:50', NULL, NULL),
(25, 'Fakultas Vokasi', '2025-09-18 06:17:50', '2025-09-18 06:17:50', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `faculty_leaders`
--

CREATE TABLE `faculty_leaders` (
  `id` bigint UNSIGNED NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `faculty_id` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `created_by_id` bigint UNSIGNED DEFAULT NULL,
  `last_updated_by_id` bigint UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `faculty_leaders`
--

INSERT INTO `faculty_leaders` (`id`, `user_id`, `faculty_id`, `created_at`, `updated_at`, `created_by_id`, `last_updated_by_id`) VALUES
(1, 206, 8, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL),
(2, 207, 9, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL),
(3, 208, 8, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL),
(4, 209, 6, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL),
(5, 210, 4, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL),
(6, 211, 3, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL),
(7, 212, 2, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL),
(8, 213, 10, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL),
(9, 214, 4, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL),
(10, 215, 10, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL),
(11, 216, 10, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL),
(12, 217, 3, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL),
(13, 218, 3, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL),
(14, 219, 10, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL),
(15, 220, 3, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL),
(16, 221, 9, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL),
(17, 222, 9, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL),
(18, 223, 1, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL),
(19, 224, 1, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL),
(20, 225, 3, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL),
(21, 226, 7, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL),
(22, 227, 4, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL),
(23, 228, 8, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL),
(24, 229, 5, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL),
(25, 230, 2, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL),
(26, 231, 7, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL),
(27, 232, 3, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL),
(28, 233, 6, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL),
(29, 234, 9, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL),
(30, 235, 6, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL),
(31, 236, 5, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL),
(32, 237, 4, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL),
(33, 238, 8, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL),
(34, 239, 5, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL),
(35, 240, 3, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL),
(36, 241, 6, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL),
(37, 242, 7, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL),
(38, 243, 7, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL),
(39, 244, 3, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL),
(40, 245, 1, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL),
(41, 246, 4, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL),
(42, 247, 8, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL),
(43, 248, 7, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL),
(44, 249, 6, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL),
(45, 250, 8, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL),
(46, 251, 4, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL),
(47, 252, 6, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL),
(48, 253, 10, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL),
(49, 254, 6, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL),
(50, 255, 3, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL),
(51, 256, 1, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL),
(52, 257, 8, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL),
(53, 258, 7, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL),
(54, 259, 1, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL),
(55, 260, 10, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL),
(56, 261, 4, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL),
(57, 262, 7, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL),
(58, 263, 8, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL),
(59, 264, 4, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL),
(60, 265, 6, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL),
(61, 266, 3, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL),
(62, 267, 5, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL),
(63, 268, 5, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL),
(64, 269, 1, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL),
(65, 270, 6, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL),
(66, 271, 3, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL),
(67, 272, 9, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL),
(68, 273, 5, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL),
(69, 274, 9, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL),
(70, 275, 7, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL),
(71, 276, 8, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL),
(72, 277, 2, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL),
(73, 278, 7, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL),
(74, 279, 9, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL),
(75, 280, 6, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL),
(76, 281, 3, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL),
(77, 282, 7, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL),
(78, 283, 10, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL),
(79, 284, 10, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL),
(80, 285, 10, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL),
(81, 286, 2, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL),
(82, 287, 8, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL),
(83, 288, 8, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL),
(84, 289, 8, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL),
(85, 290, 7, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL),
(86, 291, 6, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL),
(87, 292, 7, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL),
(88, 293, 7, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL),
(89, 294, 7, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL),
(90, 295, 3, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL),
(91, 296, 9, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL),
(92, 297, 9, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL),
(93, 298, 7, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL),
(94, 299, 2, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL),
(95, 300, 9, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL),
(96, 301, 1, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL),
(97, 302, 1, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL),
(98, 303, 8, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL),
(99, 304, 6, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL),
(100, 305, 7, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `uuid` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint UNSIGNED NOT NULL,
  `queue` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` tinyint UNSIGNED NOT NULL,
  `reserved_at` int UNSIGNED DEFAULT NULL,
  `available_at` int UNSIGNED NOT NULL,
  `created_at` int UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `log_requests`
--

CREATE TABLE `log_requests` (
  `id` bigint UNSIGNED NOT NULL,
  `uri` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `query_string` longtext COLLATE utf8mb4_unicode_ci,
  `method` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `request_data` longtext COLLATE utf8mb4_unicode_ci,
  `ip` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `roles` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL COMMENT 'history roles',
  `browser` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `platform` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `device` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_ajax` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `log_requests`
--

INSERT INTO `log_requests` (`id`, `uri`, `query_string`, `method`, `request_data`, `ip`, `user_agent`, `user_id`, `roles`, `browser`, `platform`, `device`, `is_ajax`, `created_at`, `updated_at`) VALUES
(1, 'auth/register', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', NULL, '[]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-18 06:19:10', '2025-09-18 06:19:10'),
(2, 'auth/login', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', NULL, '[]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-18 06:19:15', '2025-09-18 06:19:15'),
(3, 'auth/login', NULL, 'POST', '{\"_token\":\"doHOYJ8s30NIomvYDrYYZclv8lftRG8YMLQ3uePn\",\"email\":\"superadmin@laravel12template.com\",\"password\":\"superadmin\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', NULL, '[]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-18 06:19:28', '2025-09-18 06:19:28'),
(4, 'auth/login', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', NULL, '[]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-18 06:19:30', '2025-09-18 06:19:30'),
(5, 'auth/login', NULL, 'POST', '{\"_token\":\"doHOYJ8s30NIomvYDrYYZclv8lftRG8YMLQ3uePn\",\"email\":\"superadmin@laravel12template.com\",\"password\":\"superadmin\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', NULL, '[]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-18 06:20:03', '2025-09-18 06:20:03'),
(6, 'auth/login', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', NULL, '[]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-18 06:20:05', '2025-09-18 06:20:05'),
(7, 'auth/login', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', NULL, '[]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-18 06:21:04', '2025-09-18 06:21:04'),
(8, 'auth/social-login/google', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', NULL, '[]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-18 06:21:22', '2025-09-18 06:21:22'),
(9, 'auth/login', NULL, 'POST', '{\"_token\":\"doHOYJ8s30NIomvYDrYYZclv8lftRG8YMLQ3uePn\",\"email\":\"admin@laravel12template.com\",\"password\":\"admin\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', NULL, '[]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-18 06:21:59', '2025-09-18 06:21:59'),
(10, 'auth/login', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', NULL, '[]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-18 06:22:00', '2025-09-18 06:22:00'),
(11, 'auth/social-login/github', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', NULL, '[]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-18 06:22:06', '2025-09-18 06:22:06'),
(12, '/', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', NULL, '[]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-18 06:23:54', '2025-09-18 06:23:54'),
(13, 'auth/login', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', NULL, '[]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-18 06:24:00', '2025-09-18 06:24:00'),
(14, 'auth/login', NULL, 'POST', '{\"_token\":\"jzywaV5OwM5Fx5MvFef3OJG934Gr5tyg7jUuQgtM\",\"email\":\"adminpendidikan@laravel12template.com\",\"password\":\"adminpendidikan\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', NULL, '[]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-18 06:24:07', '2025-09-18 06:24:07'),
(15, 'auth/login', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', NULL, '[]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-18 06:24:09', '2025-09-18 06:24:09'),
(16, 'auth/register', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', NULL, '[]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-18 06:24:20', '2025-09-18 06:24:20'),
(17, 'auth/register', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', NULL, '[]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-18 06:27:37', '2025-09-18 06:27:37'),
(18, 'auth/login', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', NULL, '[]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-18 06:27:40', '2025-09-18 06:27:40'),
(19, 'auth/login', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', NULL, '[]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-18 06:28:29', '2025-09-18 06:28:29'),
(20, 'auth/login', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', NULL, '[]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-18 06:29:40', '2025-09-18 06:29:40'),
(21, 'auth/login', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', NULL, '[]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-18 06:30:41', '2025-09-18 06:30:41'),
(22, 'auth/login', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', NULL, '[]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-18 06:36:26', '2025-09-18 06:36:26'),
(23, 'auth/login', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', NULL, '[]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-18 06:37:41', '2025-09-18 06:37:41'),
(24, 'auth/login', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', NULL, '[]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-18 06:38:52', '2025-09-18 06:38:52'),
(25, 'auth/login', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', NULL, '[]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-18 06:39:08', '2025-09-18 06:39:08'),
(26, 'auth/login', NULL, 'POST', '{\"_token\":\"jzywaV5OwM5Fx5MvFef3OJG934Gr5tyg7jUuQgtM\",\"email\":\"superadmin@laravel12template.com\",\"password\":\"superadmin\",\"g-recaptcha-response\":\"0cAFcWeA7fYk-eX8TaRQfoTmL1xm6O-A73kMK_Mvc_8Okls62ujLqi35x6-SZLpi2q3F0um2ndnUjZrgbtCz2OD0sXouEvT_hGo2UTDPpA8bVlCoteIcSRA9ILNUdbZwV42uEFZ6vgXibsksPjU-poTCh0MnHy0bjIKkNLLbmpFked5EwiDT_U1ib4TpnWlgnpVbADdcRh4y89xR8s-LoL6L2pIvrl_SwWkgKlGeSfu9imHwxGIjkka2I7FtRqUR_Njfo3P4XlXSen2bBDacAj4garQFtMYuKWvzuN4k5s51s6kpASq_1ent6hT8vgUcMwzU0PUFAlx9pc5cz4VgLGjezmrXfe_BxR3ZYj87X-yFZBXjl7bMLP62dJZcWEZEJcQ4q8To8CtyTlJAu-ePcWzOPuTD1WqT7YZR6c6Bk7_LYYAJ9m6Iv8jnfPvQJo9jt0LBz6UCkxt66CZ9MN-Beb_SjHnQWizaU2ml0V3LLAekoez77xHpi5FVfSU_z9Jp3sIGusKcPRbjeLLgebwnHsP51doDb0lxXTKAejjAfnRBO9ApLq9UdaNUnsZudjhmcKjGN0WqPdTS52_FkqJJbkXWnXNJBxm_44AusVSfOuUXQNHuHqV2E_ERD2m6Vfa0WFwdbWg0ai-uzsxMQu0s0L3nmJSVK-uY46EJXsbLqNuFSoJfP63jI7BXUeRlrSk1JHzjjKlX51bTxn9BAJsmymFAtcTZgKarPWxHZdgPLcjEebiTwp63ED-qORQFEzp6MsHIx6JhCYMq9Vnxw4hVLsWO2G8W3aQ-hceW0VKC9vsLcFs0VNZFLZR0LhPALpHrDRa_5KQ7EjKrmb3sdMxjVPTKbvseEbsN315GfDo2wOgTEh8INgUbmwC2CW6EqL4l7HrMOABuwkSblqekGVMA_jp9PAKDH7wALUPNgE8ALcnjMsTdxzV25YhLKvjtUdDlFWxkdvOQPIIQpM_XXzsS7EN8JjslggJblqH5YeGotLsX9gEFPHwa0WXJBe6LKCJt-0DLaQPhdvwXMTRlhYdlqYZyXbTtZq4wk5brTON7bCJTZLz8GwdKOT_dLHOEyTZEePUhenEs07SKLo8rgyXtoocxAry1qtAEPuQ0utrqL3YQG9bkaAxmvf6dgDxeda72buw40L_fuySajcWLkADhuze6vWT4YUva1iwxwoV3PO1ygcH_P3umg3q2DxJjgaJ8WFS4MK-evgfmIlnCWjtI8FqES-Wou83QVjnv8yefYFrrIQjtU-62wKRDfBoM8kZCkDXZ4xVjlHDzSxR3apUo3NrNxYtvgc1MnwxloQGNJPuNcDcVzk8yVyRy-rGlpbZiLyLDgiWNtruvs_AoQRJkohEjqzJcCcIvZ83Mmh7DaQpoCg3O4YaX8Bm-MVMyyzE_XXIXfgc7ePuM-t7wrQtK4Jx4ojuwXc_7hRBKPDI8mVsoqi-6TBn7NptYQeud1pbQHAplg6TkXUpG9OHpfQahKOjrfDTvDecDhxuaAWgtJOHK5ocdSUtXcHqUdMovr2ThIsU70rab4Wm7SsBICZ0zHjuS-528kLdsOhkzhLq42wI9gcEt7ptwJe6VE\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', NULL, '[]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-18 06:39:38', '2025-09-18 06:39:38'),
(27, 'dashboard', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-18 06:39:39', '2025-09-18 06:39:39'),
(28, 'crud-examples', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-18 06:39:54', '2025-09-18 06:39:54'),
(29, 'user-management/users', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-18 06:40:07', '2025-09-18 06:40:07'),
(30, 'banks', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-18 06:40:21', '2025-09-18 06:40:21'),
(31, 'banks/1/edit', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-18 06:40:29', '2025-09-18 06:40:29'),
(32, 'crud-examples', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-18 06:40:38', '2025-09-18 06:40:38'),
(33, 'students', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-18 06:40:56', '2025-09-18 06:40:56'),
(34, '/', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', NULL, '[]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-25 08:35:14', '2025-09-25 08:35:14'),
(35, 'auth/login', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', NULL, '[]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-25 08:35:21', '2025-09-25 08:35:21'),
(36, 'auth/login', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', NULL, '[]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-25 08:35:24', '2025-09-25 08:35:24'),
(37, 'auth/login', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', NULL, '[]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-25 08:36:56', '2025-09-25 08:36:56'),
(38, 'auth/login', NULL, 'POST', '{\"_token\":\"dMXQf036y7Knr61whsGfOIOFRPpCbw6ixjkzzL7V\",\"email\":\"lostsaga06k@gmail.com\",\"password\":\"123456\",\"g-recaptcha-response\":\"0cAFcWeA6qYCDcE6u9jhgQXkRuYZVlTDJLorSxf0Ifk6eBcK4roOk2JFRxxWZWil0g5Ek50JDCp7Doez5mlK40Grq6a5p4RgLcYU7TYGW44piMtjaPfBoRs1VeJu8h_-mhPYisLX9jV0936TEmyHpIR8n_oT_AlCc4YHc8uAyyOinCELMIS2PrNJO3eEt0Snp5C179ZW7droZRoVropwCtoi3x52d7DB6Kda0qhPLUw_0a8njtdME8ECPLFt0RCl8qmdErDs9D36nc2b2l0FL755PpWC25BGP7EbsenaTDgZntx6W9nnqPBUf_6ugzb2Zf0LMDFs143gIFXxivVJGO64Q-Ffk0ks68qFymK0iGRHeX8601Tk-lShu3jzfUQXGU0uJhJiIgoIneO3Md787QMQcmg0J7aPDV6zoe3JrQrmMZTo4xoXv28uHHtnIwtILhEb5fi-EDvzK7xR11v5ElvZH2RW6NQZTtKVsBdP6BjHaEzbJzjTvamNa9jie9iTOgqCwIz_hxnUbwtghqy1DbyyoggOCJlEU8-SUin8cr9eNg_aAhUanSTM1dk_rtXg32damUv2B5dyKNShJD0xV-9sPU2CLXv-hovcIq1yq5YQ4Wqijf5kNd-MzMqwMhu_51SPuqT_ED03ZEWaHT1YQERIvCs719WybQVI5UpVFCDjCzIKM3DjF5zV0VoNrSt1L33TO0_7LtQSCueQmi2VAORy_V1ecgoKlOIFrSJXo73wQmE8SlpwYTUixJKkvOv8i6KCsXbWoElqOfnQL6DR6MAmuxDbabo-y2fwX-je_mPbkfxsaKNZYSeBZpJAnI5yUPv7xGbe_aCI0jMfzOnjF3PBk6-TZJtPsuXB3YRzvR368XXTGt27HNYtHPwCg-kOits0LixZCs6s81-4j4TcrUj9zy2foMOtCabgaU4wjI6HpEOtl8QFHTy6td-LgTZ5aBv0TlTzLV099nndLga0jhPWxvyE0Jtpxy7l3mEP3riu2iO0sJkUYSx4exsXXaJstNFvhyqtgOdhAHZRWIqEdzWwkC5WBCC3btj70xh0JWyelVz2MCLVaX2da7OVsx9_1DQVYX7dhnkhU4ljKjp-33haR7SVGADD2h2ZGXYX0xk2i25ehYWG0XaBytqKXnun5XfDe4B8-gZly5JZsF6P6MAHlzESVXUiv8T4EZQOrywX_DaJPDQ3zknIdEP7dqZcQDe3d7hibFM8zs-e6Ie6rELo25rLAvd0LA1vp6NtdB7FAZlfMRc8EiH65BXkaF1Os-3R3jWKSPezMjAR0-k50UUkwq5sR8dqRSF4NdmowqrxEq5TJpzVyIngCG6tPtxM8eVgAVsOXr51QjrAF3DdM_Jcf0MpL5h4Z-stbUomaZqDGA1y_StnHyhdjAHOKOrbsLC7V-DRnsPhQUut0U-eHhSeLjjmPQXIWF8GhqcZOw9OnKZdp4Goby_4K-eTJ-dvSrY6d-85IAeob4QyswsDuzl0Bez2QosNx7U2mxIG8pm-R1SoZlFFaSx9y6FOAKxNVTOKAyTNfTHtNRU3cU7MNyRage3oHk81m3XjrcjPFbvv9o_72tACukL0cr0ePPNrp_FuTAq-zBxoXS\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', NULL, '[]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-25 08:37:11', '2025-09-25 08:37:11'),
(39, 'auth/login', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', NULL, '[]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-25 08:37:14', '2025-09-25 08:37:14'),
(40, 'auth/login', NULL, 'POST', '{\"_token\":\"dMXQf036y7Knr61whsGfOIOFRPpCbw6ixjkzzL7V\",\"email\":\"superadmin@laravel12template.com\",\"password\":\"superadmin\",\"g-recaptcha-response\":\"0cAFcWeA436PDl2XpdDgRMmmpkqirJqNUvUvjjeXu4V6tuq7FJrE_56VtGOBgf0FZ-6_d9RwmSKdKdSpVlDkPlnJ9U1K8PpX94p2hc5s5B34KMpk-JOOZpe3jKVfZcia4ZBx2JKEWGWlAJYf-q8-IXmkk85ttEbE2xNpinjrJzijWy7cHhz66AwVh0czwCMzO1KCJbqSh9hNA9qa8gSilqQj1Y_EkuvQglDyyzpe4pEWCgVEnSpoDuIZ7VV4dh0y_QTY7ejVKJYd6F-NCEtRGcnyuzjHw6oM_QhPIXcIX2EiYaeGH8TT1hLfiSEIEnmQ0HIBmLrqf9qqex4yp-enkGpCYN20DL5Kuh6FOofgg294z1QFBYLexK7NBN7-Le5E1vP9dwTIntcA3p6nTyomxqSCv2odE_lUJQN2iM2gbQ9T5sA7z3WH6ysqO1JvoJBNIipDN2HV78d7OxKUVE8WyY6v23DzMhYMeat6-WkQPicpefakUUxM7tEeoD8kkNYiHDatFlOzbCa07sqXZDyZ-dHVN9wM4O8deYF7k93hjML2a6Lij4IokWKqsgWRxnmKC4R6vIE0LRsN_aRS453SahMSxYZSxfGT2n-taQuJLpv4h4xRkgqpC1_Bg7EFvGHc_6jWhQx2v2F7PVS4nnRB6fQG6jlYuYR_7cEwzOCuGJKqQHgJsWRfb6yesHR2fhYTFysUnl6TKaEyhGIBsaI_nyT6UIiUb_O9BmT76txjsfoeI6P-jVjsfvGppP7DFpsGajrnebgdfN3LRLDS5Lj-IPjSx2qdcMDGLaSIylG8RENJeEMN74ZAN4g-QvvFSBiFOXWPxI_eRfmDRY1k_EAke-8duW_a1wGC-wQ-OomGqIMZgzMkcn_I-tWqNTgyXhjxctgZB2c3WA8YJCRyKYFZ5ih3MdWPzg6QIgFvrMHdnoeIhL4ExfehNL_BBWfcGABwjVvnP48bD8ox1BX4D6X1Zpo2zAXtLVd2k-NNsjm_nAJqY5Uus-nHhcWH6bQ4kbVxBUITefPZzffZTySpRNCodV-bAWpDzKgtrMGK6Qo9f_8X5gyZy60ofzr-3rJilRJHfbOk-pa-0-xOi5EDD-eDBM4tzxCALwHiKmUyda01p_N3E9dgDqJPLW7VRsaO2J4NXdTewB348nXyTsyQfyboR8sAdIRROsC717HLr2QyPRngej8UdQNXCdhj50ipbb1lIG7_rh2w2z-0YtrHqbG5yQaK3G0KHK3Qk1u00bzUgDg1xqvGQxGglhA0xgkhTXtkJDn9Bp-dzW53_PhIGLtnAc_oVJorEkYOMhUidAb4LDw-lqUZqEHgzA1C2Kb5WY2Ugio01rJb9mi_93CHLfnMrFESaSeK-byBX6qvbUqjZrlDJ9UBwcrp0jVCjDEFmjY_CpHYIsbgaGvi-Z0ISSxgrLgEiSPADZ4I4vYRd-3huXkgeRGhZQZaffa2f33B4aoURpU6Zx8bLS-5Bqg4L8RkccARD4Ksq1-k_OFAGzw1J5rvk6pQkZC5UPtUCiep9VO4vhym7WGXfuthYAG7lQwiLGH3znt7ijl95ltGH4_Q0mCCpiqMbFbfvgizU\",\"remember\":\"on\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', NULL, '[]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-25 08:42:38', '2025-09-25 08:42:38'),
(41, 'dashboard', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-25 08:42:40', '2025-09-25 08:42:40'),
(42, 'crud-examples', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-25 08:42:57', '2025-09-25 08:42:57'),
(43, 'yajra-crud-examples', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-25 08:45:18', '2025-09-25 08:45:18'),
(44, 'yajra-crud-examples/ajax', '_=1758789918908&columns%5B0%5D%5Bdata%5D=DT_RowIndex&columns%5B0%5D%5Bname%5D=DT_RowIndex&columns%5B0%5D%5Bsearchable%5D=false&columns%5B0%5D%5Borderable%5D=false&columns%5B0%5D%5Bsearch%5D%5Bvalue%5D=&columns%5B0%5D%5Bsearch%5D%5Bregex%5D=false&columns%5B1%5D%5Bdata%5D=text&columns%5B1%5D%5Bname%5D=text&columns%5B1%5D%5Bsearchable%5D=true&columns%5B1%5D%5Borderable%5D=true&columns%5B1%5D%5Bsearch%5D%5Bvalue%5D=&columns%5B1%5D%5Bsearch%5D%5Bregex%5D=false&columns%5B2%5D%5Bdata%5D=barcode&columns%5B2%5D%5Bname%5D=barcode&columns%5B2%5D%5Bsearchable%5D=true&columns%5B2%5D%5Borderable%5D=true&columns%5B2%5D%5Bsearch%5D%5Bvalue%5D=&columns%5B2%5D%5Bsearch%5D%5Bregex%5D=false&columns%5B3%5D%5Bdata%5D=qr_code&columns%5B3%5D%5Bname%5D=qr_code&columns%5B3%5D%5Bsearchable%5D=true&columns%5B3%5D%5Borderable%5D=true&columns%5B3%5D%5Bsearch%5D%5Bvalue%5D=&columns%5B3%5D%5Bsearch%5D%5Bregex%5D=false&columns%5B4%5D%5Bdata%5D=email&columns%5B4%5D%5Bname%5D=email&columns%5B4%5D%5Bsearchable%5D=true&columns%5B4%5D%5Borderable%5D=true&columns%5B4%5D%5Bsearch%5D%5Bvalue%5D=&columns%5B4%5D%5Bsearch%5D%5Bregex%5D=false&columns%5B5%5D%5Bdata%5D=number&columns%5B5%5D%5Bname%5D=number&columns%5B5%5D%5Bsearchable%5D=true&columns%5B5%5D%5Borderable%5D=true&columns%5B5%5D%5Bsearch%5D%5Bvalue%5D=&columns%5B5%5D%5Bsearch%5D%5Bregex%5D=false&columns%5B6%5D%5Bdata%5D=currency&columns%5B6%5D%5Bname%5D=currency&columns%5B6%5D%5Bsearchable%5D=true&columns%5B6%5D%5Borderable%5D=true&columns%5B6%5D%5Bsearch%5D%5Bvalue%5D=&columns%5B6%5D%5Bsearch%5D%5Bregex%5D=false&columns%5B7%5D%5Bdata%5D=currency_idr&columns%5B7%5D%5Bname%5D=currency_idr&columns%5B7%5D%5Bsearchable%5D=true&columns%5B7%5D%5Borderable%5D=true&columns%5B7%5D%5Bsearch%5D%5Bvalue%5D=&columns%5B7%5D%5Bsearch%5D%5Bregex%5D=false&columns%5B8%5D%5Bdata%5D=select&columns%5B8%5D%5Bname%5D=select&columns%5B8%5D%5Bsearchable%5D=true&columns%5B8%5D%5Borderable%5D=true&columns%5B8%5D%5Bsearch%5D%5Bvalue%5D=&columns%5B8%5D%5Bsearch%5D%5Bregex%5D=false&columns%5B9%5D%5Bdata%5D=select2&columns%5B9%5D%5Bname%5D=select2&columns%5B9%5D%5Bsearchable%5D=true&columns%5B9%5D%5Borderable%5D=true&columns%5B9%5D%5Bsearch%5D%5Bvalue%5D=&columns%5B9%5D%5Bsearch%5D%5Bregex%5D=false&columns%5B10%5D%5Bdata%5D=select2_multiple&columns%5B10%5D%5Bname%5D=select2_multiple&columns%5B10%5D%5Bsearchable%5D=true&columns%5B10%5D%5Borderable%5D=true&columns%5B10%5D%5Bsearch%5D%5Bvalue%5D=&columns%5B10%5D%5Bsearch%5D%5Bregex%5D=false&columns%5B11%5D%5Bdata%5D=textarea&columns%5B11%5D%5Bname%5D=textarea&columns%5B11%5D%5Bsearchable%5D=true&columns%5B11%5D%5Borderable%5D=true&columns%5B11%5D%5Bsearch%5D%5Bvalue%5D=&columns%5B11%5D%5Bsearch%5D%5Bregex%5D=false&columns%5B12%5D%5Bdata%5D=radio&columns%5B12%5D%5Bname%5D=radio&columns%5B12%5D%5Bsearchable%5D=true&columns%5B12%5D%5Borderable%5D=true&columns%5B12%5D%5Bsearch%5D%5Bvalue%5D=&columns%5B12%5D%5Bsearch%5D%5Bregex%5D=false&columns%5B13%5D%5Bdata%5D=checkbox&columns%5B13%5D%5Bname%5D=checkbox&columns%5B13%5D%5Bsearchable%5D=true&columns%5B13%5D%5Borderable%5D=true&columns%5B13%5D%5Bsearch%5D%5Bvalue%5D=&columns%5B13%5D%5Bsearch%5D%5Bregex%5D=false&columns%5B14%5D%5Bdata%5D=checkbox2&columns%5B14%5D%5Bname%5D=checkbox2&columns%5B14%5D%5Bsearchable%5D=true&columns%5B14%5D%5Borderable%5D=true&columns%5B14%5D%5Bsearch%5D%5Bvalue%5D=&columns%5B14%5D%5Bsearch%5D%5Bregex%5D=false&columns%5B15%5D%5Bdata%5D=tags&columns%5B15%5D%5Bname%5D=tags&columns%5B15%5D%5Bsearchable%5D=true&columns%5B15%5D%5Borderable%5D=true&columns%5B15%5D%5Bsearch%5D%5Bvalue%5D=&columns%5B15%5D%5Bsearch%5D%5Bregex%5D=false&columns%5B16%5D%5Bdata%5D=file&columns%5B16%5D%5Bname%5D=file&columns%5B16%5D%5Bsearchable%5D=true&columns%5B16%5D%5Borderable%5D=true&columns%5B16%5D%5Bsearch%5D%5Bvalue%5D=&columns%5B16%5D%5Bsearch%5D%5Bregex%5D=false&columns%5B17%5D%5Bdata%5D=image&columns%5B17%5D%5Bname%5D=image&columns%5B17%5D%5Bsearchable%5D=true&columns%5B17%5D%5Borderable%5D=true&columns%5B17%5D%5Bsearch%5D%5Bvalue%5D=&columns%5B17%5D%5Bsearch%5D%5Bregex%5D=false&columns%5B18%5D%5Bdata%5D=date&columns%5B18%5D%5Bname%5D=date&columns%5B18%5D%5Bsearchable%5D=true&columns%5B18%5D%5Borderable%5D=true&columns%5B18%5D%5Bsearch%5D%5Bvalue%5D=&columns%5B18%5D%5Bsearch%5D%5Bregex%5D=false&columns%5B19%5D%5Bdata%5D=time&columns%5B19%5D%5Bname%5D=time&columns%5B19%5D%5Bsearchable%5D=true&columns%5B19%5D%5Borderable%5D=true&columns%5B19%5D%5Bsearch%5D%5Bvalue%5D=&columns%5B19%5D%5Bsearch%5D%5Bregex%5D=false&columns%5B20%5D%5Bdata%5D=color&columns%5B20%5D%5Bname%5D=color&columns%5B20%5D%5Bsearchable%5D=true&columns%5B20%5D%5Borderable%5D=true&columns%5B20%5D%5Bsearch%5D%5Bvalue%5D=&columns%5B20%5D%5Bsearch%5D%5Bregex%5D=false&columns%5B21%5D%5Bdata%5D=created_at&columns%5B21%5D%5Bname%5D=created_at&columns%5B21%5D%5Bsearchable%5D=true&columns%5B21%5D%5Borderable%5D=true&columns%5B21%5D%5Bsearch%5D%5Bvalue%5D=&columns%5B21%5D%5Bsearch%5D%5Bregex%5D=false&columns%5B22%5D%5Bdata%5D=updated_at&columns%5B22%5D%5Bname%5D=updated_at&columns%5B22%5D%5Bsearchable%5D=true&columns%5B22%5D%5Borderable%5D=true&columns%5B22%5D%5Bsearch%5D%5Bvalue%5D=&columns%5B22%5D%5Bsearch%5D%5Bregex%5D=false&columns%5B23%5D%5Bdata%5D=created_by&columns%5B23%5D%5Bname%5D=createdBy.name&columns%5B23%5D%5Bsearchable%5D=true&columns%5B23%5D%5Borderable%5D=true&columns%5B23%5D%5Bsearch%5D%5Bvalue%5D=&columns%5B23%5D%5Bsearch%5D%5Bregex%5D=false&columns%5B24%5D%5Bdata%5D=last_updated_by&columns%5B24%5D%5Bname%5D=lastUpdatedBy.name&columns%5B24%5D%5Bsearchable%5D=true&columns%5B24%5D%5Borderable%5D=true&columns%5B24%5D%5Bsearch%5D%5Bvalue%5D=&columns%5B24%5D%5Bsearch%5D%5Bregex%5D=false&columns%5B25%5D%5Bdata%5D=action&columns%5B25%5D%5Bname%5D=action&columns%5B25%5D%5Bsearchable%5D=false&columns%5B25%5D%5Borderable%5D=false&columns%5B25%5D%5Bsearch%5D%5Bvalue%5D=&columns%5B25%5D%5Bsearch%5D%5Bregex%5D=false&draw=1&isAjaxYajra=&length=10&order%5B0%5D%5Bcolumn%5D=0&order%5B0%5D%5Bdir%5D=asc&search%5Bvalue%5D=&search%5Bregex%5D=false&start=0', 'GET', '{\"isAjaxYajra\":null,\"draw\":\"1\",\"columns\":[{\"data\":\"DT_RowIndex\",\"name\":\"DT_RowIndex\",\"searchable\":\"false\",\"orderable\":\"false\",\"search\":{\"value\":null,\"regex\":\"false\"}},{\"data\":\"text\",\"name\":\"text\",\"searchable\":\"true\",\"orderable\":\"true\",\"search\":{\"value\":null,\"regex\":\"false\"}},{\"data\":\"barcode\",\"name\":\"barcode\",\"searchable\":\"true\",\"orderable\":\"true\",\"search\":{\"value\":null,\"regex\":\"false\"}},{\"data\":\"qr_code\",\"name\":\"qr_code\",\"searchable\":\"true\",\"orderable\":\"true\",\"search\":{\"value\":null,\"regex\":\"false\"}},{\"data\":\"email\",\"name\":\"email\",\"searchable\":\"true\",\"orderable\":\"true\",\"search\":{\"value\":null,\"regex\":\"false\"}},{\"data\":\"number\",\"name\":\"number\",\"searchable\":\"true\",\"orderable\":\"true\",\"search\":{\"value\":null,\"regex\":\"false\"}},{\"data\":\"currency\",\"name\":\"currency\",\"searchable\":\"true\",\"orderable\":\"true\",\"search\":{\"value\":null,\"regex\":\"false\"}},{\"data\":\"currency_idr\",\"name\":\"currency_idr\",\"searchable\":\"true\",\"orderable\":\"true\",\"search\":{\"value\":null,\"regex\":\"false\"}},{\"data\":\"select\",\"name\":\"select\",\"searchable\":\"true\",\"orderable\":\"true\",\"search\":{\"value\":null,\"regex\":\"false\"}},{\"data\":\"select2\",\"name\":\"select2\",\"searchable\":\"true\",\"orderable\":\"true\",\"search\":{\"value\":null,\"regex\":\"false\"}},{\"data\":\"select2_multiple\",\"name\":\"select2_multiple\",\"searchable\":\"true\",\"orderable\":\"true\",\"search\":{\"value\":null,\"regex\":\"false\"}},{\"data\":\"textarea\",\"name\":\"textarea\",\"searchable\":\"true\",\"orderable\":\"true\",\"search\":{\"value\":null,\"regex\":\"false\"}},{\"data\":\"radio\",\"name\":\"radio\",\"searchable\":\"true\",\"orderable\":\"true\",\"search\":{\"value\":null,\"regex\":\"false\"}},{\"data\":\"checkbox\",\"name\":\"checkbox\",\"searchable\":\"true\",\"orderable\":\"true\",\"search\":{\"value\":null,\"regex\":\"false\"}},{\"data\":\"checkbox2\",\"name\":\"checkbox2\",\"searchable\":\"true\",\"orderable\":\"true\",\"search\":{\"value\":null,\"regex\":\"false\"}},{\"data\":\"tags\",\"name\":\"tags\",\"searchable\":\"true\",\"orderable\":\"true\",\"search\":{\"value\":null,\"regex\":\"false\"}},{\"data\":\"file\",\"name\":\"file\",\"searchable\":\"true\",\"orderable\":\"true\",\"search\":{\"value\":null,\"regex\":\"false\"}},{\"data\":\"image\",\"name\":\"image\",\"searchable\":\"true\",\"orderable\":\"true\",\"search\":{\"value\":null,\"regex\":\"false\"}},{\"data\":\"date\",\"name\":\"date\",\"searchable\":\"true\",\"orderable\":\"true\",\"search\":{\"value\":null,\"regex\":\"false\"}},{\"data\":\"time\",\"name\":\"time\",\"searchable\":\"true\",\"orderable\":\"true\",\"search\":{\"value\":null,\"regex\":\"false\"}},{\"data\":\"color\",\"name\":\"color\",\"searchable\":\"true\",\"orderable\":\"true\",\"search\":{\"value\":null,\"regex\":\"false\"}},{\"data\":\"created_at\",\"name\":\"created_at\",\"searchable\":\"true\",\"orderable\":\"true\",\"search\":{\"value\":null,\"regex\":\"false\"}},{\"data\":\"updated_at\",\"name\":\"updated_at\",\"searchable\":\"true\",\"orderable\":\"true\",\"search\":{\"value\":null,\"regex\":\"false\"}},{\"data\":\"created_by\",\"name\":\"createdBy.name\",\"searchable\":\"true\",\"orderable\":\"true\",\"search\":{\"value\":null,\"regex\":\"false\"}},{\"data\":\"last_updated_by\",\"name\":\"lastUpdatedBy.name\",\"searchable\":\"true\",\"orderable\":\"true\",\"search\":{\"value\":null,\"regex\":\"false\"}},{\"data\":\"action\",\"name\":\"action\",\"searchable\":\"false\",\"orderable\":\"false\",\"search\":{\"value\":null,\"regex\":\"false\"}}],\"order\":[{\"column\":\"0\",\"dir\":\"asc\"}],\"start\":\"0\",\"length\":\"10\",\"search\":{\"value\":null,\"regex\":\"false\"},\"_\":\"1758789918908\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 1, '2025-09-25 08:45:20', '2025-09-25 08:45:20'),
(45, 'crud-examples', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-25 08:45:24', '2025-09-25 08:45:24'),
(46, 'crud-examples/create', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-25 08:45:28', '2025-09-25 08:45:28'),
(47, 'crud-examples/create', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-25 08:45:31', '2025-09-25 08:45:31'),
(48, 'ajax-crud-examples', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-25 08:48:37', '2025-09-25 08:48:37'),
(49, 'crud-examples/create', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 1, '2025-09-25 08:48:45', '2025-09-25 08:48:45'),
(50, 'yajra-ajax-crud-examples', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-25 08:48:57', '2025-09-25 08:48:57'),
(51, 'crud-examples/create', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 1, '2025-09-25 08:49:03', '2025-09-25 08:49:03'),
(52, 'crud-examples', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-25 08:51:25', '2025-09-25 08:51:25'),
(53, 'profile', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-25 08:51:58', '2025-09-25 08:51:58'),
(54, 'mysql-all', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-25 08:52:01', '2025-09-25 08:52:01'),
(55, 'profile', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-25 09:28:09', '2025-09-25 09:28:09'),
(56, 'students', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-25 09:28:42', '2025-09-25 09:28:42'),
(57, 'students/196/edit', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-25 09:28:50', '2025-09-25 09:28:50'),
(58, 'faculties', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-25 09:28:56', '2025-09-25 09:28:56'),
(59, 'faculties/24/edit', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-25 09:29:02', '2025-09-25 09:29:02'),
(60, 'study-programs', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-25 09:29:18', '2025-09-25 09:29:18'),
(61, 'study-programs/88/edit', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-25 09:29:30', '2025-09-25 09:29:30'),
(62, 'faculty-leaders', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-25 09:29:36', '2025-09-25 09:29:36'),
(63, 'ormawas', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-25 09:29:48', '2025-09-25 09:29:48'),
(64, 'works', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-09-25 09:29:57', '2025-09-25 09:29:57'),
(65, '/', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-11-08 13:37:22', '2025-11-08 13:37:22'),
(66, 'dashboard', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-11-08 13:37:31', '2025-11-08 13:37:31'),
(67, 'backup-databases', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-11-08 13:37:54', '2025-11-08 13:37:54'),
(68, 'backup-databases/create', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-11-08 13:37:59', '2025-11-08 13:37:59'),
(69, 'dashboard', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-11-08 13:38:04', '2025-11-08 13:38:04'),
(70, 'crud-examples', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-11-08 13:38:06', '2025-11-08 13:38:06'),
(71, 'students', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-11-08 13:38:15', '2025-11-08 13:38:15'),
(72, 'students/196/edit', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-11-08 13:38:29', '2025-11-08 13:38:29'),
(73, 'students/196', NULL, 'DELETE', '{\"_method\":\"DELETE\",\"_token\":\"w4QJlgYJMqd77TSeBLjG5apRRdJEtbY9Q87FgNVp\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-11-08 13:38:37', '2025-11-08 13:38:37'),
(74, 'students', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-11-08 13:38:39', '2025-11-08 13:38:39'),
(75, 'students/188', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-11-08 13:38:46', '2025-11-08 13:38:46'),
(76, 'datatable', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-11-08 13:39:04', '2025-11-08 13:39:04'),
(77, 'profile', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-11-08 13:39:15', '2025-11-08 13:39:15'),
(78, 'mysql-all', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-11-08 13:39:24', '2025-11-08 13:39:24'),
(79, 'ubuntu', 'database=ci4', 'GET', '{\"database\":\"ci4\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-11-08 13:39:41', '2025-11-08 13:39:41'),
(80, 'ubuntu', '_token=w4QJlgYJMqd77TSeBLjG5apRRdJEtbY9Q87FgNVp&redirect_folder=%2Fvar%2Fwww', 'GET', '{\"_token\":\"w4QJlgYJMqd77TSeBLjG5apRRdJEtbY9Q87FgNVp\",\"redirect_folder\":\"\\/var\\/www\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-11-08 13:39:56', '2025-11-08 13:39:56'),
(81, 'ubuntu', 'folder=eyJpdiI6IjZBQ2dxUFlQQjBXdElvUXpnSUxLdmc9PSIsInZhbHVlIjoiWFYyQklWeXNOWkx5Uno3RUgyb2JRQT09IiwibWFjIjoiMDJjNGY4MTUyMTFkYTBmYjhhY2ZhZjc5ZDUyOTE3MDkzZmYyMTdkZWU4YzYwMGFmZjQ5YzM4ZjY0NDVjYWQ2NSIsInRhZyI6IiJ9', 'GET', '{\"folder\":\"eyJpdiI6IjZBQ2dxUFlQQjBXdElvUXpnSUxLdmc9PSIsInZhbHVlIjoiWFYyQklWeXNOWkx5Uno3RUgyb2JRQT09IiwibWFjIjoiMDJjNGY4MTUyMTFkYTBmYjhhY2ZhZjc5ZDUyOTE3MDkzZmYyMTdkZWU4YzYwMGFmZjQ5YzM4ZjY0NDVjYWQ2NSIsInRhZyI6IiJ9\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-11-08 13:39:57', '2025-11-08 13:39:57'),
(82, 'ubuntu', 'database=ci4', 'GET', '{\"database\":\"ci4\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-11-08 13:40:10', '2025-11-08 13:40:10'),
(83, 'ubuntu', 'action=json&database=ci4&table=tbl_kodepos', 'GET', '{\"database\":\"ci4\",\"table\":\"tbl_kodepos\",\"action\":\"json\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-11-08 13:40:26', '2025-11-08 13:40:26'),
(84, 'ubuntu', 'action=json&database=ci4&table=agama', 'GET', '{\"database\":\"ci4\",\"table\":\"agama\",\"action\":\"json\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-11-08 13:40:54', '2025-11-08 13:40:54'),
(85, 'ubuntu', 'database=ci4&table=users', 'GET', '{\"database\":\"ci4\",\"table\":\"users\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-11-08 13:41:43', '2025-11-08 13:41:43'),
(86, 'ubuntu/mysql/ci4/users/json-paginate', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-11-08 13:41:48', '2025-11-08 13:41:48'),
(87, 'settings/all', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-11-08 13:42:17', '2025-11-08 13:42:17'),
(88, 'mysql-all', NULL, 'GET', '[]', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-11-08 13:42:22', '2025-11-08 13:42:22'),
(89, 'ubuntu', 'database=ci4', 'GET', '{\"database\":\"ci4\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-11-08 13:42:27', '2025-11-08 13:42:27'),
(90, 'ubuntu', 'database=ci4&table=akademik_krs', 'GET', '{\"database\":\"ci4\",\"table\":\"akademik_krs\"}', '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/142.0.0.0 Safari/537.36', 1, '[\"superadmin\"]', 'Chrome', 'Windows', 'WebKit', 0, '2025-11-08 13:42:58', '2025-11-08 13:42:58');

-- --------------------------------------------------------

--
-- Table structure for table `menus`
--

CREATE TABLE `menus` (
  `id` bigint UNSIGNED NOT NULL,
  `menu_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `route_name` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `uri` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_blank` tinyint(1) NOT NULL DEFAULT '0',
  `icon` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `permission` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active_if_url_includes` text COLLATE utf8mb4_unicode_ci,
  `parent_menu_id` bigint UNSIGNED DEFAULT NULL,
  `menu_group_id` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `menus`
--

INSERT INTO `menus` (`id`, `menu_name`, `route_name`, `uri`, `is_blank`, `icon`, `permission`, `is_active_if_url_includes`, `parent_menu_id`, `menu_group_id`, `created_at`, `updated_at`) VALUES
(1, 'Beranda', 'dashboard.index', NULL, 0, 'fas fa-fire', NULL, 'dashboard*', NULL, 1, '2025-09-18 06:17:47', '2025-09-18 06:17:47'),
(2, 'Contoh CRUD', 'crud-examples.index', NULL, 0, 'fas fa-atom', 'Contoh CRUD', 'crud-examples*', NULL, 1, '2025-09-18 06:17:47', '2025-09-18 06:17:47'),
(3, 'Contoh CRUD Yajra', 'crud-examples.index-yajra', NULL, 0, 'fas fa-atom', 'Contoh CRUD Yajra', 'yajra-crud-examples*', NULL, 1, '2025-09-18 06:17:47', '2025-09-18 06:17:47'),
(4, 'Contoh CRUD Ajax', 'crud-examples.index-ajax', NULL, 0, 'fas fa-atom', 'Contoh CRUD Yajra', 'ajax-crud-examples*', NULL, 1, '2025-09-18 06:17:47', '2025-09-18 06:17:47'),
(5, 'Contoh CRUD Ajax Yajra', 'crud-examples.index-ajax-yajra', NULL, 0, 'fas fa-atom', 'Contoh CRUD Ajax Yajra', 'yajra-ajax-crud-examples*', NULL, 1, '2025-09-18 06:17:47', '2025-09-18 06:17:47'),
(6, 'Bank', NULL, NULL, 0, 'fas fa-university', NULL, NULL, NULL, 1, '2025-09-18 06:17:47', '2025-09-18 06:17:47'),
(7, 'Bank', 'banks.index', NULL, 0, 'fas fa-university', 'Bank', 'banks*', 6, NULL, '2025-09-18 06:17:47', '2025-09-18 06:17:47'),
(8, 'Deposito', 'bank-deposits.index', NULL, 0, 'fas fa-dollar', 'Deposito Bank', 'bank-deposits*', 6, NULL, '2025-09-18 06:17:47', '2025-09-18 06:17:47'),
(9, 'Riwayat Deposito', 'bank-deposit-histories.index', NULL, 0, 'fas fa-dollar', 'Riwayat Deposito Bank', 'bank-deposit-histories*', 6, NULL, '2025-09-18 06:17:47', '2025-09-18 06:17:47'),
(10, 'Pendidikan', NULL, NULL, 0, 'fas fa-graduation-cap', NULL, NULL, NULL, 1, '2025-09-18 06:17:47', '2025-09-18 06:17:47'),
(11, 'Mahasiswa', 'students.index', NULL, 0, 'fas fa-users', 'Mahasiswa', 'students*', 10, NULL, '2025-09-18 06:17:47', '2025-09-18 06:17:47'),
(12, 'Alumni', 'alumnis.index', NULL, 0, 'fas fa-users', 'Alumni', 'alumnis*', 10, NULL, '2025-09-18 06:17:47', '2025-09-18 06:17:47'),
(13, 'Fakultas', 'faculties.index', NULL, 0, 'fas fa-university', 'Fakultas', 'faculties*', 10, NULL, '2025-09-18 06:17:47', '2025-09-18 06:17:47'),
(14, 'Program Studi', 'study-programs.index', NULL, 0, 'fas fa-book', 'Program Studi', 'study-programs*', 10, NULL, '2025-09-18 06:17:47', '2025-09-18 06:17:47'),
(15, 'Pimpinan Fakultas', 'faculty-leaders.index', NULL, 0, 'fas fa-user-plus', 'Pimpinan Fakultas', 'faculty-leaders*', 10, NULL, '2025-09-18 06:17:47', '2025-09-18 06:17:47'),
(16, 'Ormawa', 'ormawas.index', NULL, 0, 'fas fa-sitemap', 'Ormawa', 'ormawas*', 10, NULL, '2025-09-18 06:17:47', '2025-09-18 06:17:47'),
(17, 'Pekerjaan', 'works.index', NULL, 0, 'fas fa-bag', 'Pekerjaan', 'works*', 10, NULL, '2025-09-18 06:17:47', '2025-09-18 06:17:47'),
(18, 'Stisla Example', NULL, NULL, 0, 'fas fa-caret-square-down', 'Stisla Example', NULL, NULL, 1, '2025-09-18 06:17:47', '2025-09-18 06:17:47'),
(19, 'Datatable', 'datatable.index', NULL, 0, 'fas fa-table', 'Stisla Example', 'datatable*', 18, NULL, '2025-09-18 06:17:47', '2025-09-18 06:17:47'),
(20, 'Form', 'form.index', NULL, 0, 'fas fa-file-alt', 'Stisla Example', 'form*', 18, NULL, '2025-09-18 06:17:47', '2025-09-18 06:17:47'),
(21, 'Chart JS', 'chart-js.index', NULL, 0, 'fas fa-chart-line', 'Stisla Example', 'chart-js*', 18, NULL, '2025-09-18 06:17:47', '2025-09-18 06:17:47'),
(22, 'Pricing', 'pricing.index', NULL, 0, 'fas fa-dollar', 'Stisla Example', 'pricing*', 18, NULL, '2025-09-18 06:17:47', '2025-09-18 06:17:47'),
(23, 'Invoice', 'invoice.index', NULL, 0, 'fas fa-dollar', 'Stisla Example', 'invoice*', 18, NULL, '2025-09-18 06:17:47', '2025-09-18 06:17:47'),
(24, 'Manajemen Pengguna', NULL, NULL, 0, 'fas fa-users', NULL, 'dashboard*', NULL, 2, '2025-09-18 06:17:47', '2025-09-18 06:17:47'),
(25, 'Pengguna', 'user-management.users.index', NULL, 0, NULL, 'Pengguna', 'user-management/users*', 24, NULL, '2025-09-18 06:17:47', '2025-09-18 06:17:47'),
(26, 'Role', 'user-management.roles.index', NULL, 0, NULL, 'Role', 'user-management/roles*', 24, NULL, '2025-09-18 06:17:47', '2025-09-18 06:17:47'),
(27, 'Permission', 'user-management.permissions.index', NULL, 0, NULL, 'Permission', 'user-management/permissions*', 24, NULL, '2025-09-18 06:17:47', '2025-09-18 06:17:47'),
(28, 'Group Permission', 'user-management.permission-groups.index', NULL, 0, NULL, 'Group Permission', 'user-management/permission-groups*', 24, NULL, '2025-09-18 06:17:47', '2025-09-18 06:17:47'),
(29, 'Manajemen Menu', NULL, 'menu-managements', 0, 'fas fa-bars', NULL, 'menu-managements*', NULL, 2, '2025-09-18 06:17:47', '2025-09-18 06:17:47'),
(30, 'Menu', 'menu-managements.index', NULL, 0, NULL, 'Menu', 'menu-managements*', 29, NULL, '2025-09-18 06:17:47', '2025-09-18 06:17:47'),
(31, 'Grup Menu', 'group-menus.index', NULL, 0, NULL, 'Grup Menu', 'group-menus*', 29, NULL, '2025-09-18 06:17:47', '2025-09-18 06:17:47'),
(32, 'Manajemen File', NULL, 'file-managers', 1, 'fas fa-folder', 'Manajemen File', 'file-managers*', NULL, 2, '2025-09-18 06:17:47', '2025-09-18 06:17:47'),
(33, 'Notifikasi', 'notifications.index', NULL, 0, 'fas fa-bell', 'Notifikasi', 'notifications*', NULL, 2, '2025-09-18 06:17:47', '2025-09-18 06:17:47'),
(34, 'Log', 'activity-logs.index', NULL, 0, 'fas fa-clock-rotate-left', NULL, 'activity-logs*', NULL, 2, '2025-09-18 06:17:47', '2025-09-18 06:17:47'),
(35, 'Log Aktivitas', 'activity-logs.index', NULL, 0, 'fas fa-clock-rotate-left', 'Log Aktivitas', 'activity-logs*', 34, NULL, '2025-09-18 06:17:47', '2025-09-18 06:17:47'),
(36, 'Log Request', 'request-logs.index', NULL, 0, 'fas fa-clock-rotate-left', 'Log Request', 'request-logs*', 34, NULL, '2025-09-18 06:17:47', '2025-09-18 06:17:47'),
(37, 'Laravel Log Viewer', 'logs.index', NULL, 1, 'fas fa-circle-exclamation', 'Laravel Log Viewer', 'logs*', 34, NULL, '2025-09-18 06:17:47', '2025-09-18 06:17:47'),
(38, 'Profil', 'profile.index', NULL, 0, 'fas fa-user', 'Profil', 'profile*', NULL, 2, '2025-09-18 06:17:47', '2025-09-18 06:17:47'),
(39, 'Pengaturan', 'settings.all', NULL, 0, 'fas fa-cogs', 'Pengaturan', 'settings*', NULL, 2, '2025-09-18 06:17:47', '2025-09-18 06:17:47'),
(40, 'Ubuntu', 'ubuntu.index', NULL, 0, 'fab fa-ubuntu', 'Ubuntu', 'ubuntu*', NULL, 2, '2025-09-18 06:17:47', '2025-09-18 06:17:47'),
(41, 'MySql', 'ubuntu.mysql-all', NULL, 0, 'fas fa-database', 'MySql', 'mysql-all', NULL, 2, '2025-09-18 06:17:47', '2025-09-18 06:17:47'),
(42, 'Backup Database', 'backup-databases.index', NULL, 0, 'fas fa-database', 'Backup Database', 'backup-databases*', NULL, 2, '2025-09-18 06:17:47', '2025-09-18 06:17:47'),
(43, 'Keluar', 'logout', NULL, 0, 'fas fa-sign-out-alt', NULL, NULL, NULL, 2, '2025-09-18 06:17:47', '2025-09-18 06:17:47');

-- --------------------------------------------------------

--
-- Table structure for table `menu_groups`
--

CREATE TABLE `menu_groups` (
  `id` bigint UNSIGNED NOT NULL,
  `group_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `menu_groups`
--

INSERT INTO `menu_groups` (`id`, `group_name`, `created_at`, `updated_at`) VALUES
(1, 'Navigasi', '2025-09-18 06:17:47', '2025-09-18 06:17:47'),
(2, 'Menu Lainnya', '2025-09-18 06:17:47', '2025-09-18 06:17:47');

-- --------------------------------------------------------

--
-- Table structure for table `migrations`
--

CREATE TABLE `migrations` (
  `id` int UNSIGNED NOT NULL,
  `migration` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2021_05_10_041418_create_settings_table', 1),
(5, '2021_06_18_200839_create_permission_tables', 1),
(6, '2021_07_18_100149_create_crud_examples_table', 1),
(7, '2022_02_19_213049_create_permission_groups_table', 1),
(8, '2022_02_19_213152_change_permission_group_table', 1),
(9, '2022_02_19_225036_create_activity_logs_table', 1),
(10, '2022_03_06_105428_create_menu_groups_table', 1),
(11, '2022_03_06_105458_create_menus_table', 1),
(12, '2022_03_07_165342_create_notifications_table', 1),
(13, '2022_06_24_164915_create_regions_table', 1),
(14, '2023_03_12_145057_create_log_requests_table', 1),
(15, '2025_08_02_160741_create_faculties_table', 1),
(16, '2025_08_02_181357_create_study_programs_table', 1),
(17, '2025_08_16_142711_create_banks_table', 1),
(18, '2025_08_16_160846_create_bank_deposits_table', 1),
(19, '2025_08_17_100159_create_bank_deposit_histories_table', 1),
(20, '2025_09_03_093754_create_faculty_leaders_table', 1),
(21, '2025_09_03_100306_create_ormawas_table', 1),
(22, '2025_09_05_011251_create_works_table', 1),
(23, '2025_09_05_011701_create_students_table', 1);

-- --------------------------------------------------------

--
-- Table structure for table `model_has_permissions`
--

CREATE TABLE `model_has_permissions` (
  `permission_id` bigint UNSIGNED NOT NULL,
  `model_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `model_has_roles`
--

CREATE TABLE `model_has_roles` (
  `role_id` bigint UNSIGNED NOT NULL,
  `model_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `model_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `model_has_roles`
--

INSERT INTO `model_has_roles` (`role_id`, `model_type`, `model_id`) VALUES
(1, 'App\\Models\\User', 1),
(2, 'App\\Models\\User', 2),
(4, 'App\\Models\\User', 3),
(3, 'App\\Models\\User', 4),
(5, 'App\\Models\\User', 5),
(6, 'App\\Models\\User', 6),
(6, 'App\\Models\\User', 7),
(6, 'App\\Models\\User', 8),
(6, 'App\\Models\\User', 9),
(6, 'App\\Models\\User', 10),
(6, 'App\\Models\\User', 11),
(6, 'App\\Models\\User', 12),
(6, 'App\\Models\\User', 13),
(6, 'App\\Models\\User', 14),
(6, 'App\\Models\\User', 15),
(6, 'App\\Models\\User', 16),
(6, 'App\\Models\\User', 17),
(6, 'App\\Models\\User', 18),
(6, 'App\\Models\\User', 19),
(6, 'App\\Models\\User', 20),
(6, 'App\\Models\\User', 21),
(6, 'App\\Models\\User', 22),
(6, 'App\\Models\\User', 23),
(6, 'App\\Models\\User', 24),
(6, 'App\\Models\\User', 25),
(6, 'App\\Models\\User', 26),
(6, 'App\\Models\\User', 27),
(6, 'App\\Models\\User', 28),
(6, 'App\\Models\\User', 29),
(6, 'App\\Models\\User', 30),
(6, 'App\\Models\\User', 31),
(6, 'App\\Models\\User', 32),
(6, 'App\\Models\\User', 33),
(6, 'App\\Models\\User', 34),
(6, 'App\\Models\\User', 35),
(6, 'App\\Models\\User', 36),
(6, 'App\\Models\\User', 37),
(6, 'App\\Models\\User', 38),
(6, 'App\\Models\\User', 39),
(6, 'App\\Models\\User', 40),
(6, 'App\\Models\\User', 41),
(6, 'App\\Models\\User', 42),
(6, 'App\\Models\\User', 43),
(6, 'App\\Models\\User', 44),
(6, 'App\\Models\\User', 45),
(6, 'App\\Models\\User', 46),
(6, 'App\\Models\\User', 47),
(6, 'App\\Models\\User', 48),
(6, 'App\\Models\\User', 49),
(6, 'App\\Models\\User', 50),
(6, 'App\\Models\\User', 51),
(6, 'App\\Models\\User', 52),
(6, 'App\\Models\\User', 53),
(6, 'App\\Models\\User', 54),
(6, 'App\\Models\\User', 55),
(6, 'App\\Models\\User', 56),
(6, 'App\\Models\\User', 57),
(6, 'App\\Models\\User', 58),
(6, 'App\\Models\\User', 59),
(6, 'App\\Models\\User', 60),
(6, 'App\\Models\\User', 61),
(6, 'App\\Models\\User', 62),
(6, 'App\\Models\\User', 63),
(6, 'App\\Models\\User', 64),
(6, 'App\\Models\\User', 65),
(6, 'App\\Models\\User', 66),
(6, 'App\\Models\\User', 67),
(6, 'App\\Models\\User', 68),
(6, 'App\\Models\\User', 69),
(6, 'App\\Models\\User', 70),
(6, 'App\\Models\\User', 71),
(6, 'App\\Models\\User', 72),
(6, 'App\\Models\\User', 73),
(6, 'App\\Models\\User', 74),
(6, 'App\\Models\\User', 75),
(6, 'App\\Models\\User', 76),
(6, 'App\\Models\\User', 77),
(6, 'App\\Models\\User', 78),
(6, 'App\\Models\\User', 79),
(6, 'App\\Models\\User', 80),
(6, 'App\\Models\\User', 81),
(6, 'App\\Models\\User', 82),
(6, 'App\\Models\\User', 83),
(6, 'App\\Models\\User', 84),
(6, 'App\\Models\\User', 85),
(6, 'App\\Models\\User', 86),
(6, 'App\\Models\\User', 87),
(6, 'App\\Models\\User', 88),
(6, 'App\\Models\\User', 89),
(6, 'App\\Models\\User', 90),
(6, 'App\\Models\\User', 91),
(6, 'App\\Models\\User', 92),
(6, 'App\\Models\\User', 93),
(6, 'App\\Models\\User', 94),
(6, 'App\\Models\\User', 95),
(6, 'App\\Models\\User', 96),
(6, 'App\\Models\\User', 97),
(6, 'App\\Models\\User', 98),
(6, 'App\\Models\\User', 99),
(6, 'App\\Models\\User', 100),
(6, 'App\\Models\\User', 101),
(6, 'App\\Models\\User', 102),
(6, 'App\\Models\\User', 103),
(6, 'App\\Models\\User', 104),
(6, 'App\\Models\\User', 105),
(6, 'App\\Models\\User', 106),
(6, 'App\\Models\\User', 107),
(6, 'App\\Models\\User', 108),
(6, 'App\\Models\\User', 109),
(6, 'App\\Models\\User', 110),
(6, 'App\\Models\\User', 111),
(6, 'App\\Models\\User', 112),
(6, 'App\\Models\\User', 113),
(6, 'App\\Models\\User', 114),
(6, 'App\\Models\\User', 115),
(6, 'App\\Models\\User', 116),
(6, 'App\\Models\\User', 117),
(6, 'App\\Models\\User', 118),
(6, 'App\\Models\\User', 119),
(6, 'App\\Models\\User', 120),
(6, 'App\\Models\\User', 121),
(6, 'App\\Models\\User', 122),
(6, 'App\\Models\\User', 123),
(6, 'App\\Models\\User', 124),
(6, 'App\\Models\\User', 125),
(6, 'App\\Models\\User', 126),
(6, 'App\\Models\\User', 127),
(6, 'App\\Models\\User', 128),
(6, 'App\\Models\\User', 129),
(6, 'App\\Models\\User', 130),
(6, 'App\\Models\\User', 131),
(6, 'App\\Models\\User', 132),
(6, 'App\\Models\\User', 133),
(6, 'App\\Models\\User', 134),
(6, 'App\\Models\\User', 135),
(6, 'App\\Models\\User', 136),
(6, 'App\\Models\\User', 137),
(6, 'App\\Models\\User', 138),
(6, 'App\\Models\\User', 139),
(6, 'App\\Models\\User', 140),
(6, 'App\\Models\\User', 141),
(6, 'App\\Models\\User', 142),
(6, 'App\\Models\\User', 143),
(6, 'App\\Models\\User', 144),
(6, 'App\\Models\\User', 145),
(6, 'App\\Models\\User', 146),
(6, 'App\\Models\\User', 147),
(6, 'App\\Models\\User', 148),
(6, 'App\\Models\\User', 149),
(6, 'App\\Models\\User', 150),
(6, 'App\\Models\\User', 151),
(6, 'App\\Models\\User', 152),
(6, 'App\\Models\\User', 153),
(6, 'App\\Models\\User', 154),
(6, 'App\\Models\\User', 155),
(6, 'App\\Models\\User', 156),
(6, 'App\\Models\\User', 157),
(6, 'App\\Models\\User', 158),
(6, 'App\\Models\\User', 159),
(6, 'App\\Models\\User', 160),
(6, 'App\\Models\\User', 161),
(6, 'App\\Models\\User', 162),
(6, 'App\\Models\\User', 163),
(6, 'App\\Models\\User', 164),
(6, 'App\\Models\\User', 165),
(6, 'App\\Models\\User', 166),
(6, 'App\\Models\\User', 167),
(6, 'App\\Models\\User', 168),
(6, 'App\\Models\\User', 169),
(6, 'App\\Models\\User', 170),
(6, 'App\\Models\\User', 171),
(6, 'App\\Models\\User', 172),
(6, 'App\\Models\\User', 173),
(6, 'App\\Models\\User', 174),
(6, 'App\\Models\\User', 175),
(6, 'App\\Models\\User', 176),
(6, 'App\\Models\\User', 179),
(6, 'App\\Models\\User', 180),
(6, 'App\\Models\\User', 181),
(6, 'App\\Models\\User', 182),
(6, 'App\\Models\\User', 183),
(6, 'App\\Models\\User', 184),
(6, 'App\\Models\\User', 185),
(6, 'App\\Models\\User', 186),
(6, 'App\\Models\\User', 187),
(6, 'App\\Models\\User', 188),
(6, 'App\\Models\\User', 189),
(6, 'App\\Models\\User', 190),
(6, 'App\\Models\\User', 191),
(6, 'App\\Models\\User', 192),
(6, 'App\\Models\\User', 193),
(6, 'App\\Models\\User', 194),
(6, 'App\\Models\\User', 195),
(6, 'App\\Models\\User', 196),
(6, 'App\\Models\\User', 197),
(6, 'App\\Models\\User', 198),
(6, 'App\\Models\\User', 199),
(6, 'App\\Models\\User', 200),
(6, 'App\\Models\\User', 201),
(6, 'App\\Models\\User', 202),
(6, 'App\\Models\\User', 203),
(6, 'App\\Models\\User', 204),
(6, 'App\\Models\\User', 205),
(8, 'App\\Models\\User', 206),
(8, 'App\\Models\\User', 207),
(8, 'App\\Models\\User', 208),
(8, 'App\\Models\\User', 209),
(8, 'App\\Models\\User', 210),
(8, 'App\\Models\\User', 211),
(8, 'App\\Models\\User', 212),
(8, 'App\\Models\\User', 213),
(8, 'App\\Models\\User', 214),
(8, 'App\\Models\\User', 215),
(8, 'App\\Models\\User', 216),
(8, 'App\\Models\\User', 217),
(8, 'App\\Models\\User', 218),
(8, 'App\\Models\\User', 219),
(8, 'App\\Models\\User', 220),
(8, 'App\\Models\\User', 221),
(8, 'App\\Models\\User', 222),
(8, 'App\\Models\\User', 223),
(8, 'App\\Models\\User', 224),
(8, 'App\\Models\\User', 225),
(8, 'App\\Models\\User', 226),
(8, 'App\\Models\\User', 227),
(8, 'App\\Models\\User', 228),
(8, 'App\\Models\\User', 229),
(8, 'App\\Models\\User', 230),
(8, 'App\\Models\\User', 231),
(8, 'App\\Models\\User', 232),
(8, 'App\\Models\\User', 233),
(8, 'App\\Models\\User', 234),
(8, 'App\\Models\\User', 235),
(8, 'App\\Models\\User', 236),
(8, 'App\\Models\\User', 237),
(8, 'App\\Models\\User', 238),
(8, 'App\\Models\\User', 239),
(8, 'App\\Models\\User', 240),
(8, 'App\\Models\\User', 241),
(8, 'App\\Models\\User', 242),
(8, 'App\\Models\\User', 243),
(8, 'App\\Models\\User', 244),
(8, 'App\\Models\\User', 245),
(8, 'App\\Models\\User', 246),
(8, 'App\\Models\\User', 247),
(8, 'App\\Models\\User', 248),
(8, 'App\\Models\\User', 249),
(8, 'App\\Models\\User', 250),
(8, 'App\\Models\\User', 251),
(8, 'App\\Models\\User', 252),
(8, 'App\\Models\\User', 253),
(8, 'App\\Models\\User', 254),
(8, 'App\\Models\\User', 255),
(8, 'App\\Models\\User', 256),
(8, 'App\\Models\\User', 257),
(8, 'App\\Models\\User', 258),
(8, 'App\\Models\\User', 259),
(8, 'App\\Models\\User', 260),
(8, 'App\\Models\\User', 261),
(8, 'App\\Models\\User', 262),
(8, 'App\\Models\\User', 263),
(8, 'App\\Models\\User', 264),
(8, 'App\\Models\\User', 265),
(8, 'App\\Models\\User', 266),
(8, 'App\\Models\\User', 267),
(8, 'App\\Models\\User', 268),
(8, 'App\\Models\\User', 269),
(8, 'App\\Models\\User', 270),
(8, 'App\\Models\\User', 271),
(8, 'App\\Models\\User', 272),
(8, 'App\\Models\\User', 273),
(8, 'App\\Models\\User', 274),
(8, 'App\\Models\\User', 275),
(8, 'App\\Models\\User', 276),
(8, 'App\\Models\\User', 277),
(8, 'App\\Models\\User', 278),
(8, 'App\\Models\\User', 279),
(8, 'App\\Models\\User', 280),
(8, 'App\\Models\\User', 281),
(8, 'App\\Models\\User', 282),
(8, 'App\\Models\\User', 283),
(8, 'App\\Models\\User', 284),
(8, 'App\\Models\\User', 285),
(8, 'App\\Models\\User', 286),
(8, 'App\\Models\\User', 287),
(8, 'App\\Models\\User', 288),
(8, 'App\\Models\\User', 289),
(8, 'App\\Models\\User', 290),
(8, 'App\\Models\\User', 291),
(8, 'App\\Models\\User', 292),
(8, 'App\\Models\\User', 293),
(8, 'App\\Models\\User', 294),
(8, 'App\\Models\\User', 295),
(8, 'App\\Models\\User', 296),
(8, 'App\\Models\\User', 297),
(8, 'App\\Models\\User', 298),
(8, 'App\\Models\\User', 299),
(8, 'App\\Models\\User', 300),
(8, 'App\\Models\\User', 301),
(8, 'App\\Models\\User', 302),
(8, 'App\\Models\\User', 303),
(8, 'App\\Models\\User', 304),
(8, 'App\\Models\\User', 305);

-- --------------------------------------------------------

--
-- Table structure for table `notifications`
--

CREATE TABLE `notifications` (
  `id` bigint UNSIGNED NOT NULL,
  `title` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED NOT NULL,
  `is_read` tinyint(1) NOT NULL,
  `notification_type` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `bg_color` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'primary',
  `icon` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'bell',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notifications`
--

INSERT INTO `notifications` (`id`, `title`, `content`, `user_id`, `is_read`, `notification_type`, `bg_color`, `icon`, `created_at`, `updated_at`) VALUES
(1, 'Test title', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Minima doloremque, ullam pariatur vero beatae tempora dolor qui autem, similique consequatur iure explicabo. Magnam temporibus blanditiis, nesciunt iusto eius explicabo quae?', 1, 0, 'transaksi masuk', 'primary', 'bell', '2025-09-18 06:17:47', '2025-09-18 06:17:47'),
(2, 'Test title', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Minima doloremque, ullam pariatur vero beatae tempora dolor qui autem, similique consequatur iure explicabo. Magnam temporibus blanditiis, nesciunt iusto eius explicabo quae?', 1, 0, 'transaksi masuk', 'primary', 'bell', '2025-09-18 06:17:47', '2025-09-18 06:17:47'),
(3, 'Test title', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Minima doloremque, ullam pariatur vero beatae tempora dolor qui autem, similique consequatur iure explicabo. Magnam temporibus blanditiis, nesciunt iusto eius explicabo quae?', 1, 0, 'transaksi masuk', 'primary', 'bell', '2025-09-18 06:17:47', '2025-09-18 06:17:47'),
(4, 'Test title', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Minima doloremque, ullam pariatur vero beatae tempora dolor qui autem, similique consequatur iure explicabo. Magnam temporibus blanditiis, nesciunt iusto eius explicabo quae?', 1, 0, 'transaksi masuk', 'primary', 'bell', '2025-09-18 06:17:48', '2025-09-18 06:17:48'),
(5, 'Test title', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Minima doloremque, ullam pariatur vero beatae tempora dolor qui autem, similique consequatur iure explicabo. Magnam temporibus blanditiis, nesciunt iusto eius explicabo quae?', 1, 0, 'transaksi masuk', 'primary', 'bell', '2025-09-18 06:17:48', '2025-09-18 06:17:48'),
(6, 'Test title', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Minima doloremque, ullam pariatur vero beatae tempora dolor qui autem, similique consequatur iure explicabo. Magnam temporibus blanditiis, nesciunt iusto eius explicabo quae?', 1, 0, 'transaksi masuk', 'primary', 'bell', '2025-09-18 06:17:48', '2025-09-18 06:17:48'),
(7, 'Test title', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Minima doloremque, ullam pariatur vero beatae tempora dolor qui autem, similique consequatur iure explicabo. Magnam temporibus blanditiis, nesciunt iusto eius explicabo quae?', 1, 0, 'transaksi masuk', 'primary', 'bell', '2025-09-18 06:17:48', '2025-09-18 06:17:48'),
(8, 'Test title', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Minima doloremque, ullam pariatur vero beatae tempora dolor qui autem, similique consequatur iure explicabo. Magnam temporibus blanditiis, nesciunt iusto eius explicabo quae?', 1, 0, 'transaksi masuk', 'primary', 'bell', '2025-09-18 06:17:48', '2025-09-18 06:17:48'),
(9, 'Test title', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Minima doloremque, ullam pariatur vero beatae tempora dolor qui autem, similique consequatur iure explicabo. Magnam temporibus blanditiis, nesciunt iusto eius explicabo quae?', 1, 0, 'transaksi masuk', 'primary', 'bell', '2025-09-18 06:17:48', '2025-09-18 06:17:48'),
(10, 'Test title', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Minima doloremque, ullam pariatur vero beatae tempora dolor qui autem, similique consequatur iure explicabo. Magnam temporibus blanditiis, nesciunt iusto eius explicabo quae?', 1, 0, 'transaksi masuk', 'primary', 'bell', '2025-09-18 06:17:48', '2025-09-18 06:17:48'),
(11, 'Test title', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Minima doloremque, ullam pariatur vero beatae tempora dolor qui autem, similique consequatur iure explicabo. Magnam temporibus blanditiis, nesciunt iusto eius explicabo quae?', 1, 0, 'transaksi masuk', 'primary', 'bell', '2025-09-18 06:17:48', '2025-09-18 06:17:48'),
(12, 'Test title', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Minima doloremque, ullam pariatur vero beatae tempora dolor qui autem, similique consequatur iure explicabo. Magnam temporibus blanditiis, nesciunt iusto eius explicabo quae?', 1, 0, 'transaksi masuk', 'primary', 'bell', '2025-09-18 06:17:48', '2025-09-18 06:17:48'),
(13, 'Test title', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Minima doloremque, ullam pariatur vero beatae tempora dolor qui autem, similique consequatur iure explicabo. Magnam temporibus blanditiis, nesciunt iusto eius explicabo quae?', 1, 0, 'transaksi masuk', 'primary', 'bell', '2025-09-18 06:17:48', '2025-09-18 06:17:48'),
(14, 'Test title', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Minima doloremque, ullam pariatur vero beatae tempora dolor qui autem, similique consequatur iure explicabo. Magnam temporibus blanditiis, nesciunt iusto eius explicabo quae?', 1, 0, 'transaksi masuk', 'primary', 'bell', '2025-09-18 06:17:48', '2025-09-18 06:17:48'),
(15, 'Test title', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Minima doloremque, ullam pariatur vero beatae tempora dolor qui autem, similique consequatur iure explicabo. Magnam temporibus blanditiis, nesciunt iusto eius explicabo quae?', 1, 0, 'transaksi masuk', 'primary', 'bell', '2025-09-18 06:17:48', '2025-09-18 06:17:48'),
(16, 'Test title', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Minima doloremque, ullam pariatur vero beatae tempora dolor qui autem, similique consequatur iure explicabo. Magnam temporibus blanditiis, nesciunt iusto eius explicabo quae?', 1, 0, 'transaksi masuk', 'primary', 'bell', '2025-09-18 06:17:48', '2025-09-18 06:17:48'),
(17, 'Test title', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Minima doloremque, ullam pariatur vero beatae tempora dolor qui autem, similique consequatur iure explicabo. Magnam temporibus blanditiis, nesciunt iusto eius explicabo quae?', 1, 0, 'transaksi masuk', 'primary', 'bell', '2025-09-18 06:17:48', '2025-09-18 06:17:48'),
(18, 'Test title', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Minima doloremque, ullam pariatur vero beatae tempora dolor qui autem, similique consequatur iure explicabo. Magnam temporibus blanditiis, nesciunt iusto eius explicabo quae?', 1, 0, 'transaksi masuk', 'primary', 'bell', '2025-09-18 06:17:48', '2025-09-18 06:17:48'),
(19, 'Test title', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Minima doloremque, ullam pariatur vero beatae tempora dolor qui autem, similique consequatur iure explicabo. Magnam temporibus blanditiis, nesciunt iusto eius explicabo quae?', 1, 0, 'transaksi masuk', 'primary', 'bell', '2025-09-18 06:17:48', '2025-09-18 06:17:48'),
(20, 'Test title', 'Lorem ipsum dolor sit amet consectetur adipisicing elit. Minima doloremque, ullam pariatur vero beatae tempora dolor qui autem, similique consequatur iure explicabo. Magnam temporibus blanditiis, nesciunt iusto eius explicabo quae?', 1, 0, 'transaksi masuk', 'primary', 'bell', '2025-09-18 06:17:48', '2025-09-18 06:17:48');

-- --------------------------------------------------------

--
-- Table structure for table `ormawas`
--

CREATE TABLE `ormawas` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `created_by_id` bigint UNSIGNED DEFAULT NULL,
  `last_updated_by_id` bigint UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `ormawas`
--

INSERT INTO `ormawas` (`id`, `name`, `created_at`, `updated_at`, `created_by_id`, `last_updated_by_id`) VALUES
(1, 'Badan Eksekutif Mahasiswa (BEM) Universitas', NULL, NULL, NULL, NULL),
(2, 'Himpunan Mahasiswa Teknik Informatika (HMTI)', NULL, NULL, NULL, NULL),
(3, 'Unit Kegiatan Mahasiswa Pecinta Alam (UKM Mapala)', NULL, NULL, NULL, NULL),
(4, 'Korps Sukarela Palang Merah Indonesia (KSR PMI)', NULL, NULL, NULL, NULL),
(5, 'Seni Tari Mahasiswa (Sekar Taji)', NULL, NULL, NULL, NULL),
(6, 'Pers Mahasiswa (Persma)', NULL, NULL, NULL, NULL),
(7, 'Forum Studi Islam Mahasiswa (FSIM)', NULL, NULL, NULL, NULL),
(8, 'Paduan Suara Mahasiswa (PSM)', NULL, NULL, NULL, NULL),
(9, 'Komunitas Fotografi (Kofograf)', NULL, NULL, NULL, NULL),
(10, 'Badan Eksekutif Mahasiswa Fakultas (BEM F)', NULL, NULL, NULL, NULL),
(11, 'Himpunan Mahasiswa Akuntansi (HMA)', NULL, NULL, NULL, NULL),
(12, 'English Debating Society (EDS)', NULL, NULL, NULL, NULL),
(13, 'Koperasi Mahasiswa (Kopma)', NULL, NULL, NULL, NULL),
(14, 'Teater Mahasiswa (Teater O)', NULL, NULL, NULL, NULL),
(15, 'Seni Bela Diri Karate (UKM Karate)', NULL, NULL, NULL, NULL),
(16, 'Himpunan Mahasiswa Teknik Elektro (HMTE)', NULL, NULL, NULL, NULL),
(17, 'UKM Renang (UKM Renang)', NULL, NULL, NULL, NULL),
(18, 'Komunitas Pecinta Otomotif (KPO)', NULL, NULL, NULL, NULL),
(19, 'Mahasiswa Pecinta Lingkungan (Malin)', NULL, NULL, NULL, NULL),
(20, 'Himpunan Mahasiswa Sosiologi (HMS)', NULL, NULL, NULL, NULL),
(21, 'UKM Sepak Bola (UKM Sepak Bola)', NULL, NULL, NULL, NULL),
(22, 'Komunitas Astronomi (Astroun)', NULL, NULL, NULL, NULL),
(23, 'Forum Mahasiswa Katolik (FMK)', NULL, NULL, NULL, NULL),
(24, 'Himpunan Mahasiswa Ilmu Komunikasi (Himakom)', NULL, NULL, NULL, NULL),
(25, 'UKM Badminton (UKM Badminton)', NULL, NULL, NULL, NULL),
(26, 'Komunitas Pecinta Film (Kofilm)', NULL, NULL, NULL, NULL),
(27, 'Himpunan Mahasiswa Biologi (Himabio)', NULL, NULL, NULL, NULL),
(28, 'Mahasiswa Pencinta Seni Rupa (Marseni)', NULL, NULL, NULL, NULL),
(29, 'Himpunan Mahasiswa Manajemen (Himamen)', NULL, NULL, NULL, NULL),
(30, 'UKM Musik (UKM Musik)', NULL, NULL, NULL, NULL),
(31, 'Himpunan Mahasiswa Hukum (Himakum)', NULL, NULL, NULL, NULL),
(32, 'UKM Catur (UKM Catur)', NULL, NULL, NULL, NULL),
(33, 'Komunitas Desain Grafis (Kodesain)', NULL, NULL, NULL, NULL),
(34, 'Himpunan Mahasiswa Kedokteran (Himdok)', NULL, NULL, NULL, NULL),
(35, 'UKM Bola Basket (UKM Basket)', NULL, NULL, NULL, NULL),
(36, 'Himpunan Mahasiswa Arsitektur (Himars)', NULL, NULL, NULL, NULL),
(37, 'UKM Taekwondo (UKM Taekwondo)', NULL, NULL, NULL, NULL),
(38, 'Komunitas Bisnis Mahasiswa (Kobis)', NULL, NULL, NULL, NULL),
(39, 'Himpunan Mahasiswa Psikologi (Himapsi)', NULL, NULL, NULL, NULL),
(40, 'UKM Jurnalistik (UKM Jurnalistik)', NULL, NULL, NULL, NULL),
(41, 'Himpunan Mahasiswa Sastra Inggris (Himasing)', NULL, NULL, NULL, NULL),
(42, 'UKM Voli (UKM Voli)', NULL, NULL, NULL, NULL),
(43, 'Himpunan Mahasiswa Pertanian (Himapertan)', NULL, NULL, NULL, NULL),
(44, 'UKM Panahan (UKM Panahan)', NULL, NULL, NULL, NULL),
(45, 'Komunitas Robotika (Koro)', NULL, NULL, NULL, NULL),
(46, 'Himpunan Mahasiswa Teknik Kimia (HMTK)', NULL, NULL, NULL, NULL),
(47, 'UKM Futsal (UKM Futsal)', NULL, NULL, NULL, NULL),
(48, 'Himpunan Mahasiswa Teknik Sipil (HMTS)', NULL, NULL, NULL, NULL),
(49, 'UKM Tenis Meja (UKM Tenis Meja)', NULL, NULL, NULL, NULL),
(50, 'Himpunan Mahasiswa Teknik Mesin (HMTM)', NULL, NULL, NULL, NULL),
(51, 'UKM Debat Bahasa Indonesia (Debatindo)', NULL, NULL, NULL, NULL),
(52, 'Himpunan Mahasiswa Kimia (Himka)', NULL, NULL, NULL, NULL),
(53, 'UKM Panjat Tebing (UKM Panjat Tebing)', NULL, NULL, NULL, NULL),
(54, 'Himpunan Mahasiswa Ekonomi Pembangunan (Himaep)', NULL, NULL, NULL, NULL),
(55, 'UKM Bulutangkis (UKM Bulutangkis)', NULL, NULL, NULL, NULL),
(56, 'Himpunan Mahasiswa Matematika (Himamat)', NULL, NULL, NULL, NULL),
(57, 'UKM Wushu (UKM Wushu)', NULL, NULL, NULL, NULL),
(58, 'Himpunan Mahasiswa Gizi (Himagi)', NULL, NULL, NULL, NULL),
(59, 'UKM Taekwondo (UKM Taekwondo)', NULL, NULL, NULL, NULL),
(60, 'Himpunan Mahasiswa Teknik Industri (HMTI)', NULL, NULL, NULL, NULL),
(61, 'UKM Beladiri (UKM Beladiri)', NULL, NULL, NULL, NULL),
(62, 'Himpunan Mahasiswa Geografi (Himagraf)', NULL, NULL, NULL, NULL),
(63, 'UKM Musik Tradisional (Mustra)', NULL, NULL, NULL, NULL),
(64, 'Himpunan Mahasiswa Fisika (Himafis)', NULL, NULL, NULL, NULL),
(65, 'UKM Panahan (UKM Panahan)', NULL, NULL, NULL, NULL),
(66, 'Himpunan Mahasiswa Hubungan Internasional (Himahi)', NULL, NULL, NULL, NULL),
(67, 'UKM Jurnalistik (UKM Jurnalistik)', NULL, NULL, NULL, NULL),
(68, 'Himpunan Mahasiswa Pertanian (Himapertan)', NULL, NULL, NULL, NULL),
(69, 'UKM Debat Bahasa Inggris (Debating Society)', NULL, NULL, NULL, NULL),
(70, 'Himpunan Mahasiswa Seni Rupa (Himsur)', NULL, NULL, NULL, NULL),
(71, 'UKM Basket (UKM Basket)', NULL, NULL, NULL, NULL),
(72, 'Himpunan Mahasiswa Farmasi (Himafar)', NULL, NULL, NULL, NULL),
(73, 'UKM Futsal (UKM Futsal)', NULL, NULL, NULL, NULL),
(74, 'Himpunan Mahasiswa Kehutanan (Himhut)', NULL, NULL, NULL, NULL),
(75, 'UKM Tenis Meja (UKM Tenis Meja)', NULL, NULL, NULL, NULL),
(76, 'Himpunan Mahasiswa Keperawatan (Himaperta)', NULL, NULL, NULL, NULL),
(77, 'UKM Voli (UKM Voli)', NULL, NULL, NULL, NULL),
(78, 'Himpunan Mahasiswa Psikologi (Himapsi)', NULL, NULL, NULL, NULL),
(79, 'UKM Bulutangkis (UKM Bulutangkis)', NULL, NULL, NULL, NULL),
(80, 'Himpunan Mahasiswa Ilmu Pemerintahan (Himip)', NULL, NULL, NULL, NULL),
(81, 'UKM Catur (UKM Catur)', NULL, NULL, NULL, NULL),
(82, 'Himpunan Mahasiswa Teknik Lingkungan (HMTL)', NULL, NULL, NULL, NULL),
(83, 'UKM Renang (UKM Renang)', NULL, NULL, NULL, NULL),
(84, 'Himpunan Mahasiswa Ilmu Kelautan (Himaka)', NULL, NULL, NULL, NULL),
(85, 'UKM Sepak Bola (UKM Sepak Bola)', NULL, NULL, NULL, NULL),
(86, 'Himpunan Mahasiswa Antropologi (Himantrop)', NULL, NULL, NULL, NULL),
(87, 'UKM Musik Tradisional (Mustra)', NULL, NULL, NULL, NULL),
(88, 'Himpunan Mahasiswa Seni Tari (Himastari)', NULL, NULL, NULL, NULL),
(89, 'UKM Bela Diri Pencak Silat (UKM Silat)', NULL, NULL, NULL, NULL),
(90, 'Himpunan Mahasiswa Seni Musik (Himamus)', NULL, NULL, NULL, NULL),
(91, 'UKM Bola Basket (UKM Basket)', NULL, NULL, NULL, NULL),
(92, 'Himpunan Mahasiswa Teknologi Pangan (Himapang)', NULL, NULL, NULL, NULL),
(93, 'UKM Fotografi (UKM Fotografi)', NULL, NULL, NULL, NULL),
(94, 'Himpunan Mahasiswa Administrasi Publik (Himapub)', NULL, NULL, NULL, NULL),
(95, 'UKM Kesenian (UKM Kesenian)', NULL, NULL, NULL, NULL),
(96, 'Himpunan Mahasiswa Ilmu Perpustakaan (Himpers)', NULL, NULL, NULL, NULL),
(97, 'UKM Tari (UKM Tari)', NULL, NULL, NULL, NULL),
(98, 'Himpunan Mahasiswa Pendidikan Bahasa (Himaba)', NULL, NULL, NULL, NULL),
(99, 'UKM Bahasa Asing (UKM Bahasa)', NULL, NULL, NULL, NULL),
(100, 'Himpunan Mahasiswa Geofisika (Himafisika)', NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `permissions`
--

CREATE TABLE `permissions` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `guard_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `permission_group_id` tinyint UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permissions`
--

INSERT INTO `permissions` (`id`, `name`, `guard_name`, `created_at`, `updated_at`, `permission_group_id`) VALUES
(1, 'Profil', 'web', '2025-09-18 06:17:37', '2025-09-18 06:17:37', 1),
(2, 'Profil Ubah', 'web', '2025-09-18 06:17:37', '2025-09-18 06:17:37', 1),
(3, 'Profil Perbarui Email', 'web', '2025-09-18 06:17:37', '2025-09-18 06:17:37', 1),
(4, 'Profil Perbarui Password', 'web', '2025-09-18 06:17:37', '2025-09-18 06:17:37', 1),
(5, 'Profil Hapus Akun', 'web', '2025-09-18 06:17:37', '2025-09-18 06:17:37', 1),
(6, 'Stisla Example', 'web', '2025-09-18 06:17:38', '2025-09-18 06:17:38', 2),
(7, 'Log Aktivitas', 'web', '2025-09-18 06:17:38', '2025-09-18 06:17:38', 3),
(8, 'Log Aktivitas Ekspor', 'web', '2025-09-18 06:17:38', '2025-09-18 06:17:38', 3),
(9, 'Log Request', 'web', '2025-09-18 06:17:38', '2025-09-18 06:17:38', 4),
(10, 'Log Request Ekspor', 'web', '2025-09-18 06:17:38', '2025-09-18 06:17:38', 4),
(11, 'Role', 'web', '2025-09-18 06:17:38', '2025-09-18 06:17:38', 5),
(12, 'Role Tambah', 'web', '2025-09-18 06:17:38', '2025-09-18 06:17:38', 5),
(13, 'Role Impor Excel', 'web', '2025-09-18 06:17:38', '2025-09-18 06:17:38', 5),
(14, 'Role Ubah', 'web', '2025-09-18 06:17:38', '2025-09-18 06:17:38', 5),
(15, 'Role Detail', 'web', '2025-09-18 06:17:38', '2025-09-18 06:17:38', 5),
(16, 'Role Hapus', 'web', '2025-09-18 06:17:38', '2025-09-18 06:17:38', 5),
(17, 'Role Ekspor', 'web', '2025-09-18 06:17:38', '2025-09-18 06:17:38', 5),
(18, 'Permission', 'web', '2025-09-18 06:17:38', '2025-09-18 06:17:38', 6),
(19, 'Permission Tambah', 'web', '2025-09-18 06:17:38', '2025-09-18 06:17:38', 6),
(20, 'Permission Impor Excel', 'web', '2025-09-18 06:17:38', '2025-09-18 06:17:38', 6),
(21, 'Permission Ubah', 'web', '2025-09-18 06:17:38', '2025-09-18 06:17:38', 6),
(22, 'Permission Detail', 'web', '2025-09-18 06:17:38', '2025-09-18 06:17:38', 6),
(23, 'Permission Hapus', 'web', '2025-09-18 06:17:38', '2025-09-18 06:17:38', 6),
(24, 'Permission Ekspor', 'web', '2025-09-18 06:17:38', '2025-09-18 06:17:38', 6),
(25, 'Group Permission', 'web', '2025-09-18 06:17:38', '2025-09-18 06:17:38', 7),
(26, 'Group Permission Tambah', 'web', '2025-09-18 06:17:38', '2025-09-18 06:17:38', 7),
(27, 'Group Permission Impor Excel', 'web', '2025-09-18 06:17:38', '2025-09-18 06:17:38', 7),
(28, 'Group Permission Ubah', 'web', '2025-09-18 06:17:38', '2025-09-18 06:17:38', 7),
(29, 'Group Permission Detail', 'web', '2025-09-18 06:17:38', '2025-09-18 06:17:38', 7),
(30, 'Group Permission Hapus', 'web', '2025-09-18 06:17:38', '2025-09-18 06:17:38', 7),
(31, 'Group Permission Ekspor', 'web', '2025-09-18 06:17:38', '2025-09-18 06:17:38', 7),
(32, 'Pengguna', 'web', '2025-09-18 06:17:38', '2025-09-18 06:17:38', 8),
(33, 'Pengguna Tambah', 'web', '2025-09-18 06:17:39', '2025-09-18 06:17:39', 8),
(34, 'Pengguna Impor Excel', 'web', '2025-09-18 06:17:39', '2025-09-18 06:17:39', 8),
(35, 'Pengguna Ubah', 'web', '2025-09-18 06:17:39', '2025-09-18 06:17:39', 8),
(36, 'Pengguna Detail', 'web', '2025-09-18 06:17:39', '2025-09-18 06:17:39', 8),
(37, 'Pengguna Hapus', 'web', '2025-09-18 06:17:39', '2025-09-18 06:17:39', 8),
(38, 'Pengguna Ekspor', 'web', '2025-09-18 06:17:39', '2025-09-18 06:17:39', 8),
(39, 'Pengguna Force Login', 'web', '2025-09-18 06:17:39', '2025-09-18 06:17:39', 8),
(40, 'Pengguna Blokir', 'web', '2025-09-18 06:17:39', '2025-09-18 06:17:39', 8),
(41, 'Pengaturan', 'web', '2025-09-18 06:17:39', '2025-09-18 06:17:39', 9),
(42, 'Reset Sistem', 'web', '2025-09-18 06:17:39', '2025-09-18 06:17:39', 9),
(43, 'Manajemen File', 'web', '2025-09-18 06:17:39', '2025-09-18 06:17:39', 10),
(44, 'Ubuntu', 'web', '2025-09-18 06:17:39', '2025-09-18 06:17:39', 11),
(45, 'MySql', 'web', '2025-09-18 06:17:39', '2025-09-18 06:17:39', 11),
(46, 'Backup Database', 'web', '2025-09-18 06:17:39', '2025-09-18 06:17:39', 12),
(47, 'Laravel Log Viewer', 'web', '2025-09-18 06:17:39', '2025-09-18 06:17:39', 13),
(48, 'Notifikasi', 'web', '2025-09-18 06:17:39', '2025-09-18 06:17:39', 14),
(49, 'Menu', 'web', '2025-09-18 06:17:39', '2025-09-18 06:17:39', 15),
(50, 'Menu Tambah', 'web', '2025-09-18 06:17:39', '2025-09-18 06:17:39', 15),
(51, 'Menu Ubah', 'web', '2025-09-18 06:17:39', '2025-09-18 06:17:39', 15),
(52, 'Menu Detail', 'web', '2025-09-18 06:17:39', '2025-09-18 06:17:39', 15),
(53, 'Menu Hapus', 'web', '2025-09-18 06:17:39', '2025-09-18 06:17:39', 15),
(54, 'Menu Ekspor', 'web', '2025-09-18 06:17:39', '2025-09-18 06:17:39', 15),
(55, 'Menu Impor Excel', 'web', '2025-09-18 06:17:39', '2025-09-18 06:17:39', 15),
(56, 'Grup Menu', 'web', '2025-09-18 06:17:39', '2025-09-18 06:17:39', 16),
(57, 'Grup Menu Tambah', 'web', '2025-09-18 06:17:39', '2025-09-18 06:17:39', 16),
(58, 'Grup Menu Ubah', 'web', '2025-09-18 06:17:40', '2025-09-18 06:17:40', 16),
(59, 'Grup Menu Detail', 'web', '2025-09-18 06:17:40', '2025-09-18 06:17:40', 16),
(60, 'Grup Menu Hapus', 'web', '2025-09-18 06:17:40', '2025-09-18 06:17:40', 16),
(61, 'Contoh CRUD', 'web', '2025-09-18 06:17:40', '2025-09-18 06:17:40', 17),
(62, 'Contoh CRUD Tambah', 'web', '2025-09-18 06:17:40', '2025-09-18 06:17:40', 17),
(63, 'Contoh CRUD Impor Excel', 'web', '2025-09-18 06:17:40', '2025-09-18 06:17:40', 17),
(64, 'Contoh CRUD Ubah', 'web', '2025-09-18 06:17:40', '2025-09-18 06:17:40', 17),
(65, 'Contoh CRUD Detail', 'web', '2025-09-18 06:17:40', '2025-09-18 06:17:40', 17),
(66, 'Contoh CRUD Hapus', 'web', '2025-09-18 06:17:40', '2025-09-18 06:17:40', 17),
(67, 'Contoh CRUD Ekspor', 'web', '2025-09-18 06:17:40', '2025-09-18 06:17:40', 17),
(68, 'Contoh CRUD Yajra', 'web', '2025-09-18 06:17:40', '2025-09-18 06:17:40', 17),
(69, 'Contoh CRUD Ajax Yajra', 'web', '2025-09-18 06:17:40', '2025-09-18 06:17:40', 17),
(70, 'Bank', 'web', '2025-09-18 06:17:40', '2025-09-18 06:17:40', 18),
(71, 'Bank Tambah', 'web', '2025-09-18 06:17:40', '2025-09-18 06:17:40', 18),
(72, 'Bank Impor Excel', 'web', '2025-09-18 06:17:40', '2025-09-18 06:17:40', 18),
(73, 'Bank Ubah', 'web', '2025-09-18 06:17:40', '2025-09-18 06:17:40', 18),
(74, 'Bank Detail', 'web', '2025-09-18 06:17:40', '2025-09-18 06:17:40', 18),
(75, 'Bank Hapus', 'web', '2025-09-18 06:17:40', '2025-09-18 06:17:40', 18),
(76, 'Bank Ekspor', 'web', '2025-09-18 06:17:40', '2025-09-18 06:17:40', 18),
(77, 'Deposito Bank', 'web', '2025-09-18 06:17:41', '2025-09-18 06:17:41', 19),
(78, 'Deposito Bank Tambah', 'web', '2025-09-18 06:17:41', '2025-09-18 06:17:41', 19),
(79, 'Deposito Bank Impor Excel', 'web', '2025-09-18 06:17:41', '2025-09-18 06:17:41', 19),
(80, 'Deposito Bank Ubah', 'web', '2025-09-18 06:17:41', '2025-09-18 06:17:41', 19),
(81, 'Deposito Bank Detail', 'web', '2025-09-18 06:17:41', '2025-09-18 06:17:41', 19),
(82, 'Deposito Bank Hapus', 'web', '2025-09-18 06:17:41', '2025-09-18 06:17:41', 19),
(83, 'Deposito Bank Ekspor', 'web', '2025-09-18 06:17:41', '2025-09-18 06:17:41', 19),
(84, 'Riwayat Deposito Bank', 'web', '2025-09-18 06:17:41', '2025-09-18 06:17:41', 20),
(85, 'Riwayat Deposito Bank Ekspor', 'web', '2025-09-18 06:17:41', '2025-09-18 06:17:41', 20),
(86, 'Mahasiswa', 'web', '2025-09-18 06:17:41', '2025-09-18 06:17:41', 21),
(87, 'Mahasiswa Tambah', 'web', '2025-09-18 06:17:41', '2025-09-18 06:17:41', 21),
(88, 'Mahasiswa Impor Excel', 'web', '2025-09-18 06:17:41', '2025-09-18 06:17:41', 21),
(89, 'Mahasiswa Ubah', 'web', '2025-09-18 06:17:41', '2025-09-18 06:17:41', 21),
(90, 'Mahasiswa Detail', 'web', '2025-09-18 06:17:41', '2025-09-18 06:17:41', 21),
(91, 'Mahasiswa Hapus', 'web', '2025-09-18 06:17:41', '2025-09-18 06:17:41', 21),
(92, 'Mahasiswa Ekspor', 'web', '2025-09-18 06:17:41', '2025-09-18 06:17:41', 21),
(93, 'Alumni', 'web', '2025-09-18 06:17:41', '2025-09-18 06:17:41', 22),
(94, 'Alumni Ubah', 'web', '2025-09-18 06:17:42', '2025-09-18 06:17:42', 22),
(95, 'Alumni Detail', 'web', '2025-09-18 06:17:42', '2025-09-18 06:17:42', 22),
(96, 'Alumni Hapus', 'web', '2025-09-18 06:17:42', '2025-09-18 06:17:42', 22),
(97, 'Alumni Ekspor', 'web', '2025-09-18 06:17:42', '2025-09-18 06:17:42', 22),
(98, 'Alumni Yajra', 'web', '2025-09-18 06:17:42', '2025-09-18 06:17:42', 22),
(99, 'Alumni Ajax Yajra', 'web', '2025-09-18 06:17:42', '2025-09-18 06:17:42', 22),
(100, 'Fakultas', 'web', '2025-09-18 06:17:42', '2025-09-18 06:17:42', 23),
(101, 'Fakultas Tambah', 'web', '2025-09-18 06:17:42', '2025-09-18 06:17:42', 23),
(102, 'Fakultas Impor Excel', 'web', '2025-09-18 06:17:42', '2025-09-18 06:17:42', 23),
(103, 'Fakultas Ubah', 'web', '2025-09-18 06:17:42', '2025-09-18 06:17:42', 23),
(104, 'Fakultas Detail', 'web', '2025-09-18 06:17:42', '2025-09-18 06:17:42', 23),
(105, 'Fakultas Hapus', 'web', '2025-09-18 06:17:42', '2025-09-18 06:17:42', 23),
(106, 'Fakultas Ekspor', 'web', '2025-09-18 06:17:42', '2025-09-18 06:17:42', 23),
(107, 'Fakultas Yajra', 'web', '2025-09-18 06:17:42', '2025-09-18 06:17:42', 23),
(108, 'Fakultas Ajax Yajra', 'web', '2025-09-18 06:17:42', '2025-09-18 06:17:42', 23),
(109, 'Pimpinan Fakultas', 'web', '2025-09-18 06:17:43', '2025-09-18 06:17:43', 24),
(110, 'Pimpinan Fakultas Tambah', 'web', '2025-09-18 06:17:43', '2025-09-18 06:17:43', 24),
(111, 'Pimpinan Fakultas Impor Excel', 'web', '2025-09-18 06:17:43', '2025-09-18 06:17:43', 24),
(112, 'Pimpinan Fakultas Ubah', 'web', '2025-09-18 06:17:43', '2025-09-18 06:17:43', 24),
(113, 'Pimpinan Fakultas Detail', 'web', '2025-09-18 06:17:43', '2025-09-18 06:17:43', 24),
(114, 'Pimpinan Fakultas Hapus', 'web', '2025-09-18 06:17:43', '2025-09-18 06:17:43', 24),
(115, 'Pimpinan Fakultas Ekspor', 'web', '2025-09-18 06:17:43', '2025-09-18 06:17:43', 24),
(116, 'Pimpinan Fakultas Yajra', 'web', '2025-09-18 06:17:43', '2025-09-18 06:17:43', 24),
(117, 'Pimpinan Fakultas Ajax Yajra', 'web', '2025-09-18 06:17:43', '2025-09-18 06:17:43', 24),
(118, 'Ormawa', 'web', '2025-09-18 06:17:43', '2025-09-18 06:17:43', 25),
(119, 'Ormawa Tambah', 'web', '2025-09-18 06:17:43', '2025-09-18 06:17:43', 25),
(120, 'Ormawa Impor Excel', 'web', '2025-09-18 06:17:43', '2025-09-18 06:17:43', 25),
(121, 'Ormawa Ubah', 'web', '2025-09-18 06:17:43', '2025-09-18 06:17:43', 25),
(122, 'Ormawa Detail', 'web', '2025-09-18 06:17:43', '2025-09-18 06:17:43', 25),
(123, 'Ormawa Hapus', 'web', '2025-09-18 06:17:43', '2025-09-18 06:17:43', 25),
(124, 'Ormawa Ekspor', 'web', '2025-09-18 06:17:44', '2025-09-18 06:17:44', 25),
(125, 'Ormawa Yajra', 'web', '2025-09-18 06:17:44', '2025-09-18 06:17:44', 25),
(126, 'Ormawa Ajax Yajra', 'web', '2025-09-18 06:17:44', '2025-09-18 06:17:44', 25),
(127, 'Program Studi', 'web', '2025-09-18 06:17:44', '2025-09-18 06:17:44', 26),
(128, 'Program Studi Tambah', 'web', '2025-09-18 06:17:44', '2025-09-18 06:17:44', 26),
(129, 'Program Studi Impor Excel', 'web', '2025-09-18 06:17:44', '2025-09-18 06:17:44', 26),
(130, 'Program Studi Ubah', 'web', '2025-09-18 06:17:44', '2025-09-18 06:17:44', 26),
(131, 'Program Studi Detail', 'web', '2025-09-18 06:17:44', '2025-09-18 06:17:44', 26),
(132, 'Program Studi Hapus', 'web', '2025-09-18 06:17:44', '2025-09-18 06:17:44', 26),
(133, 'Program Studi Ekspor', 'web', '2025-09-18 06:17:44', '2025-09-18 06:17:44', 26),
(134, 'Program Studi Yajra', 'web', '2025-09-18 06:17:44', '2025-09-18 06:17:44', 26),
(135, 'Program Studi Ajax Yajra', 'web', '2025-09-18 06:17:44', '2025-09-18 06:17:44', 26),
(136, 'Pekerjaan', 'web', '2025-09-18 06:17:44', '2025-09-18 06:17:44', 27),
(137, 'Pekerjaan Tambah', 'web', '2025-09-18 06:17:44', '2025-09-18 06:17:44', 27),
(138, 'Pekerjaan Impor Excel', 'web', '2025-09-18 06:17:45', '2025-09-18 06:17:45', 27),
(139, 'Pekerjaan Ubah', 'web', '2025-09-18 06:17:45', '2025-09-18 06:17:45', 27),
(140, 'Pekerjaan Detail', 'web', '2025-09-18 06:17:45', '2025-09-18 06:17:45', 27),
(141, 'Pekerjaan Hapus', 'web', '2025-09-18 06:17:45', '2025-09-18 06:17:45', 27),
(142, 'Pekerjaan Ekspor', 'web', '2025-09-18 06:17:45', '2025-09-18 06:17:45', 27),
(143, 'Pekerjaan Yajra', 'web', '2025-09-18 06:17:45', '2025-09-18 06:17:45', 27),
(144, 'Pekerjaan Ajax Yajra', 'web', '2025-09-18 06:17:45', '2025-09-18 06:17:45', 27);

-- --------------------------------------------------------

--
-- Table structure for table `permission_groups`
--

CREATE TABLE `permission_groups` (
  `id` tinyint UNSIGNED NOT NULL,
  `group_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `permission_groups`
--

INSERT INTO `permission_groups` (`id`, `group_name`, `created_at`, `updated_at`) VALUES
(1, 'Profil', '2025-09-18 06:17:37', '2025-09-18 06:17:37'),
(2, 'Stisla Example', '2025-09-18 06:17:37', '2025-09-18 06:17:37'),
(3, 'Log Aktivitas', '2025-09-18 06:17:38', '2025-09-18 06:17:38'),
(4, 'Log Request', '2025-09-18 06:17:38', '2025-09-18 06:17:38'),
(5, 'Role', '2025-09-18 06:17:38', '2025-09-18 06:17:38'),
(6, 'Permission', '2025-09-18 06:17:38', '2025-09-18 06:17:38'),
(7, 'Group Permission', '2025-09-18 06:17:38', '2025-09-18 06:17:38'),
(8, 'Pengguna', '2025-09-18 06:17:38', '2025-09-18 06:17:38'),
(9, 'Pengaturan', '2025-09-18 06:17:39', '2025-09-18 06:17:39'),
(10, 'Manajemen File', '2025-09-18 06:17:39', '2025-09-18 06:17:39'),
(11, 'Ubuntu', '2025-09-18 06:17:39', '2025-09-18 06:17:39'),
(12, 'Backup Database', '2025-09-18 06:17:39', '2025-09-18 06:17:39'),
(13, 'Laravel Log Viewer', '2025-09-18 06:17:39', '2025-09-18 06:17:39'),
(14, 'Notifikasi', '2025-09-18 06:17:39', '2025-09-18 06:17:39'),
(15, 'Menu', '2025-09-18 06:17:39', '2025-09-18 06:17:39'),
(16, 'Grup Menu', '2025-09-18 06:17:39', '2025-09-18 06:17:39'),
(17, 'Contoh CRUD', '2025-09-18 06:17:40', '2025-09-18 06:17:40'),
(18, 'Bank', '2025-09-18 06:17:40', '2025-09-18 06:17:40'),
(19, 'Deposito Bank', '2025-09-18 06:17:40', '2025-09-18 06:17:40'),
(20, 'Riwayat Deposito Bank', '2025-09-18 06:17:41', '2025-09-18 06:17:41'),
(21, 'Mahasiswa', '2025-09-18 06:17:41', '2025-09-18 06:17:41'),
(22, 'Alumni', '2025-09-18 06:17:41', '2025-09-18 06:17:41'),
(23, 'Fakultas', '2025-09-18 06:17:42', '2025-09-18 06:17:42'),
(24, 'Pimpinan Fakultas', '2025-09-18 06:17:43', '2025-09-18 06:17:43'),
(25, 'Ormawa', '2025-09-18 06:17:43', '2025-09-18 06:17:43'),
(26, 'Program Studi', '2025-09-18 06:17:44', '2025-09-18 06:17:44'),
(27, 'Pekerjaan', '2025-09-18 06:17:44', '2025-09-18 06:17:44');

-- --------------------------------------------------------

--
-- Table structure for table `regions`
--

CREATE TABLE `regions` (
  `code` varchar(13) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `is_locked` tinyint(1) NOT NULL DEFAULT '0',
  `guard_name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_by_id` bigint UNSIGNED DEFAULT NULL,
  `last_updated_by_id` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `name`, `is_locked`, `guard_name`, `created_by_id`, `last_updated_by_id`, `created_at`, `updated_at`) VALUES
(1, 'superadmin', 1, 'web', 1, NULL, '2025-09-18 06:17:37', '2025-09-18 06:17:37'),
(2, 'admin', 0, 'web', 1, NULL, '2025-09-18 06:17:37', '2025-09-18 06:17:37'),
(3, 'banker', 0, 'web', 1, NULL, '2025-09-18 06:17:37', '2025-09-18 06:17:37'),
(4, 'user', 0, 'web', 1, NULL, '2025-09-18 06:17:37', '2025-09-18 06:17:37'),
(5, 'admin pendidikan', 0, 'web', 1, NULL, '2025-09-18 06:17:37', '2025-09-18 06:17:37'),
(6, 'mahasiswa', 0, 'web', 1, NULL, '2025-09-18 06:17:37', '2025-09-18 06:17:37'),
(7, 'ormawa', 0, 'web', 1, NULL, '2025-09-18 06:17:37', '2025-09-18 06:17:37'),
(8, 'pimpinan fakultas', 0, 'web', 1, NULL, '2025-09-18 06:17:37', '2025-09-18 06:17:37');

-- --------------------------------------------------------

--
-- Table structure for table `role_has_permissions`
--

CREATE TABLE `role_has_permissions` (
  `permission_id` bigint UNSIGNED NOT NULL,
  `role_id` bigint UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `role_has_permissions`
--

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
(1, 2),
(2, 2),
(3, 2),
(4, 2),
(5, 2),
(6, 2),
(7, 2),
(8, 2),
(9, 2),
(10, 2),
(17, 2),
(24, 2),
(31, 2),
(41, 2),
(43, 2),
(48, 2),
(61, 2),
(62, 2),
(63, 2),
(64, 2),
(65, 2),
(66, 2),
(67, 2),
(68, 2),
(69, 2),
(70, 2),
(71, 2),
(72, 2),
(73, 2),
(74, 2),
(75, 2),
(76, 2),
(77, 2),
(78, 2),
(79, 2),
(80, 2),
(81, 2),
(82, 2),
(83, 2),
(84, 2),
(85, 2),
(86, 2),
(87, 2),
(88, 2),
(89, 2),
(90, 2),
(91, 2),
(92, 2),
(93, 2),
(94, 2),
(95, 2),
(96, 2),
(97, 2),
(98, 2),
(99, 2),
(100, 2),
(101, 2),
(102, 2),
(103, 2),
(104, 2),
(105, 2),
(106, 2),
(107, 2),
(108, 2),
(109, 2),
(110, 2),
(111, 2),
(112, 2),
(113, 2),
(114, 2),
(115, 2),
(116, 2),
(117, 2),
(118, 2),
(119, 2),
(120, 2),
(121, 2),
(122, 2),
(123, 2),
(124, 2),
(125, 2),
(126, 2),
(127, 2),
(128, 2),
(129, 2),
(130, 2),
(131, 2),
(132, 2),
(133, 2),
(134, 2),
(135, 2),
(136, 2),
(137, 2),
(138, 2),
(139, 2),
(140, 2),
(141, 2),
(142, 2),
(143, 2),
(144, 2),
(1, 3),
(2, 3),
(3, 3),
(4, 3),
(5, 3),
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
(85, 3),
(1, 4),
(2, 4),
(3, 4),
(4, 4),
(5, 4),
(61, 4),
(62, 4),
(63, 4),
(64, 4),
(65, 4),
(66, 4),
(67, 4),
(68, 4),
(69, 4),
(109, 4),
(110, 4),
(111, 4),
(112, 4),
(113, 4),
(114, 4),
(115, 4),
(116, 4),
(117, 4),
(136, 4),
(137, 4),
(138, 4),
(139, 4),
(140, 4),
(141, 4),
(142, 4),
(143, 4),
(144, 4),
(100, 5),
(101, 5),
(102, 5),
(103, 5),
(104, 5),
(105, 5),
(106, 5),
(107, 5),
(108, 5),
(127, 5),
(128, 5),
(129, 5),
(130, 5),
(131, 5),
(132, 5),
(133, 5),
(134, 5),
(135, 5),
(1, 6),
(2, 6),
(3, 6),
(4, 6),
(5, 6),
(86, 6),
(89, 6),
(90, 6),
(93, 6),
(94, 6),
(95, 6),
(118, 7),
(119, 7),
(120, 7),
(121, 7),
(122, 7),
(123, 7),
(124, 7),
(125, 7),
(126, 7),
(1, 8),
(2, 8),
(3, 8),
(4, 8),
(5, 8),
(86, 8),
(90, 8),
(92, 8),
(93, 8),
(95, 8),
(97, 8);

-- --------------------------------------------------------

--
-- Table structure for table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `settings`
--

CREATE TABLE `settings` (
  `key` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` longtext COLLATE utf8mb4_unicode_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `settings`
--

INSERT INTO `settings` (`key`, `value`) VALUES
('app_description', 'Deskripsi sistem tulis disini'),
('application_name', 'Laravel 12 Template'),
('application_version', '1.0.0'),
('city', 'Jember'),
('company_name', 'PT Anam Developer'),
('country', 'Indonesia'),
('debugbar', '1'),
('favicon', 'http://localhost:8000/assets/icons/favicon.ico'),
('google_captcha_secret', 'eyJpdiI6IlJXbjM1K05aT2JYL09WdE1tZVVFK1E9PSIsInZhbHVlIjoibXVwNC9LbzJrSmozZ2hXZDR2VVMxeS9jTkM5TmlJY3BxZzRaNHlHMHJyTT0iLCJtYWMiOiI3NjAwNjJhOThmYTBkNjc1MTEwYjBlZDg5ZWFkNDYwMjY0YTM5ZTE3NDExZjUyZmQ3YWMxNWFkMDhkYWQ0YWM3IiwidGFnIjoiIn0='),
('google_captcha_site_key', 'eyJpdiI6Ik51MkNUZ05FaXRpYVNXQzlCZkRoa0E9PSIsInZhbHVlIjoiVFdpQUpwZytqTGhOZ0xycHk4U3FPbklkMjhLU281bFNCU2lSTmdIcnk2TT0iLCJtYWMiOiJmODJhYjhiMzMzNDg3Mjk3OGQwMThjYjNmNWU0NTdiM2ZjM2MwMDdkMmIzOTgzMzc2MDI4ZjhkZmMwOGI4NWIzIiwidGFnIjoiIn0='),
('is_active_register_page', '1'),
('is_forgot_password_send_to_email', '1'),
('is_google_captcha_forgot_password', '1'),
('is_google_captcha_login', '1'),
('is_google_captcha_register', '1'),
('is_google_captcha_reset_password', '1'),
('is_login_must_verified', '1'),
('is_login_with_facebook', '1'),
('is_login_with_github', '1'),
('is_login_with_google', '1'),
('is_login_with_twitter', '1'),
('is_register_with_facebook', '1'),
('is_register_with_github', '1'),
('is_register_with_google', '1'),
('is_register_with_twitter', '1'),
('logo', 'http://localhost:8000/assets/images/logo.png'),
('mail_encryption', 'tls'),
('mail_from_address', 'anamkun@laravel12template.com'),
('mail_from_name', 'Superadmin'),
('mail_host', 'smtp'),
('mail_mailgun_api_key', 'test'),
('mail_mailgun_domain', 'test'),
('mail_mailtrap_encryption', 'tls'),
('mail_mailtrap_host', 'sandbox.smtp.mailtrap.io'),
('mail_mailtrap_password', '11fd65a07d9f25'),
('mail_mailtrap_port', '2525'),
('mail_mailtrap_username', '10c9ffc0387d2a'),
('mail_password', 'e9d1aa54a61db1'),
('mail_port', '2525'),
('mail_provider', 'mailtrap'),
('mail_username', '809d58dfa23ade'),
('meta_author', 'Hairul Anam'),
('meta_description', 'PT Anam Developer'),
('meta_keywords', 'Sistem Informasi, Pemrograman, Github, PHP, Laravel, Stisla, Heroku, Gitlab, MySQL'),
('since', '2021'),
('sso_facebook_client_id', 'eyJpdiI6Im8vbzdDSTdzZDF1MHRwZTZJZFFKSFE9PSIsInZhbHVlIjoiTmIrdTZhV3l1Q0ZrRGRqOXc2OXJNdz09IiwibWFjIjoiZWNhNDdkMTYyZDMxNTYwZDc1ZTUxNTg3MzAzNjQ2MTg5MjA0MzU1ODEzYmVkZGJkOTY4NTk4ZTYzMmQ2NDM2ZSIsInRhZyI6IiJ9'),
('sso_facebook_client_secret', 'eyJpdiI6Ill2aU8zMTFQY3RubGpRUFFDQXNmZlE9PSIsInZhbHVlIjoidTZNRUFVRXpFMmlVK1pLd25DVFcrUT09IiwibWFjIjoiYzg2YjYwN2E3ODMxM2EzOGRlNjkwMmQyZGM5N2MzZGQ2NDNlYTQwMWFiMTI3MDUxN2QxZmQyZDUzMjc0ZGU4NSIsInRhZyI6IiJ9'),
('sso_facebook_redirect', 'eyJpdiI6ImdTdVorYy9oMnU1M3I0YkdHNXB0YVE9PSIsInZhbHVlIjoiZUZWT0ZQVkh0eVNOaFBQTUZ5Y2JWRXZZdDRyTElLbVVxMnpKQm5zRGFCb3BtTEpLOFVxTkpDb2xlRUpaSy94Q1dHK05idkZWcnA1ZjJjWm4wSGxOZmc9PSIsIm1hYyI6ImQwMWEwYTlkMjQwMDE0NmYzNjMyMjk4ZDgxYWNhYmQ4MGNjN2E2MGQyZWJiMDdmNzE2NjllYWNkY2VjNmZlMmEiLCJ0YWciOiIifQ=='),
('sso_github_client_id', 'eyJpdiI6IkhrYjl1RzJiVTFlN3J2MU1oL1M3Q0E9PSIsInZhbHVlIjoiZTVoSzYrQU9oUmM4RTV5V3hUOHNZdz09IiwibWFjIjoiMmNjY2UzNTEzNzAxN2JiZTJjNDY5YWUzODEzNTc1ZDMwY2I2OWQyMDkzZTFkMjA1MWY2M2JmMDJiMjhmYThiYyIsInRhZyI6IiJ9'),
('sso_github_client_secret', 'eyJpdiI6IjNMSHJKNi9JOGsyVlJwUzJjTzlCanc9PSIsInZhbHVlIjoiNmRLRWpwTWVyYTFxOEQ1NUhXQ0QwUT09IiwibWFjIjoiYTcyNDAxOTE2YTM5ODg2ZTQ1NmZhMzM3NWVkZTZhMWUyYjI5MGZlZDlkMWY1ODZhMTc3MzM5MGY1ZThkYWQ3MSIsInRhZyI6IiJ9'),
('sso_github_redirect', 'eyJpdiI6IjVWQlRtQmhNWFlMMjJuSExuNHRsd1E9PSIsInZhbHVlIjoicng5V1I5SDZnSXR6MUFoL1ZoTFRRSk8xdTZuWVZQdWJ4ZXFrMTM0SzVRSzYxSGNzWmRXZEFTQllRd0lkRGU5OHlGbVJVSnF4RW9oUSt1V2FsWmRQSGc9PSIsIm1hYyI6ImYzYWFkZTEwMGIxMTE2M2QyNTVmNTZhNzdhMTdjNjY2ZWYzYjkxYmIyOWFkNThlZjMzNGQ2NzA1ZGE2MGJjNmMiLCJ0YWciOiIifQ=='),
('sso_google_client_id', 'eyJpdiI6IkdVN2ZCNjJidSt3aWlzK215elpoUGc9PSIsInZhbHVlIjoiRFhManRqUlphZ3JzekRKNEhOYnh0UT09IiwibWFjIjoiYzgyZGNkYThmNjI2NDI4OTFkMTBjOWIyMjY4ZjRiYjUwZTY4NjZkMjYzY2NjMzBiMTQ5N2FjMTE5ZDcwZjY0ZiIsInRhZyI6IiJ9'),
('sso_google_client_secret', 'eyJpdiI6IjNuT05MaWEzK0JKWUlvR1MrQVFUK1E9PSIsInZhbHVlIjoiYUdxVWlBZGpRcFJVSEpuMVlCNnNwUT09IiwibWFjIjoiNmUxODQ0YjlmMmQ5ZDFiM2NkMWEzODEzYmVmMzQ5ZjZiY2Y2ZjQ4MDg4NTFlYmNlZWUwNjRmMzhmYTBmNTgwZCIsInRhZyI6IiJ9'),
('sso_google_redirect', 'eyJpdiI6IjBqY1FBR2ppTml4dkF4VEFIK3VpdVE9PSIsInZhbHVlIjoiNVN5dDBEQnZwQ2p2N2tMZXBCdDlMRlV2ZEF3QjhZV1c5WFRTUlk5WHN3ZDRkWDMzOVZSNjYwaGFEeWJnSUdSc1NYZnVKZlJJc2NVSjhDcHZuRUJYWWc9PSIsIm1hYyI6ImQ5MDc0ZGRjYWRlMzU5ZWNiNWQwYjhkOTExODJlY2M5ZTMzZDFkYTFkMGU2NGRjNDg1Mjg4MDIyYzQ2Yzk5YmYiLCJ0YWciOiIifQ=='),
('sso_twitter_client_id', 'eyJpdiI6ImU5d2YyQzZ6Zm1aeEdHRWhGS3BNb2c9PSIsInZhbHVlIjoiWTZNSnhpOURJcDhQVUlIQytvV3Z2dz09IiwibWFjIjoiNzFlZWU3MTBjZDhjYWMxNTI2NGNjMTA4N2ZhZGNiZjFlNjEwNGZjYjFkOTA4MzM1YzdjODU2MGJkMDdhYzQ2NiIsInRhZyI6IiJ9'),
('sso_twitter_client_secret', 'eyJpdiI6InUxRWVlSWI0WXhHSmpiY1ZyQ1NXR2c9PSIsInZhbHVlIjoiQTF3MUNRNmdOeGZ5aThyVHNjSHB6UT09IiwibWFjIjoiMmM0ZWM3MGYyZThjNDJiNjU1MTYyZjEyMGM4NWM4YWNkMTdjODU3NmQxNDFkNjMwNGVhODJhYWY4ZmE3MDUwYiIsInRhZyI6IiJ9'),
('sso_twitter_redirect', 'eyJpdiI6InB3ai9jeDNlM3kxZXF1dFRTeVRTZ2c9PSIsInZhbHVlIjoiY0hXdlV1Q2gzU1NXaUc1WDFlWktvRHl4YUxRYnZMbXhCc2pGeDZhN0hIYnF5RGJNMHdFbkEwVnhaWWtnWHBFMCtlbUV5dUpKMjlJN25hVE5jenQvWkE9PSIsIm1hYyI6IjNmMmZiNDAxM2ZjNzRiNzY2MjllMTk0NDBkYWFkNmNmNTg4MTY4YTgzOWIwMDk1ZTFiOGViMGExMTg1Mjg3YjUiLCJ0YWciOiIifQ=='),
('stisla_bg_home', 'http://localhost:8000/stisla/assets/img/unsplash/andre-benz-1214056-unsplash.jpg'),
('stisla_bg_login', 'http://localhost:8000/stisla/assets/img/unsplash/eberhard-grossgasteiger-1207565-unsplash.jpg'),
('stisla_login_template', 'default'),
('stisla_sidebar_mini', '0'),
('stisla_skin', 'style');

-- --------------------------------------------------------

--
-- Table structure for table `students`
--

CREATE TABLE `students` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `nim` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `photo` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `class_year` year NOT NULL,
  `student_status` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL COMMENT 'e.g., aktif, lulus, cuti, dikeluarkan',
  `graduation_year` year DEFAULT NULL,
  `work_id` bigint UNSIGNED DEFAULT NULL,
  `study_program_id` bigint UNSIGNED DEFAULT NULL,
  `user_id` bigint UNSIGNED DEFAULT NULL,
  `created_by_id` bigint UNSIGNED DEFAULT NULL,
  `last_updated_by_id` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `students`
--

INSERT INTO `students` (`id`, `name`, `nim`, `photo`, `class_year`, `student_status`, `graduation_year`, `work_id`, `study_program_id`, `user_id`, `created_by_id`, `last_updated_by_id`, `created_at`, `updated_at`) VALUES
(1, 'Citra Lestari', '21081010001', 'https://via.placeholder.com/400x400.png/00aa77?text=people+facere', '2021', 'dikeluarkan', NULL, NULL, 4, 6, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50'),
(2, 'Budi Santoso', '21081010002', 'https://via.placeholder.com/400x400.png/006633?text=people+nulla', '2022', 'aktif', NULL, NULL, 3, 7, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50'),
(3, 'Dewi Anggraini', '21081010003', 'https://via.placeholder.com/400x400.png/00ddcc?text=people+porro', '2023', 'lulus', '2027', NULL, 85, 8, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50'),
(4, 'Fajar Pratama', '21081010004', 'https://via.placeholder.com/400x400.png/0022bb?text=people+quo', '2022', 'lulus', '2026', NULL, 80, 9, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50'),
(5, 'Kartika Sari', '21081010005', 'https://via.placeholder.com/400x400.png/0044aa?text=people+aut', '2022', 'lulus', '2026', NULL, 63, 10, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50'),
(6, 'Rizki Hidayat', '21081010006', 'https://via.placeholder.com/400x400.png/002299?text=people+quisquam', '2021', 'dikeluarkan', NULL, NULL, 2, 11, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50'),
(7, 'Siti Aminah', '21081010007', 'https://via.placeholder.com/400x400.png/0044bb?text=people+quibusdam', '2021', 'dikeluarkan', NULL, NULL, 57, 12, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50'),
(8, 'Daffa Maulana', '21081010008', 'https://via.placeholder.com/400x400.png/00ffbb?text=people+laborum', '2019', 'cuti', NULL, NULL, 75, 13, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50'),
(9, 'Putri Ramadhani', '21081010009', 'https://via.placeholder.com/400x400.png/002255?text=people+quis', '2019', 'cuti', NULL, NULL, 68, 14, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50'),
(10, 'Yoga Prawira', '21081010010', 'https://via.placeholder.com/400x400.png/00aadd?text=people+soluta', '2025', 'aktif', NULL, NULL, 77, 15, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50'),
(11, 'Wulan Febriani', '21081010011', 'https://via.placeholder.com/400x400.png/006644?text=people+sint', '2022', 'dikeluarkan', NULL, NULL, 35, 16, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50'),
(12, 'Dimas Nugroho', '21081010012', 'https://via.placeholder.com/400x400.png/0099ff?text=people+est', '2024', 'lulus', '2028', NULL, 47, 17, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50'),
(13, 'Nadia Fitri', '21081010013', 'https://via.placeholder.com/400x400.png/00bb88?text=people+aut', '2023', 'lulus', '2027', NULL, 6, 18, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50'),
(14, 'Eko Susanto', '21081010014', 'https://via.placeholder.com/400x400.png/007755?text=people+consequatur', '2019', 'cuti', NULL, NULL, 29, 19, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50'),
(15, 'Maya Rahayu', '21081010015', 'https://via.placeholder.com/400x400.png/0077aa?text=people+dolorem', '2023', 'cuti', NULL, NULL, 47, 20, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50'),
(16, 'Aditya Wijaya', '21081010016', 'https://via.placeholder.com/400x400.png/00ee99?text=people+in', '2020', 'dikeluarkan', NULL, NULL, 13, 21, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50'),
(17, 'Rina Wulandari', '21081010017', 'https://via.placeholder.com/400x400.png/00bb00?text=people+et', '2021', 'cuti', NULL, NULL, 76, 22, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50'),
(18, 'Hendra Kurniawan', '21081010018', 'https://via.placeholder.com/400x400.png/00aa77?text=people+doloribus', '2018', 'lulus', '2022', NULL, 56, 23, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50'),
(19, 'Larasati Dewi', '21081010019', 'https://via.placeholder.com/400x400.png/00bb66?text=people+vero', '2022', 'lulus', '2026', NULL, 67, 24, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50'),
(20, 'Bayu Saputra', '21081010020', 'https://via.placeholder.com/400x400.png/0044cc?text=people+sit', '2024', 'lulus', '2028', NULL, 67, 25, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50'),
(21, 'Cindy Audina', '21081010021', 'https://via.placeholder.com/400x400.png/00cc88?text=people+eos', '2025', 'dikeluarkan', NULL, NULL, 39, 26, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50'),
(22, 'Fahmi Akbar', '21081010022', 'https://via.placeholder.com/400x400.png/00dd55?text=people+aut', '2022', 'cuti', NULL, NULL, 68, 27, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50'),
(23, 'Gina Permata', '21081010023', 'https://via.placeholder.com/400x400.png/009966?text=people+ut', '2025', 'aktif', NULL, NULL, 4, 28, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50'),
(24, 'Kevin Sanjaya', '21081010024', 'https://via.placeholder.com/400x400.png/00aa44?text=people+aut', '2021', 'lulus', '2025', NULL, 64, 29, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50'),
(25, 'Laila Nurmala', '21081010025', 'https://via.placeholder.com/400x400.png/008866?text=people+minus', '2019', 'lulus', '2023', NULL, 15, 30, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50'),
(26, 'Mirza Putra', '21081010026', 'https://via.placeholder.com/400x400.png/00ff99?text=people+molestiae', '2023', 'dikeluarkan', NULL, NULL, 33, 31, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50'),
(27, 'Nina Kusuma', '21081010027', 'https://via.placeholder.com/400x400.png/000099?text=people+perferendis', '2024', 'cuti', NULL, NULL, 21, 32, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51'),
(28, 'Panca Andika', '21081010028', 'https://via.placeholder.com/400x400.png/001133?text=people+facere', '2022', 'lulus', '2026', NULL, 39, 33, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51'),
(29, 'Qori Maulida', '21081010029', 'https://via.placeholder.com/400x400.png/00ff44?text=people+rerum', '2018', 'aktif', NULL, NULL, 47, 34, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51'),
(30, 'Rizky Firmansyah', '21081010030', 'https://via.placeholder.com/400x400.png/004400?text=people+libero', '2019', 'cuti', NULL, NULL, 69, 35, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51'),
(31, 'Sarah Ayu', '21081010031', 'https://via.placeholder.com/400x400.png/005566?text=people+fuga', '2020', 'cuti', NULL, NULL, 42, 36, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51'),
(32, 'Taufik Rahman', '21081010032', 'https://via.placeholder.com/400x400.png/00ff88?text=people+qui', '2025', 'aktif', NULL, NULL, 31, 37, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51'),
(33, 'Vina Octavia', '21081010033', 'https://via.placeholder.com/400x400.png/00eebb?text=people+officia', '2019', 'cuti', NULL, NULL, 21, 38, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51'),
(34, 'Wisnu Aditama', '21081010034', 'https://via.placeholder.com/400x400.png/00ee22?text=people+at', '2021', 'lulus', '2025', NULL, 65, 39, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51'),
(35, 'Yuni Susanti', '21081010035', 'https://via.placeholder.com/400x400.png/008888?text=people+delectus', '2019', 'cuti', NULL, NULL, 23, 40, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51'),
(36, 'Zaki Alfarizi', '21081010036', 'https://via.placeholder.com/400x400.png/001111?text=people+vitae', '2021', 'aktif', NULL, NULL, 43, 41, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51'),
(37, 'Anisa Putri', '21081010037', 'https://via.placeholder.com/400x400.png/007799?text=people+impedit', '2021', 'lulus', '2025', NULL, 9, 42, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51'),
(38, 'Dito Kurniawan', '21081010038', 'https://via.placeholder.com/400x400.png/007799?text=people+neque', '2024', 'lulus', '2028', NULL, 3, 43, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51'),
(39, 'Elisa Fitriani', '21081010039', 'https://via.placeholder.com/400x400.png/00bb33?text=people+sapiente', '2021', 'aktif', NULL, NULL, 83, 44, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51'),
(40, 'Gita Lestari', '21081010040', 'https://via.placeholder.com/400x400.png/0022ff?text=people+aut', '2023', 'aktif', NULL, NULL, 35, 45, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51'),
(41, 'Hafiz Maulana', '21081010041', 'https://via.placeholder.com/400x400.png/005533?text=people+similique', '2023', 'lulus', '2027', NULL, 85, 46, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51'),
(42, 'Indah Sari', '21081010042', 'https://via.placeholder.com/400x400.png/004400?text=people+laboriosam', '2023', 'lulus', '2027', NULL, 70, 47, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51'),
(43, 'Joko Wicaksono', '21081010043', 'https://via.placeholder.com/400x400.png/0066dd?text=people+voluptas', '2020', 'aktif', NULL, NULL, 37, 48, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51'),
(44, 'Kiki Amalia', '21081010044', 'https://via.placeholder.com/400x400.png/006633?text=people+cum', '2021', 'cuti', NULL, NULL, 66, 49, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51'),
(45, 'Luthfi Adnan', '21081010045', 'https://via.placeholder.com/400x400.png/00dd00?text=people+id', '2019', 'lulus', '2023', NULL, 86, 50, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51'),
(46, 'Mita Rahmawati', '21081010046', 'https://via.placeholder.com/400x400.png/00ffdd?text=people+officia', '2024', 'dikeluarkan', NULL, NULL, 30, 51, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51'),
(47, 'Nova Susanti', '21081010047', 'https://via.placeholder.com/400x400.png/006677?text=people+adipisci', '2022', 'cuti', NULL, NULL, 21, 52, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51'),
(48, 'Oki Permana', '21081010048', 'https://via.placeholder.com/400x400.png/0044cc?text=people+consequatur', '2022', 'cuti', NULL, NULL, 74, 53, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51'),
(49, 'Putra Aditya', '21081010049', 'https://via.placeholder.com/400x400.png/00cc88?text=people+vitae', '2020', 'lulus', '2024', NULL, 52, 54, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51'),
(50, 'Rani Amelia', '21081010050', 'https://via.placeholder.com/400x400.png/00ccdd?text=people+cum', '2024', 'lulus', '2028', NULL, 6, 55, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51'),
(51, 'Rian Kusuma', '21081010051', 'https://via.placeholder.com/400x400.png/00bb11?text=people+rerum', '2021', 'dikeluarkan', NULL, NULL, 21, 56, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51'),
(52, 'Silvi Nuraini', '21081010052', 'https://via.placeholder.com/400x400.png/0044cc?text=people+at', '2019', 'cuti', NULL, NULL, 5, 57, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51'),
(53, 'Toni Setiawan', '21081010053', 'https://via.placeholder.com/400x400.png/006611?text=people+nisi', '2025', 'dikeluarkan', NULL, NULL, 77, 58, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51'),
(54, 'Ulfa Damayanti', '21081010054', 'https://via.placeholder.com/400x400.png/00ff33?text=people+quia', '2022', 'dikeluarkan', NULL, NULL, 75, 59, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51'),
(55, 'Vicky Maulana', '21081010055', 'https://via.placeholder.com/400x400.png/005588?text=people+eos', '2021', 'aktif', NULL, NULL, 8, 60, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51'),
(56, 'Winda Septiani', '21081010056', 'https://via.placeholder.com/400x400.png/0033ff?text=people+dolores', '2020', 'aktif', NULL, NULL, 42, 61, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51'),
(57, 'Yudha Wijaya', '21081010057', 'https://via.placeholder.com/400x400.png/00bb33?text=people+nisi', '2022', 'cuti', NULL, NULL, 61, 62, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51'),
(58, 'Zahra Permata', '21081010058', 'https://via.placeholder.com/400x400.png/00bbdd?text=people+nam', '2022', 'lulus', '2026', NULL, 51, 63, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51'),
(59, 'Abdi Negara', '21081010059', 'https://via.placeholder.com/400x400.png/004477?text=people+maiores', '2021', 'aktif', NULL, NULL, 87, 64, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51'),
(60, 'Bella Ayu', '21081010060', 'https://via.placeholder.com/400x400.png/006600?text=people+qui', '2024', 'cuti', NULL, NULL, 78, 65, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51'),
(61, 'Candra Firmansyah', '21081010061', 'https://via.placeholder.com/400x400.png/00bb11?text=people+voluptatum', '2021', 'lulus', '2025', NULL, 65, 66, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51'),
(62, 'Dina Wulandari', '21081010062', 'https://via.placeholder.com/400x400.png/0044aa?text=people+error', '2025', 'aktif', NULL, NULL, 70, 67, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51'),
(63, 'Eka Saputra', '21081010063', 'https://via.placeholder.com/400x400.png/0055aa?text=people+minus', '2018', 'dikeluarkan', NULL, NULL, 23, 68, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51'),
(64, 'Fitriani', '21081010064', 'https://via.placeholder.com/400x400.png/0055dd?text=people+unde', '2020', 'cuti', NULL, NULL, 33, 69, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51'),
(65, 'Galih Ramadhan', '21081010065', 'https://via.placeholder.com/400x400.png/00ee33?text=people+est', '2022', 'cuti', NULL, NULL, 26, 70, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52'),
(66, 'Hani Pratiwi', '21081010066', 'https://via.placeholder.com/400x400.png/007700?text=people+praesentium', '2020', 'cuti', NULL, NULL, 14, 71, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52'),
(67, 'Iqbal Fadillah', '21081010067', 'https://via.placeholder.com/400x400.png/005533?text=people+odio', '2022', 'cuti', NULL, NULL, 73, 72, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52'),
(68, 'Jessica Tan', '21081010068', 'https://via.placeholder.com/400x400.png/00bb99?text=people+excepturi', '2019', 'aktif', NULL, NULL, 76, 73, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52'),
(69, 'Kurniawan', '21081010069', 'https://via.placeholder.com/400x400.png/00ee11?text=people+dicta', '2022', 'aktif', NULL, NULL, 36, 74, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52'),
(70, 'Lia Aprilia', '21081010070', 'https://via.placeholder.com/400x400.png/0011aa?text=people+debitis', '2022', 'cuti', NULL, NULL, 38, 75, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52'),
(71, 'Maulana Siddiq', '21081010071', 'https://via.placeholder.com/400x400.png/003344?text=people+distinctio', '2019', 'cuti', NULL, NULL, 59, 76, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52'),
(72, 'Nurfadillah', '21081010072', 'https://via.placeholder.com/400x400.png/0066dd?text=people+qui', '2023', 'cuti', NULL, NULL, 50, 77, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52'),
(73, 'Oscar Pratama', '21081010073', 'https://via.placeholder.com/400x400.png/00ffee?text=people+ut', '2021', 'dikeluarkan', NULL, NULL, 78, 78, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52'),
(74, 'Peni Wulandari', '21081010074', 'https://via.placeholder.com/400x400.png/008866?text=people+earum', '2019', 'cuti', NULL, NULL, 42, 79, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52'),
(75, 'Rizka Amelia', '21081010075', 'https://via.placeholder.com/400x400.png/0066bb?text=people+est', '2023', 'aktif', NULL, NULL, 58, 80, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52'),
(76, 'Septian Haryadi', '21081010076', 'https://via.placeholder.com/400x400.png/0099aa?text=people+rerum', '2023', 'dikeluarkan', NULL, NULL, 22, 81, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52'),
(77, 'Tiara Andini', '21081010077', 'https://via.placeholder.com/400x400.png/0099ee?text=people+iure', '2022', 'cuti', NULL, NULL, 35, 82, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52'),
(78, 'Umar Dzakwan', '21081010078', 'https://via.placeholder.com/400x400.png/00ffff?text=people+quis', '2024', 'aktif', NULL, NULL, 18, 83, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52'),
(79, 'Vina Rizky', '21081010079', 'https://via.placeholder.com/400x400.png/00eeaa?text=people+cumque', '2025', 'dikeluarkan', NULL, NULL, 45, 84, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52'),
(80, 'Wahyu Syahputra', '21081010080', 'https://via.placeholder.com/400x400.png/003388?text=people+maiores', '2022', 'aktif', NULL, NULL, 62, 85, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52'),
(81, 'Yusuf Maulana', '21081010081', 'https://via.placeholder.com/400x400.png/0099cc?text=people+vitae', '2019', 'aktif', NULL, NULL, 37, 86, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52'),
(82, 'Zara Faradila', '21081010082', 'https://via.placeholder.com/400x400.png/001188?text=people+non', '2024', 'cuti', NULL, NULL, 42, 87, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52'),
(83, 'Ali Murtado', '21081010083', 'https://via.placeholder.com/400x400.png/0000ee?text=people+est', '2025', 'dikeluarkan', NULL, NULL, 51, 88, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52'),
(84, 'Bella Salsabila', '21081010084', 'https://via.placeholder.com/400x400.png/00ddcc?text=people+laboriosam', '2020', 'lulus', '2024', NULL, 56, 89, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52'),
(85, 'Cahya Ramadhani', '21081010085', 'https://via.placeholder.com/400x400.png/00cc44?text=people+ad', '2024', 'lulus', '2028', NULL, 57, 90, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52'),
(86, 'Danu Prasetyo', '21081010086', 'https://via.placeholder.com/400x400.png/0011bb?text=people+nihil', '2022', 'lulus', '2026', NULL, 27, 91, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52'),
(87, 'Erica Putri', '21081010087', 'https://via.placeholder.com/400x400.png/0033ff?text=people+mollitia', '2022', 'cuti', NULL, NULL, 11, 92, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52'),
(88, 'Gilang Mahendra', '21081010088', 'https://via.placeholder.com/400x400.png/006644?text=people+temporibus', '2020', 'dikeluarkan', NULL, NULL, 54, 93, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52'),
(89, 'Hana Safira', '21081010089', 'https://via.placeholder.com/400x400.png/000022?text=people+delectus', '2023', 'dikeluarkan', NULL, NULL, 33, 94, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52'),
(90, 'Irfan Hakim', '21081010090', 'https://via.placeholder.com/400x400.png/001166?text=people+eum', '2024', 'cuti', NULL, NULL, 72, 95, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52'),
(91, 'Jihan Nabila', '21081010091', 'https://via.placeholder.com/400x400.png/00ee11?text=people+alias', '2023', 'dikeluarkan', NULL, NULL, 73, 96, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52'),
(92, 'Kevin Pratama', '21081010092', 'https://via.placeholder.com/400x400.png/006699?text=people+adipisci', '2022', 'cuti', NULL, NULL, 43, 97, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52'),
(93, 'Lia Fitri', '21081010093', 'https://via.placeholder.com/400x400.png/00dd00?text=people+nemo', '2020', 'lulus', '2024', NULL, 19, 98, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52'),
(94, 'Mochammad Alif', '21081010094', 'https://via.placeholder.com/400x400.png/0066cc?text=people+at', '2020', 'dikeluarkan', NULL, NULL, 1, 99, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52'),
(95, 'Naila Zahra', '21081010095', 'https://via.placeholder.com/400x400.png/001111?text=people+quod', '2023', 'dikeluarkan', NULL, NULL, 77, 100, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52'),
(96, 'Ojan Maulana', '21081010096', 'https://via.placeholder.com/400x400.png/00ff00?text=people+est', '2019', 'dikeluarkan', NULL, NULL, 17, 101, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52'),
(97, 'Putri Lestari', '21081010097', 'https://via.placeholder.com/400x400.png/001166?text=people+non', '2024', 'dikeluarkan', NULL, NULL, 26, 102, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52'),
(98, 'Rizki Febrian', '21081010098', 'https://via.placeholder.com/400x400.png/00ffff?text=people+sit', '2023', 'aktif', NULL, NULL, 47, 103, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52'),
(99, 'Santi Agustina', '21081010099', 'https://via.placeholder.com/400x400.png/00eedd?text=people+quo', '2020', 'cuti', NULL, NULL, 1, 104, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52'),
(100, 'Teddy Wijaya', '21081010100', 'https://via.placeholder.com/400x400.png/0000dd?text=people+nam', '2025', 'lulus', '2029', NULL, 5, 105, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53'),
(101, 'Andi Gunawan', '21081010101', 'https://via.placeholder.com/400x400.png/001155?text=people+inventore', '2021', 'aktif', NULL, NULL, 21, 106, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53'),
(102, 'Bunga Citra', '21081010102', 'https://via.placeholder.com/400x400.png/00eeaa?text=people+non', '2020', 'aktif', NULL, NULL, 12, 107, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53'),
(103, 'Darmawan', '21081010103', 'https://via.placeholder.com/400x400.png/0055dd?text=people+et', '2024', 'aktif', NULL, NULL, 14, 108, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53'),
(104, 'Elisa Fitri', '21081010104', 'https://via.placeholder.com/400x400.png/00bb88?text=people+enim', '2025', 'aktif', NULL, NULL, 32, 109, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53'),
(105, 'Fahri Hidayat', '21081010105', 'https://via.placeholder.com/400x400.png/00ff55?text=people+nobis', '2021', 'aktif', NULL, NULL, 36, 110, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53'),
(106, 'Gita Kirana', '21081010106', 'https://via.placeholder.com/400x400.png/00bb77?text=people+fugiat', '2024', 'cuti', NULL, NULL, 80, 111, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53'),
(107, 'Hadi Pratama', '21081010107', 'https://via.placeholder.com/400x400.png/0033ff?text=people+tenetur', '2022', 'aktif', NULL, NULL, 24, 112, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53'),
(108, 'Ira Puspita', '21081010108', 'https://via.placeholder.com/400x400.png/00bb77?text=people+aut', '2024', 'cuti', NULL, NULL, 54, 113, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53'),
(109, 'Joni Pratama', '21081010109', 'https://via.placeholder.com/400x400.png/006633?text=people+voluptatem', '2025', 'lulus', '2029', NULL, 24, 114, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53'),
(110, 'Lina Agustina', '21081010110', 'https://via.placeholder.com/400x400.png/008866?text=people+qui', '2020', 'lulus', '2024', NULL, 38, 115, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53'),
(111, 'Marwan Efendi', '21081010111', 'https://via.placeholder.com/400x400.png/009988?text=people+quod', '2020', 'cuti', NULL, NULL, 6, 116, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53'),
(112, 'Nia Ramadhani', '21081010112', 'https://via.placeholder.com/400x400.png/0011dd?text=people+eum', '2020', 'cuti', NULL, NULL, 10, 117, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53'),
(113, 'Panji Saputra', '21081010113', 'https://via.placeholder.com/400x400.png/00cccc?text=people+odio', '2019', 'lulus', '2023', NULL, 33, 118, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53'),
(114, 'Rina Lestari', '21081010114', 'https://via.placeholder.com/400x400.png/00bb99?text=people+quaerat', '2020', 'lulus', '2024', NULL, 62, 119, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53'),
(115, 'Sinta Dewi', '21081010115', 'https://via.placeholder.com/400x400.png/0011bb?text=people+consectetur', '2021', 'lulus', '2025', NULL, 8, 120, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53'),
(116, 'Tito Arianto', '21081010116', 'https://via.placeholder.com/400x400.png/009944?text=people+quia', '2023', 'lulus', '2027', NULL, 53, 121, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53'),
(117, 'Umi Farida', '21081010117', 'https://via.placeholder.com/400x400.png/00bb77?text=people+qui', '2024', 'lulus', '2028', NULL, 74, 122, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53'),
(118, 'Wahyu Pratama', '21081010118', 'https://via.placeholder.com/400x400.png/00ccee?text=people+maxime', '2024', 'cuti', NULL, NULL, 56, 123, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53'),
(119, 'Yulia Safitri', '21081010119', 'https://via.placeholder.com/400x400.png/00ff66?text=people+sequi', '2020', 'dikeluarkan', NULL, NULL, 38, 124, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53'),
(120, 'Zidan Maulana', '21081010120', 'https://via.placeholder.com/400x400.png/004400?text=people+doloribus', '2022', 'cuti', NULL, NULL, 12, 125, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53'),
(121, 'Agus Setiawan', '21081010121', 'https://via.placeholder.com/400x400.png/00ee44?text=people+qui', '2023', 'lulus', '2027', NULL, 32, 126, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53'),
(122, 'Bella Putri', '21081010122', 'https://via.placeholder.com/400x400.png/00ffdd?text=people+illum', '2019', 'dikeluarkan', NULL, NULL, 84, 127, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53'),
(123, 'Cahya Puspita', '21081010123', 'https://via.placeholder.com/400x400.png/00eedd?text=people+eum', '2023', 'cuti', NULL, NULL, 74, 128, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53'),
(124, 'Diki Hidayat', '21081010124', 'https://via.placeholder.com/400x400.png/00bb55?text=people+neque', '2024', 'lulus', '2028', NULL, 36, 129, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53'),
(125, 'Evi Damayanti', '21081010125', 'https://via.placeholder.com/400x400.png/0088aa?text=people+dolor', '2023', 'dikeluarkan', NULL, NULL, 73, 130, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53'),
(126, 'Fikri Ramadhan', '21081010126', 'https://via.placeholder.com/400x400.png/001100?text=people+architecto', '2025', 'lulus', '2029', NULL, 88, 131, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53'),
(127, 'Gita Anggraini', '21081010127', 'https://via.placeholder.com/400x400.png/00cccc?text=people+ducimus', '2018', 'aktif', NULL, NULL, 80, 132, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53'),
(128, 'Hafiz Ridwan', '21081010128', 'https://via.placeholder.com/400x400.png/00cc11?text=people+est', '2022', 'lulus', '2026', NULL, 80, 133, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53'),
(129, 'Irma Sari', '21081010129', 'https://via.placeholder.com/400x400.png/00eebb?text=people+nam', '2023', 'dikeluarkan', NULL, NULL, 43, 134, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53'),
(130, 'Joko Susilo', '21081010130', 'https://via.placeholder.com/400x400.png/00dd44?text=people+omnis', '2024', 'lulus', '2028', NULL, 77, 135, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53'),
(131, 'Lia Fitriani', '21081010131', 'https://via.placeholder.com/400x400.png/00ddff?text=people+aut', '2023', 'dikeluarkan', NULL, NULL, 68, 136, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53'),
(132, 'Muhammad Iqbal', '21081010132', 'https://via.placeholder.com/400x400.png/00ccff?text=people+aperiam', '2025', 'aktif', NULL, NULL, 58, 137, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53'),
(133, 'Nida Farhanah', '21081010133', 'https://via.placeholder.com/400x400.png/001155?text=people+quae', '2024', 'dikeluarkan', NULL, NULL, 35, 138, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53'),
(134, 'Oki Saputra', '21081010134', 'https://via.placeholder.com/400x400.png/00cccc?text=people+culpa', '2023', 'cuti', NULL, NULL, 4, 139, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53'),
(135, 'Puput Indah', '21081010135', 'https://via.placeholder.com/400x400.png/00ffee?text=people+eum', '2022', 'lulus', '2026', NULL, 66, 140, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53'),
(136, 'Rendy Maulana', '21081010136', 'https://via.placeholder.com/400x400.png/0088aa?text=people+eum', '2021', 'cuti', NULL, NULL, 9, 141, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53'),
(137, 'Shinta Dewi', '21081010137', 'https://via.placeholder.com/400x400.png/002211?text=people+dolore', '2020', 'cuti', NULL, NULL, 49, 142, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54'),
(138, 'Tegar Yudha', '21081010138', 'https://via.placeholder.com/400x400.png/0011cc?text=people+libero', '2024', 'lulus', '2028', NULL, 51, 143, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54'),
(139, 'Uli Nurul', '21081010139', 'https://via.placeholder.com/400x400.png/00ffff?text=people+et', '2020', 'cuti', NULL, NULL, 21, 144, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54'),
(140, 'Vicky Wibisono', '21081010140', 'https://via.placeholder.com/400x400.png/008866?text=people+ea', '2025', 'dikeluarkan', NULL, NULL, 40, 145, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54'),
(141, 'Winda Pratama', '21081010141', 'https://via.placeholder.com/400x400.png/002211?text=people+assumenda', '2018', 'dikeluarkan', NULL, NULL, 87, 146, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54'),
(142, 'Yoga Prayoga', '21081010142', 'https://via.placeholder.com/400x400.png/005566?text=people+asperiores', '2022', 'dikeluarkan', NULL, NULL, 17, 147, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54'),
(143, 'Zahra Salsabila', '21081010143', 'https://via.placeholder.com/400x400.png/008811?text=people+soluta', '2022', 'aktif', NULL, NULL, 3, 148, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54'),
(144, 'Afifuddin', '21081010144', 'https://via.placeholder.com/400x400.png/00ff88?text=people+eum', '2023', 'lulus', '2027', NULL, 73, 149, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54'),
(145, 'Bunga Amelia', '21081010145', 'https://via.placeholder.com/400x400.png/00cc00?text=people+consectetur', '2025', 'dikeluarkan', NULL, NULL, 86, 150, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54'),
(146, 'Dede Rahmat', '21081010146', 'https://via.placeholder.com/400x400.png/008855?text=people+commodi', '2024', 'cuti', NULL, NULL, 25, 151, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54'),
(147, 'Eka Wibowo', '21081010147', 'https://via.placeholder.com/400x400.png/001188?text=people+quibusdam', '2023', 'lulus', '2027', NULL, 17, 152, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54'),
(148, 'Fira Laila', '21081010148', 'https://via.placeholder.com/400x400.png/001166?text=people+sapiente', '2022', 'dikeluarkan', NULL, NULL, 5, 153, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54'),
(149, 'Galuh Kusuma', '21081010149', 'https://via.placeholder.com/400x400.png/004433?text=people+qui', '2023', 'cuti', NULL, NULL, 59, 154, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54'),
(150, 'Hafiza Annisa', '21081010150', 'https://via.placeholder.com/400x400.png/00ffff?text=people+ad', '2019', 'lulus', '2023', NULL, 44, 155, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54'),
(151, 'Irfan Nugroho', '21081010151', 'https://via.placeholder.com/400x400.png/002233?text=people+sed', '2020', 'cuti', NULL, NULL, 24, 156, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54'),
(152, 'Jihan Putri', '21081010152', 'https://via.placeholder.com/400x400.png/009966?text=people+dolore', '2025', 'dikeluarkan', NULL, NULL, 74, 157, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54'),
(153, 'Krisna Saputra', '21081010153', 'https://via.placeholder.com/400x400.png/001177?text=people+incidunt', '2025', 'aktif', NULL, NULL, 58, 158, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54'),
(154, 'Lia Kusuma', '21081010154', 'https://via.placeholder.com/400x400.png/00aa99?text=people+magni', '2021', 'dikeluarkan', NULL, NULL, 44, 159, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54'),
(155, 'Mega Lestari', '21081010155', 'https://via.placeholder.com/400x400.png/007733?text=people+aut', '2021', 'lulus', '2025', NULL, 79, 160, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54'),
(156, 'Naufal Andika', '21081010156', 'https://via.placeholder.com/400x400.png/0055dd?text=people+fuga', '2023', 'dikeluarkan', NULL, NULL, 56, 161, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54'),
(157, 'Putri Maharani', '21081010157', 'https://via.placeholder.com/400x400.png/0099cc?text=people+ut', '2020', 'dikeluarkan', NULL, NULL, 55, 162, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54'),
(158, 'Ridwan Setiadi', '21081010158', 'https://via.placeholder.com/400x400.png/00ffdd?text=people+et', '2021', 'aktif', NULL, NULL, 35, 163, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54'),
(159, 'Salsabila Fitri', '21081010159', 'https://via.placeholder.com/400x400.png/00bbaa?text=people+id', '2023', 'lulus', '2027', NULL, 9, 164, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54'),
(160, 'Tommy Syahputra', '21081010160', 'https://via.placeholder.com/400x400.png/00ff33?text=people+esse', '2019', 'lulus', '2023', NULL, 39, 165, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54'),
(161, 'Umi Laila', '21081010161', 'https://via.placeholder.com/400x400.png/008877?text=people+et', '2020', 'cuti', NULL, NULL, 61, 166, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54'),
(162, 'Vian Pratama', '21081010162', 'https://via.placeholder.com/400x400.png/00ddff?text=people+accusamus', '2022', 'lulus', '2026', NULL, 88, 167, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54'),
(163, 'Widi Astuti', '21081010163', 'https://via.placeholder.com/400x400.png/00aaaa?text=people+sequi', '2022', 'cuti', NULL, NULL, 35, 168, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54'),
(164, 'Yuda Wirawan', '21081010164', 'https://via.placeholder.com/400x400.png/0000ff?text=people+error', '2020', 'dikeluarkan', NULL, NULL, 86, 169, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54'),
(165, 'Zaki Haryanto', '21081010165', 'https://via.placeholder.com/400x400.png/00cccc?text=people+consectetur', '2021', 'aktif', NULL, NULL, 11, 170, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54'),
(166, 'Andi Saputra', '21081010166', 'https://via.placeholder.com/400x400.png/00bb88?text=people+aliquam', '2022', 'cuti', NULL, NULL, 18, 171, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54'),
(167, 'Bintang Aditama', '21081010167', 'https://via.placeholder.com/400x400.png/00cc66?text=people+nihil', '2019', 'cuti', NULL, NULL, 74, 172, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54'),
(168, 'Cahya Fitriani', '21081010168', 'https://via.placeholder.com/400x400.png/00dd66?text=people+corrupti', '2022', 'dikeluarkan', NULL, NULL, 19, 173, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54'),
(169, 'Dina Pratiwi', '21081010169', 'https://via.placeholder.com/400x400.png/0044bb?text=people+nobis', '2022', 'cuti', NULL, NULL, 19, 174, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54'),
(170, 'Edo Wicaksono', '21081010170', 'https://via.placeholder.com/400x400.png/0000ee?text=people+iusto', '2024', 'dikeluarkan', NULL, NULL, 62, 175, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54'),
(171, 'Fikri Maulana', '21081010171', 'https://via.placeholder.com/400x400.png/0088ff?text=people+dolores', '2023', 'dikeluarkan', NULL, NULL, 51, 176, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54'),
(172, 'Icha Fauziah', '21081010174', 'https://via.placeholder.com/400x400.png/004488?text=people+corrupti', '2020', 'cuti', NULL, NULL, 61, 179, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54'),
(173, 'Junaidi Arifin', '21081010175', 'https://via.placeholder.com/400x400.png/001155?text=people+ipsa', '2021', 'aktif', NULL, NULL, 41, 180, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54'),
(174, 'Kirana Safitri', '21081010176', 'https://via.placeholder.com/400x400.png/00dd99?text=people+soluta', '2023', 'lulus', '2027', NULL, 37, 181, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54'),
(175, 'Lutfi Kurniawan', '21081010177', 'https://via.placeholder.com/400x400.png/004477?text=people+magni', '2020', 'aktif', NULL, NULL, 3, 182, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54'),
(176, 'Mira Handayani', '21081010178', 'https://via.placeholder.com/400x400.png/0088bb?text=people+autem', '2019', 'aktif', NULL, NULL, 8, 183, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54'),
(177, 'Nanda Permana', '21081010179', 'https://via.placeholder.com/400x400.png/005544?text=people+consectetur', '2022', 'dikeluarkan', NULL, NULL, 2, 184, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54'),
(178, 'Oktavia Sari', '21081010180', 'https://via.placeholder.com/400x400.png/00aabb?text=people+rerum', '2022', 'lulus', '2026', NULL, 5, 185, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54'),
(179, 'Pandu Wibowo', '21081010181', 'https://via.placeholder.com/400x400.png/00ee44?text=people+dolores', '2024', 'aktif', NULL, NULL, 15, 186, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54'),
(180, 'Rani Agustin', '21081010182', 'https://via.placeholder.com/400x400.png/00eecc?text=people+voluptatibus', '2024', 'lulus', '2028', NULL, 62, 187, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54'),
(181, 'Rio Aditya', '21081010183', 'https://via.placeholder.com/400x400.png/005566?text=people+sint', '2020', 'lulus', '2024', NULL, 42, 188, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54'),
(182, 'Selly Wulandari', '21081010184', 'https://via.placeholder.com/400x400.png/00dd88?text=people+odit', '2023', 'cuti', NULL, NULL, 71, 189, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55'),
(183, 'Taufiq Nurrohman', '21081010185', 'https://via.placeholder.com/400x400.png/001188?text=people+sunt', '2025', 'lulus', '2029', NULL, 11, 190, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55'),
(184, 'Ulfa Sari', '21081010186', 'https://via.placeholder.com/400x400.png/001122?text=people+sapiente', '2019', 'aktif', NULL, NULL, 16, 191, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55'),
(185, 'Viktor Halim', '21081010187', 'https://via.placeholder.com/400x400.png/004400?text=people+nemo', '2020', 'aktif', NULL, NULL, 48, 192, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55'),
(186, 'Wulan Lestari', '21081010188', 'https://via.placeholder.com/400x400.png/00bbcc?text=people+sunt', '2024', 'dikeluarkan', NULL, NULL, 61, 193, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55'),
(187, 'Yanto Firmansyah', '21081010189', 'https://via.placeholder.com/400x400.png/00ccee?text=people+quisquam', '2019', 'cuti', NULL, NULL, 65, 194, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55'),
(188, 'Zia Salsabila', '21081010190', 'https://via.placeholder.com/400x400.png/003311?text=people+nulla', '2019', 'dikeluarkan', NULL, NULL, 49, 195, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55'),
(189, 'Ahmad Rizky', '21081010191', 'https://via.placeholder.com/400x400.png/006666?text=people+et', '2024', 'dikeluarkan', NULL, NULL, 78, 196, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55'),
(190, 'Bella Febriani', '21081010192', 'https://via.placeholder.com/400x400.png/0055cc?text=people+velit', '2023', 'aktif', NULL, NULL, 15, 197, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55'),
(191, 'Cahyo Setiawan', '21081010193', 'https://via.placeholder.com/400x400.png/0077aa?text=people+et', '2022', 'dikeluarkan', NULL, NULL, 82, 198, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55'),
(192, 'Dani Pratama', '21081010194', 'https://via.placeholder.com/400x400.png/0066ee?text=people+soluta', '2020', 'aktif', NULL, NULL, 39, 199, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55'),
(193, 'Eka Nuraini', '21081010195', 'https://via.placeholder.com/400x400.png/0077dd?text=people+et', '2019', 'dikeluarkan', NULL, NULL, 13, 200, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55'),
(194, 'Fajar Maulana', '21081010196', 'https://via.placeholder.com/400x400.png/0033ff?text=people+est', '2023', 'dikeluarkan', NULL, NULL, 54, 201, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55'),
(195, 'Gina Fitriani', '21081010197', 'https://via.placeholder.com/400x400.png/008866?text=people+et', '2023', 'dikeluarkan', NULL, NULL, 44, 202, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55'),
(197, 'Inka Pratiwi', '21081010199', 'https://via.placeholder.com/400x400.png/00ee88?text=people+qui', '2019', 'aktif', NULL, NULL, 37, 204, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55'),
(198, 'Joko Susanto', '21081010200', 'https://via.placeholder.com/400x400.png/008822?text=people+exercitationem', '2022', 'aktif', NULL, NULL, 2, 205, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55');

-- --------------------------------------------------------

--
-- Table structure for table `study_programs`
--

CREATE TABLE `study_programs` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `faculty_id` bigint UNSIGNED DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `created_by_id` bigint UNSIGNED DEFAULT NULL,
  `last_updated_by_id` bigint UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `study_programs`
--

INSERT INTO `study_programs` (`id`, `name`, `faculty_id`, `created_at`, `updated_at`, `created_by_id`, `last_updated_by_id`) VALUES
(1, 'Manajemen', 1, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(2, 'Akuntansi', 1, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(3, 'Ilmu Ekonomi', 1, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(4, 'Ekonomi Pembangunan', 1, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(5, 'Ekonomi Syariah', 1, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(6, 'Bisnis Digital', 1, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(7, 'Ilmu Hukum', 2, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(8, 'Hukum Bisnis', 2, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(9, 'Hukum Pidana', 2, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(10, 'Hukum Tata Negara', 2, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(11, 'Ilmu Komunikasi', 3, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(12, 'Hubungan Internasional', 3, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(13, 'Ilmu Politik', 3, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(14, 'Sosiologi', 3, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(15, 'Kriminologi', 3, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(16, 'Ilmu Pemerintahan', 3, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(17, 'Sastra Indonesia', 4, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(18, 'Sastra Inggris', 4, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(19, 'Sastra Jepang', 4, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(20, 'Antropologi Budaya', 4, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(21, 'Sejarah', 4, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(22, 'Psikologi', 5, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(23, 'Ilmu Administrasi Negara', 6, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(24, 'Ilmu Administrasi Bisnis', 6, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(25, 'Administrasi Fiskal', 6, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(26, 'Pendidikan Guru Sekolah Dasar (PGSD)', 7, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(27, 'Pendidikan Matematika', 7, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(28, 'Pendidikan Bahasa Inggris', 7, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(29, 'Pendidikan Biologi', 7, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(30, 'Pendidikan Kimia', 7, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(31, 'Bimbingan dan Konseling', 7, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(32, 'Sains Data', 8, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(33, 'Teknologi Pangan', 8, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(34, 'Statistika', 8, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(35, 'Matematika', 8, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(36, 'Biologi', 8, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(37, 'Teknik Sipil', 9, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(38, 'Teknik Mesin', 9, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(39, 'Teknik Elektro', 9, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(40, 'Teknik Industri', 9, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(41, 'Arsitektur', 9, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(42, 'Perencanaan Wilayah dan Kota', 9, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(43, 'Teknik Kimia', 9, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(44, 'Informatika', 10, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(45, 'Sistem Informasi', 10, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(46, 'Teknologi Informasi', 10, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(47, 'Teknik Komputer', 10, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(48, 'Agroteknologi', 11, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(49, 'Agribisnis', 11, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(50, 'Teknik Pertanian', 11, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(51, 'Ilmu Tanah', 11, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(52, 'Pendidikan Dokter', 12, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(53, 'Ilmu Gizi', 12, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(54, 'Keperawatan', 12, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(55, 'Farmasi', 12, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(56, 'Kesehatan Masyarakat', 13, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(57, 'Gizi Masyarakat', 13, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(58, 'Pendidikan Dokter Gigi', 14, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(59, 'Ilmu Kedokteran Gigi', 14, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(60, 'Pendidikan Dokter Hewan', 15, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(61, 'Ilmu dan Teknologi Pangan', 16, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(62, 'Teknik Pertanian dan Biosistem', 16, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(63, 'Teknologi Industri Pertanian', 16, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(64, 'Ilmu Kelautan', 17, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(65, 'Akuakultur', 17, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(66, 'Teknologi Hasil Perikanan', 17, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(67, 'Manajemen Sumber Daya Perairan', 17, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(68, 'Ilmu dan Teknologi Peternakan', 18, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(69, 'Nutrisi dan Teknologi Pakan', 18, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(70, 'Kehutanan', 19, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(71, 'Konservasi Sumber Daya Hutan dan Ekowisata', 19, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(72, 'Seni Rupa Murni', 20, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(73, 'Desain Komunikasi Visual', 20, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(74, 'Desain Interior', 20, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(75, 'Kriya Seni', 20, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(76, 'Pendidikan Jasmani', 21, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(77, 'Ilmu Keolahragaan', 21, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(78, 'Pendidikan Kepelatihan Olahraga', 21, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(79, 'Ilmu Komunikasi', 22, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(80, 'Jurnalistik', 22, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(81, 'Hubungan Masyarakat', 22, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(82, 'Penyiaran', 22, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(83, 'Pariwisata', 23, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(84, 'Manajemen Perhotelan', 23, '2025-09-18 06:17:49', '2025-09-18 06:17:49', NULL, NULL),
(85, 'Filsafat', 24, '2025-09-18 06:17:50', '2025-09-18 06:17:50', NULL, NULL),
(86, 'Manajemen Perkantoran', 25, '2025-09-18 06:17:50', '2025-09-18 06:17:50', NULL, NULL),
(87, 'Akuntansi Keuangan Publik', 25, '2025-09-18 06:17:50', '2025-09-18 06:17:50', NULL, NULL),
(88, 'Manajemen Pemasaran', 25, '2025-09-18 06:17:50', '2025-09-18 06:17:50', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` bigint UNSIGNED NOT NULL,
  `name` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `avatar` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(191) COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_login` datetime DEFAULT NULL,
  `email_token` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `verification_code` varchar(6) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_locked` tinyint(1) NOT NULL DEFAULT '0',
  `phone_number` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `birth_date` date DEFAULT NULL,
  `address` text COLLATE utf8mb4_unicode_ci,
  `last_password_change` datetime DEFAULT NULL,
  `twitter_id` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `file_upload` text COLLATE utf8mb4_unicode_ci,
  `wrong_login` tinyint NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `blocked_reason` varchar(191) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `created_by_id` bigint UNSIGNED DEFAULT NULL,
  `last_updated_by_id` bigint UNSIGNED DEFAULT NULL,
  `deleted_by_id` bigint UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `avatar`, `email_verified_at`, `password`, `last_login`, `email_token`, `verification_code`, `is_locked`, `phone_number`, `birth_date`, `address`, `last_password_change`, `twitter_id`, `file_upload`, `wrong_login`, `is_active`, `blocked_reason`, `deleted_at`, `remember_token`, `created_at`, `updated_at`, `created_by_id`, `last_updated_by_id`, `deleted_by_id`) VALUES
(1, 'Hairul Anam Superadmin', 'superadmin@laravel12template.com', NULL, '2021-04-05 21:06:00', '$2y$12$rE5jb8SgijZGkETXSMimjOFTbXAXJCCXNWVqE7nNT2nSgl4LXXRLy', '2025-09-25 15:42:39', NULL, NULL, 1, '6285322778935', '1998-04-08', 'Jember', '2025-09-18 13:17:45', NULL, NULL, 0, 1, NULL, NULL, 'NgyPfOF9quEUy2FL51ApDIRuVEruQ1P6qhbzdgVu70bmyJbRv3XJCyrBvq2X', '2025-09-18 06:17:45', '2025-09-25 08:42:39', 1, NULL, NULL),
(2, 'Hairul Anam Admin', 'admin@laravel12template.com', NULL, '2021-04-05 21:06:00', '$2y$12$yNsWw430./aADwRQHL1pQeU4oy3GAzHkvV.tSuj2XpLDX8nBHhXpe', NULL, NULL, NULL, 0, '6285322778935', '1998-04-08', 'Jember', '2025-09-18 13:17:46', NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:46', '2025-09-18 06:17:46', 1, NULL, NULL),
(3, 'Hairul Anam User', 'user@laravel12template.com', NULL, '2021-04-05 21:06:00', '$2y$12$8y1IMnf1iHIkEkEIVOKG1ecnz6I4vYyqJcqpuARfYuiIDlyuq6XP6', NULL, NULL, NULL, 0, '6285322778935', '1998-04-08', 'Jember', '2025-09-18 13:17:46', NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:46', '2025-09-18 06:17:46', 1, NULL, NULL),
(4, 'Hairul Anam Banker', 'banker@laravel12template.com', NULL, '2021-04-05 21:06:00', '$2y$12$wn3pEjFHAQrS9C2TocT1HOhzg7RwpdHIaAZ25D9ZzUtijONF12UPC', NULL, NULL, NULL, 0, '6285322778935', '1998-04-08', 'Jember', '2025-09-18 13:17:47', NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:47', '2025-09-18 06:17:47', 1, NULL, NULL),
(5, 'Hairul Anam Admin Pendidikan', 'adminpendidikan@laravel12template.com', NULL, '2021-04-05 21:06:00', '$2y$12$W51/HVQ/nQwcr5X5Z2j90utk.RLvndkYHjFoZ4yGUKhSAJM9BiGE6', NULL, NULL, NULL, 0, '6285322778935', '1998-04-08', 'Jember', '2025-09-18 13:17:47', NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:47', '2025-09-18 06:17:47', 1, NULL, NULL),
(6, 'Citra Lestari', 'citra.lestari@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0260 1185 348', '2003-01-19', 'Jr. K.H. Maskur No. 921, Batu 85063, DIY', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50', NULL, NULL, NULL),
(7, 'Budi Santoso', 'budi.santoso@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 303 1504 9804', '2004-01-06', 'Jln. Pelajar Pejuang 45 No. 940, Banda Aceh 82047, Papua', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50', NULL, NULL, NULL),
(8, 'Dewi Anggraini', 'dewi.anggraini@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 23 3521 159', '2005-05-03', 'Gg. Gambang No. 949, Tebing Tinggi 91221, Jatim', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50', NULL, NULL, NULL),
(9, 'Fajar Pratama', 'fajar.pratama@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 718 0144 011', '2004-01-23', 'Gg. Bayam No. 962, Manado 52942, Papua', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50', NULL, NULL, NULL),
(10, 'Kartika Sari', 'kartika.sari@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0508 7511 9343', '2004-03-19', 'Gg. Padma No. 519, Administrasi Jakarta Pusat 59774, Sumsel', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50', NULL, NULL, NULL),
(11, 'Rizki Hidayat', 'rizki.hidayat@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 867 9640 286', '2003-02-10', 'Ki. Dr. Junjunan No. 355, Banjarbaru 99596, Maluku', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50', NULL, NULL, NULL),
(12, 'Siti Aminah', 'siti.aminah@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 346 9653 9240', '2003-12-02', 'Ki. Bata Putih No. 278, Sibolga 84246, DKI', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50', NULL, NULL, NULL),
(13, 'Daffa Maulana', 'daffa.maulana@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0280 4817 4659', '2001-12-10', 'Psr. Yos No. 531, Bitung 56883, Kaltara', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50', NULL, NULL, NULL),
(14, 'Putri Ramadhani', 'putri.ramadhani@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '020 8893 7967', '2001-04-15', 'Gg. Bambu No. 252, Solok 96457, Kaltara', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50', NULL, NULL, NULL),
(15, 'Yoga Prawira', 'yoga.prawira@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0804 880 303', '2007-03-30', 'Gg. Supomo No. 537, Palu 14012, Riau', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50', NULL, NULL, NULL),
(16, 'Wulan Febriani', 'wulan.febriani@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 600 9139 357', '2004-05-21', 'Psr. Basuki No. 121, Palu 40693, Banten', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50', NULL, NULL, NULL),
(17, 'Dimas Nugroho', 'dimas.nugroho@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 24 3444 1057', '2006-08-10', 'Dk. Dahlia No. 492, Denpasar 67700, Banten', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50', NULL, NULL, NULL),
(18, 'Nadia Fitri', 'nadia.fitri@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 470 6693 7604', '2005-12-04', 'Ds. Gardujati No. 694, Cirebon 74551, Sultra', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50', NULL, NULL, NULL),
(19, 'Eko Susanto', 'eko.susanto@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0821 3401 2592', '2001-02-16', 'Dk. Baja No. 208, Tasikmalaya 51014, Babel', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50', NULL, NULL, NULL),
(20, 'Maya Rahayu', 'maya.rahayu@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0583 1532 2214', '2005-09-12', 'Dk. Ekonomi No. 537, Makassar 70569, Jabar', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50', NULL, NULL, NULL),
(21, 'Aditya Wijaya', 'aditya.wijaya@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0439 1127 174', '2002-06-10', 'Jln. Bayam No. 77, Surabaya 56313, Kalsel', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50', NULL, NULL, NULL),
(22, 'Rina Wulandari', 'rina.wulandari@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 701 6529 012', '2003-05-27', 'Gg. Dipenogoro No. 366, Balikpapan 35929, Sumut', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50', NULL, NULL, NULL),
(23, 'Hendra Kurniawan', 'hendra.kurniawan@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 845 1002 214', '2000-10-26', 'Jr. Yos Sudarso No. 1, Banjarmasin 35329, Sulteng', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50', NULL, NULL, NULL),
(24, 'Larasati Dewi', 'larasati.dewi@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '024 2688 503', '2004-05-31', 'Dk. Nangka No. 75, Tebing Tinggi 11944, Jabar', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50', NULL, NULL, NULL),
(25, 'Bayu Saputra', 'bayu.saputra@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 301 3005 5878', '2006-02-07', 'Psr. Bayan No. 422, Cirebon 92427, Maluku', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50', NULL, NULL, NULL),
(26, 'Cindy Audina', 'cindy.audina@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0305 1537 1869', '2007-04-04', 'Jln. Daan No. 673, Samarinda 62664, Maluku', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50', NULL, NULL, NULL),
(27, 'Fahmi Akbar', 'fahmi.akbar@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0635 2667 723', '2004-10-21', 'Ds. Gajah No. 110, Administrasi Jakarta Utara 84154, Kepri', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50', NULL, NULL, NULL),
(28, 'Gina Permata', 'gina.permata@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0901 9444 247', '2007-04-29', 'Jln. Bagis Utama No. 594, Ternate 56039, Jambi', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50', NULL, NULL, NULL),
(29, 'Kevin Sanjaya', 'kevin.sanjaya@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0867 1753 3574', '2003-08-20', 'Ki. Thamrin No. 308, Probolinggo 11685, NTB', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50', NULL, NULL, NULL),
(30, 'Laila Nurmala', 'laila.nurmala@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0395 3488 1915', '2001-09-21', 'Psr. Gotong Royong No. 775, Bau-Bau 84238, Sumsel', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50', NULL, NULL, NULL),
(31, 'Mirza Putra', 'mirza.putra@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 542 2202 460', '2005-03-05', 'Ki. Bakin No. 559, Administrasi Jakarta Pusat 91733, Jateng', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50', NULL, NULL, NULL),
(32, 'Nina Kusuma', 'nina.kusuma@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0783 8441 638', '2006-08-09', 'Jln. Ujung No. 67, Tasikmalaya 60039, Papua', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:50', '2025-09-18 06:17:50', NULL, NULL, NULL),
(33, 'Panca Andika', 'panca.andika@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0211 8033 621', '2004-05-23', 'Gg. Mahakam No. 709, Bandar Lampung 42568, Maluku', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51', NULL, NULL, NULL),
(34, 'Qori Maulida', 'qori.maulida@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0410 0843 163', '2000-12-30', 'Ds. Qrisdoren No. 481, Tangerang Selatan 87147, Bali', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51', NULL, NULL, NULL),
(35, 'Rizky Firmansyah', 'rizky.firmansyah@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0288 9653 9238', '2001-06-02', 'Jln. Asia Afrika No. 328, Bekasi 41366, DIY', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51', NULL, NULL, NULL),
(36, 'Sarah Ayu', 'sarah.ayu@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0351 1311 9062', '2002-08-03', 'Ki. Asia Afrika No. 482, Bima 19920, Sumut', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51', NULL, NULL, NULL),
(37, 'Taufik Rahman', 'taufik.rahman@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0344 1896 464', '2007-01-03', 'Gg. Gatot Subroto No. 679, Pontianak 31303, NTT', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51', NULL, NULL, NULL),
(38, 'Vina Octavia', 'vina.octavia@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0576 9018 4255', '2001-04-13', 'Gg. Labu No. 290, Singkawang 13382, Jambi', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51', NULL, NULL, NULL),
(39, 'Wisnu Aditama', 'wisnu.aditama@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 999 4653 5160', '2003-01-11', 'Ds. Bhayangkara No. 966, Dumai 86984, Bengkulu', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51', NULL, NULL, NULL),
(40, 'Yuni Susanti', 'yuni.susanti@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0312 7644 515', '2001-06-11', 'Gg. Setiabudhi No. 674, Surakarta 86820, Sulteng', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51', NULL, NULL, NULL),
(41, 'Zaki Alfarizi', 'zaki.alfarizi@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 28 9741 920', '2003-08-21', 'Jr. Sam Ratulangi No. 46, Bekasi 19901, NTB', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51', NULL, NULL, NULL),
(42, 'Anisa Putri', 'anisa.putri@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 916 0458 505', '2003-07-14', 'Kpg. Sutarto No. 633, Depok 46562, Kalteng', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51', NULL, NULL, NULL),
(43, 'Dito Kurniawan', 'dito.kurniawan@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0566 2172 041', '2006-11-15', 'Gg. Pacuan Kuda No. 971, Salatiga 71214, Sulbar', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51', NULL, NULL, NULL),
(44, 'Elisa Fitriani', 'elisa.fitriani@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0815 7832 1666', '2003-03-01', 'Dk. Krakatau No. 196, Bengkulu 59481, Papua', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51', NULL, NULL, NULL),
(45, 'Gita Lestari', 'gita.lestari@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 455 2008 9307', '2005-02-06', 'Ds. Salak No. 590, Samarinda 99134, Sulut', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51', NULL, NULL, NULL),
(46, 'Hafiz Maulana', 'hafiz.maulana@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 825 4971 0633', '2005-10-09', 'Kpg. Jend. Sudirman No. 310, Pematangsiantar 41222, Kepri', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51', NULL, NULL, NULL),
(47, 'Indah Sari', 'indah.sari@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 417 9090 180', '2005-12-02', 'Kpg. Juanda No. 306, Cilegon 53763, Riau', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51', NULL, NULL, NULL),
(48, 'Joko Wicaksono', 'joko.wicaksono@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 250 1697 7696', '2002-09-26', 'Ds. Agus Salim No. 230, Semarang 97380, Riau', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51', NULL, NULL, NULL),
(49, 'Kiki Amalia', 'kiki.amalia@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0698 8824 430', '2003-06-15', 'Dk. Casablanca No. 665, Semarang 91519, Sumbar', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51', NULL, NULL, NULL),
(50, 'Luthfi Adnan', 'luthfi.adnan@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0828 5862 124', '2001-11-25', 'Gg. Cikutra Barat No. 745, Tangerang 83587, Sulteng', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51', NULL, NULL, NULL),
(51, 'Mita Rahmawati', 'mita.rahmawati@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 838 689 874', '2006-02-11', 'Ki. Abdul Rahmat No. 804, Semarang 13124, Jabar', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51', NULL, NULL, NULL),
(52, 'Nova Susanti', 'nova.susanti@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 733 8629 817', '2004-05-22', 'Jr. Gading No. 820, Jayapura 61217, Bali', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51', NULL, NULL, NULL),
(53, 'Oki Permana', 'oki.permana@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 24 2172 9550', '2004-04-01', 'Dk. Nanas No. 892, Metro 99228, Maluku', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51', NULL, NULL, NULL),
(54, 'Putra Aditya', 'putra.aditya@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 850 2453 5181', '2002-04-09', 'Jr. Thamrin No. 198, Lhokseumawe 14613, Jabar', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51', NULL, NULL, NULL),
(55, 'Rani Amelia', 'rani.amelia@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0932 2786 9498', '2006-01-20', 'Kpg. Achmad No. 379, Medan 22159, Sumut', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51', NULL, NULL, NULL),
(56, 'Rian Kusuma', 'rian.kusuma@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0621 0643 6471', '2003-10-02', 'Dk. Zamrud No. 548, Langsa 53292, Sulut', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51', NULL, NULL, NULL),
(57, 'Silvi Nuraini', 'silvi.nuraini@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0299 5297 7561', '2001-07-21', 'Jr. Dipenogoro No. 125, Banjarmasin 78819, Kalteng', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51', NULL, NULL, NULL),
(58, 'Toni Setiawan', 'toni.setiawan@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0794 8355 687', '2007-04-01', 'Psr. Raden No. 702, Langsa 27710, Kaltara', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51', NULL, NULL, NULL),
(59, 'Ulfa Damayanti', 'ulfa.damayanti@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 514 7240 247', '2004-05-19', 'Jln. Padma No. 355, Palu 65125, Bengkulu', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51', NULL, NULL, NULL),
(60, 'Vicky Maulana', 'vicky.maulana@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 528 4665 462', '2003-08-11', 'Dk. Sampangan No. 76, Cimahi 40748, Aceh', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51', NULL, NULL, NULL),
(61, 'Winda Septiani', 'winda.septiani@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0825 0342 874', '2002-11-06', 'Psr. Basoka Raya No. 644, Pasuruan 86075, Gorontalo', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51', NULL, NULL, NULL),
(62, 'Yudha Wijaya', 'yudha.wijaya@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0668 2487 5289', '2004-10-27', 'Jr. Suniaraja No. 787, Banda Aceh 99089, Malut', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51', NULL, NULL, NULL),
(63, 'Zahra Permata', 'zahra.permata@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0975 7342 1633', '2004-06-10', 'Jln. Banceng Pondok No. 922, Banjarmasin 28556, Kaltim', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51', NULL, NULL, NULL),
(64, 'Abdi Negara', 'abdi.negara@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 611 6737 6454', '2003-01-21', 'Ds. Ekonomi No. 358, Tebing Tinggi 76491, Pabar', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51', NULL, NULL, NULL),
(65, 'Bella Ayu', 'bella.ayu@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0667 8138 0723', '2006-03-01', 'Psr. Sutarjo No. 903, Kendari 40730, Malut', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51', NULL, NULL, NULL),
(66, 'Candra Firmansyah', 'candra.firmansyah@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 392 7130 515', '2003-07-15', 'Ds. Bagis Utama No. 945, Payakumbuh 10774, Gorontalo', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51', NULL, NULL, NULL),
(67, 'Dina Wulandari', 'dina.wulandari@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0466 6524 728', '2007-07-01', 'Jr. Warga No. 954, Pasuruan 11113, NTT', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51', NULL, NULL, NULL),
(68, 'Eka Saputra', 'eka.saputra@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 28 6272 189', '2000-10-22', 'Kpg. Badak No. 633, Palu 75387, Sulut', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51', NULL, NULL, NULL),
(69, 'Fitriani', 'fitriani@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 589 6043 2245', '2002-05-07', 'Ds. Haji No. 682, Padangsidempuan 89932, Kaltim', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51', NULL, NULL, NULL),
(70, 'Galih Ramadhan', 'galih.ramadhan@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 805 8196 455', '2004-07-09', 'Dk. Raden No. 136, Administrasi Jakarta Selatan 32817, Maluku', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:51', '2025-09-18 06:17:51', NULL, NULL, NULL),
(71, 'Hani Pratiwi', 'hani.pratiwi@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 447 4783 288', '2002-09-28', 'Ki. Pasirkoja No. 23, Mataram 39259, Sulsel', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52', NULL, NULL, NULL),
(72, 'Iqbal Fadillah', 'iqbal.fadillah@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0961 1094 8324', '2004-05-26', 'Ki. Baha No. 782, Surakarta 12112, Gorontalo', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52', NULL, NULL, NULL),
(73, 'Jessica Tan', 'jessica.tan@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0223 1591 797', '2001-11-17', 'Psr. Orang No. 160, Banjarmasin 65257, Sulut', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52', NULL, NULL, NULL),
(74, 'Kurniawan', 'kurniawan@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 471 5128 9869', '2004-07-04', 'Gg. Juanda No. 217, Madiun 48560, Bengkulu', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52', NULL, NULL, NULL),
(75, 'Lia Aprilia', 'lia.aprilia@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 381 5351 017', '2004-05-04', 'Psr. Villa No. 444, Padangpanjang 37370, Sumsel', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52', NULL, NULL, NULL),
(76, 'Maulana Siddiq', 'maulana.siddiq@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 429 8973 5342', '2001-07-07', 'Kpg. Haji No. 35, Bitung 61085, Jambi', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52', NULL, NULL, NULL),
(77, 'Nurfadillah', 'nurfadillah@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '022 2560 693', '2005-09-28', 'Jln. W.R. Supratman No. 929, Palembang 64750, Bengkulu', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52', NULL, NULL, NULL),
(78, 'Oscar Pratama', 'oscar.pratama@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0745 6980 462', '2003-07-17', 'Kpg. Bakau Griya Utama No. 505, Pagar Alam 54093, Kalsel', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52', NULL, NULL, NULL),
(79, 'Peni Wulandari', 'peni.wulandari@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 686 7322 8791', '2001-01-04', 'Psr. Kyai Mojo No. 649, Bengkulu 39471, Banten', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52', NULL, NULL, NULL),
(80, 'Rizka Amelia', 'rizka.amelia@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0853 802 258', '2005-10-23', 'Ds. Basuki Rahmat  No. 216, Administrasi Jakarta Selatan 80079, Sulbar', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52', NULL, NULL, NULL),
(81, 'Septian Haryadi', 'septian.haryadi@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 960 0842 227', '2005-05-12', 'Psr. Taman No. 667, Pariaman 30631, Sultra', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52', NULL, NULL, NULL),
(82, 'Tiara Andini', 'tiara.andini@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0841 870 589', '2004-04-23', 'Dk. Dago No. 27, Tarakan 70992, Babel', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52', NULL, NULL, NULL),
(83, 'Umar Dzakwan', 'umar.dzakwan@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 893 3186 443', '2006-10-04', 'Dk. Sadang Serang No. 207, Surabaya 23531, Sumut', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52', NULL, NULL, NULL),
(84, 'Vina Rizky', 'vina.rizky@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0385 5895 710', '2007-03-04', 'Gg. Rajawali Timur No. 381, Batu 35821, DKI', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52', NULL, NULL, NULL),
(85, 'Wahyu Syahputra', 'wahyu.syahputra@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0927 0667 748', '2004-09-08', 'Kpg. Peta No. 955, Parepare 39559, Sultra', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52', NULL, NULL, NULL),
(86, 'Yusuf Maulana', 'yusuf.maulana@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0781 6525 021', '2001-12-28', 'Jln. Soekarno Hatta No. 229, Palembang 10619, Sulut', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52', NULL, NULL, NULL),
(87, 'Zara Faradila', 'zara.faradila@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0629 8420 6417', '2006-09-11', 'Jr. Krakatau No. 674, Samarinda 94185, Babel', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52', NULL, NULL, NULL),
(88, 'Ali Murtado', 'ali.murtado@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 28 5140 0277', '2007-06-02', 'Dk. Sudiarto No. 303, Tebing Tinggi 45044, Gorontalo', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52', NULL, NULL, NULL),
(89, 'Bella Salsabila', 'bella.salsabila@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0545 7692 412', '2002-04-16', 'Ki. Bass No. 642, Manado 37126, Riau', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52', NULL, NULL, NULL),
(90, 'Cahya Ramadhani', 'cahya.ramadhani@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0705 5423 290', '2006-08-16', 'Ds. Gajah No. 446, Palembang 51230, Pabar', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52', NULL, NULL, NULL),
(91, 'Danu Prasetyo', 'danu.prasetyo@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 336 9323 6379', '2004-07-08', 'Jr. Zamrud No. 860, Balikpapan 65099, DKI', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52', NULL, NULL, NULL),
(92, 'Erica Putri', 'erica.putri@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 561 5681 742', '2004-01-19', 'Ds. Jend. A. Yani No. 657, Sabang 77292, Pabar', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52', NULL, NULL, NULL),
(93, 'Gilang Mahendra', 'gilang.mahendra@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 927 0258 457', '2002-09-11', 'Ds. Gambang No. 105, Tidore Kepulauan 80205, Banten', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52', NULL, NULL, NULL),
(94, 'Hana Safira', 'hana.safira@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0877 556 793', '2005-05-04', 'Jln. Badak No. 275, Langsa 17918, Kepri', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52', NULL, NULL, NULL),
(95, 'Irfan Hakim', 'irfan.hakim@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0354 2522 052', '2006-02-16', 'Psr. Rumah Sakit No. 805, Blitar 74563, Kalteng', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52', NULL, NULL, NULL),
(96, 'Jihan Nabila', 'jihan.nabila@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0938 6722 4753', '2005-05-18', 'Jr. Imam Bonjol No. 10, Administrasi Jakarta Barat 18851, Kaltara', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52', NULL, NULL, NULL),
(97, 'Kevin Pratama', 'kevin.pratama@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 729 5794 4727', '2004-07-14', 'Psr. Cut Nyak Dien No. 889, Administrasi Jakarta Barat 57272, Bengkulu', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52', NULL, NULL, NULL),
(98, 'Lia Fitri', 'lia.fitri@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0533 6083 293', '2002-04-12', 'Ki. Yap Tjwan Bing No. 884, Pontianak 49078, Sumsel', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52', NULL, NULL, NULL),
(99, 'Mochammad Alif', 'mochammad.alif@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0707 7914 514', '2002-04-28', 'Jln. Banceng Pondok No. 232, Cirebon 38552, Kaltim', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52', NULL, NULL, NULL),
(100, 'Naila Zahra', 'naila.zahra@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 29 3975 351', '2005-09-17', 'Dk. Ters. Pasir Koja No. 719, Kupang 44980, Bali', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52', NULL, NULL, NULL),
(101, 'Ojan Maulana', 'ojan.maulana@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 773 6431 454', '2001-11-30', 'Kpg. Bara Tambar No. 255, Sukabumi 33354, Jabar', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52', NULL, NULL, NULL),
(102, 'Putri Lestari', 'putri.lestari@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0930 0408 490', '2006-03-22', 'Gg. Rumah Sakit No. 183, Kotamobagu 25118, Sumut', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52', NULL, NULL, NULL),
(103, 'Rizki Febrian', 'rizki.febrian@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0847 9802 8152', '2005-08-09', 'Ds. Antapani Lama No. 323, Surabaya 91331, Sumsel', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52', NULL, NULL, NULL),
(104, 'Santi Agustina', 'santi.agustina@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0873 2289 4997', '2002-09-06', 'Ki. Raya Ujungberung No. 130, Probolinggo 39697, Sumsel', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52', NULL, NULL, NULL),
(105, 'Teddy Wijaya', 'teddy.wijaya@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 836 6969 001', '2007-05-21', 'Ds. Casablanca No. 221, Bandung 46981, Kaltim', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:52', '2025-09-18 06:17:52', NULL, NULL, NULL),
(106, 'Andi Gunawan', 'andi.gunawan@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0895 594 641', '2003-02-05', 'Ki. Ters. Pasir Koja No. 347, Sabang 71544, Kalteng', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53', NULL, NULL, NULL),
(107, 'Bunga Citra', 'bunga.citra@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0213 2771 1654', '2002-02-09', 'Gg. Baik No. 704, Makassar 80015, Kepri', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53', NULL, NULL, NULL),
(108, 'Darmawan', 'darmawan@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 210 9818 4159', '2006-03-31', 'Kpg. Sudirman No. 998, Bekasi 19722, Maluku', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53', NULL, NULL, NULL),
(109, 'Elisa Fitri', 'elisa.fitri@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0946 2884 7024', '2007-08-27', 'Jln. Cihampelas No. 478, Sorong 76266, Sulteng', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53', NULL, NULL, NULL),
(110, 'Fahri Hidayat', 'fahri.hidayat@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0633 0919 9716', '2003-03-08', 'Ds. Jamika No. 199, Prabumulih 42568, Malut', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53', NULL, NULL, NULL),
(111, 'Gita Kirana', 'gita.kirana@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0518 8585 678', '2006-11-13', 'Jln. Basuki No. 809, Binjai 33080, Sulsel', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53', NULL, NULL, NULL),
(112, 'Hadi Pratama', 'hadi.pratama@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0742 5900 240', '2004-01-28', 'Jr. Nanas No. 943, Salatiga 19867, Aceh', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53', NULL, NULL, NULL),
(113, 'Ira Puspita', 'ira.puspita@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 848 5603 230', '2006-10-21', 'Jr. Kali No. 598, Cimahi 58364, Jambi', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53', NULL, NULL, NULL),
(114, 'Joni Pratama', 'joni.pratama@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 601 6255 9049', '2007-02-25', 'Psr. Casablanca No. 307, Manado 95280, Kalteng', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53', NULL, NULL, NULL),
(115, 'Lina Agustina', 'lina.agustina@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 819 4642 768', '2002-06-13', 'Psr. Bazuka Raya No. 539, Malang 62432, Sumbar', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53', NULL, NULL, NULL),
(116, 'Marwan Efendi', 'marwan.efendi@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0980 8442 636', '2002-03-31', 'Jr. Moch. Ramdan No. 348, Solok 38589, NTB', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53', NULL, NULL, NULL),
(117, 'Nia Ramadhani', 'nia.ramadhani@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0901 0761 283', '2002-11-28', 'Ki. Jaksa No. 204, Padangpanjang 15393, DKI', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53', NULL, NULL, NULL),
(118, 'Panji Saputra', 'panji.saputra@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 664 4177 1217', '2001-07-29', 'Kpg. B.Agam 1 No. 386, Depok 19077, Kepri', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53', NULL, NULL, NULL),
(119, 'Rina Lestari', 'rina.lestari@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 442 1684 566', '2002-06-27', 'Gg. Jamika No. 371, Cimahi 47695, Bengkulu', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53', NULL, NULL, NULL),
(120, 'Sinta Dewi', 'sinta.dewi@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 301 1175 778', '2003-05-17', 'Jln. S. Parman No. 88, Tanjung Pinang 27205, Jateng', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53', NULL, NULL, NULL),
(121, 'Tito Arianto', 'tito.arianto@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0809 6870 7487', '2005-04-08', 'Jr. Zamrud No. 296, Bukittinggi 91583, Bali', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53', NULL, NULL, NULL),
(122, 'Umi Farida', 'umi.farida@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 368 5265 551', '2006-11-29', 'Kpg. Sutarto No. 366, Pagar Alam 41069, Sulsel', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53', NULL, NULL, NULL),
(123, 'Wahyu Pratama', 'wahyu.pratama@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0989 5095 442', '2006-12-26', 'Gg. Ronggowarsito No. 877, Pangkal Pinang 20643, Jatim', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53', NULL, NULL, NULL),
(124, 'Yulia Safitri', 'yulia.safitri@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0915 0044 956', '2002-02-23', 'Kpg. Sutarto No. 988, Padang 56652, Sulut', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53', NULL, NULL, NULL),
(125, 'Zidan Maulana', 'zidan.maulana@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '026 6887 3296', '2004-10-08', 'Psr. Bakit  No. 94, Kotamobagu 34862, Kalsel', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53', NULL, NULL, NULL),
(126, 'Agus Setiawan', 'agus.setiawan@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 863 3127 9938', '2005-10-02', 'Ds. Taman No. 949, Samarinda 98903, DKI', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53', NULL, NULL, NULL),
(127, 'Bella Putri', 'bella.putri@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 301 0586 018', '2001-03-30', 'Gg. Bara Tambar No. 277, Samarinda 87659, Sultra', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53', NULL, NULL, NULL),
(128, 'Cahya Puspita', 'cahya.puspita@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 620 3364 435', '2005-12-21', 'Gg. Cikutra Timur No. 973, Lubuklinggau 72698, Sumut', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53', NULL, NULL, NULL),
(129, 'Diki Hidayat', 'diki.hidayat@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 249 0748 8896', '2006-11-11', 'Kpg. K.H. Maskur No. 891, Dumai 97712, Jambi', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53', NULL, NULL, NULL),
(130, 'Evi Damayanti', 'evi.damayanti@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 619 4309 242', '2005-06-24', 'Psr. Baiduri No. 904, Serang 90890, NTB', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53', NULL, NULL, NULL),
(131, 'Fikri Ramadhan', 'fikri.ramadhan@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 987 9461 828', '2007-01-12', 'Gg. Salatiga No. 231, Bitung 78059, Pabar', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53', NULL, NULL, NULL),
(132, 'Gita Anggraini', 'gita.anggraini@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 363 7455 668', '2000-12-19', 'Dk. Tubagus Ismail No. 361, Tarakan 11774, Sumbar', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53', NULL, NULL, NULL),
(133, 'Hafiz Ridwan', 'hafiz.ridwan@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '023 4088 506', '2004-05-23', 'Ds. Qrisdoren No. 924, Tanjungbalai 58569, Kalteng', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53', NULL, NULL, NULL),
(134, 'Irma Sari', 'irma.sari@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0755 2652 749', '2005-09-18', 'Jln. Bahagia No. 221, Denpasar 90703, DKI', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53', NULL, NULL, NULL),
(135, 'Joko Susilo', 'joko.susilo@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0963 0281 939', '2006-04-30', 'Ki. Abdul Rahmat No. 268, Surakarta 26968, Kaltim', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53', NULL, NULL, NULL),
(136, 'Lia Fitriani', 'lia.fitriani@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 707 7226 1582', '2005-06-28', 'Ki. Aceh No. 229, Banjarbaru 42443, Kepri', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53', NULL, NULL, NULL),
(137, 'Muhammad Iqbal', 'muhammad.iqbal@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0413 7013 9899', '2007-08-31', 'Psr. Salatiga No. 100, Kupang 90293, NTT', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53', NULL, NULL, NULL),
(138, 'Nida Farhanah', 'nida.farhanah@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0821 2785 3615', '2006-10-17', 'Kpg. Mahakam No. 681, Pekalongan 15589, Kalbar', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53', NULL, NULL, NULL),
(139, 'Oki Saputra', 'oki.saputra@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0517 6458 7963', '2005-07-10', 'Jr. Baing No. 314, Bandung 59824, Bali', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53', NULL, NULL, NULL),
(140, 'Puput Indah', 'puput.indah@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0780 6527 5369', '2004-06-17', 'Jr. Sudirman No. 878, Kupang 42271, Bengkulu', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53', NULL, NULL, NULL),
(141, 'Rendy Maulana', 'rendy.maulana@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 886 9197 676', '2003-05-18', 'Kpg. Wahid No. 904, Serang 13824, Sumbar', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:53', '2025-09-18 06:17:53', NULL, NULL, NULL),
(142, 'Shinta Dewi', 'shinta.dewi@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0618 7559 0012', '2002-06-21', 'Ds. Wora Wari No. 543, Sawahlunto 25715, Riau', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54', NULL, NULL, NULL),
(143, 'Tegar Yudha', 'tegar.yudha@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0340 7170 225', '2006-02-27', 'Jln. Honggowongso No. 189, Padangpanjang 10188, Jateng', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54', NULL, NULL, NULL),
(144, 'Uli Nurul', 'uli.nurul@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 920 1336 0352', '2002-04-14', 'Dk. Yosodipuro No. 168, Administrasi Jakarta Utara 47725, Babel', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54', NULL, NULL, NULL),
(145, 'Vicky Wibisono', 'vicky.wibisono@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0753 8582 4068', '2007-05-14', 'Gg. Dr. Junjunan No. 770, Manado 69503, Jatim', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54', NULL, NULL, NULL),
(146, 'Winda Pratama', 'winda.pratama@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 524 0441 6091', '2000-11-25', 'Jln. Madiun No. 136, Subulussalam 78384, Banten', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54', NULL, NULL, NULL),
(147, 'Yoga Prayoga', 'yoga.prayoga@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0371 8292 6381', '2004-07-27', 'Ds. Haji No. 728, Palopo 65058, Aceh', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54', NULL, NULL, NULL),
(148, 'Zahra Salsabila', 'zahra.salsabila@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 418 1476 706', '2004-09-20', 'Jln. Bak Air No. 619, Tarakan 49398, Pabar', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54', NULL, NULL, NULL);
INSERT INTO `users` (`id`, `name`, `email`, `avatar`, `email_verified_at`, `password`, `last_login`, `email_token`, `verification_code`, `is_locked`, `phone_number`, `birth_date`, `address`, `last_password_change`, `twitter_id`, `file_upload`, `wrong_login`, `is_active`, `blocked_reason`, `deleted_at`, `remember_token`, `created_at`, `updated_at`, `created_by_id`, `last_updated_by_id`, `deleted_by_id`) VALUES
(149, 'Afifuddin', 'afifuddin@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0218 7490 8581', '2005-10-28', 'Jr. Ronggowarsito No. 549, Metro 79895, Bengkulu', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54', NULL, NULL, NULL),
(150, 'Bunga Amelia', 'bunga.amelia@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0465 4916 7010', '2007-05-27', 'Ds. Abdul. Muis No. 410, Pasuruan 70819, Lampung', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54', NULL, NULL, NULL),
(151, 'Dede Rahmat', 'dede.rahmat@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0805 4407 451', '2006-09-04', 'Dk. Bank Dagang Negara No. 104, Solok 45301, Kaltim', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54', NULL, NULL, NULL),
(152, 'Eka Wibowo', 'eka.wibowo@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 906 5949 9904', '2005-07-19', 'Psr. PHH. Mustofa No. 552, Tanjungbalai 18034, Bengkulu', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54', NULL, NULL, NULL),
(153, 'Fira Laila', 'fira.laila@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0451 9103 457', '2004-08-20', 'Jr. Cikapayang No. 485, Bitung 92592, Papua', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54', NULL, NULL, NULL),
(154, 'Galuh Kusuma', 'galuh.kusuma@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0546 6306 290', '2005-11-30', 'Gg. Adisucipto No. 330, Palangka Raya 30073, Sulut', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54', NULL, NULL, NULL),
(155, 'Hafiza Annisa', 'hafiza.annisa@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 806 402 565', '2001-07-12', 'Gg. Kebonjati No. 460, Administrasi Jakarta Barat 67584, Jabar', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54', NULL, NULL, NULL),
(156, 'Irfan Nugroho', 'irfan.nugroho@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 440 6560 3550', '2002-03-21', 'Kpg. Sukajadi No. 545, Samarinda 36359, Gorontalo', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54', NULL, NULL, NULL),
(157, 'Jihan Putri', 'jihan.putri@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 269 7646 369', '2007-07-08', 'Jr. Jend. Sudirman No. 892, Administrasi Jakarta Barat 17645, Sulteng', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54', NULL, NULL, NULL),
(158, 'Krisna Saputra', 'krisna.saputra@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 378 8850 5566', '2007-01-26', 'Jln. Bak Mandi No. 194, Cilegon 10999, NTT', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54', NULL, NULL, NULL),
(159, 'Lia Kusuma', 'lia.kusuma@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0760 4878 598', '2003-12-21', 'Gg. Untung Suropati No. 618, Administrasi Jakarta Utara 56863, DKI', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54', NULL, NULL, NULL),
(160, 'Mega Lestari', 'mega.lestari@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0985 5435 395', '2003-04-19', 'Kpg. Kalimalang No. 305, Palangka Raya 65952, Babel', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54', NULL, NULL, NULL),
(161, 'Naufal Andika', 'naufal.andika@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 371 4150 5299', '2005-10-14', 'Kpg. Camar No. 247, Tasikmalaya 24395, Kaltim', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54', NULL, NULL, NULL),
(162, 'Putri Maharani', 'putri.maharani@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 814 6813 158', '2002-03-31', 'Ki. Suniaraja No. 81, Tanjungbalai 32630, Gorontalo', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54', NULL, NULL, NULL),
(163, 'Ridwan Setiadi', 'ridwan.setiadi@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 618 3888 5429', '2003-02-05', 'Kpg. Cikutra Timur No. 17, Medan 75665, Sultra', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54', NULL, NULL, NULL),
(164, 'Salsabila Fitri', 'salsabila.fitri@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 315 9618 959', '2005-08-24', 'Psr. Gedebage Selatan No. 852, Bekasi 13815, Bengkulu', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54', NULL, NULL, NULL),
(165, 'Tommy Syahputra', 'tommy.syahputra@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 518 9591 1448', '2001-12-29', 'Dk. Jambu No. 491, Lhokseumawe 86819, Maluku', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54', NULL, NULL, NULL),
(166, 'Umi Laila', 'umi.laila@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0702 1636 9973', '2002-01-09', 'Dk. Suryo Pranoto No. 961, Kediri 53225, DIY', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54', NULL, NULL, NULL),
(167, 'Vian Pratama', 'vian.pratama@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 423 8060 650', '2004-06-06', 'Jr. Babadak No. 637, Tual 68062, Kalbar', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54', NULL, NULL, NULL),
(168, 'Widi Astuti', 'widi.astuti@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 678 4729 1477', '2004-05-30', 'Ds. Kiaracondong No. 172, Pasuruan 33089, Malut', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54', NULL, NULL, NULL),
(169, 'Yuda Wirawan', 'yuda.wirawan@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0912 2617 106', '2002-02-09', 'Ki. Baja No. 369, Sorong 68703, Banten', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54', NULL, NULL, NULL),
(170, 'Zaki Haryanto', 'zaki.haryanto@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 29 1429 876', '2003-10-22', 'Dk. Jend. A. Yani No. 49, Pekalongan 93183, Aceh', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54', NULL, NULL, NULL),
(171, 'Andi Saputra', 'andi.saputra@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0403 5579 688', '2004-10-05', 'Jln. Bakau No. 878, Bitung 74889, Bengkulu', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54', NULL, NULL, NULL),
(172, 'Bintang Aditama', 'bintang.aditama@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 363 0189 371', '2001-10-05', 'Ds. Tubagus Ismail No. 481, Palangka Raya 69957, Pabar', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54', NULL, NULL, NULL),
(173, 'Cahya Fitriani', 'cahya.fitriani@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 861 8190 895', '2004-02-28', 'Ds. Kusmanto No. 500, Sabang 88605, NTT', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54', NULL, NULL, NULL),
(174, 'Dina Pratiwi', 'dina.pratiwi@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 266 9647 930', '2004-01-16', 'Gg. Baabur Royan No. 574, Cirebon 50949, Sumsel', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54', NULL, NULL, NULL),
(175, 'Edo Wicaksono', 'edo.wicaksono@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0921 9879 9292', '2006-08-11', 'Jr. Abdul Rahmat No. 427, Serang 58572, Sulbar', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54', NULL, NULL, NULL),
(176, 'Fikri Maulana', 'fikri.maulana@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0317 3510 890', '2005-01-22', 'Kpg. Imam No. 979, Tanjung Pinang 89105, Banten', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54', NULL, NULL, NULL),
(179, 'Icha Fauziah', 'icha.fauziah@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0762 2932 2886', '2002-05-26', 'Gg. Ir. H. Juanda No. 336, Palangka Raya 46440, Kepri', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54', NULL, NULL, NULL),
(180, 'Junaidi Arifin', 'junaidi.arifin@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0829 3809 841', '2003-05-31', 'Dk. Jakarta No. 104, Bandung 69621, Sumut', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54', NULL, NULL, NULL),
(181, 'Kirana Safitri', 'kirana.safitri@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0371 1282 607', '2005-12-26', 'Jln. Kali No. 132, Tebing Tinggi 64420, Bengkulu', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54', NULL, NULL, NULL),
(182, 'Lutfi Kurniawan', 'lutfi.kurniawan@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 447 1358 9830', '2002-05-19', 'Dk. Abdul. Muis No. 738, Palangka Raya 29597, Jabar', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54', NULL, NULL, NULL),
(183, 'Mira Handayani', 'mira.handayani@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 916 3607 0249', '2001-07-01', 'Jln. Babadak No. 600, Probolinggo 36788, Sumsel', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54', NULL, NULL, NULL),
(184, 'Nanda Permana', 'nanda.permana@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0238 3971 1446', '2004-08-13', 'Gg. Reksoninten No. 216, Jayapura 83096, Maluku', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54', NULL, NULL, NULL),
(185, 'Oktavia Sari', 'oktavia.sari@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0862 0271 680', '2004-08-25', 'Jln. Basudewo No. 187, Mataram 19558, Kepri', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54', NULL, NULL, NULL),
(186, 'Pandu Wibowo', 'pandu.wibowo@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 962 0769 2475', '2006-09-19', 'Gg. Hayam Wuruk No. 96, Gorontalo 15384, Bali', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54', NULL, NULL, NULL),
(187, 'Rani Agustin', 'rani.agustin@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 573 0584 7464', '2006-03-02', 'Gg. Kiaracondong No. 904, Tarakan 82561, Sulbar', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54', NULL, NULL, NULL),
(188, 'Rio Aditya', 'rio.aditya@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0919 8969 244', '2002-06-23', 'Jln. Basket No. 627, Sibolga 87845, Bengkulu', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54', NULL, NULL, NULL),
(189, 'Selly Wulandari', 'selly.wulandari@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0399 9303 182', '2005-09-21', 'Dk. Flores No. 68, Tarakan 56066, Papua', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:54', '2025-09-18 06:17:54', NULL, NULL, NULL),
(190, 'Taufiq Nurrohman', 'taufiq.nurrohman@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0486 6748 641', '2007-01-21', 'Gg. Bagas Pati No. 636, Bukittinggi 74383, Kaltim', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL, NULL),
(191, 'Ulfa Sari', 'ulfa.sari@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 618 3195 277', '2001-07-23', 'Gg. Kebonjati No. 567, Salatiga 89853, Kalteng', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL, NULL),
(192, 'Viktor Halim', 'viktor.halim@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 314 6302 3509', '2002-04-27', 'Jln. Yap Tjwan Bing No. 195, Tanjung Pinang 48961, Sumut', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL, NULL),
(193, 'Wulan Lestari', 'wulan.lestari@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0224 3236 702', '2006-09-21', 'Dk. Babah No. 52, Langsa 28284, DIY', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL, NULL),
(194, 'Yanto Firmansyah', 'yanto.firmansyah@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0944 8315 7809', '2001-06-17', 'Dk. Pahlawan No. 798, Pematangsiantar 27758, Bengkulu', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL, NULL),
(195, 'Zia Salsabila', 'zia.salsabila@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0912 0028 908', '2001-01-15', 'Psr. Gardujati No. 7, Balikpapan 32404, Kalteng', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL, NULL),
(196, 'Ahmad Rizky', 'ahmad.rizky@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0819 5454 9726', '2006-05-03', 'Jr. Astana Anyar No. 357, Sukabumi 67457, Sulteng', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL, NULL),
(197, 'Bella Febriani', 'bella.febriani@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 337 7298 3697', '2005-12-19', 'Kpg. Qrisdoren No. 301, Banjar 12543, Kalteng', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL, NULL),
(198, 'Cahyo Setiawan', 'cahyo.setiawan@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0682 1280 8355', '2004-12-02', 'Kpg. Suryo Pranoto No. 438, Administrasi Jakarta Utara 25485, Aceh', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL, NULL),
(199, 'Dani Pratama', 'dani.pratama@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0723 2846 866', '2002-11-03', 'Jln. Villa No. 508, Singkawang 43037, Sulbar', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL, NULL),
(200, 'Eka Nuraini', 'eka.nuraini@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 385 8437 1553', '2001-01-12', 'Gg. Kiaracondong No. 316, Mojokerto 26304, Jabar', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL, NULL),
(201, 'Fajar Maulana', 'fajar.maulana@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 825 9036 3686', '2005-05-06', 'Ki. Wahidin Sudirohusodo No. 591, Palopo 88785, Banten', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL, NULL),
(202, 'Gina Fitriani', 'gina.fitriani@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0875 864 990', '2005-03-21', 'Ds. Babakan No. 641, Probolinggo 87123, Jambi', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL, NULL),
(203, 'Hadi Wijaya', 'hadi.wijaya@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 798 4929 424', '2003-06-02', 'Gg. Baranang No. 333, Denpasar 78917, Papua', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL, NULL),
(204, 'Inka Pratiwi', 'inka.pratiwi@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 29 2772 3141', '2001-08-03', 'Psr. Madrasah No. 547, Tual 50745, Pabar', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL, NULL),
(205, 'Joko Susanto', 'joko.susanto@univ.ac.id', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 336 2178 4115', '2004-08-15', 'Jr. R.M. Said No. 321, Lubuklinggau 13026, Sulut', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL, NULL),
(206, 'Ross Rowe', 'lleuschke@example.org', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0633 1938 9157', '1979-03-14', 'Psr. Labu No. 984, Pagar Alam 29522, Sulbar', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL, NULL),
(207, 'Lyric Waelchi', 'kschoen@example.com', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0509 9587 605', '1991-05-09', 'Ki. Mahakam No. 838, Administrasi Jakarta Timur 35510, Babel', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL, NULL),
(208, 'Lafayette Jaskolski Sr.', 'hertha.borer@example.org', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0558 4540 5251', '1996-09-01', 'Jr. Reksoninten No. 617, Singkawang 59415, Maluku', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL, NULL),
(209, 'Arno Kirlin', 'smith.domenic@example.net', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0612 8534 576', '1980-12-02', 'Jr. Lumban Tobing No. 55, Bandung 67215, Aceh', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL, NULL),
(210, 'Shirley Thiel V', 'sebastian02@example.com', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 288 8768 9160', '1976-06-10', 'Gg. Otto No. 880, Pontianak 43167, NTT', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL, NULL),
(211, 'Mariela Dooley', 'xhartmann@example.net', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0792 5117 738', '1990-02-18', 'Ki. Basuki Rahmat  No. 862, Tangerang 40639, Maluku', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL, NULL),
(212, 'Austen McCullough', 'robert46@example.org', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 871 450 697', '1975-11-26', 'Gg. Abdul Rahmat No. 603, Pasuruan 93904, Sumbar', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL, NULL),
(213, 'Mr. Misael Doyle', 'sallie.nader@example.org', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 388 5798 6432', '1990-02-24', 'Ds. Bank Dagang Negara No. 817, Parepare 13203, Bali', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL, NULL),
(214, 'Queenie Hauck Jr.', 'gilberto04@example.net', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 357 5582 2736', '1990-04-13', 'Ki. Asia Afrika No. 702, Surabaya 80444, Sumbar', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL, NULL),
(215, 'Brielle Dibbert', 'trenton37@example.org', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0235 6299 9609', '1993-06-08', 'Jr. Madrasah No. 2, Tanjungbalai 61319, Kepri', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL, NULL),
(216, 'Ethan Brakus', 'ned.kemmer@example.com', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0649 9853 1861', '1986-05-29', 'Jr. Dipenogoro No. 223, Solok 90786, NTT', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL, NULL),
(217, 'Miss Abigail Barrows II', 'jmckenzie@example.com', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 813 6410 0577', '1980-11-06', 'Psr. Gajah No. 261, Tegal 98143, DIY', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL, NULL),
(218, 'Katharina Runolfsson', 'perry78@example.com', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0873 1718 346', '1978-03-14', 'Kpg. Tentara Pelajar No. 141, Prabumulih 35076, NTB', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL, NULL),
(219, 'Alicia Baumbach', 'malika59@example.com', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 913 6582 160', '1977-08-26', 'Gg. Haji No. 981, Bogor 57090, Jateng', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL, NULL),
(220, 'Gardner Nicolas', 'zula.ziemann@example.com', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 975 4123 755', '1988-05-31', 'Psr. Abdul Muis No. 571, Pekanbaru 43453, NTT', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL, NULL),
(221, 'Cyrus Wiza', 'robel.elisha@example.org', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 836 649 603', '2000-07-17', 'Ki. Kebangkitan Nasional No. 475, Sawahlunto 71833, Maluku', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL, NULL),
(222, 'Gideon Beahan', 'marianne.marvin@example.net', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0408 9517 9362', '1980-02-19', 'Ki. Baranang No. 693, Medan 71557, Pabar', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL, NULL),
(223, 'Mrs. Monica Shanahan MD', 'nikolaus.trace@example.com', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 258 1954 660', '1978-01-13', 'Ki. Madiun No. 838, Pariaman 71320, Gorontalo', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL, NULL),
(224, 'Virgie Ledner IV', 'kutch.carlotta@example.org', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 747 3018 313', '1996-08-08', 'Dk. Wora Wari No. 383, Tanjungbalai 11291, Kalteng', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL, NULL),
(225, 'Mr. Benny Hoeger', 'lebsack.naomi@example.org', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0940 1513 298', '1993-04-13', 'Gg. Bara No. 632, Administrasi Jakarta Selatan 64644, NTT', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL, NULL),
(226, 'Mr. Judah Treutel', 'agibson@example.org', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 553 4907 0737', '1991-02-28', 'Jln. Sadang Serang No. 951, Langsa 44903, Sulut', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL, NULL),
(227, 'Fred D\'Amore', 'connelly.jayson@example.com', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 668 0715 1298', '1996-10-29', 'Ki. Baik No. 136, Kediri 59248, Babel', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL, NULL),
(228, 'Jenifer Ryan', 'goldner.macie@example.org', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 863 4532 678', '1979-06-28', 'Psr. Sutami No. 915, Bekasi 29145, Sulut', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:55', '2025-09-18 06:17:55', NULL, NULL, NULL),
(229, 'Syble Connelly', 'cleveland.balistreri@example.net', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 28 3309 004', '1985-08-08', 'Jln. Rajawali No. 953, Pematangsiantar 23672, Kepri', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL, NULL),
(230, 'Crawford Douglas', 'bartholome.heller@example.net', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 778 9728 665', '1993-09-02', 'Ds. Salam No. 728, Padangpanjang 64636, Riau', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL, NULL),
(231, 'Milton Crist', 'darion.keebler@example.org', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0572 1312 6732', '1988-08-14', 'Jr. S. Parman No. 888, Sabang 11084, Bali', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL, NULL),
(232, 'Cristina Lowe', 'ceffertz@example.net', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 421 1040 6118', '1988-01-16', 'Jr. Hang No. 846, Administrasi Jakarta Timur 58960, Pabar', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL, NULL),
(233, 'Olga Erdman', 'murazik.aurelia@example.net', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0987 1567 8591', '1997-09-03', 'Kpg. Ciwastra No. 471, Tanjung Pinang 42884, Bengkulu', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL, NULL),
(234, 'Mr. Gianni Keeling III', 'quigley.anna@example.com', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 644 8333 8570', '1986-02-03', 'Jln. Yos Sudarso No. 500, Tangerang 98041, Jateng', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL, NULL),
(235, 'Marcelo Connelly', 'murl.nolan@example.net', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 968 2908 0313', '1995-09-29', 'Gg. Qrisdoren No. 900, Pangkal Pinang 51403, Maluku', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL, NULL),
(236, 'Melisa Lowe', 'igreenfelder@example.com', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0716 4197 736', '1976-06-20', 'Jr. Nakula No. 227, Palembang 93820, Sulsel', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL, NULL),
(237, 'Madeline Franecki', 'buster.kuhn@example.com', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0864 298 284', '1995-05-11', 'Ds. Yos Sudarso No. 922, Surakarta 33286, DIY', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL, NULL),
(238, 'Leola Runte', 'bruce.pacocha@example.com', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 758 2307 5220', '1979-05-14', 'Jln. Bambon No. 34, Salatiga 39414, Kaltim', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL, NULL),
(239, 'Augustine Marks', 'jaylen.jenkins@example.org', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 600 7544 925', '1994-03-31', 'Ki. Achmad No. 539, Kupang 19045, Jambi', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL, NULL),
(240, 'Jaleel Welch Sr.', 'dolly73@example.com', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 442 8533 673', '1991-10-29', 'Kpg. Bagis Utama No. 325, Gunungsitoli 69914, Bengkulu', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL, NULL),
(241, 'Dr. Logan D\'Amore II', 'ashton87@example.org', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 222 4363 871', '1987-12-21', 'Psr. Padang No. 30, Jambi 89200, Kepri', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL, NULL),
(242, 'Janis Schaden', 'qhodkiewicz@example.org', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0316 9182 2923', '1987-11-23', 'Psr. Adisucipto No. 303, Salatiga 27345, Kaltara', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL, NULL),
(243, 'Mrs. Madonna Batz', 'jstroman@example.org', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0652 3687 087', '1980-11-10', 'Gg. Bank Dagang Negara No. 351, Denpasar 53921, Sumut', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL, NULL),
(244, 'Lyla Morissette', 'spinka.leola@example.net', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0215 7014 7328', '1994-10-06', 'Ds. Basoka No. 722, Bekasi 34453, Sumsel', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL, NULL),
(245, 'Prof. Trycia Wiegand V', 'giovanny18@example.net', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 453 1897 550', '1998-08-26', 'Jln. Honggowongso No. 156, Tegal 75788, Riau', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL, NULL),
(246, 'Mr. Kody Dickens II', 'layla28@example.com', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 350 0318 0175', '1980-09-16', 'Jr. Karel S. Tubun No. 977, Depok 36523, Sulsel', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL, NULL),
(247, 'Cameron McClure', 'ywalker@example.org', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0413 4766 622', '1986-10-07', 'Ds. Taman No. 446, Blitar 81960, Kalbar', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL, NULL),
(248, 'Ethan McLaughlin MD', 'pfeffer.cortez@example.org', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 27 7923 7684', '1990-12-22', 'Ki. Moch. Yamin No. 417, Tidore Kepulauan 39224, Maluku', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL, NULL),
(249, 'Haleigh Jast', 'claudia63@example.com', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 852 962 475', '1994-06-09', 'Gg. Ters. Buah Batu No. 171, Bogor 35798, Bengkulu', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL, NULL),
(250, 'Juston Hickle', 'marlen.schmidt@example.com', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 662 8563 8447', '1978-07-05', 'Dk. Babadan No. 207, Pangkal Pinang 82245, Sultra', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL, NULL),
(251, 'Magdalena Stanton', 'bergnaum.eddie@example.org', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 336 1773 2044', '1997-07-15', 'Jr. Dr. Junjunan No. 262, Padangpanjang 29562, Kaltara', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL, NULL),
(252, 'Opal Jones', 'holly09@example.net', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0936 0511 7093', '1988-12-14', 'Jln. Nakula No. 53, Administrasi Jakarta Selatan 43826, Sulut', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL, NULL),
(253, 'Adelle Cummings', 'genevieve.herman@example.com', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0625 9369 178', '1978-05-07', 'Jr. Jamika No. 779, Parepare 83561, Jambi', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL, NULL),
(254, 'Michael Terry PhD', 'stehr.olaf@example.net', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 28 2796 3668', '1994-05-25', 'Dk. Otista No. 335, Depok 65594, Jabar', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL, NULL),
(255, 'Dr. Arlene Schowalter', 'vanessa60@example.net', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 645 1008 719', '1982-02-10', 'Kpg. Pintu Besar Selatan No. 116, Balikpapan 84814, Jabar', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL, NULL),
(256, 'Abel Hodkiewicz', 'wyman.malachi@example.net', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0720 9759 467', '1992-06-30', 'Jr. Wahid Hasyim No. 281, Langsa 62891, Riau', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL, NULL),
(257, 'Ms. Tierra Glover PhD', 'lura51@example.net', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0255 3217 423', '1979-12-08', 'Gg. Gatot Subroto No. 663, Ambon 22613, NTT', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL, NULL),
(258, 'Prof. Josh Murray I', 'brycen72@example.org', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0204 7722 4746', '1992-05-01', 'Ki. Gremet No. 20, Mojokerto 95113, Aceh', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL, NULL),
(259, 'Lisandro Jenkins', 'lyla14@example.net', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '025 4420 659', '1988-04-02', 'Dk. Barasak No. 146, Batu 98646, DIY', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL, NULL),
(260, 'Brooklyn Marvin', 'vickie.denesik@example.net', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 383 0180 353', '1991-10-02', 'Jr. Sutarto No. 88, Jambi 47225, Aceh', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL, NULL),
(261, 'Prof. Alfred Runte', 'howe.kitty@example.org', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 426 8168 6538', '1993-06-14', 'Gg. Ciwastra No. 403, Pasuruan 47972, Riau', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL, NULL),
(262, 'Dr. Tanya Rutherford', 'vherzog@example.net', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 706 4772 5401', '1977-10-09', 'Kpg. Veteran No. 111, Probolinggo 61073, Kalbar', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL, NULL),
(263, 'Winfield Kunde', 'marcia.mann@example.com', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 468 7888 7109', '1989-08-10', 'Psr. Baiduri No. 641, Pekalongan 48308, Sumbar', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL, NULL),
(264, 'Mrs. Retha Blick', 'dominic92@example.net', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 327 3272 956', '1991-12-08', 'Psr. Bakti No. 702, Prabumulih 54637, Sulteng', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL, NULL),
(265, 'Henderson Leannon DVM', 'corwin.kristina@example.com', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0734 1457 7939', '1981-03-06', 'Kpg. Urip Sumoharjo No. 458, Administrasi Jakarta Barat 45419, Lampung', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL, NULL),
(266, 'Ms. Adah Crona', 'schamberger.elinore@example.org', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '028 6391 5705', '1990-04-22', 'Ki. Baranang No. 850, Administrasi Jakarta Pusat 80733, Riau', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL, NULL),
(267, 'Prof. Hellen Graham II', 'sabrina.oberbrunner@example.org', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 600 8558 2536', '1999-03-21', 'Psr. Industri No. 642, Banjarbaru 14385, Banten', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL, NULL),
(268, 'Vicente Nienow', 'qgraham@example.org', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 343 8341 432', '1999-10-19', 'Jr. Sam Ratulangi No. 481, Sawahlunto 16664, NTB', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL, NULL),
(269, 'Prof. Herminio Osinski DDS', 'khalid63@example.net', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 510 8796 0837', '1999-05-06', 'Kpg. Gotong Royong No. 556, Cirebon 51050, Jabar', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL, NULL),
(270, 'Prof. Aglae Pfeffer', 'xschoen@example.net', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 856 584 042', '1989-10-26', 'Kpg. Salam No. 598, Bengkulu 68946, Jambi', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL, NULL),
(271, 'Austen Powlowski V', 'thiel.alberto@example.com', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 23 2476 174', '1990-03-16', 'Gg. Bakti No. 52, Bitung 14959, Sulteng', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL, NULL),
(272, 'Mercedes Daniel', 'chauck@example.com', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0775 4144 147', '1986-10-22', 'Ds. Jagakarsa No. 405, Pekanbaru 35809, Papua', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL, NULL),
(273, 'Mr. Kadin Luettgen IV', 'brakus.nicolette@example.net', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 690 8154 897', '1991-08-12', 'Dk. Baing No. 723, Payakumbuh 55598, Bengkulu', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL, NULL),
(274, 'Myra Mosciski PhD', 'druecker@example.org', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 581 6091 4531', '1983-09-28', 'Jr. Bambon No. 160, Ambon 86139, DIY', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:56', '2025-09-18 06:17:56', NULL, NULL, NULL),
(275, 'Edyth Sawayn', 'quinten07@example.org', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 605 0732 854', '1978-10-16', 'Dk. Bagis Utama No. 991, Gorontalo 16569, Pabar', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL, NULL),
(276, 'Kellen Mohr', 'gilbert.hansen@example.com', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 304 4209 911', '1990-07-29', 'Ki. Sudiarto No. 625, Tanjungbalai 35133, Lampung', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL, NULL),
(277, 'Myah Muller', 'heathcote.alda@example.net', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 669 3614 526', '1977-02-17', 'Jln. Karel S. Tubun No. 891, Denpasar 97296, Papua', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL, NULL),
(278, 'Kenton Reinger', 'jewell12@example.org', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 344 3325 950', '1987-10-06', 'Ds. Kebangkitan Nasional No. 767, Bontang 98696, NTB', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL, NULL),
(279, 'Godfrey Stanton', 'alebsack@example.com', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0622 2602 0303', '1982-02-01', 'Ki. Dago No. 508, Cirebon 60617, Babel', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL, NULL),
(280, 'Kali Schoen', 'skoss@example.net', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 944 0106 6855', '1993-11-02', 'Kpg. Babadan No. 855, Magelang 65971, Sulbar', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL, NULL),
(281, 'Chad Feeney V', 'ohara.elenora@example.com', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 411 8946 523', '1993-03-30', 'Jr. Pelajar Pejuang 45 No. 362, Bukittinggi 70246, Jabar', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL, NULL),
(282, 'Alivia Klocko', 'dbaumbach@example.com', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0947 0653 0057', '1994-07-01', 'Psr. Bakit  No. 709, Ternate 12660, Sultra', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL, NULL),
(283, 'Kimberly Pollich', 'elaina67@example.org', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0919 2574 000', '1988-07-03', 'Jln. Sutoyo No. 544, Administrasi Jakarta Utara 80981, Lampung', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL, NULL),
(284, 'Dr. Gia Collier IV', 'kshlerin.maximillian@example.org', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 765 8460 577', '1987-12-12', 'Ds. Umalas No. 602, Tanjungbalai 53311, Jabar', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL, NULL),
(285, 'Flavie Ward MD', 'harmony.gerhold@example.org', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 469 5084 331', '1983-01-16', 'Gg. Basuki No. 302, Banda Aceh 96341, Jabar', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL, NULL),
(286, 'Kayden Hudson DVM', 'rlarkin@example.net', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 255 1221 799', '1977-08-29', 'Ki. Achmad Yani No. 121, Denpasar 71999, Kaltim', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL, NULL),
(287, 'Filiberto Jast', 'schamberger.zoila@example.com', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 598 3268 8080', '1997-12-04', 'Kpg. Bara Tambar No. 77, Administrasi Jakarta Timur 57251, Pabar', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL, NULL),
(288, 'Prof. Allie Hartmann PhD', 'rhoppe@example.net', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '025 8844 871', '1979-12-04', 'Ki. Abang No. 812, Bogor 36493, DIY', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL, NULL),
(289, 'Doyle Schinner', 'hartmann.josh@example.org', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0388 8725 223', '1995-11-13', 'Jln. Flora No. 247, Tangerang Selatan 48288, Bengkulu', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL, NULL),
(290, 'Tony Armstrong', 'alfonzo26@example.org', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0790 7730 020', '1984-04-26', 'Jr. Bak Mandi No. 738, Tanjung Pinang 91032, Sulut', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL, NULL),
(291, 'Mr. Bradley Conn III', 'katarina.rowe@example.com', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0893 213 675', '1978-12-22', 'Ki. Setia Budi No. 240, Sawahlunto 48457, Bali', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL, NULL),
(292, 'Miss Antonia Carroll', 'schimmel.christophe@example.org', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 772 7764 950', '1990-08-02', 'Gg. Rumah Sakit No. 754, Padangpanjang 10254, Maluku', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL, NULL),
(293, 'Miss Hertha Koepp', 'baumbach.scot@example.com', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0682 2199 4545', '1989-11-20', 'Gg. Setiabudhi No. 237, Kendari 62794, Kalsel', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL, NULL),
(294, 'Roberta Turner DDS', 'koconnell@example.com', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0210 8140 249', '1987-09-03', 'Ki. Uluwatu No. 229, Kupang 58548, Papua', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL, NULL),
(295, 'Muriel McLaughlin', 'hayes.ryleigh@example.com', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0779 4661 205', '1986-12-09', 'Gg. Cut Nyak Dien No. 388, Administrasi Jakarta Utara 23153, Kepri', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL, NULL),
(296, 'Lilla Schultz', 'hassie09@example.com', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0747 0672 3974', '1997-10-24', 'Jr. Basudewo No. 405, Samarinda 28612, Pabar', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL, NULL);
INSERT INTO `users` (`id`, `name`, `email`, `avatar`, `email_verified_at`, `password`, `last_login`, `email_token`, `verification_code`, `is_locked`, `phone_number`, `birth_date`, `address`, `last_password_change`, `twitter_id`, `file_upload`, `wrong_login`, `is_active`, `blocked_reason`, `deleted_at`, `remember_token`, `created_at`, `updated_at`, `created_by_id`, `last_updated_by_id`, `deleted_by_id`) VALUES
(297, 'Miss Maye Gulgowski', 'shirley77@example.org', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0978 0905 496', '1985-12-11', 'Jln. Dago No. 908, Bima 69900, Riau', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL, NULL),
(298, 'Vilma Dicki', 'nmoore@example.net', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0950 0603 4628', '1982-12-02', 'Jln. Acordion No. 812, Probolinggo 38648, Jatim', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL, NULL),
(299, 'Conrad Robel', 'murazik.rocio@example.org', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0794 7099 205', '1983-03-28', 'Jr. Bagas Pati No. 714, Kediri 77196, Riau', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL, NULL),
(300, 'Maddison Quigley', 'cielo71@example.com', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0329 6442 841', '1995-12-22', 'Jln. Wora Wari No. 630, Tarakan 96040, Papua', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL, NULL),
(301, 'Mr. Chance Wiegand MD', 'vivian14@example.org', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0794 6435 798', '1986-02-03', 'Jr. Sampangan No. 756, Administrasi Jakarta Utara 79760, Maluku', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL, NULL),
(302, 'Miss Gwen Gibson', 'sipes.rupert@example.net', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 983 4219 034', '1998-10-11', 'Psr. Bara No. 84, Administrasi Jakarta Selatan 59990, Kaltim', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL, NULL),
(303, 'Norval Miller Jr.', 'julio56@example.com', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 929 7006 0974', '1981-11-24', 'Gg. Surapati No. 922, Subulussalam 92695, NTB', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL, NULL),
(304, 'Dr. Giuseppe Becker III', 'heidenreich.margaret@example.org', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '0328 3641 957', '1979-11-11', 'Kpg. Bank Dagang Negara No. 98, Administrasi Jakarta Pusat 23053, Gorontalo', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL, NULL),
(305, 'Pearl Zulauf', 'gulgowski.saige@example.net', NULL, NULL, '$2y$12$C1cDYs3EqFvQi8sSWrZVKegpTtCG5wHZ74o0xnH6svIvr1/PtlLOC', NULL, NULL, NULL, 0, '(+62) 741 4269 971', '1982-12-04', 'Psr. Bak Mandi No. 418, Kediri 58684, Sulbar', NULL, NULL, NULL, 0, 1, NULL, NULL, NULL, '2025-09-18 06:17:57', '2025-09-18 06:17:57', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `works`
--

CREATE TABLE `works` (
  `id` bigint UNSIGNED NOT NULL,
  `job_name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `department` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `created_by_id` bigint UNSIGNED DEFAULT NULL,
  `last_updated_by_id` bigint UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `works`
--

INSERT INTO `works` (`id`, `job_name`, `department`, `created_at`, `updated_at`, `created_by_id`, `last_updated_by_id`) VALUES
(1, 'Belum Bekerja', NULL, '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(2, 'Manajer Proyek', 'Teknologi Informasi', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(3, 'Analis Data', 'Analitik', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(4, 'Pengembang Perangkat Lunak', 'Teknologi Informasi', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(5, 'Spesialis Pemasaran Digital', 'Pemasaran', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(6, 'Akuntan Senior', 'Keuangan', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(7, 'Desainer Grafis', 'Kreatif', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(8, 'Manajer Sumber Daya Manusia', 'Sumber Daya Manusia', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(9, 'Insinyur Sipil', 'Teknik', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(10, 'Peneliti Pasar', 'Penelitian & Pengembangan', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(11, 'Manajer Penjualan', 'Penjualan', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(12, 'Asisten Administrasi', 'Administrasi', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(13, 'Analis Keuangan', 'Keuangan', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(14, 'Pengembang Web', 'Teknologi Informasi', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(15, 'Spesialis Hubungan Masyarakat', 'Komunikasi', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(16, 'Staf Operasional', 'Operasi', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(17, 'Konsultan Bisnis', 'Konsultasi', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(18, 'Manajer Produk', 'Manajemen Produk', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(19, 'Pengembang Aplikasi Seluler', 'Teknologi Informasi', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(20, 'Spesialis SEO', 'Pemasaran Digital', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(21, 'Manajer Logistik', 'Logistik', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(22, 'Pengembang Game', 'Teknologi Informasi', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(23, 'Spesialis Keamanan Siber', 'Keamanan IT', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(24, 'Arsitek', 'Arsitektur', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(25, 'Desainer UX/UI', 'Desain', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(26, 'Manajer Merek', 'Pemasaran', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(27, 'Spesialis Jaminan Kualitas', 'Jaminan Kualitas', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(28, 'Manajer Operasi', 'Operasi', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(29, 'Analis Bisnis', 'Analisis Bisnis', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(30, 'Pengacara', 'Hukum', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(31, 'Ahli Gizi', 'Kesehatan', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(32, 'Editor Konten', 'Media', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(33, 'Pengembang Front-End', 'Teknologi Informasi', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(34, 'Pengembang Back-End', 'Teknologi Informasi', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(35, 'Spesialis Cloud Computing', 'Teknologi Informasi', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(36, 'Manajer Akun', 'Penjualan', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(37, 'Staf SDM', 'Sumber Daya Manusia', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(38, 'Arsitek Solusi', 'Teknologi Informasi', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(39, 'Analis Sistem', 'Teknologi Informasi', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(40, 'Manajer E-commerce', 'Pemasaran', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(41, 'Pengajar', 'Pendidikan', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(42, 'Fotografer', 'Kreatif', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(43, 'Spesialis Pemasaran Konten', 'Pemasaran', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(44, 'Manajer R&D', 'Penelitian & Pengembangan', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(45, 'Pilot', 'Penerbangan', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(46, 'Perawat', 'Kesehatan', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(47, 'Pengembang Full-Stack', 'Teknologi Informasi', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(48, 'Manajer Keuangan', 'Keuangan', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(49, 'Insinyur Mesin', 'Teknik', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(50, 'Spesialis Data Science', 'Analitik', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(51, 'Manajer Proyek Konstruksi', 'Konstruksi', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(52, 'Manajer Gudang', 'Logistik', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(53, 'Resepsionis', 'Administrasi', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(54, 'Staf Pemasaran', 'Pemasaran', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(55, 'Manajer Hubungan Pelanggan', 'Hubungan Pelanggan', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(56, 'Pengembang Blockchain', 'Teknologi Informasi', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(57, 'Manajer Proyek IT', 'Teknologi Informasi', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(58, 'Pustakawan', 'Pendidikan', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(59, 'Penulis Konten Teknis', 'Teknologi Informasi', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(60, 'Analisis QA', 'Jaminan Kualitas', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(61, 'Pemandu Wisata', 'Pariwisata', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(62, 'Analis Sistem Jaringan', 'Teknologi Informasi', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(63, 'Spesialis Rekrutmen', 'Sumber Daya Manusia', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(64, 'Manajer Produksi', 'Manufaktur', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(65, 'Pengembang Machine Learning', 'Teknologi Informasi', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(66, 'Penata Acara', 'Acara', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(67, 'Spesialis Pemasaran Afiliasi', 'Pemasaran Digital', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(68, 'Manajer Kepatuhan', 'Hukum', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(69, 'Analis Risiko', 'Keuangan', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(70, 'Insinyur Listrik', 'Teknik', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(71, 'Manajer Akun Kunci', 'Penjualan', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(72, 'Pialang Saham', 'Keuangan', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(73, 'Chef', 'Kuliner', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(74, 'Manajer Hubungan Investor', 'Keuangan', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(75, 'Teknisi IT', 'Teknologi Informasi', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(76, 'Penulis Skrip', 'Media', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(77, 'Analis SEO', 'Pemasaran Digital', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(78, 'Manajer Layanan Pelanggan', 'Layanan Pelanggan', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(79, 'Spesialis E-commerce', 'Pemasaran', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(80, 'Manajer Operasi Bisnis', 'Operasi', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(81, 'Desainer Interior', 'Desain', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(82, 'Manajer Komunikasi', 'Komunikasi', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(83, 'Manajer Proyek TI', 'Teknologi Informasi', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(84, 'Analis Keamanan TI', 'Keamanan IT', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(85, 'Staf Keuangan', 'Keuangan', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(86, 'Manajer Pemasaran', 'Pemasaran', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(87, 'Manajer Pelatihan dan Pengembangan', 'Sumber Daya Manusia', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(88, 'Dokter', 'Kesehatan', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(89, 'Pengacara Perusahaan', 'Hukum', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(90, 'Spesialis Konten Media Sosial', 'Pemasaran Digital', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(91, 'Penulis Konten', 'Pemasaran', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(92, 'Analis Kredit', 'Keuangan', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(93, 'Arsitek Jaringan', 'Teknologi Informasi', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(94, 'Manajer Operasi Ritel', 'Ritel', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(95, 'Spesialis Keberlanjutan', 'Lingkungan', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(96, 'Manajer Kebijakan Publik', 'Pemerintahan', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(97, 'Pengembang Aplikasi Web', 'Teknologi Informasi', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(98, 'Pengembang JavaScript', 'Teknologi Informasi', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(99, 'Manajer Hubungan Masyarakat', 'Komunikasi', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(100, 'Manajer Penjualan E-commerce', 'Penjualan', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(101, 'Spesialis Pemasaran SEO', 'Pemasaran Digital', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(102, 'Manajer Operasi Logistik', 'Logistik', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(103, 'Staf Pajak', 'Keuangan', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(104, 'Penata Rias', 'Kreatif', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(105, 'Manajer Keamanan Siber', 'Keamanan IT', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(106, 'Insinyur Perangkat Keras', 'Teknologi Informasi', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(107, 'Manajer Pengembangan Bisnis', 'Pengembangan Bisnis', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(108, 'Pengembang Python', 'Teknologi Informasi', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(109, 'Manajer SDM', 'Sumber Daya Manusia', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(110, 'Manajer Keuangan Korporat', 'Keuangan', '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL),
(111, 'Lainnya', NULL, '2025-09-18 06:17:48', '2025-09-18 06:17:48', 1, NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `activity_logs_user_id_foreign` (`user_id`);

--
-- Indexes for table `banks`
--
ALTER TABLE `banks`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `banks_name_unique` (`name`),
  ADD KEY `banks_created_by_id_foreign` (`created_by_id`),
  ADD KEY `banks_last_updated_by_id_foreign` (`last_updated_by_id`);

--
-- Indexes for table `bank_deposits`
--
ALTER TABLE `bank_deposits`
  ADD PRIMARY KEY (`id`),
  ADD KEY `bank_deposits_bank_id_foreign` (`bank_id`),
  ADD KEY `bank_deposits_created_by_id_foreign` (`created_by_id`),
  ADD KEY `bank_deposits_last_updated_by_id_foreign` (`last_updated_by_id`);

--
-- Indexes for table `bank_deposit_histories`
--
ALTER TABLE `bank_deposit_histories`
  ADD PRIMARY KEY (`id`),
  ADD KEY `bank_deposit_histories_bank_deposit_id_foreign` (`bank_deposit_id`),
  ADD KEY `bank_deposit_histories_created_by_id_foreign` (`created_by_id`),
  ADD KEY `bank_deposit_histories_last_updated_by_id_foreign` (`last_updated_by_id`);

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
-- Indexes for table `crud_examples`
--
ALTER TABLE `crud_examples`
  ADD PRIMARY KEY (`id`),
  ADD KEY `crud_examples_created_by_id_foreign` (`created_by_id`),
  ADD KEY `crud_examples_last_updated_by_id_foreign` (`last_updated_by_id`);

--
-- Indexes for table `faculties`
--
ALTER TABLE `faculties`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `faculties_name_unique` (`name`),
  ADD KEY `faculties_created_by_id_foreign` (`created_by_id`),
  ADD KEY `faculties_last_updated_by_id_foreign` (`last_updated_by_id`);

--
-- Indexes for table `faculty_leaders`
--
ALTER TABLE `faculty_leaders`
  ADD PRIMARY KEY (`id`),
  ADD KEY `faculty_leaders_user_id_foreign` (`user_id`),
  ADD KEY `faculty_leaders_faculty_id_foreign` (`faculty_id`),
  ADD KEY `faculty_leaders_created_by_id_foreign` (`created_by_id`),
  ADD KEY `faculty_leaders_last_updated_by_id_foreign` (`last_updated_by_id`);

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
-- Indexes for table `log_requests`
--
ALTER TABLE `log_requests`
  ADD PRIMARY KEY (`id`),
  ADD KEY `log_requests_user_id_foreign` (`user_id`);

--
-- Indexes for table `menus`
--
ALTER TABLE `menus`
  ADD PRIMARY KEY (`id`),
  ADD KEY `menus_parent_menu_id_foreign` (`parent_menu_id`),
  ADD KEY `menus_menu_group_id_foreign` (`menu_group_id`);

--
-- Indexes for table `menu_groups`
--
ALTER TABLE `menu_groups`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`model_id`,`model_type`),
  ADD KEY `model_has_permissions_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD PRIMARY KEY (`role_id`,`model_id`,`model_type`),
  ADD KEY `model_has_roles_model_id_model_type_index` (`model_id`,`model_type`);

--
-- Indexes for table `notifications`
--
ALTER TABLE `notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notifications_user_id_foreign` (`user_id`);

--
-- Indexes for table `ormawas`
--
ALTER TABLE `ormawas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `ormawas_created_by_id_foreign` (`created_by_id`),
  ADD KEY `ormawas_last_updated_by_id_foreign` (`last_updated_by_id`);

--
-- Indexes for table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Indexes for table `permissions`
--
ALTER TABLE `permissions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permissions_name_guard_name_unique` (`name`,`guard_name`),
  ADD KEY `permissions_permission_group_id_foreign` (`permission_group_id`);

--
-- Indexes for table `permission_groups`
--
ALTER TABLE `permission_groups`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `permission_groups_group_name_unique` (`group_name`);

--
-- Indexes for table `regions`
--
ALTER TABLE `regions`
  ADD PRIMARY KEY (`code`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `roles_name_guard_name_unique` (`name`,`guard_name`),
  ADD KEY `roles_created_by_id_foreign` (`created_by_id`),
  ADD KEY `roles_last_updated_by_id_foreign` (`last_updated_by_id`);

--
-- Indexes for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD PRIMARY KEY (`permission_id`,`role_id`),
  ADD KEY `role_has_permissions_role_id_foreign` (`role_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `settings`
--
ALTER TABLE `settings`
  ADD PRIMARY KEY (`key`);

--
-- Indexes for table `students`
--
ALTER TABLE `students`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `students_nim_unique` (`nim`),
  ADD KEY `students_work_id_foreign` (`work_id`),
  ADD KEY `students_study_program_id_foreign` (`study_program_id`),
  ADD KEY `students_user_id_foreign` (`user_id`),
  ADD KEY `students_created_by_id_foreign` (`created_by_id`),
  ADD KEY `students_last_updated_by_id_foreign` (`last_updated_by_id`);

--
-- Indexes for table `study_programs`
--
ALTER TABLE `study_programs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `study_programs_faculty_id_foreign` (`faculty_id`),
  ADD KEY `study_programs_created_by_id_foreign` (`created_by_id`),
  ADD KEY `study_programs_last_updated_by_id_foreign` (`last_updated_by_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`),
  ADD UNIQUE KEY `users_twitter_id_unique` (`twitter_id`),
  ADD KEY `users_created_by_id_foreign` (`created_by_id`),
  ADD KEY `users_last_updated_by_id_foreign` (`last_updated_by_id`),
  ADD KEY `users_deleted_by_id_foreign` (`deleted_by_id`);

--
-- Indexes for table `works`
--
ALTER TABLE `works`
  ADD PRIMARY KEY (`id`),
  ADD KEY `works_created_by_id_foreign` (`created_by_id`),
  ADD KEY `works_last_updated_by_id_foreign` (`last_updated_by_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `activity_logs`
--
ALTER TABLE `activity_logs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `banks`
--
ALTER TABLE `banks`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `bank_deposits`
--
ALTER TABLE `bank_deposits`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `bank_deposit_histories`
--
ALTER TABLE `bank_deposit_histories`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `crud_examples`
--
ALTER TABLE `crud_examples`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=101;

--
-- AUTO_INCREMENT for table `faculties`
--
ALTER TABLE `faculties`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=26;

--
-- AUTO_INCREMENT for table `faculty_leaders`
--
ALTER TABLE `faculty_leaders`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=101;

--
-- AUTO_INCREMENT for table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `log_requests`
--
ALTER TABLE `log_requests`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=91;

--
-- AUTO_INCREMENT for table `menus`
--
ALTER TABLE `menus`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT for table `menu_groups`
--
ALTER TABLE `menu_groups`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `notifications`
--
ALTER TABLE `notifications`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `ormawas`
--
ALTER TABLE `ormawas`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=101;

--
-- AUTO_INCREMENT for table `permissions`
--
ALTER TABLE `permissions`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=145;

--
-- AUTO_INCREMENT for table `permission_groups`
--
ALTER TABLE `permission_groups`
  MODIFY `id` tinyint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `roles`
--
ALTER TABLE `roles`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `students`
--
ALTER TABLE `students`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=199;

--
-- AUTO_INCREMENT for table `study_programs`
--
ALTER TABLE `study_programs`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=89;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=306;

--
-- AUTO_INCREMENT for table `works`
--
ALTER TABLE `works`
  MODIFY `id` bigint UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=112;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `activity_logs`
--
ALTER TABLE `activity_logs`
  ADD CONSTRAINT `activity_logs_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `banks`
--
ALTER TABLE `banks`
  ADD CONSTRAINT `banks_created_by_id_foreign` FOREIGN KEY (`created_by_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `banks_last_updated_by_id_foreign` FOREIGN KEY (`last_updated_by_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `bank_deposits`
--
ALTER TABLE `bank_deposits`
  ADD CONSTRAINT `bank_deposits_bank_id_foreign` FOREIGN KEY (`bank_id`) REFERENCES `banks` (`id`) ON DELETE SET NULL ON UPDATE SET NULL,
  ADD CONSTRAINT `bank_deposits_created_by_id_foreign` FOREIGN KEY (`created_by_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `bank_deposits_last_updated_by_id_foreign` FOREIGN KEY (`last_updated_by_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `bank_deposit_histories`
--
ALTER TABLE `bank_deposit_histories`
  ADD CONSTRAINT `bank_deposit_histories_bank_deposit_id_foreign` FOREIGN KEY (`bank_deposit_id`) REFERENCES `bank_deposits` (`id`) ON DELETE SET NULL ON UPDATE SET NULL,
  ADD CONSTRAINT `bank_deposit_histories_created_by_id_foreign` FOREIGN KEY (`created_by_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `bank_deposit_histories_last_updated_by_id_foreign` FOREIGN KEY (`last_updated_by_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `crud_examples`
--
ALTER TABLE `crud_examples`
  ADD CONSTRAINT `crud_examples_created_by_id_foreign` FOREIGN KEY (`created_by_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `crud_examples_last_updated_by_id_foreign` FOREIGN KEY (`last_updated_by_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `faculties`
--
ALTER TABLE `faculties`
  ADD CONSTRAINT `faculties_created_by_id_foreign` FOREIGN KEY (`created_by_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `faculties_last_updated_by_id_foreign` FOREIGN KEY (`last_updated_by_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `faculty_leaders`
--
ALTER TABLE `faculty_leaders`
  ADD CONSTRAINT `faculty_leaders_created_by_id_foreign` FOREIGN KEY (`created_by_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `faculty_leaders_faculty_id_foreign` FOREIGN KEY (`faculty_id`) REFERENCES `faculties` (`id`) ON DELETE SET NULL ON UPDATE SET NULL,
  ADD CONSTRAINT `faculty_leaders_last_updated_by_id_foreign` FOREIGN KEY (`last_updated_by_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `faculty_leaders_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE SET NULL;

--
-- Constraints for table `log_requests`
--
ALTER TABLE `log_requests`
  ADD CONSTRAINT `log_requests_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `menus`
--
ALTER TABLE `menus`
  ADD CONSTRAINT `menus_menu_group_id_foreign` FOREIGN KEY (`menu_group_id`) REFERENCES `menu_groups` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `menus_parent_menu_id_foreign` FOREIGN KEY (`parent_menu_id`) REFERENCES `menus` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `model_has_permissions`
--
ALTER TABLE `model_has_permissions`
  ADD CONSTRAINT `model_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `model_has_roles`
--
ALTER TABLE `model_has_roles`
  ADD CONSTRAINT `model_has_roles_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `notifications`
--
ALTER TABLE `notifications`
  ADD CONSTRAINT `notifications_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `ormawas`
--
ALTER TABLE `ormawas`
  ADD CONSTRAINT `ormawas_created_by_id_foreign` FOREIGN KEY (`created_by_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `ormawas_last_updated_by_id_foreign` FOREIGN KEY (`last_updated_by_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `permissions`
--
ALTER TABLE `permissions`
  ADD CONSTRAINT `permissions_permission_group_id_foreign` FOREIGN KEY (`permission_group_id`) REFERENCES `permission_groups` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `roles`
--
ALTER TABLE `roles`
  ADD CONSTRAINT `roles_created_by_id_foreign` FOREIGN KEY (`created_by_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `roles_last_updated_by_id_foreign` FOREIGN KEY (`last_updated_by_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `role_has_permissions`
--
ALTER TABLE `role_has_permissions`
  ADD CONSTRAINT `role_has_permissions_permission_id_foreign` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `role_has_permissions_role_id_foreign` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `students`
--
ALTER TABLE `students`
  ADD CONSTRAINT `students_created_by_id_foreign` FOREIGN KEY (`created_by_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `students_last_updated_by_id_foreign` FOREIGN KEY (`last_updated_by_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `students_study_program_id_foreign` FOREIGN KEY (`study_program_id`) REFERENCES `study_programs` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `students_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `students_work_id_foreign` FOREIGN KEY (`work_id`) REFERENCES `works` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `study_programs`
--
ALTER TABLE `study_programs`
  ADD CONSTRAINT `study_programs_created_by_id_foreign` FOREIGN KEY (`created_by_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `study_programs_faculty_id_foreign` FOREIGN KEY (`faculty_id`) REFERENCES `faculties` (`id`) ON DELETE SET NULL ON UPDATE SET NULL,
  ADD CONSTRAINT `study_programs_last_updated_by_id_foreign` FOREIGN KEY (`last_updated_by_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `users`
--
ALTER TABLE `users`
  ADD CONSTRAINT `users_created_by_id_foreign` FOREIGN KEY (`created_by_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_deleted_by_id_foreign` FOREIGN KEY (`deleted_by_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `users_last_updated_by_id_foreign` FOREIGN KEY (`last_updated_by_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;

--
-- Constraints for table `works`
--
ALTER TABLE `works`
  ADD CONSTRAINT `works_created_by_id_foreign` FOREIGN KEY (`created_by_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `works_last_updated_by_id_foreign` FOREIGN KEY (`last_updated_by_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
