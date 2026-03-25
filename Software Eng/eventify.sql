-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 22, 2025 at 07:41 PM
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
-- Database: `eventify`
--

-- --------------------------------------------------------

--
-- Table structure for table `events`
--

CREATE TABLE `events` (
  `id` int(11) NOT NULL,
  `title` varchar(150) NOT NULL,
  `description` text NOT NULL,
  `venue` varchar(150) NOT NULL,
  `date` date NOT NULL,
  `time` time NOT NULL,
  `category` varchar(100) NOT NULL,
  `capacity` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `status` enum('active','cancelled','sold_out') DEFAULT 'active',
  `has_seats` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `events`
--

INSERT INTO `events` (`id`, `title`, `description`, `venue`, `date`, `time`, `category`, `capacity`, `price`, `status`, `has_seats`, `created_at`) VALUES
(1, 'Drama Theatre Show', 'Step into a world of emotion and storytelling with the Drama Theatre Show at Alexandria Cultural Center. This performance blends classic stagecraft with modern themes, delivering a powerful narrative that explores love, loss, and redemption. A must-see for theatre lovers seeking depth and artistry.', 'Alexandria Cultural Center', '2025-12-05', '18:00:00', 'Theatre', 299, 150.00, 'active', 1, '2025-12-07 13:58:57'),
(2, 'Charity Football Match', 'Join us at Cairo Stadium for a thrilling Charity Football Match where sports meet purpose. Local teams compete in a high-energy game to raise funds for community initiatives. Expect passionate play, lively crowds, and a cause worth cheering for — every ticket supports change.', 'Cairo Stadium', '2025-12-10', '17:00:00', 'Sports', 999, 100.00, 'active', 1, '2025-12-07 13:58:57'),
(3, 'Open Mic Comedy Night', 'The Spot Mall in New Cairo hosts a night of raw humor and rising talent. Open Mic Comedy Night invites comedians of all levels to take the stage and share their wit. From clever one-liners to hilarious storytelling, it’s a spontaneous, laughter-filled evening you won’t forget.', 'The Spot Mall, New Cairo', '2025-12-20', '20:00:00', 'Comedy', 199, 75.00, 'active', 1, '2025-12-07 13:58:57'),
(4, 'Art Exhibition', 'Discover a curated collection of contemporary and classic works at the Cairo Art Museum. This Art Exhibition showcases bold expressions, intricate techniques, and thought-provoking themes across painting, sculpture, and mixed media. A visual journey for art enthusiasts and curious minds alike.', 'Cairo Art Museum', '2026-01-12', '10:00:00', 'Art', 149, 50.00, 'active', 1, '2025-12-07 13:58:57'),
(5, 'Film Festival', 'Experience cinematic brilliance at the Egyptian Cinema Hall’s annual Film Festival. Featuring award-winning films, indie gems, and regional premieres, this event celebrates storytelling through the lens. Engage with directors, attend panels, and immerse yourself in the magic of film.', 'Egyptian Cinema Hall', '2026-01-29', '15:00:00', 'Film', 599, 250.00, 'cancelled', 1, '2025-12-07 13:58:57'),
(6, 'tul8te', 'concert for who loves the different music taste', 'el arena, el malahy', '2026-12-05', '19:00:00', 'concert', 0, 950.00, 'sold_out', 0, '2025-12-07 13:58:57'),
(7, 'Concert Night 2025', 'A high-energy celebration of sound and spectacle, Concert Night 2025 brings together top regional artists for an electrifying evening of live music, immersive lighting, and unforgettable crowd moments. Whether you are into pop, rock, or fusion, this night promises a sonic journey like no other.', 'Cairo Opera House', '2026-11-22', '19:00:00', 'Music', 499, 250.00, 'active', 1, '2025-12-07 13:58:57');

-- --------------------------------------------------------

--
-- Table structure for table `logs`
--

CREATE TABLE `logs` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `action` varchar(255) NOT NULL,
  `status` enum('success','warning','error') NOT NULL DEFAULT 'success',
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `logs`
--

INSERT INTO `logs` (`id`, `user_id`, `action`, `status`, `timestamp`) VALUES
(1, 1, 'User logged in: seifahmed@gmail.com', 'success', '2025-12-06 20:10:07'),
(2, 2, 'User logged in: youssef@gmail.com', 'success', '2025-12-06 20:10:33'),
(3, 3, 'User logged in: jana@gmail.com', 'success', '2025-12-06 20:10:46'),
(4, 2, 'User logged in: youssef@gmail.com', 'success', '2025-12-06 20:12:22'),
(5, 1, 'User logged in: seifahmed@gmail.com', 'success', '2025-12-06 20:16:05'),
(6, 1, 'Updated event ID 7', 'success', '2025-12-06 20:16:29'),
(7, 2, 'User logged in: youssef@gmail.com', 'success', '2025-12-06 20:48:03'),
(8, 1, 'User logged in: seifahmed@gmail.com', 'success', '2025-12-06 20:48:25'),
(9, 1, 'User logged in: seifahmed@gmail.com', 'success', '2025-12-06 21:03:10'),
(10, 2, 'User logged in: youssef@gmail.com', 'success', '2025-12-06 21:03:32'),
(11, 1, 'User logged in: seifahmed@gmail.com', 'success', '2025-12-06 21:08:27'),
(12, 2, 'User logged in: youssef@gmail.com', 'success', '2025-12-06 21:08:49'),
(13, 2, 'User logged in: youssef@gmail.com', 'success', '2025-12-06 21:11:21'),
(14, NULL, 'Failed login attempt for email: jana@gmail.com', 'warning', '2025-12-06 21:11:47'),
(15, 1, 'User logged in: seifahmed@gmail.com', 'success', '2025-12-06 21:12:03'),
(16, 2, 'User logged in: youssef@gmail.com', 'success', '2025-12-06 21:14:09'),
(17, 2, 'User logged in: youssef@gmail.com', 'success', '2025-12-06 21:15:50'),
(18, 2, 'User logged in: youssef@gmail.com', 'success', '2025-12-07 12:02:42'),
(19, 1, 'User logged in: seifahmed@gmail.com', 'success', '2025-12-07 12:03:59'),
(20, 1, 'User logged in: seifahmed@gmail.com', 'success', '2025-12-07 12:13:58'),
(21, 1, 'Updated user ID 3 (jana@gmail.com)', 'success', '2025-12-07 12:19:51'),
(22, NULL, 'Viewed event ID 1', 'success', '2025-12-07 12:33:21'),
(23, NULL, 'Viewed event ID 1', 'success', '2025-12-07 12:33:28'),
(24, NULL, 'Viewed event ID 1', 'success', '2025-12-07 12:33:40'),
(25, NULL, 'Viewed event ID 1', 'success', '2025-12-07 12:34:04'),
(26, NULL, 'Viewed event ID 6', 'success', '2025-12-07 12:34:45'),
(27, NULL, 'Viewed event ID 2', 'success', '2025-12-07 12:39:09'),
(28, NULL, 'Viewed event ID 2', 'success', '2025-12-07 12:40:04'),
(29, NULL, 'Viewed event ID 2', 'success', '2025-12-07 12:40:56'),
(30, NULL, 'Viewed event ID 2', 'success', '2025-12-07 12:41:25'),
(31, NULL, 'Viewed event ID 2', 'success', '2025-12-07 12:42:46'),
(32, NULL, 'Viewed event ID 3', 'success', '2025-12-07 12:43:04'),
(33, NULL, 'Viewed event ID 1', 'success', '2025-12-07 12:48:53'),
(34, 2, 'User logged in: youssef@gmail.com', 'success', '2025-12-07 12:49:15'),
(35, 2, 'User logged in: youssef@gmail.com', 'success', '2025-12-07 12:52:50'),
(36, NULL, 'Viewed event ID 2', 'success', '2025-12-07 12:56:08'),
(37, 2, 'User logged in: youssef@gmail.com', 'success', '2025-12-07 13:05:19'),
(38, 2, 'User logged in: youssef@gmail.com', 'success', '2025-12-07 13:05:38'),
(39, 2, 'Viewed event ID 5', 'success', '2025-12-07 13:05:52'),
(40, 2, 'Viewed event ID 5', 'success', '2025-12-07 13:06:06'),
(41, 2, 'Viewed event ID 5', 'success', '2025-12-07 13:06:14'),
(42, 1, 'User logged in: seifahmed@gmail.com', 'success', '2025-12-07 14:03:33'),
(43, 3, 'User logged in: jana@gmail.com', 'success', '2025-12-07 14:03:56'),
(44, 3, 'Viewed dashboard', 'success', '2025-12-07 14:03:56'),
(45, 3, 'Viewed event ID 1', 'success', '2025-12-07 14:05:30'),
(46, 3, 'Successful checkout for event ID 1', 'success', '2025-12-07 14:05:52'),
(47, 3, 'Viewed dashboard', 'success', '2025-12-07 14:05:57'),
(48, NULL, 'Viewed event ID 1', 'success', '2025-12-07 14:06:05'),
(49, NULL, 'Viewed event ID 2', 'success', '2025-12-07 14:06:13'),
(50, 1, 'User logged in: seifahmed@gmail.com', 'success', '2025-12-07 14:06:26'),
(51, 3, 'User logged in: jana@gmail.com', 'success', '2025-12-07 14:08:06'),
(52, 3, 'Viewed dashboard', 'success', '2025-12-07 14:08:06'),
(53, 3, 'Viewed dashboard', 'success', '2025-12-07 14:13:48'),
(54, 3, 'Viewed dashboard', 'success', '2025-12-07 14:13:52'),
(55, 3, 'Viewed dashboard', 'success', '2025-12-07 14:14:07'),
(56, NULL, 'Viewed event ID 2', 'success', '2025-12-07 14:14:12'),
(57, 2, 'User logged in: youssef@gmail.com', 'success', '2025-12-07 19:25:33'),
(58, 2, 'Viewed dashboard', 'success', '2025-12-07 19:25:33'),
(59, 3, 'User logged in: jana@gmail.com', 'success', '2025-12-07 19:26:16'),
(60, 3, 'Viewed dashboard', 'success', '2025-12-07 19:26:16'),
(61, 2, 'User logged in: youssef@gmail.com', 'success', '2025-12-07 19:30:42'),
(62, 2, 'Viewed dashboard', 'success', '2025-12-07 19:30:42'),
(63, 3, 'User logged in: jana@gmail.com', 'success', '2025-12-07 19:43:06'),
(64, 3, 'Viewed dashboard', 'success', '2025-12-07 19:43:06'),
(65, 3, 'Viewed dashboard', 'success', '2025-12-07 19:44:35'),
(66, 3, 'User logged in: jana@gmail.com', 'success', '2025-12-07 19:52:14'),
(67, 3, 'Viewed dashboard', 'success', '2025-12-07 19:52:14'),
(68, 1, 'User logged in: seifahmed@gmail.com', 'success', '2025-12-07 19:58:51'),
(69, 1, 'Created new user: ali@gmail.com', 'success', '2025-12-07 19:59:13'),
(70, 1, 'Updated user ID 4 (ali@gmail.com)', 'success', '2025-12-07 19:59:38'),
(71, 1, 'Deleted user ID 4', 'success', '2025-12-07 19:59:43'),
(72, NULL, 'Viewed home events list', 'success', '2025-12-07 21:41:59'),
(73, 2, 'User logged in: youssef@gmail.com', 'success', '2025-12-07 21:42:36'),
(74, 2, 'Viewed dashboard', 'success', '2025-12-07 21:42:36'),
(75, 2, 'Viewed full events list', 'success', '2025-12-07 21:42:39'),
(76, 1, 'User logged in: seifahmed@gmail.com', 'success', '2025-12-07 21:45:10'),
(77, 1, 'Viewed admin dashboard', 'success', '2025-12-07 21:45:10'),
(78, 1, 'Viewed audit logs', 'success', '2025-12-07 21:45:17'),
(79, 1, 'Viewed admin dashboard', 'success', '2025-12-07 21:45:33'),
(80, 1, 'Viewed audit logs', 'success', '2025-12-07 21:45:35'),
(81, 1, 'Viewed audit logs', 'success', '2025-12-07 22:00:40'),
(82, NULL, 'Viewed home events list', 'success', '2025-12-07 22:00:49'),
(83, NULL, 'Viewed home events list', 'success', '2025-12-07 22:01:36'),
(84, NULL, 'Viewed home events list', 'success', '2025-12-08 16:59:24'),
(85, NULL, 'Viewed home events list', 'success', '2025-12-08 16:59:25'),
(86, NULL, 'Viewed event ID 2', 'success', '2025-12-08 16:59:55'),
(87, NULL, 'Viewed home events list', 'success', '2025-12-08 16:59:58'),
(88, NULL, 'Viewed home events list', 'success', '2025-12-08 17:00:01'),
(89, NULL, 'Viewed home events list', 'success', '2025-12-08 17:00:48'),
(90, NULL, 'Viewed event ID 4', 'success', '2025-12-08 17:00:51'),
(91, 1, 'User logged in: seifahmed@gmail.com', 'success', '2025-12-08 17:05:56'),
(92, 1, 'Viewed admin dashboard', 'success', '2025-12-08 17:05:56'),
(93, 1, 'Viewed events list', 'success', '2025-12-08 17:15:17'),
(94, 1, 'Viewed audit logs', 'success', '2025-12-08 17:15:19'),
(95, 2, 'User logged in: youssef@gmail.com', 'success', '2025-12-08 17:15:38'),
(96, 2, 'Viewed dashboard', 'success', '2025-12-08 17:16:10'),
(97, 3, 'User logged in: jana@gmail.com', 'success', '2025-12-08 17:16:41'),
(98, 3, 'Viewed dashboard', 'success', '2025-12-08 17:16:41'),
(99, 3, 'Viewed dashboard', 'success', '2025-12-08 17:21:50'),
(100, 3, 'Viewed dashboard', 'success', '2025-12-08 17:21:51'),
(101, 3, 'Viewed dashboard', 'success', '2025-12-08 17:22:39'),
(102, 3, 'Viewed full events list', 'success', '2025-12-08 17:22:41'),
(103, 3, 'Viewed event ID 1', 'success', '2025-12-08 17:22:42'),
(104, 3, 'Viewed event ID 1', 'success', '2025-12-08 17:23:49'),
(105, 3, 'Viewed full events list', 'success', '2025-12-08 17:23:50'),
(106, 3, 'Viewed event ID 6', 'success', '2025-12-08 17:23:52'),
(107, 3, 'Viewed full events list', 'success', '2025-12-08 17:24:15'),
(108, 3, 'Viewed dashboard', 'success', '2025-12-08 17:24:22'),
(109, 2, 'User logged in: youssef@gmail.com', 'success', '2025-12-18 08:47:44'),
(110, 2, 'Viewed dashboard', 'success', '2025-12-18 08:47:44'),
(111, NULL, 'Viewed event ID 1', 'success', '2025-12-18 08:47:58'),
(112, 1, 'User logged in: seifahmed@gmail.com', 'success', '2025-12-18 13:38:07'),
(113, 2, 'User logged in: youssef@gmail.com', 'success', '2025-12-18 13:38:33'),
(114, 2, 'Viewed dashboard', 'success', '2025-12-18 13:38:33'),
(115, 1, 'User logged in: seifahmed@gmail.com', 'success', '2025-12-18 13:43:40'),
(116, NULL, 'Viewed event ID 1', 'success', '2025-12-18 13:50:49'),
(117, 3, 'User logged in: jana@gmail.com', 'success', '2025-12-18 13:51:03'),
(118, 3, 'Viewed dashboard', 'success', '2025-12-18 13:51:03'),
(119, 3, 'Viewed dashboard', 'success', '2025-12-18 13:51:11'),
(120, NULL, 'Viewed event ID 1', 'success', '2025-12-18 14:33:03'),
(121, 3, 'User logged in: jana@gmail.com', 'success', '2025-12-18 14:59:42'),
(122, 3, 'Viewed dashboard', 'success', '2025-12-18 14:59:42'),
(123, 3, 'Viewed dashboard', 'success', '2025-12-18 15:00:03'),
(124, 3, 'Viewed dashboard', 'success', '2025-12-18 15:00:04'),
(125, 3, 'Viewed dashboard', 'success', '2025-12-18 15:00:34'),
(126, 3, 'Viewed dashboard', 'success', '2025-12-18 15:00:35'),
(127, 3, 'Viewed dashboard', 'success', '2025-12-18 15:01:03'),
(128, 3, 'Viewed dashboard', 'success', '2025-12-18 15:02:18'),
(129, 3, 'Viewed dashboard', 'success', '2025-12-18 15:02:19'),
(130, 3, 'Viewed dashboard', 'success', '2025-12-18 15:02:20'),
(131, 3, 'Viewed dashboard', 'success', '2025-12-18 15:02:22'),
(132, 3, 'User logged in: jana@gmail.com', 'success', '2025-12-18 17:48:36'),
(133, 3, 'Viewed dashboard', 'success', '2025-12-18 17:48:36'),
(134, 2, 'User logged in: youssef@gmail.com', 'success', '2025-12-18 20:34:54'),
(135, 2, 'Viewed dashboard', 'success', '2025-12-18 20:34:54'),
(136, 2, 'Viewed dashboard', 'success', '2025-12-18 20:35:00'),
(137, 2, 'Viewed dashboard', 'success', '2025-12-18 20:35:05'),
(138, 2, 'Viewed event ID 1', 'success', '2025-12-18 20:35:11'),
(139, 2, 'Viewed dashboard', 'success', '2025-12-18 20:35:14'),
(140, 2, 'Viewed dashboard', 'success', '2025-12-18 20:37:52'),
(141, 2, 'Viewed dashboard', 'success', '2025-12-18 20:37:53'),
(142, NULL, 'Viewed event ID 1', 'success', '2025-12-18 20:42:46'),
(143, 3, 'User logged in: jana@gmail.com', 'success', '2025-12-18 20:42:58'),
(144, 3, 'Viewed dashboard', 'success', '2025-12-18 20:42:58'),
(145, 3, 'Viewed dashboard', 'success', '2025-12-18 20:43:10'),
(146, 3, 'Viewed event ID 3', 'success', '2025-12-18 20:43:14'),
(147, 3, 'Viewed dashboard', 'success', '2025-12-18 20:43:24'),
(148, 1, 'User logged in: seifahmed@gmail.com', 'success', '2025-12-18 20:43:42'),
(149, NULL, 'Viewed event ID 1', 'success', '2025-12-18 20:44:43'),
(150, NULL, 'Viewed event ID 4', 'success', '2025-12-18 20:49:43'),
(151, 1, 'User logged in: seifahmed@gmail.com', 'success', '2025-12-18 20:51:03'),
(152, 3, 'User logged in: jana@gmail.com', 'success', '2025-12-18 20:51:37'),
(153, 3, 'Viewed dashboard', 'success', '2025-12-18 20:51:37'),
(154, 3, 'Viewed dashboard', 'success', '2025-12-18 20:51:40'),
(155, 3, 'Viewed dashboard', 'success', '2025-12-18 20:51:44'),
(156, 3, 'Viewed event ID 1', 'success', '2025-12-18 20:51:51'),
(157, 3, 'Viewed dashboard', 'success', '2025-12-18 20:51:53'),
(158, 3, 'Viewed dashboard', 'success', '2025-12-18 20:51:59'),
(159, 2, 'User logged in: youssef@gmail.com', 'success', '2025-12-18 20:52:09'),
(160, 2, 'Viewed dashboard', 'success', '2025-12-18 20:52:09'),
(161, 2, 'Viewed dashboard', 'success', '2025-12-18 20:52:13'),
(162, 2, 'Viewed dashboard', 'success', '2025-12-18 20:52:15'),
(163, 2, 'Viewed dashboard', 'success', '2025-12-18 20:52:24'),
(164, 2, 'Viewed event ID 3', 'success', '2025-12-18 20:52:27'),
(165, 2, 'Viewed dashboard', 'success', '2025-12-18 20:52:28'),
(166, NULL, 'Viewed event ID 2', 'success', '2025-12-18 20:53:41'),
(167, 1, 'User logged in: seifahmed@gmail.com', 'success', '2025-12-18 21:19:06'),
(168, 3, 'User logged in: jana@gmail.com', 'success', '2025-12-18 21:21:06'),
(169, 3, 'Viewed dashboard', 'success', '2025-12-18 21:21:06'),
(170, 3, 'Viewed dashboard', 'success', '2025-12-18 21:21:49'),
(171, 3, 'Viewed event ID 1', 'success', '2025-12-18 21:21:52'),
(172, 2, 'User logged in: youssef@gmail.com', 'success', '2025-12-18 21:22:06'),
(173, 2, 'Viewed dashboard', 'success', '2025-12-18 21:22:06'),
(174, 2, 'Viewed event ID 6', 'success', '2025-12-18 21:22:16'),
(175, 2, 'Successful checkout for event ID 6', 'success', '2025-12-18 21:22:50'),
(176, 2, 'Viewed dashboard', 'success', '2025-12-18 21:22:55'),
(177, 1, 'User logged in: seifahmed@gmail.com', 'success', '2025-12-18 21:23:24'),
(178, 2, 'User logged in: youssef@gmail.com', 'success', '2025-12-20 13:23:51'),
(179, 2, 'Viewed dashboard', 'success', '2025-12-20 13:23:51'),
(180, 3, 'User logged in: jana@gmail.com', 'success', '2025-12-20 13:49:39'),
(181, 3, 'Viewed dashboard', 'success', '2025-12-20 13:49:39'),
(182, 1, 'User logged in: seifahmed@gmail.com', 'success', '2025-12-20 14:29:35'),
(183, 1, 'User logged in: seifahmed@gmail.com', 'success', '2025-12-20 14:51:57'),
(184, 3, 'User logged in: jana@gmail.com', 'success', '2025-12-20 14:52:33'),
(185, 3, 'Viewed dashboard', 'success', '2025-12-20 14:52:33'),
(186, 3, 'Viewed dashboard', 'success', '2025-12-20 14:52:39'),
(187, 3, 'Viewed event ID 2', 'success', '2025-12-20 14:52:42'),
(188, 3, 'Viewed dashboard', 'success', '2025-12-20 14:53:08'),
(189, 1, 'Deleted user on stdClass', 'success', '2025-12-20 15:37:22'),
(190, 1, 'Created event on stdClass', 'success', '2025-12-20 15:40:34'),
(191, NULL, 'User logged in on stdClass', 'success', '2025-12-20 16:47:42'),
(192, 1, 'seif Deleted event Event: gggg', 'success', '2025-12-20 17:04:53'),
(193, NULL, 'System Registered new user User: gg@gmail.com', 'success', '2025-12-20 17:12:36'),
(194, NULL, 'System User logged in User: gg@gmail.com', 'success', '2025-12-20 17:12:51'),
(195, NULL, 'System User logged in User: seifahmed@gmail.com', 'success', '2025-12-20 17:13:04'),
(196, NULL, 'System Registered new user User: karim@hh.com', 'success', '2025-12-20 17:15:11'),
(197, NULL, 'System User logged in User: seifahmed@gmail.com', 'success', '2025-12-20 17:20:50'),
(198, 1, 'seif Deleted User: ', 'success', '2025-12-20 17:20:56'),
(199, 1, 'seif Deleted User: ', 'success', '2025-12-20 17:21:00'),
(200, NULL, 'System Registered User: karim@gmail.com', 'success', '2025-12-20 17:22:27'),
(201, NULL, 'System Registered User: mostafa@gmail.com', 'success', '2025-12-20 17:23:17'),
(202, NULL, 'System User logged in User: seifahmed@gmail.com', 'success', '2025-12-20 17:28:29'),
(203, 1, 'seif Deleted User: ', 'success', '2025-12-20 17:29:10'),
(204, 1, 'seif Deleted User: ', 'success', '2025-12-20 17:29:14'),
(205, NULL, 'System Registered User: karim@gmail.com', 'success', '2025-12-20 17:31:07'),
(206, NULL, 'System User logged in User: seifahmed@gmail.com', 'success', '2025-12-20 18:30:20'),
(207, 1, 'seif Created Event Event: hhhh', 'success', '2025-12-20 18:31:33'),
(208, 1, 'seif Logged out User: seif', 'success', '2025-12-20 18:32:00'),
(209, NULL, 'System User logged in User: jana@gmail.com', 'success', '2025-12-20 18:32:09'),
(210, 3, 'jana Purchased Ticket Ticket: Charity Football Match', 'success', '2025-12-20 18:32:50'),
(211, 3, 'jana Logged out User: jana', 'success', '2025-12-20 18:33:00'),
(212, NULL, 'System User logged in User: seifahmed@gmail.com', 'success', '2025-12-20 19:46:29'),
(213, 1, 'seif Created User User: lojy@gmail.com', 'success', '2025-12-20 19:47:20'),
(214, 1, 'seif Logged out User: seif', 'success', '2025-12-20 19:47:42'),
(215, NULL, 'System User logged in User: lojy@gmail.com', 'success', '2025-12-20 19:47:51'),
(216, 12, 'lojy Logged out User: lojy', 'success', '2025-12-20 19:47:56'),
(217, NULL, 'System Created User User: lojain@outlook.com', 'success', '2025-12-20 19:48:34'),
(218, NULL, 'System User logged in User: lojain@outlook.com', 'success', '2025-12-20 19:48:45'),
(219, NULL, 'lojain Logged out User: lojain', 'success', '2025-12-20 19:48:48'),
(220, NULL, 'System User logged in User: seifahmed@gmail.com', 'success', '2025-12-20 20:51:45'),
(221, NULL, 'seif Deleted User User: lojain@outlook.com', 'success', '2025-12-20 20:51:55'),
(222, NULL, 'seif Logged out User: seif', 'success', '2025-12-20 20:52:25'),
(223, NULL, 'System User logged in User: seifahmed@gmail.com', 'success', '2025-12-20 21:09:10'),
(224, NULL, 'seif Updated Event Event: hhhh', 'success', '2025-12-20 21:10:16'),
(225, NULL, 'seif Deleted Event Event: hhhh', 'success', '2025-12-20 21:13:16'),
(226, NULL, 'seif Logged out User: seif', 'success', '2025-12-20 21:18:33'),
(227, NULL, 'System User logged in User: jana@gmail.com', 'success', '2025-12-20 21:27:31'),
(228, NULL, 'jana Logged out User: jana', 'success', '2025-12-21 10:55:54'),
(229, NULL, 'System Failed login attempt for email: seifahmed@gmail.com Unknown: ', 'success', '2025-12-21 10:56:02'),
(230, NULL, 'System User logged in User: seifahmed@gmail.com', 'success', '2025-12-21 10:56:12'),
(231, NULL, 'seif Logged out User: seif', 'success', '2025-12-21 10:56:28'),
(232, NULL, 'System User logged in User: seifahmed@gmail.com', 'success', '2025-12-21 10:58:09'),
(233, NULL, 'seif Logged out User: seif', 'success', '2025-12-21 11:37:28'),
(234, NULL, 'System Failed login attempt User: jana@gmail.com', 'warning', '2025-12-21 11:37:35'),
(235, NULL, 'System Failed login attempt User: seifahmed@gmail.com', 'warning', '2025-12-21 11:37:41'),
(236, NULL, 'System User logged in User: seifahmed@gmail.com', 'success', '2025-12-21 11:37:49'),
(237, 1, 'seif Logged in User: seif', 'success', '2025-12-21 11:37:49'),
(238, NULL, 'seif Logged out User: seif', 'success', '2025-12-21 11:38:13'),
(239, NULL, 'System User logged in User: youssef@gmail.com', 'success', '2025-12-21 12:00:37'),
(240, 2, 'youssef Logged in User: youssef', 'success', '2025-12-21 12:00:37'),
(241, NULL, 'youssef Logged out User: youssef', 'success', '2025-12-21 12:01:50'),
(242, NULL, 'System User logged in User: jana@gmail.com', 'success', '2025-12-21 12:01:59'),
(243, 3, 'jana Logged in User: jana', 'success', '2025-12-21 12:01:59'),
(244, NULL, 'jana Purchased Ticket Ticket: Art Exhibition', 'success', '2025-12-21 12:24:22'),
(245, NULL, 'jana Logged out User: jana', 'success', '2025-12-21 12:27:37'),
(246, NULL, 'System User logged in User: seifahmed@gmail.com', 'success', '2025-12-21 12:29:42'),
(247, 1, 'seif Logged in User: seif', 'success', '2025-12-21 12:29:42'),
(248, NULL, 'seif Error editing user: Invalid status value. Unknown: ', 'success', '2025-12-21 12:30:53'),
(249, NULL, 'seif Updated User User: lojy@gmail.com', 'success', '2025-12-21 12:30:58'),
(250, NULL, 'seif Updated Event Event: tul8te', 'success', '2025-12-21 12:37:59'),
(251, NULL, 'seif Updated Event Event: tul8te', 'success', '2025-12-21 12:39:46'),
(252, NULL, 'seif Updated Event Event: Film Festival', 'success', '2025-12-21 12:40:36'),
(253, NULL, 'seif Error editing user: Invalid status value. Unknown: ', 'success', '2025-12-21 12:44:30'),
(254, NULL, 'seif Error editing user: Invalid status value. Unknown: ', 'success', '2025-12-21 12:45:49'),
(255, NULL, 'seif Error editing user: Invalid status value. Unknown: ', 'success', '2025-12-21 12:45:52'),
(256, NULL, 'seif Updated User User: lojy@gmail.com', 'success', '2025-12-21 12:48:39'),
(257, NULL, 'seif Logged out User: seif', 'success', '2025-12-21 12:55:01'),
(258, NULL, 'System Failed login attempt User: seifahmed@gmail.com', 'warning', '2025-12-21 12:55:07'),
(259, NULL, 'System User logged in User: seifahmed@gmail.com', 'success', '2025-12-21 12:55:16'),
(260, 1, 'seif Logged in User: seif', 'success', '2025-12-21 12:55:16'),
(261, NULL, 'seif Logged out User: seif', 'success', '2025-12-21 13:02:56'),
(262, NULL, 'System Failed login attempt User: seifahmed@gmail.com', 'warning', '2025-12-21 13:03:01'),
(263, NULL, 'System Failed login attempt User: lojy@gmail.com', 'warning', '2025-12-21 13:03:11'),
(264, NULL, 'System User logged in User: jana@gmail.com', 'success', '2025-12-21 13:03:25'),
(265, 3, 'jana Logged in User: jana', 'success', '2025-12-21 13:03:25'),
(266, NULL, 'jana Logged out User: jana', 'success', '2025-12-21 13:03:33'),
(267, NULL, 'System User logged in User: seifahmed@gmail.com', 'success', '2025-12-21 13:03:42'),
(268, 1, 'seif Logged in User: seif', 'success', '2025-12-21 13:03:42'),
(269, NULL, 'seif Logged out User: seif', 'success', '2025-12-21 13:12:30'),
(270, NULL, 'System Registration error: Email must be Gmail, Hotmail, Outlook, or Yahoo. User: karam@mm.com', 'error', '2025-12-21 13:13:30'),
(271, NULL, 'System Created User User: karam@gmail.com', 'success', '2025-12-21 13:13:57'),
(272, NULL, 'System Registered new account User: karam@gmail.com', 'success', '2025-12-21 13:13:57'),
(273, NULL, 'System Created User User: nasr@yahoo.com', 'success', '2025-12-21 13:16:46'),
(274, NULL, 'System Registered new account User: nasr@yahoo.com', 'success', '2025-12-21 13:16:46'),
(275, NULL, 'System Failed login attempt User: nasr@yahoo.com', 'warning', '2025-12-21 13:17:03'),
(276, NULL, 'System Failed login attempt User: nasr@yahoo.com', 'warning', '2025-12-21 13:17:18'),
(277, NULL, 'System Failed login attempt User: nasr@yahoo.com', 'warning', '2025-12-21 13:17:34'),
(278, NULL, 'System Failed login attempt User: nasr@yahoo.com', 'warning', '2025-12-21 13:34:39'),
(279, NULL, 'System Failed login attempt User: seifahmed@gmail.com', 'warning', '2025-12-21 13:34:52'),
(280, NULL, 'System Failed login attempt User: lojy@gmail.com', 'warning', '2025-12-21 13:35:01'),
(281, NULL, 'System Failed login attempt User: lojy@gmail.com', 'warning', '2025-12-21 13:35:05'),
(282, NULL, 'System Failed login attempt User: lojy@gmail.com', 'warning', '2025-12-21 13:35:10'),
(283, NULL, 'System Failed login attempt User: lojy@gmail.com', 'warning', '2025-12-21 13:35:37'),
(284, NULL, 'System User logged in User: youssef@gmail.com', 'success', '2025-12-21 13:35:50'),
(285, 2, 'youssef Logged in User: youssef', 'success', '2025-12-21 13:35:50'),
(286, NULL, 'youssef Logged out User: youssef', 'success', '2025-12-21 13:35:53'),
(287, NULL, 'System Failed login attempt User: seifahmed@gmail.com', 'warning', '2025-12-21 13:36:02'),
(288, NULL, 'System User logged in User: seifahmed@gmail.com', 'success', '2025-12-21 13:36:10'),
(289, 1, 'seif Logged in User: seif', 'success', '2025-12-21 13:36:10'),
(290, NULL, 'seif Updated User User: karim@gmail.com', 'success', '2025-12-21 13:37:07'),
(291, NULL, 'seif Logged out User: seif', 'success', '2025-12-21 13:37:11'),
(292, NULL, 'System Failed login attempt User: karim@gmail.com', 'warning', '2025-12-21 13:37:24'),
(293, NULL, 'System User logged in User: seifahmed@gmail.com', 'success', '2025-12-21 13:37:38'),
(294, 1, 'seif Logged in User: seif', 'success', '2025-12-21 13:37:38'),
(295, NULL, 'seif Logged out User: seif', 'success', '2025-12-21 13:38:09'),
(296, NULL, 'System User logged in User: seifahmed@gmail.com', 'success', '2025-12-21 13:38:22'),
(297, 1, 'seif Logged in User: seif', 'success', '2025-12-21 13:38:22'),
(298, NULL, 'seif Updated User User: karim@gmail.com', 'success', '2025-12-21 13:38:31'),
(299, NULL, 'seif Logged out User: seif', 'success', '2025-12-21 13:38:34'),
(300, NULL, 'System User logged in User: karim@gmail.com', 'success', '2025-12-21 13:38:41'),
(301, NULL, 'karim Logged in User: karim', 'success', '2025-12-21 13:38:41'),
(302, NULL, 'karim Logged out User: karim', 'success', '2025-12-21 13:38:45'),
(303, NULL, 'System Registration error: Email must be Gmail, Hotmail, Outlook, or Yahoo. User: gig@h.com', 'error', '2025-12-21 13:39:13'),
(304, NULL, 'System Created User User: gigi@hotmail.com', 'success', '2025-12-21 13:40:21'),
(305, NULL, 'System Registered new account User: gigi@hotmail.com', 'success', '2025-12-21 13:40:21'),
(306, 1, 'seif Logged in User: seif', 'success', '2025-12-21 13:54:42'),
(307, NULL, 'seif Logged out User: seif', 'success', '2025-12-21 13:54:58'),
(308, NULL, 'karim Logged in User: karim', 'success', '2025-12-21 13:55:08'),
(309, NULL, 'karim Logged out User: karim', 'success', '2025-12-21 13:55:11'),
(310, 1, 'seif Logged in User: seif', 'success', '2025-12-21 13:55:24'),
(311, NULL, 'seif Updated User User: karim@gmail.com', 'success', '2025-12-21 13:55:33'),
(312, NULL, 'seif Logged out User: seif', 'success', '2025-12-21 13:55:37'),
(313, NULL, 'System Login blocked — user is banned User: karim@gmail.com', 'warning', '2025-12-21 13:55:48'),
(314, NULL, 'System Login blocked — user is banned User: karim@gmail.com', 'warning', '2025-12-21 14:20:55'),
(315, NULL, 'System Created User User: mostafa@gmail.com', 'success', '2025-12-21 18:35:55'),
(316, NULL, 'System Registered new account User: mostafa@gmail.com', 'success', '2025-12-21 18:35:55'),
(317, NULL, 'System Failed login attempt User: mostafa@gmail.com', 'warning', '2025-12-21 18:36:07'),
(318, 1, 'seif Logged in User: seif', 'success', '2025-12-21 18:36:18'),
(319, NULL, 'seif Logged out User: seif', 'success', '2025-12-21 18:38:57'),
(320, NULL, 'System Created User User: zeyad@gmail.com', 'success', '2025-12-21 18:39:59'),
(321, NULL, 'System Registered new account User: zeyad@gmail.com', 'success', '2025-12-21 18:39:59'),
(322, NULL, 'System Failed login attempt User: zeyad@gmail.com', 'warning', '2025-12-21 18:40:09'),
(323, 1, 'seif Logged in User: seif', 'success', '2025-12-21 19:03:42'),
(324, NULL, 'seif Logged out User: seif', 'success', '2025-12-21 19:03:52'),
(325, NULL, 'System Failed login attempt User: zeyad@gmail.com', 'warning', '2025-12-21 19:04:01'),
(326, NULL, 'System Failed login attempt User: zeyad@gmail.com', 'warning', '2025-12-21 19:04:20'),
(327, NULL, 'System Failed login attempt User: seifahmed@gmail.com', 'warning', '2025-12-21 19:04:32'),
(328, 1, 'seif Logged in User: seif', 'success', '2025-12-21 19:04:41'),
(329, NULL, 'seif Deleted User User: zeyad@gmail.com', 'success', '2025-12-21 19:04:52'),
(330, NULL, 'seif Deleted User User: mostafa@gmail.com', 'success', '2025-12-21 19:04:55'),
(331, NULL, 'seif Deleted User User: gigi@hotmail.com', 'success', '2025-12-21 19:04:58'),
(332, NULL, 'seif Deleted User User: nasr@yahoo.com', 'success', '2025-12-21 19:05:02'),
(333, NULL, 'seif Deleted User User: karam@gmail.com', 'success', '2025-12-21 19:05:06'),
(334, NULL, 'seif Deleted User User: karim@gmail.com', 'success', '2025-12-21 19:05:11'),
(335, NULL, 'seif Logged out User: seif', 'success', '2025-12-21 19:05:17'),
(336, 3, 'jana Logged in User: jana', 'success', '2025-12-21 19:05:30'),
(337, NULL, 'jana Logged out User: jana', 'success', '2025-12-21 19:05:38'),
(338, 12, 'System Login blocked — user is banned User: lojy@gmail.com', 'warning', '2025-12-21 19:05:49'),
(339, NULL, 'System Created User User: sara@gmail.com', 'success', '2025-12-21 19:06:32'),
(340, NULL, 'System Registered new account User: sara@gmail.com', 'success', '2025-12-21 19:06:32'),
(341, 19, 'sara Logged in User: sara', 'success', '2025-12-21 19:06:41'),
(342, NULL, 'sara Logged out User: sara', 'success', '2025-12-21 19:06:55'),
(343, 1, 'seif Logged in User: seif', 'success', '2025-12-21 19:07:10'),
(344, NULL, 'seif Logged out User: seif', 'success', '2025-12-21 19:07:29'),
(345, 1, 'seif Logged in User: seif', 'success', '2025-12-21 19:42:09'),
(346, NULL, 'seif Logged out User: seif', 'success', '2025-12-22 18:31:02'),
(347, NULL, 'System Created User User: khaled@gmail.com', 'success', '2025-12-22 18:32:24'),
(348, NULL, 'System Registered new account User: khaled@gmail.com', 'success', '2025-12-22 18:32:24'),
(349, 20, 'khaled Logged in User: khaled', 'success', '2025-12-22 18:32:39'),
(350, NULL, 'khaled Logged out User: khaled', 'success', '2025-12-22 18:32:47'),
(351, 1, 'seif Logged in User: seif', 'success', '2025-12-22 18:33:02'),
(352, NULL, 'seif Logged out User: seif', 'success', '2025-12-22 18:33:45'),
(353, 3, 'jana Logged in User: jana', 'success', '2025-12-22 18:34:14'),
(354, NULL, 'jana Logged out User: jana', 'success', '2025-12-22 18:34:45');

-- --------------------------------------------------------

--
-- Table structure for table `tickets`
--

CREATE TABLE `tickets` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `event_id` int(11) NOT NULL,
  `seat` varchar(50) DEFAULT NULL,
  `code` varchar(100) DEFAULT NULL,
  `price` decimal(10,2) NOT NULL COMMENT 'Price in EGP',
  `time` timestamp NOT NULL DEFAULT current_timestamp(),
  `purchased_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tickets`
--

INSERT INTO `tickets` (`id`, `user_id`, `event_id`, `seat`, `code`, `price`, `time`, `purchased_at`) VALUES
(1, 3, 1, 'S1', 'TKT693589c092749', 150.00, '2025-12-07 14:05:52', '2025-12-07 16:05:52'),
(2, 2, 6, 'S1', 'TKT694470aa9532c', 950.00, '2025-12-18 21:22:50', '2025-12-18 23:22:50'),
(3, 2, 6, 'S2', 'TKT694470aa95da2', 950.00, '2025-12-18 21:22:50', '2025-12-18 23:22:50'),
(4, 2, 6, 'S3', 'TKT694470aa9682e', 950.00, '2025-12-18 21:22:50', '2025-12-18 23:22:50'),
(5, 5, 5, 'S1', 'TKT6946bf00d75f4', 250.00, '2025-12-20 15:21:36', '2025-12-20 17:21:36'),
(6, 5, 7, 'S1', 'TKT6946c09831055', 250.00, '2025-12-20 15:28:24', '2025-12-20 17:28:24'),
(7, 3, 3, 'S1', 'TKT6946c30da39ab', 75.00, '2025-12-20 15:38:53', '2025-12-20 17:38:53'),
(8, 3, 2, 'S1', 'TKT6946ebd26c7ab', 100.00, '2025-12-20 18:32:50', '2025-12-20 20:32:50'),
(9, 3, 4, 'S1', 'TKTf5cd2b5126', 50.00, '2025-12-21 12:24:22', '2025-12-21 14:24:22');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) NOT NULL,
  `role` varchar(50) NOT NULL,
  `status` varchar(50) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `role`, `status`, `created_at`) VALUES
