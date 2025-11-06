-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Oct 11, 2025 at 12:25 PM
-- Server version: 10.11.14-MariaDB
-- PHP Version: 8.3.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `employees_emp`
--

-- --------------------------------------------------------

--
-- Table structure for table `attendance`
--

CREATE TABLE `attendance` (
  `id` int(11) NOT NULL,
  `employee_id` varchar(50) DEFAULT NULL,
  `name` varchar(100) DEFAULT NULL,
  `login_time` datetime DEFAULT NULL,
  `logout_time` datetime DEFAULT NULL,
  `file_path` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `attendance`
--

INSERT INTO `attendance` (`id`, `employee_id`, `name`, `login_time`, `logout_time`, `file_path`) VALUES
(3, 'EMP7202', 'Aditya Kumar Das', '2025-08-25 13:46:36', '2025-08-25 16:17:53', 'uploads/Work done.xlsx'),
(4, 'EMP2108', 'Grouranga Roy', '2025-08-26 10:53:55', '2025-08-26 10:55:38', 'uploads/Copy of (25-08-2025) Gouranga Roy.xlsx'),
(5, 'EMP1434', 'DEEP CHATTERJEE', '2025-08-26 12:31:30', '2025-08-26 12:31:45', 'uploads/DAILY TASKS.xlsx'),
(6, 'EMP5540', 'JIT SARKAR', '2025-08-26 12:40:40', '2025-08-26 14:51:53', 'uploads/Copy of_(25 & 26-08-2025)__Work_done_-_JIT_SARKAR.xlsx'),
(7, 'EMP2108', 'Grouranga Roy', '2025-08-26 14:02:21', '2025-08-27 16:54:51', 'uploads/Gouranga Roy work done 15.xlsx'),
(8, 'EMP5540', 'JIT SARKAR', '2025-08-26 23:23:27', '2025-08-27 01:15:31', 'uploads/Copy of_(26-08-2025)__Work_done_-_JIT_SARKAR.xlsx'),
(9, 'EMP7202', 'Aditya Kumar Das', '2025-08-27 12:40:48', '2025-08-28 12:59:01', NULL),
(10, 'EMP5540', 'JIT SARKAR', '2025-08-27 23:08:02', '2025-08-28 00:19:02', 'uploads/Copy of_(27-08-2025)__Work_done_-_JIT_SARKAR.xlsx'),
(11, 'EMP7202', 'Aditya Kumar Das', '2025-08-28 12:59:28', '2025-08-28 16:24:11', 'uploads/Work done.xlsx'),
(12, 'EMP2108', 'Grouranga Roy', '2025-08-28 13:37:24', '2025-08-28 16:08:09', 'uploads/Gourango new-7.xlsx'),
(13, 'EMP5540', 'JIT SARKAR', '2025-08-28 18:41:27', '2025-08-28 23:30:21', 'uploads/Copy of_(28-08-2025)__Work_done_-_JIT_SARKAR.xlsx'),
(14, 'EMP2108', 'Grouranga Roy', '2025-08-28 23:12:42', '2025-08-28 23:12:47', NULL),
(15, 'EMP5540', 'JIT SARKAR', '2025-08-29 09:52:19', '2025-08-29 13:31:05', 'uploads/Copy of_(29-08-2025)__Work_done_-_JIT_SARKAR.xlsx'),
(16, 'EMP2108', 'Grouranga Roy', '2025-08-29 12:55:11', '2025-08-29 17:32:02', 'uploads/Copy of Gourango_new (29-08-2025).xlsx'),
(17, 'EMP5540', 'JIT SARKAR', '2025-08-29 19:10:09', '2025-08-29 20:52:28', 'uploads/(2) Copy of_(29-08-2025)__Work_done_-_JIT_SARKAR.xlsx'),
(18, 'EMP7202', 'Aditya Kumar Das', '2025-08-30 13:11:05', '2025-08-30 16:13:08', 'uploads/Work done.xlsx'),
(19, 'EMP2108', 'Grouranga Roy', '2025-08-30 13:35:40', '2025-08-30 15:55:48', 'uploads/Gourango new-8.xlsx'),
(20, 'EMP5540', 'JIT SARKAR', '2025-08-30 16:21:56', '2025-08-30 23:24:16', 'uploads/Copy of_(30-08-2025)__Work_done_-_JIT_SARKAR.xlsx'),
(21, 'EMP7202', 'Aditya Kumar Das', '2025-09-01 13:30:29', '2025-09-01 16:52:46', 'uploads/Work done.xlsx'),
(22, 'EMP2108', 'Grouranga Roy', '2025-09-01 15:58:57', '2025-09-01 16:59:24', NULL),
(23, 'EMP5540', 'JIT SARKAR', '2025-09-01 16:46:13', '2025-09-01 16:59:42', 'uploads/Copy of_(01-09-2025)__Work_done_-_JIT_SARKAR.xlsx'),
(24, 'EMP2108', 'Grouranga Roy', '2025-09-01 21:03:19', '2025-09-01 21:03:34', 'uploads/Copy of Gourango_new (01-09-2025).xlsx'),
(25, 'EMP5540', 'JIT SARKAR', '2025-09-01 23:34:03', '2025-09-02 00:50:31', 'uploads/(2) Copy of_(01-09-2025)__Work_done_-_JIT_SARKAR.xlsx'),
(26, 'EMP5540', 'JIT SARKAR', '2025-09-02 09:40:17', '2025-09-02 10:32:15', 'uploads/Copy of_(02-09-2025)__Work_done_-_JIT_SARKAR.xlsx'),
(27, 'EMP2108', 'Grouranga Roy', '2025-09-02 16:21:22', '2025-09-02 20:08:44', 'uploads/Copy of Gourango_new (02-09-2025).xlsx'),
(28, 'EMP5540', 'JIT SARKAR', '2025-09-02 22:27:56', '2025-09-02 23:38:55', 'uploads/(2) Copy of_(02-09-2025)__Work_done_-_JIT_SARKAR.xlsx'),
(29, 'EMP5540', 'JIT SARKAR', '2025-09-02 23:39:06', '2025-09-02 23:39:19', 'uploads/(2) Copy of_(02-09-2025)__Work_done_-_JIT_SARKAR.xlsx'),
(30, 'EMP7202', 'Aditya Kumar Das', '2025-09-03 12:44:54', '2025-09-03 16:03:04', 'uploads/Work done.xlsx'),
(31, 'EMP2108', 'Grouranga Roy', '2025-09-03 13:32:30', '2025-09-03 15:57:11', 'uploads/Gourango new-9.xlsx'),
(32, 'EMP5540', 'JIT SARKAR', '2025-09-03 21:44:35', '2025-09-04 00:46:43', 'uploads/(2)-Copy of_(04-09-2025)__Work_done_-_JIT_SARKAR.xlsx'),
(33, 'EMP7202', 'Aditya Kumar Das', '2025-09-04 12:40:22', '2025-09-05 12:45:21', NULL),
(34, 'EMP5653', 'Gopal  Halder', '2025-09-05 00:07:53', '2025-09-05 00:08:10', 'uploads/reflex insight.xlsx'),
(35, 'EMP5540', 'JIT SARKAR', '2025-09-05 00:47:05', '2025-09-05 00:47:15', 'uploads/(2)-Copy of_(04-09-2025)__Work_done_-_JIT_SARKAR.xlsx'),
(36, 'EMP2108', 'Grouranga Roy', '2025-09-05 11:31:38', '2025-09-05 12:25:09', NULL),
(37, 'EMP7202', 'Aditya Kumar Das', '2025-09-05 12:45:34', '2025-09-05 16:40:23', 'uploads/Work done.xlsx'),
(38, 'EMP2108', 'Grouranga Roy', '2025-09-05 16:05:50', '2025-09-05 16:06:04', 'uploads/Gourango new-10.xlsx'),
(39, 'EMP5540', 'JIT SARKAR', '2025-09-05 23:09:54', '2025-09-05 23:51:28', 'uploads/Copy of_(05-09-2025)__Work_done_-_JIT_SARKAR.xlsx'),
(40, 'EMP5653', 'Gopal  Halder', '2025-09-06 12:19:55', '2025-09-06 17:48:44', 'uploads/work done.xlsx'),
(41, 'EMP7202', 'Aditya Kumar Das', '2025-09-06 12:54:34', '2025-09-06 16:18:28', 'uploads/Work done.xlsx'),
(42, 'EMP5540', 'JIT SARKAR', '2025-09-06 23:02:31', '2025-09-07 00:01:16', 'uploads/Copy of_(06-09-2025)__Work_done_-_JIT_SARKAR.xlsx'),
(43, 'EMP2108', 'Grouranga Roy', '2025-09-07 13:52:36', '2025-09-08 21:19:53', 'uploads/(2) Copy of Gourango_new (07.09.2025).xlsx'),
(44, 'EMP5540', 'JIT SARKAR', '2025-09-08 09:55:39', '2025-09-08 21:39:30', 'uploads/Copy of_(08-09-2025)__Work_done_-_JIT_SARKAR.xlsx'),
(45, 'EMP7202', 'Aditya Kumar Das', '2025-09-08 12:39:39', '2025-09-08 15:40:47', 'uploads/Work done.xlsx'),
(46, 'EMP5653', 'Gopal  Halder', '2025-09-08 12:48:52', '2025-09-08 17:34:21', 'uploads/work done.xlsx'),
(47, 'EMP2108', 'Grouranga Roy', '2025-09-08 23:17:35', '2025-09-08 23:18:11', 'uploads/Copy of Gourango_new (08.09.2025).xlsx'),
(48, 'EMP7202', 'Aditya Kumar Das', '2025-09-09 13:37:20', '2025-09-09 16:43:04', 'uploads/Work done.xlsx'),
(49, 'EMP2108', 'Grouranga Roy', '2025-09-09 13:42:02', '2025-09-09 16:23:33', NULL),
(50, 'EMP5653', 'Gopal  Halder', '2025-09-09 15:50:50', '2025-09-09 19:39:06', 'uploads/work done.xlsx'),
(51, 'EMP5540', 'JIT SARKAR', '2025-09-09 17:43:45', '2025-09-09 23:55:36', 'uploads/Copy of_(09-09-2025)__Work_done_-_JIT_SARKAR.xlsx'),
(52, 'EMP7202', 'Aditya Kumar Das', '2025-09-10 13:03:27', '2025-09-10 15:58:23', 'uploads/Work done.xlsx'),
(53, 'EMP5653', 'Gopal  Halder', '2025-09-10 13:03:32', '2025-09-10 16:02:19', 'uploads/work done.xlsx'),
(54, 'EMP2108', 'Grouranga Roy', '2025-09-10 14:37:26', '2025-09-10 15:58:28', 'uploads/Gourango new 70.xlsx'),
(55, 'EMP5540', 'JIT SARKAR', '2025-09-10 20:38:46', '2025-09-10 23:57:19', 'uploads/Copy of_(10-09-2025)__Work_done_-_JIT_SARKAR.xlsx'),
(56, 'EMP7202', 'Aditya Kumar Das', '2025-09-11 13:07:00', '2025-09-11 16:07:03', 'uploads/Work done.xlsx'),
(57, 'EMP5653', 'Gopal  Halder', '2025-09-11 14:16:29', '2025-09-11 16:24:13', 'uploads/work done.xlsx'),
(58, 'EMP2108', 'Grouranga Roy', '2025-09-11 15:52:08', '2025-09-11 15:57:26', 'uploads/Gourango new-12.xlsx'),
(59, 'EMP5540', 'JIT SARKAR', '2025-09-11 21:54:57', '2025-09-12 00:24:32', 'uploads/Copy of_(11-09-2025)__Work_done_-_JIT_SARKAR.xlsx'),
(60, 'EMP2108', 'Grouranga Roy', '2025-09-12 14:03:28', '2025-09-12 16:33:12', NULL),
(61, 'EMP5653', 'Gopal  Halder', '2025-09-12 19:06:44', '2025-09-12 22:24:39', 'uploads/work done.xlsx'),
(62, 'EMP5540', 'JIT SARKAR', '2025-09-12 22:04:25', '2025-09-12 23:58:02', 'uploads/Copy of_(12-09-2025)__Work_done_-_JIT_SARKAR.xlsx'),
(63, 'EMP5653', 'Gopal  Halder', '2025-09-13 07:48:09', '2025-09-13 12:38:19', 'uploads/work done.xlsx'),
(64, 'EMP7202', 'Aditya Kumar Das', '2025-09-13 12:39:24', '2025-09-13 15:27:35', 'uploads/Work done.xlsx'),
(65, 'EMP2108', 'Grouranga Roy', '2025-09-13 14:13:17', '2025-09-13 23:22:29', 'uploads/Gourango new-13.xlsx'),
(66, 'EMP5540', 'JIT SARKAR', '2025-09-13 19:49:04', '2025-09-13 23:23:42', 'uploads/(2) Copy of_(13-09-2025)__Work_done_-_JIT_SARKAR.xlsx'),
(67, 'EMP5653', 'Gopal  Halder', '2025-09-15 14:31:33', '2025-09-15 19:45:46', 'uploads/work done.xlsx'),
(68, 'EMP5540', 'JIT SARKAR', '2025-09-15 19:27:39', '2025-09-16 23:50:20', 'uploads/Copy of_(16-09-2025)__Work_done_-_JIT_SARKAR.xlsx'),
(69, 'EMP2108', 'Grouranga Roy', '2025-09-15 22:52:24', '2025-09-15 23:40:08', 'uploads/DOC-20250915-WA0016^.xlsx'),
(70, 'EMP7202', 'Aditya Kumar Das', '2025-09-16 12:42:01', '2025-09-16 16:09:36', 'uploads/Work done.xlsx'),
(71, 'EMP2108', 'Grouranga Roy', '2025-09-16 13:54:51', '2025-09-17 17:02:23', NULL),
(72, 'EMP5653', 'Gopal  Halder', '2025-09-16 14:25:58', '2025-09-16 18:18:27', 'uploads/work done.xlsx'),
(73, 'EMP7202', 'Aditya Kumar Das', '2025-09-17 12:46:34', '2025-09-17 15:18:30', 'uploads/Work done.xlsx'),
(74, 'EMP5653', 'Gopal  Halder', '2025-09-17 15:25:35', '2025-09-17 19:22:29', 'uploads/work done.xlsx'),
(75, 'EMP2108', 'Grouranga Roy', '2025-09-17 19:48:51', '2025-09-17 19:50:34', 'uploads/DOC-20250915-WA0016^.xlsx'),
(76, 'EMP5540', 'JIT SARKAR', '2025-09-17 22:26:35', '2025-09-17 23:57:12', 'uploads/Copy of_(17-09-2025)__Work_done_-_JIT_SARKAR.xlsx'),
(77, 'EMP7202', 'Aditya Kumar Das', '2025-09-18 13:18:05', '2025-09-18 16:13:48', 'uploads/Work done.xlsx'),
(78, 'EMP5653', 'Gopal  Halder', '2025-09-18 13:31:33', '2025-09-18 18:18:10', 'uploads/work done.xlsx'),
(79, 'EMP2108', 'Grouranga Roy', '2025-09-18 17:51:03', '2025-09-18 17:51:18', 'uploads/Gourango new-14.xlsx'),
(80, 'EMP5540', 'JIT SARKAR', '2025-09-18 20:11:24', '2025-09-18 23:47:40', 'uploads/Copy of_(18-09-2025)__Work_done_-_JIT_SARKAR.xlsx'),
(81, 'EMP7202', 'Aditya Kumar Das', '2025-09-19 12:47:24', '2025-09-19 15:56:27', 'uploads/Work done.xlsx'),
(82, 'EMP2108', 'Grouranga Roy', '2025-09-19 12:54:54', '2025-09-19 20:19:42', 'uploads/Gouranga Roy 20.xlsx'),
(83, 'EMP5540', 'JIT SARKAR', '2025-09-19 20:34:24', '2025-09-19 23:28:35', 'uploads/Copy of_(19-09-2025)__Work_done_-_JIT_SARKAR.xlsx'),
(84, 'EMP5540', 'JIT SARKAR', '2025-09-20 11:05:08', '2025-09-21 00:33:11', 'uploads/Copy of_(20-09-2025)__Work_done_-_JIT_SARKAR.xlsx'),
(85, 'EMP2108', 'Grouranga Roy', '2025-09-20 11:11:06', '2025-09-20 15:32:15', 'uploads/Gourango new-15.xlsx'),
(86, 'EMP7202', 'Aditya Kumar Das', '2025-09-20 12:52:02', '2025-09-20 15:24:26', 'uploads/Work done.xlsx'),
(87, 'EMP2108', 'Grouranga Roy', '2025-09-22 11:35:54', '2025-09-22 15:39:33', 'uploads/Gourango new-16.xlsx'),
(88, 'EMP7202', 'Aditya Kumar Das', '2025-09-22 12:52:14', '2025-09-22 15:35:10', 'uploads/Work done.xlsx'),
(89, 'EMP5540', 'JIT SARKAR', '2025-09-22 17:40:55', '2025-09-22 23:34:05', 'uploads/Copy of_(22-09-2025)__Work_done_-_JIT_SARKAR.xlsx'),
(90, 'EMP2108', 'Grouranga Roy', '2025-09-23 11:04:37', '2025-09-23 15:26:32', 'uploads/Gourango new-18.xlsx'),
(91, 'EMP7202', 'Aditya Kumar Das', '2025-09-23 13:02:50', '2025-09-23 16:06:32', 'uploads/Work done.xlsx'),
(92, 'EMP5653', 'Gopal  Halder', '2025-09-23 15:16:29', '2025-09-23 19:56:32', 'uploads/work done.xlsx'),
(93, 'EMP5540', 'JIT SARKAR', '2025-09-23 21:27:47', '2025-09-24 00:07:51', 'uploads/Copy of_(23-09-2025)__Work_done_-_JIT_SARKAR.xlsx'),
(94, 'EMP5653', 'Gopal  Halder', '2025-09-24 10:15:11', '2025-09-25 14:10:54', 'uploads/work done.xlsx'),
(95, 'EMP2108', 'Grouranga Roy', '2025-09-24 11:05:03', '2025-09-24 14:27:38', 'uploads/Gouranga Roy work done 6.xlsx'),
(96, 'EMP7202', 'Aditya Kumar Das', '2025-09-24 11:48:24', '2025-09-26 12:34:23', NULL),
(97, 'EMP5540', 'JIT SARKAR', '2025-09-24 23:44:28', '2025-09-25 11:39:08', 'uploads/Copy of_(24-09-2025)__Work_done_-_JIT_SARKAR.xlsx'),
(98, 'EMP2108', 'Grouranga Roy', '2025-09-25 11:37:57', '2025-09-25 16:05:45', 'uploads/Gourango new(1).xlsx'),
(99, 'EMP5653', 'Gopal  Halder', '2025-09-25 14:10:59', '2025-09-25 17:57:10', 'uploads/work done.xlsx'),
(100, 'EMP5540', 'JIT SARKAR', '2025-09-25 18:31:05', '2025-09-26 00:10:55', 'uploads/Copy of_(25-09-2025)__Work_done_-_JIT_SARKAR.xlsx'),
(101, 'EMP7202', 'Aditya Kumar Das', '2025-09-26 12:39:24', '2025-09-26 15:47:08', 'uploads/Work done.xlsx'),
(102, 'EMP2108', 'Grouranga Roy', '2025-09-26 12:43:39', '2025-09-26 17:10:15', 'uploads/Gourango new(1).xlsx'),
(103, 'EMP5653', 'Gopal  Halder', '2025-09-26 15:13:36', '2025-09-26 19:15:32', 'uploads/work done.xlsx'),
(104, 'EMP7202', 'Aditya Kumar Das', '2025-09-27 12:33:44', '2025-09-27 16:16:34', 'uploads/Work done.xlsx'),
(105, 'EMP2108', 'Grouranga Roy', '2025-09-27 12:56:36', '2025-09-27 17:45:06', NULL),
(106, 'EMP5653', 'Gopal  Halder', '2025-09-27 14:05:53', '2025-09-27 17:17:10', 'uploads/work done.xlsx'),
(107, 'EMP2108', 'Grouranga Roy', '2025-09-27 18:07:49', '2025-09-27 18:08:36', 'uploads/Gourango new(1).xlsx'),
(108, 'EMP5540', 'JIT SARKAR', '2025-09-27 22:26:43', '2025-09-30 10:36:02', 'uploads/Copy of_(27-09-2025)__Work_done_-_JIT_SARKAR.xlsx'),
(109, 'EMP2108', 'Grouranga Roy', '2025-10-03 10:19:12', '2025-10-03 13:57:19', 'uploads/Gouranga work done new.xlsx'),
(110, 'EMP5540', 'JIT SARKAR', '2025-10-03 21:58:05', '2025-10-03 23:23:18', 'uploads/Copy of_(03-10-2025)__Work_done_-_JIT_SARKAR.xlsx'),
(111, 'EMP7202', 'Aditya Kumar Das', '2025-10-04 12:40:51', '2025-10-04 16:45:29', 'uploads/Work done.xlsx'),
(112, 'EMP2108', 'Grouranga Roy', '2025-10-04 13:05:04', '2025-10-04 16:25:42', NULL),
(113, 'EMP2108', 'Grouranga Roy', '2025-10-04 16:25:45', '2025-10-04 16:25:52', 'uploads/Gouranga work done new.xlsx'),
(114, 'EMP5540', 'JIT SARKAR', '2025-10-04 16:27:31', '2025-10-04 23:00:24', 'uploads/Copy of_(04-10-2025)__Work_done_-_JIT_SARKAR.xlsx'),
(115, 'EMP7202', 'Aditya Kumar Das', '2025-10-06 16:03:09', '2025-10-06 16:03:22', 'uploads/Work done.xlsx'),
(116, 'EMP2108', 'Grouranga Roy', '2025-10-06 16:31:03', '2025-10-06 16:31:55', NULL),
(117, 'EMP2108', 'Grouranga Roy', '2025-10-06 16:31:57', '2025-10-06 16:32:05', 'uploads/Gouranga work done new.xlsx'),
(118, 'EMP5540', 'JIT SARKAR', '2025-10-06 23:02:06', '2025-10-07 00:02:38', 'uploads/Copy of_(07-10-2025)__Work_done_-_JIT_SARKAR.xlsx'),
(119, 'EMP5540', 'JIT SARKAR', '2025-10-07 11:55:18', '2025-10-08 00:28:16', 'uploads/Copy of_(08-10-2025)__Work_done_-_JIT_SARKAR.xlsx'),
(120, 'EMP2108', 'Grouranga Roy', '2025-10-07 12:33:45', '2025-10-07 14:16:36', 'uploads/Gouranga work done new.xlsx'),
(121, 'EMP7202', 'Aditya Kumar Das', '2025-10-07 12:36:36', '2025-10-07 16:41:02', 'uploads/Work done.xlsx'),
(122, 'EMP5540', 'JIT SARKAR', '2025-10-08 00:28:23', '2025-10-08 00:29:35', NULL),
(123, 'EMP5540', 'JIT SARKAR', '2025-10-08 00:29:41', '2025-10-08 00:29:58', 'uploads/Copy of_(07-10-2025)__Work_done_-_JIT_SARKAR (new).xlsx'),
(124, 'EMP5540', 'JIT SARKAR', '2025-10-08 21:50:15', '2025-10-09 00:33:14', 'uploads/Copy of_(08-10-2025)__Work_done_-_JIT_SARKAR (new).xlsx'),
(125, 'EMP7202', 'Aditya Kumar Das', '2025-10-09 12:45:57', '2025-10-09 16:34:27', 'uploads/Work done.xlsx'),
(126, 'EMP2108', 'Grouranga Roy', '2025-10-09 12:55:51', '2025-10-09 16:38:22', 'uploads/Gouranga work done new.xlsx'),
(127, 'EMP5540', 'JIT SARKAR', '2025-10-09 23:31:51', '2025-10-09 23:59:49', 'uploads/Copy of_(09-10-2025)__Work_done_-_JIT_SARKAR (new).xlsx'),
(128, 'EMP7202', 'Aditya Kumar Das', '2025-10-10 12:34:16', '2025-10-10 16:23:00', 'uploads/Work done.xlsx'),
(129, 'EMP2108', 'Grouranga Roy', '2025-10-10 17:29:15', '2025-10-10 17:29:24', NULL),
(130, 'EMP5540', 'JIT SARKAR', '2025-10-10 23:49:23', NULL, NULL),
(131, 'EMP2108', 'Grouranga Roy', '2025-10-11 12:23:35', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `attendance_files`
--

CREATE TABLE `attendance_files` (
  `id` int(11) NOT NULL,
  `filename` varchar(255) NOT NULL,
  `uploaded_by` varchar(255) DEFAULT NULL,
  `assigned_to` int(11) NOT NULL,
  `uploaded_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `attendance_files`
--

INSERT INTO `attendance_files` (`id`, `filename`, `uploaded_by`, `assigned_to`, `uploaded_at`) VALUES
(1, '1756389663_REPORT UPTO 25-08-25.xlsx', NULL, 2, '2025-08-28 14:01:03'),
(2, '1756697654_REPORT UPTO 30-08-25.xlsx', NULL, 2, '2025-09-01 03:34:14');

-- --------------------------------------------------------

--
-- Table structure for table `register`
--

CREATE TABLE `register` (
  `id` int(11) NOT NULL,
  `employee_id` varchar(10) NOT NULL,
  `fname` varchar(30) NOT NULL,
  `lname` varchar(20) NOT NULL,
  `email` varchar(40) NOT NULL,
  `number` varchar(14) NOT NULL,
  `gender` varchar(10) NOT NULL,
  `nationality` varchar(20) NOT NULL,
  `dob` varchar(10) DEFAULT NULL,
  `address` varchar(100) NOT NULL,
  `qualification` varchar(20) NOT NULL,
  `joining` varchar(10) DEFAULT NULL,
  `photo` varchar(80) NOT NULL,
  `password` varchar(255) DEFAULT NULL,
  `register_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `register`
--

INSERT INTO `register` (`id`, `employee_id`, `fname`, `lname`, `email`, `number`, `gender`, `nationality`, `dob`, `address`, `qualification`, `joining`, `photo`, `password`, `register_at`) VALUES
(2, 'EMP7202', 'Aditya', 'Kumar Das', 'adityakumardas6295@gmail.com', '9635020945', 'Male', 'Indian', '28-11-2005', 'Ranaghat , Nadia', '12th', '01-08-2025', 'WhatsApp Image 2025-08-01 at 1.04.50 PM.jpeg', 'aditya6295', '2025-08-25 08:16:14'),
(3, 'EMP2108', 'Grouranga', 'Roy', 'raykristen6@gmail.com', '8945073857', 'Male', 'Indian', '20-11-2005', 'Ranaghat', '12th', '01-08-2025', '50de777c-18d7-4038-8c82-526b1a681780.jpg', '8945073857', '2025-08-26 05:22:42'),
(4, 'EMP1434', 'DEEP', 'CHATTERJEE', 'fashionelite722@gmail.com', '9903534848', 'Male', 'Indian', '20-01-2006', 'SHAKAHARI PARA , RANAGHAT , NADIA , 741201', '12th', '26-08-2025', 'MYSELF.jpeg', '9903534848', '2025-08-26 06:20:26'),
(5, 'EMP5540', 'JIT', 'SARKAR', 'galaxy288205@gmail.com', '9064213577', 'Male', 'Indian', '28-08-2005', 'AMULLYA PRAMANICK ROAD, RANAGHAT, NADIA, WEST BENGAL â€“ 741201', '12th', '01-08-2025', '(Final) My passport size (For Technodome Register).png', '9064213577', '2025-08-26 07:09:30'),
(6, 'EMP5653', 'Gopal ', 'Halder', 'gh5003946@gmail.com', '8597248203', 'Male', 'Indian', '17-06-2005', 'Kalinarayan pur, Nadia', '12th', '01-08-2025', 'gopal.jpg', 'gH5/0!@0#Ag#8', '2025-08-27 15:58:38'),
(7, 'EMP8805', 'SAYAN', 'MEDYA', 'sayanmedya1997@gmail.com', '9883599330', 'Male', 'Indian', '19-04-1997', 'VILL - SRIDHARPUR, POST - SALDA, DIST - BANKURA, STATE - WEST BENGAL, PIN - 722122', 'Graduate', '06-10-2025', 'SAYAN PH.jpg', 'Sayan@123', '2025-09-21 04:42:33'),
(8, 'EMP9823', 'Ananya', 'Saha', 'sahabakul72@gmail.com', '9734271237', 'Female', 'Indian', '30-07-2007', 'Bishnupur, Bankura', '12th', '06-10-2025', 'WhatsApp Image 2025-09-21 at 10.12.02 AM.jpeg', 'sahaananya66', '2025-09-21 04:43:02');

-- --------------------------------------------------------

--
-- Table structure for table `role`
--

CREATE TABLE `role` (
  `id` int(11) NOT NULL,
  `role_name` varchar(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `role`
--

INSERT INTO `role` (`id`, `role_name`) VALUES
(1, 'super_admin'),
(2, 'admin');

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL,
  `role_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`id`, `username`, `password`, `role_id`) VALUES
(1, 'admin', '1234', 1),
(2, 'Mallabhum', 'Mallabhum123#', 2);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `attendance`
--
ALTER TABLE `attendance`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `attendance_files`
--
ALTER TABLE `attendance_files`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `register`
--
ALTER TABLE `register`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `role`
--
ALTER TABLE `role`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `attendance`
--
ALTER TABLE `attendance`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=132;

--
-- AUTO_INCREMENT for table `attendance_files`
--
ALTER TABLE `attendance_files`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `register`
--
ALTER TABLE `register`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `role`
--
ALTER TABLE `role`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
