-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Apr 19, 2025 at 11:11 AM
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
-- Database: `railway_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `tickets`
--

CREATE TABLE `tickets` (
  `id` int(11) NOT NULL,
  `user_email` varchar(100) DEFAULT NULL,
  `train_id` int(11) DEFAULT NULL,
  `passenger_name` varchar(120) DEFAULT NULL,
  `age` int(11) DEFAULT NULL,
  `gender` varchar(120) DEFAULT NULL,
  `seat` varchar(120) DEFAULT NULL,
  `seat_number` varchar(10) DEFAULT NULL,
  `journey_date` varchar(120) DEFAULT NULL,
  `pnr_number` varchar(120) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tickets`
--

INSERT INTO `tickets` (`id`, `user_email`, `train_id`, `passenger_name`, `age`, `gender`, `seat`, `seat_number`, `journey_date`, `pnr_number`) VALUES
(31, 'vpadariya166@rku.ac.in', 14, 'Vasu Padariya', 19, 'Male', 'Window Seat', '25', '2006-05-26', '9841068987'),
(32, 'rutu14@rku.ac.in', 3, 'Rutu', 23, 'Male', 'Side Lower', '29', '1999-08-24', '3731225780');

-- --------------------------------------------------------

--
-- Table structure for table `trains`
--

CREATE TABLE `trains` (
  `id` int(11) NOT NULL,
  `train_number` varchar(20) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `train_type` varchar(50) DEFAULT NULL,
  `departure` varchar(100) DEFAULT NULL,
  `departure_time` time DEFAULT NULL,
  `arrival` varchar(100) DEFAULT NULL,
  `arrival_time` time DEFAULT NULL,
  `duration` varchar(20) DEFAULT NULL,
  `seat_availability` int(11) DEFAULT 0,
  `fare` decimal(10,2) DEFAULT 0.00,
  `status` enum('Running','Delayed','Canceled') DEFAULT 'Running',
  `route` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `trains`
--

INSERT INTO `trains` (`id`, `train_number`, `name`, `train_type`, `departure`, `departure_time`, `arrival`, `arrival_time`, `duration`, `seat_availability`, `fare`, `status`, `route`) VALUES
(1, 'RAJ001', 'Rajdhani Express', 'Superfast', 'Delhi', '10:00:00', 'Mumbai', '14:00:00', '4h 00m', 99, 150.00, 'Running', 'Delhi → Jaipur → Ahmedabad → Mumbai'),
(2, 'SHA001', 'Shatabdi Express', 'Express', 'Kolkata', '07:30:00', 'Delhi', '12:00:00', '4h 30m', 150, 120.00, 'Running', 'Kolkata → Patna → Kanpur → Delhi'),
(3, 'DUR001', 'Duronto Express', 'Superfast', 'Bangalore', '06:00:00', 'Chennai', '09:00:00', '3h 00m', 119, 100.00, 'Running', 'Bangalore → Chennai'),
(4, 'INT001', 'Intercity Express', 'Fast', 'Hyderabad', '08:00:00', 'Pune', '12:00:00', '4h 00m', 80, 130.00, 'Running', 'Hyderabad → Solapur → Pune'),
(5, 'SUP001', 'Superfast Express', 'Superfast', 'Mumbai', '09:00:00', 'Kolkata', '13:00:00', '4h 00m', 199, 110.00, 'Running', 'Mumbai → Nagpur → Raipur → Kolkata'),
(11, 'ABC123', 'Vande Bharat', 'Electric Very Fast', 'Mumbai', '22:54:00', 'Ahmedabad', '23:54:00', '1h 00', 200, 500.00, 'Running', 'Mumbai → Ahmedabad'),
(12, '19015', 'Saurashtra Express', 'Express', 'Rajkot', '06:00:00', 'Mumbai', '20:30:00', '14h 30m', 250, 450.00, 'Running', 'Rajkot → Jamnagar → Surat → Mumbai'),
(13, '12901', 'Gujarat Mail', 'Mail', 'Ahmedabad', '22:00:00', 'Mumbai', '06:30:00', '8h 30m', 300, 550.00, 'Running', 'Ahmedabad → Vadodara → Surat → Mumbai'),
(14, '19251', 'Somnath Express', 'Express', 'Somnath', '07:20:00', 'Ahmedabad', '16:00:00', '8h 40m', 198, 400.00, 'Running', 'Somnath → Junagadh → Rajkot → Ahmedabad');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(100) DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `address` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password`, `phone`, `address`) VALUES
(11, 'Vasu Padariya', 'vpadariya166@rku.ac.in', '123456', '9687075300', 'Rajkot'),
(12, 'Rutu', 'rutu14@rku.ac.in', '1234', '9959944444', 'Jetpur'),
(13, 'Milan', 'milan16@rku.ac.in', '123', '8858898351', 'Rajkot');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `tickets`
--
ALTER TABLE `tickets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `user_email` (`user_email`),
  ADD KEY `train_id` (`train_id`);

--
-- Indexes for table `trains`
--
ALTER TABLE `trains`
  ADD PRIMARY KEY (`id`);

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
-- AUTO_INCREMENT for table `tickets`
--
ALTER TABLE `tickets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT for table `trains`
--
ALTER TABLE `trains`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `tickets`
--
ALTER TABLE `tickets`
  ADD CONSTRAINT `tickets_ibfk_1` FOREIGN KEY (`user_email`) REFERENCES `users` (`email`),
  ADD CONSTRAINT `tickets_ibfk_2` FOREIGN KEY (`train_id`) REFERENCES `trains` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