(1, 'seif', 'seifahmed@gmail.com', '$2y$10$/o/fLg485wJXsrrd4f4N4.eJJcEhhMCGyz4jsliPD45rMJaGbLxtG', 'admin', 'active', '2025-11-27 13:11:10'),
(2, 'youssef', 'youssef@gmail.com', '$2y$10$2gCqOXQfj5rh0OyfI..o3eEx0ilAsksC2VR9DoP6vKow95KBtN7km', 'user', 'active', '2025-11-28 21:25:34'),
(3, 'jana', 'jana@gmail.com', '$2y$10$t8n6JGaTKmaDvAoffB9IxuELrakKay.dP.YhLu6kbKh2x5.FUaMGi', 'user', 'active', '2025-11-30 15:31:18'),
(5, 'ali ahmed', 'ali@gmail.com', '$2y$10$YCVcRbm2FfpmswbQ8Vhb8euDMcBmRf6DOkIbwofsHx.4NRNIVq0i6', 'user', 'active', '2025-12-20 15:20:49'),
(12, 'lojy', 'lojy@gmail.com', '$2y$10$ZswEOSJNfpSnypKr43giMeDLYBNVfgAwI7LVykeB0kmBmWQRKqVgu', 'user', 'banned', '2025-12-20 19:47:20'),
(19, 'sara', 'sara@gmail.com', '$2y$10$70zDjfrMaMNmaCEXfGjkrOIP1o38z0vvSvysaovLYVRYqSid0kwRS', 'user', 'active', '2025-12-21 19:06:32'),
(20, 'khaled', 'khaled@gmail.com', '$2y$10$OFpBwRziWmUkkteET3hax.fyDes/hZ8xTc0VGstOOX9Ut75JKztOu', 'user', 'active', '2025-12-22 18:32:24');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `events`
--
ALTER TABLE `events`
  ADD PRIMARY KEY (`id`),
  ADD KEY `title` (`title`),
  ADD KEY `category` (`category`);

--
-- Indexes for table `logs`
--
ALTER TABLE `logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `tickets`
--
ALTER TABLE `tickets`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `event_id` (`event_id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `events`
--
ALTER TABLE `events`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `logs`
--
ALTER TABLE `logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=355;

--
-- AUTO_INCREMENT for table `tickets`
--
ALTER TABLE `tickets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `logs`
--
ALTER TABLE `logs`
  ADD CONSTRAINT `logs_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `tickets`
--
ALTER TABLE `tickets`
  ADD CONSTRAINT `tickets_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `tickets_ibfk_2` FOREIGN KEY (`event_id`) REFERENCES `events` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
