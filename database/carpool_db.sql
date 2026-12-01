-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 01, 2026 at 09:06 AM
-- Server version: 8.4.3
-- PHP Version: 8.3.33

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `carpool_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `bookings`
--

CREATE TABLE `bookings` (
  `booking_id` int UNSIGNED NOT NULL,
  `route_id` int UNSIGNED NOT NULL,
  `passenger_id` int UNSIGNED NOT NULL,
  `status` enum('Confirmed','Cancelled') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Confirmed',
  `booked_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `cancelled_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `bookings`
--

INSERT INTO `bookings` (`booking_id`, `route_id`, `passenger_id`, `status`, `booked_at`, `cancelled_at`) VALUES
(1, 1, 5, 'Confirmed', '2026-11-15 00:00:00', NULL),
(2, 1, 6, 'Confirmed', '2026-11-15 01:10:00', NULL),
(3, 3, 7, 'Confirmed', '2026-11-16 05:00:00', NULL),
(4, 3, 8, 'Cancelled', '2026-11-16 06:00:00', '2026-11-17 10:00:00'),
(5, 4, 5, 'Confirmed', '2026-11-16 11:30:00', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `driver_applications`
--

CREATE TABLE `driver_applications` (
  `application_id` int UNSIGNED NOT NULL,
  `driver_id` int UNSIGNED NOT NULL,
  `license_number` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `license_image_path` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `vehicle_plate_number` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `vehicle_model` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `vehicle_color` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `vehicle_registration_image_path` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('Pending','Approved','Rejected') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Pending',
  `rejection_reason` text COLLATE utf8mb4_unicode_ci,
  `submitted_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `reviewed_by` int UNSIGNED DEFAULT NULL,
  `reviewed_at` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `driver_applications`
--

