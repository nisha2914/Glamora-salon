-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Dec 08, 2026 at 07:03 AM
-- Server version: 9.1.0
-- PHP Version: 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `glamora_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `appointments`
--

DROP TABLE IF EXISTS `appointments`;
CREATE TABLE IF NOT EXISTS `appointments` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `service` varchar(50) DEFAULT NULL,
  `subservice` varchar(100) DEFAULT NULL,
  `price` int DEFAULT NULL,
  `date` date DEFAULT NULL,
  `time` time DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `appointments`
--

INSERT INTO `appointments` (`id`, `name`, `email`, `phone`, `service`, `subservice`, `price`, `date`, `time`, `created_at`) VALUES
(16, 'manjeet kaur', 'manjeetkaur@gmail.com', '7717313246', 'nails', 'Acrylic Nails', 1500, '2026-04-12', '15:00:00', '2026-04-10 16:17:04'),
(15, 'muskan', 'muskan123@gmail.com', '1234567890', 'facial', 'Diamond Facial', 2500, '2026-04-15', '14:30:00', '2026-04-10 12:14:36'),
(13, 'Nisha', 'nishapardhan2914@gmail.com', '9888669651', 'hair', 'Hair Spa', 1500, '2026-04-10', '19:00:00', '2026-04-10 11:55:00'),
(11, 'rakhi', 'rakhirawat123@gmail.com', '6280913140', 'nails', 'Acrylic Nails', 1500, '2026-04-12', '17:00:00', '2026-04-10 08:58:31'),
(12, 'Nisha', 'nishapardhan2914@gmail.com', '9888669651', 'nails', 'Nail Extension', 2000, '2026-04-25', '14:00:00', '2026-04-10 09:01:13'),
(18, 'Nisha', 'nishapardhan2914@gmail.com', '9888669651', 'hair', 'Hair Coloring', 4000, '2026-03-23', '15:30:00', '2026-04-18 17:09:15'),
(19, 'Nisha', 'nishapardhan2914@gmail.com', '9888669651', 'makeup', 'Bridal Makeup', 80000, '2026-04-23', '16:00:00', '2026-04-23 04:27:22'),
(20, 'Nisha', 'nishapardhan2914@gmail.com', '9888669651', 'hair', 'Hair Spa', 1500, '2026-08-24', '12:00:00', '2026-08-23 14:41:43');

-- --------------------------------------------------------

--
-- Table structure for table `contact_messages`
--

DROP TABLE IF EXISTS `contact_messages`;
CREATE TABLE IF NOT EXISTS `contact_messages` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `message` text,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `contact_messages`
--

INSERT INTO `contact_messages` (`id`, `name`, `email`, `message`, `created_at`) VALUES
(1, 'Nisha', 'nishapardhan2914@gmail.com', 'i love the services here ', '2026-04-07 12:20:01'),
(2, 'Rakhi', 'rakhirawat123@gmail.com', 'great staff and ambience', '2026-04-11 15:21:15');

-- --------------------------------------------------------

--
-- Table structure for table `enrollments`
--

DROP TABLE IF EXISTS `enrollments`;
CREATE TABLE IF NOT EXISTS `enrollments` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `course` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `enrollments`
--

INSERT INTO `enrollments` (`id`, `name`, `phone`, `email`, `course`, `created_at`) VALUES
(9, 'Nisha', '9888669651', 'nishapardhan2914@gmail.com', 'Hair Styling', '2026-04-10 09:02:32'),
(8, 'rakhi ', '6280913140', 'rakhirawat123@gmail.com', 'Professional Makeup', '2026-04-09 18:20:04'),
(7, 'Nisha', '9888669651', 'nishapardhan2914@gmail.com', 'Nail Art', '2026-04-09 17:43:18'),
(10, 'muskan', '1234567890', 'muskan123@gmail.com', 'Basic Makeup', '2026-04-10 12:17:13'),
(11, 'rakhi', '6280913140', 'rakhirawat123@gmail.com', 'Self Makeup', '2026-04-11 15:52:04');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
CREATE TABLE IF NOT EXISTS `users` (
  `name` varchar(100) DEFAULT NULL,
  `id` int NOT NULL AUTO_INCREMENT,
  `email` varchar(100) DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `password` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`name`, `id`, `email`, `phone`, `password`) VALUES
('nisha', 1, 'nishapardhan2914@gmail.com', '9888669651', 'nisha*25'),
('rakhi', 2, 'rakhirawat123@gmail.com', '6280913140', '12345'),
('muskan', 3, 'muskan123@gmail.com', '1234567890', '1234'),
('manjeet kaur', 4, 'manjeetkaur@gmail.com', '7717313246', '12345');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
