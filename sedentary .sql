-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 15, 2026 at 03:38 PM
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
-- Database: `sedentary`
--

-- --------------------------------------------------------

--
-- Table structure for table `api_clients`
--

CREATE TABLE `api_clients` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `name` varchar(255) NOT NULL,
  `api_key` varchar(255) NOT NULL,
  `is_used` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `api_clients`
--

INSERT INTO `api_clients` (`id`, `user_id`, `name`, `api_key`, `is_used`, `created_at`, `updated_at`) VALUES
(7, 7, 'tita', 'safeasf', 1, NULL, NULL),
(8, 8, 'tita', 'haihai', 1, NULL, NULL);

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
-- Table structure for table `commands`
--

CREATE TABLE `commands` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `device_id` int(11) NOT NULL,
  `command` varchar(255) NOT NULL,
  `executed` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `commands`
--

INSERT INTO `commands` (`id`, `device_id`, `command`, `executed`, `created_at`, `updated_at`) VALUES
(1, 7, 'BUZZ', 0, '2026-05-27 22:30:24', '2026-05-27 22:30:24'),
(2, 7, 'BUZZ', 0, '2026-05-27 22:54:36', '2026-05-27 22:54:36'),
(3, 7, 'BUZZ', 0, '2026-05-27 23:15:19', '2026-05-27 23:15:19'),
(4, 8, 'BUZZ_STOP', 0, '2026-06-07 03:35:26', '2026-06-07 03:35:26'),
(5, 8, 'BUZZ_START', 0, '2026-06-07 03:36:01', '2026-06-07 03:36:01'),
(6, 7, 'BUZZ_STOP', 0, '2026-06-13 10:59:13', '2026-06-13 10:59:13'),
(7, 7, 'BUZZ_START', 0, '2026-06-13 10:59:45', '2026-06-13 10:59:45'),
(8, 7, 'BUZZ_STOP', 0, '2026-06-13 11:01:25', '2026-06-13 11:01:25'),
(9, 7, 'BUZZ_START', 0, '2026-06-13 11:01:48', '2026-06-13 11:01:48'),
(10, 7, 'BUZZ_STOP', 0, '2026-06-13 11:02:21', '2026-06-13 11:02:21'),
(11, 7, 'BUZZ_START', 0, '2026-06-13 11:02:44', '2026-06-13 11:02:44'),
(12, 7, 'BUZZ_STOP', 0, '2026-06-13 11:03:49', '2026-06-13 11:03:49'),
(13, 7, 'BUZZ_START', 0, '2026-06-13 11:04:12', '2026-06-13 11:04:12');

-- --------------------------------------------------------

--
-- Table structure for table `devices`
--

CREATE TABLE `devices` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `device_name` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `devices`
--

INSERT INTO `devices` (`id`, `user_id`, `device_name`, `created_at`, `updated_at`) VALUES
(7, 7, 'Smart Chair tita', '2026-04-30 05:43:25', '2026-04-30 05:43:25'),
(8, 8, 'Smart Chair tita', '2026-06-06 02:07:15', '2026-06-06 02:07:15');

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
(4, '2026_04_09_070318_create_personal_access_tokens_table', 1),
(5, '2026_04_09_071047_create_devices_table', 1),
(6, '2026_04_09_071047_create_sensor_data_table', 1),
(7, '2026_04_09_071048_create_commands_table', 1),
(8, '2026_04_09_071049_create_activity_logs_table', 1),
(9, '2026_04_09_071319_create_api_clients_table', 1),
(10, '2026_04_21_091001_create_notification_settings_table', 1),
(11, '2026_04_22_065709_add_is_used_to_api_clients_table', 2),
(12, '2026_04_30_113459_add_phone_to_notification_settings_table', 3),
(13, '2026_04_30_125412_add_phone_column_to_notification_settings', 4),
(14, '2026_04_30_131257_add_last_notified_duration_to_notification_settings', 5),
(15, '2026_06_03_065545_create_web_notifications_table', 6),
(16, '2026_06_06_102535_add_activity_state_to_notification_settings', 6);

-- --------------------------------------------------------

--
-- Table structure for table `notification_settings`
--

CREATE TABLE `notification_settings` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `threshold` int(11) NOT NULL DEFAULT 120,
  `web_notif` tinyint(1) NOT NULL DEFAULT 1,
  `whatsapp_notif` tinyint(1) NOT NULL DEFAULT 0,
  `buzzer_notif` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `phone` varchar(255) DEFAULT NULL,
  `last_notified_duration` int(11) DEFAULT NULL,
  `last_activity` varchar(50) DEFAULT NULL,
  `alert_active` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `notification_settings`
--

INSERT INTO `notification_settings` (`id`, `user_id`, `threshold`, `web_notif`, `whatsapp_notif`, `buzzer_notif`, `created_at`, `updated_at`, `phone`, `last_notified_duration`, `last_activity`, `alert_active`) VALUES
(4, 7, 5, 1, 1, 1, '2026-04-30 05:43:51', '2026-06-13 11:04:12', '081615559193', 5, 'berdiri', 1),
(5, 8, 5, 1, 1, 1, '2026-06-06 02:07:44', '2026-06-07 03:36:01', '081615559193', 5, 'berdiri', 1);

-- --------------------------------------------------------

--
-- Table structure for table `sensor_data`
--

CREATE TABLE `sensor_data` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `device_id` bigint(20) UNSIGNED NOT NULL,
  `timestamp` timestamp NOT NULL DEFAULT '2026-04-21 02:25:35',
  `activity` varchar(50) NOT NULL,
  `sitting_duration` int(11) NOT NULL DEFAULT 0,
  `sensor_raw` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`sensor_raw`)),
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `sensor_data`
--

