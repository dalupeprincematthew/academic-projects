-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: May 26, 2026 at 12:36 PM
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
-- Database: `appointment_scheduling_system`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `id` int(11) NOT NULL,
  `username` varchar(50) NOT NULL,
  `password` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`id`, `username`, `password`) VALUES
(1, 'admin', 'admin123');

-- --------------------------------------------------------

--
-- Table structure for table `appointment`
--

CREATE TABLE `appointment` (
  `id` int(11) NOT NULL,
  `full_name` varchar(100) NOT NULL,
  `contact` varchar(50) NOT NULL,
  `service_type` varchar(50) NOT NULL,
  `dentist_name` varchar(100) NOT NULL,
  `appointment_date` date NOT NULL,
  `appointment_time` varchar(30) NOT NULL,
  `notes` text DEFAULT NULL,
  `status` varchar(30) NOT NULL,
  `email` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `appointment`
--

INSERT INTO `appointment` (`id`, `full_name`, `contact`, `service_type`, `dentist_name`, `appointment_date`, `appointment_time`, `notes`, `status`, `email`) VALUES
(3, 'dasda', '09948743211', 'Preventive (Cleanings, Sealants)', 'Dr. Del Rosario', '2026-05-21', '10:30 AM', '', 'Cancelled', ''),
(4, 'asidjashioda', '09871234567', 'Preventive (Cleanings, Sealants)', 'Dr. Nepomuceno', '2026-05-23', '03:30 PM', 'dsadasd', 'Cancelled', 'asdasda'),
(5, 'Prince Matthew Dalupe', '09947651952', 'Restorative (Fillings, Crowns, Root Canals)', 'Dr. Del Rosario', '2026-05-30', '03:30 PM', 'dsadasdas', 'Cancelled', 'asd'),
(6, 'Prince', '09491229981', 'Preventive (Cleanings, Sealants)', 'Dr. Vinuya', '2026-05-30', '1:00 PM', 'dasdasdsa', 'Approved', 'asd'),
(7, 'jake', '09491229931', 'Restorative (Fillings, Crowns, Root Canals)', 'Dr. Del Rosario', '2026-05-29', '1:00 PM', 'dsadas', 'Approved', 'jake@example.com'),
(8, 'Prince', '09987341234', 'Preventive (Cleanings, Sealants)', 'Dr. Del Rosario', '2026-05-22', '03:30 PM', 'asdasdasdsad', 'Completed', 'asdf'),
(9, 'asdfsda', '09987451234', 'Preventive (Cleanings, Sealants)', 'Dr. Del Rosario', '2027-03-19', '10:30 AM', '', 'Cancelled', 'asd'),
(10, 'dfdsafsdaf', '09981234356', 'Cosmetic (Teeth Whitening, Veneers)', 'Dr. Vinuya', '2026-05-23', '09:00 AM', 'Test if status  = \"Completed\"', 'Completed', 'asd'),
(11, 'Prince Matthew Dalupe', '09873441234', 'Restorative (Fillings, Crowns, Root Canals)', 'Dr. Del Rosario', '2026-05-23', '10:00 AM', 'dasdasdasdsa', 'Cancelled', 'Prince@gmail.com'),
(12, 'prince', '09871234567', 'Preventive (Cleanings, Sealants)', 'Dr. Del Rosario', '2026-05-23', '11:00 AM', '', 'Completed', 'asd'),
(13, 'poeqwe', '09998761234', 'Preventive (Cleanings, Sealants)', 'Dr. Del Rosario', '2026-05-23', '10:00 AM', 'sdfsdfdfsd', 'Completed', 'asdw'),
(14, 'Chestcha Cleopas', '09655226167', 'Preventive (Cleanings, Sealants)', 'Dr. Del Rosario', '2026-05-23', '01:00 PM', '', 'Cancelled', 'chestchac@gmail.com'),
(15, 'Prince', '09841234567', 'Restorative (Fillings, Crowns, Root Canals)', 'Dr. Del Rosario', '2026-05-27', '10:00 AM', '', 'Upcoming', 'Prince2@gmail.com'),
(16, 'Prince', '09789876543', 'Restorative (Fillings, Crowns, Root Canals)', 'Dr. Vinuya', '2026-05-25', '09:00 AM', '', 'Cancelled', 'asd'),
(17, 'karl', '09083020071', 'Cosmetic (Teeth Whitening, Veneers)', 'Dr. Pillas', '2029-05-18', '10:00 AM', 'haha', 'Upcoming', 'k@gmail.com'),
(18, 'Prince', '09981234567', 'Preventive (Cleanings, Sealants)', 'Dr. Vinuya', '2026-05-26', '01:00 PM', 'asdasfas', 'Upcoming', 'asd@gmail.com'),
(19, 'Pole', '09881234567', 'Preventive (Cleanings, Sealants)', 'Dr. Vinuya', '2026-05-26', '01:00 PM', 'sadasdas', 'Upcoming', 'asd'),
(20, 'Steffano James Magalon Aragoza', '09662412170', 'Restorative (Fillings, Crowns, Root Canals)', 'Dr. Del Rosario', '2026-06-18', '10:00 AM', 'Pa adjust braces po ako tita', 'Approved', 'james.aragoza@gmail.com'),
(21, 'Steffano', '09306635023', 'Restorative (Fillings, Crowns, Root Canals)', 'Dr. Del Rosario', '2026-05-25', '10:00 AM', '', 'Approved', 'steff.ara@gmail.com');

-- --------------------------------------------------------

--
-- Table structure for table `dentist`
--

CREATE TABLE `dentist` (
  `Id` int(11) NOT NULL,
  `name` int(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user`
--

CREATE TABLE `user` (
  `Id` int(20) UNSIGNED NOT NULL,
  `full_name` varchar(30) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password` varchar(30) NOT NULL,
  `gender` varchar(20) NOT NULL,
  `Birthday` date NOT NULL,
  `age` int(30) NOT NULL,
  `Contacts` varchar(15) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user`
--

INSERT INTO `user` (`Id`, `full_name`, `email`, `password`, `gender`, `Birthday`, `age`, `Contacts`) VALUES
(1, 'dasda', 'asdasda', '12345678', 'Male', '2007-10-09', 18, '0'),
(2, 'prince', 'asd', '123', 'Male', '2007-10-09', 18, '0'),
(3, 'Jake', 'jake@example.com', '123', 'Male', '2018-05-09', 8, '0'),
(4, 'Prr', 'asdf', 'asd', 'Male', '2007-05-23', 18, '0'),
(5, 'asdfg', 'asdfg', '123', 'Male', '2019-05-14', 7, '0'),
(6, 'asdfg', 'asdw', '123', 'Male', '2009-05-13', 17, '09981234567'),
(7, '123124', 'dasdas', '12345', 'Male', '2026-05-22', 0, '09994331234'),
(8, 'Prince Matthew Dalupe', 'Prince@gmail.com', '12345678', 'Male', '2018-05-23', 7, '09987131234'),
(9, 'Chestcha Cleopas', 'chestchac@gmail.com', '12345678', 'Female', '2007-01-08', 19, '09655226167'),
(12, 'Prince Matthew C. Dalupe', 'Prince2@gmail.com', '12345678', 'Male', '2017-05-10', 9, '09981234565'),
(13, 'karl', 'k@gmail.com', '11111111', 'Male', '2016-05-13', 10, '09083920071'),
(14, 'Prince', 'asd@gmail.com', '12345678', 'Male', '2015-05-11', 11, '09987651234'),
(17, 'Steffano James M. Aragoza', 'james.aragoza@gmail.com', 'Steff@0711', 'Male', '2007-11-02', 18, '09662412170');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`);

--
-- Indexes for table `appointment`
--
ALTER TABLE `appointment`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `dentist`
--
ALTER TABLE `dentist`
  ADD PRIMARY KEY (`Id`);

--
-- Indexes for table `user`
--
ALTER TABLE `user`
  ADD PRIMARY KEY (`Id`),
  ADD UNIQUE KEY `Id` (`Id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `appointment`
--
ALTER TABLE `appointment`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `dentist`
--
ALTER TABLE `dentist`
  MODIFY `Id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `user`
--
ALTER TABLE `user`
  MODIFY `Id` int(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
