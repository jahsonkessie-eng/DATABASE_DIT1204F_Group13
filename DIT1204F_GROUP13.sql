-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jun 27, 2026 at 06:55 PM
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
-- Database: `market_stall_allocation`
--

-- --------------------------------------------------------

--
-- Table structure for table `allocation`
--

CREATE TABLE `allocation` (
  `AllocationID` int(11) NOT NULL,
  `TraderID` int(11) NOT NULL,
  `StallID` int(11) NOT NULL,
  `AllocationDate` date NOT NULL DEFAULT curdate(),
  `Status` enum('Active','Ended') NOT NULL DEFAULT 'Active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `allocation`
--

INSERT INTO `allocation` (`AllocationID`, `TraderID`, `StallID`, `AllocationDate`, `Status`) VALUES
(1, 1, 1, '2026-01-10', 'Active'),
(2, 1, 2, '2026-02-15', 'Active'),
(3, 2, 4, '2026-01-20', 'Active'),
(4, 3, 6, '2026-03-01', 'Active'),
(5, 4, 7, '2026-03-05', 'Active'),
(6, 5, 1, '2025-11-01', 'Ended');

-- --------------------------------------------------------

--
-- Table structure for table `market`
--

CREATE TABLE `market` (
  `MarketID` int(11) NOT NULL,
  `MarketName` varchar(100) NOT NULL,
  `Location` varchar(100) NOT NULL,
  `CreatedAt` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `market`
--

INSERT INTO `market` (`MarketID`, `MarketName`, `Location`, `CreatedAt`) VALUES
(1, 'Bo Central Market', 'Bo City', '2026-06-27 15:55:44'),
(2, 'Makeni Main Market', 'Makeni', '2026-06-27 15:55:44'),
(3, 'Kenema Trade Market', 'Kenema', '2026-06-27 15:55:44');

-- --------------------------------------------------------

--
-- Table structure for table `stall`
--

CREATE TABLE `stall` (
  `StallID` int(11) NOT NULL,
  `Location` varchar(100) NOT NULL,
  `Size` varchar(50) NOT NULL,
  `MonthlyFee` decimal(10,2) NOT NULL DEFAULT 50.00,
  `Status` enum('Available','Occupied') NOT NULL DEFAULT 'Available',
  `MarketID` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `stall`
--

INSERT INTO `stall` (`StallID`, `Location`, `Size`, `MonthlyFee`, `Status`, `MarketID`) VALUES
(1, 'Row A - Stall 1', 'Small (2x2m)', 66.00, 'Occupied', 1),
(2, 'Row A - Stall 2', 'Medium (3x3m)', 99.00, 'Occupied', 1),
(3, 'Row B - Stall 1', 'Small (2x2m)', 60.00, 'Available', 1),
(4, 'Row C - Stall 1', 'Large (4x4m)', 130.00, 'Occupied', 2),
(5, 'Row C - Stall 2', 'Medium (3x3m)', 90.00, 'Available', 2),
(6, 'Row D - Stall 1', 'Small (2x2m)', 55.00, 'Occupied', 3),
(7, 'Row D - Stall 2', 'Medium (3x3m)', 85.00, 'Occupied', 3),
(8, 'Row E - Stall 1', 'Large (4x4m)', 125.00, 'Available', 3);

-- --------------------------------------------------------

--
-- Table structure for table `trader`
--

CREATE TABLE `trader` (
  `TraderID` int(11) NOT NULL,
  `FullName` varchar(100) NOT NULL,
  `Phone` varchar(15) NOT NULL,
  `Address` varchar(150) NOT NULL,
  `RegisteredOn` date NOT NULL DEFAULT curdate()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `trader`
--

INSERT INTO `trader` (`TraderID`, `FullName`, `Phone`, `Address`, `RegisteredOn`) VALUES
(1, 'Aminata Sesay', '076123456', '12 Kissy Road, Bo', '2026-06-27'),
(2, 'Mohamed Conteh', '078234567', '5 Pademba Street, Makeni', '2026-06-27'),
(3, 'Fatmata Bangura', '077345678', '21 Dama Road, Kenema', '2026-06-27'),
(4, 'Ibrahim Kamara', '079456789', '8 Bombali Street, Makeni', '2026-06-27'),
(5, 'Adama Koroma', '076999999', '3 Hangha Road, Kenema', '2026-06-27'),
(6, 'Yusuf Turay', '078678901', '17 New London, Bo', '2026-06-27');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `allocation`
--
ALTER TABLE `allocation`
  ADD PRIMARY KEY (`AllocationID`),
  ADD KEY `fk_allocation_trader` (`TraderID`),
  ADD KEY `fk_allocation_stall` (`StallID`);

--
-- Indexes for table `market`
--
ALTER TABLE `market`
  ADD PRIMARY KEY (`MarketID`);

--
-- Indexes for table `stall`
--
ALTER TABLE `stall`
  ADD PRIMARY KEY (`StallID`),
  ADD KEY `fk_stall_market` (`MarketID`);

--
-- Indexes for table `trader`
--
ALTER TABLE `trader`
  ADD PRIMARY KEY (`TraderID`),
  ADD UNIQUE KEY `Phone` (`Phone`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `allocation`
--
ALTER TABLE `allocation`
  MODIFY `AllocationID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `market`
--
ALTER TABLE `market`
  MODIFY `MarketID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `stall`
--
ALTER TABLE `stall`
  MODIFY `StallID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `trader`
--
ALTER TABLE `trader`
  MODIFY `TraderID` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `allocation`
--
ALTER TABLE `allocation`
  ADD CONSTRAINT `fk_allocation_stall` FOREIGN KEY (`StallID`) REFERENCES `stall` (`StallID`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_allocation_trader` FOREIGN KEY (`TraderID`) REFERENCES `trader` (`TraderID`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `stall`
--
ALTER TABLE `stall`
  ADD CONSTRAINT `fk_stall_market` FOREIGN KEY (`MarketID`) REFERENCES `market` (`MarketID`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