INSERT INTO `sensor_data` (`id`, `device_id`, `timestamp`, `activity`, `sitting_duration`, `sensor_raw`, `created_at`, `updated_at`) VALUES
(1, 7, '2026-05-27 22:30:22', 'duduk', 121, NULL, NULL, NULL),
(2, 7, '2026-05-27 22:54:35', 'duduk', 121, NULL, NULL, NULL),
(3, 7, '2026-05-27 23:15:17', 'duduk', 121, NULL, NULL, NULL),
(4, 8, '2026-06-06 02:17:01', 'duduk', 0, NULL, NULL, NULL),
(5, 8, '2026-06-06 02:17:07', 'duduk', 0, NULL, NULL, NULL),
(6, 8, '2026-06-06 02:17:12', 'duduk', 0, NULL, NULL, NULL),
(7, 8, '2026-06-06 02:17:18', 'duduk', 0, NULL, NULL, NULL),
(8, 8, '2026-06-06 02:17:24', 'duduk', 0, NULL, NULL, NULL),
(9, 8, '2026-06-06 02:17:37', 'duduk', 0, NULL, NULL, NULL),
(10, 8, '2026-06-06 02:17:49', 'duduk', 0, NULL, NULL, NULL),
(11, 8, '2026-06-06 02:18:03', 'duduk', 0, NULL, NULL, NULL),
(12, 8, '2026-06-06 02:18:09', 'duduk', 0, NULL, NULL, NULL),
(13, 8, '2026-06-06 02:18:19', 'duduk', 0, NULL, NULL, NULL),
(14, 8, '2026-06-06 02:18:28', 'duduk', 0, NULL, NULL, NULL),
(15, 8, '2026-06-06 02:18:39', 'duduk', 0, NULL, NULL, NULL),
(16, 8, '2026-06-06 02:18:50', 'duduk', 0, NULL, NULL, NULL),
(17, 8, '2026-06-06 02:18:58', 'duduk', 0, NULL, NULL, NULL),
(18, 8, '2026-06-06 02:19:10', 'duduk', 0, NULL, NULL, NULL),
(19, 8, '2026-06-06 02:19:20', 'duduk', 0, NULL, NULL, NULL),
(20, 8, '2026-06-06 02:19:31', 'duduk', 0, NULL, NULL, NULL),
(21, 8, '2026-06-06 02:19:45', 'duduk', 0, NULL, NULL, NULL),
(22, 8, '2026-06-06 02:19:53', 'duduk', 0, NULL, NULL, NULL),
(23, 8, '2026-06-06 02:20:05', 'duduk', 0, NULL, NULL, NULL),
(24, 8, '2026-06-06 02:20:15', 'duduk', 0, NULL, NULL, NULL),
(25, 8, '2026-06-06 02:20:25', 'duduk', 0, NULL, NULL, NULL),
(26, 8, '2026-06-06 02:20:35', 'duduk', 0, NULL, NULL, NULL),
(27, 8, '2026-06-06 02:20:46', 'duduk', 0, NULL, NULL, NULL),
(28, 8, '2026-06-06 02:20:56', 'duduk', 0, NULL, NULL, NULL),
(29, 8, '2026-06-06 02:21:03', 'duduk', 0, NULL, NULL, NULL),
(30, 8, '2026-06-06 02:21:09', 'duduk', 0, NULL, NULL, NULL),
(31, 8, '2026-06-06 02:21:15', 'duduk', 0, NULL, NULL, NULL),
(32, 8, '2026-06-06 02:21:20', 'duduk', 0, NULL, NULL, NULL),
(33, 8, '2026-06-06 02:21:26', 'duduk', 0, NULL, NULL, NULL),
(34, 8, '2026-06-06 02:21:32', 'duduk', 0, NULL, NULL, NULL),
(35, 8, '2026-06-06 02:21:43', 'duduk', 0, NULL, NULL, NULL),
(36, 8, '2026-06-06 02:21:52', 'duduk', 0, NULL, NULL, NULL),
(37, 8, '2026-06-06 02:22:02', 'duduk', 0, NULL, NULL, NULL),
(38, 8, '2026-06-06 02:22:08', 'duduk', 0, NULL, NULL, NULL),
(39, 8, '2026-06-06 02:22:14', 'duduk', 0, NULL, NULL, NULL),
(40, 8, '2026-06-06 02:22:23', 'duduk', 0, NULL, NULL, NULL),
(41, 8, '2026-06-06 02:22:37', 'duduk', 0, NULL, NULL, NULL),
(42, 8, '2026-06-06 02:22:49', 'duduk', 0, NULL, NULL, NULL),
(43, 8, '2026-06-06 02:23:07', 'duduk', 0, NULL, NULL, NULL),
(44, 8, '2026-06-06 02:23:16', 'duduk', 0, NULL, NULL, NULL),
(45, 8, '2026-06-06 02:23:28', 'duduk', 0, NULL, NULL, NULL),
(46, 8, '2026-06-06 02:23:40', 'duduk', 0, NULL, NULL, NULL),
(47, 8, '2026-06-06 02:23:52', 'duduk', 0, NULL, NULL, NULL),
(48, 8, '2026-06-06 02:24:04', 'duduk', 0, NULL, NULL, NULL),
(49, 8, '2026-06-06 02:27:20', 'duduk', 0, NULL, NULL, NULL),
(50, 8, '2026-06-06 02:27:31', 'duduk', 0, NULL, NULL, NULL),
(51, 8, '2026-06-06 02:27:40', 'duduk', 0, NULL, NULL, NULL),
(52, 8, '2026-06-06 02:27:52', 'duduk', 0, NULL, NULL, NULL),
(53, 8, '2026-06-06 02:28:02', 'duduk', 0, NULL, NULL, NULL),
(54, 8, '2026-06-06 02:28:11', 'duduk', 0, NULL, NULL, NULL),
(55, 8, '2026-06-06 02:28:21', 'duduk', 0, NULL, NULL, NULL),
(56, 8, '2026-06-06 02:28:32', 'duduk', 0, NULL, NULL, NULL),
(57, 8, '2026-06-06 02:28:39', 'duduk', 0, NULL, NULL, NULL),
(58, 8, '2026-06-06 02:28:46', 'duduk', 0, NULL, NULL, NULL),
(59, 8, '2026-06-06 02:28:58', 'duduk', 0, NULL, NULL, NULL),
(60, 8, '2026-06-06 02:29:11', 'duduk', 0, NULL, NULL, NULL),
(61, 8, '2026-06-06 02:31:49', 'berbaring', 0, NULL, NULL, NULL),
(62, 8, '2026-06-06 02:31:55', 'berbaring', 0, NULL, NULL, NULL),
(63, 8, '2026-06-06 02:32:01', 'berbaring', 0, NULL, NULL, NULL),
(64, 8, '2026-06-06 02:32:07', 'berbaring', 0, NULL, NULL, NULL),
(65, 8, '2026-06-06 02:32:13', 'berbaring', 0, NULL, NULL, NULL),
(66, 8, '2026-06-06 02:32:24', 'berbaring', 0, NULL, NULL, NULL),
(67, 8, '2026-06-06 02:32:30', 'berbaring', 0, NULL, NULL, NULL),
(68, 8, '2026-06-06 02:32:35', 'berbaring', 0, NULL, NULL, NULL),
(69, 8, '2026-06-06 02:32:41', 'berbaring', 0, NULL, NULL, NULL),
(70, 8, '2026-06-06 02:32:47', 'berbaring', 0, NULL, NULL, NULL),
(71, 8, '2026-06-06 02:32:52', 'berbaring', 0, NULL, NULL, NULL),
(72, 8, '2026-06-06 02:32:58', 'berbaring', 0, NULL, NULL, NULL),
(73, 8, '2026-06-06 02:33:04', 'berbaring', 0, NULL, NULL, NULL),
(74, 8, '2026-06-06 02:33:10', 'berbaring', 0, NULL, NULL, NULL),
(75, 8, '2026-06-06 02:33:15', 'berbaring', 0, NULL, NULL, NULL),
(76, 8, '2026-06-06 02:33:25', 'berbaring', 0, NULL, NULL, NULL),
(77, 8, '2026-06-06 02:33:33', 'berbaring', 0, NULL, NULL, NULL),
(78, 8, '2026-06-06 02:33:39', 'berbaring', 0, NULL, NULL, NULL),
(79, 8, '2026-06-06 02:33:44', 'berbaring', 0, NULL, NULL, NULL),
(80, 8, '2026-06-06 02:33:51', 'berbaring', 0, NULL, NULL, NULL),
(81, 8, '2026-06-06 02:33:57', 'berbaring', 0, NULL, NULL, NULL),
(82, 8, '2026-06-06 02:34:03', 'berbaring', 0, NULL, NULL, NULL),
(83, 8, '2026-06-06 02:41:20', 'berbaring', 0, NULL, NULL, NULL),
(84, 8, '2026-06-06 02:41:33', 'berbaring', 0, NULL, NULL, NULL),
(85, 8, '2026-06-06 02:41:43', 'berbaring', 0, NULL, NULL, NULL),
(86, 8, '2026-06-06 02:41:54', 'berbaring', 0, NULL, NULL, NULL),
(87, 8, '2026-06-06 02:42:03', 'berbaring', 0, NULL, NULL, NULL),
(88, 8, '2026-06-06 02:42:13', 'berbaring', 0, NULL, NULL, NULL),
(89, 8, '2026-06-06 02:42:23', 'berbaring', 0, NULL, NULL, NULL),
(90, 8, '2026-06-06 02:42:29', 'berbaring', 0, NULL, NULL, NULL),
(91, 8, '2026-06-06 02:42:35', 'berbaring', 0, NULL, NULL, NULL),
(92, 8, '2026-06-06 02:42:40', 'berbaring', 0, NULL, NULL, NULL),
(93, 8, '2026-06-06 02:42:46', 'berbaring', 0, NULL, NULL, NULL),
(94, 8, '2026-06-06 02:42:52', 'berbaring', 0, NULL, NULL, NULL),
(95, 8, '2026-06-06 02:43:03', 'berbaring', 0, NULL, NULL, NULL),
(96, 8, '2026-06-06 02:43:10', 'berbaring', 0, NULL, NULL, NULL),
(97, 8, '2026-06-06 02:43:20', 'duduk', 0, NULL, NULL, NULL),
(98, 8, '2026-06-06 02:43:28', 'duduk', 0, NULL, NULL, NULL),
(99, 8, '2026-06-06 02:43:42', 'duduk', 0, NULL, NULL, NULL),
(100, 8, '2026-06-06 02:43:51', 'duduk', 0, NULL, NULL, NULL),
(101, 8, '2026-06-06 02:44:02', 'duduk', 0, NULL, NULL, NULL),
(102, 8, '2026-06-06 02:44:12', 'duduk', 0, NULL, NULL, NULL),
(103, 8, '2026-06-06 02:44:22', 'duduk', 0, NULL, NULL, NULL),
(104, 8, '2026-06-06 02:44:28', 'duduk', 0, NULL, NULL, NULL),
(105, 8, '2026-06-06 02:44:34', 'duduk', 0, NULL, NULL, NULL),
(106, 8, '2026-06-06 02:44:40', 'duduk', 0, NULL, NULL, NULL),
(107, 8, '2026-06-06 02:44:47', 'duduk', 0, NULL, NULL, NULL),
(108, 8, '2026-06-06 02:45:28', 'duduk', 1, NULL, NULL, NULL),
(109, 8, '2026-06-06 02:45:34', 'duduk', 2, NULL, NULL, NULL),
(110, 8, '2026-06-06 02:45:45', 'duduk', 3, NULL, NULL, NULL),
(111, 8, '2026-06-06 02:45:57', 'duduk', 4, NULL, NULL, NULL),
(112, 8, '2026-06-06 02:46:04', 'berbaring', 0, NULL, NULL, NULL),
(113, 8, '2026-06-06 02:46:10', 'berbaring', 0, NULL, NULL, NULL),
(114, 8, '2026-06-06 02:46:16', 'berbaring', 0, NULL, NULL, NULL),
(115, 8, '2026-06-06 02:46:22', 'berbaring', 0, NULL, NULL, NULL),
(116, 8, '2026-06-06 02:49:28', 'duduk', 1, NULL, NULL, NULL),
(117, 8, '2026-06-06 02:49:34', 'duduk', 2, NULL, NULL, NULL),
(118, 8, '2026-06-06 02:49:40', 'duduk', 3, NULL, NULL, NULL),
(119, 8, '2026-06-06 02:49:46', 'duduk', 4, NULL, NULL, NULL),
(120, 8, '2026-06-06 02:51:38', 'duduk', 1, NULL, NULL, NULL),
(121, 8, '2026-06-06 02:51:49', 'duduk', 2, NULL, NULL, NULL),
(122, 8, '2026-06-06 02:51:59', 'duduk', 3, NULL, NULL, NULL),
(123, 8, '2026-06-06 02:52:12', 'duduk', 4, NULL, NULL, NULL),
(124, 8, '2026-06-06 02:52:26', 'duduk', 5, NULL, NULL, NULL),
(125, 8, '2026-06-06 02:52:37', 'duduk', 6, NULL, NULL, NULL),
(126, 8, '2026-06-06 02:52:52', 'duduk', 7, NULL, NULL, NULL),
(127, 8, '2026-06-06 02:53:04', 'duduk', 8, NULL, NULL, NULL),
(128, 8, '2026-06-06 02:53:20', 'duduk', 9, NULL, NULL, NULL),
(129, 8, '2026-06-06 02:53:30', 'duduk', 10, NULL, NULL, NULL),
(130, 8, '2026-06-06 02:57:09', 'berbaring', 1, NULL, NULL, NULL),
(131, 8, '2026-06-06 02:57:21', 'berbaring', 2, NULL, NULL, NULL),
(132, 8, '2026-06-06 02:57:31', 'berbaring', 3, NULL, NULL, NULL),
(133, 8, '2026-06-06 02:57:41', 'berbaring', 4, NULL, NULL, NULL),
(134, 8, '2026-06-06 02:57:55', 'berbaring', 5, NULL, NULL, NULL),
(135, 8, '2026-06-06 02:58:09', 'berbaring', 6, NULL, NULL, NULL),
(136, 8, '2026-06-06 02:58:15', 'berbaring', 7, NULL, NULL, NULL),
(137, 8, '2026-06-06 02:58:20', 'berbaring', 8, NULL, NULL, NULL),
(138, 8, '2026-06-06 02:58:26', 'berbaring', 9, NULL, NULL, NULL),
(139, 8, '2026-06-06 02:58:32', 'berbaring', 10, NULL, NULL, NULL),
(140, 8, '2026-06-06 03:01:21', 'berbaring', 1, NULL, NULL, NULL),
(141, 8, '2026-06-06 03:01:26', 'berbaring', 2, NULL, NULL, NULL),
(142, 8, '2026-06-06 03:01:32', 'berbaring', 3, NULL, NULL, NULL),
(143, 8, '2026-06-06 03:01:38', 'berbaring', 4, NULL, NULL, NULL),
(144, 8, '2026-06-06 03:01:44', 'berbaring', 5, NULL, NULL, NULL),
(145, 8, '2026-06-06 03:01:49', 'berbaring', 6, NULL, NULL, NULL),
(146, 8, '2026-06-06 03:01:55', 'berbaring', 7, NULL, NULL, NULL),
(147, 8, '2026-06-06 03:02:01', 'berbaring', 8, NULL, NULL, NULL),
(148, 8, '2026-06-06 03:02:06', 'berbaring', 9, NULL, NULL, NULL),
(149, 8, '2026-06-06 03:02:12', 'berbaring', 10, NULL, NULL, NULL),
(150, 8, '2026-06-06 03:02:20', 'berbaring', 11, NULL, NULL, NULL),
(151, 8, '2026-06-06 03:02:25', 'berbaring', 12, NULL, NULL, NULL),
(152, 8, '2026-06-06 03:02:31', 'berbaring', 13, NULL, NULL, NULL),
(153, 8, '2026-06-06 03:05:19', 'berbaring', 1, NULL, NULL, NULL),
(154, 8, '2026-06-06 03:05:25', 'berbaring', 2, NULL, NULL, NULL),
(155, 8, '2026-06-06 03:05:31', 'berbaring', 3, NULL, NULL, NULL),
(156, 8, '2026-06-06 03:05:37', 'berbaring', 4, NULL, NULL, NULL),
(157, 8, '2026-06-06 03:05:43', 'berbaring', 5, NULL, NULL, NULL),
(158, 8, '2026-06-06 03:05:49', 'berbaring', 6, NULL, NULL, NULL),
(159, 8, '2026-06-06 03:05:54', 'berbaring', 7, NULL, NULL, NULL),
(160, 8, '2026-06-06 03:06:00', 'berbaring', 8, NULL, NULL, NULL),
(161, 8, '2026-06-06 03:06:05', 'berbaring', 9, NULL, NULL, NULL),
(162, 8, '2026-06-06 03:06:11', 'berbaring', 10, NULL, NULL, NULL),
(163, 8, '2026-06-06 03:06:18', 'berbaring', 11, NULL, NULL, NULL),
(164, 8, '2026-06-06 03:06:24', 'berbaring', 12, NULL, NULL, NULL),
(165, 8, '2026-06-06 03:06:30', 'duduk', 13, NULL, NULL, NULL),
(166, 8, '2026-06-06 03:06:35', 'duduk', 14, NULL, NULL, NULL),
(167, 8, '2026-06-06 03:06:41', 'duduk', 15, NULL, NULL, NULL),
(168, 8, '2026-06-06 03:06:47', 'duduk', 16, NULL, NULL, NULL),
(169, 8, '2026-06-06 03:06:53', 'duduk', 17, NULL, NULL, NULL),
(170, 8, '2026-06-06 03:06:58', 'duduk', 18, NULL, NULL, NULL),
(171, 8, '2026-06-06 03:07:04', 'duduk', 19, NULL, NULL, NULL),
(172, 8, '2026-06-06 03:07:10', 'duduk', 20, NULL, NULL, NULL),
(173, 8, '2026-06-06 03:07:15', 'duduk', 21, NULL, NULL, NULL),
(174, 8, '2026-06-06 03:07:21', 'duduk', 22, NULL, NULL, NULL),
(175, 8, '2026-06-06 03:07:27', 'duduk', 23, NULL, NULL, NULL),
(176, 8, '2026-06-06 03:07:33', 'duduk', 24, NULL, NULL, NULL),
(177, 8, '2026-06-06 03:07:39', 'duduk', 25, NULL, NULL, NULL),
(178, 8, '2026-06-06 03:07:45', 'duduk', 26, NULL, NULL, NULL),
(179, 8, '2026-06-06 03:07:51', 'duduk', 27, NULL, NULL, NULL),
(180, 8, '2026-06-06 03:07:57', 'duduk', 28, NULL, NULL, NULL),
(181, 8, '2026-06-06 03:08:03', 'duduk', 29, NULL, NULL, NULL),
(182, 8, '2026-06-06 03:08:09', 'duduk', 30, NULL, NULL, NULL),
(183, 8, '2026-06-06 03:08:15', 'duduk', 31, NULL, NULL, NULL),
(184, 8, '2026-06-06 03:08:20', 'berbaring', 32, NULL, NULL, NULL),
(185, 8, '2026-06-06 03:08:27', 'berbaring', 33, NULL, NULL, NULL),
(186, 8, '2026-06-06 03:08:34', 'berbaring', 34, NULL, NULL, NULL),
(187, 8, '2026-06-06 03:08:39', 'berbaring', 35, NULL, NULL, NULL),
(188, 8, '2026-06-06 03:08:45', 'berbaring', 36, NULL, NULL, NULL),
(189, 8, '2026-06-06 03:08:51', 'berbaring', 37, NULL, NULL, NULL),
(190, 8, '2026-06-06 03:08:56', 'berbaring', 38, NULL, NULL, NULL),
(191, 8, '2026-06-06 03:09:02', 'berbaring', 39, NULL, NULL, NULL),
(192, 8, '2026-06-06 03:09:08', 'berbaring', 40, NULL, NULL, NULL),
(193, 8, '2026-06-06 03:09:14', 'berbaring', 41, NULL, NULL, NULL),
(194, 8, '2026-06-06 03:09:19', 'berbaring', 42, NULL, NULL, NULL),
(195, 8, '2026-06-06 03:09:25', 'berbaring', 43, NULL, NULL, NULL),
(196, 8, '2026-06-06 03:09:31', 'berbaring', 44, NULL, NULL, NULL),
(197, 8, '2026-06-06 03:09:37', 'berbaring', 45, NULL, NULL, NULL),
(198, 8, '2026-06-06 03:09:43', 'berbaring', 46, NULL, NULL, NULL),
(199, 8, '2026-06-06 03:09:49', 'berbaring', 47, NULL, NULL, NULL),
(200, 8, '2026-06-06 03:09:55', 'berbaring', 48, NULL, NULL, NULL),
(201, 8, '2026-06-06 03:10:01', 'berbaring', 49, NULL, NULL, NULL),
(202, 8, '2026-06-06 03:10:07', 'berbaring', 50, NULL, NULL, NULL),
(203, 8, '2026-06-06 03:10:13', 'berbaring', 51, NULL, NULL, NULL),
(204, 8, '2026-06-06 03:10:22', 'berbaring', 52, NULL, NULL, NULL),
(205, 8, '2026-06-06 03:10:27', 'berbaring', 53, NULL, NULL, NULL),
(206, 8, '2026-06-06 03:10:33', 'berbaring', 54, NULL, NULL, NULL),
(207, 8, '2026-06-06 03:10:39', 'berbaring', 55, NULL, NULL, NULL),
(208, 8, '2026-06-06 03:12:44', 'duduk', 1, NULL, NULL, NULL),
(209, 8, '2026-06-06 03:12:49', 'duduk', 2, NULL, NULL, NULL),
(210, 8, '2026-06-06 03:12:55', 'duduk', 3, NULL, NULL, NULL),
(211, 8, '2026-06-06 03:13:01', 'duduk', 4, NULL, NULL, NULL),
(212, 8, '2026-06-06 03:13:06', 'duduk', 5, NULL, NULL, NULL),
(213, 8, '2026-06-06 03:13:12', 'duduk', 6, NULL, NULL, NULL),
(214, 8, '2026-06-06 03:13:19', 'duduk', 7, NULL, NULL, NULL),
(215, 8, '2026-06-06 03:13:25', 'duduk', 8, NULL, NULL, NULL),
(216, 8, '2026-06-06 03:13:31', 'duduk', 9, NULL, NULL, NULL),
(217, 8, '2026-06-06 03:13:36', 'duduk', 10, NULL, NULL, NULL),
(218, 8, '2026-06-06 03:13:42', 'duduk', 11, NULL, NULL, NULL),
(219, 8, '2026-06-06 03:13:48', 'duduk', 12, NULL, NULL, NULL),
(220, 8, '2026-06-06 03:13:54', 'duduk', 13, NULL, NULL, NULL),
(221, 8, '2026-06-06 03:14:00', 'duduk', 14, NULL, NULL, NULL),
(222, 8, '2026-06-06 03:14:05', 'duduk', 15, NULL, NULL, NULL),
(223, 8, '2026-06-06 03:14:11', 'duduk', 16, NULL, NULL, NULL),
(224, 8, '2026-06-06 03:18:09', 'berbaring', 1, NULL, NULL, NULL),
(225, 8, '2026-06-06 03:18:15', 'berbaring', 2, NULL, NULL, NULL),
(226, 8, '2026-06-06 03:18:21', 'berbaring', 3, NULL, NULL, NULL),
(227, 8, '2026-06-06 03:18:26', 'berbaring', 4, NULL, NULL, NULL),
(228, 8, '2026-06-06 03:18:32', 'berbaring', 5, NULL, NULL, NULL),
(229, 8, '2026-06-06 03:18:38', 'berbaring', 6, NULL, NULL, NULL),
(230, 8, '2026-06-06 03:18:43', 'berbaring', 7, NULL, NULL, NULL),
(231, 8, '2026-06-06 03:18:49', 'berbaring', 8, NULL, NULL, NULL),
(232, 8, '2026-06-06 03:18:55', 'berbaring', 9, NULL, NULL, NULL),
(233, 8, '2026-06-06 03:19:00', 'berbaring', 10, NULL, NULL, NULL),
(234, 8, '2026-06-06 03:19:06', 'berbaring', 11, NULL, NULL, NULL),
(235, 8, '2026-06-06 03:19:11', 'berbaring', 12, NULL, NULL, NULL),
(236, 8, '2026-06-06 03:19:23', 'berbaring', 13, NULL, NULL, NULL),
(237, 8, '2026-06-06 03:22:34', 'duduk', 1, NULL, NULL, NULL),
(238, 8, '2026-06-06 03:22:40', 'duduk', 2, NULL, NULL, NULL),
(239, 8, '2026-06-06 03:22:46', 'duduk', 3, NULL, NULL, NULL),
(240, 8, '2026-06-06 03:22:52', 'duduk', 4, NULL, NULL, NULL),
(241, 8, '2026-06-06 03:22:57', 'duduk', 5, NULL, NULL, NULL),
(242, 8, '2026-06-06 03:23:03', 'duduk', 6, NULL, NULL, NULL),
(243, 8, '2026-06-06 03:23:08', 'duduk', 7, NULL, NULL, NULL),
(244, 8, '2026-06-06 03:23:14', 'duduk', 8, NULL, NULL, NULL),
(245, 8, '2026-06-06 03:23:20', 'duduk', 9, NULL, NULL, NULL),
(246, 8, '2026-06-06 03:23:25', 'duduk', 10, NULL, NULL, NULL),
(247, 8, '2026-06-06 03:23:31', 'duduk', 11, NULL, NULL, NULL),
(248, 8, '2026-06-06 03:23:37', 'duduk', 12, NULL, NULL, NULL),
(249, 8, '2026-06-06 03:23:43', 'duduk', 13, NULL, NULL, NULL),
(250, 8, '2026-06-06 03:23:49', 'duduk', 14, NULL, NULL, NULL),
(251, 8, '2026-06-06 03:23:54', 'duduk', 15, NULL, NULL, NULL),
(252, 8, '2026-06-06 03:24:00', 'duduk', 16, NULL, NULL, NULL),
(253, 8, '2026-06-06 03:24:06', 'duduk', 17, NULL, NULL, NULL),
(254, 8, '2026-06-06 03:24:12', 'duduk', 18, NULL, NULL, NULL),
(255, 8, '2026-06-07 03:03:36', 'duduk', 1, NULL, NULL, NULL),
(256, 8, '2026-06-07 03:03:44', 'duduk', 2, NULL, NULL, NULL),
(257, 8, '2026-06-07 03:03:52', 'duduk', 3, NULL, NULL, NULL),
(258, 8, '2026-06-07 03:03:59', 'duduk', 4, NULL, NULL, NULL),
(259, 8, '2026-06-07 03:04:05', 'duduk', 5, NULL, NULL, NULL),
(260, 8, '2026-06-07 03:04:11', 'duduk', 6, NULL, NULL, NULL),
(261, 8, '2026-06-07 03:04:20', 'duduk', 7, NULL, NULL, NULL),
(262, 8, '2026-06-07 03:04:27', 'duduk', 8, NULL, NULL, NULL),
(263, 8, '2026-06-07 03:04:36', 'duduk', 9, NULL, NULL, NULL),
(264, 8, '2026-06-07 03:04:47', 'berbaring', 10, NULL, NULL, NULL),
(265, 8, '2026-06-07 03:04:57', 'berbaring', 11, NULL, NULL, NULL),
(266, 8, '2026-06-07 03:05:03', 'berbaring', 12, NULL, NULL, NULL),
(267, 8, '2026-06-07 03:05:14', 'berbaring', 13, NULL, NULL, NULL),
(268, 8, '2026-06-07 03:05:20', 'berbaring', 14, NULL, NULL, NULL),
(269, 8, '2026-06-07 03:05:28', 'berbaring', 15, NULL, NULL, NULL),
(270, 8, '2026-06-07 03:05:34', 'berbaring', 16, NULL, NULL, NULL),
(271, 8, '2026-06-07 03:05:40', 'berbaring', 17, NULL, NULL, NULL),
(272, 8, '2026-06-07 03:05:46', 'berbaring', 18, NULL, NULL, NULL),
(273, 8, '2026-06-07 03:05:52', 'berbaring', 19, NULL, NULL, NULL),
(274, 8, '2026-06-07 03:07:57', 'duduk', 1, NULL, NULL, NULL),
(275, 8, '2026-06-07 03:08:03', 'duduk', 2, NULL, NULL, NULL),
(276, 8, '2026-06-07 03:08:12', 'duduk', 3, NULL, NULL, NULL),
(277, 8, '2026-06-07 03:08:18', 'duduk', 4, NULL, NULL, NULL),
(278, 8, '2026-06-07 03:08:23', 'duduk', 5, NULL, NULL, NULL),
(279, 8, '2026-06-07 03:29:57', 'duduk', 1, NULL, NULL, NULL),
(280, 8, '2026-06-07 03:30:10', 'duduk', 2, NULL, NULL, NULL),
(281, 8, '2026-06-07 03:30:16', 'duduk', 3, NULL, NULL, NULL),
(282, 8, '2026-06-07 03:30:22', 'duduk', 4, NULL, NULL, NULL),
(283, 8, '2026-06-07 03:30:28', 'duduk', 5, NULL, NULL, NULL),
(284, 8, '2026-06-07 03:30:34', 'duduk', 6, NULL, NULL, NULL),
(285, 8, '2026-06-07 03:30:40', 'duduk', 7, NULL, NULL, NULL),
(286, 8, '2026-06-07 03:30:46', 'duduk', 8, NULL, NULL, NULL),
(287, 8, '2026-06-07 03:30:53', 'duduk', 9, NULL, NULL, NULL),
(288, 8, '2026-06-07 03:30:59', 'duduk', 10, NULL, NULL, NULL),
(289, 8, '2026-06-07 03:32:24', 'berdiri', 7, NULL, NULL, NULL),
(290, 8, '2026-06-07 03:32:31', 'berdiri', 8, NULL, NULL, NULL),
(291, 8, '2026-06-07 03:32:37', 'berdiri', 9, NULL, NULL, NULL),
(292, 8, '2026-06-07 03:32:43', 'berdiri', 10, NULL, NULL, NULL),
(293, 8, '2026-06-07 03:32:49', 'berdiri', 11, NULL, NULL, NULL),
(294, 8, '2026-06-07 03:32:55', 'berdiri', 12, NULL, NULL, NULL),
(295, 8, '2026-06-07 03:33:02', 'berdiri', 13, NULL, NULL, NULL),
(296, 8, '2026-06-07 03:33:09', 'duduk', 1, NULL, NULL, NULL),
(297, 8, '2026-06-07 03:33:15', 'duduk', 2, NULL, NULL, NULL),
(298, 8, '2026-06-07 03:33:21', 'duduk', 3, NULL, NULL, NULL),
(299, 8, '2026-06-07 03:33:27', 'duduk', 4, NULL, NULL, NULL),
(300, 8, '2026-06-07 03:33:33', 'duduk', 5, NULL, NULL, NULL),
(301, 8, '2026-06-07 03:33:39', 'duduk', 6, NULL, NULL, NULL),
(302, 8, '2026-06-07 03:33:45', 'duduk', 7, NULL, NULL, NULL),
(303, 8, '2026-06-07 03:33:51', 'duduk', 8, NULL, NULL, NULL),
(304, 8, '2026-06-07 03:35:26', 'berdiri', 1, NULL, NULL, NULL),
(305, 8, '2026-06-07 03:35:34', 'berdiri', 2, NULL, NULL, NULL),
(306, 8, '2026-06-07 03:35:44', 'berdiri', 3, NULL, NULL, NULL),
(307, 8, '2026-06-07 03:35:53', 'berdiri', 4, NULL, NULL, NULL),
(308, 8, '2026-06-07 03:36:00', 'berdiri', 5, NULL, NULL, NULL),
(309, 8, '2026-06-07 03:36:09', 'berdiri', 6, NULL, NULL, NULL),
(310, 8, '2026-06-07 03:36:18', 'berdiri', 7, NULL, NULL, NULL),
(311, 7, '2026-06-13 10:58:19', 'berbaring', 1, NULL, NULL, NULL),
(312, 7, '2026-06-13 10:58:25', 'berbaring', 2, NULL, NULL, NULL),
(313, 7, '2026-06-13 10:58:31', 'berbaring', 3, NULL, NULL, NULL),
(314, 7, '2026-06-13 10:58:37', 'berbaring', 4, NULL, NULL, NULL),
(315, 7, '2026-06-13 10:58:44', 'berbaring', 5, NULL, NULL, NULL),
(316, 7, '2026-06-13 10:58:50', 'berbaring', 6, NULL, NULL, NULL),
(317, 7, '2026-06-13 10:58:56', 'berbaring', 7, NULL, NULL, NULL),
(318, 7, '2026-06-13 10:59:01', 'berbaring', 8, NULL, NULL, NULL),
(319, 7, '2026-06-13 10:59:08', 'berbaring', 9, NULL, NULL, NULL),
(320, 7, '2026-06-13 10:59:13', 'duduk', 1, NULL, NULL, NULL),
(321, 7, '2026-06-13 10:59:19', 'duduk', 2, NULL, NULL, NULL),
(322, 7, '2026-06-13 10:59:25', 'duduk', 3, NULL, NULL, NULL),
(323, 7, '2026-06-13 10:59:31', 'duduk', 4, NULL, NULL, NULL),
(324, 7, '2026-06-13 10:59:37', 'duduk', 5, NULL, NULL, NULL),
(325, 7, '2026-06-13 10:59:42', 'duduk', 6, NULL, NULL, NULL),
(326, 7, '2026-06-13 10:59:54', 'duduk', 7, NULL, NULL, NULL),
(327, 7, '2026-06-13 11:00:02', 'duduk', 8, NULL, NULL, NULL),
(328, 7, '2026-06-13 11:00:08', 'duduk', 9, NULL, NULL, NULL),
(329, 7, '2026-06-13 11:00:13', 'duduk', 10, NULL, NULL, NULL),
(330, 7, '2026-06-13 11:00:19', 'duduk', 11, NULL, NULL, NULL),
(331, 7, '2026-06-13 11:00:25', 'duduk', 12, NULL, NULL, NULL),
(332, 7, '2026-06-13 11:00:30', 'duduk', 13, NULL, NULL, NULL),
(333, 7, '2026-06-13 11:00:36', 'duduk', 14, NULL, NULL, NULL),
(334, 7, '2026-06-13 11:00:41', 'duduk', 15, NULL, NULL, NULL),
(335, 7, '2026-06-13 11:00:47', 'duduk', 16, NULL, NULL, NULL),
(336, 7, '2026-06-13 11:00:52', 'duduk', 17, NULL, NULL, NULL),
(337, 7, '2026-06-13 11:00:58', 'duduk', 18, NULL, NULL, NULL),
(338, 7, '2026-06-13 11:01:03', 'duduk', 19, NULL, NULL, NULL),
(339, 7, '2026-06-13 11:01:09', 'duduk', 20, NULL, NULL, NULL),
(340, 7, '2026-06-13 11:01:14', 'duduk', 21, NULL, NULL, NULL),
(341, 7, '2026-06-13 11:01:20', 'duduk', 22, NULL, NULL, NULL),
(342, 7, '2026-06-13 11:01:25', 'berdiri', 1, NULL, NULL, NULL),
(343, 7, '2026-06-13 11:01:31', 'berdiri', 2, NULL, NULL, NULL),
(344, 7, '2026-06-13 11:01:36', 'berdiri', 3, NULL, NULL, NULL),
(345, 7, '2026-06-13 11:01:42', 'berdiri', 4, NULL, NULL, NULL),
(346, 7, '2026-06-13 11:01:47', 'berdiri', 5, NULL, NULL, NULL),
(347, 7, '2026-06-13 11:01:54', 'berdiri', 6, NULL, NULL, NULL),
(348, 7, '2026-06-13 11:01:59', 'berdiri', 7, NULL, NULL, NULL),
(349, 7, '2026-06-13 11:02:05', 'berdiri', 8, NULL, NULL, NULL),
(350, 7, '2026-06-13 11:02:10', 'berdiri', 9, NULL, NULL, NULL),
(351, 7, '2026-06-13 11:02:16', 'berdiri', 10, NULL, NULL, NULL),
(352, 7, '2026-06-13 11:02:21', 'berbaring', 1, NULL, NULL, NULL),
(353, 7, '2026-06-13 11:02:27', 'berbaring', 2, NULL, NULL, NULL),
(354, 7, '2026-06-13 11:02:32', 'berbaring', 3, NULL, NULL, NULL),
(355, 7, '2026-06-13 11:02:38', 'berbaring', 4, NULL, NULL, NULL),
(356, 7, '2026-06-13 11:02:43', 'berbaring', 5, NULL, NULL, NULL),
(357, 7, '2026-06-13 11:02:49', 'berbaring', 6, NULL, NULL, NULL),
(358, 7, '2026-06-13 11:02:55', 'berbaring', 7, NULL, NULL, NULL),
(359, 7, '2026-06-13 11:03:00', 'berbaring', 8, NULL, NULL, NULL),
(360, 7, '2026-06-13 11:03:06', 'berbaring', 9, NULL, NULL, NULL),
(361, 7, '2026-06-13 11:03:11', 'berbaring', 10, NULL, NULL, NULL),
(362, 7, '2026-06-13 11:03:17', 'berbaring', 11, NULL, NULL, NULL),
(363, 7, '2026-06-13 11:03:22', 'berbaring', 12, NULL, NULL, NULL),
(364, 7, '2026-06-13 11:03:27', 'berbaring', 13, NULL, NULL, NULL),
(365, 7, '2026-06-13 11:03:33', 'berbaring', 14, NULL, NULL, NULL),
(366, 7, '2026-06-13 11:03:38', 'berbaring', 15, NULL, NULL, NULL),
(367, 7, '2026-06-13 11:03:44', 'berbaring', 16, NULL, NULL, NULL),
(368, 7, '2026-06-13 11:03:49', 'berdiri', 1, NULL, NULL, NULL),
(369, 7, '2026-06-13 11:03:55', 'berdiri', 2, NULL, NULL, NULL),
(370, 7, '2026-06-13 11:04:00', 'berdiri', 3, NULL, NULL, NULL),
(371, 7, '2026-06-13 11:04:06', 'berdiri', 4, NULL, NULL, NULL),
(372, 7, '2026-06-13 11:04:11', 'berdiri', 5, NULL, NULL, NULL),
(373, 7, '2026-06-13 11:04:18', 'berdiri', 6, NULL, NULL, NULL),
(374, 7, '2026-06-13 11:04:23', 'berdiri', 7, NULL, NULL, NULL),
(375, 7, '2026-06-13 11:04:29', 'berdiri', 8, NULL, NULL, NULL),
(376, 7, '2026-06-13 11:04:34', 'berdiri', 9, NULL, NULL, NULL),
(377, 7, '2026-06-13 11:04:40', 'berdiri', 10, NULL, NULL, NULL),
(378, 7, '2026-06-13 11:04:46', 'berdiri', 11, NULL, NULL, NULL);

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
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`) VALUES
(7, 'tita', 'myscalista@gmail.com', NULL, '$2y$12$R/5hsC9u1Bv71RfF5Z8PGu6umYnP9VO46qeI9j7kviPqUk1uH9mVe', 'U3Qc8Kd5zxXAD50eoRHayEg9uzNUBaO2qogeXh75rZZByoziplP9cBmPdlwf', '2026-04-30 05:43:25', '2026-04-30 05:43:25'),
(8, 'tita', 'tita@gmail.com', NULL, '$2y$12$rlfEE1zgh0g/ZSJHD2S1lOJcGcSjWl5WgzoIWaZ77eDbL./Hoi.bi', 'su4orWd6e3lxCv4HjbuC0ygr8wg1bDc7Z6QmFXP1RU5nwgLYwpo8boDU1mrt', '2026-06-06 02:07:15', '2026-06-06 02:07:15');

-- --------------------------------------------------------

--
-- Table structure for table `web_notifications`
--

CREATE TABLE `web_notifications` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED NOT NULL,
  `title` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `icon` varchar(255) DEFAULT 'fas fa-bell',
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `web_notifications`
--

INSERT INTO `web_notifications` (`id`, `user_id`, `title`, `message`, `icon`, `is_read`, `created_at`, `updated_at`) VALUES
(1, 8, '⚠️ Sedentary Alert', 'Kamu sudah berada pada posisi duduk selama 5 menit. Silakan ubah posisi tubuh.', 'fas fa-exclamation-triangle', 0, '2026-06-07 03:04:05', '2026-06-07 03:04:05'),
(2, 8, '⚠️ Sedentary Alert', 'Kamu sudah berada pada posisi berbaring selama 11 menit. Silakan ubah posisi tubuh.', 'fas fa-exclamation-triangle', 0, '2026-06-07 03:04:57', '2026-06-07 03:04:57'),
(3, 8, '⚠️ Sedentary Alert', 'Kamu sudah berada pada posisi duduk selama 5 menit. Silakan ubah posisi tubuh.', 'fas fa-exclamation-triangle', 0, '2026-06-07 03:08:24', '2026-06-07 03:08:24'),
(4, 8, '⚠️ Sedentary Alert', 'Kamu sudah berada pada posisi duduk selama 5 menit. Silakan ubah posisi tubuh.', 'fas fa-exclamation-triangle', 0, '2026-06-07 03:30:28', '2026-06-07 03:30:28'),
(5, 8, '⚠️ Sedentary Alert', 'Kamu sudah berada pada posisi berdiri selama 8 menit. Silakan ubah posisi tubuh.', 'fas fa-exclamation-triangle', 0, '2026-06-07 03:32:31', '2026-06-07 03:32:31'),
(6, 8, '⚠️ Sedentary Alert', 'Kamu sudah berada pada posisi duduk selama 5 menit. Silakan ubah posisi tubuh.', 'fas fa-exclamation-triangle', 0, '2026-06-07 03:33:33', '2026-06-07 03:33:33'),
(7, 8, '⚠️ Sedentary Alert', 'Kamu sudah berada pada posisi berdiri selama 5 menit. Silakan ubah posisi tubuh.', 'fas fa-exclamation-triangle', 0, '2026-06-07 03:36:00', '2026-06-07 03:36:00'),
(8, 7, '⚠️ Sedentary Alert', 'Kamu sudah berada pada posisi duduk selama 6 menit. Silakan ubah posisi tubuh.', 'fas fa-exclamation-triangle', 0, '2026-06-13 10:59:43', '2026-06-13 10:59:43'),
(9, 7, '⚠️ Sedentary Alert', 'Kamu sudah berada pada posisi berdiri selama 5 menit. Silakan ubah posisi tubuh.', 'fas fa-exclamation-triangle', 0, '2026-06-13 11:01:47', '2026-06-13 11:01:47'),
(10, 7, '⚠️ Sedentary Alert', 'Kamu sudah berada pada posisi berbaring selama 5 menit. Silakan ubah posisi tubuh.', 'fas fa-exclamation-triangle', 0, '2026-06-13 11:02:43', '2026-06-13 11:02:43'),
(11, 7, '⚠️ Sedentary Alert', 'Kamu sudah berada pada posisi berdiri selama 5 menit. Silakan ubah posisi tubuh.', 'fas fa-exclamation-triangle', 0, '2026-06-13 11:04:11', '2026-06-13 11:04:11');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `api_clients`
--
ALTER TABLE `api_clients`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `api_clients_api_key_unique` (`api_key`),
  ADD KEY `api_clients_user_id_foreign` (`user_id`);

--
-- Indexes for table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Indexes for table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Indexes for table `commands`
--
ALTER TABLE `commands`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `devices`
--
ALTER TABLE `devices`
  ADD PRIMARY KEY (`id`),
  ADD KEY `devices_user_id_foreign` (`user_id`);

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
-- Indexes for table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `notification_settings`
--
ALTER TABLE `notification_settings`
  ADD PRIMARY KEY (`id`),
  ADD KEY `notification_settings_user_id_foreign` (`user_id`);

--
-- Indexes for table `sensor_data`
--
ALTER TABLE `sensor_data`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- Indexes for table `web_notifications`
--
ALTER TABLE `web_notifications`
  ADD PRIMARY KEY (`id`),
  ADD KEY `web_notifications_user_id_index` (`user_id`),
  ADD KEY `web_notifications_is_read_index` (`is_read`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `api_clients`
--
ALTER TABLE `api_clients`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `commands`
--
ALTER TABLE `commands`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `devices`
--
ALTER TABLE `devices`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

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
-- AUTO_INCREMENT for table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `notification_settings`
--
ALTER TABLE `notification_settings`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `sensor_data`
--
ALTER TABLE `sensor_data`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=379;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `web_notifications`
--
ALTER TABLE `web_notifications`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `api_clients`
--
ALTER TABLE `api_clients`
  ADD CONSTRAINT `api_clients_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `devices`
--
ALTER TABLE `devices`
  ADD CONSTRAINT `devices_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `notification_settings`
--
ALTER TABLE `notification_settings`
  ADD CONSTRAINT `notification_settings_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `web_notifications`
--
ALTER TABLE `web_notifications`
  ADD CONSTRAINT `web_notifications_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
