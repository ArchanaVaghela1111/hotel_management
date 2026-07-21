-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Feb 13, 2026 at 08:29 PM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `luxury`
--

-- --------------------------------------------------------

--
-- Table structure for table `banquet`
--

CREATE TABLE `banquet` (
  `id` int(11) NOT NULL,
  `image` varchar(255) NOT NULL,
  `banquet_name` varchar(255) NOT NULL,
  `person` varchar(100) NOT NULL,
  `description` varchar(255) NOT NULL,
  `price` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `banquet_booking`
--

CREATE TABLE `banquet_booking` (
  `banquet_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(255) NOT NULL,
  `mobile` varchar(15) NOT NULL,
  `event_date` date NOT NULL,
  `banquet_type` varchar(255) NOT NULL,
  `guest_count` varchar(255) NOT NULL,
  `food_type` varchar(255) NOT NULL,
  `event_type` varchar(255) NOT NULL,
  `decoration` varchar(255) NOT NULL,
  `payment_method` enum('CARD','CASH','UPI') NOT NULL,
  `card_type` enum('Debit Card','Credit Card') DEFAULT NULL,
  `upi_screenshot` varchar(255) DEFAULT NULL,
  `total_amount` int(11) NOT NULL,
  `payment_status` enum('PENDING','PAID') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `booking`
--

CREATE TABLE `booking` (
  `booking_id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `mobile` varchar(13) NOT NULL,
  `check_in` date NOT NULL,
  `check_out` date NOT NULL,
  `room_type` varchar(255) NOT NULL,
  `adults` varchar(50) NOT NULL,
  `children` varchar(50) NOT NULL,
  `email` varchar(255) NOT NULL,
  `payment_method` enum('CASH','CARD','UPI') NOT NULL,
  `upi_screenshot` varchar(255) DEFAULT NULL,
  `payment_status` enum('PENDING','PAID') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `booking`
--

INSERT INTO `booking` (`booking_id`, `name`, `mobile`, `check_in`, `check_out`, `room_type`, `adults`, `children`, `email`, `payment_method`, `upi_screenshot`, `payment_status`) VALUES
(1, 'AKKU', '8855566552', '2026-02-12', '2026-02-13', 'delux room', '2', '0', 'vaghelaakku1@gmail.com', 'CASH', NULL, 'PENDING'),
(2, 'AKKU', '8855664411', '2026-02-13', '2026-02-15', 'delux room', '2', '0', 'vaghelaakku1@gmail.com', 'CASH', NULL, 'PENDING'),
(3, 'AKKU', '8855662244', '0026-02-12', '2026-02-14', 'delux room', '1', '0', 'vaghelaakku1@gmail.com', 'CASH', NULL, 'PENDING'),
(4, 'AKKU', '8844552233', '2026-02-12', '2026-02-14', 'delux room', '2', '1', 'vaghelaakku1@gmail.com', 'CASH', NULL, 'PENDING'),
(5, 'archana', '4587541265', '2026-02-11', '2026-02-14', 'delux room', '2', '0', 'akkuvaghela8@gmail.com', 'CARD', NULL, 'PAID'),
(6, 'AKKU VAGHELA', '9909498555', '2026-02-12', '2026-02-13', 'delux room', '2', '3', 'vaghelaakku1@gmail.com', 'UPI', 'img_2.jpg', 'PAID');

-- --------------------------------------------------------

--
-- Table structure for table `contact`
--

CREATE TABLE `contact` (
  `id` int(10) NOT NULL,
  `name` varchar(100) NOT NULL,
  `mobile` varchar(10) NOT NULL,
  `email` varchar(100) NOT NULL,
  `message` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `contact`
--

INSERT INTO `contact` (`id`, `name`, `mobile`, `email`, `message`) VALUES
(1, 'vaghela archana', '7854980000', 'vaghelaakku1@gmail.com', 'contact me for banquet');

-- --------------------------------------------------------

--
-- Table structure for table `feedback`
--

CREATE TABLE `feedback` (
  `id` int(10) NOT NULL,
  `name` varchar(100) NOT NULL,
  `experience` varchar(100) NOT NULL,
  `rating` int(11) NOT NULL,
  `message` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `feedback`
--

INSERT INTO `feedback` (`id`, `name`, `experience`, `rating`, `message`) VALUES
(1, 'Akku', 'Excellent', 4, 'Best experience in hotel !');

-- --------------------------------------------------------

--
-- Table structure for table `otp_verification`
--

CREATE TABLE `otp_verification` (
  `id` int(11) NOT NULL,
  `otp` varchar(6) NOT NULL,
  `email` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `otp_verification`
--

INSERT INTO `otp_verification` (`id`, `otp`, `email`, `created_at`) VALUES
(8, '409784', 'akkuvaghela8@gmail.com', '2026-02-10 17:05:52'),
(9, '474773', 'parmarharsh1809@gmail.com', '2026-02-10 17:12:24'),
(12, '659328', 'vaghelaakku1@gmail.com', '2026-02-10 17:27:06'),
(14, '313060', 'akkuvaghela03@gmail.com', '2026-02-13 17:53:55'),
(15, '189447', 'archanavaghela52@gmail.com', '2026-02-13 17:55:48');

-- --------------------------------------------------------

--
-- Table structure for table `register`
--

CREATE TABLE `register` (
  `id` int(10) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `register`
--

INSERT INTO `register` (`id`, `name`, `email`, `password`) VALUES
(1, 'vaghela akku', 'vaghelaakku1@gmail.com', '500'),
(2, 'akku vaghela', 'akkuvaghela8@gmail.com', '4000'),
(3, 'abc', 'parmarharsh1809@gmail.com', '123'),
(4, 'aaa', 'akkuvaghela03@gmail.com', '100'),
(5, 'av', 'vaghelaakku1@gmail.com', '500'),
(6, 'aaa', 'archanavaghela52@gmail.com', '600');

-- --------------------------------------------------------

--
-- Table structure for table `rooms`
--

CREATE TABLE `rooms` (
  `id` int(11) NOT NULL,
  `image` varchar(255) NOT NULL,
  `room_type` varchar(255) NOT NULL,
  `description` varchar(500) NOT NULL,
  `price` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `rooms`
--

INSERT INTO `rooms` (`id`, `image`, `room_type`, `description`, `price`) VALUES
(1, 'img/rooms_uploads/1770495640120_img_1.jpg', 'Delux Room', 'Experience luxury and comfort in our spacious deluxe room with premium amenities and modern furnishings.', '3000'),
(2, 'img/rooms_uploads/1770897618286_img_1.jpg', 'Executive Room', 'Enjoy extra space and elegant interiors designed for a comfortable and relaxing stay.', '3500'),
(3, 'img/rooms_uploads/1770897657117_img_1.jpg', 'Connecting Room', 'Designed especially for families and friends, our Connecting Rooms provide the perfect blend of privacy and togetherness. ', '1400'),
(4, 'img/rooms_uploads/1770897805120_img_2.jpg', 'Presidential Room', 'Indulge in ultimate luxury with royal decor, premium facilities, and a truly exclusive experience.', '5500'),
(5, 'img/rooms_uploads/1770897868852_img_3.jpg', 'Family Room', 'Perfectly designed for families, offering more space, comfort, and convenience for everyone.', '4200'),
(6, 'img/rooms_uploads/1770897977875_img_5.jpg', 'Standard Room', 'A comfortable and affordable room with all essential amenities for a pleasant stay.', '5000');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `banquet`
--
ALTER TABLE `banquet`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `banquet_booking`
--
ALTER TABLE `banquet_booking`
  ADD PRIMARY KEY (`banquet_id`);

--
-- Indexes for table `booking`
--
ALTER TABLE `booking`
  ADD PRIMARY KEY (`booking_id`);

--
-- Indexes for table `contact`
--
ALTER TABLE `contact`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `feedback`
--
ALTER TABLE `feedback`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `otp_verification`
--
ALTER TABLE `otp_verification`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `register`
--
ALTER TABLE `register`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `rooms`
--
ALTER TABLE `rooms`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `banquet`
--
ALTER TABLE `banquet`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `banquet_booking`
--
ALTER TABLE `banquet_booking`
  MODIFY `banquet_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `booking`
--
ALTER TABLE `booking`
  MODIFY `booking_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `contact`
--
ALTER TABLE `contact`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `feedback`
--
ALTER TABLE `feedback`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `otp_verification`
--
ALTER TABLE `otp_verification`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `register`
--
ALTER TABLE `register`
  MODIFY `id` int(10) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `rooms`
--
ALTER TABLE `rooms`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
