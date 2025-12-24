-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 24, 2025 at 10:25 PM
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
-- Database: `agrishare`
--

-- --------------------------------------------------------

--
-- Table structure for table `equipment`
--

CREATE TABLE `equipment` (
  `equipment_id` int(11) NOT NULL,
  `owner_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `type` enum('rent','buy') NOT NULL,
  `owner` varchar(100) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `image` varchar(200) DEFAULT NULL,
  `availability_date` date DEFAULT NULL,
  `price_per_day` decimal(10,2) DEFAULT NULL,
  `buy_price` decimal(10,2) DEFAULT NULL,
  `available_from` date DEFAULT NULL,
  `status` enum('available','rented','sold') DEFAULT 'available',
  `category` enum('rent','sale') DEFAULT 'rent',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `equipment`
--

INSERT INTO `equipment` (`equipment_id`, `owner_id`, `name`, `type`, `owner`, `description`, `price`, `image`, `availability_date`, `price_per_day`, `buy_price`, `available_from`, `status`, `category`, `created_at`) VALUES
(5, 1, 'Tractor', 'rent', 'Ramesh Patel', NULL, NULL, 'images/tractor.jpg', '2025-11-10', 1500.00, 50000.00, NULL, 'available', 'rent', '2025-11-08 09:24:54'),
(6, 2, 'Plough', 'rent', 'Mahesh Rao', NULL, NULL, 'images/plough.jpg', '2025-11-12', 1500.00, 20000.00, NULL, 'available', 'rent', '2025-11-08 09:24:54'),
(7, 0, 'Harvester', 'buy', 'Vikas More', NULL, NULL, 'images/harvester.jpg', NULL, 1500.00, NULL, NULL, 'available', 'rent', '2025-11-08 09:24:54'),
(8, 0, 'Sprayer', 'buy', 'Anita Deshmukh', NULL, NULL, 'images/sprayer.jpg', NULL, 1500.00, NULL, NULL, 'available', 'rent', '2025-11-08 09:24:54'),
(9, 1, 'Tractor Model X', 'rent', 'Unknown Owner', 'Efficient tractor for farm use', NULL, 'images/tractor.jpg', NULL, 1500.00, NULL, NULL, 'available', 'rent', '2025-11-08 19:06:29'),
(10, 2, 'Harvester 2000', 'rent', 'Unknown Owner', 'High-yield harvester', NULL, 'images/harvester.jpg', NULL, 1500.00, NULL, NULL, 'available', 'rent', '2025-11-08 19:06:29'),
(11, 1, 'Tractor X', 'rent', 'Unknown Owner', 'Efficient farm tractor', NULL, 'images/tractor.jpg', NULL, 1500.00, NULL, NULL, 'available', 'rent', '2025-11-08 19:11:17'),
(12, 1, 'Harvester 2000', 'rent', 'Unknown Owner', 'High-yield harvester', NULL, 'images/harvester.jpg', NULL, 1500.00, NULL, NULL, 'available', 'rent', '2025-11-08 19:11:17'),
(13, 1, 'Mini Tractor', 'rent', NULL, NULL, 250000.00, 'images/tractor.jpg', NULL, NULL, NULL, NULL, 'available', '', '2025-11-09 10:27:37'),
(14, 1, 'Seed Drill', 'rent', NULL, NULL, 3500.00, 'images/seeds.jpg', NULL, NULL, NULL, NULL, 'available', '', '2025-11-09 10:27:37');

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `payment_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_type` enum('rental','purchase','seed') NOT NULL,
  `reference_id` int(11) DEFAULT NULL,
  `payment_status` enum('success','pending','failed') DEFAULT 'pending',
  `payment_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `purchases`
--

CREATE TABLE `purchases` (
  `purchase_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `equipment_id` int(11) DEFAULT NULL,
  `equipment_name` varchar(100) DEFAULT NULL,
  `buyer_name` varchar(100) DEFAULT NULL,
  `buyer_contact` varchar(20) DEFAULT NULL,
  `price` double DEFAULT NULL,
  `payment_status` varchar(20) DEFAULT NULL,
  `qr_code` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `purchases`
--


-- --------------------------------------------------------

--
-- Table structure for table `rentals`
--

CREATE TABLE `rentals` (
  `rental_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `equipment_id` int(11) NOT NULL,
  `equipment_name` varchar(100) NOT NULL,
  `renter_name` varchar(100) NOT NULL,
  `renter_contact` varchar(20) NOT NULL,
  `rental_days` int(11) NOT NULL,
  `total_price` decimal(10,2) NOT NULL,
  `payment_status` varchar(20) DEFAULT 'Pending',
  `qr_code` varchar(255) DEFAULT NULL,
  `rental_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `rentals`
--



-- --------------------------------------------------------

--
-- Table structure for table `rental_requests`
--

CREATE TABLE `rental_requests` (
  `request_id` int(11) NOT NULL,
  `equipment_id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `total_amount` decimal(10,2) DEFAULT NULL,
  `status` enum('pending','approved','declined','completed') DEFAULT 'pending',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `rental_requests`
--

INSERT INTO `rental_requests` (`request_id`, `equipment_id`, `customer_id`, `start_date`, `end_date`, `total_amount`, `status`, `created_at`) VALUES
(1, 5, 3, '2025-11-08', '2025-11-20', 14400.00, 'pending', '2025-11-08 18:32:15'),
(2, 5, 3, '2025-11-09', '2025-11-10', 1200.00, 'pending', '2025-11-08 18:32:46'),
(3, 5, 3, '2025-10-31', '2025-11-01', 1200.00, 'pending', '2025-11-08 18:39:20'),
(4, 11, 8, '2025-11-09', '2025-11-11', 3000.00, 'pending', '2025-11-08 19:24:07'),
(5, 11, 8, '2025-11-09', '2025-11-11', 3000.00, 'pending', '2025-11-08 19:45:11');

-- --------------------------------------------------------

--
-- Table structure for table `rented_equipment`
--

CREATE TABLE `rented_equipment` (
  `id` int(11) NOT NULL,
  `equipment_id` int(11) NOT NULL,
  `equipment_name` varchar(255) NOT NULL,
  `renter_name` varchar(255) NOT NULL,
  `renter_contact` varchar(20) NOT NULL,
  `days` int(11) NOT NULL,
  `total_price` decimal(10,2) NOT NULL,
  `rent_date` datetime DEFAULT current_timestamp(),
  `image` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `rented_products`
--

CREATE TABLE `rented_products` (
  `id` int(11) NOT NULL,
  `equipment_id` int(11) DEFAULT NULL,
  `equipment_name` varchar(255) DEFAULT NULL,
  `renter_name` varchar(255) DEFAULT NULL,
  `renter_contact` varchar(20) DEFAULT NULL,
  `days` int(11) DEFAULT NULL,
  `total_price` decimal(10,2) DEFAULT NULL,
  `rent_date` datetime DEFAULT current_timestamp(),
  `image` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `rented_products`
--


-- --------------------------------------------------------

--
-- Table structure for table `rent_history`
--

CREATE TABLE `rent_history` (
  `rent_id` int(11) NOT NULL,
  `equipment_id` int(11) DEFAULT NULL,
  `renter_name` varchar(100) DEFAULT NULL,
  `renter_contact` varchar(20) DEFAULT NULL,
  `days` int(11) DEFAULT NULL,
  `total_price` decimal(10,2) DEFAULT NULL,
  `rent_date` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `rent_history`
--



-- --------------------------------------------------------

--
-- Table structure for table `rent_product`
--

CREATE TABLE `rent_product` (
  `id` int(11) NOT NULL,
  `equipment_id` int(11) DEFAULT NULL,
  `equipment_name` varchar(100) DEFAULT NULL,
  `renter_name` varchar(100) DEFAULT NULL,
  `renter_contact` varchar(15) DEFAULT NULL,
  `days` int(11) DEFAULT NULL,
  `total_price` decimal(10,2) DEFAULT NULL,
  `rent_date` datetime DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `seeds`
--

CREATE TABLE `seeds` (
  `seed_id` int(11) NOT NULL,
  `seed_name` varchar(100) NOT NULL,
  `price_per_kg` decimal(10,2) NOT NULL,
  `image` varchar(255) NOT NULL,
  `status` varchar(20) DEFAULT 'available'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `seeds`
--

INSERT INTO `seeds` (`seed_id`, `seed_name`, `price_per_kg`, `image`, `status`) VALUES
(1, 'Wheat Seed', 45.00, 'images/seeds/wheat.png', 'available'),
(2, 'Rice Seed', 60.00, 'images/seeds/rice.png', 'available'),
(3, 'Maize Seed', 50.00, 'images/seeds/maize.png', 'available');

-- --------------------------------------------------------

--
-- Table structure for table `seed_orders`
--

CREATE TABLE `seed_orders` (
  `order_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `seed_id` int(11) NOT NULL,
  `seed_name` varchar(100) DEFAULT NULL,
  `buyer_name` varchar(100) DEFAULT NULL,
  `buyer_contact` varchar(20) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `total_price` decimal(10,2) DEFAULT NULL,
  `payment_status` varchar(20) DEFAULT NULL,
  `qr_code` varchar(255) DEFAULT NULL,
  `order_date` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `seed_purchase`
--

CREATE TABLE `seed_purchase` (
  `id` int(11) NOT NULL,
  `seed_id` int(11) DEFAULT NULL,
  `customer_id` int(11) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `total_amount` decimal(10,2) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `user_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `password` varchar(255) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `role` enum('owner','customer','admin') DEFAULT 'customer',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--



--
-- Indexes for dumped tables
--

--
-- Indexes for table `equipment`
--
ALTER TABLE `equipment`
  ADD PRIMARY KEY (`equipment_id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`payment_id`),
  ADD KEY `user_id` (`user_id`);

--
-- Indexes for table `purchases`
--
ALTER TABLE `purchases`
  ADD PRIMARY KEY (`purchase_id`);

--
-- Indexes for table `rentals`
--
ALTER TABLE `rentals`
  ADD PRIMARY KEY (`rental_id`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `equipment_id` (`equipment_id`);

--
-- Indexes for table `rental_requests`
--
ALTER TABLE `rental_requests`
  ADD PRIMARY KEY (`request_id`),
  ADD KEY `equipment_id` (`equipment_id`),
  ADD KEY `customer_id` (`customer_id`);

--
-- Indexes for table `rented_equipment`
--
ALTER TABLE `rented_equipment`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `rented_products`
--
ALTER TABLE `rented_products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `rent_history`
--
ALTER TABLE `rent_history`
  ADD PRIMARY KEY (`rent_id`),
  ADD KEY `equipment_id` (`equipment_id`);

--
-- Indexes for table `rent_product`
--
ALTER TABLE `rent_product`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `seeds`
--
ALTER TABLE `seeds`
  ADD PRIMARY KEY (`seed_id`);

--
-- Indexes for table `seed_orders`
--
ALTER TABLE `seed_orders`
  ADD PRIMARY KEY (`order_id`);

--
-- Indexes for table `seed_purchase`
--
ALTER TABLE `seed_purchase`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `equipment`
--
ALTER TABLE `equipment`
  MODIFY `equipment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `payment_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `purchases`
--
ALTER TABLE `purchases`
  MODIFY `purchase_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `rentals`
--
ALTER TABLE `rentals`
  MODIFY `rental_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `rental_requests`
--
ALTER TABLE `rental_requests`
  MODIFY `request_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `rented_equipment`
--
ALTER TABLE `rented_equipment`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `rented_products`
--
ALTER TABLE `rented_products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `rent_history`
--
ALTER TABLE `rent_history`
  MODIFY `rent_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `rent_product`
--
ALTER TABLE `rent_product`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `seeds`
--
ALTER TABLE `seeds`
  MODIFY `seed_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `seed_orders`
--
ALTER TABLE `seed_orders`
  MODIFY `order_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `seed_purchase`
--
ALTER TABLE `seed_purchase`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `rentals`
--
ALTER TABLE `rentals`
  ADD CONSTRAINT `rentals_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`user_id`) ON DELETE CASCADE,
  ADD CONSTRAINT `rentals_ibfk_2` FOREIGN KEY (`equipment_id`) REFERENCES `equipment` (`equipment_id`) ON DELETE CASCADE;

--
-- Constraints for table `rental_requests`
--
ALTER TABLE `rental_requests`
  ADD CONSTRAINT `rental_requests_ibfk_1` FOREIGN KEY (`equipment_id`) REFERENCES `equipment` (`equipment_id`),
  ADD CONSTRAINT `rental_requests_ibfk_2` FOREIGN KEY (`customer_id`) REFERENCES `users` (`user_id`);

--
-- Constraints for table `rent_history`
--
ALTER TABLE `rent_history`
  ADD CONSTRAINT `rent_history_ibfk_1` FOREIGN KEY (`equipment_id`) REFERENCES `equipment` (`equipment_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
