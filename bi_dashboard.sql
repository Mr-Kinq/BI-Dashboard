-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 24, 2026 at 06:05 PM
-- Server version: 10.4.28-MariaDB
-- PHP Version: 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `bi_dashboard`
--

-- --------------------------------------------------------

--
-- Table structure for table `operations`
--

CREATE TABLE `operations` (
  `id` int(11) NOT NULL,
  `task_name` varchar(100) DEFAULT NULL,
  `start_time` datetime DEFAULT NULL,
  `end_time` datetime DEFAULT NULL,
  `is_error` tinyint(1) DEFAULT NULL,
  `user_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `operations`
--

INSERT INTO `operations` (`id`, `task_name`, `start_time`, `end_time`, `is_error`, `user_id`) VALUES
(1, 'Order Processing', '2026-02-10 10:00:00', '2026-02-10 10:30:00', 0, 1),
(2, 'Order Processing', '2026-02-11 11:00:00', '2026-02-11 11:50:00', 1, 1),
(3, 'Order Processing', '2026-03-01 09:00:00', '2026-03-01 09:20:00', 0, 1),
(4, 'Order Processing', '2026-02-10 10:00:00', '2026-02-10 10:30:00', 0, 1),
(5, 'Order Processing', '2026-02-11 11:00:00', '2026-02-11 11:50:00', 1, 1),
(6, 'Order Processing', '2026-03-01 09:00:00', '2026-03-01 09:20:00', 0, 1);

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(50) DEFAULT NULL,
  `password` varchar(100) DEFAULT NULL,
  `role` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `password`, `role`) VALUES
(1, 'admin', '1234', 'admin'),
(2, 'user1', '1234', 'user');

-- --------------------------------------------------------

--
-- Table structure for table `user_logs`
--

CREATE TABLE `user_logs` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `login_time` datetime DEFAULT NULL,
  `logout_time` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_logs`
--

INSERT INTO `user_logs` (`id`, `user_id`, `login_time`, `logout_time`) VALUES
(1, 1, '2026-04-15 15:42:58', '2026-04-15 15:43:18'),
(2, 1, '2026-04-17 17:39:34', NULL),
(3, 1, '2026-04-17 17:45:40', NULL),
(4, 1, '2026-04-17 17:49:04', NULL),
(5, 1, '2026-04-17 18:04:50', NULL),
(6, 1, '2026-04-18 17:47:51', NULL),
(7, 1, '2026-04-18 17:50:16', NULL),
(8, 2, '2026-04-18 17:55:14', NULL),
(9, 3, '2026-04-18 17:56:41', NULL),
(10, 1, '2026-04-18 17:59:45', NULL),
(11, 1, '2026-04-19 21:11:03', NULL),
(12, 1, '2026-04-19 21:11:44', NULL),
(13, 1, '2026-04-19 22:11:26', NULL),
(14, 1, '2026-04-19 22:12:05', NULL),
(15, 1, '2026-04-19 22:17:46', NULL),
(16, 1, '2026-04-19 22:31:19', NULL),
(17, 1, '2026-04-20 11:03:18', NULL),
(18, 1, '2026-04-20 11:39:35', NULL),
(19, 1, '2026-04-20 12:39:59', NULL),
(20, 2, '2026-04-20 12:40:52', NULL),
(21, 1, '2026-04-20 12:47:48', NULL),
(22, 1, '2026-04-20 12:47:57', NULL),
(23, 1, '2026-04-20 12:47:58', NULL),
(24, 1, '2026-04-20 12:47:58', NULL),
(25, 1, '2026-04-21 08:27:30', NULL),
(26, 1, '2026-04-21 08:40:37', NULL),
(27, 1, '2026-04-21 08:41:35', NULL),
(28, 1, '2026-04-21 08:49:30', NULL),
(29, 1, '2026-04-21 08:53:06', NULL),
(30, 1, '2026-04-21 08:56:33', NULL),
(31, 1, '2026-04-21 09:02:42', NULL),
(32, 1, '2026-04-21 10:17:16', NULL),
(33, 2, '2026-04-21 10:26:21', NULL),
(34, 1, '2026-04-21 11:02:03', NULL),
(35, 2, '2026-04-21 11:10:31', NULL),
(36, 1, '2026-04-21 11:21:33', NULL),
(37, 2, '2026-04-21 11:22:22', NULL),
(38, 1, '2026-04-21 11:37:10', NULL),
(39, 2, '2026-04-21 11:40:17', NULL),
(40, 1, '2026-04-21 12:03:24', NULL),
(41, 1, '2026-04-21 12:07:24', NULL),
(42, 2, '2026-04-21 12:25:22', NULL),
(43, 1, '2026-04-21 12:26:18', NULL),
(44, 1, '2026-04-21 13:08:20', NULL),
(45, 1, '2026-04-21 13:19:46', NULL),
(46, 1, '2026-04-22 08:20:27', NULL),
(47, 1, '2026-04-22 15:21:44', NULL),
(48, 1, '2026-04-22 15:32:59', NULL),
(49, 1, '2026-04-22 15:34:58', NULL),
(50, 1, '2026-04-22 15:40:15', NULL),
(51, 1, '2026-04-22 16:35:16', NULL),
(52, 1, '2026-04-22 16:46:12', NULL),
(53, 1, '2026-04-22 17:15:25', NULL),
(54, 1, '2026-04-22 17:30:35', NULL),
(55, 1, '2026-04-22 17:47:02', NULL),
(56, 1, '2026-04-22 17:53:56', NULL),
(57, 1, '2026-04-22 17:55:56', NULL),
(58, 1, '2026-04-22 18:22:57', NULL),
(59, 1, '2026-04-22 18:27:12', NULL),
(60, 2, '2026-04-22 18:29:33', NULL),
(61, 1, '2026-04-23 06:07:17', NULL),
(62, 1, '2026-04-23 06:14:20', NULL),
(63, 1, '2026-04-23 07:24:18', NULL),
(64, 1, '2026-04-23 08:30:49', NULL),
(65, 1, '2026-04-23 08:37:30', NULL),
(66, 1, '2026-04-23 08:56:35', NULL),
(67, 1, '2026-04-23 09:14:02', NULL),
(68, 1, '2026-04-23 09:22:21', NULL),
(69, 1, '2026-04-23 09:26:11', NULL),
(70, 1, '2026-04-23 11:34:40', NULL),
(71, 1, '2026-04-23 11:34:40', NULL),
(72, 1, '2026-04-23 12:01:55', NULL),
(73, 1, '2026-04-23 15:13:12', NULL),
(74, 1, '2026-04-23 15:23:16', NULL),
(75, 1, '2026-04-23 16:21:42', NULL),
(76, 1, '2026-04-24 08:41:32', NULL),
(77, 1, '2026-04-24 09:03:44', NULL),
(78, 1, '2026-04-24 09:36:21', NULL),
(79, 1, '2026-04-24 09:36:24', NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `operations`
--
ALTER TABLE `operations`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `user_logs`
--
ALTER TABLE `user_logs`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `operations`
--
ALTER TABLE `operations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `user_logs`
--
ALTER TABLE `user_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=80;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
