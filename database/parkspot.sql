-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Sep 14, 2025 at 07:55 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.1.25

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `parkspot`
--

-- --------------------------------------------------------

--
-- Table structure for table `admin`
--

CREATE TABLE `admin` (
  `a_id` int(11) NOT NULL,
  `name` varchar(30) NOT NULL,
  `username` varchar(30) NOT NULL,
  `password` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `admin`
--

INSERT INTO `admin` (`a_id`, `name`, `username`, `password`) VALUES
(1, 'admin', 'admin@gmail.com', 'admin123');

-- --------------------------------------------------------

--
-- Table structure for table `owner_registration`
--

CREATE TABLE `owner_registration` (
  `O_id` int(11) NOT NULL,
  `name` varchar(40) NOT NULL,
  `email` varchar(50) NOT NULL,
  `mobile` varchar(10) NOT NULL,
  `address` varchar(50) NOT NULL,
  `password` varchar(8) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `owner_registration`
--

INSERT INTO `owner_registration` (`O_id`, `name`, `email`, `mobile`, `address`, `password`) VALUES
(4, 'Jayesh Mahesh Shinde', 'jayeshshinde0212@gmail.com', '8080936025', 'Near Shitladevi Petrol Pump Dapodi, Pune Maharasht', '123'),
(5, 'Dnyaneshwar Kailas Dhotre', 'd@gmail.com', '7756003145', 'Usthal dumala tal-newasa dist-Ahemdnagar', '123'),
(6, 'Aniket Khomane', 'aniket@gmail.com', '123456789', 'Pimple Gurav,pune Maharashtra', '123'),
(7, 'Vaibhav Shinde', 'vaibhav@gmail.com', '8765432321', 'Wagholi,pune', '123'),
(8, 'Jitiesh More', 'jitiesh@gmail.com', '3243234545', 'Akurdi pune', '123');

-- --------------------------------------------------------

--
-- Table structure for table `parking_area`
--

CREATE TABLE `parking_area` (
  `p_id` int(11) NOT NULL,
  `O_id` int(11) NOT NULL,
  `address` varchar(100) NOT NULL,
  `Pincode` int(10) NOT NULL,
  `area` varchar(40) NOT NULL,
  `area_photo` varchar(50) NOT NULL,
  `facilities` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `parking_area`
--

INSERT INTO `parking_area` (`p_id`, `O_id`, `address`, `Pincode`, `area`, `area_photo`, `facilities`) VALUES
(29, 4, 'Usthal dumala tal-newasa dist-Ahemdnagar', 414002, '', '\nparking.jpeg', 'CCTV,Security Guards,Safety Locks,Monthly Passes,E'),
(30, 5, 'Usthal dumala tal-newasa dist-Ahemdnagar', 414002, '', 'parking2.jpeg', 'CCTV,Security Guards'),
(31, 6, 'Usthal dumala tal-newasa dist-Ahemdnagar', 414002, '', 'parking3.jpeg', 'CCTV,Safety Locks,Monthly Passes'),
(32, 7, 'Usthal dumala tal-newasa dist-Ahemdnagar', 414002, '', 'parking4.jpeg', 'CCTV,Security Guards,E-vechile Charging point'),
(33, 8, 'Usthal dumala tal-newasa dist-Ahemdnagar', 414002, '', 'parking5.jpeg', 'CCTV,Security Guards');

-- --------------------------------------------------------

--
-- Table structure for table `parking_booking`
--

CREATE TABLE `parking_booking` (
  `b_id` int(11) NOT NULL,
  `u_id` int(11) NOT NULL,
  `slot_id` int(11) NOT NULL,
  `slot_no` varchar(10) NOT NULL,
  `charge` varchar(30) NOT NULL,
  `address` varchar(40) NOT NULL,
  `O_id` int(10) NOT NULL,
  `Vehicle_No` varchar(30) NOT NULL,
  `b_date` varchar(40) NOT NULL,
  `RC` varchar(100) NOT NULL,
  `license` varchar(100) NOT NULL,
  `Ariving_time` varchar(30) NOT NULL,
  `Departure_time` varchar(30) NOT NULL,
  `Ariving_time_updated` tinyint(1) DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `parking_booking`
--

INSERT INTO `parking_booking` (`b_id`, `u_id`, `slot_id`, `slot_no`, `charge`, `address`, `O_id`, `Vehicle_No`, `b_date`, `RC`, `license`, `Ariving_time`, `Departure_time`, `Ariving_time_updated`) VALUES
(8, 2, 25, '11', '1001', 'Gagangiri parking near shitladevi petrol', 4, 'MH/12/1779', '2024-05-20', '7454-parking_booking.jpeg', '7915-parking_booking.jpeg', '23:40', '23:40', 0),
(9, 2, 17, '111', '150Rs', 'Wagholi,pune', 7, 'MH/12/1733', '2024-05-24', '4432-parking_booking.jpeg', '4614-parking_booking.jpeg', '15:45', '16:00', 0),
(10, 3, 18, '112', '120RS', 'Wagholi,pune', 7, 'MH/12/0284', '2024-05-21', '2425-parking_booking.jpeg', '5758-parking_booking.jpeg', '09:40', '09:42', 0),
(11, 2, 21, '12', '100Rs', 'Akurdi pune', 8, 'MH/12/2000', '2024-05-22', '869-parking_booking.jpeg', '5381-parking_booking.jpeg', '10:42', '10:43', 0),
(12, 3, 19, '113', '1000Rs', 'Wagholi,pune', 7, 'MH/17/0218', '2024-05-03', '7560-parking_booking.jpg', '9373-parking_booking.jpg', '22:45', '22:45', 0),
(14, 3, 25, '11', '1001', 'Gagangiri parking near shitladevi petrol', 4, 'MH/17/0218', '2024-05-18', '672-parking_booking.jpg', '2838-parking_booking.jpg', '14:48', '14:49', 0),
(15, 4, 21, '12', '100Rs', 'Akurdi pune', 8, 'MH/17/02', '2024-05-30', '8647-parking_booking.jpg', '3944-parking_booking.jpg', '07:40', '09:41', 0),
(16, 4, 17, '111', '150Rs', 'Wagholi,pune', 7, '454545', '2025-06-21', '7326-parking_booking.png', '1434-parking_booking.png', '14:36', '15:36', 0),
(17, 4, 17, '111', '150Rs', 'Wagholi,pune', 7, '454545', '2025-06-21', '3669-parking_booking.png', '3113-parking_booking.png', '16:23', '17:23', 0),
(18, 2, 21, '12', '100Rs', 'Akurdi pune', 8, 'mh 14r3r3', '2025-09-13', '6290-parking_booking.png', '8906-parking_booking.png', '17:25', '17:28', 0),
(19, 5, 13, '3', '500Rs', 'usthal dumala Tak-Newasa Dist-Ahemdnagar', 5, 'MH 17 o4 2050', '2025-09-15', '6084-parking_booking.png', '781-parking_booking.png', '04:32', '09:38', 1);

-- --------------------------------------------------------

--
-- Table structure for table `parking_slot`
--

CREATE TABLE `parking_slot` (
  `s_id` int(11) NOT NULL,
  `O_id` int(20) NOT NULL,
  `slot_no` int(10) NOT NULL,
  `address` varchar(40) NOT NULL,
  `status` varchar(20) NOT NULL,
  `charge` varchar(100) NOT NULL,
  `slot_type` varchar(30) NOT NULL,
  `Available_Space` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `parking_slot`
--

INSERT INTO `parking_slot` (`s_id`, `O_id`, `slot_no`, `address`, `status`, `charge`, `slot_type`, `Available_Space`) VALUES
(11, 5, 1, 'usthal dumala Tak-Newasa Dist-Ahemdnagar', 'Available', '100Rs', 'Four Wheeler', '500sqft'),
(12, 5, 2, 'usthal dumala Tak-Newasa Dist-Ahemdnagar', 'Available', '100Rs', 'Four Wheeler', '500sqft'),
(13, 5, 3, 'usthal dumala Tak-Newasa Dist-Ahemdnagar', 'Available', '500Rs', 'Heavy Vehicle', '1000sqft'),
(14, 6, 1, 'Pimple Gurav,pune Maharashtra', 'Available', '120RS', 'Four Wheeler', '300sqft'),
(15, 6, 2, 'Pimple Gurav,pune Maharashtra', 'Available', '120RS', 'Four Wheeler', '300sqft'),
(16, 6, 3, 'Pimple Gurav,pune Maharashtra', 'Available', '1000Rs', 'Heavy Vehicle', '1000sqft'),
(17, 7, 111, 'Wagholi,pune', 'Available', '150Rs', 'Four Wheeler', '500sqft'),
(18, 7, 112, 'Wagholi,pune', 'Available', '120RS', 'Four Wheeler', '600sqft'),
(19, 7, 113, 'Wagholi,pune', 'Available', '1000Rs', 'Heavy Vehicle', '1000sqft'),
(21, 8, 12, 'Akurdi pune', 'Available', '100Rs', 'Four Wheeler', '300sqft'),
(25, 4, 11, 'Gagangiri parking near shitladevi petrol', 'Available', '1001', 'Two Wheeler', '1000sqft'),
(26, 4, 12, 'Gagangiri parking near shitladevi petrol', 'Available', '100Rs', 'Two Wheeler', '500sqft'),
(27, 4, 13, 'Gagangiri parking near shitladevi petrol', 'Available', '120RS', '', '300');

-- --------------------------------------------------------

--
-- Table structure for table `payment`
--

CREATE TABLE `payment` (
  `p_id` int(11) NOT NULL,
  `u_name` varchar(20) NOT NULL,
  `u_id` int(10) NOT NULL,
  `b_id` int(10) NOT NULL,
  `address` varchar(20) NOT NULL,
  `slot_no` int(11) NOT NULL,
  `Ariving_time` int(11) NOT NULL,
  `Departure_time` int(11) NOT NULL,
  `b_date` varchar(30) NOT NULL,
  `charge` varchar(30) NOT NULL,
  `cardname` varchar(30) NOT NULL,
  `cardno` int(11) NOT NULL,
  `expiry_date` varchar(10) NOT NULL,
  `security_code` varchar(10) NOT NULL,
  `ZIPCode` varchar(20) NOT NULL,
  `status` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `payment`
--

INSERT INTO `payment` (`p_id`, `u_name`, `u_id`, `b_id`, `address`, `slot_no`, `Ariving_time`, `Departure_time`, `b_date`, `charge`, `cardname`, `cardno`, `expiry_date`, `security_code`, `ZIPCode`, `status`) VALUES
(21, 'Sanket Mahadev Naik', 2, 8, 'Gagangiri parking ne', 11, 23, 23, '', '1001', 'Sanket Naik', 1234, '10/20', '1234', '123', 'success'),
(22, 'Sanket Mahadev Naik', 2, 9, 'Wagholi,pune', 111, 15, 16, '', '150Rs', 'Sanket Naik', 1234, '12/34', '1234', '123', 'success'),
(23, 'ram', 3, 10, 'Wagholi,pune', 112, 9, 9, '', '120RS', 'ram wagh', 123221, '12/34', '123', '123', 'success'),
(24, 'ram', 3, 12, 'Wagholi,pune', 113, 22, 22, '', '1000Rs', 'raj kamblee', 12345, '55/88', '77', '77', ''),
(26, 'ram', 3, 14, 'Gagangiri parking ne', 11, 14, 14, '', '1001', 'sanket naik', 12334, '11', '123', '121', 'success'),
(27, 'Aniket Khomane', 4, 15, 'Akurdi pune', 12, 7, 9, '', '100Rs', 'Aniket Khomane', 12345, '55/44', '123', '123', 'success'),
(28, 'Aniket Khomane', 4, 16, 'Wagholi,pune', 111, 14, 15, '', '150Rs', 'dh', 53, '02/22', '231', '54335', 'success'),
(29, 'Aniket Khomane', 4, 16, 'Wagholi,pune', 111, 14, 15, '', '150Rs', 'dh', 65, '21/23', '4664', '26', 'success'),
(30, 'Sanket Mahadev Naik', 2, 11, 'Akurdi pune', 12, 10, 10, '', '100Rs', 'sanket', 2434, '4434', '343', '343', ''),
(31, 'dakshata', 5, 19, 'usthal dumala Tak-Ne', 3, 7, 5, '', '500Rs', 'dakshata', 123123, '123123', '1231', '132', 'success');

-- --------------------------------------------------------

--
-- Table structure for table `user_feedback`
--

CREATE TABLE `user_feedback` (
  `f_id` int(11) NOT NULL,
  `u_name` varchar(20) NOT NULL,
  `u_id` varchar(30) NOT NULL,
  `u_email` varchar(30) NOT NULL,
  `u_mobile` varchar(10) NOT NULL,
  `u_address` varchar(50) NOT NULL,
  `serivce_satisfaction` varchar(30) NOT NULL,
  `service_use` varchar(30) NOT NULL,
  `serivce_future_use` varchar(30) NOT NULL,
  `rating` varchar(5) NOT NULL,
  `suggestion` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_feedback`
--

INSERT INTO `user_feedback` (`f_id`, `u_name`, `u_id`, `u_email`, `u_mobile`, `u_address`, `serivce_satisfaction`, `service_use`, `serivce_future_use`, `rating`, `suggestion`) VALUES
(2, 'Sanket Mahadev Naik', '2', 'sanketnaik0212@gmail.com', '2147483647', 'Mahesh nagar barababhali ahmednagar maharashtra 41', 'Very Satisfied', '1-6 months', 'probably', '4', 'no');

-- --------------------------------------------------------

--
-- Table structure for table `user_registration`
--

CREATE TABLE `user_registration` (
  `u_id` int(11) NOT NULL,
  `u_name` varchar(30) NOT NULL,
  `u_email` varchar(30) NOT NULL,
  `u_mobile` int(10) NOT NULL,
  `u_address` varchar(100) NOT NULL,
  `u_password` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `user_registration`
--

INSERT INTO `user_registration` (`u_id`, `u_name`, `u_email`, `u_mobile`, `u_address`, `u_password`) VALUES
(2, 'Sanket Mahadev Naik', 'sanketnaik0212@gmail.com', 2147483647, 'Mahesh nagar barababhali ahmednagar maharashtra 414002', '123'),
(3, 'ram', 'ram@gmail.com', 1234567890, 'newasa', '123'),
(4, 'Aniket Khomane', 'aniket2002@gmail.com', 2147483647, 'Pimpri Pune Maharashtra', '123'),
(5, 'dakshata', 'dd@gmail.com', 2147483647, 'Pune Maharashtra', '123');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admin`
--
ALTER TABLE `admin`
  ADD PRIMARY KEY (`a_id`);

--
-- Indexes for table `owner_registration`
--
ALTER TABLE `owner_registration`
  ADD PRIMARY KEY (`O_id`);

--
-- Indexes for table `parking_area`
--
ALTER TABLE `parking_area`
  ADD PRIMARY KEY (`p_id`);

--
-- Indexes for table `parking_booking`
--
ALTER TABLE `parking_booking`
  ADD PRIMARY KEY (`b_id`);

--
-- Indexes for table `parking_slot`
--
ALTER TABLE `parking_slot`
  ADD PRIMARY KEY (`s_id`);

--
-- Indexes for table `payment`
--
ALTER TABLE `payment`
  ADD PRIMARY KEY (`p_id`);

--
-- Indexes for table `user_feedback`
--
ALTER TABLE `user_feedback`
  ADD PRIMARY KEY (`f_id`);

--
-- Indexes for table `user_registration`
--
ALTER TABLE `user_registration`
  ADD PRIMARY KEY (`u_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admin`
--
ALTER TABLE `admin`
  MODIFY `a_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `owner_registration`
--
ALTER TABLE `owner_registration`
  MODIFY `O_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `parking_area`
--
ALTER TABLE `parking_area`
  MODIFY `p_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=35;

--
-- AUTO_INCREMENT for table `parking_booking`
--
ALTER TABLE `parking_booking`
  MODIFY `b_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `parking_slot`
--
ALTER TABLE `parking_slot`
  MODIFY `s_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=28;

--
-- AUTO_INCREMENT for table `payment`
--
ALTER TABLE `payment`
  MODIFY `p_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=32;

--
-- AUTO_INCREMENT for table `user_feedback`
--
ALTER TABLE `user_feedback`
  MODIFY `f_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `user_registration`
--
ALTER TABLE `user_registration`
  MODIFY `u_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
