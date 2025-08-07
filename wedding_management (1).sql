-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Aug 07, 2025 at 12:08 PM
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
-- Database: `wedding_management`
--

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int(11) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `price` decimal(10,2) DEFAULT NULL,
  `sale` int(11) DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `price`, `sale`, `quantity`, `image`, `created_at`, `description`) VALUES
(3, 'wedding songket', 700.00, 5, 7, 'songket.jpg', '2025-06-15 11:25:56', NULL),
(4, 'Classic Accessories', 299.99, 2, 10, 'aksesori.jpg', '2025-06-15 11:26:52', NULL),
(5, 'Canopy Decoration Package', 2000.99, 0, 5, 'transparent canopy.jpg', '2025-06-15 11:29:30', NULL),
(6, 'Throne Decoration', 1500.99, 0, 6, 'pelamin klasik.jpg', '2025-06-15 11:30:20', NULL),
(7, 'Photobooth Decoration', 1500.99, 0, 7, 'vintage photobooth.jpg', '2025-06-15 11:31:24', NULL),
(10, 'white classic dresss', 500.00, 0, 3, 'klasik_putih.jpg', '2025-06-16 06:47:30', NULL),
(11, 'Classic Wedding Dress', 699.00, 0, 2, 'klasik_putih.jpg', '2025-08-07 10:07:00', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `product_bookings`
--

CREATE TABLE `product_bookings` (
  `id` int(11) NOT NULL,
  `username` varchar(255) DEFAULT NULL,
  `booking_id` varchar(255) DEFAULT NULL,
  `product_name` varchar(255) DEFAULT NULL,
  `total_booked` int(11) DEFAULT NULL,
  `total_price` decimal(10,2) DEFAULT NULL,
  `payment_method` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `color` varchar(255) DEFAULT NULL,
  `size` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `product_bookings`
--

INSERT INTO `product_bookings` (`id`, `username`, `booking_id`, `product_name`, `total_booked`, `total_price`, `payment_method`, `created_at`, `color`, `size`) VALUES
(2, 'dee', 'order_684ea28882f17', 'Songket Wedding Dress', 1, 700.00, 'cash', '2025-06-15 10:38:03', NULL, NULL),
(3, 'Alya', 'order_684eaf2d4b9b0', 'Photobooth Decoration', 1, 1000.99, 'cash', '2025-06-15 11:32:02', NULL, NULL),
(4, 'Alya', 'order_684eb0b03e9c7', 'Wedding Aksesori', 1, 299.99, 'cash', '2025-06-15 11:38:28', 'N/A', 'N/A'),
(5, 'dee', 'order_684edcaa65b5c', 'Wedding Classic Dress', 1, 599.99, 'maybank', '2025-06-15 14:46:12', 'White', 'S'),
(6, 'dee', 'order_684edcd47c93d', 'Songket Wedding Dress', 1, 700.00, 'cash', '2025-06-15 14:46:49', 'Maroon', 'M'),
(7, 'dee', 'order_684fa6b418e3f', 'Songket Wedding Dress', 1, 700.00, 'cash', '2025-06-16 05:08:25', 'Soft Blue', 'M'),
(8, 'azri', 'order_684fbd0cee158', 'Songket Wedding Dress', 1, 700.00, 'cash', '2025-06-16 06:43:38', 'Maroon', 'S'),
(9, 'Neeta', 'order_68947a0a6c3e8', 'Songket Wedding Dress', 1, 700.00, 'cash', '2025-08-07 10:03:59', 'Maroon', 'M'),
(10, 'Neeta', 'order_68947a243e1bc', 'Wedding Aksesori', 1, 299.99, 'maybank', '2025-08-07 10:04:22', 'N/A', 'N/A');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `username` varchar(50) NOT NULL,
  `password` varchar(255) NOT NULL,
  `email` varchar(100) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `reset_token` varchar(64) DEFAULT NULL,
  `reset_expires` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`username`, `password`, `email`, `created_at`, `reset_token`, `reset_expires`) VALUES
('afifah', '$2y$10$oJr0AvUEP6sIKITOTrx4YeinMKBhgzVIQHxOeIkl.eOdnxLtMIi2a', 'afifahsarbaini@gmail.com', '2025-01-07 13:06:01', '862a5c267862494db1893d79c7c70a928e69a7ee155ae898d51fe94e99b7cd2b', '2025-01-14 11:57:59'),
('aisha', '$2y$10$rUMLFNUGU2IAbrKvgwy8BODEeKZu/3o6338JdzIDCqT/q2oyWAW9O', 'aishaa@gmail.com', '2024-12-19 03:23:46', NULL, NULL),
('akim', '$2y$10$E/2cLqhntpRU1oJsHoi1cOBpMyBEJrE8BwQVPhcdy88BLED3DTPhS', 'akim@gmail.com', '2025-01-01 02:22:00', NULL, NULL),
('alia', '$2y$10$w6/UnPp.YHXh6ln0uKbhtOIzZjhpdbvsAQpkaM6MilNEmmf.XfLIW', 'alia@gmail.com', '2025-08-07 09:53:22', NULL, NULL),
('along', '$2y$10$M8QI8cMz4ex36yE8KvwGPe4atuHj7DkCQbScfVNvuqFHp2trEbpZ2', 'along@gmail.com', '2025-01-01 01:44:09', NULL, NULL),
('Alya', '$2y$10$twk0trwxGD5L1ZGCb6dzx.d6dPJZsOkAxUX/viy9rA/E0xXop7Yg2', 'Liya@gmail.com', '2025-06-15 10:45:26', NULL, NULL),
('Anis', '$2y$10$S7FBV8VeaZr7QRq6l9mmaOdducml93fXth7G0xBylxrOe54gp1WWm', 'aniskasmuri1166@gmail.com', '2025-06-16 05:11:31', '54e57fe42de9377cdf04111f0ccfde730ae40967997a8bc84987240772d86aad', '2025-06-16 08:11:46'),
('azri', '$2y$10$2JHdLGyt2f0pK1yUXCPgG.KAdoUWraFsgP05SpPAgal9OUL1xnEg2', 'azri@gmail.com', '2025-06-16 06:42:22', NULL, NULL),
('dee', '$2y$10$H36n8tf.j2AEtySU.iHMf.CfQ3qx12DFq0GpuF51k7Xkz.nJHnFsa', 'dee@gmail.com', '2025-06-14 08:09:45', '981eb1b229f6957fd14d781697b2f61f6e24ac55a5805ea88c3d10363a960271', '2025-06-16 08:10:10'),
('Neeta', '$2y$10$mRPhVVBo6rJJziQNLdKqaegS3Z6fWJZHZhXU9F3ApGNEbIp3uXsoK', 'Neeta@gmail.com', '2025-08-07 10:03:07', NULL, NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `product_bookings`
--
ALTER TABLE `product_bookings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- AUTO_INCREMENT for table `product_bookings`
--
ALTER TABLE `product_bookings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