INSERT INTO `driver_applications` (`application_id`, `driver_id`, `license_number`, `license_image_path`, `vehicle_plate_number`, `vehicle_model`, `vehicle_color`, `vehicle_registration_image_path`, `status`, `rejection_reason`, `submitted_at`, `reviewed_by`, `reviewed_at`) VALUES
(1, 2, 'D1234567', 'uploads/licenses/driver2_license.jpg', 'TCD1234', 'Perodua Myvi', 'White', 'uploads/vehicles/driver2_vehicle.jpg', 'Approved', NULL, '2026-11-05 01:00:00', 1, '2026-11-06 10:00:00'),
(2, 3, 'D7654321', 'uploads/licenses/driver3_license.jpg', 'TDE5678', 'Proton Saga', 'Silver', 'uploads/vehicles/driver3_vehicle.jpg', 'Approved', NULL, '2026-11-05 02:30:00', 1, '2026-11-06 10:15:00'),
(3, 4, 'D1122334', 'uploads/licenses/driver4_license_v1.jpg', 'TFG9012', 'Perodua Axia', 'Red', 'uploads/vehicles/driver4_vehicle_v1.jpg', 'Rejected', 'Driving license image is blurry and unreadable.', '2026-11-06 03:00:00', 1, '2026-11-07 09:30:00'),
(4, 4, 'D1122334', 'uploads/licenses/driver4_license_v2.jpg', 'TFG9012', 'Perodua Axia', 'Red', 'uploads/vehicles/driver4_vehicle_v2.jpg', 'Pending', NULL, '2026-11-10 07:00:00', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `routes`
--

CREATE TABLE `routes` (
  `route_id` int UNSIGNED NOT NULL,
  `driver_id` int UNSIGNED NOT NULL,
  `origin` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `destination` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `departure_date` date NOT NULL,
  `departure_time` time NOT NULL,
  `total_seats` tinyint UNSIGNED NOT NULL,
  `available_seats` tinyint UNSIGNED NOT NULL,
  `fare` decimal(6,2) NOT NULL DEFAULT '0.00',
  `status` enum('Active','Deleted','Completed') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ;

--
-- Dumping data for table `routes`
--

INSERT INTO `routes` (`route_id`, `driver_id`, `origin`, `destination`, `departure_date`, `departure_time`, `total_seats`, `available_seats`, `fare`, `status`, `created_at`) VALUES
(1, 2, 'Kuala Ibai', 'UiTM Kampus Kuala Terengganu', '2026-11-23', '07:30:00', 3, 1, 3.00, 'Active', '2026-11-12 12:00:00'),
(2, 2, 'UiTM Kampus Kuala Terengganu', 'Kuala Ibai', '2026-11-23', '17:30:00', 3, 3, 3.00, 'Active', '2026-11-12 12:05:00'),
(3, 3, 'Kuala Terengganu', 'Kuantan', '2026-11-27', '14:00:00', 4, 3, 25.00, 'Active', '2026-11-13 01:00:00'),
(4, 3, 'Marang', 'UiTM Kampus Kuala Terengganu', '2026-11-24', '07:15:00', 3, 2, 4.00, 'Active', '2026-11-13 01:30:00'),
(5, 2, 'UiTM Kampus Kuala Terengganu', 'Kota Bharu', '2026-12-04', '15:00:00', 4, 4, 20.00, 'Active', '2026-11-14 10:00:00');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int UNSIGNED NOT NULL,
  `full_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `student_staff_id` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone_number` varchar(15) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password_hash` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('driver','passenger','security_admin') COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`user_id`, `full_name`, `student_staff_id`, `email`, `phone_number`, `password_hash`, `role`, `created_at`) VALUES
(1, 'Razali bin Ahmad', 'S100001', 'razali.security@uitm.edu.my', '0121110001', '$2y$10$abcdefghijklmnopqrstuuABCDEFGHIJKLMNOPQRSTUVWXYZ01234', 'security_admin', '2026-11-01 00:00:00'),
(2, 'Aiman Hakimi bin Zulkifli', '2026201001', '2026201001@student.uitm.edu.my', '0132220002', '$2y$10$abcdefghijklmnopqrstuuABCDEFGHIJKLMNOPQRSTUVWXYZ01234', 'driver', '2026-11-02 02:30:00'),
(3, 'Nurul Huda binti Samad', '2026201002', '2026201002@student.uitm.edu.my', '0143330003', '$2y$10$abcdefghijklmnopqrstuuABCDEFGHIJKLMNOPQRSTUVWXYZ01234', 'driver', '2026-11-02 03:15:00'),
(4, 'Farid Iskandar bin Omar', '2026201003', '2026201003@student.uitm.edu.my', '0154440004', '$2y$10$abcdefghijklmnopqrstuuABCDEFGHIJKLMNOPQRSTUVWXYZ01234', 'driver', '2026-11-03 01:45:00'),
(5, 'Nur Izzati binti Kamal', '2026201004', '2026201004@student.uitm.edu.my', '0165550005', '$2y$10$abcdefghijklmnopqrstuuABCDEFGHIJKLMNOPQRSTUVWXYZ01234', 'passenger', '2026-11-03 06:20:00'),
(6, 'Haziq Danial bin Roslan', '2026201005', '2026201005@student.uitm.edu.my', '0176660006', '$2y$10$abcdefghijklmnopqrstuuABCDEFGHIJKLMNOPQRSTUVWXYZ01234', 'passenger', '2026-11-04 00:10:00'),
(7, 'Alya Sofea binti Mazlan', '2026201006', '2026201006@student.uitm.edu.my', '0187770007', '$2y$10$abcdefghijklmnopqrstuuABCDEFGHIJKLMNOPQRSTUVWXYZ01234', 'passenger', '2026-11-04 08:00:00'),
(8, 'Amirul Hafiz bin Jamal', '2026201007', '2026201007@student.uitm.edu.my', '0198880008', '$2y$10$abcdefghijklmnopqrstuuABCDEFGHIJKLMNOPQRSTUVWXYZ01234', 'passenger', '2026-11-05 04:30:00');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `bookings`
--
ALTER TABLE `bookings`
  ADD PRIMARY KEY (`booking_id`),
  ADD KEY `idx_bookings_route` (`route_id`),
  ADD KEY `idx_bookings_passenger` (`passenger_id`);

--
-- Indexes for table `driver_applications`
--
ALTER TABLE `driver_applications`
  ADD PRIMARY KEY (`application_id`),
  ADD KEY `idx_app_driver` (`driver_id`),
  ADD KEY `idx_app_reviewer` (`reviewed_by`),
  ADD KEY `idx_app_status` (`status`);

--
-- Indexes for table `routes`
--
ALTER TABLE `routes`
  ADD PRIMARY KEY (`route_id`),
  ADD KEY `idx_routes_driver` (`driver_id`),
  ADD KEY `idx_routes_search` (`origin`,`destination`,`departure_date`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `uq_users_email` (`email`),
  ADD UNIQUE KEY `uq_users_student_staff_id` (`student_staff_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `bookings`
--
ALTER TABLE `bookings`
  MODIFY `booking_id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `driver_applications`
--
ALTER TABLE `driver_applications`
  MODIFY `application_id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `routes`
--
ALTER TABLE `routes`
  MODIFY `route_id` int UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `bookings`
--
ALTER TABLE `bookings`
  ADD CONSTRAINT `fk_bookings_passenger` FOREIGN KEY (`passenger_id`) REFERENCES `users` (`user_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_bookings_route` FOREIGN KEY (`route_id`) REFERENCES `routes` (`route_id`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Constraints for table `driver_applications`
--
ALTER TABLE `driver_applications`
  ADD CONSTRAINT `fk_app_driver` FOREIGN KEY (`driver_id`) REFERENCES `users` (`user_id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_app_reviewer` FOREIGN KEY (`reviewed_by`) REFERENCES `users` (`user_id`) ON DELETE RESTRICT ON UPDATE CASCADE;

--
-- Constraints for table `routes`
--
ALTER TABLE `routes`
  ADD CONSTRAINT `fk_routes_driver` FOREIGN KEY (`driver_id`) REFERENCES `users` (`user_id`) ON DELETE RESTRICT ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
