-- phpMyAdmin SQL Dump
-- version 5.2.3
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 22, 2026 at 08:42 AM
-- Server version: 10.11.19-MariaDB
-- PHP Version: 8.5.13

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `arrowstack_sql`
--

-- --------------------------------------------------------

--
-- Table structure for table `customers`
--

CREATE TABLE `customers` (
  `customer_id` int(11) NOT NULL,
  `customer_name` varchar(100) NOT NULL,
  `email` varchar(100) DEFAULT NULL,
  `signup_date` date NOT NULL,
  `city` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `customers`
--

INSERT INTO `customers` (`customer_id`, `customer_name`, `email`, `signup_date`, `city`) VALUES
(1, 'Aarav Sharma', 'aarav@gmail.com', '2025-01-10', 'Mumbai'),
(2, 'Priya Patel', 'priya@gmail.com', '2025-01-15', 'Pune'),
(3, 'Rahul Verma', 'rahul@gmail.com', '2025-02-05', 'Nagpur'),
(4, 'Sneha Joshi', 'sneha@gmail.com', '2025-02-20', 'Delhi'),
(5, 'Rohan Mehta', 'rohan@gmail.com', '2025-03-12', 'Mumbai'),
(6, 'Ananya Rao', 'ananya@gmail.com', '2025-03-18', 'Pune'),
(7, 'Karan Shah', 'karan@gmail.com', '2025-04-08', 'Nagpur'),
(8, 'Neha Singh', 'neha@gmail.com', '2025-04-22', 'Delhi'),
(9, 'Vikram Das', 'vikram@gmail.com', '2025-05-10', 'Mumbai'),
(10, 'Isha Kulkarni', 'isha@gmail.com', '2025-05-15', 'Pune');

-- --------------------------------------------------------

--
-- Table structure for table `orders`
--

CREATE TABLE `orders` (
  `order_id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `order_date` date NOT NULL,
  `status` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `orders`
--

INSERT INTO `orders` (`order_id`, `customer_id`, `order_date`, `status`) VALUES
(1, 1, '2025-01-12', 'Completed'),
(2, 2, '2025-01-20', 'Completed'),
(3, 1, '2025-02-15', 'Completed'),
(4, 3, '2025-02-10', 'Completed'),
(5, 4, '2025-02-25', 'Completed'),
(6, 2, '2025-03-05', 'Completed'),
(7, 5, '2025-03-15', 'Completed'),
(8, 3, '2025-03-20', 'Completed'),
(9, 6, '2025-03-25', 'Completed'),
(10, 7, '2025-04-12', 'Completed'),
(11, 5, '2025-04-20', 'Completed'),
(12, 8, '2025-04-25', 'Completed'),
(13, 9, '2025-05-12', 'Completed'),
(14, 7, '2025-05-20', 'Completed'),
(15, 10, '2025-05-25', 'Completed'),
(16, 1, '2025-05-28', 'Completed');

-- --------------------------------------------------------

--
-- Table structure for table `order_items`
--

CREATE TABLE `order_items` (
  `item_id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `product_id` int(11) NOT NULL,
  `quantity` int(11) NOT NULL,
  `unit_price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `order_items`
--

INSERT INTO `order_items` (`item_id`, `order_id`, `product_id`, `quantity`, `unit_price`) VALUES
(1, 1, 1, 1, 55000.00),
(2, 2, 2, 1, 20000.00),
(3, 3, 3, 2, 2000.00),
(4, 4, 2, 1, 20000.00),
(5, 5, 4, 2, 1500.00),
(6, 6, 3, 1, 2000.00),
(7, 7, 1, 1, 55000.00),
(8, 8, 5, 1, 5000.00),
(9, 9, 4, 2, 1500.00),
(10, 10, 2, 1, 20000.00),
(11, 11, 3, 2, 2000.00),
(12, 12, 5, 1, 5000.00),
(13, 13, 1, 1, 55000.00),
(14, 14, 2, 1, 20000.00),
(15, 15, 3, 1, 2000.00),
(16, 16, 5, 1, 5000.00);

-- --------------------------------------------------------

--
-- Table structure for table `payments`
--

CREATE TABLE `payments` (
  `payment_id` int(11) NOT NULL,
  `order_id` int(11) NOT NULL,
  `payment_date` date NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_method` varchar(30) DEFAULT NULL,
  `payment_status` varchar(30) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payments`
--

INSERT INTO `payments` (`payment_id`, `order_id`, `payment_date`, `amount`, `payment_method`, `payment_status`) VALUES
(1, 1, '2025-01-12', 55000.00, 'UPI', 'Paid'),
(2, 2, '2025-01-20', 20000.00, 'Card', 'Paid'),
(3, 3, '2025-02-15', 4000.00, 'UPI', 'Paid'),
(4, 4, '2025-02-10', 20000.00, 'Card', 'Paid'),
(5, 5, '2025-02-25', 3000.00, 'UPI', 'Paid'),
(6, 6, '2025-03-05', 2000.00, 'Card', 'Paid'),
(7, 7, '2025-03-15', 55000.00, 'UPI', 'Paid'),
(8, 8, '2025-03-20', 5000.00, 'UPI', 'Paid'),
(9, 9, '2025-03-25', 3000.00, 'Card', 'Paid'),
(10, 10, '2025-04-12', 20000.00, 'UPI', 'Paid'),
(11, 11, '2025-04-20', 4000.00, 'Card', 'Paid'),
(12, 12, '2025-04-25', 5000.00, 'UPI', 'Paid'),
(13, 13, '2025-05-12', 55000.00, 'Card', 'Paid'),
(14, 14, '2025-05-20', 20000.00, 'UPI', 'Paid'),
(15, 15, '2025-05-25', 2000.00, 'UPI', 'Paid'),
(16, 16, '2025-05-28', 5000.00, 'Card', 'Paid');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `product_id` int(11) NOT NULL,
  `product_name` varchar(100) NOT NULL,
  `category` varchar(50) DEFAULT NULL,
  `price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`product_id`, `product_name`, `category`, `price`) VALUES
(1, 'Laptop', 'Electronics', 55000.00),
(2, 'Mobile', 'Electronics', 20000.00),
(3, 'Headphones', 'Accessories', 2000.00),
(4, 'Keyboard', 'Accessories', 1500.00),
(5, 'Smartwatch', 'Electronics', 5000.00);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`customer_id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `orders`
--
ALTER TABLE `orders`
  ADD PRIMARY KEY (`order_id`),
  ADD KEY `customer_id` (`customer_id`);

--
-- Indexes for table `order_items`
--
ALTER TABLE `order_items`
  ADD PRIMARY KEY (`item_id`),
  ADD KEY `order_id` (`order_id`),
  ADD KEY `product_id` (`product_id`);

--
-- Indexes for table `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`payment_id`),
  ADD KEY `order_id` (`order_id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`product_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `customers`
--
ALTER TABLE `customers`
  MODIFY `customer_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `orders`
--
ALTER TABLE `orders`
  MODIFY `order_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `order_items`
--
ALTER TABLE `order_items`
  MODIFY `item_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `payments`
--
ALTER TABLE `payments`
  MODIFY `payment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `product_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `orders`
--
ALTER TABLE `orders`
  ADD CONSTRAINT `orders_ibfk_1` FOREIGN KEY (`customer_id`) REFERENCES `customers` (`customer_id`);

--
-- Constraints for table `order_items`
--
ALTER TABLE `order_items`
  ADD CONSTRAINT `order_items_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`),
  ADD CONSTRAINT `order_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`product_id`);

--
-- Constraints for table `payments`
--
ALTER TABLE `payments`
  ADD CONSTRAINT `payments_ibfk_1` FOREIGN KEY (`order_id`) REFERENCES `orders` (`order_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
