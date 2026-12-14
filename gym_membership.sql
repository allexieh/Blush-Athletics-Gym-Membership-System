-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 13, 2026 at 06:49 AM
-- Server version: 10.11.19-MariaDB
-- PHP Version: 8.4.28

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `gym_membership`
--

-- --------------------------------------------------------

--
-- Table structure for table `attendance`
--

CREATE TABLE `attendance` (
  `attendance_id` int(11) NOT NULL,
  `member_id` int(11) NOT NULL,
  `subscription_id` int(11) NOT NULL,
  `check_in` datetime DEFAULT current_timestamp(),
  `recorded_by` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `attendance`
--

INSERT INTO `attendance` (`attendance_id`, `member_id`, `subscription_id`, `check_in`, `recorded_by`) VALUES
(1, 4, 2, '2026-12-13 10:04:01', 1),
(2, 8, 3, '2026-12-13 10:04:28', 1),
(3, 2, 8, '2026-12-13 10:06:38', 1),
(4, 4, 2, '2026-12-13 10:06:50', 1);

-- --------------------------------------------------------

--
-- Table structure for table `members`
--

CREATE TABLE `members` (
  `member_id` int(11) NOT NULL,
  `member_code` varchar(20) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `contact_number` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `date_registered` date NOT NULL,
  `status` enum('ACTIVE','INACTIVE') DEFAULT 'ACTIVE',
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `members`
--

INSERT INTO `members` (`member_id`, `member_code`, `first_name`, `last_name`, `contact_number`, `email`, `address`, `date_registered`, `status`, `created_at`) VALUES
(1, 'MEM-0001', 'Daday', 'Alimoren', '09168266273', 'daday17@gmail.com', 'Garing, Consolacion', '2026-12-05', 'ACTIVE', '2026-12-05 09:17:03'),
(2, 'MEM-0002', 'Allex', 'Reyes', '0916987623', 'allex17@gmail.com', 'Colase, Samboan, Cebu', '2026-12-05', 'ACTIVE', '2026-12-05 09:51:52'),
(3, 'MEM-0003', 'Rhaiza', 'Acejo', '0916827298', 'rhairhai17@gmail.com', 'Argao, Cebu', '2026-12-05', 'ACTIVE', '2026-12-05 09:52:37'),
(4, 'MEM-0004', 'Badidat', 'Dayangco', '09162938283', 'badiday17@gmail.com', 'Carcar, Cebu', '2026-12-05', 'ACTIVE', '2026-12-05 09:53:38'),
(5, 'MEM-0005', 'Ken', 'Alih', '0916278387', 'kenny17@gmail,com', 'Talamban, Cebu', '2026-12-05', 'ACTIVE', '2026-12-05 09:54:17'),
(6, 'MEM-0006', 'Jayford', 'Rama', '09162938293', 'rama17@gmail.com', 'Lahug, Cebu', '2026-12-05', 'ACTIVE', '2026-12-05 09:55:18'),
(7, 'MEM-0007', 'Adrian', 'Alimoren', '09162983278', 'drian17@gmail.com', 'Barili, Cebu', '2026-12-05', 'ACTIVE', '2026-12-05 09:55:55'),
(8, 'MEM-0008', 'Ramie', 'Tomboy', '0916298728', 'ramielat17@gmail.com', 'Leyte', '2026-12-05', 'ACTIVE', '2026-12-05 09:56:28'),
(9, 'MEM-0009', 'Sir', 'Anton', '0916129128', 'anton17@gmail.com', 'University of the Visayas', '2026-12-06', 'ACTIVE', '2026-12-06 00:30:02');

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `payment_id` int(11) NOT NULL,
  `subscription_id` int(11) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_date` datetime DEFAULT current_timestamp(),
  `payment_method` enum('CASH','GCASH','BANK_TRANSFER','CARD') NOT NULL,
  `reference_number` varchar(100) DEFAULT NULL,
  `received_by` int(11) NOT NULL,
  `status` enum('PAID','VOIDED','REFUNDED') DEFAULT 'PAID'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`payment_id`, `subscription_id`, `amount`, `payment_date`, `payment_method`, `reference_number`, `received_by`, `status`) VALUES
(1, 1, 100.00, '2026-12-07 01:30:15', 'CASH', NULL, 1, 'PAID'),
(2, 2, 800.00, '2026-12-07 01:30:36', 'GCASH', '123456789', 1, 'PAID'),
(3, 3, 8000.00, '2026-12-07 01:31:00', 'CARD', '12345', 1, 'PAID'),
(4, 4, 300.00, '2026-12-13 10:04:52', 'CASH', NULL, 1, 'PAID'),
(5, 5, 800.00, '2026-12-13 10:05:06', 'CASH', NULL, 1, 'PAID'),
(6, 6, 8000.00, '2026-12-13 10:05:19', 'BANK_TRANSFER', NULL, 1, 'PAID'),
(7, 7, 300.00, '2026-12-13 10:05:32', 'GCASH', NULL, 1, 'PAID'),
(8, 8, 100.00, '2026-12-13 10:05:52', 'CASH', NULL, 1, 'PAID');

-- --------------------------------------------------------

--
-- Table structure for table `plans`
--

CREATE TABLE `plans` (
  `plan_id` int(11) NOT NULL,
  `plan_name` varchar(100) NOT NULL,
  `duration_days` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `plans`
--

INSERT INTO `plans` (`plan_id`, `plan_name`, `duration_days`, `price`, `description`, `is_active`, `created_at`) VALUES
(1, 'Daily Pass', 1, 100.00, 'One-day gym access', 1, '2026-11-28 04:04:22'),
(2, 'Monthly Membership', 30, 800.00, '30-day gym membership', 1, '2026-11-28 04:04:22'),
(3, 'Annual Membership', 365, 8000.00, '365-day gym membership', 1, '2026-11-28 04:04:22'),
(4, 'Weekly Membership', 7, 300.00, 'Seven-day gym membership', 1, '2026-12-07 15:56:28');

-- --------------------------------------------------------

--
-- Table structure for table `subscriptions`
--

CREATE TABLE `subscriptions` (
  `subscription_id` int(11) NOT NULL,
  `member_id` int(11) NOT NULL,
  `plan_id` int(11) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date NOT NULL,
  `status` enum('PENDING','ACTIVE','EXPIRED','CANCELLED') DEFAULT 'PENDING',
  `created_by` int(11) NOT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `subscriptions`
--

INSERT INTO `subscriptions` (`subscription_id`, `member_id`, `plan_id`, `start_date`, `end_date`, `status`, `created_by`, `created_at`) VALUES
(1, 9, 1, '2026-12-07', '2026-12-07', 'ACTIVE', 1, '2026-12-06 17:30:15'),
(2, 4, 2, '2026-12-07', '2027-01-05', 'ACTIVE', 1, '2026-12-06 17:30:36'),
(3, 8, 3, '2026-12-07', '2027-12-06', 'ACTIVE', 1, '2026-12-06 17:31:00'),
(4, 5, 4, '2026-12-13', '2026-12-19', 'ACTIVE', 1, '2026-12-13 02:04:52'),
(5, 1, 2, '2026-12-13', '2027-01-11', 'ACTIVE', 1, '2026-12-13 02:05:06'),
(6, 7, 3, '2026-12-13', '2027-12-12', 'ACTIVE', 1, '2026-12-13 02:05:19'),
(7, 3, 4, '2026-12-13', '2026-12-19', 'ACTIVE', 1, '2026-12-13 02:05:32'),
(8, 2, 1, '2026-12-13', '2026-12-13', 'ACTIVE', 1, '2026-12-13 02:05:52');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('ADMIN','STAFF') NOT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `username`, `password_hash`, `role`, `is_active`, `created_at`) VALUES
(1, 'allex', 'pbkdf2-sha256$210000$sQf315d/R+tP755TJKJ/BA==$9VuXtHPJ+yW4+eLHli+Hc8KK8OGvKVw8KZR8PkXUgpM=', 'ADMIN', 1, '2026-11-28 09:48:54'),
(2, 'frances', 'pbkdf2-sha256$210000$Kr1z/hsEy2icg+dsQPr4lQ==$MKPmqBoUq+L3MNBNdQuj48DoFBZVlyGtmvSjox9sVL0=', 'STAFF', 0, '2026-12-13 03:21:41'),
(3, 'ces', 'pbkdf2-sha256$210000$sjJYx3vrSPkXpRqSN9c7tw==$8uTDApvhh6US0/IBS9hBHoTcLf9aE6OYlW8sxpU7lRA=', 'STAFF', 1, '2026-12-13 03:39:34'),
(4, 'allexieh', 'pbkdf2-sha256$210000$B6h2bS6RnAfyv66feEVopg==$IHWjeO0Oj02v16i7I4ZhrLw6qfKJleG7DvW7kZA0s9c=', 'STAFF', 1, '2026-12-13 03:42:18'),
(5, 'reyes', 'pbkdf2-sha256$210000$nAjCXhAj/HmJ7vf5K6X0tQ==$m8M1TwyX4518x4dWiF5EH72EWqePvPgtF0pe12c3hfU=', 'STAFF', 1, '2026-12-13 04:12:30');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `attendance`
--
ALTER TABLE `attendance`
  ADD PRIMARY KEY (`attendance_id`),
  ADD KEY `member_id` (`member_id`),
  ADD KEY `subscription_id` (`subscription_id`),
  ADD KEY `recorded_by` (`recorded_by`);

--
-- Indexes for table `members`
--
ALTER TABLE `members`
  ADD PRIMARY KEY (`member_id`),
  ADD UNIQUE KEY `member_code` (`member_code`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`payment_id`),
  ADD UNIQUE KEY `reference_number` (`reference_number`),
  ADD KEY `subscription_id` (`subscription_id`),
  ADD KEY `received_by` (`received_by`);

--
-- Indexes for table `plans`
--
ALTER TABLE `plans`
  ADD PRIMARY KEY (`plan_id`);

--
-- Indexes for table `subscriptions`
--
ALTER TABLE `subscriptions`
  ADD PRIMARY KEY (`subscription_id`),
  ADD KEY `member_id` (`member_id`),
  ADD KEY `plan_id` (`plan_id`),
  ADD KEY `created_by` (`created_by`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `attendance`
--
ALTER TABLE `attendance`
  MODIFY `attendance_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `members`
--
ALTER TABLE `members`
  MODIFY `member_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `payment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `plans`
--
ALTER TABLE `plans`
  MODIFY `plan_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `subscriptions`
--
ALTER TABLE `subscriptions`
  MODIFY `subscription_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `attendance`
--
ALTER TABLE `attendance`
  ADD CONSTRAINT `attendance_ibfk_1` FOREIGN KEY (`member_id`) REFERENCES `members` (`member_id`),
  ADD CONSTRAINT `attendance_ibfk_2` FOREIGN KEY (`subscription_id`) REFERENCES `subscriptions` (`subscription_id`),
  ADD CONSTRAINT `attendance_ibfk_3` FOREIGN KEY (`recorded_by`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`subscription_id`) REFERENCES `subscriptions` (`subscription_id`),
  ADD CONSTRAINT `payments_ibfk_2` FOREIGN KEY (`received_by`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `subscriptions`
--
ALTER TABLE `subscriptions`
  ADD CONSTRAINT `subscriptions_ibfk_1` FOREIGN KEY (`member_id`) REFERENCES `members` (`member_id`),
  ADD CONSTRAINT `subscriptions_ibfk_2` FOREIGN KEY (`plan_id`) REFERENCES `plans` (`plan_id`),
  ADD CONSTRAINT `subscriptions_ibfk_3` FOREIGN KEY (`created_by`) REFERENCES `users` (`user_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
