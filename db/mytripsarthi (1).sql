-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 22, 2025 at 08:20 AM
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
-- Database: `mytripsarthi`
--

-- --------------------------------------------------------

--
-- Table structure for table `references_master`
--

CREATE TABLE `references_master` (
  `reference_id` int(11) NOT NULL,
  `reference_name` varchar(300) NOT NULL,
  `created_at` datetime NOT NULL,
  `active_flag` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `references_master`
--

INSERT INTO `references_master` (`reference_id`, `reference_name`, `created_at`, `active_flag`) VALUES
(1, 'Social Media', '0000-00-00 00:00:00', 'Active'),
(2, 'Website', '0000-00-00 00:00:00', 'Active'),
(3, 'Customer Reference', '0000-00-00 00:00:00', 'Active'),
(4, 'Telephone', '0000-00-00 00:00:00', 'Active'),
(5, 'Advertise', '0000-00-00 00:00:00', 'Active'),
(6, 'Walkin', '2021-10-29 00:00:00', 'Active'),
(7, 'SMS Campaign', '2022-02-25 11:20:00', 'Active'),
(8, 'Email campaign', '2022-02-25 11:20:00', 'Active'),
(9, 'Sightseeing attraction', '2022-02-25 11:20:00', 'Active'),
(10, 'Offers', '2022-02-25 11:20:00', 'Active'),
(11, 'Flyers', '2022-02-25 11:20:00', 'Active'),
(12, 'Exhibition', '2022-02-25 11:21:00', 'Active');

-- --------------------------------------------------------

--
-- Table structure for table `refund_tour_cancelation`
--

CREATE TABLE `refund_tour_cancelation` (
  `refund_id` int(11) NOT NULL,
  `tourwise_traveler_id` int(11) NOT NULL,
  `financial_year_id` int(11) NOT NULL,
  `traveler_id` varchar(50) NOT NULL,
  `refund_amount` decimal(50,2) NOT NULL,
  `refund_mode` varchar(20) NOT NULL,
  `bank_name` varchar(300) NOT NULL,
  `transaction_id` varchar(300) NOT NULL,
  `bank_id` int(11) NOT NULL,
  `clearance_status` varchar(100) NOT NULL,
  `refund_date` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `refund_tour_estimate`
--

CREATE TABLE `refund_tour_estimate` (
  `estimate_id` int(11) NOT NULL,
  `tourwise_traveler_id` int(11) NOT NULL,
  `cancel_amount` decimal(50,2) NOT NULL,
  `total_refund_amount` decimal(50,2) NOT NULL,
  `created_at` datetime NOT NULL,
  `tax_value` varchar(50) NOT NULL,
  `tax_amount` varchar(50) NOT NULL,
  `cancel_amount_exc` decimal(50,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `refund_traveler_cancalation_entries`
--

CREATE TABLE `refund_traveler_cancalation_entries` (
  `id` int(11) NOT NULL,
  `refund_id` int(11) NOT NULL,
  `traveler_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `refund_traveler_cancelation`
--

CREATE TABLE `refund_traveler_cancelation` (
  `refund_id` int(11) NOT NULL,
  `tourwise_traveler_id` varchar(20) NOT NULL,
  `financial_year_id` int(11) NOT NULL,
  `total_refund` decimal(50,2) NOT NULL,
  `refund_mode` varchar(50) NOT NULL,
  `refund_date` date NOT NULL,
  `transaction_id` varchar(200) NOT NULL,
  `bank_name` varchar(300) NOT NULL,
  `bank_id` int(11) NOT NULL,
  `clearance_status` varchar(100) NOT NULL,
  `created_at` date NOT NULL,
  `unique_timestamp` varchar(400) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `refund_traveler_estimate`
--

CREATE TABLE `refund_traveler_estimate` (
  `estimate_id` int(11) NOT NULL,
  `tourwise_traveler_id` int(11) NOT NULL,
  `cancel_amount` decimal(50,2) NOT NULL,
  `total_refund_amount` decimal(50,2) NOT NULL,
  `created_at` datetime NOT NULL,
  `tax_value` varchar(50) NOT NULL,
  `tax_amount` varchar(50) NOT NULL,
  `cancel_amount_exc` decimal(50,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `refund_travel_extra_amount`
--

CREATE TABLE `refund_travel_extra_amount` (
  `refund_id` int(11) NOT NULL,
  `tourwise_traveler_id` int(11) NOT NULL,
  `refund_amount` decimal(50,2) NOT NULL,
  `refund_mode` varchar(100) NOT NULL,
  `refund_date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `remainder_status`
--

CREATE TABLE `remainder_status` (
  `id` int(11) NOT NULL,
  `remainder_name` varchar(200) NOT NULL,
  `date` date NOT NULL,
  `status` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `roe_master`
--

CREATE TABLE `roe_master` (
  `entry_id` int(11) NOT NULL,
  `currency_id` int(11) NOT NULL,
  `currency_rate` decimal(50,4) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `roe_master`
--

INSERT INTO `roe_master` (`entry_id`, `currency_id`, `currency_rate`) VALUES
(1, 68, 1.0000);

-- --------------------------------------------------------

--
-- Table structure for table `roles`
--

CREATE TABLE `roles` (
  `id` int(11) NOT NULL,
  `role_id` int(11) NOT NULL,
  `branch_admin_id` int(11) NOT NULL,
  `emp_id` int(11) NOT NULL,
  `user_name` text NOT NULL,
  `password` text NOT NULL,
  `active_flag` varchar(100) NOT NULL,
  `fb_access_token` longtext DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `roles`
--

INSERT INTO `roles` (`id`, `role_id`, `branch_admin_id`, `emp_id`, `user_name`, `password`, `active_flag`, `fb_access_token`) VALUES
(1, 1, 1, 1, 'rjuibhSVedmp07ZA', 'rjuibhSVedmp07ZAfBdI4Q==', 'Active', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `role_master`
--

CREATE TABLE `role_master` (
  `role_id` int(11) NOT NULL,
  `role_name` varchar(50) NOT NULL,
  `active_flag` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `role_master`
--

INSERT INTO `role_master` (`role_id`, `role_name`, `active_flag`) VALUES
(1, 'Admin', 'Active'),
(2, 'Sales', 'Active'),
(3, 'Backoffice', 'Active'),
(4, 'B2b', 'Active'),
(5, 'Branch Admin', 'Active'),
(6, 'Hr', 'Active'),
(7, 'Accountant', 'Active');

-- --------------------------------------------------------

--
-- Table structure for table `room_category_master`
--

CREATE TABLE `room_category_master` (
  `entry_id` int(11) NOT NULL,
  `room_category` varchar(120) NOT NULL,
  `active_status` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `room_category_master`
--

INSERT INTO `room_category_master` (`entry_id`, `room_category`, `active_status`) VALUES
(1, 'Deluxe Room', 'Active'),
(2, 'Semi Deluxe Room', 'Active'),
(3, 'Super Deluxe Room', 'Active'),
(4, 'Standard Room', 'Active'),
(5, 'Suite Room', 'Active'),
(6, 'Superior Room', 'Active'),
(7, 'Premium Room', 'Active'),
(8, 'Luxury Room', 'Active'),
(9, 'Super Luxury', 'Active'),
(10, 'Villa', 'Active'),
(11, 'Hall', 'Active'),
(12, 'Economy Room', 'Active'),
(13, 'Royal Suite Room', 'Active'),
(14, 'Executive Suite', 'Active'),
(15, 'Apartment', 'Active'),
(16, 'Connecting Rooms', 'Active'),
(17, 'Space Zone / 64th Floor', 'Active');

-- --------------------------------------------------------

--
-- Table structure for table `sac_master`
--

CREATE TABLE `sac_master` (
  `sac_id` int(11) NOT NULL,
  `service_name` varchar(200) NOT NULL,
  `hsn_sac_code` varchar(200) NOT NULL,
  `created_at` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `sac_master`
--

INSERT INTO `sac_master` (`sac_id`, `service_name`, `hsn_sac_code`, `created_at`) VALUES
(1, 'Flight', '996334', '2018-04-18'),
(2, 'Train', '996335', '2018-04-18'),
(3, 'Package Tour', '998552', '2018-04-18'),
(4, 'Visa', '1345345', '2018-04-18'),
(5, 'Hotel / Accommodation', '998552', '2018-04-18'),
(6, 'Bus', '996422', '2018-04-18'),
(7, 'Car Rental', '996601', '2018-04-18'),
(8, 'Excursion', '123456', '2018-08-01'),
(9, 'Group Tour', '66666677', '2018-08-02'),
(10, 'Other Expense', '1234566', '2019-01-03'),
(11, 'Miscellaneous', '999799', '2019-04-25'),
(12, 'Other Income', '674', '2023-06-14');

-- --------------------------------------------------------

--
-- Table structure for table `sales_projection`
--

CREATE TABLE `sales_projection` (
  `id` int(11) NOT NULL,
  `from_date` date NOT NULL,
  `to_date` date NOT NULL,
  `total_g` decimal(50,2) NOT NULL,
  `total_p` decimal(50,2) NOT NULL,
  `total_b` decimal(50,2) NOT NULL,
  `total_c` decimal(50,2) NOT NULL,
  `total_pp` decimal(50,2) NOT NULL,
  `total_h` decimal(50,2) NOT NULL,
  `total_v` decimal(50,2) NOT NULL,
  `total_t` decimal(50,2) NOT NULL,
  `total_f` decimal(50,2) NOT NULL,
  `total` decimal(50,2) NOT NULL,
  `bud_strong_g` decimal(50,2) NOT NULL,
  `bud_cold_g` decimal(50,2) NOT NULL,
  `bud_hot_g` decimal(50,2) NOT NULL,
  `bud_strong_p` decimal(50,2) NOT NULL,
  `bud_hot_p` decimal(50,2) NOT NULL,
  `bud_cold_p` decimal(50,2) NOT NULL,
  `bud_strong_pp` decimal(50,2) NOT NULL,
  `bud_cold_pp` decimal(50,2) NOT NULL,
  `bud_hot_pp` decimal(50,2) NOT NULL,
  `bud_strong_v` decimal(50,2) NOT NULL,
  `bud_hot_v` decimal(50,2) NOT NULL,
  `bud_cold_v` decimal(50,2) NOT NULL,
  `bud_hot_t` decimal(50,2) NOT NULL,
  `bud_strong_t` decimal(50,2) NOT NULL,
  `bud_cold_t` decimal(50,2) NOT NULL,
  `bud_strong_f` decimal(50,2) NOT NULL,
  `bud_hot_f` decimal(50,2) NOT NULL,
  `bud_cold_f` decimal(50,2) NOT NULL,
  `bud_strong_h` decimal(50,2) NOT NULL,
  `bud_hot_h` decimal(50,2) NOT NULL,
  `bud_cold_h` decimal(50,2) NOT NULL,
  `bud_strong_c` decimal(50,2) NOT NULL,
  `bud_hot_c` decimal(50,2) NOT NULL,
  `bud_cold_c` decimal(50,2) NOT NULL,
  `bud_strong_b` decimal(50,2) NOT NULL,
  `bud_hot_b` decimal(50,2) NOT NULL,
  `bud_cold_b` decimal(50,2) NOT NULL,
  `pro_s_g` decimal(50,2) NOT NULL,
  `pro_h_g` decimal(50,2) NOT NULL,
  `pro_c_g` decimal(50,2) NOT NULL,
  `pro_s_p` decimal(50,2) NOT NULL,
  `pro_h_p` decimal(50,2) NOT NULL,
  `pro_c_p` decimal(50,2) NOT NULL,
  `pro_s_v` decimal(50,2) NOT NULL,
  `pro_c_v` decimal(50,2) NOT NULL,
  `pro_h_v` decimal(50,2) NOT NULL,
  `pro_s_pp` decimal(50,2) NOT NULL,
  `pro_c_pp` decimal(50,2) NOT NULL,
  `pro_h_pp` decimal(50,2) NOT NULL,
  `pro_s_f` decimal(50,2) NOT NULL,
  `pro_c_f` decimal(50,2) NOT NULL,
  `pro_h_f` decimal(50,2) NOT NULL,
  `pro_s_t` decimal(50,2) NOT NULL,
  `pro_c_t` decimal(50,2) NOT NULL,
  `pro_h_t` decimal(50,2) NOT NULL,
  `pro_s_c` decimal(50,2) NOT NULL,
  `pro_c_c` decimal(50,2) NOT NULL,
  `pro_h_c` decimal(50,2) NOT NULL,
  `pro_s_h` decimal(50,2) NOT NULL,
  `pro_c_h` decimal(50,2) NOT NULL,
  `pro_h_h` decimal(50,2) NOT NULL,
  `pro_s_b` decimal(50,2) NOT NULL,
  `pro_c_b` decimal(50,2) NOT NULL,
  `pro_h_b` decimal(50,2) NOT NULL,
  `total_ms` decimal(50,2) NOT NULL,
  `bud_strong_ms` decimal(50,2) NOT NULL,
  `bud_cold_ms` decimal(50,2) NOT NULL,
  `bud_hot_ms` decimal(50,2) NOT NULL,
  `pro_s_ms` decimal(50,2) NOT NULL,
  `pro_h_ms` decimal(50,2) NOT NULL,
  `pro_c_ms` decimal(50,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `service_duration_master`
--

CREATE TABLE `service_duration_master` (
  `entry_id` int(11) NOT NULL,
  `duration` varchar(30) NOT NULL,
  `status` varchar(9) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `service_duration_master`
--

INSERT INTO `service_duration_master` (`entry_id`, `duration`, `status`) VALUES
(1, '1 Day', 'Active'),
(2, '2 Days', 'Active'),
(3, '3 Days', 'Active'),
(4, '4 Days', 'Active'),
(5, '5 Days', 'Active'),
(6, '6 Days', 'Active'),
(7, '7 Days', 'Active'),
(8, '8 Days', 'Active'),
(9, '9 Days', 'Active'),
(10, '10 Days', 'Active'),
(11, '11 Days', 'Active'),
(12, '12 Days', 'Active'),
(13, '13 Days', 'Active'),
(14, '14 Days', 'Active'),
(15, '15 Days', 'Active'),
(16, 'Half Day', 'Active'),
(17, 'Sightseeing Transfer', 'Active'),
(18, 'Airport Transfer', 'Active'),
(19, 'Hotel Transfer', 'Active'),
(20, 'Ferry Transfer', 'Active');

-- --------------------------------------------------------

--
-- Table structure for table `site_seeing_vendor`
--

CREATE TABLE `site_seeing_vendor` (
  `vendor_id` int(11) NOT NULL,
  `city_id` int(11) NOT NULL,
  `vendor_name` varchar(300) NOT NULL,
  `mobile_no` text NOT NULL,
  `landline_no` varchar(200) NOT NULL,
  `email_id` text NOT NULL,
  `alternative_email_1` text NOT NULL,
  `alternative_email_2` text NOT NULL,
  `concern_person_name` varchar(300) NOT NULL,
  `immergency_contact_no` varchar(200) NOT NULL,
  `opening_balance` decimal(50,2) NOT NULL,
  `address` text NOT NULL,
  `website` varchar(200) NOT NULL,
  `active_flag` varchar(100) NOT NULL,
  `bank_name` varchar(200) NOT NULL,
  `account_name` varchar(200) NOT NULL,
  `account_no` varchar(200) NOT NULL,
  `branch` varchar(200) NOT NULL,
  `ifsc_code` varchar(200) NOT NULL,
  `service_tax_no` varchar(200) NOT NULL,
  `created_at` datetime NOT NULL,
  `state_id` int(11) NOT NULL,
  `side` varchar(6) NOT NULL,
  `pan_no` varchar(200) NOT NULL,
  `as_of_date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sms_email_id`
--

CREATE TABLE `sms_email_id` (
  `email_id_id` int(11) NOT NULL,
  `email_id` varchar(150) NOT NULL,
  `branch_admin_id` int(11) NOT NULL,
  `created_at` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sms_group_entries`
--

CREATE TABLE `sms_group_entries` (
  `id` int(11) NOT NULL,
  `sms_group_id` int(11) NOT NULL,
  `mobile_no_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sms_group_master`
--

CREATE TABLE `sms_group_master` (
  `sms_group_id` int(11) NOT NULL,
  `branch_admin_id` int(11) NOT NULL,
  `sms_group_name` varchar(200) NOT NULL,
  `created_at` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sms_message_master`
--

CREATE TABLE `sms_message_master` (
  `sms_message_id` int(11) NOT NULL,
  `branch_admin_id` int(11) NOT NULL,
  `message` text NOT NULL,
  `created_at` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sms_mobile_no`
--

CREATE TABLE `sms_mobile_no` (
  `mobile_no_id` int(11) NOT NULL,
  `branch_admin_id` int(11) NOT NULL,
  `mobile_no` varchar(200) NOT NULL,
  `created_at` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `sms_sending_log`
--

CREATE TABLE `sms_sending_log` (
  `log_id` int(11) NOT NULL,
  `sms_message_id` int(11) NOT NULL,
  `sms_group_id` int(11) NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `state_and_cities`
--

CREATE TABLE `state_and_cities` (
  `id` int(11) NOT NULL,
  `city_name` varchar(23) DEFAULT NULL,
  `city_state` varchar(27) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `state_and_cities`
--

INSERT INTO `state_and_cities` (`id`, `city_name`, `city_state`) VALUES
(1, 'North and Middle Andama', 'Andaman and Nicobar'),
(2, 'South Andaman', 'Andaman and Nicobar'),
(3, 'Nicobar', 'Andaman and Nicobar'),
(4, 'Adilabad', 'Andhra Pradesh'),
(5, 'Anantapur', 'Andhra Pradesh'),
(6, 'Chittoor', 'Andhra Pradesh'),
(7, 'East Godavari', 'Andhra Pradesh'),
(8, 'Guntur', 'Andhra Pradesh'),
(9, 'Hyderabad', 'Andhra Pradesh'),
(10, 'Kadapa', 'Andhra Pradesh'),
(11, 'Karimnagar', 'Andhra Pradesh'),
(12, 'Khammam', 'Andhra Pradesh'),
(13, 'Krishna', 'Andhra Pradesh'),
(14, 'Kurnool', 'Andhra Pradesh'),
(15, 'Mahbubnagar', 'Andhra Pradesh'),
(16, 'Medak', 'Andhra Pradesh'),
(17, 'Nalgonda', 'Andhra Pradesh'),
(18, 'Nellore', 'Andhra Pradesh'),
(19, 'Nizamabad', 'Andhra Pradesh'),
(20, 'Prakasam', 'Andhra Pradesh'),
(21, 'Rangareddi', 'Andhra Pradesh'),
(22, 'Srikakulam', 'Andhra Pradesh'),
(23, 'Vishakhapatnam', 'Andhra Pradesh'),
(24, 'Vizianagaram', 'Andhra Pradesh'),
(25, 'Warangal', 'Andhra Pradesh'),
(26, 'West Godavari', 'Andhra Pradesh'),
(27, 'Anjaw', 'Arunachal Pradesh'),
(28, 'Changlang', 'Arunachal Pradesh'),
(29, 'East Kameng', 'Arunachal Pradesh'),
(30, 'Lohit', 'Arunachal Pradesh'),
(31, 'Lower Subansiri', 'Arunachal Pradesh'),
(32, 'Papum Pare', 'Arunachal Pradesh'),
(33, 'Tirap', 'Arunachal Pradesh'),
(34, 'Dibang Valley', 'Arunachal Pradesh'),
(35, 'Upper Subansiri', 'Arunachal Pradesh'),
(36, 'West Kameng', 'Arunachal Pradesh'),
(37, 'Barpeta', 'Assam'),
(38, 'Bongaigaon', 'Assam'),
(39, 'Cachar', 'Assam'),
(40, 'Darrang', 'Assam'),
(41, 'Dhemaji', 'Assam'),
(42, 'Dhubri', 'Assam'),
(43, 'Dibrugarh', 'Assam'),
(44, 'Goalpara', 'Assam'),
(45, 'Golaghat', 'Assam'),
(46, 'Hailakandi', 'Assam'),
(47, 'Jorhat', 'Assam'),
(48, 'Karbi Anglong', 'Assam'),
(49, 'Karimganj', 'Assam'),
(50, 'Kokrajhar', 'Assam'),
(51, 'Lakhimpur', 'Assam'),
(52, 'Marigaon', 'Assam'),
(53, 'Nagaon', 'Assam'),
(54, 'Nalbari', 'Assam'),
(55, 'North Cachar Hills', 'Assam'),
(56, 'Sibsagar', 'Assam'),
(57, 'Sonitpur', 'Assam'),
(58, 'Tinsukia', 'Assam'),
(59, NULL, 'Bihar'),
(60, 'Araria', 'Bihar'),
(61, 'Aurangabad', 'Bihar'),
(62, 'Banka', 'Bihar'),
(63, 'Begusarai', 'Bihar'),
(64, 'Bhagalpur', 'Bihar'),
(65, 'Bhojpur', 'Bihar'),
(66, 'Buxar', 'Bihar'),
(67, 'Darbhanga', 'Bihar'),
(68, 'Purba Champaran', 'Bihar'),
(69, 'Gaya', 'Bihar'),
(70, 'Gopalganj', 'Bihar'),
(71, 'Jamui', 'Bihar'),
(72, 'Jehanabad', 'Bihar'),
(73, 'Khagaria', 'Bihar'),
(74, 'Kishanganj', 'Bihar'),
(75, 'Kaimur', 'Bihar'),
(76, 'Katihar', 'Bihar'),
(77, 'Lakhisarai', 'Bihar'),
(78, 'Madhubani', 'Bihar'),
(79, 'Munger', 'Bihar'),
(80, 'Madhepura', 'Bihar'),
(81, 'Muzaffarpur', 'Bihar'),
(82, 'Nalanda', 'Bihar'),
(83, 'Nawada', 'Bihar'),
(84, 'Patna', 'Bihar'),
(85, 'Purnia', 'Bihar'),
(86, 'Rohtas', 'Bihar'),
(87, 'Saharsa', 'Bihar'),
(88, 'Samastipur', 'Bihar'),
(89, 'Sheohar', 'Bihar'),
(90, 'Sheikhpura', 'Bihar'),
(91, 'Saran', 'Bihar'),
(92, 'Sitamarhi', 'Bihar'),
(93, 'Supaul', 'Bihar'),
(94, 'Siwan', 'Bihar'),
(95, 'Vaishali', 'Bihar'),
(96, 'Pashchim Champaran', 'Bihar'),
(97, 'Bastar', 'Chhattisgarh'),
(98, 'Bilaspur', 'Chhattisgarh'),
(99, 'Dantewada', 'Chhattisgarh'),
(100, 'Dhamtari', 'Chhattisgarh'),
(101, 'Durg', 'Chhattisgarh'),
(102, 'Jashpur', 'Chhattisgarh'),
(103, 'Janjgir-Champa', 'Chhattisgarh'),
(104, 'Korba', 'Chhattisgarh'),
(105, 'Koriya', 'Chhattisgarh'),
(106, 'Kanker', 'Chhattisgarh'),
(107, 'Kawardha', 'Chhattisgarh'),
(108, 'Mahasamund', 'Chhattisgarh'),
(109, 'Raigarh', 'Chhattisgarh'),
(110, 'Rajnandgaon', 'Chhattisgarh'),
(111, 'Raipur', 'Chhattisgarh'),
(112, 'Surguja', 'Chhattisgarh'),
(113, 'Diu', 'Daman and Diu'),
(114, 'Daman', 'Daman and Diu'),
(115, 'Central Delhi', 'Delhi'),
(116, 'East Delhi', 'Delhi'),
(117, 'New Delhi', 'Delhi'),
(118, 'North Delhi', 'Delhi'),
(119, 'North East Delhi', 'Delhi'),
(120, 'North West Delhi', 'Delhi'),
(121, 'South Delhi', 'Delhi'),
(122, 'South West Delhi', 'Delhi'),
(123, 'West Delhi', 'Delhi'),
(124, 'North Goa', 'Goa'),
(125, 'South Goa', 'Goa'),
(126, 'Ahmedabad', 'Gujarat'),
(127, 'Amreli District', 'Gujarat'),
(128, 'Anand', 'Gujarat'),
(129, 'Banaskantha', 'Gujarat'),
(130, 'Bharuch', 'Gujarat'),
(131, 'Bhavnagar', 'Gujarat'),
(132, 'Dahod', 'Gujarat'),
(133, 'The Dangs', 'Gujarat'),
(134, 'Gandhinagar', 'Gujarat'),
(135, 'Jamnagar', 'Gujarat'),
(136, 'Junagadh', 'Gujarat'),
(137, 'Kutch', 'Gujarat'),
(138, 'Kheda', 'Gujarat'),
(139, 'Mehsana', 'Gujarat'),
(140, 'Narmada', 'Gujarat'),
(141, 'Navsari', 'Gujarat'),
(142, 'Patan', 'Gujarat'),
(143, 'Panchmahal', 'Gujarat'),
(144, 'Porbandar', 'Gujarat'),
(145, 'Rajkot', 'Gujarat'),
(146, 'Sabarkantha', 'Gujarat'),
(147, 'Surendranagar', 'Gujarat'),
(148, 'Surat', 'Gujarat'),
(149, 'Vadodara', 'Gujarat'),
(150, 'Valsad', 'Gujarat'),
(151, NULL, 'Haryana'),
(152, 'Ambala', 'Haryana'),
(153, 'Bhiwani', 'Haryana'),
(154, 'Faridabad', 'Haryana'),
(155, 'Fatehabad', 'Haryana'),
(156, 'Gurgaon', 'Haryana'),
(157, 'Hissar', 'Haryana'),
(158, 'Jhajjar', 'Haryana'),
(159, 'Jind', 'Haryana'),
(160, 'Karnal', 'Haryana'),
(161, 'Kaithal', 'Haryana'),
(162, 'Kurukshetra', 'Haryana'),
(163, 'Mahendragarh', 'Haryana'),
(164, 'Mewat', 'Haryana'),
(165, 'Panchkula', 'Haryana'),
(166, 'Panipat', 'Haryana'),
(167, 'Rewari', 'Haryana'),
(168, 'Rohtak', 'Haryana'),
(169, 'Sirsa', 'Haryana'),
(170, 'Sonepat', 'Haryana'),
(171, 'Yamuna Nagar', 'Haryana'),
(172, 'Palwal', 'Haryana'),
(173, 'Bilaspur', 'Himachal Pradesh'),
(174, 'Chamba', 'Himachal Pradesh'),
(175, 'Hamirpur', 'Himachal Pradesh'),
(176, 'Kangra', 'Himachal Pradesh'),
(177, 'Kinnaur', 'Himachal Pradesh'),
(178, 'Kulu', 'Himachal Pradesh'),
(179, 'Lahaul and Spiti', 'Himachal Pradesh'),
(180, 'Mandi', 'Himachal Pradesh'),
(181, 'Shimla', 'Himachal Pradesh'),
(182, 'Sirmaur', 'Himachal Pradesh'),
(183, 'Solan', 'Himachal Pradesh'),
(184, 'Una', 'Himachal Pradesh'),
(185, 'Anantnag', 'Jammu and Kashmir'),
(186, 'Badgam', 'Jammu and Kashmir'),
(187, 'Bandipore', 'Jammu and Kashmir'),
(188, 'Baramula', 'Jammu and Kashmir'),
(189, 'Doda', 'Jammu and Kashmir'),
(190, 'Jammu', 'Jammu and Kashmir'),
(191, 'Kargil', 'Jammu and Kashmir'),
(192, 'Kathua', 'Jammu and Kashmir'),
(193, 'Kupwara', 'Jammu and Kashmir'),
(194, 'Leh', 'Jammu and Kashmir'),
(195, 'Poonch', 'Jammu and Kashmir'),
(196, 'Pulwama', 'Jammu and Kashmir'),
(197, 'Rajauri', 'Jammu and Kashmir'),
(198, 'Srinagar', 'Jammu and Kashmir'),
(199, 'Samba', 'Jammu and Kashmir'),
(200, 'Udhampur', 'Jammu and Kashmir'),
(201, 'Bokaro', 'Jharkhand'),
(202, 'Chatra', 'Jharkhand'),
(203, 'Deoghar', 'Jharkhand'),
(204, 'Dhanbad', 'Jharkhand'),
(205, 'Dumka', 'Jharkhand'),
(206, 'Purba Singhbhum', 'Jharkhand'),
(207, 'Garhwa', 'Jharkhand'),
(208, 'Giridih', 'Jharkhand'),
(209, 'Godda', 'Jharkhand'),
(210, 'Gumla', 'Jharkhand'),
(211, 'Hazaribagh', 'Jharkhand'),
(212, 'Koderma', 'Jharkhand'),
(213, 'Lohardaga', 'Jharkhand'),
(214, 'Pakur', 'Jharkhand'),
(215, 'Palamu', 'Jharkhand'),
(216, 'Ranchi', 'Jharkhand'),
(217, 'Sahibganj', 'Jharkhand'),
(218, 'Seraikela and Kharsawan', 'Jharkhand'),
(219, 'Pashchim Singhbhum', 'Jharkhand'),
(220, 'Ramgarh', 'Jharkhand'),
(221, 'Bidar', 'Karnataka'),
(222, 'Belgaum', 'Karnataka'),
(223, 'Bijapur', 'Karnataka'),
(224, 'Bagalkot', 'Karnataka'),
(225, 'Bellary', 'Karnataka'),
(226, 'Bangalore Rural Distric', 'Karnataka'),
(227, 'Bangalore Urban Distric', 'Karnataka'),
(228, 'Chamarajnagar', 'Karnataka'),
(229, 'Chikmagalur', 'Karnataka'),
(230, 'Chitradurga', 'Karnataka'),
(231, 'Davanagere', 'Karnataka'),
(232, 'Dharwad', 'Karnataka'),
(233, 'Dakshina Kannada', 'Karnataka'),
(234, 'Gadag', 'Karnataka'),
(235, 'Gulbarga', 'Karnataka'),
(236, 'Hassan', 'Karnataka'),
(237, 'Haveri District', 'Karnataka'),
(238, 'Kodagu', 'Karnataka'),
(239, 'Kolar', 'Karnataka'),
(240, 'Koppal', 'Karnataka'),
(241, 'Mandya', 'Karnataka'),
(242, 'Mysore', 'Karnataka'),
(243, 'Raichur', 'Karnataka'),
(244, 'Shimoga', 'Karnataka'),
(245, 'Tumkur', 'Karnataka'),
(246, 'Udupi', 'Karnataka'),
(247, 'Uttara Kannada', 'Karnataka'),
(248, 'Ramanagara', 'Karnataka'),
(249, 'Chikballapur', 'Karnataka'),
(250, 'Yadagiri', 'Karnataka'),
(251, 'Alappuzha', 'Kerala'),
(252, 'Ernakulam', 'Kerala'),
(253, 'Idukki', 'Kerala'),
(254, 'Kollam', 'Kerala'),
(255, 'Kannur', 'Kerala'),
(256, 'Kasaragod', 'Kerala'),
(257, 'Kottayam', 'Kerala'),
(258, 'Kozhikode', 'Kerala'),
(259, 'Malappuram', 'Kerala'),
(260, 'Palakkad', 'Kerala'),
(261, 'Pathanamthitta', 'Kerala'),
(262, 'Thrissur', 'Kerala'),
(263, 'Thiruvananthapuram', 'Kerala'),
(264, 'Wayanad', 'Kerala'),
(265, 'Alirajpur', 'Madhya Pradesh'),
(266, 'Anuppur', 'Madhya Pradesh'),
(267, 'Ashok Nagar', 'Madhya Pradesh'),
(268, 'Balaghat', 'Madhya Pradesh'),
(269, 'Barwani', 'Madhya Pradesh'),
(270, 'Betul', 'Madhya Pradesh'),
(271, 'Bhind', 'Madhya Pradesh'),
(272, 'Bhopal', 'Madhya Pradesh'),
(273, 'Burhanpur', 'Madhya Pradesh'),
(274, 'Chhatarpur', 'Madhya Pradesh'),
(275, 'Chhindwara', 'Madhya Pradesh'),
(276, 'Damoh', 'Madhya Pradesh'),
(277, 'Datia', 'Madhya Pradesh'),
(278, 'Dewas', 'Madhya Pradesh'),
(279, 'Dhar', 'Madhya Pradesh'),
(280, 'Dindori', 'Madhya Pradesh'),
(281, 'Guna', 'Madhya Pradesh'),
(282, 'Gwalior', 'Madhya Pradesh'),
(283, 'Harda', 'Madhya Pradesh'),
(284, 'Hoshangabad', 'Madhya Pradesh'),
(285, 'Indore', 'Madhya Pradesh'),
(286, 'Jabalpur', 'Madhya Pradesh'),
(287, 'Jhabua', 'Madhya Pradesh'),
(288, 'Katni', 'Madhya Pradesh'),
(289, 'Khandwa', 'Madhya Pradesh'),
(290, 'Khargone', 'Madhya Pradesh'),
(291, 'Mandla', 'Madhya Pradesh'),
(292, 'Mandsaur', 'Madhya Pradesh'),
(293, 'Morena', 'Madhya Pradesh'),
(294, 'Narsinghpur', 'Madhya Pradesh'),
(295, 'Neemuch', 'Madhya Pradesh'),
(296, 'Panna', 'Madhya Pradesh'),
(297, 'Rewa', 'Madhya Pradesh'),
(298, 'Rajgarh', 'Madhya Pradesh'),
(299, 'Ratlam', 'Madhya Pradesh'),
(300, 'Raisen', 'Madhya Pradesh'),
(301, 'Sagar', 'Madhya Pradesh'),
(302, 'Satna', 'Madhya Pradesh'),
(303, 'Sehore', 'Madhya Pradesh'),
(304, 'Seoni', 'Madhya Pradesh'),
(305, 'Shahdol', 'Madhya Pradesh'),
(306, 'Shajapur', 'Madhya Pradesh'),
(307, 'Sheopur', 'Madhya Pradesh'),
(308, 'Shivpuri', 'Madhya Pradesh'),
(309, 'Sidhi', 'Madhya Pradesh'),
(310, 'Singrauli', 'Madhya Pradesh'),
(311, 'Tikamgarh', 'Madhya Pradesh'),
(312, 'Ujjain', 'Madhya Pradesh'),
(313, 'Umaria', 'Madhya Pradesh'),
(314, 'Vidisha', 'Madhya Pradesh'),
(315, 'Ahmednagar', 'Maharashtra'),
(316, 'Akola', 'Maharashtra'),
(317, 'Amrawati', 'Maharashtra'),
(318, 'Aurangabad', 'Maharashtra'),
(319, 'Bhandara', 'Maharashtra'),
(320, 'Beed', 'Maharashtra'),
(321, 'Buldhana', 'Maharashtra'),
(322, 'Chandrapur', 'Maharashtra'),
(323, 'Dhule', 'Maharashtra'),
(324, 'Gadchiroli', 'Maharashtra'),
(325, 'Gondiya', 'Maharashtra'),
(326, 'Hingoli', 'Maharashtra'),
(327, 'Jalgaon', 'Maharashtra'),
(328, 'Jalna', 'Maharashtra'),
(329, 'Kolhapur', 'Maharashtra'),
(330, 'Latur', 'Maharashtra'),
(331, 'Mumbai City', 'Maharashtra'),
(332, 'Mumbai suburban', 'Maharashtra'),
(333, 'Nandurbar', 'Maharashtra'),
(334, 'Nanded', 'Maharashtra'),
(335, 'Nagpur', 'Maharashtra'),
(336, 'Nashik', 'Maharashtra'),
(337, 'Osmanabad', 'Maharashtra'),
(338, 'Parbhani', 'Maharashtra'),
(339, 'Pune', 'Maharashtra'),
(340, 'Raigad', 'Maharashtra'),
(341, 'Ratnagiri', 'Maharashtra'),
(342, 'Sindhudurg', 'Maharashtra'),
(343, 'Sangli', 'Maharashtra'),
(344, 'Solapur', 'Maharashtra'),
(345, 'Satara', 'Maharashtra'),
(346, 'Thane', 'Maharashtra'),
(347, 'Wardha', 'Maharashtra'),
(348, 'Washim', 'Maharashtra'),
(349, 'Yavatmal', 'Maharashtra'),
(350, 'Bishnupur', 'Manipur'),
(351, 'Churachandpur', 'Manipur'),
(352, 'Chandel', 'Manipur'),
(353, 'Imphal East', 'Manipur'),
(354, 'Senapati', 'Manipur'),
(355, 'Tamenglong', 'Manipur'),
(356, 'Thoubal', 'Manipur'),
(357, 'Ukhrul', 'Manipur'),
(358, 'Imphal West', 'Manipur'),
(359, 'East Garo Hills', 'Meghalaya'),
(360, 'East Khasi Hills', 'Meghalaya'),
(361, 'Jaintia Hills', 'Meghalaya'),
(362, 'Ri-Bhoi', 'Meghalaya'),
(363, 'South Garo Hills', 'Meghalaya'),
(364, 'West Garo Hills', 'Meghalaya'),
(365, 'West Khasi Hills', 'Meghalaya'),
(366, 'Aizawl', 'Mizoram'),
(367, 'Champhai', 'Mizoram'),
(368, 'Kolasib', 'Mizoram'),
(369, 'Lawngtlai', 'Mizoram'),
(370, 'Lunglei', 'Mizoram'),
(371, 'Mamit', 'Mizoram'),
(372, 'Saiha', 'Mizoram'),
(373, 'Serchhip', 'Mizoram'),
(374, 'Dimapur', 'Nagaland'),
(375, 'Kohima', 'Nagaland'),
(376, 'Mokokchung', 'Nagaland'),
(377, 'Mon', 'Nagaland'),
(378, 'Phek', 'Nagaland'),
(379, 'Tuensang', 'Nagaland'),
(380, 'Wokha', 'Nagaland'),
(381, 'Zunheboto', 'Nagaland'),
(382, 'Angul', 'Orissa'),
(383, 'Boudh', 'Orissa'),
(384, 'Bhadrak', 'Orissa'),
(385, 'Bolangir', 'Orissa'),
(386, 'Bargarh', 'Orissa'),
(387, 'Baleswar', 'Orissa'),
(388, 'Cuttack', 'Orissa'),
(389, 'Debagarh', 'Orissa'),
(390, 'Dhenkanal', 'Orissa'),
(391, 'Ganjam', 'Orissa'),
(392, 'Gajapati', 'Orissa'),
(393, 'Jharsuguda', 'Orissa'),
(394, 'Jajapur', 'Orissa'),
(395, 'Jagatsinghpur', 'Orissa'),
(396, 'Khordha', 'Orissa'),
(397, 'Kendujhar', 'Orissa'),
(398, 'Kalahandi', 'Orissa'),
(399, 'Kandhamal', 'Orissa'),
(400, 'Koraput', 'Orissa'),
(401, 'Kendrapara', 'Orissa'),
(402, 'Malkangiri', 'Orissa'),
(403, 'Mayurbhanj', 'Orissa'),
(404, 'Nabarangpur', 'Orissa'),
(405, 'Nuapada', 'Orissa'),
(406, 'Nayagarh', 'Orissa'),
(407, 'Puri', 'Orissa'),
(408, 'Rayagada', 'Orissa'),
(409, 'Sambalpur', 'Orissa'),
(410, 'Subarnapur', 'Orissa'),
(411, 'Sundargarh', 'Orissa'),
(412, 'Karaikal', 'Puducherry'),
(413, 'Mahe', 'Puducherry'),
(414, 'Puducherry', 'Puducherry'),
(415, 'Yanam', 'Puducherry'),
(416, 'Amritsar', 'Punjab'),
(417, 'Bathinda', 'Punjab'),
(418, 'Firozpur', 'Punjab'),
(419, 'Faridkot', 'Punjab'),
(420, 'Fatehgarh Sahib', 'Punjab'),
(421, 'Gurdaspur', 'Punjab'),
(422, 'Hoshiarpur', 'Punjab'),
(423, 'Jalandhar', 'Punjab'),
(424, 'Kapurthala', 'Punjab'),
(425, 'Ludhiana', 'Punjab'),
(426, 'Mansa', 'Punjab'),
(427, 'Moga', 'Punjab'),
(428, 'Mukatsar', 'Punjab'),
(429, 'Nawan Shehar', 'Punjab'),
(430, 'Patiala', 'Punjab'),
(431, 'Rupnagar', 'Punjab'),
(432, 'Sangrur', 'Punjab'),
(433, 'Ajmer', 'Rajasthan'),
(434, 'Alwar', 'Rajasthan'),
(435, 'Bikaner', 'Rajasthan'),
(436, 'Barmer', 'Rajasthan'),
(437, 'Banswara', 'Rajasthan'),
(438, 'Bharatpur', 'Rajasthan'),
(439, 'Baran', 'Rajasthan'),
(440, 'Bundi', 'Rajasthan'),
(441, 'Bhilwara', 'Rajasthan'),
(442, 'Churu', 'Rajasthan'),
(443, 'Chittorgarh', 'Rajasthan'),
(444, 'Dausa', 'Rajasthan'),
(445, 'Dholpur', 'Rajasthan'),
(446, 'Dungapur', 'Rajasthan'),
(447, 'Ganganagar', 'Rajasthan'),
(448, 'Hanumangarh', 'Rajasthan'),
(449, 'Juhnjhunun', 'Rajasthan'),
(450, 'Jalore', 'Rajasthan'),
(451, 'Jodhpur', 'Rajasthan'),
(452, 'Jaipur', 'Rajasthan'),
(453, 'Jaisalmer', 'Rajasthan'),
(454, 'Jhalawar', 'Rajasthan'),
(455, 'Karauli', 'Rajasthan'),
(456, 'Kota', 'Rajasthan'),
(457, 'Nagaur', 'Rajasthan'),
(458, 'Pali', 'Rajasthan'),
(459, 'Pratapgarh', 'Rajasthan'),
(460, 'Rajsamand', 'Rajasthan'),
(461, 'Sikar', 'Rajasthan'),
(462, 'Sawai Madhopur', 'Rajasthan'),
(463, 'Sirohi', 'Rajasthan'),
(464, 'Tonk', 'Rajasthan'),
(465, 'Udaipur', 'Rajasthan'),
(466, 'East Sikkim', 'Sikkim'),
(467, 'North Sikkim', 'Sikkim'),
(468, 'South Sikkim', 'Sikkim'),
(469, 'West Sikkim', 'Sikkim'),
(470, 'Ariyalur', 'Tamil Nadu'),
(471, 'Chennai', 'Tamil Nadu'),
(472, 'Coimbatore', 'Tamil Nadu'),
(473, 'Cuddalore', 'Tamil Nadu'),
(474, 'Dharmapuri', 'Tamil Nadu'),
(475, 'Dindigul', 'Tamil Nadu'),
(476, 'Erode', 'Tamil Nadu'),
(477, 'Kanchipuram', 'Tamil Nadu'),
(478, 'Kanyakumari', 'Tamil Nadu'),
(479, 'Karur', 'Tamil Nadu'),
(480, 'Madurai', 'Tamil Nadu'),
(481, 'Nagapattinam', 'Tamil Nadu'),
(482, 'The Nilgiris', 'Tamil Nadu'),
(483, 'Namakkal', 'Tamil Nadu'),
(484, 'Perambalur', 'Tamil Nadu'),
(485, 'Pudukkottai', 'Tamil Nadu'),
(486, 'Ramanathapuram', 'Tamil Nadu'),
(487, 'Salem', 'Tamil Nadu'),
(488, 'Sivagangai', 'Tamil Nadu'),
(489, 'Tiruppur', 'Tamil Nadu'),
(490, 'Tiruchirappalli', 'Tamil Nadu'),
(491, 'Theni', 'Tamil Nadu'),
(492, 'Tirunelveli', 'Tamil Nadu'),
(493, 'Thanjavur', 'Tamil Nadu'),
(494, 'Thoothukudi', 'Tamil Nadu'),
(495, 'Thiruvallur', 'Tamil Nadu'),
(496, 'Thiruvarur', 'Tamil Nadu'),
(497, 'Tiruvannamalai', 'Tamil Nadu'),
(498, 'Vellore', 'Tamil Nadu'),
(499, 'Villupuram', 'Tamil Nadu'),
(500, 'Dhalai', 'Tripura'),
(501, 'North Tripura', 'Tripura'),
(502, 'South Tripura', 'Tripura'),
(503, 'West Tripura', 'Tripura'),
(504, 'Almora', 'Uttarakhand'),
(505, 'Bageshwar', 'Uttarakhand'),
(506, 'Chamoli', 'Uttarakhand'),
(507, 'Champawat', 'Uttarakhand'),
(508, 'Dehradun', 'Uttarakhand'),
(509, 'Haridwar', 'Uttarakhand'),
(510, 'Nainital', 'Uttarakhand'),
(511, 'Pauri Garhwal', 'Uttarakhand'),
(512, 'Pithoragharh', 'Uttarakhand'),
(513, 'Rudraprayag', 'Uttarakhand'),
(514, 'Tehri Garhwal', 'Uttarakhand'),
(515, 'Udham Singh Nagar', 'Uttarakhand'),
(516, 'Uttarkashi', 'Uttarakhand'),
(517, 'Agra', 'Uttar Pradesh'),
(518, 'Allahabad', 'Uttar Pradesh'),
(519, 'Aligarh', 'Uttar Pradesh'),
(520, 'Ambedkar Nagar', 'Uttar Pradesh'),
(521, 'Auraiya', 'Uttar Pradesh'),
(522, 'Azamgarh', 'Uttar Pradesh'),
(523, 'Barabanki', 'Uttar Pradesh'),
(524, 'Badaun', 'Uttar Pradesh'),
(525, 'Bagpat', 'Uttar Pradesh'),
(526, 'Bahraich', 'Uttar Pradesh'),
(527, 'Bijnor', 'Uttar Pradesh'),
(528, 'Ballia', 'Uttar Pradesh'),
(529, 'Banda', 'Uttar Pradesh'),
(530, 'Balrampur', 'Uttar Pradesh'),
(531, 'Bareilly', 'Uttar Pradesh'),
(532, 'Basti', 'Uttar Pradesh'),
(533, 'Bulandshahr', 'Uttar Pradesh'),
(534, 'Chandauli', 'Uttar Pradesh'),
(535, 'Chitrakoot', 'Uttar Pradesh'),
(536, 'Deoria', 'Uttar Pradesh'),
(537, 'Etah', 'Uttar Pradesh'),
(538, 'Kanshiram Nagar', 'Uttar Pradesh'),
(539, 'Etawah', 'Uttar Pradesh'),
(540, 'Firozabad', 'Uttar Pradesh'),
(541, 'Farrukhabad', 'Uttar Pradesh'),
(542, 'Fatehpur', 'Uttar Pradesh'),
(543, 'Faizabad', 'Uttar Pradesh'),
(544, 'Gautam Buddha Nagar', 'Uttar Pradesh'),
(545, 'Gonda', 'Uttar Pradesh'),
(546, 'Ghazipur', 'Uttar Pradesh'),
(547, 'Gorkakhpur', 'Uttar Pradesh'),
(548, 'Ghaziabad', 'Uttar Pradesh'),
(549, 'Hamirpur', 'Uttar Pradesh'),
(550, 'Hardoi', 'Uttar Pradesh'),
(551, 'Mahamaya Nagar', 'Uttar Pradesh'),
(552, 'Jhansi', 'Uttar Pradesh'),
(553, 'Jalaun', 'Uttar Pradesh'),
(554, 'Jyotiba Phule Nagar', 'Uttar Pradesh'),
(555, 'Jaunpur District', 'Uttar Pradesh'),
(556, 'Kanpur Dehat', 'Uttar Pradesh'),
(557, 'Kannauj', 'Uttar Pradesh'),
(558, 'Kanpur Nagar', 'Uttar Pradesh'),
(559, 'Kaushambi', 'Uttar Pradesh'),
(560, 'Kushinagar', 'Uttar Pradesh'),
(561, 'Lalitpur', 'Uttar Pradesh'),
(562, 'Lakhimpur Kheri', 'Uttar Pradesh'),
(563, 'Lucknow', 'Uttar Pradesh'),
(564, 'Mau', 'Uttar Pradesh'),
(565, 'Meerut', 'Uttar Pradesh'),
(566, 'Maharajganj', 'Uttar Pradesh'),
(567, 'Mahoba', 'Uttar Pradesh'),
(568, 'Mirzapur', 'Uttar Pradesh'),
(569, 'Moradabad', 'Uttar Pradesh'),
(570, 'Mainpuri', 'Uttar Pradesh'),
(571, 'Mathura', 'Uttar Pradesh'),
(572, 'Muzaffarnagar', 'Uttar Pradesh'),
(573, 'Pilibhit', 'Uttar Pradesh'),
(574, 'Pratapgarh', 'Uttar Pradesh'),
(575, 'Rampur', 'Uttar Pradesh'),
(576, 'Rae Bareli', 'Uttar Pradesh'),
(577, 'Saharanpur', 'Uttar Pradesh'),
(578, 'Sitapur', 'Uttar Pradesh'),
(579, 'Shahjahanpur', 'Uttar Pradesh'),
(580, 'Sant Kabir Nagar', 'Uttar Pradesh'),
(581, 'Siddharthnagar', 'Uttar Pradesh'),
(582, 'Sonbhadra', 'Uttar Pradesh'),
(583, 'Sant Ravidas Nagar', 'Uttar Pradesh'),
(584, 'Sultanpur', 'Uttar Pradesh'),
(585, 'Shravasti', 'Uttar Pradesh'),
(586, 'Unnao', 'Uttar Pradesh'),
(587, 'Varanasi', 'Uttar Pradesh'),
(588, 'Birbhum', 'West Bengal'),
(589, 'Bankura', 'West Bengal'),
(590, 'Bardhaman', 'West Bengal'),
(591, 'Darjeeling', 'West Bengal'),
(592, 'Dakshin Dinajpur', 'West Bengal'),
(593, 'Hooghly', 'West Bengal'),
(594, 'Howrah', 'West Bengal'),
(595, 'Jalpaiguri', 'West Bengal'),
(596, 'Cooch Behar', 'West Bengal'),
(597, 'Kolkata', 'West Bengal'),
(598, 'Malda', 'West Bengal'),
(599, 'Midnapore', 'West Bengal'),
(600, 'Murshidabad', 'West Bengal'),
(601, 'Nadia', 'West Bengal'),
(602, 'North 24 Parganas', 'West Bengal'),
(603, 'South 24 Parganas', 'West Bengal'),
(604, 'Purulia', 'West Bengal'),
(605, 'Uttar Dinajpur', 'West Bengal');

-- --------------------------------------------------------

--
-- Table structure for table `state_master`
--

CREATE TABLE `state_master` (
  `id` int(11) NOT NULL,
  `state_name` varchar(200) NOT NULL,
  `active_flag` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `state_master`
--

INSERT INTO `state_master` (`id`, `state_name`, `active_flag`) VALUES
(1, 'Overseas', 'Active'),
(2, 'Local', 'Active'),
(3, 'Andaman and Nicobar Islands(35)', 'Active'),
(4, 'Andhra Pradesh(28)', 'Active'),
(5, 'Andhra Pradesh (New)(37)', 'Active'),
(6, ' Arunachal Pradesh(12)', 'Active'),
(7, 'Assam(18)', 'Active'),
(8, 'Bihar(10)', 'Active'),
(9, 'Chandigarh(04)', 'Active'),
(10, 'Dadra and Nagar Haveli(26)', 'Active'),
(11, 'Daman and Diu(25)', 'Active'),
(12, 'Delhi(07)', 'Active'),
(13, 'Gujarat(24)', 'Active'),
(14, 'Haryana(06)', 'Active'),
(15, 'Himachal Pradesh(02)', 'Active'),
(16, 'Jammu and Kashmir(01)', 'Active'),
(17, 'Jharkhand(20)', 'Active'),
(18, 'Karnataka(29)', 'Active'),
(19, 'Kerala(32)', 'Active'),
(20, 'Lakshadweep Islands(31)', 'Active'),
(21, 'Madhya Pradesh(23)', 'Active'),
(22, 'Maharashtra(27)', 'Active'),
(23, 'Manipur(14)', 'Active'),
(24, 'Meghalaya(17)', 'Active'),
(25, 'Mizoram(15)', 'Active'),
(26, 'Nagaland(13)', 'Active'),
(27, 'Odisha(21)', 'Active'),
(28, 'Pondicherry(34)', 'Active'),
(29, 'Punjab(03)', 'Active'),
(30, 'Rajasthan(8)', 'Active'),
(31, 'Sikkim(11)', 'Active'),
(32, 'Tamil Nadu(33)', 'Active'),
(33, 'Telangana(36)', 'Active'),
(34, 'Tripura(16)', 'Active'),
(35, 'Uttar Pradesh(09)', 'Active'),
(36, 'Uttarakhand(05)', 'Active'),
(37, 'West Bengal(19)', 'Active'),
(38, 'Goa(30)', 'Active'),
(39, 'Chhattisgarh(22)', 'Active'),
(40, 'Leh Ladakh(38)', 'Active'),
(41, 'Afghanistan', 'Active'),
(42, 'Albania', 'Active'),
(43, 'Algeria', 'Active'),
(44, 'American Samoa', 'Active'),
(45, 'Andorra', 'Active'),
(46, 'Angola', 'Active'),
(47, 'Anguilla', 'Active'),
(48, 'Antarctica', 'Active'),
(49, 'Antigua And Barbuda', 'Active'),
(50, 'Argentina', 'Active'),
(51, 'Armenia', 'Active'),
(52, 'Aruba', 'Active'),
(53, 'Australia', 'Active'),
(54, 'Austria', 'Active'),
(55, 'Azerbaijan', 'Active'),
(56, 'Bahamas', 'Active'),
(57, 'Bahrain', 'Active'),
(58, 'Bangladesh', 'Active'),
(59, 'Barbados', 'Active'),
(60, 'Belarus', 'Active'),
(61, 'Belgium', 'Active'),
(62, 'Belize', 'Active'),
(63, 'Benin', 'Active'),
(64, 'Bermuda', 'Active'),
(65, 'Bhutan', 'Active'),
(66, 'Bolivia', 'Active'),
(67, 'Bosnia And Herzegovina', 'Active'),
(68, 'Botswana', 'Active'),
(69, 'Bouvet Island', 'Active'),
(70, 'Brazil', 'Active'),
(71, 'British Indian Ocean Territory', 'Active'),
(72, 'Brunei Darussalam', 'Active'),
(73, 'Bulgaria', 'Active'),
(74, 'Burkina Faso', 'Active'),
(75, 'Burundi', 'Active'),
(76, 'Cambodia', 'Active'),
(77, 'Cameroon', 'Active'),
(78, 'Canada', 'Active'),
(79, 'Cape Verde', 'Active'),
(80, 'Cayman Islands', 'Active'),
(81, 'Central African Republic', 'Active'),
(82, 'Chad', 'Active'),
(83, 'Chile', 'Active'),
(84, 'China', 'Active'),
(85, 'Christmas Island', 'Active'),
(86, 'Cocos (keeling) Islands', 'Active'),
(87, 'Colombia', 'Active'),
(88, 'Comoros', 'Active'),
(89, 'Congo', 'Active'),
(90, 'Congo, The Democratic Republic Of The', 'Active'),
(91, 'Cook Islands', 'Active'),
(92, 'Costa Rica', 'Active'),
(93, 'Cote D\'ivoire', 'Active'),
(94, 'Croatia', 'Active'),
(95, 'Cuba', 'Active'),
(96, 'Cyprus', 'Active'),
(97, 'Czech Republic', 'Active'),
(98, 'Denmark', 'Active'),
(99, 'Djibouti', 'Active'),
(100, 'Dominica', 'Active'),
(101, 'Dominican Republic', 'Active'),
(102, 'East Timor', 'Active'),
(103, 'Ecuador', 'Active'),
(104, 'Egypt', 'Active'),
(105, 'El Salvador', 'Active'),
(106, 'Equatorial Guinea', 'Active'),
(107, 'Eritrea', 'Active'),
(108, 'Estonia', 'Active'),
(109, 'Ethiopia', 'Active'),
(110, 'Falkland Islands (malvinas)', 'Active'),
(111, 'Faroe Islands', 'Active'),
(112, 'Fiji', 'Active'),
(113, 'Finland', 'Active'),
(114, 'France', 'Active'),
(115, 'French Guiana', 'Active'),
(116, 'French Polynesia', 'Active'),
(117, 'French Southern Territories', 'Active'),
(118, 'Gabon', 'Active'),
(119, 'Gambia', 'Active'),
(120, 'Georgia', 'Active'),
(121, 'Germany', 'Active'),
(122, 'Ghana', 'Active'),
(123, 'Gibraltar', 'Active'),
(124, 'Greece', 'Active'),
(125, 'Greenland', 'Active'),
(126, 'Grenada', 'Active'),
(127, 'Guadeloupe', 'Active'),
(128, 'Guam', 'Active'),
(129, 'Guatemala', 'Active'),
(130, 'Guinea', 'Active'),
(131, 'Guinea-bissau', 'Active'),
(132, 'Guyana', 'Active'),
(133, 'Haiti', 'Active'),
(134, 'Heard Island And Mcdonald Islands', 'Active'),
(135, 'Holy See (vatican City State)', 'Active'),
(136, 'Honduras', 'Active'),
(137, 'Hong Kong', 'Active'),
(138, 'Hungary', 'Active'),
(139, 'Iceland', 'Active'),
(140, 'India', 'Active'),
(141, 'Indonesia', 'Active'),
(142, 'Iran, Islamic Republic Of', 'Active'),
(143, 'Iraq', 'Active'),
(144, 'Ireland', 'Active'),
(145, 'Israel', 'Active'),
(146, 'Italy', 'Active'),
(147, 'Jamaica', 'Active'),
(148, 'Japan', 'Active'),
(149, 'Jordan', 'Active'),
(150, 'Kazakstan', 'Active'),
(151, 'Kenya', 'Active'),
(152, 'Kiribati', 'Active'),
(153, 'Korea, Democratic People\'s Republic Of', 'Active'),
(154, 'Korea, Republic Of', 'Active'),
(155, 'Kosovo', 'Active'),
(156, 'Kuwait', 'Active'),
(157, 'Kyrgyzstan', 'Active'),
(158, 'Lao People\'s Democratic Republic', 'Active'),
(159, 'Latvia', 'Active'),
(160, 'Lebanon', 'Active'),
(161, 'Lesotho', 'Active'),
(162, 'Liberia', 'Active'),
(163, 'Libyan Arab Jamahiriya', 'Active'),
(164, 'Liechtenstein', 'Active'),
(165, 'Lithuania', 'Active'),
(166, 'Luxembourg', 'Active'),
(167, 'Macau', 'Active'),
(168, 'Macedonia, The Former Yugoslav Republic Of', 'Active'),
(169, 'Madagascar', 'Active'),
(170, 'Malawi', 'Active'),
(171, 'Malaysia', 'Active'),
(172, 'Maldives', 'Active'),
(173, 'Mali', 'Active'),
(174, 'Malta', 'Active'),
(175, 'Marshall Islands', 'Active'),
(176, 'Martinique', 'Active'),
(177, 'Mauritania', 'Active'),
(178, 'Mauritius', 'Active'),
(179, 'Mayotte', 'Active'),
(180, 'Mexico', 'Active'),
(181, 'Micronesia, Federated States Of', 'Active'),
(182, 'Moldova, Republic Of', 'Active'),
(183, 'Monaco', 'Active'),
(184, 'Mongolia', 'Active'),
(185, 'Montserrat', 'Active'),
(186, 'Montenegro', 'Active'),
(187, 'Morocco', 'Active'),
(188, 'Mozambique', 'Active'),
(189, 'Myanmar', 'Active'),
(190, 'Namibia', 'Active'),
(191, 'Nauru', 'Active'),
(192, 'Nepal', 'Active'),
(193, 'Netherlands', 'Active'),
(194, 'Netherlands Antilles', 'Active'),
(195, 'New Caledonia', 'Active'),
(196, 'New Zealand', 'Active'),
(197, 'Nicaragua', 'Active'),
(198, 'Niger', 'Active'),
(199, 'Nigeria', 'Active'),
(200, 'Niue', 'Active'),
(201, 'Norfolk Island', 'Active'),
(202, 'Northern Mariana Islands', 'Active'),
(203, 'Norway', 'Active'),
(204, 'Oman', 'Active'),
(205, 'Pakistan', 'Active'),
(206, 'Palau', 'Active'),
(207, 'Palestinian Territory, Occupied', 'Active'),
(208, 'Panama', 'Active'),
(209, 'Papua New Guinea', 'Active'),
(210, 'Paraguay', 'Active'),
(211, 'Peru', 'Active'),
(212, 'Philippines', 'Active'),
(213, 'Pitcairn', 'Active'),
(214, 'Poland', 'Active'),
(215, 'Portugal', 'Active'),
(216, 'Puerto Rico', 'Active'),
(217, 'Qatar', 'Active'),
(218, 'Reunion', 'Active'),
(219, 'Romania', 'Active'),
(220, 'Russian Federation', 'Active'),
(221, 'Rwanda', 'Active'),
(222, 'Saint Helena', 'Active'),
(223, 'Saint Kitts And Nevis', 'Active'),
(224, 'Saint Lucia', 'Active'),
(225, 'Saint Pierre And Miquelon', 'Active'),
(226, 'Saint Vincent And The Grenadines', 'Active'),
(227, 'Samoa', 'Active'),
(228, 'San Marino', 'Active'),
(229, 'Sao Tome And Principe', 'Active'),
(230, 'Saudi Arabia', 'Active'),
(231, 'Senegal', 'Active'),
(232, 'Serbia', 'Active'),
(233, 'Seychelles', 'Active'),
(234, 'Sierra Leone', 'Active'),
(235, 'Singapore', 'Active'),
(236, 'Slovakia', 'Active'),
(237, 'Slovenia', 'Active'),
(238, 'Solomon Islands', 'Active'),
(239, 'Somalia', 'Active'),
(240, 'South Africa', 'Active'),
(241, 'South Georgia And The South Sandwich Islands', 'Active'),
(242, 'Spain', 'Active'),
(243, 'Sri Lanka', 'Active'),
(244, 'Sudan', 'Active'),
(245, 'Suriname', 'Active'),
(246, 'Svalbard And Jan Mayen', 'Active'),
(247, 'Swaziland', 'Active'),
(248, 'Sweden', 'Active'),
(249, 'Switzerland', 'Active'),
(250, 'Syrian Arab Republic', 'Active'),
(251, 'Taiwan, Province Of China', 'Active'),
(252, 'Tajikistan', 'Active'),
(253, 'Tanzania, United Republic Of', 'Active'),
(254, 'Thailand', 'Active'),
(255, 'Togo', 'Active'),
(256, 'Tokelau', 'Active'),
(257, 'Tonga', 'Active'),
(258, 'Trinidad And Tobago', 'Active'),
(259, 'Tunisia', 'Active'),
(260, 'Turkey', 'Active'),
(261, 'Turkmenistan', 'Active'),
(262, 'Turks And Caicos Islands', 'Active'),
(263, 'Tuvalu', 'Active'),
(264, 'Uganda', 'Active'),
(265, 'Ukraine', 'Active'),
(266, 'United Arab Emirates', 'Active'),
(267, 'United Kingdom', 'Active'),
(268, 'United States', 'Active'),
(269, 'United States Minor Outlying Islands', 'Active'),
(270, 'Uruguay', 'Active'),
(271, 'Uzbekistan', 'Active'),
(272, 'Vanuatu', 'Active'),
(273, 'Venezuela', 'Active'),
(274, 'Viet Nam', 'Active'),
(275, 'Virgin Islands, British', 'Active'),
(276, 'Virgin Islands, U.s.', 'Active'),
(277, 'Wallis And Futuna', 'Active'),
(278, 'Western Sahara', 'Active'),
(279, 'Yemen', 'Active'),
(280, 'Zambia', 'Active'),
(281, 'Zimbabwe', 'Active');

-- --------------------------------------------------------

--
-- Table structure for table `subgroup_master`
--

CREATE TABLE `subgroup_master` (
  `subgroup_id` int(11) NOT NULL,
  `subgroup_name` varchar(300) NOT NULL,
  `group_id` int(11) NOT NULL,
  `dr_cr` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `subgroup_master`
--

INSERT INTO `subgroup_master` (`subgroup_id`, `subgroup_name`, `group_id`, `dr_cr`) VALUES
(1, 'Capital', 1, 'Cr'),
(2, 'Cash & Cash Equivalents', 2, 'Dr'),
(3, 'Direct Expenses', 3, 'Dr'),
(5, 'Direct Income', 5, 'Cr'),
(6, 'Indirect Income', 6, 'Cr'),
(7, 'Indirect Expenses_Staff', 7, 'Dr'),
(8, 'Indirect Expenses_Finance', 8, 'Dr'),
(9, 'Indirect Expenses_Other', 9, 'Dr'),
(10, 'Long Term Borrowing', 10, 'Cr'),
(11, 'Long Term Loans & Advances', 11, 'Dr'),
(12, 'Long Term Provisions', 12, 'Cr'),
(13, 'Non-current Investments', 13, 'Dr'),
(14, 'Other Current Liabilities', 14, 'Cr'),
(15, 'Reserves & Surplus', 1, 'Cr'),
(16, 'Short Term Borrowings', 16, 'Cr'),
(17, 'Short Term Loans & Advances', 17, 'Dr'),
(18, 'Short Term Provisions', 18, 'Cr'),
(19, 'Expense (Other Direct)', 19, 'Dr'),
(20, 'Trade Receivables', 20, 'Dr'),
(21, 'Unsecured Loan', 21, 'Cr'),
(22, 'Advance from customers', 14, 'Cr'),
(23, 'Advances to Suppliers', 17, 'Dr'),
(24, 'Bank Balances', 2, 'Dr'),
(25, 'Bank Overdraft', 16, 'Cr'),
(26, 'Bus Booking Expenses', 3, 'Dr'),
(27, 'Bus Cancellation Expenses', 3, 'Dr'),
(28, 'Capital Advances', 11, 'Dr'),
(29, 'Capital Redemption Reserve', 1, 'Cr'),
(30, 'Capital Reserves', 1, 'Cr'),
(31, 'Car Rental Booking Expenses', 3, 'Dr'),
(32, 'Car Rental Cancellation Expenses', 3, 'Dr'),
(33, 'Cash in Hand', 2, 'Dr'),
(34, 'Commission from Insurance Services', 5, 'Cr'),
(35, 'Communication Expenses', 9, 'Dr'),
(36, 'Cruise Booking Expenses', 3, 'Dr'),
(37, 'Cruise Cancellation Expenses', 3, 'Dr'),
(38, 'Deffered Payment Liabilities', 10, 'Cr'),
(39, 'Deposits (Liabilities)', 10, 'Cr'),
(40, 'Depreciation ', 9, 'Dr'),
(41, 'Dividend received', 6, 'Cr'),
(42, 'DMC Booking Expenses', 3, 'Dr'),
(43, 'Electricity', 9, 'Dr'),
(44, 'Employee Benefit Expenses', 7, 'Dr'),
(45, 'Excursion Cancellation Expenses', 3, 'Dr'),
(46, 'Excursion Purchased', 3, 'Dr'),
(47, 'Finance Charges', 8, 'Dr'),
(48, 'Flight Booking Expenses', 3, 'Dr'),
(49, 'Flight Cancellation Expenses', 3, 'Dr'),
(50, 'Foreign Exchange Gain', 6, 'Cr'),
(51, 'Foreign Exchange Loss', 9, 'Dr'),
(52, 'Gain/(Loss) on Sale of Investment', 6, 'Cr'),
(53, 'Gain/(Loss) on Sale or disposal of Fixed Assets', 6, 'Cr'),
(54, 'General Reserve', 1, 'Cr'),
(55, 'Hotel Booking Expenses', 3, 'Dr'),
(56, 'Hotel Cancellation Expenses', 3, 'Dr'),
(57, 'Housekeeping & Office Maintenance', 9, 'Dr'),
(58, 'Income received in advance', 14, 'Cr'),
(59, 'Insurance Premium Paid', 9, 'Dr'),
(60, 'Intangible Asset', 4, 'Dr'),
(61, 'Interest Accrued but due', 14, 'Cr'),
(62, 'Interest Accrued but not due', 14, 'Cr'),
(63, 'Interest received', 6, 'Cr'),
(64, 'Invesment in Debentures & Bonds', 13, 'Dr'),
(65, 'Invesment in Equity Shares', 13, 'Dr'),
(66, 'Invesment in Government Securities', 13, 'Dr'),
(67, 'Invesment in Mutual Funds', 13, 'Dr'),
(68, 'Invesment in Preference Shares', 13, 'Dr'),
(69, 'Legal & professional Fees', 9, 'Dr'),
(70, 'Loans & Advances from Related Parties', 10, 'Cr'),
(71, 'Loans & Advances to Related Parties', 11, 'Dr'),
(72, 'Miscelleneous Expenses', 9, 'Dr'),
(73, 'Other Cancellation Charges Paid', 3, 'Dr'),
(74, 'Other Vehicle Rental Expenses', 3, 'Dr'),
(75, 'Petrol & Diesel', 9, 'Dr'),
(76, 'Printing & Stationery Expenses', 9, 'Dr'),
(77, 'Provisions for Gratuity (Long Term)', 12, 'Cr'),
(78, 'Provsion for gratuity (Short Term)', 18, 'Cr'),
(79, 'Purchase Return', 3, 'Dr'),
(80, 'Rates & Taxes', 9, 'Dr'),
(81, 'Rent', 9, 'Dr'),
(82, 'Repairs & Maintenance', 9, 'Dr'),
(83, 'Revaluation Reserve', 1, 'Cr'),
(84, 'Salaries & Wages', 7, 'Dr'),
(85, 'Salary & Other payables', 14, 'Cr'),
(86, 'Sale of Scrap', 6, 'Cr'),
(87, 'Sale of Services', 5, 'Cr'),
(88, 'Sales Promotion Expenses', 9, 'Dr'),
(89, 'Sales Return', 5, 'Dr'),
(90, 'Securities Premium Reserve', 1, 'Cr'),
(91, 'Security Deposits (Liability)', 11, 'Dr'),
(92, 'Security Expenses', 9, 'Dr'),
(93, 'Service Charges Received', 5, 'Cr'),
(94, 'Share Capital', 1, 'Cr'),
(95, 'Sight Seeing Cancellation Expenses', 3, 'Dr'),
(96, 'Sight Seeing Expenses', 3, 'Dr'),
(97, 'Staff Recruitment Expenses', 9, 'Dr'),
(98, 'Staff training Expenses', 9, 'Dr'),
(99, 'Statutory Dues', 14, 'Cr'),
(100, 'Tangible Asset', 4, 'Dr'),
(101, 'Train Ticket Cancellation  Expenses', 3, 'Dr'),
(102, 'Train Ticket Expenses', 3, 'Dr'),
(103, 'Travelling Cost', 9, 'Dr'),
(104, 'Unpaid dividends', 14, 'Cr'),
(105, 'Trade Payable', 14, 'Cr'),
(106, 'Gst', 14, 'Dr'),
(107, 'Vat', 17, 'Dr'),
(108, 'Visa Cancellation Expenses', 3, 'Dr'),
(109, 'Passport Cancellation Expenses', 3, 'Dr'),
(110, 'Dmc Cancellation Expenses', 3, 'Dr'),
(111, 'Equity', 1, 'Cr'),
(112, 'Current Capital Account', 1, 'Cr'),
(113, 'Deposits (Asset)', 11, 'Dr');

-- --------------------------------------------------------

--
-- Table structure for table `supplier_packages`
--

CREATE TABLE `supplier_packages` (
  `package_id` int(11) NOT NULL,
  `city_id` int(11) NOT NULL,
  `supplier_type` varchar(50) NOT NULL,
  `name` varchar(250) NOT NULL,
  `active_flag` varchar(50) NOT NULL,
  `image_upload_url` varchar(400) NOT NULL,
  `file_prefix` varchar(255) NOT NULL,
  `valid_from` date NOT NULL,
  `valid_to` date NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=MyISAM DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tasks_master`
--

CREATE TABLE `tasks_master` (
  `task_id` int(11) NOT NULL,
  `emp_id` int(11) NOT NULL,
  `branch_admin_id` int(11) NOT NULL,
  `task_name` text NOT NULL,
  `due_date` datetime NOT NULL,
  `remind` varchar(200) NOT NULL,
  `remind_due_date` datetime NOT NULL,
  `remind_by` varchar(100) NOT NULL,
  `task_type` varchar(200) NOT NULL,
  `task_type_field_id` varchar(100) NOT NULL,
  `extra_note` text NOT NULL,
  `reference_task_id` int(11) NOT NULL,
  `task_status` varchar(100) NOT NULL,
  `created_at` date NOT NULL,
  `status_date` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `taxation_master`
--

CREATE TABLE `taxation_master` (
  `taxation_id` int(11) NOT NULL,
  `tax_type_id` int(11) NOT NULL,
  `tax_in_percentage` decimal(50,2) NOT NULL,
  `from_date` date NOT NULL,
  `to_date` date NOT NULL,
  `gl_id` int(11) NOT NULL,
  `active_flag` varchar(100) NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tax_conditions`
--

CREATE TABLE `tax_conditions` (
  `id` int(11) NOT NULL,
  `name` varchar(25) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tax_conditions`
--

INSERT INTO `tax_conditions` (`id`, `name`) VALUES
(1, 'Place of supply'),
(2, 'Routing'),
(3, 'Payment Mode'),
(4, 'Target Amount'),
(5, 'Supplier'),
(6, 'Customer Type'),
(7, 'Customer'),
(8, 'Product'),
(9, 'Fee Type'),
(10, 'Supplier Type'),
(11, 'Price'),
(12, 'Airline'),
(13, 'Transaction Type'),
(14, 'Booking Cabin'),
(15, 'Service(Itinerary)'),
(16, 'Reissue');

-- --------------------------------------------------------

--
-- Table structure for table `tax_master`
--

CREATE TABLE `tax_master` (
  `entry_id` int(11) NOT NULL,
  `reflection` varchar(10) NOT NULL,
  `name1` varchar(40) NOT NULL,
  `amount1` decimal(50,2) NOT NULL,
  `ledger1` int(11) NOT NULL,
  `name2` varchar(40) NOT NULL,
  `amount2` decimal(50,2) NOT NULL,
  `ledger2` int(11) NOT NULL,
  `status` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `tax_master`
--

INSERT INTO `tax_master` (`entry_id`, `reflection`, `name1`, `amount1`, `ledger1`, `name2`, `amount2`, `ledger2`, `status`) VALUES
(1, 'Income', 'CGST', 2.50, 21, 'SGST', 2.50, 119, 'Active'),
(2, 'Income', 'IGST', 5.00, 67, '', 0.00, 0, 'Active'),
(3, 'Income', 'CGST', 9.00, 21, 'SGST', 9.00, 119, 'Active'),
(4, 'Income', 'IGST', 18.00, 67, '', 0.00, 0, 'Active'),
(5, 'Income', 'CGST', 6.00, 21, 'SGST', 6.00, 119, 'Active'),
(6, 'Income', 'IGST', 12.00, 67, '', 0.00, 0, 'Active'),
(7, 'Income', 'CGST', 0.00, 21, 'SGST', 0.00, 119, 'Active'),
(8, 'Income', 'IGST', 0.00, 67, '', 0.00, 0, 'Active'),
(9, 'Income', 'VAT', 5.00, 150, '', 0.00, 0, 'Active'),
(10, 'Expense', 'CGST', 2.50, 145, 'SGST', 2.50, 146, 'Active'),
(11, 'Expense', 'IGST', 5.00, 148, '', 0.00, 0, 'Active'),
(12, 'Expense', 'CGST', 9.00, 145, 'SGST', 9.00, 146, 'Active'),
(13, 'Expense', 'IGST', 18.00, 148, '', 0.00, 0, 'Active'),
(14, 'Expense', 'CGST', 6.00, 145, 'SGST', 6.00, 146, 'Active'),
(15, 'Expense', 'IGST', 12.00, 148, '', 0.00, 0, 'Active'),
(16, 'Expense', 'CGST', 0.00, 145, 'SGST', 0.00, 146, 'Active'),
(17, 'Expense', 'IGST', 0.00, 148, '', 0.00, 0, 'Active'),
(18, 'Expense', 'VATS', 5.00, 149, '', 0.00, 0, 'Active');

-- --------------------------------------------------------

--
-- Table structure for table `tax_master_rules`
--

CREATE TABLE `tax_master_rules` (
  `rule_id` int(11) NOT NULL,
  `entry_id` int(11) NOT NULL,
  `name` varchar(30) NOT NULL,
  `validity` varchar(10) NOT NULL,
  `from_date` date NOT NULL,
  `to_date` date NOT NULL,
  `ledger_id` int(11) NOT NULL,
  `travel_type` varchar(30) NOT NULL,
  `calculation_mode` varchar(10) NOT NULL,
  `target_amount` varchar(30) NOT NULL,
  `applicableOn` int(11) NOT NULL,
  `conditions` text NOT NULL,
  `status` varchar(10) NOT NULL,
  `created_at` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tcs_master`
--

CREATE TABLE `tcs_master` (
  `entry_id` int(11) NOT NULL,
  `tax_amount` decimal(50,2) NOT NULL,
  `calc` int(11) NOT NULL,
  `apply` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tcs_master`
--

INSERT INTO `tcs_master` (`entry_id`, `tax_amount`, `calc`, `apply`) VALUES
(1, 0.00, 0, 0);

-- --------------------------------------------------------

--
-- Table structure for table `tds_entry_master`
--

CREATE TABLE `tds_entry_master` (
  `payment_id` int(11) NOT NULL,
  `financial_year_id` int(11) NOT NULL,
  `payment_side` varchar(100) NOT NULL,
  `payment_for` varchar(100) NOT NULL,
  `payment_against` text NOT NULL,
  `payment_date` date NOT NULL,
  `payment_amount` decimal(50,2) NOT NULL,
  `payment_mode` varchar(200) NOT NULL,
  `bank_name` varchar(300) NOT NULL,
  `transaction_id` varchar(400) NOT NULL,
  `bank_id` int(11) NOT NULL,
  `clearance_status` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `terms_and_conditions`
--

CREATE TABLE `terms_and_conditions` (
  `terms_and_conditions_id` int(11) NOT NULL,
  `branch_admin_id` int(11) NOT NULL,
  `type` varchar(150) NOT NULL,
  `title` varchar(300) NOT NULL,
  `terms_and_conditions` text NOT NULL,
  `active_flag` varchar(100) NOT NULL,
  `created_at` datetime NOT NULL,
  `dest_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `terms_and_conditions`
--

INSERT INTO `terms_and_conditions` (`terms_and_conditions_id`, `branch_admin_id`, `type`, `title`, `terms_and_conditions`, `active_flag`, `created_at`, `dest_id`) VALUES
(1, 1, 'Package Quotation', '', '<span class=\"fontstyle0\"><b><br><br>Booking Amount And Final Payment:</b><br><ul><li><span class=\"fontstyle2\">We require a minimum deposit as booking amounts as per the below chart per person at the time</span></li><li><span class=\"fontstyle2\">of</span></li><li><span class=\"fontstyle2\">booking.</span></li><li><span class=\"fontstyle2\">Your service provider will require amounts towards the bookings which amounts are nonrefundable,</span></li><li><span class=\"fontstyle2\">non-transferable and interest free amounts.</span></li><li><span class=\"fontstyle2\">Final payment for the relevant booking is required no later than 6 weeks prior to departure unless</span></li><li><span class=\"fontstyle2\">otherwise stated on your invoice.</span></li><li><span class=\"fontstyle2\">Some airfares or services must be paid in full at the time of booking.</span></li></ul></span><span class=\"fontstyle0\"><br></span><div><span class=\"fontstyle0\"><b>Cancellation Policy:</b><br><ul><li><span class=\"fontstyle2\">In the event of cancellation of tour / travel services due to any avoidable / unavoidable reason/s</span></li><li><span class=\"fontstyle2\">we must be</span></li><li><span class=\"fontstyle2\">notifed of the same in writing.</span></li><li><span class=\"fontstyle2\">Cancellation charges will be effective from the date we receive advice in</span></li><li><span class=\"fontstyle2\">writing, and cancellation charges would be as follows:</span></li><li><span class=\"fontstyle2\">45 days prior to arrival: 10% of the Tour / service cost</span></li><li><span class=\"fontstyle2\">15 days prior to arrival: 25% of the Tour / service cost</span></li><li><span class=\"fontstyle2\">07 days prior to arrival: 50% of the Tour / service cost</span></li><li><span class=\"fontstyle2\">48 hours prior to arrival OR No Show: No Refund</span></li></ul></span><span class=\"fontstyle0\"><br></span></div><div><span class=\"fontstyle0\"><b>Foreign Exchange:</b><br><ul><li><span class=\"fontstyle2\">Foreign Exchange utilization for the purpose of Land arrangements/ self use will be done from the</span></li><li><span class=\"fontstyle2\">individual BTQ Quota only.</span></li><li><span class=\"fontstyle2\">Payments will be accepted in accordance with the rules and regulations laid down by Reserve</span></li><li><span class=\"fontstyle2\">Bank of</span></li><li><span class=\"fontstyle2\">India.</span></li><li><span class=\"fontstyle2\">You shall be required to provide such KYC documents as may be requested by Travel Tours at the</span></li><li><span class=\"fontstyle2\">time</span></li><li><span class=\"fontstyle2\">of booking/ receiving the booking amounts.</span></li></ul></span><span class=\"fontstyle0\"><br><b>Booking Amendments :</b><br><ul><li><span class=\"fontstyle2\">If you wish to transfer from one trip to another or transfer your booking to a third party you must</span></li><li><span class=\"fontstyle2\">notify</span></li><li><span class=\"fontstyle2\">us at least 40 days prior to the departure date.</span></li><li><span class=\"fontstyle2\">No charges are applied.</span></li></ul></span><span class=\"fontstyle3\"><br><i>Note </i>: This is only a quotation. No booking is made yet. The costing may differ as per availability.</span><br style=\" font-style: normal; font-variant: normal; font-weight: normal; letter-spacing: normal; line-height: normal; orphans: 2; text-align: -webkit-auto; text-indent: 0px; text-transform: none; white-space: normal; widows: 2; word-spacing: 0px; -webkit-text-size-adjust: auto; -webkit-text-stroke-width: 0px; \"></div>', 'Active', '2025-04-03 14:56:00', 0),
(2, 1, 'Group Quotation', '', '<span class=\"fontstyle0\"><b><br>Booking Amount And Final Payment:</b><br><ul><li><span class=\"fontstyle2\">We require a minimum deposit as booking amounts as per the below chart per person at the time</span></li><li><span class=\"fontstyle2\">of</span></li><li><span class=\"fontstyle2\">booking.</span></li><li><span class=\"fontstyle2\">Your service provider will require amounts towards the bookings which amounts are nonrefundable,</span></li><li><span class=\"fontstyle2\">non-transferable and interest free amounts.</span></li><li><span class=\"fontstyle2\">Final payment for the relevant booking is required no later than 6 weeks prior to departure unless</span></li><li><span class=\"fontstyle2\">otherwise stated on your invoice.</span></li><li><span class=\"fontstyle2\">Some airfares or services must be paid in full at the time of booking.</span></li></ul></span><span class=\"fontstyle0\"><br></span><div><span class=\"fontstyle0\"><b>Cancellation Policy:</b><br><ul><li><span class=\"fontstyle2\">In the event of cancellation of tour / travel services due to any avoidable / unavoidable reason/s</span></li><li><span class=\"fontstyle2\">we must be</span></li><li><span class=\"fontstyle2\">notifed of the same in writing.</span></li><li><span class=\"fontstyle2\">Cancellation charges will be effective from the date we receive advice in</span></li><li><span class=\"fontstyle2\">writing, and cancellation charges would be as follows:</span></li><li><span class=\"fontstyle2\">45 days prior to arrival: 10% of the Tour / service cost</span></li><li><span class=\"fontstyle2\">15 days prior to arrival: 25% of the Tour / service cost</span></li><li><span class=\"fontstyle2\">07 days prior to arrival: 50% of the Tour / service cost</span></li><li><span class=\"fontstyle2\">48 hours prior to arrival OR No Show: No Refund</span></li></ul></span><span class=\"fontstyle0\"><br></span></div><div><span class=\"fontstyle0\"><b>Foreign Exchange:</b><br><ul><li><span class=\"fontstyle2\">Foreign Exchange utilization for the purpose of Land arrangements/ self use will be done from the</span></li><li><span class=\"fontstyle2\">individual BTQ Quota only.</span></li><li><span class=\"fontstyle2\">Payments will be accepted in accordance with the rules and regulations laid down by Reserve</span></li><li><span class=\"fontstyle2\">Bank of</span></li><li><span class=\"fontstyle2\">India.</span></li><li><span class=\"fontstyle2\">You shall be required to provide such KYC documents as may be requested by Travel Tours at the</span></li><li><span class=\"fontstyle2\">time</span></li><li><span class=\"fontstyle2\">of booking/ receiving the booking amounts.</span></li></ul></span><span class=\"fontstyle0\"><br><b>Booking Amendments :</b><br><ul><li><span class=\"fontstyle2\">If you wish to transfer from one trip to another or transfer your booking to a third party you must</span></li><li><span class=\"fontstyle2\">notify</span></li><li><span class=\"fontstyle2\">us at least 40 days prior to the departure date.</span></li><li><span class=\"fontstyle2\">No charges are applied.</span></li></ul></span><span class=\"fontstyle3\"><br><i>Note&nbsp;</i>: This is only a quotation. No booking is made yet. The costing may differ as per availability.</span></div>', 'Active', '2025-04-03 14:57:00', 0),
(3, 1, 'Hotel Quotation', '', '<span class=\"fontstyle0\"><b><br>Booking Amount And Final Payment:</b><br><ul><li><span class=\"fontstyle2\">We require a minimum deposit as booking amounts as per the below chart per person at the time</span></li><li><span class=\"fontstyle2\">of</span></li><li><span class=\"fontstyle2\">booking.</span></li><li><span class=\"fontstyle2\">Your service provider will require amounts towards the bookings which amounts are nonrefundable,</span></li><li><span class=\"fontstyle2\">non-transferable and interest free amounts.</span></li><li><span class=\"fontstyle2\">Final payment for the relevant booking is required no later than 6 weeks prior to departure unless</span></li><li><span class=\"fontstyle2\">otherwise stated on your invoice.</span></li><li><span class=\"fontstyle2\">Some airfares or services must be paid in full at the time of booking.</span></li></ul></span><span class=\"fontstyle0\"><br></span><div><span class=\"fontstyle0\"><b>Cancellation Policy:</b><br><ul><li><span class=\"fontstyle2\">In the event of cancellation of tour / travel services due to any avoidable / unavoidable reason/s</span></li><li><span class=\"fontstyle2\">we must be</span></li><li><span class=\"fontstyle2\">notifed of the same in writing.</span></li><li><span class=\"fontstyle2\">Cancellation charges will be effective from the date we receive advice in</span></li><li><span class=\"fontstyle2\">writing, and cancellation charges would be as follows:</span></li><li><span class=\"fontstyle2\">45 days prior to arrival: 10% of the Tour / service cost</span></li><li><span class=\"fontstyle2\">15 days prior to arrival: 25% of the Tour / service cost</span></li><li><span class=\"fontstyle2\">07 days prior to arrival: 50% of the Tour / service cost</span></li><li><span class=\"fontstyle2\">48 hours prior to arrival OR No Show: No Refund</span></li></ul></span><span class=\"fontstyle0\"><br></span></div><div><span class=\"fontstyle0\"><b>Foreign Exchange:</b><br><ul><li><span class=\"fontstyle2\">Foreign Exchange utilization for the purpose of Land arrangements/ self use will be done from the</span></li><li><span class=\"fontstyle2\">individual BTQ Quota only.</span></li><li><span class=\"fontstyle2\">Payments will be accepted in accordance with the rules and regulations laid down by Reserve</span></li><li><span class=\"fontstyle2\">Bank of</span></li><li><span class=\"fontstyle2\">India.</span></li><li><span class=\"fontstyle2\">You shall be required to provide such KYC documents as may be requested by Travel Tours at the</span></li><li><span class=\"fontstyle2\">time</span></li><li><span class=\"fontstyle2\">of booking/ receiving the booking amounts.</span></li></ul></span><span class=\"fontstyle0\"><br><b>Booking Amendments :</b><br><ul><li><span class=\"fontstyle2\">If you wish to transfer from one trip to another or transfer your booking to a third party you must</span></li><li><span class=\"fontstyle2\">notify</span></li><li><span class=\"fontstyle2\">us at least 40 days prior to the departure date.</span></li><li><span class=\"fontstyle2\">No charges are applied.</span></li></ul></span><span class=\"fontstyle3\"><br><i>Note&nbsp;</i>: This is only a quotation. No booking is made yet. The costing may differ as per availability.</span></div>', 'Active', '2025-04-03 14:57:00', 0),
(4, 1, 'Car Rental Quotation', '', '<span class=\"fontstyle0\"><b><br>Booking Amount And Final Payment:</b><br><ul><li><span class=\"fontstyle2\">We require a minimum deposit as booking amounts as per the below chart per person at the time</span></li><li><span class=\"fontstyle2\">of</span></li><li><span class=\"fontstyle2\">booking.</span></li><li><span class=\"fontstyle2\">Your service provider will require amounts towards the bookings which amounts are nonrefundable,</span></li><li><span class=\"fontstyle2\">non-transferable and interest free amounts.</span></li><li><span class=\"fontstyle2\">Final payment for the relevant booking is required no later than 6 weeks prior to departure unless</span></li><li><span class=\"fontstyle2\">otherwise stated on your invoice.</span></li><li><span class=\"fontstyle2\">Some airfares or services must be paid in full at the time of booking.</span></li></ul></span><span class=\"fontstyle0\"><br></span><div><span class=\"fontstyle0\"><b>Cancellation Policy:</b><br><ul><li><span class=\"fontstyle2\">In the event of cancellation of tour / travel services due to any avoidable / unavoidable reason/s</span></li><li><span class=\"fontstyle2\">we must be</span></li><li><span class=\"fontstyle2\">notifed of the same in writing.</span></li><li><span class=\"fontstyle2\">Cancellation charges will be effective from the date we receive advice in</span></li><li><span class=\"fontstyle2\">writing, and cancellation charges would be as follows:</span></li><li><span class=\"fontstyle2\">45 days prior to arrival: 10% of the Tour / service cost</span></li><li><span class=\"fontstyle2\">15 days prior to arrival: 25% of the Tour / service cost</span></li><li><span class=\"fontstyle2\">07 days prior to arrival: 50% of the Tour / service cost</span></li><li><span class=\"fontstyle2\">48 hours prior to arrival OR No Show: No Refund</span></li></ul></span><span class=\"fontstyle0\"><br></span></div><div><span class=\"fontstyle0\"><b>Foreign Exchange:</b><br><ul><li><span class=\"fontstyle2\">Foreign Exchange utilization for the purpose of Land arrangements/ self use will be done from the</span></li><li><span class=\"fontstyle2\">individual BTQ Quota only.</span></li><li><span class=\"fontstyle2\">Payments will be accepted in accordance with the rules and regulations laid down by Reserve</span></li><li><span class=\"fontstyle2\">Bank of</span></li><li><span class=\"fontstyle2\">India.</span></li><li><span class=\"fontstyle2\">You shall be required to provide such KYC documents as may be requested by Travel Tours at the</span></li><li><span class=\"fontstyle2\">time</span></li><li><span class=\"fontstyle2\">of booking/ receiving the booking amounts.</span></li></ul></span><span class=\"fontstyle0\"><br><b>Booking Amendments :</b><br><ul><li><span class=\"fontstyle2\">If you wish to transfer from one trip to another or transfer your booking to a third party you must</span></li><li><span class=\"fontstyle2\">notify</span></li><li><span class=\"fontstyle2\">us at least 40 days prior to the departure date.</span></li><li><span class=\"fontstyle2\">No charges are applied.</span></li></ul></span><span class=\"fontstyle3\"><br><i>Note&nbsp;</i>: This is only a quotation. No booking is made yet. The costing may differ as per availability.</span></div>', 'Active', '2025-04-03 14:57:00', 0),
(5, 1, 'Flight Quotation', '', '<span class=\"fontstyle0\"><b><br>Booking Amount And Final Payment:</b><br><ul><li><span class=\"fontstyle2\">We require a minimum deposit as booking amounts as per the below chart per person at the time</span></li><li><span class=\"fontstyle2\">of</span></li><li><span class=\"fontstyle2\">booking.</span></li><li><span class=\"fontstyle2\">Your service provider will require amounts towards the bookings which amounts are nonrefundable,</span></li><li><span class=\"fontstyle2\">non-transferable and interest free amounts.</span></li><li><span class=\"fontstyle2\">Final payment for the relevant booking is required no later than 6 weeks prior to departure unless</span></li><li><span class=\"fontstyle2\">otherwise stated on your invoice.</span></li><li><span class=\"fontstyle2\">Some airfares or services must be paid in full at the time of booking.</span></li></ul></span><span class=\"fontstyle0\"><br></span><div><span class=\"fontstyle0\"><b>Cancellation Policy:</b><br><ul><li><span class=\"fontstyle2\">In the event of cancellation of tour / travel services due to any avoidable / unavoidable reason/s</span></li><li><span class=\"fontstyle2\">we must be</span></li><li><span class=\"fontstyle2\">notifed of the same in writing.</span></li><li><span class=\"fontstyle2\">Cancellation charges will be effective from the date we receive advice in</span></li><li><span class=\"fontstyle2\">writing, and cancellation charges would be as follows:</span></li><li><span class=\"fontstyle2\">45 days prior to arrival: 10% of the Tour / service cost</span></li><li><span class=\"fontstyle2\">15 days prior to arrival: 25% of the Tour / service cost</span></li><li><span class=\"fontstyle2\">07 days prior to arrival: 50% of the Tour / service cost</span></li><li><span class=\"fontstyle2\">48 hours prior to arrival OR No Show: No Refund</span></li></ul></span><span class=\"fontstyle0\"><br></span></div><div><span class=\"fontstyle0\"><b>Foreign Exchange:</b><br><ul><li><span class=\"fontstyle2\">Foreign Exchange utilization for the purpose of Land arrangements/ self use will be done from the</span></li><li><span class=\"fontstyle2\">individual BTQ Quota only.</span></li><li><span class=\"fontstyle2\">Payments will be accepted in accordance with the rules and regulations laid down by Reserve</span></li><li><span class=\"fontstyle2\">Bank of</span></li><li><span class=\"fontstyle2\">India.</span></li><li><span class=\"fontstyle2\">You shall be required to provide such KYC documents as may be requested by Travel Tours at the</span></li><li><span class=\"fontstyle2\">time</span></li><li><span class=\"fontstyle2\">of booking/ receiving the booking amounts.</span></li></ul></span><span class=\"fontstyle0\"><br><b>Booking Amendments :</b><br><ul><li><span class=\"fontstyle2\">If you wish to transfer from one trip to another or transfer your booking to a third party you must</span></li><li><span class=\"fontstyle2\">notify</span></li><li><span class=\"fontstyle2\">us at least 40 days prior to the departure date.</span></li><li><span class=\"fontstyle2\">No charges are applied.</span></li></ul></span><span class=\"fontstyle3\"><br><i>Note&nbsp;</i>: This is only a quotation. No booking is made yet. The costing may differ as per availability.</span></div>', 'Active', '2025-04-03 14:57:00', 0),
(6, 1, 'Group Sale', '', '<span class=\"fontstyle0\"><b><br>Booking Amount And Final Payment:</b><br><ul><li><span class=\"fontstyle2\">We require a minimum deposit as booking amounts as per the below chart per person at the time</span></li><li><span class=\"fontstyle2\">of</span></li><li><span class=\"fontstyle2\">booking.</span></li><li><span class=\"fontstyle2\">Your service provider will require amounts towards the bookings which amounts are nonrefundable,</span></li><li><span class=\"fontstyle2\">non-transferable and interest free amounts.</span></li><li><span class=\"fontstyle2\">Final payment for the relevant booking is required no later than 6 weeks prior to departure unless</span></li><li><span class=\"fontstyle2\">otherwise stated on your invoice.</span></li><li><span class=\"fontstyle2\">Some airfares or services must be paid in full at the time of booking.</span></li></ul></span><span class=\"fontstyle0\"><br></span><div><span class=\"fontstyle0\"><b>Cancellation Policy:</b><br><ul><li><span class=\"fontstyle2\">In the event of cancellation of tour / travel services due to any avoidable / unavoidable reason/s</span></li><li><span class=\"fontstyle2\">we must be</span></li><li><span class=\"fontstyle2\">notifed of the same in writing.</span></li><li><span class=\"fontstyle2\">Cancellation charges will be effective from the date we receive advice in</span></li><li><span class=\"fontstyle2\">writing, and cancellation charges would be as follows:</span></li><li><span class=\"fontstyle2\">45 days prior to arrival: 10% of the Tour / service cost</span></li><li><span class=\"fontstyle2\">15 days prior to arrival: 25% of the Tour / service cost</span></li><li><span class=\"fontstyle2\">07 days prior to arrival: 50% of the Tour / service cost</span></li><li><span class=\"fontstyle2\">48 hours prior to arrival OR No Show: No Refund</span></li></ul></span><span class=\"fontstyle0\"><br></span></div><div><span class=\"fontstyle0\"><b>Foreign Exchange:</b><br><ul><li><span class=\"fontstyle2\">Foreign Exchange utilization for the purpose of Land arrangements/ self use will be done from the</span></li><li><span class=\"fontstyle2\">individual BTQ Quota only.</span></li><li><span class=\"fontstyle2\">Payments will be accepted in accordance with the rules and regulations laid down by Reserve</span></li><li><span class=\"fontstyle2\">Bank of</span></li><li><span class=\"fontstyle2\">India.</span></li><li><span class=\"fontstyle2\">You shall be required to provide such KYC documents as may be requested by Travel Tours at the</span></li><li><span class=\"fontstyle2\">time</span></li><li><span class=\"fontstyle2\">of booking/ receiving the booking amounts.</span></li></ul></span><span class=\"fontstyle0\"><br><b>Booking Amendments :</b><br><ul><li><span class=\"fontstyle2\">If you wish to transfer from one trip to another or transfer your booking to a third party you must</span></li><li><span class=\"fontstyle2\">notify</span></li><li><span class=\"fontstyle2\">us at least 40 days prior to the departure date.</span></li><li><span class=\"fontstyle2\">No charges are applied.</span></li></ul></span><span class=\"fontstyle3\"><br><i>Note&nbsp;</i>: This is only a quotation. No booking is made yet. The costing may differ as per availability.</span></div>', 'Active', '2025-04-03 14:57:00', 0),
(7, 1, 'Package Sale', '', '<span class=\"fontstyle0\"><b><br>Booking Amount And Final Payment:</b><br><ul><li><span class=\"fontstyle2\">We require a minimum deposit as booking amounts as per the below chart per person at the time</span></li><li><span class=\"fontstyle2\">of</span></li><li><span class=\"fontstyle2\">booking.</span></li><li><span class=\"fontstyle2\">Your service provider will require amounts towards the bookings which amounts are nonrefundable,</span></li><li><span class=\"fontstyle2\">non-transferable and interest free amounts.</span></li><li><span class=\"fontstyle2\">Final payment for the relevant booking is required no later than 6 weeks prior to departure unless</span></li><li><span class=\"fontstyle2\">otherwise stated on your invoice.</span></li><li><span class=\"fontstyle2\">Some airfares or services must be paid in full at the time of booking.</span></li></ul></span><span class=\"fontstyle0\"><br></span><div><span class=\"fontstyle0\"><b>Cancellation Policy:</b><br><ul><li><span class=\"fontstyle2\">In the event of cancellation of tour / travel services due to any avoidable / unavoidable reason/s</span></li><li><span class=\"fontstyle2\">we must be</span></li><li><span class=\"fontstyle2\">notifed of the same in writing.</span></li><li><span class=\"fontstyle2\">Cancellation charges will be effective from the date we receive advice in</span></li><li><span class=\"fontstyle2\">writing, and cancellation charges would be as follows:</span></li><li><span class=\"fontstyle2\">45 days prior to arrival: 10% of the Tour / service cost</span></li><li><span class=\"fontstyle2\">15 days prior to arrival: 25% of the Tour / service cost</span></li><li><span class=\"fontstyle2\">07 days prior to arrival: 50% of the Tour / service cost</span></li><li><span class=\"fontstyle2\">48 hours prior to arrival OR No Show: No Refund</span></li></ul></span><span class=\"fontstyle0\"><br></span></div><div><span class=\"fontstyle0\"><b>Foreign Exchange:</b><br><ul><li><span class=\"fontstyle2\">Foreign Exchange utilization for the purpose of Land arrangements/ self use will be done from the</span></li><li><span class=\"fontstyle2\">individual BTQ Quota only.</span></li><li><span class=\"fontstyle2\">Payments will be accepted in accordance with the rules and regulations laid down by Reserve</span></li><li><span class=\"fontstyle2\">Bank of</span></li><li><span class=\"fontstyle2\">India.</span></li><li><span class=\"fontstyle2\">You shall be required to provide such KYC documents as may be requested by Travel Tours at the</span></li><li><span class=\"fontstyle2\">time</span></li><li><span class=\"fontstyle2\">of booking/ receiving the booking amounts.</span></li></ul></span><span class=\"fontstyle0\"><br><b>Booking Amendments :</b><br><ul><li><span class=\"fontstyle2\">If you wish to transfer from one trip to another or transfer your booking to a third party you must</span></li><li><span class=\"fontstyle2\">notify</span></li><li><span class=\"fontstyle2\">us at least 40 days prior to the departure date.</span></li><li><span class=\"fontstyle2\">No charges are applied.</span></li></ul></span><span class=\"fontstyle3\"><br><i>Note&nbsp;</i>: This is only a quotation. No booking is made yet. The costing may differ as per availability.</span></div>', 'Active', '2025-04-03 14:58:00', 0),
(8, 1, 'Receipt', '', '<span class=\"fontstyle0\"><ul><li><span class=\"fontstyle2\">If you wish to transfer from one trip to another or transfer your booking.</span></li><li><span class=\"fontstyle2\">us at least 40 days prior to the departure date.</span></li><li><span class=\"fontstyle2\">No charges are applied.</span></li></ul></span>', 'Active', '2025-04-03 14:58:00', 0),
(9, 1, 'Invoice', '', '<ul><li><span class=\"fontstyle2\">If you wish to transfer from one trip to another or transfer your booking.</span></li><li><span class=\"fontstyle2\">us at least 40 days prior to the departure date.</span></li><li><span class=\"fontstyle2\">No charges are applied.</span></li></ul>', 'Active', '2025-04-03 14:58:00', 0),
(10, 1, 'Package Service Voucher', '', '<ul><li><span class=\"fontstyle2\">We require a minimum deposit as booking amounts as per the below chart per person at the time</span></li><li><span class=\"fontstyle2\">of</span></li><li><span class=\"fontstyle2\">booking.</span></li><li><span class=\"fontstyle2\">Your service provider will require amounts towards the bookings which amounts are nonrefundable,</span></li><li><span class=\"fontstyle2\">non-transferable and interest free amounts.</span></li><li><span class=\"fontstyle2\">Final payment for the relevant booking is required no later than 6 weeks prior to departure unless</span></li><li><span class=\"fontstyle2\">otherwise stated on your invoice.</span></li></ul>', 'Active', '2025-04-03 14:59:00', 0),
(11, 1, 'Hotel Service Voucher', '', '<ul><li><span class=\"fontstyle2\">We require a minimum deposit as booking amounts as per the below chart per person at the time</span></li><li><span class=\"fontstyle2\">of</span></li><li><span class=\"fontstyle2\">booking.</span></li><li><span class=\"fontstyle2\">Your service provider will require amounts towards the bookings which amounts are nonrefundable,</span></li><li><span class=\"fontstyle2\">non-transferable and interest free amounts.</span></li><li><span class=\"fontstyle2\">Final payment for the relevant booking is required no later than 6 weeks prior to departure unless</span></li><li><span class=\"fontstyle2\">otherwise stated on your invoice.</span></li></ul>', 'Active', '2025-04-03 14:59:00', 0),
(12, 1, 'Flight E-Ticket', '', '<ul><li><span class=\"fontstyle2\">We require a minimum deposit as booking amounts as per the below chart per person at the time</span></li><li><span class=\"fontstyle2\">of</span></li><li><span class=\"fontstyle2\">booking.</span></li><li><span class=\"fontstyle2\">Your service provider will require amounts towards the bookings which amounts are nonrefundable,</span></li><li><span class=\"fontstyle2\">non-transferable and interest free amounts.</span></li><li><span class=\"fontstyle2\">Final payment for the relevant booking is required no later than 6 weeks prior to departure unless</span></li><li><span class=\"fontstyle2\">otherwise stated on your invoice.</span></li></ul>', 'Active', '2025-04-03 14:59:00', 0),
(13, 1, 'B2B Quotation', '', '<ul><li><span class=\"fontstyle2\">We require a minimum deposit as booking amounts as per the below chart per person at the time</span></li><li><span class=\"fontstyle2\">of</span></li><li><span class=\"fontstyle2\">booking.</span></li><li><span class=\"fontstyle2\">Your service provider will require amounts towards the bookings which amounts are nonrefundable,</span></li><li><span class=\"fontstyle2\">non-transferable and interest free amounts.</span></li><li><span class=\"fontstyle2\">Final payment for the relevant booking is required no later than 6 weeks prior to departure unless</span></li><li><span class=\"fontstyle2\">otherwise stated on your invoice.</span></li></ul>', 'Active', '2025-04-03 14:59:00', 0),
(14, 1, 'Activity Service Voucher', '', '<ul><li><span class=\"fontstyle2\">We require a minimum deposit as booking amounts as per the below chart per person at the time</span></li><li><span class=\"fontstyle2\">of</span></li><li><span class=\"fontstyle2\">booking.</span></li><li><span class=\"fontstyle2\">Your service provider will require amounts towards the bookings which amounts are nonrefundable,</span></li><li><span class=\"fontstyle2\">non-transferable and interest free amounts.</span></li><li><span class=\"fontstyle2\">Final payment for the relevant booking is required no later than 6 weeks prior to departure unless</span></li><li><span class=\"fontstyle2\">otherwise stated on your invoice.</span></li></ul>', 'Active', '2025-04-03 15:00:00', 0),
(15, 1, 'Transport Service Voucher', '', '<ul><li><span class=\"fontstyle2\">We require a minimum deposit as booking amounts as per the below chart per person at the time</span></li><li><span class=\"fontstyle2\">of</span></li><li><span class=\"fontstyle2\">booking.</span></li><li><span class=\"fontstyle2\">Your service provider will require amounts towards the bookings which amounts are nonrefundable,</span></li><li><span class=\"fontstyle2\">non-transferable and interest free amounts.</span></li><li><span class=\"fontstyle2\">Final payment for the relevant booking is required no later than 6 weeks prior to departure unless</span></li><li><span class=\"fontstyle2\">Otherwise stated on your invoice.</span></li></ul>', 'Active', '2025-04-03 15:00:00', 0);

-- --------------------------------------------------------

--
-- Table structure for table `ticket_master`
--

CREATE TABLE `ticket_master` (
  `ticket_id` int(11) NOT NULL,
  `ticket_reissue` tinyint(1) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `branch_admin_id` int(11) NOT NULL,
  `financial_year_id` int(11) NOT NULL,
  `tour_type` varchar(100) NOT NULL,
  `due_date` date NOT NULL,
  `adults` varchar(100) NOT NULL,
  `childrens` varchar(100) NOT NULL,
  `infant` varchar(100) NOT NULL,
  `adult_fair` decimal(50,2) NOT NULL,
  `children_fair` decimal(50,2) NOT NULL,
  `infant_fair` decimal(50,2) NOT NULL,
  `basic_cost` decimal(50,2) NOT NULL,
  `markup_show` decimal(50,2) NOT NULL,
  `markup` decimal(50,2) NOT NULL,
  `basic_cost_discount` decimal(50,2) NOT NULL,
  `yq_tax` decimal(50,2) NOT NULL,
  `other_taxes` decimal(50,2) NOT NULL,
  `service_show` decimal(50,2) NOT NULL,
  `service_charge` decimal(50,2) NOT NULL,
  `service_tax_subtotal` varchar(100) NOT NULL,
  `service_tax_markup` varchar(100) NOT NULL,
  `tds` decimal(50,2) NOT NULL,
  `ticket_total_cost` decimal(50,2) NOT NULL,
  `cancel_amount` decimal(50,2) NOT NULL,
  `total_refund_amount` decimal(50,2) NOT NULL,
  `created_at` datetime NOT NULL,
  `emp_id` int(11) NOT NULL,
  `reflections` text NOT NULL,
  `bsm_values` text NOT NULL,
  `roundoff` decimal(50,2) NOT NULL,
  `canc_policy` text NOT NULL,
  `guest_name` varchar(100) NOT NULL,
  `invoice_pr_id` int(11) NOT NULL,
  `cancel_flag` int(11) NOT NULL,
  `delete_status` int(11) NOT NULL,
  `cancel_type` int(11) NOT NULL,
  `cancel_estimate` text NOT NULL,
  `tax_value` varchar(50) NOT NULL,
  `tax_amount` varchar(50) NOT NULL,
  `cancel_amount_exc` decimal(50,2) NOT NULL,
  `currency_code` varchar(255) NOT NULL,
  `quotation_id` varchar(255) NOT NULL,
  `enq_id` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ticket_master_airfile`
--

CREATE TABLE `ticket_master_airfile` (
  `ticket_airfile_id` int(11) NOT NULL,
  `total_cost` decimal(50,2) NOT NULL,
  `basic_cost` decimal(50,2) NOT NULL,
  `yq_tax` decimal(50,2) NOT NULL,
  `other_taxes` decimal(50,2) NOT NULL,
  `issue_date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ticket_master_entries`
--

CREATE TABLE `ticket_master_entries` (
  `entry_id` int(11) NOT NULL,
  `ticket_id` int(11) NOT NULL,
  `first_name` varchar(300) NOT NULL,
  `middle_name` varchar(300) NOT NULL,
  `last_name` varchar(300) NOT NULL,
  `birth_date` date NOT NULL,
  `adolescence` varchar(300) NOT NULL,
  `ticket_no` varchar(300) NOT NULL,
  `baggage_info` varchar(100) NOT NULL,
  `gds_pnr` varchar(300) NOT NULL,
  `main_ticket` varchar(300) NOT NULL,
  `passport_no` varchar(500) NOT NULL,
  `passport_issue_date` date NOT NULL,
  `passport_expiry_date` date NOT NULL,
  `id_proof_url` text NOT NULL,
  `pan_card_url` text NOT NULL,
  `status` varchar(100) NOT NULL,
  `seat_no` varchar(300) NOT NULL,
  `meal_plan` varchar(400) NOT NULL,
  `type_of_tour` varchar(30) NOT NULL,
  `pan_card_url3` text NOT NULL,
  `pan_card_url4` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ticket_master_entries_airfile`
--

CREATE TABLE `ticket_master_entries_airfile` (
  `entry_id` int(11) NOT NULL,
  `ticket_airfile_id` int(11) NOT NULL,
  `gds_pnr` varchar(100) NOT NULL,
  `first_name` varchar(300) NOT NULL,
  `middle_name` varchar(300) NOT NULL,
  `last_name` varchar(300) NOT NULL,
  `adolescence` varchar(300) NOT NULL,
  `ticket_no` varchar(300) NOT NULL,
  `cticket_no` varchar(300) NOT NULL,
  `status` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ticket_master_upload_entries`
--

CREATE TABLE `ticket_master_upload_entries` (
  `entry_id` int(11) NOT NULL,
  `ticket_id` int(11) NOT NULL,
  `ticket_url` text NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ticket_payment_master`
--

CREATE TABLE `ticket_payment_master` (
  `payment_id` int(11) NOT NULL,
  `branch_admin_id` int(11) NOT NULL,
  `ticket_id` int(11) NOT NULL,
  `financial_year_id` int(11) NOT NULL,
  `payment_date` date NOT NULL,
  `payment_amount` decimal(50,2) NOT NULL,
  `payment_mode` varchar(200) NOT NULL,
  `bank_name` varchar(300) NOT NULL,
  `transaction_id` varchar(400) NOT NULL,
  `bank_id` int(11) NOT NULL,
  `clearance_status` varchar(100) NOT NULL,
  `credit_charges` decimal(50,2) NOT NULL,
  `credit_card_details` varchar(200) NOT NULL,
  `status` varchar(10) NOT NULL,
  `delete_status` int(11) NOT NULL,
  `currency_code` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ticket_refund_entries`
--

CREATE TABLE `ticket_refund_entries` (
  `id` int(11) NOT NULL,
  `refund_id` int(11) NOT NULL,
  `entry_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ticket_refund_master`
--

CREATE TABLE `ticket_refund_master` (
  `refund_id` int(11) NOT NULL,
  `ticket_id` int(11) NOT NULL,
  `financial_year_id` int(11) NOT NULL,
  `refund_amount` decimal(50,2) NOT NULL,
  `refund_date` date NOT NULL,
  `refund_mode` varchar(200) NOT NULL,
  `bank_name` varchar(300) NOT NULL,
  `transaction_id` varchar(300) NOT NULL,
  `bank_id` int(11) NOT NULL,
  `clearance_status` varchar(100) NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ticket_trip_entries`
--

CREATE TABLE `ticket_trip_entries` (
  `entry_id` int(11) NOT NULL,
  `ticket_id` int(11) NOT NULL,
  `airline_id` int(11) NOT NULL,
  `departure_datetime` datetime NOT NULL,
  `arrival_datetime` datetime NOT NULL,
  `airlines_name` varchar(100) NOT NULL,
  `class` varchar(100) NOT NULL,
  `flight_class` varchar(5) NOT NULL,
  `flight_no` varchar(100) NOT NULL,
  `airlin_pnr` varchar(100) NOT NULL,
  `from_city` int(11) NOT NULL,
  `to_city` int(11) NOT NULL,
  `departure_city` varchar(100) NOT NULL,
  `arrival_city` varchar(100) NOT NULL,
  `meal_plan` text NOT NULL,
  `luggage` text NOT NULL,
  `special_note` text NOT NULL,
  `arrival_terminal` varchar(200) NOT NULL,
  `departure_terminal` varchar(200) NOT NULL,
  `sub_category` varchar(100) NOT NULL,
  `no_of_pieces` varchar(100) NOT NULL,
  `aircraft_type` varchar(100) NOT NULL,
  `operating_carrier` varchar(100) NOT NULL,
  `frequent_flyer` varchar(100) NOT NULL,
  `ticket_status` varchar(100) NOT NULL,
  `basic_fare` decimal(50,2) NOT NULL,
  `passenger_id` int(11) NOT NULL,
  `flight_duration` varchar(100) NOT NULL,
  `layover_time` varchar(50) NOT NULL,
  `refund_type` varchar(20) NOT NULL,
  `status` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ticket_trip_entries_airfile`
--

CREATE TABLE `ticket_trip_entries_airfile` (
  `entry_id` int(11) NOT NULL,
  `ticket_airfile_id` int(11) NOT NULL,
  `departure_datetime` datetime NOT NULL,
  `arrival_datetime` datetime NOT NULL,
  `airlines_name` varchar(100) NOT NULL,
  `class` varchar(100) NOT NULL,
  `flight_no` varchar(100) NOT NULL,
  `from_city` int(11) NOT NULL,
  `to_city` int(11) NOT NULL,
  `departure_city` varchar(100) NOT NULL,
  `arrival_city` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `ticket_vendor`
--

CREATE TABLE `ticket_vendor` (
  `vendor_id` int(11) NOT NULL,
  `state_id` int(11) NOT NULL,
  `vendor_name` varchar(300) NOT NULL,
  `email_id` text NOT NULL,
  `contact_person_name` varchar(200) NOT NULL,
  `immergency_contact_no` varchar(200) NOT NULL,
  `mobile_no` text NOT NULL,
  `landline_no` varchar(200) NOT NULL,
  `address` text NOT NULL,
  `opening_balance` decimal(50,2) NOT NULL,
  `active_flag` varchar(100) NOT NULL,
  `website` varchar(200) NOT NULL,
  `bank_name` varchar(200) NOT NULL,
  `account_name` varchar(200) NOT NULL,
  `account_no` varchar(200) NOT NULL,
  `branch` varchar(200) NOT NULL,
  `ifsc_code` varchar(200) NOT NULL,
  `service_tax_no` varchar(200) NOT NULL,
  `created_at` datetime NOT NULL,
  `side` varchar(6) NOT NULL,
  `pan_no` varchar(200) NOT NULL,
  `as_of_date` int(11) NOT NULL,
  `pan_upload_url` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tourism_attractions`
--

CREATE TABLE `tourism_attractions` (
  `attr_id` int(11) NOT NULL,
  `country_id` int(11) NOT NULL,
  `tourist_place` varchar(200) NOT NULL,
  `description` text NOT NULL,
  `image_path` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tourwise_traveler_details`
--

CREATE TABLE `tourwise_traveler_details` (
  `id` int(11) NOT NULL,
  `traveler_group_id` int(11) NOT NULL,
  `tour_id` int(11) NOT NULL,
  `tour_group_id` varchar(20) NOT NULL,
  `emp_id` int(11) NOT NULL,
  `branch_admin_id` int(11) NOT NULL,
  `financial_year_id` int(11) NOT NULL,
  `taxation_type` varchar(100) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `relative_honorofic` varchar(20) NOT NULL,
  `relative_name` varchar(100) NOT NULL,
  `relative_relation` varchar(40) NOT NULL,
  `relative_mobile_no` varchar(30) NOT NULL,
  `s_single_bed_room` int(11) NOT NULL,
  `s_double_bed_room` varchar(50) NOT NULL,
  `s_extra_bed` varchar(50) NOT NULL,
  `s_on_floor` varchar(50) NOT NULL,
  `train_expense` decimal(50,2) NOT NULL,
  `train_service_charge` decimal(50,2) NOT NULL,
  `train_taxation_id` int(11) NOT NULL,
  `train_service_tax` decimal(50,2) NOT NULL,
  `train_service_tax_subtotal` decimal(50,2) NOT NULL,
  `total_train_expense` decimal(50,2) NOT NULL,
  `plane_expense` decimal(50,2) NOT NULL,
  `plane_service_charge` decimal(50,2) NOT NULL,
  `plane_taxation_id` varchar(100) NOT NULL,
  `plane_service_tax` decimal(50,2) NOT NULL,
  `plane_service_tax_subtotal` decimal(50,2) NOT NULL,
  `total_plane_expense` decimal(50,2) NOT NULL,
  `cruise_expense` decimal(50,2) NOT NULL,
  `cruise_service_charge` decimal(50,2) NOT NULL,
  `cruise_taxation_id` int(11) NOT NULL,
  `cruise_service_tax` decimal(50,2) NOT NULL,
  `cruise_service_tax_subtotal` decimal(50,2) NOT NULL,
  `total_cruise_expense` decimal(50,2) NOT NULL,
  `total_travel_expense` decimal(50,2) NOT NULL,
  `visa_country_name` varchar(200) NOT NULL,
  `visa_amount` decimal(50,2) NOT NULL,
  `visa_service_charge` decimal(50,2) NOT NULL,
  `visa_taxation_id` int(11) NOT NULL,
  `visa_service_tax` decimal(50,2) NOT NULL,
  `visa_service_tax_subtotal` decimal(50,2) NOT NULL,
  `visa_total_amount` decimal(50,2) NOT NULL,
  `insuarance_company_name` varchar(200) NOT NULL,
  `insuarance_amount` decimal(50,2) NOT NULL,
  `insuarance_service_charge` decimal(50,2) NOT NULL,
  `insuarance_taxation_id` int(11) NOT NULL,
  `insuarance_service_tax` decimal(50,2) NOT NULL,
  `insuarance_service_tax_subtotal` decimal(50,2) NOT NULL,
  `insuarance_total_amount` decimal(50,2) NOT NULL,
  `train_upload_ticket` varchar(300) NOT NULL,
  `plane_upload_ticket` varchar(300) NOT NULL,
  `cruise_upload_ticket` varchar(200) NOT NULL,
  `adult_expense` decimal(50,2) NOT NULL,
  `child_with_bed` decimal(50,2) NOT NULL,
  `child_without_bed` decimal(50,2) NOT NULL,
  `children_expense` decimal(50,2) NOT NULL,
  `infant_expense` decimal(50,2) NOT NULL,
  `tour_fee` decimal(50,2) NOT NULL,
  `repeater_discount` decimal(50,2) NOT NULL,
  `adjustment_discount` decimal(50,2) NOT NULL,
  `tour_fee_subtotal_1` decimal(50,2) NOT NULL,
  `tour_taxation_id` int(11) NOT NULL,
  `service_tax_per` decimal(50,2) NOT NULL,
  `service_tax` text NOT NULL,
  `tour_fee_subtotal_2` decimal(50,2) NOT NULL,
  `net_total` decimal(50,2) NOT NULL,
  `form_date` varchar(20) NOT NULL,
  `current_booked_seats` varchar(400) NOT NULL,
  `special_request` varchar(600) NOT NULL,
  `balance_due_date` varchar(50) NOT NULL,
  `tour_group_status` varchar(30) NOT NULL,
  `unique_timestamp` varchar(600) NOT NULL,
  `reflections` text NOT NULL,
  `basic_amount` decimal(50,2) NOT NULL,
  `roundoff` decimal(50,2) NOT NULL,
  `bsm_values` text NOT NULL,
  `total_discount` decimal(50,2) NOT NULL,
  `currency_code` int(11) NOT NULL,
  `tcs_tax` decimal(50,2) NOT NULL,
  `tcs_per` decimal(50,2) NOT NULL,
  `invoice_pr_id` int(11) NOT NULL,
  `delete_status` int(11) NOT NULL,
  `single_person` int(11) NOT NULL,
  `single_person_cost` decimal(50,2) NOT NULL,
  `enq_id` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tour_budget_entities`
--

CREATE TABLE `tour_budget_entities` (
  `entity_id` int(11) NOT NULL,
  `budget_type_id` int(11) NOT NULL,
  `entity_name` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tour_budget_type`
--

CREATE TABLE `tour_budget_type` (
  `budget_type_id` int(11) NOT NULL,
  `budget_type` varchar(200) NOT NULL,
  `tour_type` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `tour_budget_type`
--

INSERT INTO `tour_budget_type` (`budget_type_id`, `budget_type`, `tour_type`) VALUES
(1, 'Domestic', 'Group Tour'),
(2, 'International', 'Group Tour'),
(3, 'Domestic', 'Package Tour'),
(4, 'International', 'Package Tour');

-- --------------------------------------------------------

--
-- Table structure for table `tour_city_names`
--

CREATE TABLE `tour_city_names` (
  `id` int(11) NOT NULL,
  `tour_id` int(11) NOT NULL,
  `city_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tour_groups`
--

CREATE TABLE `tour_groups` (
  `group_id` int(11) NOT NULL,
  `tour_id` int(11) NOT NULL,
  `from_date` date NOT NULL,
  `to_date` date NOT NULL,
  `capacity` varchar(100) NOT NULL,
  `feedback_mail_status` varchar(100) NOT NULL,
  `status` varchar(40) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tour_master`
--

CREATE TABLE `tour_master` (
  `tour_id` int(11) NOT NULL,
  `tour_name` varchar(100) NOT NULL,
  `seo_slug` varchar(255) NOT NULL,
  `tour_type` varchar(50) NOT NULL,
  `tour_note` text NOT NULL,
  `tour_days` varchar(10) NOT NULL,
  `adult_cost` decimal(50,2) NOT NULL,
  `child_with_cost` decimal(50,2) NOT NULL,
  `child_without_cost` decimal(50,2) NOT NULL,
  `children_cost` decimal(50,2) NOT NULL,
  `infant_cost` decimal(50,2) NOT NULL,
  `with_bed_cost` decimal(50,2) NOT NULL,
  `single_person_cost` decimal(50,2) NOT NULL,
  `visa_country_name` varchar(200) NOT NULL,
  `company_name` varchar(200) NOT NULL,
  `active_flag` varchar(200) NOT NULL,
  `adnary_url` varchar(200) NOT NULL,
  `inclusions` text NOT NULL,
  `exclusions` text NOT NULL,
  `pdf_url` varchar(200) NOT NULL,
  `dest_id` int(11) NOT NULL,
  `dest_image` int(11) NOT NULL,
  `flight_cost` decimal(50,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `tour_theme`
--

CREATE TABLE `tour_theme` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `status` varchar(10) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8 COLLATE=utf8_unicode_ci;

-- --------------------------------------------------------

--
-- Table structure for table `to_do_entries`
--

CREATE TABLE `to_do_entries` (
  `id` int(11) NOT NULL,
  `entity_id` int(11) NOT NULL,
  `entity_name` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `to_do_entries`
--

INSERT INTO `to_do_entries` (`id`, `entity_id`, `entity_name`) VALUES
(1, 1, 'Flight/Train Ticket Purchase'),
(2, 1, 'Hotels Purchase and Confirmation'),
(3, 1, 'Activity Purchase and Confirmation'),
(4, 1, 'Transport Purchase and Confirmation'),
(5, 1, 'Service Vouchers handover'),
(6, 1, 'Travel Ticket Handover'),
(7, 1, 'Activity Ticket Handover'),
(8, 1, 'Happy Journey Wishes'),
(9, 1, 'Driver Assigned'),
(10, 1, 'Driver Contact Details shared'),
(11, 2, 'Flight/Train Ticket Purchase'),
(12, 2, 'Hotels Purchase and Confirmation'),
(13, 2, 'Activity Purchase and Confirmation'),
(14, 2, 'Transport Purchase and Confirmation'),
(15, 2, 'Service Vouchers handover'),
(16, 2, 'Travel Ticket Handover'),
(17, 2, 'Activity Ticket Handover'),
(18, 2, 'Happy Journey Wishes'),
(19, 2, 'Driver Assigned'),
(20, 2, 'Driver Contact Details shared'),
(21, 3, 'Flight/Train Ticket Purchase'),
(22, 3, 'Hotels Purchase and Confirmation'),
(23, 3, 'Activity Purchase and Confirmation'),
(24, 3, 'Transport Purchase and Confirmation'),
(25, 3, 'Service Vouchers handover'),
(26, 3, 'Travel Ticket Handover'),
(27, 3, 'Activity Ticket Handover'),
(28, 3, 'Happy Journey Wishes'),
(29, 3, 'Driver Assigned'),
(30, 3, 'Driver Contact Details shared'),
(31, 4, 'Flight/Train Ticket Purchase'),
(32, 4, 'Hotels Purchase and Confirmation'),
(33, 4, 'Activity Purchase and Confirmation'),
(34, 4, 'Transport Purchase and Confirmation'),
(35, 4, 'Service Vouchers handover'),
(36, 4, 'Travel Ticket Handover'),
(37, 4, 'Activity Ticket Handover'),
(38, 4, 'Happy Journey Wishes'),
(39, 4, 'Driver Assigned'),
(40, 4, 'Driver Contact Details shared'),
(41, 5, 'Flight/Train Ticket Purchase'),
(42, 5, 'Hotels Purchase and Confirmation'),
(43, 5, 'Activity Purchase and Confirmation'),
(44, 5, 'Transport Purchase and Confirmation'),
(45, 5, 'Service Vouchers handover'),
(46, 5, 'Travel Ticket Handover'),
(47, 5, 'Activity Ticket Handover'),
(48, 5, 'Happy Journey Wishes'),
(49, 5, 'Driver Assigned'),
(50, 5, 'Driver Contact Details shared'),
(51, 6, 'Flight/Train Ticket Purchase'),
(52, 6, 'Hotels Purchase and Confirmation'),
(53, 6, 'Activity Purchase and Confirmation'),
(54, 6, 'Transport Purchase and Confirmation'),
(55, 6, 'Service Vouchers handover'),
(56, 6, 'Travel Ticket Handover'),
(57, 6, 'Activity Ticket Handover'),
(58, 6, 'Happy Journey Wishes'),
(59, 6, 'Driver Assigned'),
(60, 6, 'Driver Contact Details shared'),
(61, 7, 'Flight/Train Ticket Purchase'),
(62, 7, 'Hotels Purchase and Confirmation'),
(63, 7, 'Activity Purchase and Confirmation'),
(64, 7, 'Transport Purchase and Confirmation'),
(65, 7, 'Service Vouchers handover'),
(66, 7, 'Travel Ticket Handover'),
(67, 7, 'Activity Ticket Handover'),
(68, 7, 'Happy Journey Wishes'),
(69, 7, 'Driver Assigned'),
(70, 7, 'Driver Contact Details shared'),
(71, 8, 'Flight/Train Ticket Purchase'),
(72, 8, 'Hotels Purchase and Confirmation'),
(73, 8, 'Activity Purchase and Confirmation'),
(74, 8, 'Transport Purchase and Confirmation'),
(75, 8, 'Service Vouchers handover'),
(76, 8, 'Travel Ticket Handover'),
(77, 8, 'Activity Ticket Handover'),
(78, 8, 'Happy Journey Wishes'),
(79, 8, 'Driver Assigned'),
(80, 8, 'Driver Contact Details shared'),
(81, 9, 'Flight/Train Ticket Purchase'),
(82, 9, 'Hotels Purchase and Confirmation'),
(83, 9, 'Activity Purchase and Confirmation'),
(84, 9, 'Transport Purchase and Confirmation'),
(85, 9, 'Service Vouchers handover'),
(86, 9, 'Travel Ticket Handover'),
(87, 9, 'Activity Ticket Handover'),
(88, 9, 'Happy Journey Wishes'),
(89, 9, 'Driver Assigned'),
(90, 9, 'Driver Contact Details shared'),
(91, 10, 'Flight/Train Ticket Purchase'),
(92, 10, 'Hotels Purchase and Confirmation'),
(93, 10, 'Activity Purchase and Confirmation'),
(94, 10, 'Transport Purchase and Confirmation'),
(95, 10, 'Service Vouchers handover'),
(96, 10, 'Travel Ticket Handover'),
(97, 10, 'Activity Ticket Handover'),
(98, 10, 'Happy Journey Wishes'),
(99, 10, 'Driver Assigned'),
(100, 10, 'Driver Contact Details shared'),
(101, 11, 'Visa Document Collect'),
(102, 11, 'Visa Document Processing'),
(103, 11, 'Visa Approve'),
(104, 11, 'Flight/Train Ticket Purchase'),
(105, 11, 'Hotels Purchase and Confirmation'),
(106, 11, 'Activity Purchase and Confirmation'),
(107, 11, 'Transport Purchase and Confirmation'),
(108, 11, 'Service Vouchers handover'),
(109, 11, 'Travel Ticket Handover'),
(110, 11, 'Activity Ticket Handover'),
(111, 11, 'Happy Journey Wishes'),
(112, 11, 'Driver Assigned'),
(113, 11, 'Driver Contact Details shared'),
(114, 12, 'Flight/Train Ticket Purchase'),
(115, 12, 'Hotels Purchase and Confirmation'),
(116, 12, 'Activity Purchase and Confirmation'),
(117, 12, 'Transport Purchase and Confirmation'),
(118, 12, 'Service Vouchers handover'),
(119, 12, 'Travel Ticket Handover'),
(120, 12, 'Activity Ticket Handover'),
(121, 12, 'Happy Journey Wishes'),
(122, 12, 'Driver Assigned'),
(123, 12, 'Driver Contact Details shared'),
(124, 13, 'Flight/Train Ticket Purchase'),
(125, 13, 'Hotels Purchase and Confirmation'),
(126, 13, 'Activity Purchase and Confirmation'),
(127, 13, 'Transport Purchase and Confirmation'),
(128, 13, 'Service Vouchers handover'),
(129, 13, 'Travel Ticket Handover'),
(130, 13, 'Activity Ticket Handover'),
(131, 13, 'Happy Journey Wishes'),
(132, 13, 'Driver Assigned'),
(133, 13, 'Driver Contact Details shared'),
(134, 14, 'Flight/Train Ticket Purchase'),
(135, 14, 'Hotels Purchase and Confirmation'),
(136, 14, 'Activity Purchase and Confirmation'),
(137, 14, 'Transport Purchase and Confirmation'),
(138, 14, 'Service Vouchers handover'),
(139, 14, 'Travel Ticket Handover'),
(140, 14, 'Activity Ticket Handover'),
(141, 14, 'Happy Journey Wishes'),
(142, 14, 'Driver Assigned'),
(143, 14, 'Driver Contact Details shared'),
(144, 15, 'Visa Document Collect'),
(145, 15, 'Visa Document Processing'),
(146, 15, 'Visa Approve'),
(147, 15, 'Flight/Train Ticket Purchase'),
(148, 15, 'Hotels Purchase and Confirmation'),
(149, 15, 'Activity Purchase and Confirmation'),
(150, 15, 'Transport Purchase and Confirmation'),
(151, 15, 'Service Vouchers handover'),
(152, 15, 'Travel Ticket Handover'),
(153, 15, 'Activity Ticket Handover'),
(154, 15, 'Happy Journey Wishes'),
(155, 15, 'Driver Assigned'),
(156, 15, 'Driver Contact Details shared'),
(157, 16, 'Flight/Train Ticket Purchase'),
(158, 16, 'Hotels Purchase and Confirmation'),
(159, 16, 'Activity Purchase and Confirmation'),
(160, 16, 'Transport Purchase and Confirmation'),
(161, 16, 'Service Vouchers handover'),
(162, 16, 'Travel Ticket Handover'),
(163, 16, 'Activity Ticket Handover'),
(164, 16, 'Happy Journey Wishes'),
(165, 16, 'Driver Assigned'),
(166, 16, 'Driver Contact Details shared'),
(167, 17, 'Visa Document Collect'),
(168, 17, 'Visa Document Processing'),
(169, 17, 'Visa Approve'),
(170, 17, 'Flight/Train Ticket Purchase'),
(171, 17, 'Hotels Purchase and Confirmation'),
(172, 17, 'Activity Purchase and Confirmation'),
(173, 17, 'Transport Purchase and Confirmation'),
(174, 17, 'Service Vouchers handover'),
(175, 17, 'Travel Ticket Handover'),
(176, 17, 'Activity Ticket Handover'),
(177, 17, 'Happy Journey Wishes'),
(178, 17, 'Driver Assigned'),
(179, 17, 'Driver Contact Details shared'),
(180, 18, 'Visa Document Collect'),
(181, 18, 'Visa Document Processing'),
(182, 18, 'Visa Approve'),
(183, 18, 'Flight/Train Ticket Purchase'),
(184, 18, 'Hotels Purchase and Confirmation'),
(185, 18, 'Activity Purchase and Confirmation'),
(186, 18, 'Transport Purchase and Confirmation'),
(187, 18, 'Service Vouchers handover'),
(188, 18, 'Travel Ticket Handover'),
(189, 18, 'Activity Ticket Handover'),
(190, 18, 'Happy Journey Wishes'),
(191, 18, 'Driver Assigned'),
(192, 18, 'Driver Contact Details shared'),
(193, 19, 'Flight/Train Ticket Purchase'),
(194, 19, 'Hotels Purchase and Confirmation'),
(195, 19, 'Activity Purchase and Confirmation'),
(196, 19, 'Transport Purchase and Confirmation'),
(197, 19, 'Service Vouchers handover'),
(198, 19, 'Travel Ticket Handover'),
(199, 19, 'Activity Ticket Handover'),
(200, 19, 'Happy Journey Wishes'),
(201, 19, 'Driver Assigned'),
(202, 19, 'Driver Contact Details shared'),
(203, 20, 'Flight/Train Ticket Purchase'),
(204, 20, 'Hotels Purchase and Confirmation'),
(205, 20, 'Activity Purchase and Confirmation'),
(206, 20, 'Transport Purchase and Confirmation'),
(207, 20, 'Service Vouchers handover'),
(208, 20, 'Travel Ticket Handover'),
(209, 20, 'Activity Ticket Handover'),
(210, 20, 'Happy Journey Wishes'),
(211, 20, 'Driver Assigned'),
(212, 20, 'Driver Contact Details shared'),
(213, 21, 'Visa Document Collect'),
(214, 21, 'Visa Document Processing'),
(215, 21, 'Visa Approve'),
(216, 21, 'Flight/Train Ticket Purchase'),
(217, 21, 'Hotels Purchase and Confirmation'),
(218, 21, 'Activity Purchase and Confirmation'),
(219, 21, 'Transport Purchase and Confirmation'),
(220, 21, 'Service Vouchers handover'),
(221, 21, 'Travel Ticket Handover'),
(222, 21, 'Activity Ticket Handover'),
(223, 21, 'Happy Journey Wishes'),
(224, 21, 'Driver Assigned'),
(225, 21, 'Driver Contact Details shared'),
(226, 22, 'Flight/Train Ticket Purchase'),
(227, 22, 'Hotels Purchase and Confirmation'),
(228, 22, 'Activity Purchase and Confirmation'),
(229, 22, 'Transport Purchase and Confirmation'),
(230, 22, 'Service Vouchers handover'),
(231, 22, 'Travel Ticket Handover'),
(232, 22, 'Activity Ticket Handover'),
(233, 22, 'Happy Journey Wishes'),
(234, 22, 'Driver Assigned'),
(235, 22, 'Driver Contact Details shared'),
(236, 23, 'Flight/Train Ticket Purchase'),
(237, 23, 'Hotels Purchase and Confirmation'),
(238, 23, 'Activity Purchase and Confirmation'),
(239, 23, 'Transport Purchase and Confirmation'),
(240, 23, 'Service Vouchers handover'),
(241, 23, 'Travel Ticket Handover'),
(242, 23, 'Activity Ticket Handover'),
(243, 23, 'Happy Journey Wishes'),
(244, 23, 'Driver Assigned'),
(245, 23, 'Driver Contact Details shared'),
(246, 24, 'Visa Document Collect'),
(247, 24, 'Visa Document Processing'),
(248, 24, 'Visa Approve'),
(249, 24, 'Flight/Train Ticket Purchase'),
(250, 24, 'Hotels Purchase and Confirmation'),
(251, 24, 'Activity Purchase and Confirmation'),
(252, 24, 'Transport Purchase and Confirmation'),
(253, 24, 'Service Vouchers handover'),
(254, 24, 'Travel Ticket Handover'),
(255, 24, 'Activity Ticket Handover'),
(256, 24, 'Happy Journey Wishes'),
(257, 24, 'Driver Assigned'),
(258, 24, 'Driver Contact Details shared'),
(259, 25, 'Flight/Train Ticket Purchase'),
(260, 25, 'Hotels Purchase and Confirmation'),
(261, 25, 'Activity Purchase and Confirmation'),
(262, 25, 'Transport Purchase and Confirmation'),
(263, 25, 'Service Vouchers handover'),
(264, 25, 'Travel Ticket Handover'),
(265, 25, 'Activity Ticket Handover'),
(266, 25, 'Happy Journey Wishes'),
(267, 25, 'Driver Assigned'),
(268, 25, 'Driver Contact Details shared'),
(269, 26, 'Visa Document Collect'),
(270, 26, 'Visa Document Processing'),
(271, 26, 'Visa Approve'),
(272, 26, 'Flight/Train Ticket Purchase'),
(273, 26, 'Hotels Purchase and Confirmation'),
(274, 26, 'Activity Purchase and Confirmation'),
(275, 26, 'Transport Purchase and Confirmation'),
(276, 26, 'Service Vouchers handover'),
(277, 26, 'Travel Ticket Handover'),
(278, 26, 'Activity Ticket Handover'),
(279, 26, 'Happy Journey Wishes'),
(280, 26, 'Driver Assigned'),
(281, 26, 'Driver Contact Details shared'),
(282, 27, 'Flight/Train Ticket Purchase'),
(283, 27, 'Hotels Purchase and Confirmation'),
(284, 27, 'Activity Purchase and Confirmation'),
(285, 27, 'Transport Purchase and Confirmation'),
(286, 27, 'Service Vouchers handover'),
(287, 27, 'Travel Ticket Handover'),
(288, 27, 'Activity Ticket Handover'),
(289, 27, 'Happy Journey Wishes'),
(290, 27, 'Driver Assigned'),
(291, 27, 'Driver Contact Details shared'),
(292, 28, 'Visa Document Collect'),
(293, 28, 'Visa Document Processing'),
(294, 28, 'Visa Approve'),
(295, 28, 'Flight/Train Ticket Purchase'),
(296, 28, 'Hotels Purchase and Confirmation'),
(297, 28, 'Activity Purchase and Confirmation'),
(298, 28, 'Transport Purchase and Confirmation'),
(299, 28, 'Service Vouchers handover'),
(300, 28, 'Travel Ticket Handover'),
(301, 28, 'Activity Ticket Handover'),
(302, 28, 'Happy Journey Wishes'),
(303, 28, 'Driver Assigned'),
(304, 28, 'Driver Contact Details shared'),
(305, 29, 'Visa Document Collect'),
(306, 29, 'Visa Document Processing'),
(307, 29, 'Visa Approve'),
(308, 29, 'Flight/Train Ticket Purchase'),
(309, 29, 'Hotels Purchase and Confirmation'),
(310, 29, 'Activity Purchase and Confirmation'),
(311, 29, 'Transport Purchase and Confirmation'),
(312, 29, 'Service Vouchers handover'),
(313, 29, 'Travel Ticket Handover'),
(314, 29, 'Activity Ticket Handover'),
(315, 29, 'Happy Journey Wishes'),
(316, 29, 'Driver Assigned'),
(317, 29, 'Driver Contact Details shared'),
(318, 30, 'Flight/Train Ticket Purchase'),
(319, 30, 'Hotels Purchase and Confirmation'),
(320, 30, 'Activity Purchase and Confirmation'),
(321, 30, 'Transport Purchase and Confirmation'),
(322, 30, 'Service Vouchers handover'),
(323, 30, 'Travel Ticket Handover'),
(324, 30, 'Activity Ticket Handover'),
(325, 30, 'Happy Journey Wishes'),
(326, 30, 'Driver Assigned'),
(327, 30, 'Driver Contact Details shared'),
(328, 31, 'Visa Document Collect'),
(329, 31, 'Visa Document Processing'),
(330, 31, 'Visa Approve'),
(331, 31, 'Flight/Train Ticket Purchase'),
(332, 31, 'Hotels Purchase and Confirmation'),
(333, 31, 'Activity Purchase and Confirmation'),
(334, 31, 'Transport Purchase and Confirmation'),
(335, 31, 'Service Vouchers handover'),
(336, 31, 'Travel Ticket Handover'),
(337, 31, 'Activity Ticket Handover'),
(338, 31, 'Happy Journey Wishes'),
(339, 31, 'Driver Assigned'),
(340, 31, 'Driver Contact Details shared'),
(341, 32, 'Visa Document Collect'),
(342, 32, 'Visa Document Processing'),
(343, 32, 'Visa Approve'),
(344, 32, 'Flight/Train Ticket Purchase'),
(345, 32, 'Hotels Purchase and Confirmation'),
(346, 32, 'Activity Purchase and Confirmation'),
(347, 32, 'Transport Purchase and Confirmation'),
(348, 32, 'Service Vouchers handover'),
(349, 32, 'Travel Ticket Handover'),
(350, 32, 'Activity Ticket Handover'),
(351, 32, 'Happy Journey Wishes'),
(352, 32, 'Driver Assigned'),
(353, 32, 'Driver Contact Details shared'),
(354, 33, 'Visa Document Collect'),
(355, 33, 'Visa Document Processing'),
(356, 33, 'Visa Approve'),
(357, 33, 'Flight/Train Ticket Purchase'),
(358, 33, 'Hotels Purchase and Confirmation'),
(359, 33, 'Activity Purchase and Confirmation'),
(360, 33, 'Transport Purchase and Confirmation'),
(361, 33, 'Service Vouchers handover'),
(362, 33, 'Travel Ticket Handover'),
(363, 33, 'Activity Ticket Handover'),
(364, 33, 'Happy Journey Wishes'),
(365, 33, 'Driver Assigned'),
(366, 33, 'Driver Contact Details shared'),
(367, 34, 'Visa Document Collect'),
(368, 34, 'Visa Document Processing'),
(369, 34, 'Visa Approve'),
(370, 34, 'Flight/Train Ticket Purchase'),
(371, 34, 'Hotels Purchase and Confirmation'),
(372, 34, 'Activity Purchase and Confirmation'),
(373, 34, 'Transport Purchase and Confirmation'),
(374, 34, 'Service Vouchers handover'),
(375, 34, 'Travel Ticket Handover'),
(376, 34, 'Activity Ticket Handover'),
(377, 34, 'Happy Journey Wishes'),
(378, 34, 'Driver Assigned'),
(379, 34, 'Driver Contact Details shared'),
(380, 35, 'Visa Document Collect'),
(381, 35, 'Visa Document Processing'),
(382, 35, 'Visa Approve'),
(383, 35, 'Flight/Train Ticket Purchase'),
(384, 35, 'Hotels Purchase and Confirmation'),
(385, 35, 'Activity Purchase and Confirmation'),
(386, 35, 'Transport Purchase and Confirmation'),
(387, 35, 'Service Vouchers handover'),
(388, 35, 'Travel Ticket Handover'),
(389, 35, 'Activity Ticket Handover'),
(390, 35, 'Happy Journey Wishes'),
(391, 35, 'Driver Assigned'),
(392, 35, 'Driver Contact Details shared'),
(393, 36, 'Visa Document Collect'),
(394, 36, 'Visa Document Processing'),
(395, 36, 'Visa Approve'),
(396, 36, 'Flight/Train Ticket Purchase'),
(397, 36, 'Hotels Purchase and Confirmation'),
(398, 36, 'Activity Purchase and Confirmation'),
(399, 36, 'Transport Purchase and Confirmation'),
(400, 36, 'Service Vouchers handover'),
(401, 36, 'Travel Ticket Handover'),
(402, 36, 'Activity Ticket Handover'),
(403, 36, 'Happy Journey Wishes'),
(404, 36, 'Driver Assigned'),
(405, 36, 'Driver Contact Details shared'),
(406, 37, 'Visa Document Collect'),
(407, 37, 'Visa Document Processing'),
(408, 37, 'Visa Approve'),
(409, 37, 'Flight/Train Ticket Purchase'),
(410, 37, 'Hotels Purchase and Confirmation'),
(411, 37, 'Activity Purchase and Confirmation'),
(412, 37, 'Transport Purchase and Confirmation'),
(413, 37, 'Service Vouchers handover'),
(414, 37, 'Travel Ticket Handover'),
(415, 37, 'Activity Ticket Handover'),
(416, 37, 'Happy Journey Wishes'),
(417, 37, 'Driver Assigned'),
(418, 37, 'Driver Contact Details shared'),
(419, 38, 'Visa Document Collect'),
(420, 38, 'Visa Document Processing'),
(421, 38, 'Visa Approve'),
(422, 38, 'Flight/Train Ticket Purchase'),
(423, 38, 'Hotels Purchase and Confirmation'),
(424, 38, 'Activity Purchase and Confirmation'),
(425, 38, 'Transport Purchase and Confirmation'),
(426, 38, 'Service Vouchers handover'),
(427, 38, 'Travel Ticket Handover'),
(428, 38, 'Activity Ticket Handover'),
(429, 38, 'Happy Journey Wishes'),
(430, 38, 'Driver Assigned'),
(431, 38, 'Driver Contact Details shared'),
(432, 39, 'Visa Document Collect'),
(433, 39, 'Visa Document Processing'),
(434, 39, 'Visa Approve'),
(435, 39, 'Flight/Train Ticket Purchase'),
(436, 39, 'Hotels Purchase and Confirmation'),
(437, 39, 'Activity Purchase and Confirmation'),
(438, 39, 'Transport Purchase and Confirmation'),
(439, 39, 'Service Vouchers handover'),
(440, 39, 'Travel Ticket Handover'),
(441, 39, 'Activity Ticket Handover'),
(442, 39, 'Happy Journey Wishes'),
(443, 39, 'Driver Assigned'),
(444, 39, 'Driver Contact Details shared'),
(445, 40, 'Flight/Train Ticket Purchase'),
(446, 40, 'Hotels Purchase and Confirmation'),
(447, 40, 'Activity Purchase and Confirmation'),
(448, 40, 'Transport Purchase and Confirmation'),
(449, 40, 'Service Vouchers handover'),
(450, 40, 'Travel Ticket Handover'),
(451, 40, 'Activity Ticket Handover'),
(452, 40, 'Happy Journey Wishes'),
(453, 40, 'Driver Assigned'),
(454, 40, 'Driver Contact Details shared'),
(455, 41, 'Visa Document Collect'),
(456, 41, 'Visa Document Processing'),
(457, 41, 'Visa Approve'),
(458, 41, 'Flight/Train Ticket Purchase'),
(459, 41, 'Hotels Purchase and Confirmation'),
(460, 41, 'Activity Purchase and Confirmation'),
(461, 41, 'Transport Purchase and Confirmation'),
(462, 41, 'Service Vouchers handover'),
(463, 41, 'Travel Ticket Handover'),
(464, 41, 'Activity Ticket Handover'),
(465, 41, 'Happy Journey Wishes'),
(466, 41, 'Driver Assigned'),
(467, 41, 'Driver Contact Details shared'),
(468, 42, 'Visa Document Collect'),
(469, 42, 'Visa Document Processing'),
(470, 42, 'Visa Approve'),
(471, 42, 'Flight/Train Ticket Purchase'),
(472, 42, 'Hotels Purchase and Confirmation'),
(473, 42, 'Activity Purchase and Confirmation'),
(474, 42, 'Transport Purchase and Confirmation'),
(475, 42, 'Service Vouchers handover'),
(476, 42, 'Travel Ticket Handover'),
(477, 42, 'Activity Ticket Handover'),
(478, 42, 'Happy Journey Wishes'),
(479, 42, 'Driver Assigned'),
(480, 42, 'Driver Contact Details shared'),
(481, 43, 'Visa Document Collect'),
(482, 43, 'Visa Document Processing'),
(483, 43, 'Visa Approve'),
(484, 43, 'Flight/Train Ticket Purchase'),
(485, 43, 'Hotels Purchase and Confirmation'),
(486, 43, 'Activity Purchase and Confirmation'),
(487, 43, 'Transport Purchase and Confirmation'),
(488, 43, 'Service Vouchers handover'),
(489, 43, 'Travel Ticket Handover'),
(490, 43, 'Activity Ticket Handover'),
(491, 43, 'Happy Journey Wishes'),
(492, 43, 'Driver Assigned'),
(493, 43, 'Driver Contact Details shared'),
(494, 44, 'Visa Document Collect'),
(495, 44, 'Visa Document Processing'),
(496, 44, 'Visa Approve'),
(497, 44, 'Flight/Train Ticket Purchase'),
(498, 44, 'Hotels Purchase and Confirmation'),
(499, 44, 'Activity Purchase and Confirmation'),
(500, 44, 'Transport Purchase and Confirmation'),
(501, 44, 'Service Vouchers handover'),
(502, 44, 'Travel Ticket Handover'),
(503, 44, 'Activity Ticket Handover'),
(504, 44, 'Happy Journey Wishes'),
(505, 44, 'Driver Assigned'),
(506, 44, 'Driver Contact Details shared'),
(507, 45, 'Visa Document Collect'),
(508, 45, 'Visa Document Processing'),
(509, 45, 'Visa Approve'),
(510, 45, 'Flight/Train Ticket Purchase'),
(511, 45, 'Hotels Purchase and Confirmation'),
(512, 45, 'Activity Purchase and Confirmation'),
(513, 45, 'Transport Purchase and Confirmation'),
(514, 45, 'Service Vouchers handover'),
(515, 45, 'Travel Ticket Handover'),
(516, 45, 'Activity Ticket Handover'),
(517, 45, 'Happy Journey Wishes'),
(518, 45, 'Driver Assigned'),
(519, 45, 'Driver Contact Details shared'),
(520, 46, 'Visa Document Collect'),
(521, 46, 'Visa Document Processing'),
(522, 46, 'Visa Approve'),
(523, 46, 'Flight/Train Ticket Purchase'),
(524, 46, 'Hotels Purchase and Confirmation'),
(525, 46, 'Activity Purchase and Confirmation'),
(526, 46, 'Transport Purchase and Confirmation'),
(527, 46, 'Service Vouchers handover'),
(528, 46, 'Travel Ticket Handover'),
(529, 46, 'Activity Ticket Handover'),
(530, 46, 'Happy Journey Wishes'),
(531, 46, 'Driver Assigned'),
(532, 46, 'Driver Contact Details shared'),
(533, 47, 'Visa Document Collect'),
(534, 47, 'Visa Document Processing'),
(535, 47, 'Visa Approve'),
(536, 47, 'Flight/Train Ticket Purchase'),
(537, 47, 'Hotels Purchase and Confirmation'),
(538, 47, 'Activity Purchase and Confirmation'),
(539, 47, 'Transport Purchase and Confirmation'),
(540, 47, 'Service Vouchers handover'),
(541, 47, 'Travel Ticket Handover'),
(542, 47, 'Activity Ticket Handover'),
(543, 47, 'Happy Journey Wishes'),
(544, 47, 'Driver Assigned'),
(545, 47, 'Driver Contact Details shared'),
(546, 48, 'Visa Document Collect'),
(547, 48, 'Visa Document Processing'),
(548, 48, 'Visa Approve'),
(549, 48, 'Flight/Train Ticket Purchase'),
(550, 48, 'Hotels Purchase and Confirmation'),
(551, 48, 'Activity Purchase and Confirmation'),
(552, 48, 'Transport Purchase and Confirmation'),
(553, 48, 'Service Vouchers handover'),
(554, 48, 'Travel Ticket Handover'),
(555, 48, 'Activity Ticket Handover'),
(556, 48, 'Happy Journey Wishes'),
(557, 48, 'Driver Assigned'),
(558, 48, 'Driver Contact Details shared'),
(559, 49, 'Visa Document Collect'),
(560, 49, 'Visa Document Processing'),
(561, 49, 'Visa Approve'),
(562, 49, 'Flight/Train Ticket Purchase'),
(563, 49, 'Hotels Purchase and Confirmation'),
(564, 49, 'Activity Purchase and Confirmation'),
(565, 49, 'Transport Purchase and Confirmation'),
(566, 49, 'Service Vouchers handover'),
(567, 49, 'Travel Ticket Handover'),
(568, 49, 'Activity Ticket Handover'),
(569, 49, 'Happy Journey Wishes'),
(570, 49, 'Driver Assigned'),
(571, 49, 'Driver Contact Details shared'),
(572, 50, 'Visa Document Collect'),
(573, 50, 'Visa Document Processing'),
(574, 50, 'Visa Approve'),
(575, 50, 'Flight/Train Ticket Purchase'),
(576, 50, 'Hotels Purchase and Confirmation'),
(577, 50, 'Activity Purchase and Confirmation'),
(578, 50, 'Transport Purchase and Confirmation'),
(579, 50, 'Service Vouchers handover'),
(580, 50, 'Travel Ticket Handover'),
(581, 50, 'Activity Ticket Handover'),
(582, 50, 'Happy Journey Wishes'),
(583, 50, 'Driver Assigned'),
(584, 50, 'Driver Contact Details shared'),
(585, 51, 'Visa Document Collect'),
(586, 51, 'Visa Document Processing'),
(587, 51, 'Visa Approve'),
(588, 51, 'Flight/Train Ticket Purchase'),
(589, 51, 'Hotels Purchase and Confirmation'),
(590, 51, 'Activity Purchase and Confirmation'),
(591, 51, 'Transport Purchase and Confirmation'),
(592, 51, 'Service Vouchers handover'),
(593, 51, 'Travel Ticket Handover'),
(594, 51, 'Activity Ticket Handover'),
(595, 51, 'Happy Journey Wishes'),
(596, 51, 'Driver Assigned'),
(597, 51, 'Driver Contact Details shared'),
(598, 52, 'Flight/Train Ticket Purchase'),
(599, 52, 'Hotels Purchase and Confirmation'),
(600, 52, 'Activity Purchase and Confirmation'),
(601, 52, 'Transport Purchase and Confirmation'),
(602, 52, 'Service Vouchers handover'),
(603, 52, 'Travel Ticket Handover'),
(604, 52, 'Activity Ticket Handover'),
(605, 52, 'Happy Journey Wishes'),
(606, 52, 'Driver Assigned'),
(607, 52, 'Driver Contact Details shared'),
(608, 53, 'Visa Document Collect'),
(609, 53, 'Visa Document Processing'),
(610, 53, 'Visa Approve'),
(611, 53, 'Flight/Train Ticket Purchase'),
(612, 53, 'Hotels Purchase and Confirmation'),
(613, 53, 'Activity Purchase and Confirmation'),
(614, 53, 'Transport Purchase and Confirmation'),
(615, 53, 'Service Vouchers handover'),
(616, 53, 'Travel Ticket Handover'),
(617, 53, 'Activity Ticket Handover'),
(618, 53, 'Happy Journey Wishes'),
(619, 53, 'Driver Assigned'),
(620, 53, 'Driver Contact Details shared'),
(621, 54, 'Flight/Train Ticket Purchase'),
(622, 54, 'Hotels Purchase and Confirmation'),
(623, 54, 'Activity Purchase and Confirmation'),
(624, 54, 'Transport Purchase and Confirmation'),
(625, 54, 'Service Vouchers handover'),
(626, 54, 'Travel Ticket Handover'),
(627, 54, 'Activity Ticket Handover'),
(628, 54, 'Happy Journey Wishes'),
(629, 54, 'Driver Assigned'),
(630, 54, 'Driver Contact Details shared'),
(631, 55, 'Visa Document Collect'),
(632, 55, 'Visa Document Processing'),
(633, 55, 'Visa Approve'),
(634, 55, 'Flight/Train Ticket Purchase'),
(635, 55, 'Hotels Purchase and Confirmation'),
(636, 55, 'Activity Purchase and Confirmation'),
(637, 55, 'Transport Purchase and Confirmation'),
(638, 55, 'Service Vouchers handover'),
(639, 55, 'Travel Ticket Handover'),
(640, 55, 'Activity Ticket Handover'),
(641, 55, 'Happy Journey Wishes'),
(642, 55, 'Driver Assigned'),
(643, 55, 'Driver Contact Details shared'),
(644, 56, 'Visa Document Collect'),
(645, 56, 'Visa Document Processing'),
(646, 56, 'Visa Approve'),
(647, 56, 'Flight/Train Ticket Purchase'),
(648, 56, 'Hotels Purchase and Confirmation'),
(649, 56, 'Activity Purchase and Confirmation'),
(650, 56, 'Transport Purchase and Confirmation'),
(651, 56, 'Service Vouchers handover'),
(652, 56, 'Travel Ticket Handover'),
(653, 56, 'Activity Ticket Handover'),
(654, 56, 'Happy Journey Wishes'),
(655, 56, 'Driver Assigned'),
(656, 56, 'Driver Contact Details shared'),
(657, 57, 'Visa Document Collect'),
(658, 57, 'Visa Document Processing'),
(659, 57, 'Visa Approve'),
(660, 57, 'Flight/Train Ticket Purchase'),
(661, 57, 'Hotels Purchase and Confirmation'),
(662, 57, 'Activity Purchase and Confirmation'),
(663, 57, 'Transport Purchase and Confirmation'),
(664, 57, 'Service Vouchers handover'),
(665, 57, 'Travel Ticket Handover'),
(666, 57, 'Activity Ticket Handover'),
(667, 57, 'Happy Journey Wishes'),
(668, 57, 'Driver Assigned'),
(669, 57, 'Driver Contact Details shared'),
(670, 58, 'Visa Document Collect'),
(671, 58, 'Visa Document Processing'),
(672, 58, 'Visa Approve'),
(673, 58, 'Flight/Train Ticket Purchase'),
(674, 58, 'Hotels Purchase and Confirmation'),
(675, 58, 'Activity Purchase and Confirmation'),
(676, 58, 'Transport Purchase and Confirmation'),
(677, 58, 'Service Vouchers handover'),
(678, 58, 'Travel Ticket Handover'),
(679, 58, 'Activity Ticket Handover'),
(680, 58, 'Happy Journey Wishes'),
(681, 58, 'Driver Assigned'),
(682, 58, 'Driver Contact Details shared'),
(683, 59, 'Visa Document Collect'),
(684, 59, 'Visa Document Processing'),
(685, 59, 'Visa Approve'),
(686, 59, 'Flight/Train Ticket Purchase'),
(687, 59, 'Hotels Purchase and Confirmation'),
(688, 59, 'Activity Purchase and Confirmation'),
(689, 59, 'Transport Purchase and Confirmation'),
(690, 59, 'Service Vouchers handover'),
(691, 59, 'Travel Ticket Handover'),
(692, 59, 'Activity Ticket Handover'),
(693, 59, 'Happy Journey Wishes'),
(694, 59, 'Driver Assigned'),
(695, 59, 'Driver Contact Details shared'),
(696, 60, 'Visa Document Collect'),
(697, 60, 'Visa Document Processing'),
(698, 60, 'Visa Approve'),
(699, 60, 'Flight/Train Ticket Purchase'),
(700, 60, 'Hotels Purchase and Confirmation'),
(701, 60, 'Activity Purchase and Confirmation'),
(702, 60, 'Transport Purchase and Confirmation'),
(703, 60, 'Service Vouchers handover'),
(704, 60, 'Travel Ticket Handover'),
(705, 60, 'Activity Ticket Handover'),
(706, 60, 'Happy Journey Wishes'),
(707, 60, 'Driver Assigned'),
(708, 60, 'Driver Contact Details shared'),
(709, 61, 'Visa Document Collect'),
(710, 61, 'Visa Document Processing'),
(711, 61, 'Visa Approve'),
(712, 61, 'Flight/Train Ticket Purchase'),
(713, 61, 'Hotels Purchase and Confirmation'),
(714, 61, 'Activity Purchase and Confirmation'),
(715, 61, 'Transport Purchase and Confirmation'),
(716, 61, 'Service Vouchers handover'),
(717, 61, 'Travel Ticket Handover'),
(718, 61, 'Activity Ticket Handover'),
(719, 61, 'Happy Journey Wishes'),
(720, 61, 'Driver Assigned'),
(721, 61, 'Driver Contact Details shared'),
(722, 62, 'Visa Document Collect'),
(723, 62, 'Visa Document Processing'),
(724, 62, 'Visa Approve'),
(725, 62, 'Flight/Train Ticket Purchase'),
(726, 62, 'Hotels Purchase and Confirmation'),
(727, 62, 'Activity Purchase and Confirmation'),
(728, 62, 'Transport Purchase and Confirmation'),
(729, 62, 'Service Vouchers handover'),
(730, 62, 'Travel Ticket Handover'),
(731, 62, 'Activity Ticket Handover'),
(732, 62, 'Happy Journey Wishes'),
(733, 62, 'Driver Assigned'),
(734, 62, 'Driver Contact Details shared'),
(735, 63, 'Visa Document Collect'),
(736, 63, 'Visa Document Processing'),
(737, 63, 'Visa Approve'),
(738, 63, 'Flight/Train Ticket Purchase'),
(739, 63, 'Hotels Purchase and Confirmation'),
(740, 63, 'Activity Purchase and Confirmation'),
(741, 63, 'Transport Purchase and Confirmation'),
(742, 63, 'Service Vouchers handover'),
(743, 63, 'Travel Ticket Handover'),
(744, 63, 'Activity Ticket Handover'),
(745, 63, 'Happy Journey Wishes'),
(746, 63, 'Driver Assigned'),
(747, 63, 'Driver Contact Details shared'),
(748, 64, 'Visa Document Collect'),
(749, 64, 'Visa Document Processing'),
(750, 64, 'Visa Approve'),
(751, 64, 'Flight/Train Ticket Purchase'),
(752, 64, 'Hotels Purchase and Confirmation'),
(753, 64, 'Activity Purchase and Confirmation'),
(754, 64, 'Transport Purchase and Confirmation'),
(755, 64, 'Service Vouchers handover'),
(756, 64, 'Travel Ticket Handover'),
(757, 64, 'Activity Ticket Handover'),
(758, 64, 'Happy Journey Wishes'),
(759, 64, 'Driver Assigned'),
(760, 64, 'Driver Contact Details shared'),
(761, 65, 'Flight/Train Ticket Purchase'),
(762, 65, 'Hotels Purchase and Confirmation'),
(763, 65, 'Activity Purchase and Confirmation'),
(764, 65, 'Transport Purchase and Confirmation'),
(765, 65, 'Service Vouchers handover'),
(766, 65, 'Travel Ticket Handover'),
(767, 65, 'Activity Ticket Handover'),
(768, 65, 'Happy Journey Wishes'),
(769, 65, 'Driver Assigned'),
(770, 65, 'Driver Contact Details shared'),
(771, 66, 'Visa Document Collect'),
(772, 66, 'Visa Document Processing'),
(773, 66, 'Visa Approve'),
(774, 66, 'Flight/Train Ticket Purchase'),
(775, 66, 'Hotels Purchase and Confirmation'),
(776, 66, 'Activity Purchase and Confirmation'),
(777, 66, 'Transport Purchase and Confirmation'),
(778, 66, 'Service Vouchers handover'),
(779, 66, 'Travel Ticket Handover'),
(780, 66, 'Activity Ticket Handover'),
(781, 66, 'Happy Journey Wishes'),
(782, 66, 'Driver Assigned'),
(783, 66, 'Driver Contact Details shared'),
(784, 67, 'Flight/Train Ticket Purchase'),
(785, 67, 'Hotels Purchase and Confirmation'),
(786, 67, 'Activity Purchase and Confirmation'),
(787, 67, 'Transport Purchase and Confirmation'),
(788, 67, 'Service Vouchers handover'),
(789, 67, 'Travel Ticket Handover'),
(790, 67, 'Activity Ticket Handover'),
(791, 67, 'Happy Journey Wishes'),
(792, 67, 'Driver Assigned'),
(793, 67, 'Driver Contact Details shared'),
(794, 68, 'Visa Document Collect'),
(795, 68, 'Visa Document Processing'),
(796, 68, 'Visa Approve'),
(797, 68, 'Flight/Train Ticket Purchase'),
(798, 68, 'Hotels Purchase and Confirmation'),
(799, 68, 'Activity Purchase and Confirmation'),
(800, 68, 'Transport Purchase and Confirmation'),
(801, 68, 'Service Vouchers handover'),
(802, 68, 'Travel Ticket Handover'),
(803, 68, 'Activity Ticket Handover'),
(804, 68, 'Happy Journey Wishes'),
(805, 68, 'Driver Assigned'),
(806, 68, 'Driver Contact Details shared'),
(807, 69, 'Visa Document Collect'),
(808, 69, 'Visa Document Processing'),
(809, 69, 'Visa Approve'),
(810, 69, 'Flight/Train Ticket Purchase'),
(811, 69, 'Hotels Purchase and Confirmation'),
(812, 69, 'Activity Purchase and Confirmation'),
(813, 69, 'Transport Purchase and Confirmation'),
(814, 69, 'Service Vouchers handover'),
(815, 69, 'Travel Ticket Handover'),
(816, 69, 'Activity Ticket Handover'),
(817, 69, 'Happy Journey Wishes'),
(818, 69, 'Driver Assigned'),
(819, 69, 'Driver Contact Details shared'),
(820, 70, 'Visa Document Collect'),
(821, 70, 'Visa Document Processing'),
(822, 70, 'Visa Approve'),
(823, 70, 'Flight/Train Ticket Purchase'),
(824, 70, 'Hotels Purchase and Confirmation'),
(825, 70, 'Activity Purchase and Confirmation'),
(826, 70, 'Transport Purchase and Confirmation'),
(827, 70, 'Service Vouchers handover'),
(828, 70, 'Travel Ticket Handover'),
(829, 70, 'Activity Ticket Handover'),
(830, 70, 'Happy Journey Wishes'),
(831, 70, 'Driver Assigned'),
(832, 70, 'Driver Contact Details shared'),
(833, 71, 'Visa Document Collect'),
(834, 71, 'Visa Document Processing'),
(835, 71, 'Visa Approve'),
(836, 71, 'Flight/Train Ticket Purchase'),
(837, 71, 'Hotels Purchase and Confirmation'),
(838, 71, 'Activity Purchase and Confirmation'),
(839, 71, 'Transport Purchase and Confirmation'),
(840, 71, 'Service Vouchers handover'),
(841, 71, 'Travel Ticket Handover'),
(842, 71, 'Activity Ticket Handover'),
(843, 71, 'Happy Journey Wishes'),
(844, 71, 'Driver Assigned'),
(845, 71, 'Driver Contact Details shared'),
(846, 72, 'Visa Document Collect'),
(847, 72, 'Visa Document Processing'),
(848, 72, 'Visa Approve'),
(849, 72, 'Flight/Train Ticket Purchase'),
(850, 72, 'Hotels Purchase and Confirmation'),
(851, 72, 'Activity Purchase and Confirmation'),
(852, 72, 'Transport Purchase and Confirmation'),
(853, 72, 'Service Vouchers handover'),
(854, 72, 'Travel Ticket Handover'),
(855, 72, 'Activity Ticket Handover'),
(856, 72, 'Happy Journey Wishes'),
(857, 72, 'Driver Assigned'),
(858, 72, 'Driver Contact Details shared'),
(859, 73, 'Visa Document Collect'),
(860, 73, 'Visa Document Processing'),
(861, 73, 'Visa Approve'),
(862, 73, 'Flight/Train Ticket Purchase'),
(863, 73, 'Hotels Purchase and Confirmation'),
(864, 73, 'Activity Purchase and Confirmation'),
(865, 73, 'Transport Purchase and Confirmation'),
(866, 73, 'Service Vouchers handover'),
(867, 73, 'Travel Ticket Handover'),
(868, 73, 'Activity Ticket Handover'),
(869, 73, 'Happy Journey Wishes'),
(870, 73, 'Driver Assigned'),
(871, 73, 'Driver Contact Details shared'),
(872, 74, 'Visa Document Collect'),
(873, 74, 'Visa Document Processing'),
(874, 74, 'Visa Approve'),
(875, 74, 'Flight/Train Ticket Purchase'),
(876, 74, 'Hotels Purchase and Confirmation'),
(877, 74, 'Activity Purchase and Confirmation'),
(878, 74, 'Transport Purchase and Confirmation'),
(879, 74, 'Service Vouchers handover'),
(880, 74, 'Travel Ticket Handover'),
(881, 74, 'Activity Ticket Handover'),
(882, 74, 'Happy Journey Wishes'),
(883, 74, 'Driver Assigned'),
(884, 74, 'Driver Contact Details shared'),
(885, 75, 'Visa Document Collect'),
(886, 75, 'Visa Document Processing'),
(887, 75, 'Visa Approve'),
(888, 75, 'Flight/Train Ticket Purchase'),
(889, 75, 'Hotels Purchase and Confirmation'),
(890, 75, 'Activity Purchase and Confirmation'),
(891, 75, 'Transport Purchase and Confirmation'),
(892, 75, 'Service Vouchers handover'),
(893, 75, 'Travel Ticket Handover'),
(894, 75, 'Activity Ticket Handover'),
(895, 75, 'Happy Journey Wishes'),
(896, 75, 'Driver Assigned'),
(897, 75, 'Driver Contact Details shared'),
(898, 76, 'Visa Document Collect'),
(899, 76, 'Visa Document Processing'),
(900, 76, 'Visa Approve'),
(901, 76, 'Flight/Train Ticket Purchase'),
(902, 76, 'Hotels Purchase and Confirmation'),
(903, 76, 'Activity Purchase and Confirmation'),
(904, 76, 'Transport Purchase and Confirmation'),
(905, 76, 'Service Vouchers handover'),
(906, 76, 'Travel Ticket Handover'),
(907, 76, 'Activity Ticket Handover'),
(908, 76, 'Happy Journey Wishes'),
(909, 76, 'Driver Assigned'),
(910, 76, 'Driver Contact Details shared');

-- --------------------------------------------------------

--
-- Table structure for table `train_master`
--

CREATE TABLE `train_master` (
  `train_id` int(11) NOT NULL,
  `tourwise_traveler_id` int(11) NOT NULL,
  `date` datetime NOT NULL,
  `from_location` varchar(50) NOT NULL,
  `to_location` varchar(50) NOT NULL,
  `train_no` varchar(50) NOT NULL,
  `amount` decimal(50,2) NOT NULL,
  `seats` varchar(20) NOT NULL,
  `train_priority` varchar(200) NOT NULL,
  `train_class` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `train_ticket_master`
--

CREATE TABLE `train_ticket_master` (
  `train_ticket_id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `branch_admin_id` int(11) NOT NULL,
  `financial_year_id` int(11) NOT NULL,
  `type_of_tour` varchar(100) NOT NULL,
  `basic_fair` decimal(50,2) NOT NULL,
  `service_charge` decimal(50,2) NOT NULL,
  `delivery_charges` decimal(50,2) NOT NULL,
  `gst_on` varchar(100) NOT NULL,
  `service_tax_subtotal` text NOT NULL,
  `net_total` decimal(50,2) NOT NULL,
  `payment_due_date` date NOT NULL,
  `cancel_amount` decimal(50,2) NOT NULL,
  `refund_net_total` decimal(50,2) NOT NULL,
  `created_at` datetime NOT NULL,
  `emp_id` int(11) NOT NULL,
  `reflections` text NOT NULL,
  `bsm_values` text NOT NULL,
  `roundoff` varchar(10) NOT NULL,
  `invoice_pr_id` int(11) NOT NULL,
  `cancel_flag` int(11) NOT NULL,
  `delete_status` int(11) NOT NULL,
  `tax_value` varchar(50) NOT NULL,
  `tax_amount` varchar(50) NOT NULL,
  `cancel_amount_exc` decimal(50,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `train_ticket_master_entries`
--

CREATE TABLE `train_ticket_master_entries` (
  `entry_id` int(11) NOT NULL,
  `train_ticket_id` int(11) NOT NULL,
  `honorific` varchar(100) NOT NULL,
  `first_name` varchar(300) NOT NULL,
  `middle_name` varchar(300) NOT NULL,
  `last_name` varchar(300) NOT NULL,
  `birth_date` date NOT NULL,
  `adolescence` varchar(100) NOT NULL,
  `coach_number` varchar(100) NOT NULL,
  `seat_number` varchar(100) NOT NULL,
  `ticket_number` varchar(100) NOT NULL,
  `status` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `train_ticket_master_trip_entries`
--

CREATE TABLE `train_ticket_master_trip_entries` (
  `entry_id` int(11) NOT NULL,
  `train_ticket_id` int(11) NOT NULL,
  `travel_datetime` datetime NOT NULL,
  `travel_from` varchar(300) NOT NULL,
  `travel_to` varchar(300) NOT NULL,
  `train_name` varchar(300) NOT NULL,
  `train_no` varchar(300) NOT NULL,
  `ticket_status` varchar(300) NOT NULL,
  `class` varchar(300) NOT NULL,
  `booking_from` varchar(300) NOT NULL,
  `boarding_at` varchar(300) NOT NULL,
  `arriving_datetime` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `train_ticket_master_upload_entries`
--

CREATE TABLE `train_ticket_master_upload_entries` (
  `entry_id` int(11) NOT NULL,
  `train_ticket_id` int(11) NOT NULL,
  `train_ticket_url` text NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `train_ticket_payment_master`
--

CREATE TABLE `train_ticket_payment_master` (
  `payment_id` int(11) NOT NULL,
  `train_ticket_id` int(11) NOT NULL,
  `branch_admin_id` int(11) NOT NULL,
  `financial_year_id` int(11) NOT NULL,
  `payment_date` date NOT NULL,
  `payment_amount` decimal(50,2) NOT NULL,
  `payment_mode` varchar(200) NOT NULL,
  `bank_name` varchar(300) NOT NULL,
  `transaction_id` varchar(400) NOT NULL,
  `bank_id` int(11) NOT NULL,
  `clearance_status` varchar(100) NOT NULL,
  `credit_charges` decimal(50,2) NOT NULL,
  `credit_card_details` varchar(200) NOT NULL,
  `status` varchar(10) NOT NULL,
  `delete_status` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `train_ticket_refund_entries`
--

CREATE TABLE `train_ticket_refund_entries` (
  `id` int(11) NOT NULL,
  `refund_id` int(11) NOT NULL,
  `entry_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `train_ticket_refund_master`
--

CREATE TABLE `train_ticket_refund_master` (
  `refund_id` int(11) NOT NULL,
  `train_ticket_id` int(11) NOT NULL,
  `financial_year_id` int(11) NOT NULL,
  `refund_amount` decimal(50,2) NOT NULL,
  `refund_date` date NOT NULL,
  `refund_mode` varchar(200) NOT NULL,
  `bank_name` varchar(300) NOT NULL,
  `transaction_id` varchar(300) NOT NULL,
  `bank_id` int(11) NOT NULL,
  `clearance_status` varchar(100) NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `train_ticket_vendor`
--

CREATE TABLE `train_ticket_vendor` (
  `vendor_id` int(11) NOT NULL,
  `vendor_name` varchar(300) NOT NULL,
  `email_id` text NOT NULL,
  `mobile_no` text NOT NULL,
  `landline_no` varchar(200) NOT NULL,
  `address` text NOT NULL,
  `contact_person_name` varchar(200) NOT NULL,
  `immergency_contact_no` varchar(200) NOT NULL,
  `opening_balance` decimal(50,2) NOT NULL,
  `website` varchar(200) NOT NULL,
  `service_tax_no` varchar(200) NOT NULL,
  `bank_name` varchar(200) NOT NULL,
  `account_name` varchar(200) NOT NULL,
  `account_no` varchar(200) NOT NULL,
  `branch` varchar(200) NOT NULL,
  `ifsc_code` varchar(200) NOT NULL,
  `active_flag` varchar(100) NOT NULL,
  `created_at` datetime NOT NULL,
  `state_id` int(11) NOT NULL,
  `side` varchar(6) NOT NULL,
  `pan_no` varchar(200) NOT NULL,
  `as_of_date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `transport_agency_master`
--

CREATE TABLE `transport_agency_master` (
  `transport_agency_id` int(11) NOT NULL,
  `city_id` int(11) NOT NULL,
  `transport_agency_name` varchar(200) NOT NULL,
  `mobile_no` text NOT NULL,
  `landline_no` varchar(100) NOT NULL,
  `email_id` text NOT NULL,
  `contact_person_name` varchar(200) NOT NULL,
  `immergency_contact_no` varchar(100) NOT NULL,
  `transport_agency_address` varchar(500) NOT NULL,
  `website` varchar(100) NOT NULL,
  `opening_balance` decimal(50,2) NOT NULL,
  `service_tax_no` varchar(200) NOT NULL,
  `active_flag` varchar(100) NOT NULL,
  `bank_name` varchar(200) NOT NULL,
  `account_name` varchar(200) NOT NULL,
  `account_no` varchar(200) NOT NULL,
  `branch` varchar(200) NOT NULL,
  `ifsc_code` varchar(200) NOT NULL,
  `state_id` int(11) NOT NULL,
  `side` varchar(6) NOT NULL,
  `pan_no` varchar(200) NOT NULL,
  `as_of_date` date NOT NULL,
  `sup_type` varchar(255) NOT NULL,
  `pan_upload_url` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `travelers_details`
--

CREATE TABLE `travelers_details` (
  `traveler_id` int(11) NOT NULL,
  `traveler_group_id` int(11) NOT NULL,
  `m_honorific` varchar(20) NOT NULL,
  `first_name` varchar(100) NOT NULL,
  `middle_name` varchar(100) NOT NULL,
  `last_name` varchar(100) NOT NULL,
  `gender` varchar(15) NOT NULL,
  `birth_date` varchar(20) NOT NULL,
  `age` varchar(20) NOT NULL,
  `adolescence` varchar(20) NOT NULL,
  `passport_no` varchar(200) NOT NULL,
  `passport_issue_date` date NOT NULL,
  `passport_expiry_date` date NOT NULL,
  `handover_adnary` varchar(20) NOT NULL,
  `handover_gift` varchar(20) NOT NULL,
  `id_proof_url` text NOT NULL,
  `pan_card_url` text NOT NULL,
  `status` varchar(20) NOT NULL,
  `pan_card_url3` text NOT NULL,
  `pan_card_url4` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `traveler_personal_info`
--

CREATE TABLE `traveler_personal_info` (
  `personal_info_id` int(11) NOT NULL,
  `tourwise_traveler_id` int(11) NOT NULL,
  `branch_admin_id` int(11) NOT NULL,
  `email_id` varchar(200) NOT NULL,
  `mobile_no` varchar(100) NOT NULL,
  `address` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `upcoming_tour_offers_master`
--

CREATE TABLE `upcoming_tour_offers_master` (
  `offer_id` int(11) NOT NULL,
  `title` varchar(100) NOT NULL,
  `description` varchar(700) NOT NULL,
  `valid_date` date NOT NULL,
  `entry_date` date NOT NULL,
  `status` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `updated_entries_log`
--

CREATE TABLE `updated_entries_log` (
  `entry_id` int(11) NOT NULL,
  `financial_year_id` int(11) NOT NULL,
  `branch_admin_id` int(11) NOT NULL,
  `service` varchar(50) NOT NULL,
  `booking_id` int(11) NOT NULL,
  `trans_id` varchar(150) NOT NULL,
  `old_amount` decimal(50,2) NOT NULL,
  `new_amount` decimal(50,2) NOT NULL,
  `updated_at` datetime NOT NULL,
  `emp_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `user_assigned_roles`
--

CREATE TABLE `user_assigned_roles` (
  `id` int(11) NOT NULL,
  `role_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `link` varchar(200) NOT NULL,
  `rank` varchar(50) NOT NULL,
  `priority` varchar(50) NOT NULL,
  `description` varchar(400) NOT NULL,
  `icon` text NOT NULL,
  `title` varchar(500) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `user_assigned_roles`
--

INSERT INTO `user_assigned_roles` (`id`, `role_id`, `name`, `link`, `rank`, `priority`, `description`, `icon`, `title`) VALUES
(4696, 14, 'Dashboard', 'dashboard/dashboard_main.php', '1', '1', '', 'fa fa-tachometer', 'Dashbaord Testing'),
(4697, 14, 'Tour Master', '', '3', '1', '', 'fa fa-book', ''),
(4698, 14, 'Other Masters', 'other_masters/index.php', '3', '2', 'Here we add other masters like city, airport.', 'fa fa-paw', ''),
(4699, 14, 'Vehicle', 'transport_agency/bus/transport_agency_bus_master_save.php', '3', '2', 'Here we add transport bus name.', 'fa fa-bus', ''),
(4700, 14, 'Group Tours', 'tours/master/index.php', '3', '2', 'This is tour master', 'fa fa-users', ''),
(4701, 14, 'Package Tours', 'custom_packages/master/index.php', '3', '2', 'This is Customized Packages', 'fa fa-user-plus', ''),
(4702, 14, 'Visa', 'visa_master/index.php', '3', '2', 'Visa Master home.', 'fa fa-cc-visa', ''),
(4703, 14, 'Excursion', 'paid_services/index.php', '3', '2', 'Tour paid services master', 'fa fa-thumb-tack', ''),
(4704, 14, 'B2B Packages', 'b2b_packages/index.php', '3', '2', 'B2B Packages', 'fa fa-eye', ''),
(4705, 14, 'Supplier Packages', 'supplier_packages/index.php', '3', '2', 'Supplier Packages', 'fa fa-handshake-o', ''),
(8097, 10, 'Payment', '#', '11', '1', 'This is payment parent menu', 'fa fa-money', ''),
(8098, 10, 'Other Expense', 'other_expense/index.php', '11', '2', 'This is other expense home.', 'fa fa-building-o', ''),
(8099, 10, 'Sales Incentive', 'booker_incentive/booker_incentive.php', '11', '2', 'This is booker incentive module', 'fa fa-star', ''),
(8100, 10, 'Airline Topup', 'flight_supplier/index.php', '11', '2', 'This is airline supplier module', 'fa fa-handshake-o', ''),
(8101, 10, 'Visa Topup', 'visa_supplier/index.php', '11', '2', 'This is visa supplier module', 'fa fa-handshake-o', ''),
(8426, 12, 'Dashboard', 'dashboard/dashboard_main.php', '1', '1', '', 'fa fa-tachometer', ''),
(8427, 12, 'Admin Master', '', '2', '1', '', 'fa fa-user', ''),
(8428, 12, 'Locations And Branches', 'branches_and_locations/index.php', '2', '2', 'This is branmches and locations home', 'fa fa-map-marker', ''),
(8429, 12, 'Users', 'employee/master/index.php', '2', '2', 'This is employee master', 'fa fa-user-plus', ''),
(8430, 12, 'Customers', 'customer_master/index.php', '2', '2', 'Customers home.', 'fa fa-user', ''),
(8431, 12, 'Tour Master', '', '3', '1', '', 'fa fa-book', ''),
(8432, 12, 'Other Masters', 'other_masters/index.php', '3', '2', 'Here we add other masters like city, airport.', 'fa fa-paw', ''),
(8433, 12, 'Supplier Master', '', '4', '1', 'This is vendor master parent menu.', 'fa fa-handshake-o', ''),
(8434, 12, 'Hotels', 'hotels/master/index.php', '4', '2', 'This is hotels master.', 'fa fa-bed', ''),
(8435, 12, 'Visa', 'visa_passport_ticket/visa/vendor/index.php', '4', '2', 'This visa vendor.', 'fa fa-cc-visa', ''),
(8436, 12, 'Flight Ticket', 'visa_passport_ticket/ticket/vendor/index.php', '4', '2', 'This ticket vendor', 'fa fa-plane', ''),
(8437, 12, 'Train Ticket', 'visa_passport_ticket/train_ticket/vendor/index.php', '4', '2', 'This ticket vendor', 'fa fa-subway', ''),
(8438, 12, 'Passport', 'visa_passport_ticket/passport/vendor/index.php', '4', '2', 'This passport vendor', 'fa fa-id-card-o', ''),
(8767, 9, 'Dashboard', 'dashboard/dashboard_main.php', '1', '1', '', 'fa fa-tachometer', ''),
(8768, 9, 'Admin Master', '', '2', '1', '', 'fa fa-user', ''),
(8769, 9, 'Locations And Branches', 'branches_and_locations/index.php', '2', '2', 'This is branmches and locations home', 'fa fa-map-marker', ''),
(8770, 9, 'App Settings', 'app_settings/index.php', '2', '2', 'These are initial app settings.', 'fa fa-cogs', ''),
(8771, 9, 'Roles', 'other_masters/roles/index.php', '2', '2', 'This is roles', 'fa fa-user', ''),
(8772, 9, 'Users', 'employee/master/index.php', '2', '2', 'This is employee master', 'fa fa-user-plus', ''),
(8773, 9, 'Customers', 'customer_master/index.php', '2', '2', 'Customers home.', 'fa fa-user', ''),
(8774, 9, 'Terms And Conditions', 'terms_and_conditions/index.php', '2', '2', 'Terms and conditions home', 'fa fa-list-ul', ''),
(8775, 9, 'Financial Year', 'finance_master/financial_year/index.php', '2', '2', 'Financial Year Master information', 'fa fa-calendar-check-o', ''),
(8776, 9, 'Email CMS', 'cms/email/index.php', '2', '2', 'SMS/EMAIL CMS', 'fa fa-list-ul', ''),
(8777, 9, 'Supplier Master', '', '3', '1', 'This is vendor master parent menu.', 'fa fa-handshake-o', ''),
(8778, 9, 'Hotels', 'hotels/master/index.php', '3', '2', 'This is hotels master.', 'fa fa-bed', ''),
(8779, 9, 'Transporter', 'transport_agency/master/index.php', '3', '2', 'This is Transport module master.', 'fa fa-car', ''),
(8780, 9, 'DMC', 'dmc/index.php', '3', '2', 'This is main menu of DMC information.', 'fa fa-truck', ''),
(8781, 9, 'Car rental', 'car_rental/vendor/index.php', '3', '2', 'Car Rental agency', 'fa fa-car', ''),
(8782, 9, 'Visa', 'visa_passport_ticket/visa/vendor/index.php', '3', '2', 'This visa vendor.', 'fa fa-cc-visa', ''),
(8783, 9, 'Flight Ticket', 'visa_passport_ticket/ticket/vendor/index.php', '3', '2', 'This ticket vendor', 'fa fa-plane', ''),
(8784, 9, 'Excursion', 'site_seeing/vendor/index.php', '3', '2', 'This Itinerary vendor', 'fa fa-thumb-tack', ''),
(8785, 9, 'Cruise', 'cruise/index.php', '3', '2', 'This Cruise vendor.', 'fa fa-subway', ''),
(8786, 9, 'Train Ticket', 'visa_passport_ticket/train_ticket/vendor/index.php', '3', '2', 'This ticket vendor', 'fa fa-subway', ''),
(8787, 9, 'Passport', 'visa_passport_ticket/passport/vendor/index.php', '3', '2', 'This passport vendor', 'fa fa-id-card-o', ''),
(8788, 9, 'Insurance', 'insuarance_vendor/index.php', '3', '2', 'This insuarance vendor', 'fa fa-shield', ''),
(8789, 9, 'Other Suppliers', 'other_vendor/index.php', '3', '2', 'Other vendors master', 'fa fa-arrows', ''),
(8790, 9, 'Tour Master', '', '4', '1', '', 'fa fa-book', ''),
(8791, 9, 'Other Masters', 'other_masters/index.php', '4', '2', 'Here we add other masters like city, airport.', 'fa fa-paw', ''),
(8792, 9, 'Vehicle', 'transport_agency/bus/transport_agency_bus_master_save.php', '4', '2', 'Here we add transport bus name.', 'fa fa-bus', ''),
(8793, 9, 'Group Tours', 'tours/master/index.php', '4', '2', 'This is tour master', 'fa fa-users', ''),
(8794, 9, 'Package Tours', 'custom_packages/master/index.php', '4', '2', 'This is Customized Packages', 'fa fa-user-plus', ''),
(8795, 9, 'Visa', 'visa_master/index.php', '4', '2', 'Visa Master home.', 'fa fa-cc-visa', ''),
(8796, 9, 'Excursion', 'paid_services/index.php', '4', '2', 'Tour paid services master', 'fa fa-thumb-tack', ''),
(8797, 9, 'B2B Packages', 'b2b_packages/index.php', '4', '2', 'B2B Packages', 'fa fa-eye', ''),
(8798, 9, 'Supplier Packages', 'supplier_packages/index.php', '4', '2', 'Supplier Packages', 'fa fa-handshake-o', ''),
(8799, 9, 'Accounting Master', '', '5', '1', 'Accounting master parent', 'fa fa-money', ''),
(8800, 9, 'Bank Master', 'finance_master/bank_master/index.php', '5', '2', 'Bank Master information', 'fa fa-university', ''),
(8801, 9, 'Cheque Clearance', 'finance_master/cheque_clearance/index.php', '5', '2', 'Chque clearance home', 'fa fa-cc', ''),
(8802, 9, 'TAX Amount(%)', 'finance_master/taxation_master/index.php', '5', '2', 'Taxation Master information', 'fa fa-percent', ''),
(8803, 9, 'Group Master', 'finance_master/group_master/index.php', '5', '2', 'Group Master information', 'fa fa-cog', ''),
(8804, 9, 'Ledger Master', 'finance_master/ledger_master/index.php', '5', '2', 'Ledger Master information', 'fa fa-cog', ''),
(8805, 9, 'SAC Master', 'finance_master/sac_master/index.php', '5', '2', 'SAC Master information', 'fa fa-list-ol', ''),
(8806, 9, 'Journal Entries', 'finance_master/journal_entries/index.php', '5', '2', 'Journal Entries information', 'fa fa-list-ol', ''),
(8807, 9, 'CRM Management', '', '6', '1', 'Backoffice parent menu', 'fa fa-refresh', ''),
(8808, 9, 'Enquiry', 'attractions_offers_enquiry/enquiry/index.php', '6', '2', 'Here we save enquiry information.', 'fa fa-phone-square', ''),
(8809, 9, 'Package Quotation', 'package_booking/quotation/home/index.php', '6', '2', 'This package booking quotation genrator home.', 'fa fa-file-text-o', ''),
(8810, 9, 'Group Quotation', 'package_booking/quotation/group_tour/index.php', '6', '2', 'This package booking quotation genrator home.', 'fa fa-file-text-o', ''),
(8811, 9, 'Car Rental Quotation', 'package_booking/quotation/car_flight/car_rental/index.php', '6', '2', 'This package booking quotation genrator home.', 'fa fa-file-text-o', ''),
(8812, 9, 'Flight Quotation', 'package_booking/quotation/car_flight/flight/index.php', '6', '2', 'This package booking quotation genrator home.', 'fa fa-file-text-o', ''),
(8813, 9, 'Tour Checklist', 'checklist/index.php', '6', '2', 'This is group tour and package tour checklist.', 'fa fa-list-ul', ''),
(8814, 9, 'Hotel Service Voucher', 'package_booking/service_voucher/hotel_voucher/index.php', '6', '2', 'This hotel service voucher screen.', 'fa fa-file-image-o', ''),
(8815, 9, 'Transport Service Voucher', 'package_booking/service_voucher/transport_voucher/index.php', '6', '2', 'This hotel service voucher screen.', 'fa fa-print', ''),
(8816, 9, 'ID Proof', 'booking_id_proof/upload_id_proof.php', '6', '2', 'This tourist payment installment update form.', 'fa fa-id-card-o', ''),
(8817, 9, 'Visa Status', 'visa_status/index.php', '6', '2', 'This is visa status save.', 'fa fa-cc-visa', ''),
(8818, 9, 'Sale', '#', '7', '1', 'This is booking parent menu', 'fa fa-credit-card', ''),
(8819, 9, 'Group Tour', 'booking/index.php', '7', '2', 'This is main group booking homepage.', 'fa fa-users', ''),
(8820, 9, 'Package Tour', 'package_booking/booking/index.php', '7', '2', 'This is Package Booking home Screen.', 'fa fa-user-plus', ''),
(8821, 9, 'Visa', 'visa_passport_ticket/visa/index.php', '7', '2', 'Visa master home', 'fa fa-cc-visa', ''),
(8822, 9, 'Flight Ticket', 'visa_passport_ticket/ticket/index.php', '7', '2', 'Train or Plane Ticket master home', 'fa fa-plane', ''),
(8823, 9, 'Train Ticket', 'visa_passport_ticket/train_ticket/index.php', '7', '2', 'Train or Plane Ticket master home', 'fa fa-subway', ''),
(8824, 9, 'Hotel', 'hotels/booking/index.php', '7', '2', 'Here we make new hotel booking hotel.', 'fa fa-bed', ''),
(8825, 9, 'Bus', 'bus_booking/booking/index.php', '7', '2', 'Bus bookings', 'fa fa-bus', ''),
(8826, 9, 'Car Rental', 'car_rental/booking/index.php', '7', '2', 'Car Rental booking home', 'fa fa-car', ''),
(8827, 9, 'Passport', 'visa_passport_ticket/passport/index.php', '7', '2', 'Passport master home', 'fa fa-id-card-o', ''),
(8828, 9, 'Forex', 'forex/booking/index.php', '7', '2', 'Foreign exchange booking', 'fa fa-money', ''),
(8829, 9, 'Excursion', 'excursion/index.php', '7', '2', 'Foreign exchange booking', 'fa fa-thumb-tack', ''),
(8830, 9, 'Miscellaneous', 'miscellaneous/index.php', '7', '2', 'Miscellaneous bookings', 'fa fa-bed', ''),
(8831, 9, 'Purchase', '', '8', '1', '', 'fa fa-handshake-o', ''),
(8832, 9, 'Quotation Request', 'vendor/quotation_request/index.php', '8', '2', 'This vendor quotation request.', 'fa fa-calculator', ''),
(8833, 9, ' Purchase Management', 'vendor/dashboard/index.php', '8', '2', 'This vendor payment module dashboard.', 'fa fa-shopping-cart', ''),
(8834, 9, ' Cancel And Refund ', 'vendor/refund/index.php', '8', '2', 'This vendor refund module dashboard.', 'fa fa-undo', ''),
(8835, 9, 'Cancel And Refund', '', '9', '1', 'Here we make new hotel booking hotel.', 'fa fa-ban', ''),
(8836, 9, 'Complete Tour Cancel', 'tour_cancelation_and_refund/cancel_tour_main.php', '9', '2', 'This is cancel tour form.', 'fa fa-angle-right', ''),
(8837, 9, 'Complete Tour Refund', 'tour_cancelation_and_refund/refund_tour/refund_cancelled_tour_group.php', '9', '2', 'This is refund of cancelled tour.', 'fa fa-angle-right', ''),
(8838, 9, 'Group Tour Cancel', 'traveler_cancelation_and_refund/traveler_booking_cancelation_select.php', '9', '2', 'This is cancel traveler form.', 'fa fa-angle-right', ''),
(8839, 9, 'Group Tour Refund', 'traveler_cancelation_and_refund/refund_canceled_traveler_select.php', '9', '2', 'This is refund select page for cancelation of booking.', 'fa fa-angle-right', ''),
(8840, 9, 'Package Tour Cancel', 'package_booking/cancel_and_refund/cancel_booking/cancel_booking.php', '9', '2', 'This is cancel package booking.', 'fa fa-angle-right', ''),
(8841, 9, 'Package Tour Refund', 'package_booking/cancel_and_refund/refund/refund_booking_select.php', '9', '2', 'This is refund select page for cancelation of booking.', 'fa fa-angle-right', ''),
(8842, 9, 'Car Rental Refund ', 'car_rental/refund/index.php', '9', '2', 'Car Rental refund booking', 'fa fa-angle-right', ''),
(8843, 9, 'Visa Can / Ref', 'visa_passport_ticket/visa/cancel_and_refund/index.php', '9', '2', 'Visa cancel and refund', 'fa fa-angle-right', ''),
(8844, 9, 'Passport Can / Ref', 'visa_passport_ticket/passport/cancel_and_refund/index.php', '9', '2', 'Passport cancel and refund', 'fa fa-angle-right', ''),
(8845, 9, 'Flight Ticket Can / Ref', 'visa_passport_ticket/ticket/cancel_and_refund/index.php', '9', '2', 'Ticket cancel and refund', 'fa fa-angle-right', ''),
(8846, 9, 'Train Ticket Can / Ref', 'visa_passport_ticket/train_ticket/cancel_and_refund/index.php', '9', '2', 'Ticket cancel and refund', 'fa fa-angle-right', ''),
(8847, 9, 'Hotel Can / Ref', 'hotels/cancel_and_refund/index.php', '9', '2', 'Hotel booking cancel and refund', 'fa fa-angle-right', ''),
(8848, 9, 'Bus Can / Ref', 'bus_booking/refund/index.php', '9', '2', 'This bus booking refund dashboard.', 'fa fa-angle-right', ''),
(8849, 9, 'Excursion Can / Ref', 'excursion/cancel_and_refund/index.php', '9', '2', 'Excursion cancel and refund', 'fa fa-angle-right', ''),
(8850, 9, 'Miscellaneous Can / Ref', 'miscellaneous/cancel_and_refund/index.php', '9', '2', 'Miscellaneous cancel and refund', 'fa fa-angle-right', ''),
(8851, 9, 'Receipt', '#', '10', '1', 'This is payment parent menu', 'fa fa-file-text-o', ''),
(8852, 9, 'Group Tour', 'group_tour/payment/index.php', '10', '2', 'This tourist payment installment update form.', 'fa fa-users', ''),
(8853, 9, 'Package Tour', 'package_booking/payments/index.php', '10', '2', 'This form saves package tour payment information.', 'fa fa-user-plus', ''),
(8854, 9, 'Car Rental', 'car_rental/payment/index.php', '10', '2', 'Car Rental booking payment', 'fa fa-car', ''),
(8855, 9, 'Other Receipts', 'other_receipts/index.php', '10', '2', 'Other receipt resources.', 'fa fa-arrows', ''),
(8856, 9, 'Payment', '#', '11', '1', 'This is payment parent menu', 'fa fa-money', ''),
(8857, 9, 'Other Expense', 'other_expense/index.php', '11', '2', 'This is other expense home.', 'fa fa-building-o', ''),
(8858, 9, 'Sales Incentive', 'booker_incentive/booker_incentive.php', '11', '2', 'This is booker incentive module', 'fa fa-star', ''),
(8859, 9, 'Airline Topup', 'flight_supplier/index.php', '11', '2', 'This is airline supplier module', 'fa fa-handshake-o', ''),
(8860, 9, 'Visa Topup', 'visa_supplier/index.php', '11', '2', 'This is visa supplier module', 'fa fa-handshake-o', ''),
(8861, 9, 'Bank', '#', '12', '1', 'This is Bank parent menu', 'fa fa-money', ''),
(8862, 9, 'Bank Voucher', 'bank_vouchers/index.php', '12', '2', 'Bank Master information', 'fa fa-university', ''),
(8863, 9, 'HR Management', '#', '13', '1', 'This is staff mgmt menu', 'fa fa-users', ''),
(8864, 9, 'User Attendance', 'employee/salary_and_attendance/index.php', '13', '2', 'Here we add and assign tasks to employee.', 'fa fa-hand-pointer-o', ''),
(8865, 9, 'Leave Request', 'leave_magt/leave_request/index.php', '13', '2', 'Here we add and assign tasks to employee.', 'fa fa-thumb-tack', ''),
(8866, 9, 'Leave Management', 'leave_magt/index.php', '13', '2', 'Here we add and assign tasks to employee.', 'fa fa-thumb-tack', ''),
(8867, 9, 'Tasks', 'tasks/index.php', '13', '2', 'Here we add and assign tasks to employee.', 'fa fa-thumb-tack', ''),
(8868, 9, 'User Activities', 'daily_activity/index.php', '13', '2', 'This is daily activities.', 'fa fa-calendar-check-o', ''),
(8869, 9, 'User Log', 'employee/user_login/index.php', '13', '2', 'This is user login.', 'fa fa-sign-in', ''),
(8870, 9, 'Performance Rating', 'employee/performance/index.php', '13', '2', 'Here we add and assign tasks to employee.', 'fa fa-thumb-tack', ''),
(8871, 9, 'MIS Reports', '#', '14', '1', 'This is MIS parent menu', 'fa fa-line-chart', ''),
(8872, 9, 'Tour Report', 'reports/reports_homepage.php', '14', '2', 'This is MIS parent menu', 'fa fa-pie-chart', ''),
(8873, 9, 'Business Report', 'reports/business_reports/index.php', '14', '2', 'This is MIS parent menu', 'fa fa-line-chart', ''),
(8874, 9, 'HR Report', 'reports/staff_mgmt/index.php', '14', '2', 'This is performance report menu', 'fa fa-bar-chart', ''),
(8875, 9, 'Account Report', 'finance_master/reports/index.php', '14', '2', 'Finance Reports master', 'fa fa-usd', ''),
(8876, 9, 'Promotion', '#', '15', '1', 'This is promotions parent menu', 'fa fa-bullhorn', ''),
(8877, 9, 'SMS Promotion', 'promotional_sms/index.php', '15', '2', 'Here we manage promotional sms.', 'fa fa-mobile', ''),
(8878, 9, 'Email Promotion', 'promotional_email/index.php', '15', '2', 'Here we manage promotional sms.', 'fa fa-envelope', ''),
(8879, 9, 'SightSeeing Attractions', 'attractions_offers_enquiry/forth_coming_attractions/fouth_coming_attractions_master.php', '15', '2', 'This fourth coming attractions master.', 'fa fa-lightbulb-o', ''),
(8880, 9, 'Upcoming Offers', 'attractions_offers_enquiry/upcoming_tours/upcoming_tours_offer_master.php', '15', '2', 'Upcoming tour offers parent menu.', 'fa fa-gift', ''),
(8881, 9, 'Support', '#', '16', '1', 'This is promotions parent menu', 'fa fa-question', ''),
(8882, 9, 'User Manual', 'user_manual/index.html', '16', '2', 'Documentation home', 'fa fa-info', ''),
(8883, 9, 'Ticket Support', 'support/index.html', '16', '2', 'Support System home', 'fa fa-ticket', ''),
(8884, 9, 'Data Backup', 'backup_installer/index.php', '16', '3', 'Data Backup', 'fa fa-download', ''),
(11442, 8, 'Administration', '', '2', '1', 'Administrator Details', 'fa fa-user', ''),
(11443, 8, 'Branches', 'branches_and_locations/index.php', '2', '2', 'Contains Locations and Branches', 'fa fa-map-marker', ''),
(11444, 8, 'Company Profile', 'app_settings/index.php', '2', '2', 'These are initial app settings.', 'fa fa-cogs', ''),
(11445, 8, 'Business Rules', 'business_rules/index.php', '2', '2', 'These are initial app settings.', 'fa fa-cogs', ''),
(11446, 8, 'Roles', 'other_masters/roles/index.php', '2', '2', 'This is roles', 'fa fa-user', ''),
(11447, 8, 'Users', 'employee/master/index.php', '2', '2', 'This is employee master', 'fa fa-user-plus', ''),
(11448, 8, 'Customers', 'customer_master/index.php', '2', '2', 'Customers home.', 'fa fa-user', ''),
(11449, 8, 'Travel T/C', 'terms_and_conditions/index.php', '2', '2', 'Terms and conditions home', 'fa fa-list-ul', ''),
(11450, 8, 'Email Drafts', 'cms/email/index.php', '2', '2', 'SMS/EMAIL Drafts', 'fa fa-list-ul', ''),
(11451, 8, 'Tour Checklist', 'checklist/entities/index.php', '2', '2', 'This is group tour and package tour checklist.', 'fa fa-list-ul', ''),
(11452, 8, 'Hotels', 'hotels/master/index.php', '3', '2', 'This is hotels master.', 'fa fa-bed', ''),
(11453, 8, 'Transporter', 'transport_agency/master/index.php', '3', '2', 'This is Transport module master.', 'fa fa-car', ''),
(11454, 8, 'DMC', 'dmc/index.php', '3', '2', 'This is main menu of DMC information.', 'fa fa-truck', ''),
(11455, 8, 'Visa', 'visa_passport_ticket/visa/vendor/index.php', '3', '2', 'This visa vendor.', 'fa fa-cc-visa', ''),
(11456, 8, 'Cruise', 'cruise/index.php', '3', '2', 'This Cruise vendor.', 'fa fa-ship', ''),
(11457, 8, 'Passport', 'visa_passport_ticket/passport/vendor/index.php', '3', '2', 'This passport vendor', 'fa fa-id-card-o', ''),
(11458, 8, 'Insurance', 'insuarance_vendor/index.php', '3', '2', 'This insuarance vendor', 'fa fa-shield', ''),
(11459, 8, 'Travel And Tours', '', '4', '1', 'Travel and Tour Details', 'fa fa-book', ''),
(11460, 8, 'Masters', 'other_masters/index.php', '4', '2', 'Here we add other masters like city, airport.', 'fa fa-paw', ''),
(11461, 8, 'Transfer', 'b2b_transfer/index.php', '4', '2', 'Here we add transfers.', 'fa fa-bus', ''),
(11462, 8, 'Visa', 'visa_master/index.php', '4', '2', 'Visa Master home.', 'fa fa-cc-visa', ''),
(11463, 8, 'Activities', 'b2b_excursion/index.php', '4', '2', 'This Activity Master', 'fa fa-thumb-tack', ''),
(11464, 8, 'Sales Incentive', 'booker_incentive/booker_incentive.php', '5', '2', 'This is booker incentive module', 'fa fa-star', ''),
(11465, 8, 'Airline Topup', 'flight_supplier/index.php', '5', '2', 'This is airline supplier module', 'fa fa-handshake-o', ''),
(11466, 8, 'Visa Topup', 'visa_supplier/index.php', '5', '2', 'This is visa supplier module', 'fa fa-handshake-o', ''),
(11467, 8, 'Other Receipts', 'other_receipts/index.php', '5', '2', 'Other receipt resources.', 'fa fa-arrows', ''),
(11468, 8, 'CRM', '', '8', '1', 'Backoffice parent menu', 'fa fa-refresh', ''),
(11469, 8, 'Enquiry', 'attractions_offers_enquiry/enquiry/index.php', '8', '2', 'Here we save enquiry information.', 'fa fa-phone-square', ''),
(11470, 8, 'Supplier Quotation', 'vendor/quotation_request/index.php', '8', '2', 'This vendor quotation request.', 'fa fa-calculator', ''),
(11471, 8, 'Package Quotation', 'package_booking/quotation/home/index.php', '8', '2', 'This package booking quotation genrator home.', 'fa fa-file-text-o', ''),
(11472, 8, 'Group Quotation', 'package_booking/quotation/group_tour/index.php', '8', '2', 'This package booking quotation genrator home.', 'fa fa-file-text-o', ''),
(11473, 8, 'Hotel Quotation', 'hotel_quotation/index.php', '8', '2', 'This is hotel quotation.', 'fa fa-file-text-o', ''),
(11474, 8, 'Car Rental Quotation', 'package_booking/quotation/car_flight/car_rental/index.php', '8', '2', 'This package booking quotation genrator home.', 'fa fa-file-text-o', ''),
(11475, 8, 'Flight Quotation', 'package_booking/quotation/car_flight/flight/index.php', '8', '2', 'This package booking quotation genrator home.', 'fa fa-file-text-o', ''),
(11476, 8, 'ID Proof', 'booking_id_proof/upload_id_proof.php', '8', '2', 'This tourist payment installment update form.', 'fa fa-id-card-o', ''),
(11477, 8, 'Inventory', 'inventory/index.php', '8', '2', 'This is Inventory management.', 'fa fa-list-ul', ''),
(11478, 8, 'Sales', '#', '9', '1', 'This is booking parent menu', 'fa fa-credit-card', ''),
(11479, 8, 'Group Tour', 'booking/index.php', '9', '2', 'This is main group booking homepage.', 'fa fa-users', ''),
(11480, 8, 'Package Tour', 'package_booking/booking/index.php', '9', '2', 'This is Package Booking home Screen.', 'fa fa-user', ''),
(11481, 8, 'Hotel', 'hotels/booking/index.php', '9', '2', 'Here we make new hotel booking hotel.', 'fa fa-bed', ''),
(11482, 8, 'Flight', 'visa_passport_ticket/ticket/index.php', '9', '2', 'Train or Plane Ticket master home', 'fa fa-plane', ''),
(11483, 8, 'Train', 'visa_passport_ticket/train_ticket/index.php', '9', '2', 'Train or Plane Ticket master home', 'fa fa-subway', ''),
(11484, 8, 'Visa', 'visa_passport_ticket/visa/index.php', '9', '2', 'Visa master home', 'fa fa-cc-visa', ''),
(11485, 8, 'Bus', 'bus_booking/booking/index.php', '9', '2', 'Bus bookings', 'fa fa-bus', ''),
(11486, 8, 'Car Rental', 'car_rental/booking/index.php', '9', '2', 'Car Rental booking home', 'fa fa-car', ''),
(11487, 8, 'Activity', 'excursion/index.php', '9', '2', 'Foreign exchange booking', 'fa fa-thumb-tack', ''),
(11488, 8, 'Miscellaneous', 'miscellaneous/index.php', '9', '2', 'Miscellaneous bookings', 'fa fa-bed', ''),
(11489, 8, 'Forex', 'forex/booking/index.php', '9', '2', 'Foreign exchange booking', 'fa fa-money', ''),
(11490, 8, 'Passport', 'visa_passport_ticket/passport/index.php', '9', '2', 'Passport master home', 'fa fa-id-card-o', ''),
(11491, 8, 'Cancel / Refund', '', '10', '1', 'Here we make new hotel booking hotel.', 'fa fa-ban', ''),
(11492, 8, 'Car Rental Refund ', 'car_rental/refund/index.php', '10', '2', 'Car Rental refund booking', 'fa fa-angle-right', ''),
(11493, 8, 'Purchase', '', '11', '1', '', 'fa fa-handshake-o', ''),
(11494, 8, ' Purchase', 'vendor/dashboard/index.php', '11', '2', 'This vendor payment module dashboard.', 'fa fa-shopping-cart', ''),
(11495, 8, 'HR', '#', '14', '1', 'This is staff mgmt menu', 'fa fa-users', ''),
(11496, 8, 'User Activities', 'daily_activity/index.php', '14', '2', 'This is daily activities.', 'fa fa-calendar-check-o', ''),
(11497, 8, 'Performance Rating', 'employee/performance/index.php', '14', '2', 'Here we add and assign tasks to employee.', 'fa fa-thumb-tack', ''),
(11498, 8, 'Support', '#', '17', '1', 'This is promotions parent menu', 'fa fa-question', ''),
(11499, 4, 'Administration', '', '2', '1', 'Administrator Details', 'fa fa-user', ''),
(11500, 4, 'Branches', 'branches_and_locations/index.php', '2', '2', 'Contains Locations and Branches', 'fa fa-map-marker', ''),
(11501, 4, 'Roles', 'other_masters/roles/index.php', '2', '2', 'This is roles', 'fa fa-user', ''),
(11502, 4, 'Users', 'employee/master/index.php', '2', '2', 'This is employee master', 'fa fa-user-plus', ''),
(11503, 4, 'Customers', 'customer_master/index.php', '2', '2', 'Customers home.', 'fa fa-user', ''),
(11504, 4, 'Suppliers', '', '3', '1', 'This is vendor master parent menu.', 'fa fa-handshake-o', ''),
(11505, 4, 'Hotels', 'hotels/master/index.php', '3', '2', 'This is hotels master.', 'fa fa-bed', ''),
(11506, 4, 'DMC', 'dmc/index.php', '3', '2', 'This is main menu of DMC information.', 'fa fa-truck', ''),
(11507, 4, 'Visa', 'visa_passport_ticket/visa/vendor/index.php', '3', '2', 'This visa vendor.', 'fa fa-cc-visa', ''),
(11508, 4, 'Cruise', 'cruise/index.php', '3', '2', 'This Cruise vendor.', 'fa fa-ship', ''),
(11509, 4, 'Passport', 'visa_passport_ticket/passport/vendor/index.php', '3', '2', 'This passport vendor', 'fa fa-id-card-o', ''),
(11510, 4, 'Insurance', 'insuarance_vendor/index.php', '3', '2', 'This insuarance vendor', 'fa fa-shield', ''),
(11511, 4, 'Travel And Tours', '', '4', '1', 'Travel and Tour Details', 'fa fa-book', ''),
(11512, 4, 'Masters', 'other_masters/index.php', '4', '2', 'Here we add other masters like city, airport.', 'fa fa-paw', ''),
(11513, 4, 'Transfer', 'b2b_transfer/index.php', '4', '2', 'Here we add transfers.', 'fa fa-bus', ''),
(11514, 4, 'Group Tours', 'tours/master/index.php', '4', '2', 'This is tour master', 'fa fa-users', ''),
(11515, 4, 'Package Tours', 'custom_packages/master/index.php', '4', '2', 'This is Customized Packages', 'fa fa-user', ''),
(11516, 4, 'Visa', 'visa_master/index.php', '4', '2', 'Visa Master home.', 'fa fa-cc-visa', ''),
(11517, 4, 'CRM', '', '8', '1', 'Backoffice parent menu', 'fa fa-refresh', ''),
(11518, 4, 'Enquiry', 'attractions_offers_enquiry/enquiry/index.php', '8', '2', 'Here we save enquiry information.', 'fa fa-phone-square', ''),
(11519, 4, 'Supplier Quotation', 'vendor/quotation_request/index.php', '8', '2', 'This vendor quotation request.', 'fa fa-calculator', ''),
(11520, 4, 'Package Quotation', 'package_booking/quotation/home/index.php', '8', '2', 'This package booking quotation genrator home.', 'fa fa-file-text-o', ''),
(11521, 4, 'Group Quotation', 'package_booking/quotation/group_tour/index.php', '8', '2', 'This package booking quotation genrator home.', 'fa fa-file-text-o', ''),
(11522, 4, 'Hotel Quotation', 'hotel_quotation/index.php', '8', '2', 'This is hotel quotation.', 'fa fa-file-text-o', ''),
(11523, 4, 'Car Rental Quotation', 'package_booking/quotation/car_flight/car_rental/index.php', '8', '2', 'This package booking quotation genrator home.', 'fa fa-file-text-o', ''),
(11524, 4, 'Flight Quotation', 'package_booking/quotation/car_flight/flight/index.php', '8', '2', 'This package booking quotation genrator home.', 'fa fa-file-text-o', ''),
(11525, 4, 'ID Proof', 'booking_id_proof/upload_id_proof.php', '8', '2', 'This tourist payment installment update form.', 'fa fa-id-card-o', ''),
(11526, 4, 'Inventory', 'inventory/index.php', '8', '2', 'This is Inventory management.', 'fa fa-list-ul', ''),
(11527, 4, 'Sales', '#', '9', '1', 'This is booking parent menu', 'fa fa-credit-card', ''),
(11528, 4, 'Group Tour', 'booking/index.php', '9', '2', 'This is main group booking homepage.', 'fa fa-users', ''),
(11529, 4, 'Package Tour', 'package_booking/booking/index.php', '9', '2', 'This is Package Booking home Screen.', 'fa fa-user', ''),
(11530, 4, 'Hotel', 'hotels/booking/index.php', '9', '2', 'Here we make new hotel booking hotel.', 'fa fa-bed', ''),
(11531, 4, 'Flight', 'visa_passport_ticket/ticket/index.php', '9', '2', 'Train or Plane Ticket master home', 'fa fa-plane', ''),
(11532, 4, 'Train', 'visa_passport_ticket/train_ticket/index.php', '9', '2', 'Train or Plane Ticket master home', 'fa fa-subway', ''),
(11533, 4, 'Visa', 'visa_passport_ticket/visa/index.php', '9', '2', 'Visa master home', 'fa fa-cc-visa', ''),
(11534, 4, 'Bus', 'bus_booking/booking/index.php', '9', '2', 'Bus bookings', 'fa fa-bus', ''),
(11535, 4, 'Car Rental', 'car_rental/booking/index.php', '9', '2', 'Car Rental booking home', 'fa fa-car', ''),
(11536, 4, 'Activity', 'excursion/index.php', '9', '2', 'Foreign exchange booking', 'fa fa-thumb-tack', ''),
(11537, 4, 'Miscellaneous', 'miscellaneous/index.php', '9', '2', 'Miscellaneous bookings', 'fa fa-bed', ''),
(11538, 4, 'Forex', 'forex/booking/index.php', '9', '2', 'Foreign exchange booking', 'fa fa-money', ''),
(11539, 4, 'Passport', 'visa_passport_ticket/passport/index.php', '9', '2', 'Passport master home', 'fa fa-id-card-o', ''),
(11540, 4, 'Tasks', 'tasks/index.php', '14', '2', 'Here we add and assign tasks to employee.', 'fa fa-thumb-tack', ''),
(11541, 4, 'User Activities', 'daily_activity/index.php', '14', '2', 'This is daily activities.', 'fa fa-calendar-check-o', ''),
(12487, 6, 'Administration', '', '2', '1', 'Administrator Details', 'fa fa-user', ''),
(12488, 6, 'Branches', 'branches_and_locations/index.php', '2', '2', 'Contains Locations and Branches', 'fa fa-map-marker', ''),
(12489, 6, 'Company Profile', 'app_settings/index.php', '2', '2', 'These are initial app settings.', 'fa fa-cogs', ''),
(12490, 6, 'Business Rules', 'business_rules/index.php', '2', '2', 'These are initial app settings.', 'fa fa-cogs', ''),
(12491, 6, 'Roles', 'other_masters/roles/index.php', '2', '2', 'This is roles', 'fa fa-user', ''),
(12492, 6, 'Users', 'employee/master/index.php', '2', '2', 'This is employee master', 'fa fa-user-plus', ''),
(12493, 6, 'Customers', 'customer_master/index.php', '2', '2', 'Customers home.', 'fa fa-user', ''),
(12494, 6, 'Travel T/C', 'terms_and_conditions/index.php', '2', '2', 'Terms and conditions home', 'fa fa-list-ul', ''),
(12495, 6, 'Email Drafts', 'cms/email/index.php', '2', '2', 'SMS/EMAIL Drafts', 'fa fa-list-ul', ''),
(12496, 6, 'Tour Checklist', 'checklist/entities/index.php', '2', '2', 'This is group tour and package tour checklist.', 'fa fa-list-ul', ''),
(12497, 6, 'Suppliers', '', '3', '1', 'This is vendor master parent menu.', 'fa fa-handshake-o', ''),
(12498, 6, 'Hotels', 'hotels/master/index.php', '3', '2', 'This is hotels master.', 'fa fa-bed', ''),
(12499, 6, 'Transporter', 'transport_agency/master/index.php', '3', '2', 'This is Transport module master.', 'fa fa-car', ''),
(12500, 6, 'DMC', 'dmc/index.php', '3', '2', 'This is main menu of DMC information.', 'fa fa-truck', ''),
(12501, 6, 'Vehicle', 'car_rental/vendor/index.php', '3', '2', 'Vehicle agency', 'fa fa-car', ''),
(12502, 6, 'Visa', 'visa_passport_ticket/visa/vendor/index.php', '3', '2', 'This visa vendor.', 'fa fa-cc-visa', ''),
(12503, 6, 'Flight', 'visa_passport_ticket/ticket/vendor/index.php', '3', '2', 'This is Flight ticket vendor', 'fa fa-plane', ''),
(12504, 6, 'Activities', 'site_seeing/vendor/index.php', '3', '2', 'This Itinerary vendor', 'fa fa-thumb-tack', ''),
(12505, 6, 'Cruise', 'cruise/index.php', '3', '2', 'This Cruise vendor.', 'fa fa-ship', ''),
(12506, 6, 'Train', 'visa_passport_ticket/train_ticket/vendor/index.php', '3', '2', 'This is Train ticket vendor', 'fa fa-subway', ''),
(12507, 6, 'Insurance', 'insuarance_vendor/index.php', '3', '2', 'This insuarance vendor', 'fa fa-shield', ''),
(12508, 6, 'Others', 'other_vendor/index.php', '3', '2', 'Other vendors master', 'fa fa-arrows', ''),
(12509, 6, 'Supplier Contracts', 'supplier_packages/index.php', '3', '2', 'Supplier Packages', 'fa fa-handshake-o', ''),
(12510, 6, 'Travel And Tours', '', '4', '1', 'Travel and Tour Details', 'fa fa-book', ''),
(12511, 6, 'Masters', 'other_masters/index.php', '4', '2', 'Here we add other masters like city, airport.', 'fa fa-paw', ''),
(12512, 6, 'Transfer', 'b2b_transfer/index.php', '4', '2', 'Here we add transfers.', 'fa fa-bus', ''),
(12513, 6, 'Group Tours', 'tours/master/index.php', '4', '2', 'This is tour master', 'fa fa-users', ''),
(12514, 6, 'Package Tours', 'custom_packages/master/index.php', '4', '2', 'This is Customized Packages', 'fa fa-user', ''),
(12515, 6, 'Visa', 'visa_master/index.php', '4', '2', 'Visa Master home.', 'fa fa-cc-visa', ''),
(12516, 6, 'Activities', 'b2b_excursion/index.php', '4', '2', 'This Activity Master', 'fa fa-thumb-tack', ''),
(12517, 6, 'Enquiry', 'attractions_offers_enquiry/enquiry/index.php', '5', '2', 'Here we save enquiry information.', 'fa fa-phone-square', ''),
(12518, 6, 'Supplier Quotation', 'vendor/quotation_request/index.php', '5', '2', 'This vendor quotation request.', 'fa fa-calculator', ''),
(12519, 6, 'Package Quotation', 'package_booking/quotation/home/index.php', '5', '2', 'This package booking quotation genrator home.', 'fa fa-file-text-o', ''),
(12520, 6, 'Group Quotation', 'package_booking/quotation/group_tour/index.php', '5', '2', 'This package booking quotation genrator home.', 'fa fa-file-text-o', ''),
(12521, 6, 'Hotel Quotation', 'hotel_quotation/index.php', '5', '2', 'This is hotel quotation.', 'fa fa-file-text-o', ''),
(12522, 6, 'Car Rental Quotation', 'package_booking/quotation/car_flight/car_rental/index.php', '5', '2', 'This package booking quotation genrator home.', 'fa fa-file-text-o', ''),
(12523, 6, 'Flight Quotation', 'package_booking/quotation/car_flight/flight/index.php', '5', '2', 'This package booking quotation genrator home.', 'fa fa-file-text-o', ''),
(12524, 6, 'ID Proof', 'booking_id_proof/upload_id_proof.php', '5', '2', 'This tourist payment installment update form.', 'fa fa-id-card-o', ''),
(12525, 6, 'Inventory', 'inventory/index.php', '5', '2', 'This is Inventory management.', 'fa fa-list-ul', ''),
(12526, 6, 'Sales', '#', '6', '1', 'This is booking parent menu', 'fa fa-credit-card', ''),
(12527, 6, 'Group Tour', 'booking/index.php', '6', '2', 'This is main group booking homepage.', 'fa fa-users', ''),
(12528, 6, 'Package Tour', 'package_booking/booking/index.php', '6', '2', 'This is Package Booking home Screen.', 'fa fa-user', ''),
(12529, 6, 'Hotel', 'hotels/booking/index.php', '6', '2', 'Here we make new hotel booking hotel.', 'fa fa-bed', ''),
(12530, 6, 'Flight', 'visa_passport_ticket/ticket/index.php', '6', '2', 'Train or Plane Ticket master home', 'fa fa-plane', ''),
(12531, 6, 'Visa', 'visa_passport_ticket/visa/index.php', '6', '2', 'Visa master home', 'fa fa-cc-visa', ''),
(12532, 6, 'Bus', 'bus_booking/booking/index.php', '6', '2', 'Bus bookings', 'fa fa-bus', ''),
(12533, 6, 'Car Rental', 'car_rental/booking/index.php', '6', '2', 'Car Rental booking home', 'fa fa-car', ''),
(12534, 6, 'Miscellaneous', 'miscellaneous/index.php', '6', '2', 'Miscellaneous bookings', 'fa fa-bed', ''),
(12535, 6, 'Cancel / Refund', '', '7', '1', 'Here we make new hotel booking hotel.', 'fa fa-ban', ''),
(12536, 6, 'Complete Group Tour', 'tour_cancelation_and_refund/index.php', '7', '2', 'This is cancel tour form.', 'fa fa-angle-right', ''),
(12537, 6, 'Group Tour', 'traveler_cancelation_and_refund/index.php', '7', '2', 'This is cancel traveler form.', 'fa fa-angle-right', ''),
(12538, 6, 'Package Tour', 'package_booking/cancel_and_refund/cancel_booking/cancel_booking.php', '7', '2', 'This is cancel package booking.', 'fa fa-angle-right', ''),
(12539, 6, 'Car Rental Refund ', 'car_rental/refund/index.php', '7', '2', 'Car Rental refund booking', 'fa fa-angle-right', ''),
(12540, 6, 'Visa', 'visa_passport_ticket/visa/cancel_and_refund/index.php', '7', '2', 'Visa cancel and refund', 'fa fa-angle-right', ''),
(12541, 6, 'Flight', 'visa_passport_ticket/ticket/cancel_and_refund/index.php', '7', '2', 'Ticket cancel and refund', 'fa fa-angle-right', ''),
(12542, 6, 'Train', 'visa_passport_ticket/train_ticket/cancel_and_refund/index.php', '7', '2', 'Ticket cancel and refund', 'fa fa-angle-right', ''),
(12543, 6, 'Hotel', 'hotels/cancel_and_refund/index.php', '7', '2', 'Hotel booking cancel and refund', 'fa fa-angle-right', ''),
(12544, 6, 'Bus', 'bus_booking/refund/index.php', '7', '2', 'This bus booking refund dashboard.', 'fa fa-angle-right', ''),
(12545, 6, 'Activity', 'excursion/cancel_and_refund/index.php', '7', '2', 'Activity cancel and refund', 'fa fa-angle-right', ''),
(12546, 6, 'Miscellaneous', 'miscellaneous/cancel_and_refund/index.php', '7', '2', 'Miscellaneous cancel and refund', 'fa fa-angle-right', ''),
(12547, 6, 'Purchase', '', '8', '1', '', 'fa fa-handshake-o', ''),
(12548, 6, ' Purchase', 'vendor/dashboard/index.php', '8', '2', 'This vendor payment module dashboard.', 'fa fa-shopping-cart', ''),
(12549, 6, ' Cancel / Refund ', 'vendor/refund/index.php', '8', '2', 'This vendor refund module dashboard.', 'fa fa-undo', ''),
(12550, 6, 'HR', '#', '9', '1', 'This is staff mgmt menu', 'fa fa-users', ''),
(12551, 6, 'Attendance', 'employee/salary_and_attendance/index.php', '9', '2', 'Here we add and assign tasks to employee.', 'fa fa-hand-pointer-o', ''),
(12552, 6, 'Leaves', 'leave_magt/index.php', '9', '2', 'Here we add and assign tasks to employee.', 'fa fa-thumb-tack', ''),
(12553, 6, 'Tasks', 'tasks/index.php', '9', '2', 'Here we add and assign tasks to employee.', 'fa fa-thumb-tack', ''),
(12554, 6, 'User Activities', 'daily_activity/index.php', '9', '2', 'This is daily activities.', 'fa fa-calendar-check-o', ''),
(12555, 6, 'Performance Rating', 'employee/performance/index.php', '9', '2', 'Here we add and assign tasks to employee.', 'fa fa-thumb-tack', ''),
(12556, 6, 'Log Register', 'employee/user_login/index.php', '9', '2', 'This is user login.', 'fa fa-sign-in', ''),
(12557, 6, 'Promotion', '#', '10', '1', 'This is promotions parent menu', 'fa fa-bullhorn', ''),
(12558, 6, 'SMS', 'promotional_sms/index.php', '10', '2', 'Here we manage promotional sms.', 'fa fa-mobile', ''),
(12559, 6, 'Email', 'promotional_email/index.php', '10', '2', 'Here we manage promotional sms.', 'fa fa-envelope', ''),
(12560, 6, 'SightSeeing', 'attractions_offers_enquiry/forth_coming_attractions/fouth_coming_attractions_master.php', '10', '2', 'This fourth coming attractions master.', 'fa fa-lightbulb-o', ''),
(12561, 6, 'Offers', 'attractions_offers_enquiry/upcoming_tours/upcoming_tours_offer_master.php', '10', '2', 'Upcoming tour offers parent menu.', 'fa fa-gift', ''),
(12562, 6, 'Reports', '#', '11', '1', 'This is MIS parent menu', 'fa fa-line-chart', ''),
(12563, 6, 'Sales', 'reports/reports_homepage.php', '11', '2', 'This is MIS parent menu', 'fa fa-pie-chart', ''),
(12564, 6, 'Business', 'reports/business_reports/index.php', '11', '2', 'This is MIS parent menu', 'fa fa-line-chart', ''),
(12565, 6, 'HR', 'reports/staff_mgmt/index.php', '11', '2', 'This is performance report menu', 'fa fa-bar-chart', ''),
(12566, 6, 'Accounts', '', '12', '1', 'Accounting master parent', 'fa fa-money', ''),
(12567, 6, 'Ledgers', 'ledgers/index.php', '12', '2', 'Group Master and Ledger Master information', 'fa fa-cog', ''),
(12568, 6, 'Receipt/Payment/JV', 'finance_master/receipt_payment/index.php', '12', '2', 'Receipt/Payment/JV information', 'fa fa-list-ol', ''),
(12569, 6, 'Bank Vouchers', 'bank_vouchers/index.php', '12', '2', 'Bank Master information', 'fa fa-university', ''),
(12570, 6, 'Clearance', 'finance_master/cheque_clearance/index.php', '12', '2', 'Cheque clearance home', 'fa fa-cc', ''),
(12571, 6, 'Expenses', 'other_expense/index.php', '12', '2', 'This is other expense home.', 'fa fa-building-o', ''),
(12572, 6, 'SAC Code', 'finance_master/sac_master/index.php', '12', '2', 'SAC Master information', 'fa fa-list-ol', ''),
(12573, 6, 'Other Receipts', 'other_receipts/index.php', '12', '2', 'Other receipt resources.', 'fa fa-arrows', ''),
(12574, 6, 'Online Leads', 'online_leads/index.php', '15', '1', 'Social Media Leads Retrieval', 'fa fa-phone-square', ''),
(12575, 6, 'Support', '#', '16', '1', 'This is promotions parent menu', 'fa fa-question', ''),
(12576, 6, 'Beginners Guide', 'beginners_guide.php', '16', '2', 'Training', 'fa fa-book', ''),
(12577, 6, 'Accounts Guide', 'accounts_guide.php', '16', '2', 'Training', 'fa fa-book', ''),
(12578, 6, 'Training', 'dashboard/dashboard_main.php', '16', '2', 'Training', 'fa fa-laptop', ''),
(12579, 6, 'Data Backup', 'backup_installer/index.php', '16', '2', 'Data Backup', 'fa fa-download', ''),
(13175, 7, 'Administration', '', '2', '1', 'Administrator Details', 'fa fa-user', ''),
(13176, 7, 'Branches', 'branches_and_locations/index.php', '2', '2', 'Contains Locations and Branches', 'fa fa-map-marker', ''),
(13177, 7, 'Company Profile', 'app_settings/index.php', '2', '2', 'These are initial app settings.', 'fa fa-cogs', ''),
(13178, 7, 'Business Rules', 'business_rules/index.php', '2', '2', 'These are initial app settings.', 'fa fa-cogs', ''),
(13179, 7, 'Roles', 'other_masters/roles/index.php', '2', '2', 'This is roles', 'fa fa-user', ''),
(13180, 7, 'Users', 'employee/master/index.php', '2', '2', 'This is employee master', 'fa fa-user-plus', ''),
(13181, 7, 'Customers', 'customer_master/index.php', '2', '2', 'Customers home.', 'fa fa-user', ''),
(13182, 7, 'Travel T/C', 'terms_and_conditions/index.php', '2', '2', 'Terms and conditions home', 'fa fa-list-ul', ''),
(13183, 7, 'Email Drafts', 'cms/email/index.php', '2', '2', 'SMS/EMAIL Drafts', 'fa fa-list-ul', ''),
(13184, 7, 'Tour Checklist', 'checklist/entities/index.php', '2', '2', 'This is group tour and package tour checklist.', 'fa fa-list-ul', ''),
(13185, 7, 'Suppliers', '', '3', '1', 'This is vendor master parent menu.', 'fa fa-handshake-o', ''),
(13186, 7, 'Hotels', 'hotels/master/index.php', '3', '2', 'This is hotels master.', 'fa fa-bed', ''),
(13187, 7, 'Transporter', 'transport_agency/master/index.php', '3', '2', 'This is Transport module master.', 'fa fa-car', ''),
(13188, 7, 'DMC', 'dmc/index.php', '3', '2', 'This is main menu of DMC information.', 'fa fa-truck', ''),
(13189, 7, 'Vehicle', 'car_rental/vendor/index.php', '3', '2', 'Vehicle agency', 'fa fa-car', ''),
(13190, 7, 'Visa', 'visa_passport_ticket/visa/vendor/index.php', '3', '2', 'This visa vendor.', 'fa fa-cc-visa', ''),
(13191, 7, 'Flight', 'visa_passport_ticket/ticket/vendor/index.php', '3', '2', 'This is Flight ticket vendor', 'fa fa-plane', ''),
(13192, 7, 'Activities', 'site_seeing/vendor/index.php', '3', '2', 'This Itinerary vendor', 'fa fa-thumb-tack', ''),
(13193, 7, 'Cruise', 'cruise/index.php', '3', '2', 'This Cruise vendor.', 'fa fa-ship', ''),
(13194, 7, 'Train', 'visa_passport_ticket/train_ticket/vendor/index.php', '3', '2', 'This is Train ticket vendor', 'fa fa-subway', ''),
(13195, 7, 'Insurance', 'insuarance_vendor/index.php', '3', '2', 'This insuarance vendor', 'fa fa-shield', ''),
(13196, 7, 'Others', 'other_vendor/index.php', '3', '2', 'Other vendors master', 'fa fa-arrows', ''),
(13197, 7, 'Supplier Contracts', 'supplier_packages/index.php', '3', '2', 'Supplier Packages', 'fa fa-handshake-o', ''),
(13198, 7, 'Travel And Tours', '', '4', '1', 'Travel and Tour Details', 'fa fa-book', ''),
(13199, 7, 'Masters', 'other_masters/index.php', '4', '2', 'Here we add other masters like city, airport.', 'fa fa-paw', ''),
(13200, 7, 'Transfer', 'b2b_transfer/index.php', '4', '2', 'Here we add transfers.', 'fa fa-bus', ''),
(13201, 7, 'Group Tours', 'tours/master/index.php', '4', '2', 'This is tour master', 'fa fa-users', ''),
(13202, 7, 'Package Tours', 'custom_packages/master/index.php', '4', '2', 'This is Customized Packages', 'fa fa-user', ''),
(13203, 7, 'Visa', 'visa_master/index.php', '4', '2', 'Visa Master home.', 'fa fa-cc-visa', ''),
(13204, 7, 'Activities', 'b2b_excursion/index.php', '4', '2', 'This Activity Master', 'fa fa-thumb-tack', ''),
(13205, 7, 'CRM', '', '5', '1', 'Backoffice parent menu', 'fa fa-refresh', ''),
(13206, 7, 'Enquiry', 'attractions_offers_enquiry/enquiry/index.php', '5', '2', 'Here we save enquiry information.', 'fa fa-phone-square', ''),
(13207, 7, 'Supplier Quotation', 'vendor/quotation_request/index.php', '5', '2', 'This vendor quotation request.', 'fa fa-calculator', ''),
(13208, 7, 'Package Quotation', 'package_booking/quotation/home/index.php', '5', '2', 'This package booking quotation genrator home.', 'fa fa-file-text-o', ''),
(13209, 7, 'Group Quotation', 'package_booking/quotation/group_tour/index.php', '5', '2', 'This package booking quotation genrator home.', 'fa fa-file-text-o', ''),
(13210, 7, 'Hotel Quotation', 'hotel_quotation/index.php', '5', '2', 'This is hotel quotation.', 'fa fa-file-text-o', ''),
(13211, 7, 'Car Rental Quotation', 'package_booking/quotation/car_flight/car_rental/index.php', '5', '2', 'This package booking quotation genrator home.', 'fa fa-file-text-o', ''),
(13212, 7, 'Flight Quotation', 'package_booking/quotation/car_flight/flight/index.php', '5', '2', 'This package booking quotation genrator home.', 'fa fa-file-text-o', ''),
(13213, 7, 'ID Proof', 'booking_id_proof/upload_id_proof.php', '5', '2', 'This tourist payment installment update form.', 'fa fa-id-card-o', ''),
(13214, 7, 'Inventory', 'inventory/index.php', '5', '2', 'This is Inventory management.', 'fa fa-list-ul', ''),
(13215, 7, 'Sales', '#', '6', '1', 'This is booking parent menu', 'fa fa-credit-card', ''),
(13216, 7, 'Group Tour', 'booking/index.php', '6', '2', 'This is main group booking homepage.', 'fa fa-users', ''),
(13217, 7, 'Package Tour', 'package_booking/booking/index.php', '6', '2', 'This is Package Booking home Screen.', 'fa fa-user', ''),
(13218, 7, 'Hotel', 'hotels/booking/index.php', '6', '2', 'Here we make new hotel booking hotel.', 'fa fa-bed', ''),
(13219, 7, 'Flight', 'visa_passport_ticket/ticket/index.php', '6', '2', 'Train or Plane Ticket master home', 'fa fa-plane', ''),
(13220, 7, 'Visa', 'visa_passport_ticket/visa/index.php', '6', '2', 'Visa master home', 'fa fa-cc-visa', ''),
(13221, 7, 'Bus', 'bus_booking/booking/index.php', '6', '2', 'Bus bookings', 'fa fa-bus', ''),
(13222, 7, 'Car Rental', 'car_rental/booking/index.php', '6', '2', 'Car Rental booking home', 'fa fa-car', ''),
(13223, 7, 'Miscellaneous', 'miscellaneous/index.php', '6', '2', 'Miscellaneous bookings', 'fa fa-bed', ''),
(13224, 7, 'Cancel / Refund', '', '7', '1', 'Here we make new hotel booking hotel.', 'fa fa-ban', ''),
(13225, 7, 'Complete Group Tour', 'tour_cancelation_and_refund/index.php', '7', '2', 'This is cancel tour form.', 'fa fa-angle-right', ''),
(13226, 7, 'Group Tour', 'traveler_cancelation_and_refund/index.php', '7', '2', 'This is cancel traveler form.', 'fa fa-angle-right', ''),
(13227, 7, 'Package Tour', 'package_booking/cancel_and_refund/cancel_booking/cancel_booking.php', '7', '2', 'This is cancel package booking.', 'fa fa-angle-right', ''),
(13228, 7, 'Car Rental Refund ', 'car_rental/refund/index.php', '7', '2', 'Car Rental refund booking', 'fa fa-angle-right', ''),
(13229, 7, 'Visa', 'visa_passport_ticket/visa/cancel_and_refund/index.php', '7', '2', 'Visa cancel and refund', 'fa fa-angle-right', ''),
(13230, 7, 'Flight', 'visa_passport_ticket/ticket/cancel_and_refund/index.php', '7', '2', 'Ticket cancel and refund', 'fa fa-angle-right', ''),
(13231, 7, 'Train', 'visa_passport_ticket/train_ticket/cancel_and_refund/index.php', '7', '2', 'Ticket cancel and refund', 'fa fa-angle-right', ''),
(13232, 7, 'Hotel', 'hotels/cancel_and_refund/index.php', '7', '2', 'Hotel booking cancel and refund', 'fa fa-angle-right', ''),
(13233, 7, 'Bus', 'bus_booking/refund/index.php', '7', '2', 'This bus booking refund dashboard.', 'fa fa-angle-right', ''),
(13234, 7, 'Activity', 'excursion/cancel_and_refund/index.php', '7', '2', 'Activity cancel and refund', 'fa fa-angle-right', ''),
(13235, 7, 'Miscellaneous', 'miscellaneous/cancel_and_refund/index.php', '7', '2', 'Miscellaneous cancel and refund', 'fa fa-angle-right', ''),
(13236, 7, 'Purchase', '', '8', '1', '', 'fa fa-handshake-o', ''),
(13237, 7, ' Purchase', 'vendor/dashboard/index.php', '8', '2', 'This vendor payment module dashboard.', 'fa fa-shopping-cart', ''),
(13238, 7, ' Cancel / Refund ', 'vendor/refund/index.php', '8', '2', 'This vendor refund module dashboard.', 'fa fa-undo', ''),
(13239, 7, 'HR', '#', '9', '1', 'This is staff mgmt menu', 'fa fa-users', ''),
(13240, 7, 'Attendance', 'employee/salary_and_attendance/index.php', '9', '2', 'Here we add and assign tasks to employee.', 'fa fa-hand-pointer-o', ''),
(13241, 7, 'Leaves', 'leave_magt/index.php', '9', '2', 'Here we add and assign tasks to employee.', 'fa fa-thumb-tack', ''),
(13242, 7, 'Tasks', 'tasks/index.php', '9', '2', 'Here we add and assign tasks to employee.', 'fa fa-thumb-tack', ''),
(13243, 7, 'User Activities', 'daily_activity/index.php', '9', '2', 'This is daily activities.', 'fa fa-calendar-check-o', ''),
(13244, 7, 'Performance Rating', 'employee/performance/index.php', '9', '2', 'Here we add and assign tasks to employee.', 'fa fa-thumb-tack', ''),
(13245, 7, 'Log Register', 'employee/user_login/index.php', '9', '2', 'This is user login.', 'fa fa-sign-in', ''),
(13246, 7, 'Promotion', '#', '10', '1', 'This is promotions parent menu', 'fa fa-bullhorn', ''),
(13247, 7, 'SMS', 'promotional_sms/index.php', '10', '2', 'Here we manage promotional sms.', 'fa fa-mobile', ''),
(13248, 7, 'Email', 'promotional_email/index.php', '10', '2', 'Here we manage promotional sms.', 'fa fa-envelope', ''),
(13249, 7, 'SightSeeing', 'attractions_offers_enquiry/forth_coming_attractions/fouth_coming_attractions_master.php', '10', '2', 'This fourth coming attractions master.', 'fa fa-lightbulb-o', ''),
(13250, 7, 'Offers', 'attractions_offers_enquiry/upcoming_tours/upcoming_tours_offer_master.php', '10', '2', 'Upcoming tour offers parent menu.', 'fa fa-gift', ''),
(13251, 7, 'Reports', '#', '11', '1', 'This is MIS parent menu', 'fa fa-line-chart', ''),
(13252, 7, 'Sales', 'reports/reports_homepage.php', '11', '2', 'This is MIS parent menu', 'fa fa-pie-chart', ''),
(13253, 7, 'Business', 'reports/business_reports/index.php', '11', '2', 'This is MIS parent menu', 'fa fa-line-chart', '');
INSERT INTO `user_assigned_roles` (`id`, `role_id`, `name`, `link`, `rank`, `priority`, `description`, `icon`, `title`) VALUES
(13254, 7, 'HR', 'reports/staff_mgmt/index.php', '11', '2', 'This is performance report menu', 'fa fa-users', ''),
(13255, 7, 'Accounts', 'finance_master/reports/index.php', '11', '2', 'Finance Reports master', 'fa fa-usd', ''),
(13256, 7, 'Accounts', '', '12', '1', 'Accounting master parent', 'fa fa-money', ''),
(13257, 7, 'Ledgers', 'ledgers/index.php', '12', '2', 'Group Master and Ledger Master information', 'fa fa-cog', ''),
(13258, 7, 'Receipt/Payment/JV', 'finance_master/receipt_payment/index.php', '12', '2', 'Receipt/Payment/JV information', 'fa fa-list-ol', ''),
(13259, 7, 'Bank Vouchers', 'bank_vouchers/index.php', '12', '2', 'Bank Master information', 'fa fa-university', ''),
(13260, 7, 'Clearance', 'finance_master/cheque_clearance/index.php', '12', '2', 'Cheque clearance home', 'fa fa-cc', ''),
(13261, 7, 'Expenses', 'other_expense/index.php', '12', '2', 'This is other expense home.', 'fa fa-building-o', ''),
(13262, 7, 'Sales Incentive', 'booker_incentive/booker_incentive.php', '12', '2', 'This is booker incentive module', 'fa fa-star', ''),
(13263, 7, 'SAC Code', 'finance_master/sac_master/index.php', '12', '2', 'SAC Master information', 'fa fa-list-ol', ''),
(13264, 7, 'Other Receipts', 'other_receipts/index.php', '12', '2', 'Other receipt resources.', 'fa fa-arrows', ''),
(13265, 7, 'Support', '#', '16', '1', 'This is promotions parent menu', 'fa fa-question', ''),
(13266, 7, 'Beginners Guide', 'beginners_guide.php', '16', '2', 'Training', 'fa fa-book', ''),
(13267, 7, 'Accounts Guide', 'accounts_guide.php', '16', '2', 'Training', 'fa fa-book', ''),
(13268, 7, 'Training', 'dashboard/dashboard_main.php', '16', '2', 'Training', 'fa fa-laptop', ''),
(13269, 7, 'Data Backup', 'backup_installer/index.php', '16', '2', 'Data Backup', 'fa fa-download', ''),
(13386, 5, 'Administration', '', '2', '1', 'Administrator Details', 'fa fa-user', ''),
(13387, 5, 'Branches', 'branches_and_locations/index.php', '2', '2', 'Contains Locations and Branches', 'fa fa-map-marker', ''),
(13388, 5, 'Company Profile', 'app_settings/index.php', '2', '2', 'These are initial app settings.', 'fa fa-cogs', ''),
(13389, 5, 'Business Rules', 'business_rules/index.php', '2', '2', 'These are initial app settings.', 'fa fa-cogs', ''),
(13390, 5, 'Roles', 'other_masters/roles/index.php', '2', '2', 'This is roles', 'fa fa-user', ''),
(13391, 5, 'Users', 'employee/master/index.php', '2', '2', 'This is employee master', 'fa fa-user-plus', ''),
(13392, 5, 'Customers', 'customer_master/index.php', '2', '2', 'Customers home.', 'fa fa-user', ''),
(13393, 5, 'Travel T/C', 'terms_and_conditions/index.php', '2', '2', 'Terms and conditions home', 'fa fa-list-ul', ''),
(13394, 5, 'Email Drafts', 'cms/email/index.php', '2', '2', 'SMS/EMAIL Drafts', 'fa fa-list-ul', ''),
(13395, 5, 'Tour Checklist', 'checklist/entities/index.php', '2', '2', 'This is group tour and package tour checklist.', 'fa fa-list-ul', ''),
(13396, 5, 'Suppliers', '', '3', '1', 'This is vendor master parent menu.', 'fa fa-handshake-o', ''),
(13397, 5, 'Hotels', 'hotels/master/index.php', '3', '2', 'This is hotels master.', 'fa fa-bed', ''),
(13398, 5, 'Transporter', 'transport_agency/master/index.php', '3', '2', 'This is Transport module master.', 'fa fa-car', ''),
(13399, 5, 'DMC', 'dmc/index.php', '3', '2', 'This is main menu of DMC information.', 'fa fa-truck', ''),
(13400, 5, 'Vehicle', 'car_rental/vendor/index.php', '3', '2', 'Vehicle agency', 'fa fa-car', ''),
(13401, 5, 'Visa', 'visa_passport_ticket/visa/vendor/index.php', '3', '2', 'This visa vendor.', 'fa fa-cc-visa', ''),
(13402, 5, 'Flight', 'visa_passport_ticket/ticket/vendor/index.php', '3', '2', 'This is Flight ticket vendor', 'fa fa-plane', ''),
(13403, 5, 'Activities', 'site_seeing/vendor/index.php', '3', '2', 'This Itinerary vendor', 'fa fa-thumb-tack', ''),
(13404, 5, 'Cruise', 'cruise/index.php', '3', '2', 'This Cruise vendor.', 'fa fa-ship', ''),
(13405, 5, 'Train', 'visa_passport_ticket/train_ticket/vendor/index.php', '3', '2', 'This is Train ticket vendor', 'fa fa-subway', ''),
(13406, 5, 'Insurance', 'insuarance_vendor/index.php', '3', '2', 'This insuarance vendor', 'fa fa-shield', ''),
(13407, 5, 'Others', 'other_vendor/index.php', '3', '2', 'Other vendors master', 'fa fa-arrows', ''),
(13408, 5, 'Supplier Contracts', 'supplier_packages/index.php', '3', '2', 'Supplier Packages', 'fa fa-handshake-o', ''),
(13409, 5, 'Travel And Tours', '', '4', '1', 'Travel and Tour Details', 'fa fa-book', ''),
(13410, 5, 'Masters', 'other_masters/index.php', '4', '2', 'Here we add other masters like city, airport.', 'fa fa-paw', ''),
(13411, 5, 'Transfer', 'b2b_transfer/index.php', '4', '2', 'Here we add transfers.', 'fa fa-bus', ''),
(13412, 5, 'Group Tours', 'tours/master/index.php', '4', '2', 'This is tour master', 'fa fa-users', ''),
(13413, 5, 'Package Tours', 'custom_packages/master/index.php', '4', '2', 'This is Customized Packages', 'fa fa-user', ''),
(13414, 5, 'Visa', 'visa_master/index.php', '4', '2', 'Visa Master home.', 'fa fa-cc-visa', ''),
(13415, 5, 'Activities', 'b2b_excursion/index.php', '4', '2', 'This Activity Master', 'fa fa-thumb-tack', ''),
(13416, 5, 'CRM', '', '5', '1', 'Backoffice parent menu', 'fa fa-refresh', ''),
(13417, 5, 'Enquiry', 'attractions_offers_enquiry/enquiry/index.php', '5', '2', 'Here we save enquiry information.', 'fa fa-phone-square', ''),
(13418, 5, 'Supplier Quotation', 'vendor/quotation_request/index.php', '5', '2', 'This vendor quotation request.', 'fa fa-calculator', ''),
(13419, 5, 'Package Quotation', 'package_booking/quotation/home/index.php', '5', '2', 'This package booking quotation genrator home.', 'fa fa-file-text-o', ''),
(13420, 5, 'Group Quotation', 'package_booking/quotation/group_tour/index.php', '5', '2', 'This package booking quotation genrator home.', 'fa fa-file-text-o', ''),
(13421, 5, 'Hotel Quotation', 'hotel_quotation/index.php', '5', '2', 'This is hotel quotation.', 'fa fa-file-text-o', ''),
(13422, 5, 'Car Rental Quotation', 'package_booking/quotation/car_flight/car_rental/index.php', '5', '2', 'This package booking quotation genrator home.', 'fa fa-file-text-o', ''),
(13423, 5, 'Flight Quotation', 'package_booking/quotation/car_flight/flight/index.php', '5', '2', 'This package booking quotation genrator home.', 'fa fa-file-text-o', ''),
(13424, 5, 'ID Proof', 'booking_id_proof/upload_id_proof.php', '5', '2', 'This tourist payment installment update form.', 'fa fa-id-card-o', ''),
(13425, 5, 'Inventory', 'inventory/index.php', '5', '2', 'This is Inventory management.', 'fa fa-list-ul', ''),
(13426, 5, 'Sales', '#', '6', '1', 'This is booking parent menu', 'fa fa-credit-card', ''),
(13427, 5, 'Group Tour', 'booking/index.php', '6', '2', 'This is main group booking homepage.', 'fa fa-users', ''),
(13428, 5, 'Package Tour', 'package_booking/booking/index.php', '6', '2', 'This is Package Booking home Screen.', 'fa fa-user', ''),
(13429, 5, 'Hotel', 'hotels/booking/index.php', '6', '2', 'Here we make new hotel booking hotel.', 'fa fa-bed', ''),
(13430, 5, 'Flight', 'visa_passport_ticket/ticket/index.php', '6', '2', 'Train or Plane Ticket master home', 'fa fa-plane', ''),
(13431, 5, 'Train', 'visa_passport_ticket/train_ticket/index.php', '6', '2', 'Train or Plane Ticket master home', 'fa fa-subway', ''),
(13432, 5, 'Visa', 'visa_passport_ticket/visa/index.php', '6', '2', 'Visa master home', 'fa fa-cc-visa', ''),
(13433, 5, 'Bus', 'bus_booking/booking/index.php', '6', '2', 'Bus bookings', 'fa fa-bus', ''),
(13434, 5, 'Car Rental', 'car_rental/booking/index.php', '6', '2', 'Car Rental booking home', 'fa fa-car', ''),
(13435, 5, 'Activity', 'excursion/index.php', '6', '2', 'Foreign exchange booking', 'fa fa-thumb-tack', ''),
(13436, 5, 'Miscellaneous', 'miscellaneous/index.php', '6', '2', 'Miscellaneous bookings', 'fa fa-bed', ''),
(13437, 5, 'Cancel / Refund', '', '7', '1', 'Here we make new hotel booking hotel.', 'fa fa-ban', ''),
(13438, 5, 'Complete Group Tour', 'tour_cancelation_and_refund/index.php', '7', '2', 'This is cancel tour form.', 'fa fa-angle-right', ''),
(13439, 5, 'Group Tour', 'traveler_cancelation_and_refund/index.php', '7', '2', 'This is cancel traveler form.', 'fa fa-angle-right', ''),
(13440, 5, 'Package Tour', 'package_booking/cancel_and_refund/cancel_booking/cancel_booking.php', '7', '2', 'This is cancel package booking.', 'fa fa-angle-right', ''),
(13441, 5, 'Car Rental Refund ', 'car_rental/refund/index.php', '7', '2', 'Car Rental refund booking', 'fa fa-angle-right', ''),
(13442, 5, 'Purchase', '', '8', '1', '', 'fa fa-handshake-o', ''),
(13443, 5, ' Purchase', 'vendor/dashboard/index.php', '8', '2', 'This vendor payment module dashboard.', 'fa fa-shopping-cart', ''),
(13444, 5, 'HR', '#', '9', '1', 'This is staff mgmt menu', 'fa fa-users', ''),
(13445, 5, 'Attendance', 'employee/salary_and_attendance/index.php', '9', '2', 'Here we add and assign tasks to employee.', 'fa fa-hand-pointer-o', ''),
(13446, 5, 'Leaves', 'leave_magt/index.php', '9', '2', 'Here we add and assign tasks to employee.', 'fa fa-thumb-tack', ''),
(13447, 5, 'Tasks', 'tasks/index.php', '9', '2', 'Here we add and assign tasks to employee.', 'fa fa-thumb-tack', ''),
(13448, 5, 'Performance Rating', 'employee/performance/index.php', '9', '2', 'Here we add and assign tasks to employee.', 'fa fa-thumb-tack', ''),
(13449, 5, 'Log Register', 'employee/user_login/index.php', '9', '2', 'This is user login.', 'fa fa-sign-in', ''),
(13450, 5, 'Promotion', '#', '10', '1', 'This is promotions parent menu', 'fa fa-bullhorn', ''),
(13451, 5, 'SMS', 'promotional_sms/index.php', '10', '2', 'Here we manage promotional sms.', 'fa fa-mobile', ''),
(13452, 5, 'Email', 'promotional_email/index.php', '10', '2', 'Here we manage promotional sms.', 'fa fa-envelope', ''),
(13453, 5, 'SightSeeing', 'attractions_offers_enquiry/forth_coming_attractions/fouth_coming_attractions_master.php', '10', '2', 'This fourth coming attractions master.', 'fa fa-lightbulb-o', ''),
(13454, 5, 'Offers', 'attractions_offers_enquiry/upcoming_tours/upcoming_tours_offer_master.php', '10', '2', 'Upcoming tour offers parent menu.', 'fa fa-gift', ''),
(13455, 5, 'Reports', '#', '11', '1', 'This is MIS parent menu', 'fa fa-line-chart', ''),
(13456, 5, 'Sales', 'reports/reports_homepage.php', '11', '2', 'This is MIS parent menu', 'fa fa-pie-chart', ''),
(13457, 5, 'Business', 'reports/business_reports/index.php', '11', '2', 'This is MIS parent menu', 'fa fa-line-chart', ''),
(13458, 5, 'HR', 'reports/staff_mgmt/index.php', '11', '2', 'This is performance report menu', 'fa fa-users', ''),
(13459, 5, 'Accounts', 'finance_master/reports/index.php', '11', '2', 'Finance Reports master', 'fa fa-usd', ''),
(13460, 5, 'Accounts', '', '12', '1', 'Accounting master parent', 'fa fa-money', ''),
(13461, 5, 'Ledgers', 'ledgers/index.php', '12', '2', 'Group Master and Ledger Master information', 'fa fa-cog', ''),
(13462, 5, 'Bank Vouchers', 'bank_vouchers/index.php', '12', '2', 'Bank Master information', 'fa fa-university', ''),
(13463, 5, 'Clearance', 'finance_master/cheque_clearance/index.php', '12', '2', 'Cheque clearance home', 'fa fa-cc', ''),
(13464, 5, 'Expenses', 'other_expense/index.php', '12', '2', 'This is other expense home.', 'fa fa-building-o', ''),
(13465, 5, 'SAC Code', 'finance_master/sac_master/index.php', '12', '2', 'SAC Master information', 'fa fa-list-ol', ''),
(13466, 5, 'Other Receipts', 'other_receipts/index.php', '12', '2', 'Other receipt resources.', 'fa fa-arrows', ''),
(13467, 5, 'B2B', '', '13', '1', 'B2B parent menu', 'fa fa-refresh', ''),
(13468, 5, 'Settings', 'b2b_settings/index.php', '13', '2', 'These are initial b2b settings.', 'fa fa-cogs', ''),
(13469, 5, 'Agent', 'b2b_customer/index.php', '13', '2', 'B2B Customers home.', 'fa fa-user-plus', ''),
(13470, 5, 'Quotation', 'b2b_customer/quotation/index.php', '13', '2', 'B2B Quotations home.', 'fa fa-file-text-o', ''),
(13471, 5, 'Hotel Availability', 'b2b_customer/availability_request/index.php', '13', '2', 'B2B Hotel Availability home.', 'fa fa-file-text-o', ''),
(13472, 5, 'Sale', 'b2b_sale/index.php', '13', '2', 'B2B bookings', 'fa fa-user-plus', ''),
(13473, 5, ' Cancel / Refund ', 'b2b_cancel_refund/index.php', '13', '2', 'Cancel and Refund for B2B sales', 'fa fa-undo', ''),
(13474, 5, 'B2C', '', '14', '1', 'B2C parent menu', 'fa fa-refresh', ''),
(13475, 5, 'Settings', 'b2c/index.php', '14', '2', 'These are initial b2b settings.', 'fa fa-cogs', ''),
(13476, 5, 'Quotation', 'b2c/quotations/index.php', '14', '2', 'B2C Quotations home.', 'fa fa-file-text-o', ''),
(13477, 5, 'Sale', 'b2c/sales/index.php', '14', '2', 'B2C bookings', 'fa fa-user-plus', ''),
(13478, 5, 'Support', '#', '16', '1', 'This is promotions parent menu', 'fa fa-question', ''),
(13479, 5, 'Beginners Guide', 'beginners_guide.php', '16', '2', 'Training', 'fa fa-book', ''),
(13480, 5, 'Accounts Guide', 'accounts_guide.php', '16', '2', 'Training', 'fa fa-book', ''),
(13481, 5, 'Training', 'dashboard/dashboard_main.php', '16', '2', 'Training', 'fa fa-laptop', ''),
(13482, 5, 'Data Backup', 'backup_installer/index.php', '16', '2', 'Data Backup', 'fa fa-download', ''),
(14011, 1, 'Administration', '', '2', '1', 'Administrator Details', 'fa fa-user', ''),
(14012, 1, 'Branches', 'branches_and_locations/index.php', '2', '2', 'Contains Locations and Branches', 'fa fa-map-marker', ''),
(14013, 1, 'Company Profile', 'app_settings/index.php', '2', '2', 'These are initial app settings.', 'fa fa-cogs', ''),
(14014, 1, 'Settings', 'settings/index.php', '2', '2', 'These are initial app settings.', 'fa fa-cogs', ''),
(14015, 1, 'Roles', 'other_masters/roles/index.php', '2', '2', 'This is roles', 'fa fa-user', ''),
(14016, 1, 'Users', 'employee/master/index.php', '2', '2', 'This is employee master', 'fa fa-user-plus', ''),
(14017, 1, 'Privileges', 'privileges/index.php', '2', '2', 'This is form where we assign privileges to both user and branches.', 'fa fa-users', ''),
(14018, 1, 'Customers', 'customer_master/index.php', '2', '2', 'Customers home.', 'fa fa-user', ''),
(14019, 1, 'Travel T/C', 'terms_and_conditions/index.php', '2', '2', 'Terms and conditions home', 'fa fa-list-ul', ''),
(14020, 1, 'Email Drafts', 'cms/email/index.php', '2', '2', 'SMS/EMAIL Drafts', 'fa fa-list-ul', ''),
(14021, 1, 'Tour Checklist', 'checklist/entities/index.php', '2', '2', 'This is group tour and package tour checklist.', 'fa fa-list-ul', ''),
(14022, 1, 'Suppliers', '', '3', '1', 'This is vendor master parent menu.', 'fa fa-handshake-o', ''),
(14023, 1, 'Hotels', 'hotels/master/index.php', '3', '2', 'This is hotels master.', 'fa fa-bed', ''),
(14024, 1, 'Transporter', 'transport_agency/master/index.php', '3', '2', 'This is Transport module master.', 'fa fa-car', ''),
(14025, 1, 'DMC', 'dmc/index.php', '3', '2', 'This is main menu of DMC information.', 'fa fa-truck', ''),
(14026, 1, 'Vehicle', 'car_rental/vendor/index.php', '3', '2', 'Vehicle agency', 'fa fa-car', ''),
(14027, 1, 'Visa', 'visa_passport_ticket/visa/vendor/index.php', '3', '2', 'This visa vendor.', 'fa fa-cc-visa', ''),
(14028, 1, 'Flight', 'visa_passport_ticket/ticket/vendor/index.php', '3', '2', 'This is Flight ticket vendor', 'fa fa-plane', ''),
(14029, 1, 'Activities', 'site_seeing/vendor/index.php', '3', '2', 'This Itinerary vendor', 'fa fa-thumb-tack', ''),
(14030, 1, 'Cruise', 'cruise/index.php', '3', '2', 'This Cruise vendor.', 'fa fa-ship', ''),
(14031, 1, 'Train', 'visa_passport_ticket/train_ticket/vendor/index.php', '3', '2', 'This is Train ticket vendor', 'fa fa-subway', ''),
(14032, 1, 'Insurance', 'insuarance_vendor/index.php', '3', '2', 'This insuarance vendor', 'fa fa-shield', ''),
(14033, 1, 'Others', 'other_vendor/index.php', '3', '2', 'Other vendors master', 'fa fa-arrows', ''),
(14034, 1, 'Supplier Contracts', 'supplier_packages/index.php', '3', '2', 'Supplier Packages', 'fa fa-handshake-o', ''),
(14035, 1, 'Travel And Tours', '', '4', '1', 'Travel and Tour Details', 'fa fa-book', ''),
(14036, 1, 'Master', 'other_masters/index.php', '4', '2', 'Here we add other masters like city, airport.', 'fa fa-paw', ''),
(14037, 1, 'Package Tour', 'custom_packages/master/index.php', '4', '2', 'This is Customized Packages', 'fa fa-user', ''),
(14038, 1, 'Group Tour', 'tours/master/index.php', '4', '2', 'This is tour master', 'fa fa-users', ''),
(14039, 1, 'Transfer', 'b2b_transfer/index.php', '4', '2', 'Here we add transfers.', 'fa fa-bus', ''),
(14040, 1, 'Visa', 'visa_master/index.php', '4', '2', 'Visa Master home.', 'fa fa-cc-visa', ''),
(14041, 1, 'Activity', 'b2b_excursion/index.php', '4', '2', 'This Activity Master', 'fa fa-thumb-tack', ''),
(14042, 1, 'Ferry/Cruise', 'ferry/index.php', '4', '2', 'This Ferry and Tariff Master', 'fa fa-ship', ''),
(14043, 1, 'Rent a Bike', 'rent_bike/index.php', '4', '2', 'This rent a bike master', 'fa fa-motorcycle', ''),
(14044, 1, 'CRM', '', '5', '1', 'Backoffice parent menu', 'fa fa-refresh', ''),
(14045, 1, 'Enquiry', 'attractions_offers_enquiry/enquiry/index.php', '5', '2', 'Here we save enquiry information.', 'fa fa-phone-square', ''),
(14046, 1, 'Supplier Quotation', 'vendor/quotation_request/index.php', '5', '2', 'This vendor quotation request.', 'fa fa-calculator', ''),
(14047, 1, 'Package Quotation', 'package_booking/quotation/home/index.php', '5', '2', 'This package booking quotation genrator home.', 'fa fa-file-text-o', ''),
(14048, 1, 'Group Quotation', 'package_booking/quotation/group_tour/index.php', '5', '2', 'This package booking quotation genrator home.', 'fa fa-file-text-o', ''),
(14049, 1, 'Hotel Quotation', 'hotel_quotation/index.php', '5', '2', 'This is hotel quotation.', 'fa fa-file-text-o', ''),
(14050, 1, 'Flight Quotation', 'package_booking/quotation/car_flight/flight/index.php', '5', '2', 'This package booking quotation genrator home.', 'fa fa-file-text-o', ''),
(14051, 1, 'Car Rental Quotation', 'package_booking/quotation/car_flight/car_rental/index.php', '5', '2', 'This package booking quotation genrator home.', 'fa fa-file-text-o', ''),
(14052, 1, 'ID Proof', 'booking_id_proof/upload_id_proof.php', '5', '2', 'This tourist payment installment update form.', 'fa fa-id-card-o', ''),
(14053, 1, 'Inventory', 'inventory/index.php', '5', '2', 'This is Inventory management.', 'fa fa-list-ul', ''),
(14054, 1, 'Sales', '#', '6', '1', 'This is booking parent menu', 'fa fa-credit-card', ''),
(14055, 1, 'Package Tour', 'package_booking/booking/index.php', '6', '2', 'This is Package Booking home Screen.', 'fa fa-user', ''),
(14056, 1, 'Group Tour', 'booking/index.php', '6', '2', 'This is main group booking homepage.', 'fa fa-users', ''),
(14057, 1, 'Hotel', 'hotels/booking/index.php', '6', '2', 'Here we make new hotel booking hotel.', 'fa fa-bed', ''),
(14058, 1, 'Flight', 'visa_passport_ticket/ticket/index.php', '6', '2', 'Train or Plane Ticket master home', 'fa fa-plane', ''),
(14059, 1, 'Visa', 'visa_passport_ticket/visa/index.php', '6', '2', 'Visa master home', 'fa fa-cc-visa', ''),
(14060, 1, 'Car Rental', 'car_rental/booking/index.php', '6', '2', 'Car Rental booking home', 'fa fa-car', ''),
(14061, 1, 'Activity', 'excursion/index.php', '6', '2', 'Foreign exchange booking', 'fa fa-thumb-tack', ''),
(14062, 1, 'Train', 'visa_passport_ticket/train_ticket/index.php', '6', '2', 'Train or Plane Ticket master home', 'fa fa-subway', ''),
(14063, 1, 'Bus', 'bus_booking/booking/index.php', '6', '2', 'Bus bookings', 'fa fa-bus', ''),
(14064, 1, 'Miscellaneous', 'miscellaneous/index.php', '6', '2', 'Miscellaneous bookings', 'fa fa-bed', ''),
(14065, 1, 'Cancel / Refund', '', '7', '1', 'Here we make new hotel booking hotel.', 'fa fa-ban', ''),
(14066, 1, 'Package Tour', 'package_booking/cancel_and_refund/cancel_booking/cancel_booking.php', '7', '2', 'This is cancel package booking.', 'fa fa-angle-right', ''),
(14067, 1, 'Complete Group Tour', 'tour_cancelation_and_refund/index.php', '7', '2', 'This is cancel tour form.', 'fa fa-angle-right', ''),
(14068, 1, 'Group Tour', 'traveler_cancelation_and_refund/index.php', '7', '2', 'This is cancel traveler form.', 'fa fa-angle-right', ''),
(14069, 1, 'Hotel', 'hotels/cancel_and_refund/index.php', '7', '2', 'Hotel booking cancel and refund', 'fa fa-angle-right', ''),
(14070, 1, 'Flight', 'visa_passport_ticket/ticket/cancel_and_refund/index.php', '7', '2', 'Ticket cancel and refund', 'fa fa-angle-right', ''),
(14071, 1, 'Visa', 'visa_passport_ticket/visa/cancel_and_refund/index.php', '7', '2', 'Visa cancel and refund', 'fa fa-angle-right', ''),
(14072, 1, 'Car Rental Refund ', 'car_rental/refund/index.php', '7', '2', 'Car Rental refund booking', 'fa fa-angle-right', ''),
(14073, 1, 'Activity', 'excursion/cancel_and_refund/index.php', '7', '2', 'Activity cancel and refund', 'fa fa-angle-right', ''),
(14074, 1, 'Train', 'visa_passport_ticket/train_ticket/cancel_and_refund/index.php', '7', '2', 'Ticket cancel and refund', 'fa fa-angle-right', ''),
(14075, 1, 'Bus', 'bus_booking/refund/index.php', '7', '2', 'This bus booking refund dashboard.', 'fa fa-angle-right', ''),
(14076, 1, 'Miscellaneous', 'miscellaneous/cancel_and_refund/index.php', '7', '2', 'Miscellaneous cancel and refund', 'fa fa-angle-right', ''),
(14077, 1, 'Purchase', '', '8', '1', '', 'fa fa-handshake-o', ''),
(14078, 1, ' Purchase', 'vendor/dashboard/index.php', '8', '2', 'This vendor payment module dashboard.', 'fa fa-shopping-cart', ''),
(14079, 1, ' Purchase Cancel ', 'vendor/refund/index.php', '8', '2', 'This vendor refund module dashboard.', 'fa fa-undo', ''),
(14080, 1, 'HR', '#', '9', '1', 'This is staff mgmt menu', 'fa fa-users', ''),
(14081, 1, 'Attendance', 'employee/salary_and_attendance/index.php', '9', '2', 'Here we add and assign tasks to employee.', 'fa fa-hand-pointer-o', ''),
(14082, 1, 'Leaves', 'leave_magt/index.php', '9', '2', 'Here we add and assign tasks to employee.', 'fa fa-thumb-tack', ''),
(14083, 1, 'Tasks', 'tasks/index.php', '9', '2', 'Here we add and assign tasks to employee.', 'fa fa-thumb-tack', ''),
(14084, 1, 'Daily Activities', 'daily_activity/index.php', '9', '2', 'This is daily activities.', 'fa fa-calendar-check-o', ''),
(14085, 1, 'Performance Rating', 'employee/performance/index.php', '9', '2', 'Here we add and assign tasks to employee.', 'fa fa-thumb-tack', ''),
(14086, 1, 'Log Register', 'employee/user_login/index.php', '9', '2', 'This is user login.', 'fa fa-sign-in', ''),
(14087, 1, 'Promotion', '#', '10', '1', 'This is promotions parent menu', 'fa fa-bullhorn', ''),
(14088, 1, 'SMS', 'promotional_sms/index.php', '10', '2', 'Here we manage promotional sms.', 'fa fa-mobile', ''),
(14089, 1, 'Email', 'promotional_email/index.php', '10', '2', 'Here we manage promotional sms.', 'fa fa-envelope', ''),
(14090, 1, 'SightSeeing', 'attractions_offers_enquiry/forth_coming_attractions/fouth_coming_attractions_master.php', '10', '2', 'This fourth coming attractions master.', 'fa fa-lightbulb-o', ''),
(14091, 1, 'Offers', 'attractions_offers_enquiry/upcoming_tours/upcoming_tours_offer_master.php', '10', '2', 'Upcoming tour offers parent menu.', 'fa fa-gift', ''),
(14092, 1, 'Flyers', 'flyers/index.php', '10', '2', 'Flyers parent menu.', 'fa fa-file-image-o', ''),
(14093, 1, 'Reports', '#', '11', '1', 'This is MIS parent menu', 'fa fa-line-chart', ''),
(14094, 1, 'Sales', 'reports/reports_homepage.php', '11', '2', 'This is MIS parent menu', 'fa fa-pie-chart', ''),
(14095, 1, 'Business', 'reports/business_reports/index.php', '11', '2', 'This is MIS parent menu', 'fa fa-line-chart', ''),
(14096, 1, 'Analysis', 'reports/analysis_reports/index.php', '11', '2', 'Finance Reports master', 'fa fa-pie-chart', ''),
(14097, 1, 'HR', 'reports/staff_mgmt/index.php', '11', '2', 'This is performance report menu', 'fa fa-users', ''),
(14098, 1, 'Accounts', 'finance_master/reports/index.php', '11', '2', 'Finance Reports master', 'fa fa-usd', ''),
(14099, 1, 'Accounts', '', '12', '1', 'Accounting master parent', 'fa fa-money', ''),
(14100, 1, 'Ledgers', 'ledgers/index.php', '12', '2', 'Group Master and Ledger Master information', 'fa fa-cog', ''),
(14101, 1, 'Receipt/Payment/JV', 'finance_master/receipt_payment/index.php', '12', '2', 'Receipt/Payment/JV information', 'fa fa-list-ol', ''),
(14102, 1, 'Bank Vouchers', 'bank_vouchers/index.php', '12', '2', 'Bank Master information', 'fa fa-university', ''),
(14103, 1, 'Clearance', 'finance_master/cheque_clearance/index.php', '12', '2', 'Cheque clearance home', 'fa fa-cc', ''),
(14104, 1, 'Other Expenses', 'other_expense/index.php', '12', '2', 'This is other expense home.', 'fa fa-building-o', ''),
(14105, 1, 'Sales Incentive', 'booker_incentive/booker_incentive.php', '12', '2', 'This is booker incentive module', 'fa fa-star', ''),
(14106, 1, 'HSN/SAC Code', 'finance_master/sac_master/index.php', '12', '2', 'SAC Master information', 'fa fa-list-ol', ''),
(14107, 1, 'Other Receipts', 'other_receipts/index.php', '12', '2', 'Other receipt resources.', 'fa fa-arrows', ''),
(14108, 1, 'B2B', '', '13', '1', 'B2B parent menu', 'fa fa-refresh', ''),
(14109, 1, 'Settings', 'b2b_settings/index.php', '13', '2', 'These are initial b2b settings.', 'fa fa-cogs', ''),
(14110, 1, 'Agent', 'b2b_customer/index.php', '13', '2', 'B2B Customers home.', 'fa fa-user-plus', ''),
(14111, 1, 'Quotation', 'b2b_customer/quotation/index.php', '13', '2', 'B2B Quotations home.', 'fa fa-file-text-o', ''),
(14112, 1, 'Hotel Availability', 'b2b_customer/availability_request/index.php', '13', '2', 'B2B Hotel Availability home.', 'fa fa-file-text-o', ''),
(14113, 1, 'Sale', 'b2b_sale/index.php', '13', '2', 'B2B bookings', 'fa fa-user-plus', ''),
(14114, 1, ' Cancel / Refund ', 'b2b_cancel_refund/index.php', '13', '2', 'Cancel and Refund for B2B sales', 'fa fa-undo', ''),
(14115, 1, 'B2C', '', '14', '1', 'B2C parent menu', 'fa fa-refresh', ''),
(14116, 1, 'Settings', 'b2c/index.php', '14', '2', 'These are initial b2b settings.', 'fa fa-cogs', ''),
(14117, 1, 'Quotation', 'b2c/quotations/index.php', '14', '2', 'B2C Quotations home.', 'fa fa-file-text-o', ''),
(14118, 1, 'Sale', 'b2c/sales/index.php', '14', '2', 'B2C bookings', 'fa fa-user-plus', ''),
(14119, 1, ' Cancel / Refund ', 'b2c/sales/b2c_cancel_refund/index.php', '14', '2', 'Cancel and Refund for B2C sales', 'fa fa-undo', ''),
(14120, 1, 'Online Leads', 'online_leads/index.php', '15', '1', 'Social Media Leads Retrieval', 'fa fa-phone-square', ''),
(14121, 1, 'Support', '#', '16', '1', 'This is promotions parent menu', 'fa fa-question', ''),
(14122, 1, 'Tickets', 'ticket_system/index.php', '16', '2', 'Tickets', 'fa fa-laptop', ''),
(14123, 1, 'Beginners Guide', 'beginners_guide.php', '16', '2', 'Training', 'fa fa-book', ''),
(14124, 1, 'Accounts Guide', 'accounts_guide.php', '16', '2', 'Training', 'fa fa-book', ''),
(14125, 1, 'Training', 'training/index.php', '16', '2', 'Training', 'fa fa-laptop', ''),
(14126, 1, 'Data Backup', 'backup_installer/index.php', '16', '2', 'Data Backup', 'fa fa-download', ''),
(14127, 1, 'Library', '#', '17', '1', 'This is library parent menu', 'fa fa-address-book', ''),
(14128, 1, 'Lightshoot', 'https://chrome.google.com/webstore/detail/lightshot-screenshot-tool/mbniclmhobmnbdlbpiphghaielnnpgdp?hl=en', '17', '2', 'Library', 'fa fa-camera-retro', ''),
(14129, 1, 'Awesome Screenshot', 'https://chrome.google.com/webstore/detail/awesome-chatgpt-screensho/nlipoenfbbikpbjkfpfillcgkoblgpmj', '17', '2', 'Library', 'fa fa-camera', ''),
(14130, 1, 'Photoshop', 'https://itourstraining.com/photoshop/PhotoshopPortable.zip', '17', '2', 'Library', 'fa fa-picture-o', '');

-- --------------------------------------------------------

--
-- Table structure for table `user_logs`
--

CREATE TABLE `user_logs` (
  `log_id` int(11) NOT NULL,
  `login_id` int(11) NOT NULL,
  `login_date` date NOT NULL,
  `login_time` time NOT NULL,
  `logout_date` date NOT NULL,
  `logout_time` time NOT NULL,
  `status` varchar(200) NOT NULL,
  `remark` varchar(500) NOT NULL,
  `user_ip` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `vehicle_type_master`
--

CREATE TABLE `vehicle_type_master` (
  `entry_id` int(11) NOT NULL,
  `type` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `vehicle_type_master`
--

INSERT INTO `vehicle_type_master` (`entry_id`, `type`) VALUES
(1, 'Private Car'),
(2, 'Saloon Car'),
(3, 'Executive Car'),
(4, 'Private MPV'),
(5, 'Mini Van'),
(6, 'Premier Service'),
(7, 'Business Minivan'),
(8, 'Private Minivan'),
(9, 'Private Luxury Car'),
(10, 'Private Minibus');

-- --------------------------------------------------------

--
-- Table structure for table `vendor_advance_master`
--

CREATE TABLE `vendor_advance_master` (
  `payment_id` int(11) NOT NULL,
  `financial_year_id` int(11) NOT NULL,
  `branch_admin_id` int(11) NOT NULL,
  `emp_id` int(11) NOT NULL,
  `vendor_type` varchar(200) NOT NULL,
  `vendor_type_id` int(11) NOT NULL,
  `payment_date` date NOT NULL,
  `payment_mode` varchar(222) NOT NULL,
  `payment_amount` decimal(50,2) NOT NULL,
  `bank_name` varchar(2000) NOT NULL,
  `transaction_id` varchar(200) NOT NULL,
  `remark` text NOT NULL,
  `bank_id` int(11) NOT NULL,
  `payment_evidence_url` text NOT NULL,
  `clearance_status` varchar(200) NOT NULL,
  `created_at` int(11) NOT NULL,
  `ledger_id` int(11) NOT NULL,
  `delete_status` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `vendor_estimate`
--

CREATE TABLE `vendor_estimate` (
  `estimate_id` int(11) NOT NULL,
  `estimate_type` varchar(100) NOT NULL,
  `estimate_type_id` int(11) NOT NULL,
  `branch_admin_id` int(11) NOT NULL,
  `financial_year_id` int(11) NOT NULL,
  `emp_id` int(11) NOT NULL,
  `vendor_type` varchar(100) NOT NULL,
  `vendor_type_id` int(11) NOT NULL,
  `remark` text NOT NULL,
  `basic_cost` decimal(50,2) NOT NULL,
  `non_recoverable_taxes` varchar(100) NOT NULL,
  `service_charge` decimal(50,2) NOT NULL,
  `other_charges` decimal(50,2) NOT NULL,
  `service_tax_subtotal` varchar(100) NOT NULL,
  `discount` decimal(50,2) NOT NULL,
  `our_commission` decimal(50,2) NOT NULL,
  `tds` decimal(50,2) NOT NULL,
  `net_total` decimal(50,2) NOT NULL,
  `roundoff` varchar(10) NOT NULL,
  `cancel_amount` decimal(50,2) NOT NULL,
  `total_refund_amount` decimal(50,2) NOT NULL,
  `status` varchar(100) NOT NULL,
  `created_at` datetime NOT NULL,
  `invoice_proof_url` varchar(500) NOT NULL,
  `invoice_id` varchar(300) NOT NULL,
  `due_date` date NOT NULL,
  `purchase_date` date NOT NULL,
  `reflections` text NOT NULL,
  `cancel_est_flag` int(11) NOT NULL,
  `delete_status` int(11) NOT NULL,
  `cancel_estimate` text NOT NULL,
  `purchase_return` int(11) NOT NULL,
  `tax_refl` text NOT NULL,
  `currency_code` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `vendor_hotel_reply_master`
--

CREATE TABLE `vendor_hotel_reply_master` (
  `id` int(11) NOT NULL,
  `request_id` int(11) NOT NULL,
  `supplier_id` int(11) NOT NULL,
  `hotel_cost` decimal(50,2) NOT NULL,
  `total_cost` decimal(50,2) NOT NULL,
  `enquiry_spec` varchar(200) NOT NULL,
  `created_at` date NOT NULL,
  `created_by` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `vendor_login`
--

CREATE TABLE `vendor_login` (
  `login_id` int(11) NOT NULL,
  `username` varchar(200) NOT NULL,
  `password` varchar(200) NOT NULL,
  `email` varchar(200) NOT NULL,
  `vendor_type` varchar(100) NOT NULL,
  `user_id` int(11) NOT NULL,
  `active_flag` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `vendor_login`
--

INSERT INTO `vendor_login` (`login_id`, `username`, `password`, `email`, `vendor_type`, `user_id`, `active_flag`) VALUES
(1, 'Hotel Cochin Legacy', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 131, 'Active'),
(2, 'The Tower House', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 132, 'Active'),
(3, 'The Senate Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 133, 'Active'),
(4, 'The Wyte Fort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 134, 'Active'),
(5, 'The Crescent Suites Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 135, 'Active'),
(6, 'Niko Hotels', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 136, 'Active'),
(7, 'Old Lighthouse Bristow Hotel \n', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 137, 'Active'),
(8, 'Bolgatty Palace and Island Resort \n', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 138, 'Active'),
(9, 'Hotel Baha\n', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 139, 'Active'),
(10, 'Nm Royale County \n', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 140, 'Active'),
(11, 'Coral Reef Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 141, 'Active'),
(12, 'Travancore Court', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 142, 'Active'),
(13, 'Keys Select By Lemon Tree Hotels', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 143, 'Active'),
(14, 'Trident Hotel Cochin \n', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 144, 'Active'),
(15, 'Luxo Kochi \n', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 145, 'Active'),
(16, 'Taj Malabar Resort and Spa\n', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 146, 'Active'),
(17, 'Fragrant Nature Kochi \n', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 147, 'Active'),
(18, 'Brunton Boatyard', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 148, 'Active'),
(19, 'Le Maritime Kochi \n', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 149, 'Active'),
(20, 'Forte Kochi', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 150, 'Active'),
(21, 'Eastend hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 151, 'Active'),
(22, 'Westwood Riverside', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 152, 'Active'),
(23, 'Elysium Gardens Hill Resorts', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 153, 'Active'),
(24, 'Lumino Highrange', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 154, 'Active'),
(25, 'Hotel C7', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 155, 'Active'),
(26, 'Munnar Inn', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 156, 'Active'),
(27, 'Red Sparrow Hotels and Resorts', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 157, 'Active'),
(28, 'Eden Holidays', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 158, 'Active'),
(29, 'Issacs Residency', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 159, 'Active'),
(30, 'Kurinji Wanderlust Resort Munnar', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 160, 'Active'),
(31, 'Tea County', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 161, 'Active'),
(32, 'Maximunnar T and U Leisure Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 162, 'Active'),
(33, 'The Silvertips', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 163, 'Active'),
(34, 'Clouds Valley Leisure Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 164, 'Active'),
(35, 'Munnar Tea Hills Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 165, 'Active'),
(36, 'Amber Dale', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 166, 'Active'),
(37, 'Blanket Hotel and Spa', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 167, 'Active'),
(38, 'Fragrant Nature Hotel and Spa', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 168, 'Active'),
(39, 'The Valle', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 169, 'Active'),
(40, 'Elephant passage', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 170, 'Active'),
(41, 'Hotel Sandra Palace', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 171, 'Active'),
(42, 'Periyar Nest Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 172, 'Active'),
(43, 'Silver Crest', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 173, 'Active'),
(44, 'Jungle Park Resorts', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 174, 'Active'),
(45, 'Livinns', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 175, 'Active'),
(46, 'Hotel Elephant Route', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 176, 'Active'),
(47, 'Wild Saga', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 177, 'Active'),
(48, 'Abad Green Forest', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 178, 'Active'),
(49, 'Hotel Lakeshore Inn', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 179, 'Active'),
(50, 'Hotel Highrange Plaza', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 180, 'Active'),
(51, 'Holiday Vista', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 181, 'Active'),
(52, 'Hotel Treetop', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 182, 'Active'),
(53, 'Hotel PepperVine', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 183, 'Active'),
(54, 'Hotel Crystals Cove', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 184, 'Active'),
(55, 'Cardamom County by Xandari', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 185, 'Active'),
(56, 'The Mountain Courtyard', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 186, 'Active'),
(57, 'The Elephant Court', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 187, 'Active'),
(58, 'Greenwoods Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 188, 'Active'),
(59, 'Blanket Days Resort and Spa', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 189, 'Active'),
(60, 'Mystic Mayapott', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 190, 'Active'),
(61, 'Hotel Arcadia Regency', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 191, 'Active'),
(62, 'Oceana Hills Residency', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 192, 'Active'),
(63, 'Treebo Premium Palmyra Milford', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 193, 'Active'),
(64, 'Palm Beach Resort & Cafe by UTH', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 194, 'Active'),
(65, 'Malayalam Lake Resorts', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 195, 'Active'),
(66, 'Bamboo Lagoon Boutique Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 196, 'Active'),
(67, 'Hotel AJ Park', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 197, 'Active'),
(68, 'Panoramic Sea Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 198, 'Active'),
(69, 'VINODAM LAKE VIEW RESORT', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 199, 'Active'),
(70, 'Azure Tides Marari', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 200, 'Active'),
(71, 'Camelot Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 201, 'Active'),
(72, 'Punnamada Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 202, 'Active'),
(73, 'Palmgrove Lake Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 203, 'Active'),
(74, 'Time Square Boutique Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 204, 'Active'),
(75, 'Tharavad Heritage', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 205, 'Active'),
(76, 'Marari Beach Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 206, 'Active'),
(77, 'The Leela Ashtamudi A Raviz Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 207, 'Active'),
(78, 'Sterling Lake Palace \n', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 208, 'Active'),
(79, 'Uday Backwater Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 209, 'Active'),
(80, 'Shuhul Resorts', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 210, 'Active'),
(81, 'The victory', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 211, 'Active'),
(82, 'De Elaaf The Luxury Stay', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 212, 'Active'),
(83, 'Hotel Royal Batoo', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 213, 'Active'),
(84, 'Hotel Rose Petal', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 214, 'Active'),
(85, 'Royal Comfort Regency', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 215, 'Active'),
(86, 'Hotel Curios', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 216, 'Active'),
(87, 'Opera Inn', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 217, 'Active'),
(88, 'Crown Plaza Residency', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 218, 'Active'),
(89, 'Hotel Heritage Luxury', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 219, 'Active'),
(90, 'The Dewan by Royal Naqash', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 220, 'Active'),
(91, 'Asian Park Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 221, 'Active'),
(92, 'The Solar Residency', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 222, 'Active'),
(93, 'Hotel Snowland Srinagar', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 223, 'Active'),
(94, 'The Orchard Retreat and Spa', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 224, 'Active'),
(95, 'Radisson Collection Hotel and Spa', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 225, 'Active'),
(96, 'Taj Dal View', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 226, 'Active'),
(97, 'Karan Mahal', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 227, 'Active'),
(98, 'Mascot Houseboats', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 228, 'Active'),
(99, 'Nedous Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 229, 'Active'),
(100, 'Hotel Heevan Retreat', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 230, 'Active'),
(101, 'Gulmarg Resorts', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 231, 'Active'),
(102, 'Gulmarg Hotel Zahgeer', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 232, 'Active'),
(103, 'Hotel Gulmarg House', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 233, 'Active'),
(104, 'Gulmarg Ski Hill Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 234, 'Active'),
(105, 'Hotel Khaleel Palace', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 235, 'Active'),
(106, 'Hotel Alpine Ridge', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 236, 'Active'),
(107, 'Albarq Cottages and Cafe', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 237, 'Active'),
(108, 'Shaw Resort 11', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 238, 'Active'),
(109, 'Shaw Inn by Stay Pattern', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 239, 'Active'),
(110, 'Hotel Marina by Stay Pattern', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 240, 'Active'),
(111, 'Kolahoi Green Heights', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 241, 'Active'),
(112, 'Rosewood Hut Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 242, 'Active'),
(113, 'Marina by Stay Pattern', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 243, 'Active'),
(114, 'The Khyber Himalayan Resort and Spa', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 244, 'Active'),
(115, 'Hotel Baisaran', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 245, 'Active'),
(116, 'Hotel Outlook', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 246, 'Active'),
(117, 'Premier Pahalgam', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 247, 'Active'),
(118, 'Hotel Abshar', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 248, 'Active'),
(119, 'Hotel Fifth Season', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 249, 'Active'),
(120, 'Hamdard Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 250, 'Active'),
(121, 'Hotel Aksa Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 251, 'Active'),
(122, 'Volga Hotel & Restaurant', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 252, 'Active'),
(123, 'Valley Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 253, 'Active'),
(124, 'Hotel Little Silver', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 254, 'Active'),
(125, 'Hotel Heevan', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 255, 'Active'),
(126, 'Royal Hillton', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 256, 'Active'),
(127, 'River Front Guest House Aru', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 257, 'Active'),
(128, 'New snow view resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 258, 'Active'),
(129, 'Hotel Mughal India', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 259, 'Active'),
(130, 'Hotel Thajwass Glacier', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 260, 'Active'),
(131, 'Hotel Akbar', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 261, 'Active'),
(132, 'The Villa Himalaya', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 262, 'Active'),
(133, 'Hotel Tranquil Retreat', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 263, 'Active'),
(134, 'Hotel Sonamarg inn', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 264, 'Active'),
(135, 'Hotel Sindh Resorts', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 265, 'Active'),
(136, 'The Sultan Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 266, 'Active'),
(137, 'Hotel Ashiana clarks inn', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 267, 'Active'),
(138, 'Hotel De Park', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 268, 'Active'),
(139, 'Shimla British Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 269, 'Active'),
(140, 'Sterling Legacy', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 270, 'Active'),
(141, 'Fairmount Shimla Forest Greens', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 271, 'Active'),
(142, 'The Euphoria Grand', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 272, 'Active'),
(143, 'Hotel Shiwalik Regency', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 273, 'Active'),
(144, 'Shimla Nature Ville', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 274, 'Active'),
(145, 'Rocky Knob', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 275, 'Active'),
(146, 'Cosmos Hotels', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 276, 'Active'),
(147, 'DLS Hotels The Rock Castle', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 277, 'Active'),
(148, 'Kamna hill resorts', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 278, 'Active'),
(149, 'The Zion Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 279, 'Active'),
(150, 'Regenta Hill Top', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 280, 'Active'),
(151, 'Summit Le Royal Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 281, 'Active'),
(152, 'The Oberoi Cecil', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 282, 'Active'),
(153, 'WelcomHeritage Elysium Resort & Spa', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 283, 'Active'),
(154, 'Holiday Heights and Spa', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 284, 'Active'),
(155, 'The Holiday Resorts', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 285, 'Active'),
(156, 'Apple Green Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 286, 'Active'),
(157, 'Hotel Apple Paradise', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 287, 'Active'),
(158, 'Manali Mountain Regency', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 288, 'Active'),
(159, 'Ashapuri Residency Hotel & Spa', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 289, 'Active'),
(160, 'Hotel Mountain Face By Snow City Hotels', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 290, 'Active'),
(161, 'Whispering Valley Resort and Roof Top Cafe', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 291, 'Active'),
(162, 'Hayer Regency', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 292, 'Active'),
(163, 'The Red Apple Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 293, 'Active'),
(164, 'The Orchard Greens Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 294, 'Active'),
(165, 'Hill River Resort by West Western', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 295, 'Active'),
(166, 'Snow Peak Retreat and Cottages', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 296, 'Active'),
(167, 'Woodrock Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 297, 'Active'),
(168, 'Club Mahindra White Meadows', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 298, 'Active'),
(169, 'Sun Park Boutique &and Spa', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 299, 'Active'),
(170, 'Baragarh resort and spa manali', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 300, 'Active'),
(171, 'Hotel Grand Lotus Inn', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 301, 'Active'),
(172, 'Fort Chandragupt', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 302, 'Active'),
(173, 'Hotel Ratangarh Palace', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 303, 'Active'),
(174, 'Hotel Arco Palace', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 304, 'Active'),
(175, 'Mansingh Towers', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 305, 'Active'),
(176, 'Hotel Dodas Palace', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 306, 'Active'),
(177, 'Jaipur Hotel New', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 307, 'Active'),
(178, 'Vanaam Hotel Raj Plaza', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 308, 'Active'),
(179, 'Hotel Sumaditya', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 309, 'Active'),
(180, 'The Theme hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 310, 'Active'),
(181, 'Laxmi Palace Heritage Boutique Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 311, 'Active'),
(182, 'Hotel Sarang Palace', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 312, 'Active'),
(183, 'Flute Boutique By Hotel 91', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 313, 'Active'),
(184, 'Leisure Inn Grand Chanakya', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 314, 'Active'),
(185, 'Vesta Maurya Palace', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 315, 'Active'),
(186, 'WelcomHeritage Traditional Haveli', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 316, 'Active'),
(187, 'Hotel Clarks Amer', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 317, 'Active'),
(188, 'Taj Devi Ratn Resort & Spa', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 318, 'Active'),
(189, 'Samode Haveli', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 319, 'Active'),
(190, 'The Raj Palace by Small Luxury Hotels of The World', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 320, 'Active'),
(191, 'Hotel Amar Kothi', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 321, 'Active'),
(192, 'Hotel Boheda Palace', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 322, 'Active'),
(193, 'The Red Pier by Downtown', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 323, 'Active'),
(194, 'Hotel The Celebration By Amod', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 324, 'Active'),
(195, 'Hotel Grand Bhagwat', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 325, 'Active'),
(196, 'Petal Of Mewar', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 326, 'Active'),
(197, 'Hotel Casa by the lake', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 327, 'Active'),
(198, 'Rion A Boutique Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 328, 'Active'),
(199, 'The Ramvilas', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 329, 'Active'),
(200, 'Swaroop Vilas', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 330, 'Active'),
(201, 'Ram Pratap Palace By Fateh Collection', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 331, 'Active'),
(202, 'Panna Vilas', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 332, 'Active'),
(203, 'Yois Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 333, 'Active'),
(204, 'Hotel Khumani By Hills N Dunes Hotels', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 334, 'Active'),
(205, 'The Lalit Laxmi Vilas Palace', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 335, 'Active'),
(206, 'Taj Lake Palace', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 336, 'Active'),
(207, 'Shiv Niwas Palace', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 337, 'Active'),
(208, 'Justa Sajjangarh Resort and Spa', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 338, 'Active'),
(209, 'Hotel Lakend', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 339, 'Active'),
(210, 'Hotel Antra Inn', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 340, 'Active'),
(211, 'The Jaigarh Palace', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 341, 'Active'),
(212, 'Hotel Lal Garh Fort And Palace', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 342, 'Active'),
(213, 'Hotel Deoki Niwas Palace', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 343, 'Active'),
(214, 'Himmatgarh Palace', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 344, 'Active'),
(215, 'Hotel Swan Haveli', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 345, 'Active'),
(216, 'Boutique Helsinki', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 346, 'Active'),
(217, 'Hotel Heritage House', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 347, 'Active'),
(218, 'Hotel Helsinki House', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 348, 'Active'),
(219, 'Chokhi Dhani The Palace Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 349, 'Active'),
(220, 'Sairafort Sarovar Portico', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 350, 'Active'),
(221, 'SKK The Fern', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 351, 'Active'),
(222, 'Hotel Rupal Residency', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 352, 'Active'),
(223, 'Hotel WelcomHeritage Mandir Palace', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 353, 'Active'),
(224, 'Taj Gorbandh Palace', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 354, 'Active'),
(225, 'Hotel Royal Rituals', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 355, 'Active'),
(226, 'Hotel The Parker Inn By Kbnt Group', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 356, 'Active'),
(227, 'Meridian Hotel and Banquet', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 357, 'Active'),
(228, 'Hotel Orange International', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 358, 'Active'),
(229, 'Hotel Sadbhav Villa', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 359, 'Active'),
(230, 'Hotel 7orbit', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 360, 'Active'),
(231, 'Hotel Royal Accord', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 361, 'Active'),
(232, 'Hotel Sifat International', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 362, 'Active'),
(233, 'Best Western Yuvraj', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 363, 'Active'),
(234, 'Hotel Privya', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 364, 'Active'),
(235, 'Weekend Address', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 365, 'Active'),
(236, 'Rajhans Belliza', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 366, 'Active'),
(237, 'Orange Megastructure Llp', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 367, 'Active'),
(238, 'Hotel Happiness', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 368, 'Active'),
(239, 'Hotel New City Light', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 369, 'Active'),
(240, 'Super Inn Armoise Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 370, 'Active'),
(241, 'SK Lords Eco Inn', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 371, 'Active'),
(242, 'Hotel The Lotus Park Ellisbridge', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 372, 'Active'),
(243, 'Pinnacle Grand Hotels & Banquets', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 373, 'Active'),
(244, 'Clubhouse Nami residency', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 374, 'Active'),
(245, 'Hotel Le Grande Residency', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 375, 'Active'),
(246, 'Hotel Grand Elegance', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 376, 'Active'),
(247, 'Hotel Kinara', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 377, 'Active'),
(248, 'The Cama', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 378, 'Active'),
(249, 'Binori A Boutique Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 379, 'Active'),
(250, 'Hotel Regenta Inn Ranip', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 380, 'Active'),
(251, 'Hotel German Palace', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 381, 'Active'),
(252, 'The President A Boutique Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 382, 'Active'),
(253, 'Fortune Select SG Highway', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 383, 'Active'),
(254, 'Taj Skyline', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 384, 'Active'),
(255, 'Hotel Shree Dhara', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 385, 'Active'),
(256, 'Guruprerna Beacon Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 386, 'Active'),
(257, 'Hotel The Manek', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 387, 'Active'),
(258, 'Hotel Devang', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 388, 'Active'),
(259, 'Hotel Devkinandan', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 389, 'Active'),
(260, 'Hotel Sky', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 390, 'Active'),
(261, 'Hotal roma kristo', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 391, 'Active'),
(262, 'The Neemaya Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 392, 'Active'),
(263, 'Hotel Tulsi Residency', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 393, 'Active'),
(264, 'Serena Beach Resort Mandvi', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 394, 'Active'),
(265, 'Beetle Smartotels', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 395, 'Active'),
(266, 'Ryan Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 396, 'Active'),
(267, 'The Shiv Nautica', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 397, 'Active'),
(268, 'Kutch Yatra Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 398, 'Active'),
(269, 'Hotel Kutch Desert', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 399, 'Active'),
(270, 'StayGuru Park View Residency', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 400, 'Active'),
(271, 'StayGuru Resort Farm Villa', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 401, 'Active'),
(272, 'Kutir Craft Village Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 402, 'Active'),
(273, 'The Fern Royal Farm Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 403, 'Active'),
(274, 'Holiday Resort & Spa', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 404, 'Active'),
(275, 'Seven Sky Clarks Exotica', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 405, 'Active'),
(276, 'Gateway to Rann Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 406, 'Active'),
(277, 'Desert Coursers', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 407, 'Active'),
(278, 'Eastern Gate A Bergamont Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 408, 'Active'),
(279, 'ARIEES GRAND', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 409, 'Active'),
(280, 'TSG Emerald View Hotel & Spa', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 410, 'Active'),
(281, 'Hotel De Pebbles', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 411, 'Active'),
(282, 'Hotel Blue Bridge Homes', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 412, 'Active'),
(283, 'Hotel Marina Manor', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 413, 'Active'),
(284, 'SeaScape', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 414, 'Active'),
(285, 'The Tamarind Tree Hotel & Restaurant', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 415, 'Active'),
(286, 'SeaShell Coral Cove', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 416, 'Active'),
(287, 'Adhvasaha Beach Spa Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 417, 'Active'),
(288, 'Silver Sand Sentinel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 418, 'Active'),
(289, 'Hotel Sand Heaven', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 419, 'Active'),
(290, 'Hotel Horizon Hues', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 420, 'Active'),
(291, 'TSG Blue Resort & Spa', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 421, 'Active'),
(292, 'The Ocean Blue Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 422, 'Active'),
(293, 'Shangrilas Beach Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 423, 'Active'),
(294, 'The Wild Orchid Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 424, 'Active'),
(295, 'White Coral Beach Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 425, 'Active'),
(296, 'Eco Villa Palm Beach Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 426, 'Active'),
(297, 'Symphony Palms Beach Resort And Spa', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 427, 'Active'),
(298, 'Ocean Tree Beach Resort & Spa', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 428, 'Active'),
(299, 'Sandyy Wavess Beach Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 429, 'Active'),
(300, 'APARUPA SANDS MARINA', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 430, 'Active'),
(301, 'Munjoh Ocean Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 431, 'Active'),
(302, 'Coral Reef Resort & Spa', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 432, 'Active'),
(303, 'Jalakara', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 433, 'Active'),
(304, 'TSG Aura Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 434, 'Active'),
(305, 'Reef Valley Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 435, 'Active'),
(306, 'Coco N huts Beach Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 436, 'Active'),
(307, 'CS Empire', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 437, 'Active'),
(308, 'Kalapani Beach Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 438, 'Active'),
(309, 'Premier Inn Abu Dhabi Capital Centre Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 439, 'Active'),
(310, 'Premier Inn Abu Dhabi Airport (Business Park) Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 440, 'Active'),
(311, 'Centro Yas Island', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 441, 'Active'),
(312, 'Centro Capital Centre', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 442, 'Active'),
(313, 'Centro Al Manhal', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 443, 'Active'),
(314, 'Platinum Hotel Apartments', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 444, 'Active'),
(315, 'Trianon Royal Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 445, 'Active'),
(316, 'Villaggio Hotel & Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 446, 'Active'),
(317, 'Pearl Rotana Capital Centre', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 447, 'Active'),
(318, 'Sheraton Khalidiya Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 448, 'Active'),
(319, 'Park Arjaan by Rotana', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 449, 'Active'),
(320, 'Capital Centre Arjaan by Rotana', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 450, 'Active'),
(321, 'Beach Rotana', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 451, 'Active'),
(322, 'Fairmont Bab Al Bahr', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 452, 'Active'),
(323, 'Khalidiya Palace Rayhaan by Rotana', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 453, 'Active'),
(324, 'Emirates Palace Mandarin Oriental', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 454, 'Active'),
(325, 'Bab Al Qasr Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 455, 'Active'),
(326, 'Novotel Suites Mall Avenue', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 456, 'Active'),
(327, 'Rove At The Park', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 457, 'Active'),
(328, 'ibis Mall Avenue', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 458, 'Active'),
(329, 'Rove Expo City', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 459, 'Active'),
(330, 'Rove City Centre', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 460, 'Active'),
(331, 'eStay Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 461, 'Active'),
(332, 'Citadines Culture Village', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 462, 'Active'),
(333, 'Citymax Hotel Bur', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 463, 'Active'),
(334, 'Rove La Mer Beach', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 464, 'Active'),
(335, 'The George Hotel by Saffron', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 465, 'Active'),
(336, 'Sunday Mega Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 466, 'Active'),
(337, 'Aavri hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 467, 'Active'),
(338, 'Aloft Dubai Creek', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 468, 'Active'),
(339, 'VOGO Grand Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 469, 'Active'),
(340, 'Atana Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 470, 'Active'),
(341, 'Movenpick Grand ', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 471, 'Active'),
(342, 'Khalidia Palace Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 472, 'Active'),
(343, 'Media Rotana', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 473, 'Active'),
(344, 'Avani Palm View', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 474, 'Active'),
(345, 'The Tower Plaza Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 475, 'Active'),
(346, 'V Check inn', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 476, 'Active'),
(347, 'Howard Square Boutique Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 477, 'Active'),
(348, 'Khaosan Palace', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 478, 'Active'),
(349, 'The Cottage Suvarnabhumi', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 479, 'Active'),
(350, 'The Ram Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 480, 'Active'),
(351, 'ZENNIQ Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 481, 'Active'),
(352, 'Nanda Heritage Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 482, 'Active'),
(353, 'Arawana Express Phromphong', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 483, 'Active'),
(354, 'Le Fenix Sukhumvit Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 484, 'Active'),
(355, 'Watana Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 485, 'Active'),
(356, 'Amaranta Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 486, 'Active'),
(357, 'Qiu Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 487, 'Active'),
(358, 'Centara Watergate Pavilion Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 488, 'Active'),
(359, 'Tinidee Trendy', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 489, 'Active'),
(360, 'The Siam Heritage Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 490, 'Active'),
(361, 'Koon Hotel Sukhumvit', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 491, 'Active'),
(362, 'Oakwood Suites Tiwanon', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 492, 'Active'),
(363, 'The Grand Fourwings Convention Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 493, 'Active'),
(364, 'The Continent Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 494, 'Active'),
(365, 'Al Meroz Hotel ', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 495, 'Active'),
(366, 'Best Bella', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 496, 'Active'),
(367, 'HT9 Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 497, 'Active'),
(368, 'Sabai Sabana', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 498, 'Active'),
(369, 'The Leela Resort & Spa', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 499, 'Active'),
(370, 'Basaya Beach Hotel & Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 500, 'Active'),
(371, 'Sabai Wing Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 501, 'Active'),
(372, 'Seaside Jomtien Beach', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 502, 'Active'),
(373, 'Sunshine Hotel & Residences', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 503, 'Active'),
(374, 'B2 Jomtien', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 504, 'Active'),
(375, 'IVORY PALACE HOTEL', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 505, 'Active'),
(376, 'Lets Hyde Resort & Villas', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 506, 'Active'),
(377, 'LK President', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 507, 'Active'),
(378, 'Arden Hotel and Residence', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 508, 'Active'),
(379, 'Cholchan Beach Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 509, 'Active'),
(380, 'Siam Bayshore', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 510, 'Active'),
(381, 'Garden Cliff Resort Spa', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 511, 'Active'),
(382, 'Arbour Hotel and Residence', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 512, 'Active'),
(383, 'Pullman Pattaya Hotel G', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 513, 'Active'),
(384, 'Saisawan Beach Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 514, 'Active'),
(385, 'Mandarin Eastville', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 515, 'Active'),
(386, 'The Besavana', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 516, 'Active'),
(387, 'Bedline Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 517, 'Active'),
(388, 'Niranapa Boutique Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 518, 'Active'),
(389, 'The Malika Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 519, 'Active'),
(390, 'Grand Villa Luxury Time', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 520, 'Active'),
(391, 'EcoLoft Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 521, 'Active'),
(392, 'Sound Gallery House', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 522, 'Active'),
(393, '7Q Patong Beach Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 523, 'Active'),
(394, 'The Top Patong Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 524, 'Active'),
(395, 'Nonnita Boutique Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 525, 'Active'),
(396, 'Jungle Experience Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 526, 'Active'),
(397, 'The Pago Design Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 527, 'Active'),
(398, 'Quality Beach Resorts and Spa', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 528, 'Active'),
(399, 'Grand Supicha City Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 529, 'Active'),
(400, 'Tour De', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 530, 'Active'),
(401, 'The Nchantra Pool Suite', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 531, 'Active'),
(402, 'ID Residences', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 532, 'Active'),
(403, 'P.P. Casita Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 533, 'Active'),
(404, 'The Beach Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 534, 'Active'),
(405, 'Sand Sea View Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 535, 'Active'),
(406, 'Chang Grand Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 536, 'Active'),
(407, 'Paradise Pearl Bungalows', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 537, 'Active'),
(408, 'Chaokoh Phi Phi Hotel And Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 538, 'Active'),
(409, 'PP Charlie Beach Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 539, 'Active'),
(410, 'Andaman Legacy Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 540, 'Active'),
(411, 'P.P. Maiyada Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 541, 'Active'),
(412, 'Panmanee Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 542, 'Active'),
(413, 'PP Mountain Beach Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 543, 'Active'),
(414, 'PP Princess Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 544, 'Active'),
(415, 'Arenaa Star Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 545, 'Active'),
(416, 'MPalace Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 546, 'Active'),
(417, 'Expressionz Premium Suites', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 547, 'Active'),
(418, 'Mana Mana Suites at Ceylonz', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 548, 'Active'),
(419, 'GRAND BARAKAH HOTEL', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 549, 'Active'),
(420, 'WP Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 550, 'Active'),
(421, 'Pacific Express Hotel Central Market', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 551, 'Active'),
(422, 'Izumi Hotel Bukit Bintang', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 552, 'Active'),
(423, 'Hotel AL Amin', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 553, 'Active'),
(424, 'Silka Maytower', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 554, 'Active'),
(425, 'Upper View Regalia Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 555, 'Active'),
(426, 'Oasia Suites', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 556, 'Active'),
(427, 'East Riverine Boutique Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 557, 'Active'),
(428, 'IDEAS Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 558, 'Active'),
(429, 'Furama Bukit Bintang', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 559, 'Active'),
(430, 'Sunway Putra Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 560, 'Active'),
(431, 'THE FACE Suites', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 561, 'Active'),
(432, 'Berjaya Times Square Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 562, 'Active'),
(433, 'Flixses Suites at Platinum', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 563, 'Active'),
(434, 'M Resort & Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 564, 'Active'),
(435, 'Hanoi Marigold Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 565, 'Active'),
(436, 'Mayflower Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 566, 'Active'),
(437, 'Hotel Mely', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 567, 'Active'),
(438, 'Alisa Hotel & Spa', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 568, 'Active'),
(439, 'Affa Boutique Hotel HaNoi', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 569, 'Active'),
(440, 'Grand Dragon Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 570, 'Active'),
(441, 'Golden Moon Hotel & Travel Suite', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 571, 'Active'),
(442, 'Sunrise Hanoi Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 572, 'Active'),
(443, 'Royal Holiday Hanoi Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 573, 'Active'),
(444, 'Luxury Backpackers Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 574, 'Active'),
(445, 'La Siesta Classic Ma May', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 575, 'Active'),
(446, 'Hanoi Vacanza Premier Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 576, 'Active'),
(447, 'Madelise Adora Hotel & Travel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 577, 'Active'),
(448, 'Aurora Premium - A Lifestyle Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 578, 'Active'),
(449, 'Hanoi Elite hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 579, 'Active'),
(450, 'Peridot Grand Luxury Boutique Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 580, 'Active'),
(451, 'Hotel Chateau de Hanoi', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 581, 'Active'),
(452, 'Dolce By Wyndham Hanoi Golden Lake', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 582, 'Active'),
(453, 'The Oriental Jade Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 583, 'Active'),
(454, 'Pullman Hanoi', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 584, 'Active'),
(455, 'Seahorse Signature By Haviland', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 585, 'Active'),
(456, 'Central Hotel & Spa', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 586, 'Active'),
(457, 'Gold Hotel Da Nang', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 587, 'Active'),
(458, 'Pariat Hotel & Apartment', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 588, 'Active'),
(459, 'Phu An Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 589, 'Active'),
(460, 'The House of Delights Hotel & Apartment', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 590, 'Active'),
(461, 'Quoc Cuong Center Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 591, 'Active'),
(462, 'Avora Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 592, 'Active'),
(463, 'A25 Hotel - Danang', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 593, 'Active'),
(464, 'Iris Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 594, 'Active'),
(465, 'New Orient Hotel Danang', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 595, 'Active'),
(466, 'Haian Riverfront Hotel Da Nang', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 596, 'Active'),
(467, ' Eden Plaza Hotel Danang', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 597, 'Active'),
(468, 'Vanda Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 598, 'Active'),
(469, 'Samdi Hotel Da Nang', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 599, 'Active'),
(470, 'Sanouva Danang Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 600, 'Active'),
(471, ' Hilton Da Nang', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 601, 'Active'),
(472, 'The Blossom Resort Danang ', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 602, 'Active'),
(473, 'Crowne Plaza Danang City Centre by IHG', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 603, 'Active'),
(474, 'Muong Thanh Luxury Han River Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 604, 'Active'),
(475, 'Novotel Danang Premier Han River', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 605, 'Active'),
(476, 'Halong Dragon Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 606, 'Active'),
(477, 'The Postcard Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 607, 'Active'),
(478, 'Diamond Luxury Hotel Ha Long', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 608, 'Active'),
(479, 'Halong & Me Home hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 609, 'Active'),
(480, 'Ha Long Essence Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 610, 'Active'),
(481, 'Elysinam Boutique Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 611, 'Active'),
(482, 'Bai Chay Panda Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 612, 'Active'),
(483, 'Ha Long DC Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 613, 'Active'),
(484, 'Manarola Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 614, 'Active'),
(485, 'La Casa Homestay', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 615, 'Active'),
(486, 'Novotel Ha Long Bay', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 616, 'Active'),
(487, 'Gray Line Halong Cruise', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 617, 'Active'),
(488, 'D Anniversary of Ha Long', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 618, 'Active'),
(489, 'Halong Palace Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 619, 'Active'),
(490, 'Mithrin Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 620, 'Active'),
(491, 'Wyndham Legend Halong Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 621, 'Active'),
(492, 'Citadines Marina Halong', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 622, 'Active'),
(493, 'Vinpearl Resort & Spa Ha Long', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 623, 'Active'),
(494, 'Paddington Hotel Ha Long', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 624, 'Active'),
(495, 'The Watson Premium Halong Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 625, 'Active'),
(496, 'Le Dream Boutique Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 626, 'Active'),
(497, 'The Granite Luxury Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 627, 'Active'),
(498, 'Veno Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 628, 'Active'),
(499, 'VERY HOTEL', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 629, 'Active'),
(500, 'Macalister Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 630, 'Active'),
(501, 'Armenian Street Heritage Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 631, 'Active'),
(502, 'CYC Heritage Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 632, 'Active'),
(503, 'Victoria Garden Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 633, 'Active'),
(504, 'The Leith', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 634, 'Active'),
(505, 'Apple Heritage Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 635, 'Active'),
(506, 'Muntri Mews', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 636, 'Active'),
(507, 'St. Giles Wembley', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 637, 'Active'),
(508, 'Gurney Bay Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 638, 'Active'),
(509, 'Ascott Gurney', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 639, 'Active'),
(510, 'Fifth Avenue Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 640, 'Active'),
(511, 'Eastern & Oriental Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 641, 'Active'),
(512, 'Ryokan Muntri Boutique Hostel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 642, 'Active'),
(513, 'The Shore Hotel and Residences', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 643, 'Active'),
(514, 'Hotel Sentral Riverview', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 644, 'Active'),
(515, 'Estadia Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 645, 'Active'),
(516, 'Hallmark View Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 646, 'Active'),
(517, 'SGI Vacation Club Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 647, 'Active'),
(518, 'Kapitan Kongsi Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 648, 'Active'),
(519, 'Arenaa De Luxe Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 649, 'Active'),
(520, 'Euro Rich Hotel ', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 650, 'Active'),
(521, 'Marvelux Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 651, 'Active'),
(522, 'Hotel Seri Costa', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 652, 'Active'),
(523, 'Swan Garden Hotel ', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 653, 'Active'),
(524, 'La Boss Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 654, 'Active'),
(525, 'Imperial Heritage Boutique and Gourmet Hotel ', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 655, 'Active'),
(526, 'Kings Green Hotel City Centre', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 656, 'Active'),
(527, 'Hallmark Crown Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 657, 'Active'),
(528, 'Hatten Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 658, 'Active'),
(529, 'Rimba Hang Kasturi Villa', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 659, 'Active'),
(530, 'Essam Deluxe Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 660, 'Active'),
(531, 'Rusel Park Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 661, 'Active'),
(532, 'Golden Horn Apart Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 662, 'Active'),
(533, 'Parkway Inn Hotel and Spa', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 663, 'Active'),
(534, 'West Shine Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 664, 'Active'),
(535, 'Aysberq Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 665, 'Active'),
(536, 'The Crescent Beach Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 666, 'Active'),
(537, 'La Corne Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 667, 'Active'),
(538, 'Alba Hotel and Spa', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 668, 'Active'),
(539, 'Badamdar Hotel and Residence', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 669, 'Active'),
(540, 'Movenpick Hotel Winter Park ', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 670, 'Active'),
(541, 'Sapphire Bayil Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 671, 'Active'),
(542, 'Sapphire City Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 672, 'Active'),
(543, 'Dinamo Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 673, 'Active'),
(544, 'MinAli Boutique Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 674, 'Active'),
(545, 'Sheki Park', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 675, 'Active'),
(546, 'West Shine Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 676, 'Active'),
(547, 'Shah Palace Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 677, 'Active'),
(548, 'Macara Village Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 678, 'Active'),
(549, 'Quba Vadi Chalet Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 679, 'Active'),
(550, 'Luxe Lankaran Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 680, 'Active'),
(551, 'Khan Lankaran Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 681, 'Active'),
(552, 'Riva Hill Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 682, 'Active'),
(553, 'Hirkan Park Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 683, 'Active'),
(554, 'Legian Paradiso Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 684, 'Active'),
(555, 'Ganga Hotel and Apartment', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 685, 'Active'),
(556, 'The Alea Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 686, 'Active'),
(557, 'Mangga Wangga Living', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 687, 'Active'),
(558, 'Grand La Walon Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 688, 'Active'),
(559, 'Legian Village Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 689, 'Active'),
(560, 'Bakung Ubud Resort and Villa', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 690, 'Active'),
(561, 'Villa Puri Royan', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 691, 'Active'),
(562, 'Rofa Kuta Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 692, 'Active'),
(563, 'Ananta Legian Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 693, 'Active'),
(564, 'Grand Zuri Hotels', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 694, 'Active'),
(565, 'Jimbaran Bay Beach Resort and Spa', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 695, 'Active'),
(566, 'Relaxing Resort and Spa', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 696, 'Active'),
(567, 'The One Legian', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 697, 'Active'),
(568, 'The Anvaya Beach Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 698, 'Active'),
(569, 'The Crystal Luxury Bay Resort Nusa Dua', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 699, 'Active'),
(570, 'The Sakala Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 700, 'Active'),
(571, 'Klapa Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 701, 'Active'),
(572, 'Ayodya Resort ', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 702, 'Active'),
(573, 'Moritz Biz', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 703, 'Active'),
(574, 'Grand Picasso Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 704, 'Active'),
(575, 'Coins Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 705, 'Active'),
(576, 'Ayaka Suites', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 706, 'Active'),
(577, 'Heef Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 707, 'Active'),
(578, 'Sahati Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 708, 'Active'),
(579, 'Verse Luxe Hotel ', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 709, 'Active'),
(580, 'HORU Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 710, 'Active'),
(581, 'Cool Living', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 711, 'Active'),
(582, 'Grand Cemara Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 712, 'Active'),
(583, 'Hariston Hotel and Suites', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 713, 'Active'),
(584, 'BW Kemayoran Hotel and Convention', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 714, 'Active'),
(585, 'Grand Whiz Poins', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 715, 'Active'),
(586, 'YUAN GARDEN HOTEL', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 716, 'Active'),
(587, 'Aston Kartika Grogol Hotel and Conference Center', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 717, 'Active'),
(588, 'Sunlake Waterfront Resort and Convention', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 718, 'Active'),
(589, 'Merlynn Park Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 719, 'Active'),
(590, 'The Grove Suites by Grand Aston', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 720, 'Active'),
(591, 'Aryaduta Suites', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 721, 'Active'),
(592, 'Hotel Grand Sahid Jaya', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 722, 'Active'),
(593, 'Grand Malioboro', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 723, 'Active');
INSERT INTO `vendor_login` (`login_id`, `username`, `password`, `email`, `vendor_type`, `user_id`, `active_flag`) VALUES
(594, 'Arte Hotel Malioboro', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 724, 'Active'),
(595, 'Indies Heritage Hotel ', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 725, 'Active'),
(596, 'Ibis Yogyakarta Adi Sucipto', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 726, 'Active'),
(597, 'LPP Convention Hotel ', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 727, 'Active'),
(598, 'Grand Puri Saron Hotel Malioboro', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 728, 'Active'),
(599, 'De Laxston Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 729, 'Active'),
(600, 'favehotel Malioboro Yogyakarta', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 730, 'Active'),
(601, 'Emersia Malioboro Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 731, 'Active'),
(602, 'Hotel Khas Malioboro', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 732, 'Active'),
(603, 'Forriz Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 733, 'Active'),
(604, 'Hotel New Saphir Yogyakarta', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 734, 'Active'),
(605, 'Royal Malioboro by Aston ', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 735, 'Active'),
(606, 'Swiss-Belboutique Yogyakarta', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 736, 'Active'),
(607, 'The Alana Hotel and Conference Center Malioboro', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 737, 'Active'),
(608, 'Jambuluwuk Malioboro Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 738, 'Active'),
(609, 'Grand Mercure Yogyakarta Adi Sucipto', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 739, 'Active'),
(610, ' Hotel Tentrem Yogyakarta', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 740, 'Active'),
(611, 'Artotel Suites Bianti - Yogyakarta ', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 741, 'Active'),
(612, 'The Phoenix Hotel Yogyakarta', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 742, 'Active'),
(613, 'Sylvia Resort Komodo', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 743, 'Active'),
(614, 'Mohini Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 744, 'Active'),
(615, 'Parlezo Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 745, 'Active'),
(616, 'Hotel Bonne Nuit', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 746, 'Active'),
(617, 'Selini on the Hill Villas and Spa     ', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 747, 'Active'),
(618, 'Exotic Komodo Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 748, 'Active'),
(619, 'L Bajo Hotel  Makassar', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 749, 'Active'),
(620, 'Palulu Garden Homestay', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 750, 'Active'),
(621, 'Aulya Hotel Labuhanbajo', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 751, 'Active'),
(622, 'Bayview Gardens Hotel  ', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 752, 'Active'),
(623, 'Loccal Collection Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 753, 'Active'),
(624, 'Blue Marlin Dive Komodo', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 754, 'Active'),
(625, 'Seaesta Komodo Hostel and Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 755, 'Active'),
(626, 'The Seraya Resort Komodo', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 756, 'Active'),
(627, 'Flamingo Bajo Waecicu', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 757, 'Active'),
(628, 'Meruorah Komodo Labuan Bajo   ', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 758, 'Active'),
(629, 'Ayana Komodo Waecicu Beach', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 759, 'Active'),
(630, 'Plataran Komodo Resort and Spa', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 760, 'Active'),
(631, 'Sudamala Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 761, 'Active'),
(632, 'La Rosa Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 762, 'Active'),
(633, 'Behlys Boutique', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 763, 'Active'),
(634, 'Rozzna Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 764, 'Active'),
(635, 'Aerotel Muscat', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 765, 'Active'),
(636, 'Al Maha Int', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 766, 'Active'),
(637, 'Centara Life Muscat Dunes Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 767, 'Active'),
(638, 'Star Dahlia Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 768, 'Active'),
(639, 'Al Murooj Hotel Apartments', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 769, 'Active'),
(640, 'Riyam Hotel Muscat', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 770, 'Active'),
(641, 'Savoy Inn Grand Hotel Apartments', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 771, 'Active'),
(642, 'Haffa House Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 772, 'Active'),
(643, 'Al Falaj Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 773, 'Active'),
(644, 'Golden Tulip Headington Ruwi', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 774, 'Active'),
(645, 'Boulevard Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 775, 'Active'),
(646, 'Shangri La Barr', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 776, 'Active'),
(647, 'Al Nile Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 777, 'Active'),
(648, 'Souly Ecolodge Salalah', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 778, 'Active'),
(649, 'Atana Stay Salalah', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 779, 'Active'),
(650, 'Samharam Resorts Salalah', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 780, 'Active'),
(651, ' Star Emirates garden villas', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 781, 'Active'),
(652, 'Al Jabal Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 782, 'Active'),
(653, 'Dhofar Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 783, 'Active'),
(654, 'Ajwan Hotels Apartments in Salalah', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 784, 'Active'),
(655, 'Rimal Suites', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 785, 'Active'),
(656, 'Gateway Salalah hotel apartments', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 786, 'Active'),
(657, 'The Plaza Hotel and Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 787, 'Active'),
(658, 'Belad Bont Hotel & Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 788, 'Active'),
(659, 'Tulip Inn Majan Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 789, 'Active'),
(660, 'Grand flora hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 790, 'Active'),
(661, 'Al Baleed Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 791, 'Active'),
(662, 'Nizwa Hotel Apartments', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 792, 'Active'),
(663, 'Dreamland Hotel Apartment', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 793, 'Active'),
(664, 'Al Diyar Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 794, 'Active'),
(665, 'Jabal Akhdar Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 795, 'Active'),
(666, 'Falaj Daris Hotel Nizwa', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 796, 'Active'),
(667, 'Antique Inn Nizwa', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 797, 'Active'),
(668, 'Manarat Manah Hotel Apartments', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 798, 'Active'),
(669, 'Al Karam Hotel Apartment', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 799, 'Active'),
(670, 'Sama Hotel Aljabal Alakhdar', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 800, 'Active'),
(671, 'Nizwa Inn Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 801, 'Active'),
(672, 'Anantara Al Jabal Al Akhdar Resort', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 802, 'Active'),
(673, 'Alila Jabal Akhdar', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 803, 'Active'),
(674, 'Sahab Resort and Spa', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 804, 'Active'),
(675, 'Harbour Ville Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 805, 'Active'),
(676, ' Harbour Ville Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 806, 'Inactive'),
(677, 'Rest Chinatown Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 807, 'Active'),
(678, 'ST Signature Tanjong Pagar', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 808, 'Active'),
(679, 'The Southbridge Hotel Restaurant and Whiskey Bar', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 809, 'Active'),
(680, 'Zen Rooms Bukit Merah ', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 810, 'Active'),
(681, 'Hotel Mono ', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 811, 'Active'),
(682, 'Hotel Calmo Chinatown', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 812, 'Active'),
(683, 'The Inn at Temple Street', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 813, 'Active'),
(684, 'Siloso Beach Resort ', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 814, 'Active'),
(685, 'Travelodge Harbourfront', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 815, 'Active'),
(686, 'M Hotel Singapore City Centre', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 816, 'Active'),
(687, 'Link Hotel ', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 817, 'Active'),
(688, 'Oasia Hotel Downtown', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 818, 'Active'),
(689, 'The Outpost Hotel Sentosa ', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 819, 'Active'),
(690, 'Shangri-La Rasa Sentosa ', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 820, 'Active'),
(691, 'Sofitel Singapore Sentosa Resort & Spa', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 821, 'Active'),
(692, 'Amara Sanctuary Sentosa', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 822, 'Active'),
(693, 'Hotel Ora', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 823, 'Active'),
(694, 'Ascott Raffles Place Singapore', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 824, 'Active'),
(695, 'The Fullerton Bay Hotel Singapore', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 825, 'Active'),
(696, 'Beach Grand and Spa Premium', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 826, 'Active'),
(697, 'Acacia Beach Hotel ', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 827, 'Active'),
(698, 'Newtown Inn', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 828, 'Active'),
(699, 'Turquoise Residence by UI', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 829, 'Active'),
(700, 'Club BLU', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 830, 'Active'),
(701, 'Hathaa Beach', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 831, 'Active'),
(702, 'Ripple Beach Inn', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 832, 'Active'),
(703, 'Huvan Beach Hotel ', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 833, 'Active'),
(704, 'Vilu Cafe', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 834, 'Active'),
(705, 'Noomoo Maldives', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 835, 'Active'),
(706, 'Hotel Lonuveli', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 836, 'Active'),
(707, 'Rivethi Beach Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 837, 'Active'),
(708, 'Hotel Ocean Grand at Hulhumale', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 838, 'Active'),
(709, 'Airport Beach Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 839, 'Active'),
(710, 'Reef House Maldives', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 840, 'Active'),
(711, 'Dreams Grand', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 841, 'Active'),
(712, 'Hathaa Beach Maldives', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 842, 'Active'),
(713, 'Rehendhi Villa', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 843, 'Active'),
(714, 'Sunrise Beach and Spa', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 844, 'Active'),
(715, 'Kaani Beach Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 845, 'Active'),
(716, 'Rahaa Resort Maldives', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 846, 'Active'),
(717, 'Velana Beach Hotel Maldives', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 847, 'Active'),
(718, 'Ithaa Beach Maldives', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 848, 'Active'),
(719, 'Charming Holiday Lodge', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 849, 'Active'),
(720, 'Lagoon Lodge', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 850, 'Active'),
(721, 'Wave Sound by 3S Maldives', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 851, 'Active'),
(722, 'Coral Crown Hotel and Spa', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 852, 'Active'),
(723, 'Equa Reef Maldives', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 853, 'Active'),
(724, 'Green Wing Guest House', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 854, 'Active'),
(725, 'Alimas Guest House', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 855, 'Active'),
(726, 'Dhirey', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 856, 'Active'),
(727, 'Rekidhiye Inn', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 857, 'Active'),
(728, 'Canareef Resort Maldives ', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 858, 'Active'),
(729, 'Shangri La s Villingili Resort and Spa', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 859, 'Active'),
(730, 'Abuharee Grand', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 860, 'Active'),
(731, ' One On Inn', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 861, 'Active'),
(732, 'Sring Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 862, 'Active'),
(733, 'La Galerie Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 863, 'Active'),
(734, 'Yoko Airport Saigon Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 864, 'Active'),
(735, 'M Village Living Cuu Long', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 865, 'Active'),
(736, 'The Umi Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 866, 'Active'),
(737, 'The Noble Swan Hotel - new world', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 867, 'Active'),
(738, 'Prague Hotel Vietnam', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 868, 'Active'),
(739, 'The Luxe Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 869, 'Active'),
(740, 'Sunrise Central Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 870, 'Active'),
(741, 'C Central Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 871, 'Active'),
(742, 'Alagon Saigon', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 872, 'Active'),
(743, 'Parkroyal Saigon', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 873, 'Active'),
(744, 'Alagon Plus Hotel & Spa', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 874, 'Active'),
(745, 'Silverland Yen Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 875, 'Active'),
(746, 'Lavis 18 Residence', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 876, 'Active'),
(747, 'Windsor Plaza Hotel', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 877, 'Active'),
(748, 'Eastin Grand Hotel Saigon', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 878, 'Active'),
(749, 'Hilton Saigon', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 879, 'Active'),
(750, 'Equatorial Ho Chi Minh City', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 880, 'Active'),
(751, 'La Siesta Premium Saigon', '8nPnLUzUO4nqlg==', '', 'Hotel Vendor', 881, 'Active'),
(752, 'Sai transporter', '+nfkK0/VO4zjlA==', '', 'Transport Vendor', 1, 'Active'),
(753, 'Sujata DMc', '+nfkK0/VO4zjlA==', '', 'DMC Vendor', 1, 'Active'),
(754, 'Arti vehicles', '+nfkK0/VO4zjlA==', 'qSO4fVOMfs++xZ5OIkIUu7TfUY4=', 'Car Rental Vendor', 1, 'Active'),
(755, 'Purva visa', '+nfkK0/VO4zjlA==', '', 'Visa Vendor', 1, 'Active'),
(756, 'Ishwari flight booking center', '+nfkK0/VO4zjlA==', '', 'Ticket Vendor', 1, 'Active'),
(757, 'Sakshi travels and tours', '+nfkK0/VO4zjlA==', '', 'Excursion Vendor', 1, 'Active'),
(758, 'neha Cruise', '+nfkK0/VO4zjlA==', '', 'Cruise Vendor', 1, 'Active'),
(759, 'Kajal train ticket services', '+nfkK0/VO4zjlA==', '', 'Train Ticket Vendor', 1, 'Active'),
(760, 'Rupali tours and travels', '+nfkK0/VO4zjlA==', '', 'Insurance Vendor', 1, 'Active'),
(761, 'sai suppliers', '+nfkK0/VO4zjlA==', '', 'Other Vendor', 1, 'Active');

-- --------------------------------------------------------

--
-- Table structure for table `vendor_payment_master`
--

CREATE TABLE `vendor_payment_master` (
  `payment_id` int(11) NOT NULL,
  `estimate_id` int(11) NOT NULL,
  `financial_year_id` int(11) NOT NULL,
  `branch_admin_id` int(11) NOT NULL,
  `emp_id` int(11) NOT NULL,
  `vendor_type` varchar(100) NOT NULL,
  `vendor_type_id` int(11) NOT NULL,
  `estimate_type` varchar(300) NOT NULL,
  `estimate_type_id` int(11) NOT NULL,
  `payment_date` date NOT NULL,
  `payment_mode` varchar(200) NOT NULL,
  `payment_amount` decimal(50,2) NOT NULL,
  `bank_name` varchar(300) NOT NULL,
  `transaction_id` varchar(300) NOT NULL,
  `remark` text NOT NULL,
  `bank_id` int(11) NOT NULL,
  `payment_evidence_url` text NOT NULL,
  `clearance_status` varchar(100) NOT NULL,
  `created_at` date NOT NULL,
  `delete_status` int(11) NOT NULL,
  `status` varchar(10) NOT NULL,
  `currency_code` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `vendor_refund_master`
--

CREATE TABLE `vendor_refund_master` (
  `refund_id` int(11) NOT NULL,
  `financial_year_id` int(11) NOT NULL,
  `estimate_id` int(11) NOT NULL,
  `payment_date` date NOT NULL,
  `payment_mode` varchar(200) NOT NULL,
  `payment_amount` decimal(50,2) NOT NULL,
  `bank_name` varchar(300) NOT NULL,
  `transaction_id` varchar(300) NOT NULL,
  `bank_id` int(11) NOT NULL,
  `clearance_status` varchar(100) NOT NULL,
  `created_at` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `vendor_reply_master`
--

CREATE TABLE `vendor_reply_master` (
  `id` int(11) NOT NULL,
  `quotation_for` varchar(200) NOT NULL,
  `request_id` int(11) NOT NULL,
  `supplier_id` int(11) NOT NULL,
  `transport_cost` decimal(50,2) NOT NULL,
  `excursion_cost` decimal(50,2) NOT NULL,
  `visa_cost` decimal(50,2) NOT NULL,
  `hotel_cost` decimal(50,2) NOT NULL,
  `total_cost` decimal(50,2) NOT NULL,
  `currency_code` int(11) NOT NULL,
  `enquiry_spec` text NOT NULL,
  `created_at` date NOT NULL,
  `created_by` varchar(200) NOT NULL,
  `enquiry_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `vendor_request_master`
--

CREATE TABLE `vendor_request_master` (
  `request_id` int(11) NOT NULL,
  `enquiry_id` int(11) NOT NULL,
  `emp_id` int(11) NOT NULL,
  `quotation_for` varchar(100) NOT NULL,
  `city_id` varchar(200) NOT NULL,
  `vendor_city_id` varchar(100) NOT NULL,
  `branch_admin_id` int(11) NOT NULL,
  `tour_type` varchar(100) NOT NULL,
  `quotation_date` date NOT NULL,
  `airport_pickup` varchar(100) NOT NULL,
  `cab_type` varchar(100) NOT NULL,
  `transfer_type` varchar(100) NOT NULL,
  `enquiry_specification` text NOT NULL,
  `dynamic_fields` text NOT NULL,
  `hotel_entries` text NOT NULL,
  `dmc_entries` text NOT NULL,
  `transport_entries` text NOT NULL,
  `excursion_specification` text NOT NULL,
  `bid_status` varchar(100) NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `vendor_response_entries`
--

CREATE TABLE `vendor_response_entries` (
  `response_id` int(11) NOT NULL,
  `entry_id` int(11) NOT NULL,
  `services` varchar(200) NOT NULL,
  `description` varchar(200) NOT NULL,
  `amount` decimal(50,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `vendor_type_master`
--

CREATE TABLE `vendor_type_master` (
  `id` int(11) NOT NULL,
  `vendor_type` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `vendor_type_master`
--

INSERT INTO `vendor_type_master` (`id`, `vendor_type`) VALUES
(1, 'Hotel Vendor'),
(2, 'Transport Vendor'),
(3, 'Car Rental Vendor'),
(4, 'DMC Vendor'),
(5, 'Visa Vendor'),
(7, 'Ticket Vendor'),
(8, 'Excursion Vendor'),
(9, 'Insurance Vendor'),
(10, 'Train Ticket Vendor'),
(11, 'Other Vendor'),
(12, 'Cruise Vendor');

-- --------------------------------------------------------

--
-- Table structure for table `video_itinerary_master`
--

CREATE TABLE `video_itinerary_master` (
  `entry_id` int(11) NOT NULL,
  `dest_id` int(11) NOT NULL,
  `link` varchar(400) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `video_itinerary_master`
--

INSERT INTO `video_itinerary_master` (`entry_id`, `dest_id`, `link`) VALUES
(1, 1, 'https://www.youtube.com/embed/egNQ7NllqeU'),
(2, 2, 'https://www.youtube.com/embed/Jz67tyKrD84'),
(3, 3, 'https://www.youtube.com/embed/3DdwoaN0dY0'),
(4, 4, 'https://www.youtube.com/embed/wAvTzhN0LlI'),
(5, 5, 'https://www.youtube.com/embed/RFgOQWEvFOk'),
(6, 6, 'https://www.youtube.com/embed/wGquh31e-9o'),
(7, 7, 'https://www.youtube.com/embed/54AYUXM7Shw'),
(8, 8, 'https://www.youtube.com/embed/qfhVnaTKKkA'),
(9, 9, 'https://www.youtube.com/embed/H6qVKPq_42w'),
(10, 10, 'https://www.youtube.com/embed/vddyqaIue_Y'),
(11, 11, 'https://www.youtube.com/embed/DqSEeNzhmac'),
(12, 12, 'https://www.youtube.com/embed/P1GUFKitxCg'),
(13, 13, 'https://www.youtube.com/embed/m0ISTkjEgg8'),
(14, 14, 'https://www.youtube.com/embed/MxT231-KiE0'),
(15, 15, 'https://www.youtube.com/embed/pioeECQa8wg'),
(16, 16, 'https://www.youtube.com/embed/9aM6pglkgAM'),
(17, 17, 'https://www.youtube.com/embed/tj_nUUslxTs'),
(18, 18, 'https://www.youtube.com/embed/ITewL50652M'),
(19, 19, 'https://www.youtube.com/embed/OcPdC6GWmi4'),
(20, 20, 'https://www.youtube.com/embed/a2ClIlBTLVo'),
(21, 21, 'https://www.youtube.com/embed/D-ulrnraysY'),
(22, 22, 'https://www.youtube.com/embed/bMlc1FRcuNQ'),
(23, 23, 'https://www.youtube.com/embed/dVeR4DwnKuI'),
(24, 24, 'https://www.youtube.com/embed/x1N6uI11cxM'),
(25, 25, 'https://www.youtube.com/embed/g1Ztu5esAD4'),
(26, 26, 'https://www.youtube.com/embed/lEHcEU7KqL0'),
(27, 27, 'https://www.youtube.com/embed/RlS-CmqyO04'),
(28, 28, 'https://www.youtube.com/embed/2L9tuXdtiXk'),
(29, 29, 'https://www.youtube.com/embed/bAYPTiPjLTE'),
(30, 30, 'https://www.youtube.com/embed/5FWuVs31nYA'),
(31, 31, 'https://www.youtube.com/embed/bJ7WG-F-5zo'),
(32, 32, 'https://www.youtube.com/embed/rf0NiGRP8Us'),
(33, 33, 'https://www.youtube.com/embed/PLggUE1hRUU'),
(34, 34, 'https://www.youtube.com/embed/hqvMgW9Rno4'),
(35, 35, 'https://www.youtube.com/embed/NlGrayYP0f4'),
(36, 36, 'https://www.youtube.com/embed/J6EaQkZV2fA'),
(37, 37, 'https://www.youtube.com/embed/UUveddLw8hM'),
(38, 38, 'https://www.youtube.com/embed/BC1dIquiSY0'),
(39, 39, 'https://www.youtube.com/embed/VnZpFCsHJmA'),
(40, 40, 'https://www.youtube.com/embed/WbtGj2Ch17M'),
(41, 41, 'https://www.youtube.com/embed/pVkvEOFtPZ8'),
(42, 43, 'https://www.youtube.com/embed/4vbIjXEJHnk'),
(43, 44, 'https://www.youtube.com/embed/GtkDRWfWHXo'),
(44, 45, 'https://www.youtube.com/embed/UlBwl4TrbcU'),
(45, 46, 'https://www.youtube.com/embed/sqx9mu9Oibk'),
(46, 47, 'https://www.youtube.com/embed/MvvK26Xb3F0'),
(47, 48, 'https://www.youtube.com/embed/gY_12ukVkKA'),
(48, 49, 'https://www.youtube.com/embed/2dvrLY43awU'),
(49, 50, 'https://www.youtube.com/embed/YgXI1UOE2hY'),
(50, 51, 'https://www.youtube.com/embed/o7ifyH2dYoo'),
(51, 52, 'https://www.youtube.com/embed/ZpaIIyC25NA'),
(52, 53, 'https://www.youtube.com/embed/pkizhhiMDws'),
(53, 54, 'https://www.youtube.com/embed/cXWoEiXAWH8'),
(54, 55, 'https://www.youtube.com/embed/mq3kV3gTf1k'),
(55, 56, 'https://www.youtube.com/embed/fhvbehlXB8c'),
(56, 57, 'https://www.youtube.com/embed/G8AKgXvTcZs'),
(57, 58, 'https://www.youtube.com/embed/Ync6pQg5Z3g'),
(58, 59, 'https://www.youtube.com/embed/hN3Jmm7k7CA'),
(59, 60, 'https://www.youtube.com/embed/ITDgazDqtow'),
(60, 61, 'https://www.youtube.com/embed/7aPX7Y4OVN4'),
(61, 62, 'https://www.youtube.com/embed/1RjrJA7dQ2E'),
(62, 63, 'https://www.youtube.com/embed/K2JMtgBkXS4'),
(63, 64, 'https://www.youtube.com/embed/_J5KNP6d-uE'),
(64, 65, 'https://www.youtube.com/embed/UUH-gLSHhS0'),
(65, 66, 'https://www.youtube.com/embed/7_MuQ7II2xM'),
(66, 67, 'https://www.youtube.com/embed/nxmrvDhrmfM'),
(67, 68, 'https://www.youtube.com/embed/bNMIwXz_Lbs'),
(68, 69, 'https://www.youtube.com/embed/4jQx4IC1OXo'),
(69, 70, 'https://www.youtube.com/embed/JLUXjtrx2zE'),
(70, 71, 'https://www.youtube.com/embed/qnmWIAhKHec'),
(71, 72, 'https://www.youtube.com/embed/gfOU5jdnttM'),
(72, 73, 'https://www.youtube.com/embed/LKn6uMgoQms'),
(73, 74, 'https://www.youtube.com/embed/LErp6xMIdQQ'),
(74, 75, 'https://www.youtube.com/embed/HdBdhB28yIs'),
(75, 76, 'https://www.youtube.com/embed/lRIBgJi2Jrs');

-- --------------------------------------------------------

--
-- Table structure for table `visa_crm_master`
--

CREATE TABLE `visa_crm_master` (
  `entry_id` int(11) NOT NULL,
  `country_id` varchar(200) NOT NULL,
  `visa_type` varchar(200) NOT NULL,
  `fees` decimal(50,2) NOT NULL,
  `markup` decimal(50,2) NOT NULL,
  `time_taken` varchar(200) NOT NULL,
  `upload_url` varchar(200) NOT NULL,
  `upload_url2` varchar(200) NOT NULL,
  `list_of_documents` text NOT NULL,
  `status` int(11) NOT NULL,
  `upload_url3` varchar(200) NOT NULL,
  `upload_url4` varchar(200) NOT NULL,
  `upload_url5` varchar(200) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `visa_crm_master`
--

INSERT INTO `visa_crm_master` (`entry_id`, `country_id`, `visa_type`, `fees`, `markup`, `time_taken`, `upload_url`, `upload_url2`, `list_of_documents`, `status`, `upload_url3`, `upload_url4`, `upload_url5`) VALUES
(1, 'Afghanistan', 'Tourist Visa', 5000.00, 1000.00, '30 Days', '../../uploads//Visa_document_required//2025//Jul//01//1751348032/Ramayana-Travel-Group_1.pdf', '../../uploads//Visa_document_required//2025//Jul//01//1751348043/Ramayana-Travel-Group_thailand.pdf', '<span style=\"\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"color:\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\"\" rgb(119,=\"\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\"\" 119,=\"\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\"\" 119);=\"\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\"\" font-family:=\"\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\"\" \\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"open=\"\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\"\" sans\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\",=\"\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\"\" sans-serif;=\"\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\"\" font-size:=\"\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\"\" 16px;=\"\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\"\" background-color:=\"\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\"\" rgb(255,=\"\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\"\" 255,=\"\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\"\" 255);\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"=\"\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\\\\\\\\\"\\\\\\\\\\\\\\\"\"><font face=\"\\\\\\\\\\\\\\\"trebuchet\" ms,=\"\" sans-serif\\\\\\\\\\\\\\\"=\"\">1. Passport<br>2. Photographs<br>3.Â </font><font face=\"\\\\\\\\\\\\\\\"trebuchet\" ms,=\"\" sans-serif\\\\\\\\\\\\\\\"=\"\">Air tickets</font><br></span>', 1, '', '', ''),
(2, 'Albania', 'Tourist Visa', 1000.00, 0.00, '30 Days', '', '', '<div>1. One passport-sized photo no older than six months from the date of application.</div><div>2. Photocopy of a valid travel document, (valid for at least three months more than the period of validity of the requested visa).</div><div>3. Travel health insurance documents for the duration of the visa.</div><div>4. Passport.</div><div>5. Document of round-trip ticket booking.</div><div>6. Hotel booking or documents with information regarding the accommodation for the duration of their stay.</div><div>7. Proof that the foreign citizen has sufficient income (bank statements).</div><div>8. Proof of employment from their country of birth or country of residence. In case of this criteria not being met, the foreign citizen has to provide sufficient evidence that they will return to their country of birth or country of residence.</div> ', 1, '', '', ''),
(3, 'Algeria', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Passport</div><div>2. Photo</div><div>3. Air Ticket</div><div>4. Old Passport</div><div>5. Bank StatementÂ </div> ', 1, '', '', ''),
(4, 'American Samoa', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<font face=\\\"\\\\\"trebuchet\\\" ms,=\\\"\\\" sans-serif\\\\\\\"=\\\"\\\">1. Passport<br>2. Photographs<br>3.Â </font><font face=\\\"\\\\\"trebuchet\\\" ms,=\\\"\\\" sans-serif\\\\\\\"=\\\"\\\">Air tickets</font> ', 1, '', '', ''),
(5, 'Andorra', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<font ms,=\\\"\\\\&quot;\\\\&quot;\\\" sans-serif\\\\\\\\\\\\\\\"=\\\"\\\\&quot;\\\\&quot;\\\">1. Passport<br>2. Photographs<br>3.&nbsp;</font><font ms,=\\\"\\\\&quot;\\\\&quot;\\\" sans-serif\\\\\\\\\\\\\\\"=\\\"\\\\&quot;\\\\&quot;\\\">Air tickets</font> ', 1, '', '', ''),
(6, 'Angola', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Passport</div><div>2. Old Passport</div><div>3. Photo</div><div>4. Air Ticket</div><div>5. Bank Statement</div><div>6. ID proof of signatory authority person</div><div>7. Yellow Fever vaccination</div><div>8. Police Clearance Certificate PCC</div> ', 1, '', '', ''),
(7, 'Anguilla', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Filled out and signed Anguilla tourist visa application form.</div><div>2. Original, signed passport with at least 6 months of remaining validity.</div><div>3. Passport-type photographs: 2</div><div>4. Copy of round trip tickets or confirmed itinerary.</div><div>5. Property papers if possible.</div><div>6. Copies of bank statements from the past 3 months.</div><div>7. Most recent federal tax return, including the taxpayer copy (W-2 form).</div><div>8. A letter from your employer/school (on business letterhead, with contact details), stating that a leave of absence has been granted and that you will be returning to&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; your current job. If you are self-employed, include a copy of your business license and tax return. If you are retired please submit proof of your retirement fund.</div><div>9. Copy of the hotel reservations.</div><div>10. If visiting friends or family, you must provide a letter of invitation with the contact information of the host and visitor, purpose and duration of the visit, confirmation of accommodation including the address, signature, and date. You will also need to provide proof of the host\\\'s status in Anguilla ie. copy of their Anguilla passport\\\'s information page, or, if they are not a citizen of Anguilla, copies of their Anguilla residence permit and their national passport\\\'s information pages.</div> ', 1, '', '', ''),
(8, 'Antarctica', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Return Ticket&nbsp;<br>', 1, '', '', ''),
(9, 'Antigua And Barbuda', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. ID Information</div><div>2. Personal Details Scan</div><div>3. Letter from Company or School</div><div>4. Vaccinations</div><div>5. Proof of Lodging</div><div>6. Applicant Photo</div><div>7. Onward Ticket</div><div>8. Bank Record</div> ', 1, '', '', ''),
(10, 'Argentina', 'Tourist Visa', 0.00, 0.00, '90 Days', '', '', '<div>1. Passport</div><div>2. Old passport</div><div>3. Photo</div><div>4. Air Ticket</div><div>5. Itinerary</div><div>6. Bank Statement</div><div>7. Income tax returns</div><div>8. Credit card</div><div>9. Authority letterÂ </div><div>10. Credit Card Statement</div><div>11. Covering letter from applicant</div><div>12. Leave sanction letter</div><div>13. Company regeistration.</div><div>14. Hotel Voucher</div><div><br></div> ', 1, '', '', ''),
(11, 'Armenia', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Passport</div><div>2. Old passport</div><div>3. Photo</div><div>4. Air Ticket</div><div>5. Itinerary</div><div>6. Bank Statement</div><div>7. Authority letter</div><div><br></div> ', 1, '', '', ''),
(12, 'Aruba', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Passport</div><div>2. Old passport</div><div>3. Photo</div><div>4. Air Ticket</div><div>5. Itinerary</div><div><br></div>', 1, '', '', ''),
(13, 'Australia', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div><div><ol><li><b>Passport:</b> Valid for at least 6 months; biodata page to be scanned and uploaded.</li><li><b>Online Application Form: </b>Filled at immi.homeaffairs.gov.au.</li><li><b>Passport-size Photo:</b> Recent, white background (45mm x 35mm).</li><li><b>Travel Itinerary:</b> Intended travel dates and activities.</li><li><b>Proof of Funds:</b> Bank statements, salary slips, income tax returns (3–6 months).</li><li><b>Employment Proof:</b> Letter from employer or business registration for self-employed.</li><li><b>Accommodation Proof:</b> Hotel bookings or host invitation.</li><li><b>Travel History:</b> Copies of previous visas and stamps (if applicable).</li><li><b>Cover Letter:</b> Explaining travel purpose and ties to home country.</li><li><b>Visa Fee: </b>AUD 150 (Tourist stream).</li><li><b>Processing Time:</b> 20–25 working days (approx.).</li></ol></div><div><br></div><div><i \\\\\\\\\\\\trebuchet\\\\?\";\"=\"\" segoe=\"\" ui\",=\"\" roboto,=\"\" \"helvetica=\"\" neue\",=\"\" \"noto=\"\" sans\",=\"\" \"liberation=\"\" arial,=\"\" sans-serif,=\"\" \"apple=\"\" color=\"\" emoji\",=\"\" \"segoe=\"\" ui=\"\" symbol\",=\"\" emoji\";=\"\" font-size:=\"\" 16px;=\"\" background-color:=\"\" rgb(255,=\"\" 255,=\"\" 255);\"=\"\" style=\"box-sizing: border-box; color: rgb(33, 37, 41);\"><span style=\"box-sizing: border-box; font-weight: bolder;\">Additional Requirements for Indian Citizens</span></i></div><div><span \\\\\\\\\\\\trebuchet\\\\?\";\"=\"\" segoe=\"\" ui\",=\"\" roboto,=\"\" \"helvetica=\"\" neue\",=\"\" \"noto=\"\" sans\",=\"\" \"liberation=\"\" arial,=\"\" sans-serif,=\"\" \"apple=\"\" color=\"\" emoji\",=\"\" \"segoe=\"\" ui=\"\" symbol\",=\"\" emoji\";=\"\" font-size:=\"\" 16px;=\"\" background-color:=\"\" rgb(255,=\"\" 255,=\"\" 255);\"=\"\" style=\"box-sizing: border-box; color: rgb(33, 37, 41);\"><i style=\"box-sizing: border-box;\">If you\'re an Indian passport holder, additional documents may include:</i></span></div><div><ol><li>Indian applicants must submit biometrics at a Visa Application Centre (VAC).</li><li>Health check and police clearance may be required depending on duration or purpose.</li><li>Apply via Australian ImmiAccount.</li></ol></div></div><div>&nbsp;</div>', 1, '', '', ''),
(14, 'Austria', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Passport</div><div>2. Old passport</div><div>3. Photo</div><div>4. Air Ticket</div><div>5. Travel Insurence&nbsp;</div><div>6. Bank statement</div><div>7. Income tax return</div><div>8. Itinerary</div><div>9. Hotel voucher</div><div>10. Covering letter from applicant</div>', 1, '', '', ''),
(15, 'Azerbaijan', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div><ol><li><b>Passport: </b>Must be valid for at least 6 months from the arrival date.</li><li><b>Passport Scan: </b>Clear scan of the biographical page.</li><li><b>Online Application Form: </b>Fill via https://evisa.gov.az.</li><li><b>Email Address: </b>For receiving visa confirmation.</li><li><b>Travel Dates: </b>Provide entry and exit dates in application.</li><li><b>Visa Fee: </b>Approx. USD 20 (standard processing); USD 50 (urgent).</li><li><b>Processing Time: </b>3 business days (standard) or 3–5 hours (urgent).</li></ol></div><div><br></div><div><br></div><div><div><i><b>Special for Indians:</b></i></div><div><ol><li><i>Indian passport holders are eligible for ASAN e-Visa, valid for 30 days single entry.</i></li><li><i>No invitation letter required for tourist visa.</i></li><li><i>Travel insurance is recommended, but not mandatory.</i></li></ol></div></div>', 1, '', '', ''),
(16, 'Bahamas', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<div>2. Old passport</div><div>3. Photo</div><div>4. Air Ticket</div><div>5. Bank statement</div><div>6. Itinerary</div>', 1, '', '', ''),
(17, 'Bahrain', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Passport</div><div>2. Photo</div><div>3. Air ticket</div><div>4. Hotel voucher</div><div>5. Covering letter from applicant</div><div>6. Bank statement</div>', 1, '', '', ''),
(18, 'Bangladesh', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Passport</div><div>2. Photo</div><div>3. Air ticket</div><div>4. Authority letter</div><div>5. Id proof of signatory authority person</div><div>6. Covering letter from applicant</div><div>7. Bank statement</div><div>8. Hotel voucher</div><div><br></div>', 1, '', '', ''),
(19, 'Barbados', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Valid passport.</div><div>2. Valid return ticket out of the island.</div><div>3. Entry visa.</div><div>4. Your intended address in Barbados.</div><div>5. Arrival card.</div><div>6. Provide the financial means to support yourself for the duration of your stay.</div><div>7. Birth certificate and marriage certificate.</div><div>8. Cover letter addressed to â€˜Chief Immigration Officerâ€™ bearing a return address, phone number, fax number and email address outlining the purpose of the visit, the proposed date of entry and the duration of the visit.</div><div>9. Copy of appointment letter.</div><div>10. An employment letter or letter from school, college or university.</div>', 1, '', '', ''),
(20, 'Belarus', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Passport</div><div>2. Old passport</div><div>3. Photo</div><div>4. Air ticket</div><div>5. Travel insurance</div><div>6. Aids certificate</div><div>7. Visa application form</div><div>8. Covering letter from applicant</div><div>9. Bank statement</div><div>10. Income tax return</div><div>11. Hotel voucher</div><div>12. Itinerary</div><div><br></div>', 1, '', '', ''),
(21, 'Belgium', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Passport</div><div>2. Old passport</div><div>3. Photo</div><div>4. Air ticket</div><div>5. Travel insurance</div><div>6. Covering letter from applicant</div><div>7. Bank statement</div><div>8. Income tax return</div><div>9. Hotel voucher</div><div>10. Itinerary</div>', 1, '', '', ''),
(22, 'Belize', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Passport</div><div>2. Photo</div><div>3. Air ticket</div><div>4. Old passport</div><div>5. Hotel voucher</div><div>6. Income tax returns</div><div>7. Bank statement</div><div>8. Covering letter from applicant</div>', 1, '', '', ''),
(23, 'Benin', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Passport</div><div>2. Air ticket</div><div>3. Hotel voucher</div><div><br></div>', 1, '', '', ''),
(24, 'Bermuda', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Fully completed visa application form for Bermuda and essential declaration.&nbsp;</div><div>2. Passport size photographs.&nbsp;&nbsp;</div><div>3. Valid national passport and one copy.&nbsp;</div><div>4. Original of valid visa if you\\\'re citizen of another country and one copy.&nbsp;&nbsp;</div><div>5. Your latest bank statement and one copy.&nbsp;</div><div>6. Confirmation letter from your travel insurance of Bermuda showing the coverage and one copy.&nbsp;&nbsp;</div><div>7. Proof of group travel if you\\\'re travelling in group.&nbsp;&nbsp;</div><div>8. Proof of accommodation booking reservation in Bermuda.&nbsp;&nbsp;</div><div>9. Proof of airline ticket reservation for Bermuda and one copy.</div>', 1, '', '', ''),
(25, 'Bhutan', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Prepare an itinerary of your stay and take a print out of your hotel bookings</div><div>2. Take copies of Passport/ Voter ID card&nbsp;</div><div>3. Passport size photographs</div><div><br></div>', 1, '', '', ''),
(26, 'Bolivia', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Passport</div><div>2. Old passport</div><div>3. Photo</div><div>4. Air ticket</div><div>5. Income tax return</div><div>6. Bank statement</div><div><br></div>', 1, '', '', ''),
(27, 'Bosnia And Herzegovina', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Passport</div><div>2. Old passport</div><div>3. Photo</div><div>4. Air ticket</div><div>5. Income tax return</div><div>6. Bank statement</div><div>7. Hotel voucher</div><div>8. Travel insurance</div>', 1, '', '', ''),
(28, 'Botswana', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Passport</div><div>2. Photo</div><div>3. Air ticket</div><div>4. Old passport</div><div>5. Itinerary</div><div>6. Covering letter from applicant</div><div>7. Bank statement</div><div>8. Income tax return</div><div>9. Hotel voucher</div><div>10. Sworn statement&nbsp;</div>', 1, '', '', ''),
(29, 'Bouvet Island', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Passport</div><div>2. Photo</div><div>3. Air ticket</div><div>4. Old passport</div><div>5. Itinerary</div><div>6. Covering letter from applicant</div><div>7. Bank statement</div><div>8. Income tax return</div><div>9. Hotel voucher</div><div><br></div>', 1, '', '', ''),
(30, 'Brazil', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Passport</div><div>2. Old passport</div><div>3. Photo</div><div>4. Air ticket</div><div>5. Yellow ferver vaccination</div><div>6. Covering letter from applicant</div><div>7. Bank statement</div><div>8. Income tax returns</div><div>9. Hotel voucher</div><div>10. Birth certificate</div><div>11. Itinerary</div>', 1, '', '', ''),
(31, 'British Indian Ocean Territory', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Visa application form</div><div>2. Passport photo</div><div>3. Passport</div><div>4. Previous passport</div><div>5. Residency proof</div><div>6. Proof of funds</div><div>&nbsp; - Personal bank statement</div><div>&nbsp; - Pay slips from employer</div><div>&nbsp; - Proof of accomodation</div><div>&nbsp; - Audited accounts</div><div>&nbsp; - Tax records</div><div>&nbsp; - Credit card limit<br><br></div><div>7. Current Details</div><div>&nbsp; - Employed:</div><div>&nbsp; - A letter from your employer on company letterhead, with contact details, stating that a leave of absence has been granted, purpose and duration of the trip, and that you will be returning to your current job.</div><div>&nbsp; - Current bank statement of the latest 6 months&nbsp;</div><div>&nbsp; - Income Tax Return (ITR)</div><div>&nbsp; - Original pay slips</div><div>&nbsp;&nbsp;</div><div>&nbsp; - Self Employed:</div><div>&nbsp; - Include a copy of your business license</div><div>&nbsp; - Company bank statement of the latest 6 months</div><div>&nbsp; - Income Tax Return (ITR)</div><div><br></div><div>&nbsp; - Student:</div><div>&nbsp; - Submit an official letter from your school indicating that you are in good standing and that you are registered for the upcoming semester.</div><div>&nbsp; - No Object certificate from School or University.</div><div><br></div><div>&nbsp; - Retired:</div><div>&nbsp; - Submit proof of your retirement fund. Yes.<br><br></div><div>8. Travel itinerary&nbsp;</div><div>9. Hotel Bookings</div>', 1, '', '', ''),
(32, 'Brunei Darussalam', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Passport</div><div>2. Photo</div><div>3. Air ticket</div><div>4. Old passport</div><div>5. Covering letter from applicant</div><div>6. Bank statement</div><div>7. Hotel voucher</div><div><br></div>', 1, '', '', ''),
(33, 'Bulgaria', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Passport</div><div>2. Photo</div><div>3. Air ticket</div><div>4. Old passport</div><div>5. Copies of all pages of passports in color</div><div><br></div>', 1, '', '', ''),
(34, 'Burkina Faso', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Passport</div><div>2. Photo</div><div>3. Air ticket</div><div>4. Old passport</div><div>5. Bank statement</div><div>6. Hotel voucher</div><div><br></div>', 1, '', '', ''),
(35, 'Burundi', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Passport</div><div>2. Photo</div><div>3. Air ticket</div><div>4. Old passport</div><div>5. Bank statement</div><div>6. Hotel voucher</div><div><br></div>', 1, '', '', ''),
(36, 'Cambodia', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Passport</div><div>2. Photo</div><div>3. Air ticket</div><div>4. Old passport</div>', 1, '', '', ''),
(37, 'Cameroon', 'Tourist Visa', 0.00, 0.00, '21 Days', '', '', '<div>A passport with a validity of at least Six (6) months.</div><div>1 recent Passport Size Photograph, 7 cm X 5 cm or 5 cm X 4 cm (with the name of the applicant on the back).</div><div>An International Certificate of Vaccination against Yellow Fever . However, other vaccines and treatment for malaria are recommended.</div><div>A flight ticket or reservation with the passenger(s) name showing entry and&nbsp; return dates.</div><div>A letter of invitation or a certificate of accommodation by your host legalized by competent local Cameroonian administrative authority.&nbsp;</div><div>The letter of invitation should serve as a guarantee for the accommodation of the applicant and/or the care of the applicant during his stay.&nbsp;</div><div>However Cameroonians of origin who may be unable, for various reasons, to obtain a signed letter of invitation,&nbsp; should download and sign the declaration in honour form.</div><div>Proof of means of subsistence: a signed copy of a bank statement indicating a minimum sum of 3000 dollars. However, Cameroonians of origin who have completed the declaration in honour form are exempted from presenting this document.&nbsp;</div><div>Copy of marriage certificate or declaration of common-law union (for persons who are married or in legal cohabitation).</div><div>Parental authorization for children (ages 0 to 14 ) signed in front of a notary or a commissioner of oath / legalized by administrative authorities, if done in Cameroon.</div><div><br></div><div>Complementary information for visa application for children below 14 years:</div><div><br></div><div>Attach photocopy of the passports of the parents of the child/children requesting a visa</div><div>Attach a copy of the birth certificate of the child/children intending to travel</div><div>A separate visa application form must be filled and signed for each child.</div><div><br></div>', 1, '', '', ''),
(38, 'Canada', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Passport</div><div>2. Old passport</div><div>3. Photo</div><div>4. Air ticket</div><div>5. Travel insurance</div><div>6. Covering letter from applicant</div><div>7. Bank statement</div><div>8. Income tax returns</div><div>9. Itierary</div><div><br></div>', 1, '', '', ''),
(39, 'Cape Verde', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. One completed Cape Verde application</div><div>2. Two passport type photos</div><div>3. Physical passport with 6 months validity beyond trip completion and one blank visa page</div><div>4. Non-USA passport holders must provide a copy of green card or US Visa and I-94</div><div>5. One copy of flight itinerary</div>', 1, '', '', ''),
(40, 'Cayman Islands', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Proof of travel arrnagement&nbsp;&nbsp;', 1, '', '', ''),
(41, 'Central African Republic', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Photo<br>3. Air ticket<br>', 1, '', '', ''),
(42, 'Chad', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Passport</div><div>2. Old passport</div><div>3. Photo</div><div>4. Air ticket</div><div>5. Yellow fever vaccination</div>', 1, '', '', ''),
(43, 'Chile', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Passport</div><div>2. Old Passport</div><div>3. Photo</div><div>4. Air ticket</div><div>5. Yellow fever vaccination</div><div>6. Police clearance certificate PCC</div><div>7. Hotel voucher</div><div>8. Itinerary</div><div><br></div>', 1, '', '', ''),
(44, 'China', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Passport</div><div>2. Photo</div><div>3. Old passport</div><div>4. Covering letter from applicant</div><div>5. Bank statement</div><div>6. Hotel voucher</div><div>7. Air ticket</div><div>8. Balance certificate</div><div>9. Itinerary</div>', 1, '', '', ''),
(45, 'Christmas Island', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Original, signed passport with at least 6 months of remaining validity.</div><div>2. Passport-type photographs: 2</div><div>3. Photocopies of the passport and ID card. The applicant must provide photocopies of the original passport and ID card, including a copy of all visas (valid and expired).</div><div>4. Proof of status. Copy of registration certificate/copy of visa and copy of work permit(if available).</div><div>5. Itinerary. Copy of round trip tickets or itinerary.</div><div>6. Medical check report. For staying more than 3 months in Australia or aged over 75 applicants, please enclose a chest X-ray check report and medical check receipt of the applicant from one of the designated hospitals. Other applicants who must submit the documents above please check here for the list of the hospital in different regions.</div><div>7. Bank Statement. Copy of a recent bank statement showing proof of sufficient funds.</div><div>8. Employment Letter. A letter from your employer/school (on business letterhead, with contact details), stating that a leave of absence has been granted and that you will be returning to your current job. If you are self-employed, include a copy of your business license and tax return. If you are retired please submit proof of your retirement fund.</div><div>9. Hotel Reservations.Copy of the Hotel Reservations.</div>', 1, '', '', ''),
(46, 'Cocos (keeling) Islands', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. U.S. passport must be valid for 6 months beyond the intended stay.</div><div>2. Complete the online Visa Application Form.</div><div>3. Please send a clear photocopy of your passport information page, including any amendments or name changes.</div>', 1, '', '', ''),
(47, 'Colombia', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Passport</div><div>2. Photo</div><div>3. Air ticket</div><div>4. Old passport</div><div>5. Bank statement</div><div>6. Income tax returns</div>', 1, '', '', ''),
(48, 'Comoros', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old Passport<br>3. Air ticket<div>4. Photos</div>', 1, '', '', ''),
(49, 'Congo', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Passport</div><div>2. Old passport</div><div>3. Photo</div><div>4. Air ticket</div><div>5. Itinerary</div>', 1, '', '', ''),
(51, 'Cook Islands', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Hold a passport valid at least six months on entry with one blank visa page</div><div>2. Hold proof of sufficient funds</div><div>3. Hold proof of onward/return flights</div><div>4. Hold all documents required for the next destination</div><div>5. Check the latest immunisation requirements at: http://www.safetravel.ch/</div>', 1, '', '', ''),
(52, 'Costa Rica', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1.&nbsp; Passport<br>2.&nbsp; Photo<br>3.&nbsp; Air Ticket<br>4.&nbsp; Old passport<br>5.&nbsp; Valid visa copies<br><div>&nbsp;</div>', 1, '', '', ''),
(53, 'Cote D\'ivoire', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Passport requirement</div><div>2. Cote dIvoire Visa Application Form</div><div>3. Online Payment</div><div>4. Photo Requirements</div><div>5. Letter Of Invitation</div><div>6. Proof of Travel Arrangements</div><div>7. Hotel Confirmation</div><div>8. Medical Requirements</div>', 1, '', '', ''),
(54, 'Croatia', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', 'NA', 1, '', '', ''),
(55, 'Cuba', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1.&nbsp; Passport<div>2.&nbsp; Photo<br>3.&nbsp; Air ticket<br>4.&nbsp; Old passport<br>5.&nbsp; Bank Statement</div><div>6.&nbsp; Affidavit</div>', 1, '', '', ''),
(56, 'Cyprus', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Air ticket<br>2. Travel insurance<br>3. Covering letter form applicant<br>4. Bank Statement<br>5. Income tax returns<br>6. Hotel voucher<br>7. Itinerary<br>8. Passport<br>9. Old passport<br>10. Photo', 1, '', '', ''),
(57, 'Czech Republic', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<br>4. Air ticket<br>5. Travel Insurance&nbsp;<br>6. Bank statement<br>7. Income tax return<br>8. Itinerary<br>9. Hotel Voucher<br>10. Cover letter from applicant<br>11. NOC letter from parents to child<br>12. NOC letter from parents/husband<div><br></div>', 1, '', '', ''),
(58, 'Denmark', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<br>4. Air ticket<br>5. Travel insurance<br>6. Covering letter from applicant<br>7. Bank statement<br>8. Income tax returns<br>9. Itinerary<br>10. Hotel voucher<br>11. NOC letter from parents/husband&nbsp;', 1, '', '', ''),
(59, 'Djibouti', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Photo<br>3. Air ticket<br>4. Old passport<br>', 1, '', '', ''),
(60, 'Dominica', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Photo<br>3. Balance certificate<br>4. Covering letter from applicant<br>&nbsp;', 1, '', '', ''),
(61, 'Dominican Republic', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport&nbsp;<br>3. Photo<br>4. Air ticket&nbsp;&nbsp;<br>5. Itinerary<br>6. Police clearance certificate pcc<br>7. Covering letter from applicant<br>8. Bank statement<div><br></div>', 1, '', '', ''),
(62, 'East Timor', 'Tourist Visa', 0.00, 0.00, '10 Days', '', '', '<div>1. Valid Passport</div><div>2. Passport Photos</div><div>3. Proof of Travel Arrangements</div><div>4. Introduction Letter</div><div>5. Properly Completed East Timor Visa Application Form0</div><div>6. Money Order</div>', 1, '', '', ''),
(63, 'Ecuador', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<div>2. Air ticket<br>3. Tarvel insurance</div>', 1, '', '', ''),
(64, 'Egypt', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Photo<div>3. Air ticket<br>4. Old passport</div><div>5. Covering letter from applicant</div><div>6. Bank statement</div><div>7. Income Tax return<br>8. Hotel voucher<br>9. Itinerary</div>', 1, '', '', ''),
(65, 'El Salvador', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Travel insurance<br>', 1, '', '', ''),
(66, 'Equatorial Guinea', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. One completed Equatorial Guinea visa application</div><div>2. One passport type photo</div><div>3. One copy of proof of vaccination for yellow fever</div><div>4. Physical passport with 6 months validity beyond trip completion and one blank visa page</div><div>5. Non-USA passport holders must provide a copy of green card or US Visa and I-94</div><div>6. One copy of flight itinerary</div>', 1, '', '', ''),
(67, 'Eritrea', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Old passport<br>2. Passport<br>3. Photo<div><br></div>', 1, '', '', ''),
(68, 'Estonia', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1.&nbsp; Passport<br>2.&nbsp; Old Passport<br>3.&nbsp; Photo<br>4.&nbsp; Air ticket<div>5.&nbsp; Travel insurance<br>6.&nbsp; Bank statement<br>7.&nbsp; Income tax return</div><div>8.&nbsp; Marriage certificate<br>9.&nbsp; Relationship proof<br>10. Itinerary<br>11. Hotel voucher<br>12. Cover letter from applicant</div>', 1, '', '', ''),
(69, 'Ethiopia', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Photo<br>3. Air ticket<br>4. Yellow fever vaccination&nbsp;<br>5. Old passport<br>6. Polio vaccination<div>7. Covering letter from applicant<br>8. Bank statement</div><div>9. Hotel voucher<br>&nbsp;</div>', 1, '', '', ''),
(70, 'Falkland Islands (malvinas)', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. A passport valid for the proposed duration of your stay. No additional period of validity beyond this is required.</div><div>2. A return air ticket</div><div>3. Evidence of accommodation with family/friends/hotel/business&nbsp;&nbsp;</div><div>4. Sufficient funds to cover your stay in the Islands</div>', 1, '', '', ''),
(71, 'Faroe Islands', 'Tourist Visa', 0.00, 0.00, '21 Days', '', '', '1. Passport<br>2. Old Passport<br>3. Air ticket<br>', 1, '', '', ''),
(72, 'Fiji', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Air ticket<br>3. Hotel voucher<br>4. Bank statement<br>', 1, '', '', ''),
(73, 'Finland', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<br>4. Air ticket<br>5. Travel insurance&nbsp;<br>6. Bank statement<br>7. Income tax return<br>8. Itinerary<br>9. Hotel Voucher<br>10. Covering letter from applicant<br>11. NOC letter from parents/husband', 1, '', '', ''),
(74, 'France', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<br>4. Air ticket<br>5. Travel insurance<br>6. Bank statement<br>7. Income tax return<br>8. Itinerary<br>9. Hotel voucher<br>10. Covering letter from applicant', 1, '', '', ''),
(75, 'French Guiana', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Hold a passport valid at least six months on entry with one blank visa page</div><div>2. Hold proof of sufficient funds in the form of a bank statement or cash</div><div>3. Hold proof of onward/return airline tickets</div><div>4. Hold documents showing proof of purpose of trip</div><div>5. Hold all documents required for the next destination</div><div>6. Hold a visa for the next destination, if required</div><div>7. Confirm with their airline that boarding will be permitted without a visa as these conditions are subject to change</div>', 1, '', '', ''),
(76, 'French Polynesia', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Hold a passport valid for at least six months beyond your date of country exit and with one blank visa page</div><div>2. Hold proof of onward and return flights</div><div>3. Hold all documents required for the next destination</div><div>4. Hold documents showing proof of travel purpose (e.g. business cover or support letter, conference registrations, etc.)</div><div>5. Hold proof of sufficient funds relative to your intended length of stay</div><div>6. It is recommended that you confirm with your airline that boarding will be permitted without a visa</div>', 1, '', '', '');
INSERT INTO `visa_crm_master` (`entry_id`, `country_id`, `visa_type`, `fees`, `markup`, `time_taken`, `upload_url`, `upload_url2`, `list_of_documents`, `status`, `upload_url3`, `upload_url4`, `upload_url5`) VALUES
(77, 'French Southern Territories', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Invitation letter from your family or friends in France with the address and phone number&nbsp; â€“ if applicable</div><div>2. Bank statement of the last 6 months</div><div>3. Passport copies</div>', 1, '', '', ''),
(78, 'Gabon', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Photo<br>3. Air ticket<br>4. Bank statement<br>5. Police clearance certificate PCC', 1, '', '', ''),
(79, 'Gambia', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<br>4. Air ticket<br>5. Credit card<br>6. Authority letter<div>7. Visa application form<br>8. Bank statement&nbsp;</div>', 1, '', '', ''),
(80, 'Georgia', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<br>4. Air ticket<br>5. Credit card<br>6. Authority letter<br>7. Visa application form<br>8. Bank statement&nbsp;', 1, '', '', ''),
(81, 'Germany', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<br>4. Air ticket<br>5. Travel insurance<br>6. Bank statement<div>7. Income tax returns</div><div>8. Itinerary<br>9. Covering letter from applicant</div>', 1, '', '', ''),
(82, 'Ghana', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Photo<br>3. Air ticket<br>4. Yellow fever vaccination<br>5. Old passport<br>6. Bank statement<br>7. Cover letter from applicant<br>8. Income tax returns<br>9. Hotel voucher&nbsp;', 1, '', '', ''),
(83, 'Gibraltar', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Hold a passport valid at least six months on entry with one blank visa page</div><div>2. Hold proof of sufficient funds</div><div>3. Hold proof of onward/return flights</div><div>4. Hold all documents required for the next destination</div><div>5. Check the latest immunisation requirements at: http://www.safetravel.ch/</div>', 1, '', '', ''),
(84, 'Greece', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<br>4. Air ticket<br>5. Travel insurance<br>6. Bank statement<br>7. Income tax returns<br>8. Itinerary<br>9. Hotel voucher<br>10. Covering letter from applicant<div>11. NOC letter from parents/husband</div>', 1, '', '', ''),
(85, 'Greenland', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<br>4. Itinerary&nbsp;<br>5. Travel Insurance', 1, '', '', ''),
(86, 'Grenada', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Travel arrangement', 1, '', '', ''),
(87, 'Guadeloupe', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Hold a passport valid at least six months on entry with one blank visa page</div><div>2. Hold proof of sufficient funds</div><div>3. Hold proof of onward/return airline tickets</div><div>4. Hold documents showing proof of purpose of trip&nbsp;</div><div>5. Hold all documents required for the next destination</div><div>6. Confirm with their airline that boarding will be permitted without a visa as these conditions are subject to change</div>', 1, '', '', ''),
(88, 'Guam', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Be travelling aboard a signatory carrier - included in the application pack</div><div>2. Hold a round-trip, non-refundable and non-transferable ticket</div><div>3. Complete and signed the Form I-736 Guam Visa Waiver information provided by the airline</div><div>4. Not travelling owards to another destination in the United States</div><div>5. Not apply for an extension of stay, adjustment of status or change of non-immigrant status</div><div>6. Hold a passport valid at least six months on entry with two blank visa pages</div><div>7. Hold proof of sufficient funds</div>', 1, '', '', ''),
(89, 'Guatemala', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Bank statement<br>2. Air ticket<br>3. Passport', 1, '', '', ''),
(90, 'Guinea', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<br>4. Air ticket<br>5. Bank statement<div><br></div>', 1, '', '', ''),
(91, 'Guinea-bissau', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<br>4. Air ticket', 1, '', '', ''),
(92, 'Guyana', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<br>4. Air ticket<br>5. Medical reports<br>6. Police clearance certificate PCC<br><div><br></div>', 1, '', '', ''),
(93, 'Haiti', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Govt id card', 1, '', '', ''),
(94, 'Heard Island And Mcdonald Islands', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Visa Application Form: Complete application form online for Heard Island and McDonald Islands</div><div>2. Passport Photo: Photo must be no older than 6 months</div><div>3. Passport Copy: A clear scan of the information pages of your signed, machine readable passport.&nbsp;</div><div>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; Provide the pages of your current passport showing your photo, personal details and passport issue and expiry dates.&nbsp;</div><div>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; Must be valid for six months beyond the expiry date of the visa.</div><div>4. National Identity: Provide a certified copy of your national identity card/s (other than your passport).&nbsp;</div><div>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; You must provide a copy of both sides of each card.</div><div>5. Invitation Letter: A letter from your relative or friend or company inviting you to visit and their relationship to you.&nbsp;</div><div>&nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; &nbsp; The letter could state: the purpose of your visit and length of stay, if you will be staying with them, If this person will be paying for your stay, provide proof of their funds.</div><div>6. Previous Visa: Previous visas if available</div><div>7. Proof of Funds: Proof you have enough money for your stay and to leave, such as</div><div>â€¢ personal bank statements</div><div>â€¢ Pay slips from employer</div><div>â€¢ Proof of accomodation</div><div>â€¢ Audited accounts,</div><div>â€¢ Tax records</div><div>â€¢ Credit card limit.</div><div>8. Proof of Return: Proof that you have reasons to return home such as:</div><div>â€¢ A letter from your employer stating you plan to return to your job</div><div>â€¢ Proof that you study at a school, college or university in your home country</div><div>â€¢ Proof that you have immediate family members in your home country(photos, marriage certificates etc)</div><div>â€¢ Proof that you can return home</div><div>â€¢ Proof that you own a house or other major assets in your home country</div><div>9. Travel itinerary: Travel itinerary (travel reservation to and from the country/area in your name, not a ticket)</div>', 1, '', '', ''),
(95, 'Holy See (vatican City State)', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Hold a passport valid for at least six months beyond your date of country exit and with one blank visa page</div><div>2. Hold proof of onward and return flights</div><div>3. Hold all documents required for the next destination</div><div>4. Hold documents showing proof of travel purpose (e.g. business cover or support letter, conference registrations, etc.)</div><div>5. Hold proof of sufficient funds relative to your intended length of stay</div><div>6. It is recommended that you confirm with your airline that boarding will be permitted without a visa</div>', 1, '', '', ''),
(96, 'Honduras', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Original Passport with at least 6 months validity and minimum 3 blank pages + all old passports if any</div><div>2. 2 Scanned recent colour photograph. (Photo Specification);</div><div>3. Visa Application forms: completed and signed</div><div>4. Personal Covering letter: explaining purpose of travel to the country</div><div>5. Original Bank Statement: stamped &amp; updated for last 3 months with bank seal</div><div>6. Air tickets: proof of return flight tickets from and back to your home country</div><div>7. Hotel reservation: proof of accommodation for your entire stay</div><div>8. Travel Itinerary: day-wise plan outlining all elements of the trip</div>', 1, '', '', ''),
(97, 'Hong Kong', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Hotel Voucher<br>2. Air ticket<br>3. Passport', 1, '', '', ''),
(98, 'Hungary', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old Passport<br>3. Photo<br>4. Air ticket<br>5. Travel insurance<br>6. Bank statement<br>7. Income tax returns<br>8. Itinerary<br>9. Hotel voucher<br>10. Covering letter from applicants', 1, '', '', ''),
(99, 'Iceland', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<div>4. Air ticket<br>5. Travel insurance<br>6. Bank statement<br>7. Income tax returns</div><div>8. Educational document<br>9. Reason letter<br>10. Itinerary<br>11. Hotel voucher<br>12. Copies of all pages of passport in color<br>13. Covering letter from applicant<br>14. NOC letter from parents/husband<br>&nbsp;</div>', 1, '', '', ''),
(100, 'India', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old Passport<br>3. Photos', 1, '', '', ''),
(101, 'Indonesia', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div><ol><li><b>Passport</b> : Valid for at least 6 months.</li><li><b>Visa Application Form&nbsp;</b>: Completed and signed.</li><li><b>Passport-size Photographs</b> : Recent, white background.</li><li><b>Flight Itinerary</b> : Confirmed onward and return tickets.</li><li><b>Hotel Booking</b> : Proof of accommodation for entire stay.</li><li><b>Financial Proof</b> : Bank statement showing sufficient funds (usually last 3 months).</li><li><b>Visa Fee</b> : Paid at embassy or consulate.</li></ol></div><div><i \\\\\\\\\\\\trebuchet\\\\?\";\"=\"\" segoe=\"\" ui\",=\"\" roboto,=\"\" \"helvetica=\"\" neue\",=\"\" \"noto=\"\" sans\",=\"\" \"liberation=\"\" arial,=\"\" sans-serif,=\"\" \"apple=\"\" color=\"\" emoji\",=\"\" \"segoe=\"\" ui=\"\" symbol\",=\"\" emoji\";=\"\" font-size:=\"\" 16px;=\"\" background-color:=\"\" rgb(255,=\"\" 255,=\"\" 255);\"=\"\" style=\"box-sizing: border-box; color: rgb(33, 37, 41);\"><span style=\"box-sizing: border-box; font-weight: bolder;\"><br></span></i></div><div><i \\\\\\\\\\\\trebuchet\\\\?\";\"=\"\" segoe=\"\" ui\",=\"\" roboto,=\"\" \"helvetica=\"\" neue\",=\"\" \"noto=\"\" sans\",=\"\" \"liberation=\"\" arial,=\"\" sans-serif,=\"\" \"apple=\"\" color=\"\" emoji\",=\"\" \"segoe=\"\" ui=\"\" symbol\",=\"\" emoji\";=\"\" font-size:=\"\" 16px;=\"\" background-color:=\"\" rgb(255,=\"\" 255,=\"\" 255);\"=\"\" style=\"box-sizing: border-box; color: rgb(33, 37, 41);\"><span style=\"box-sizing: border-box; font-weight: bolder;\">Additional Requirements for Indian Citizens</span></i></div><div><span \\\\\\\\\\\\trebuchet\\\\?\";\"=\"\" segoe=\"\" ui\",=\"\" roboto,=\"\" \"helvetica=\"\" neue\",=\"\" \"noto=\"\" sans\",=\"\" \"liberation=\"\" arial,=\"\" sans-serif,=\"\" \"apple=\"\" color=\"\" emoji\",=\"\" \"segoe=\"\" ui=\"\" symbol\",=\"\" emoji\";=\"\" font-size:=\"\" 16px;=\"\" background-color:=\"\" rgb(255,=\"\" 255,=\"\" 255);\"=\"\" style=\"box-sizing: border-box; color: rgb(33, 37, 41);\"><i style=\"box-sizing: border-box;\">If you\'re an Indian passport holder, additional documents may include:</i></span></div><div><ol><li>Indian applicants must apply at Indonesian Embassy/Consulate or through authorized visa agents before travel.</li><li>Additional documents like letter of employment or business invitation letter may be requested.</li></ol></div>', 1, '', '', ''),
(102, 'Iran, Islamic Republic Of', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Photo<br>3. Air ticket<br>4. Old passport<br>5. Medical reports<br>6. Bank statement', 1, '', '', ''),
(103, 'Iraq', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Photo<br>3. Air ticket<br>4. Old passport<br>', 1, '', '', ''),
(104, 'Ireland', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1.&nbsp; Passport<br>2.&nbsp; Old passport<br>3.&nbsp; Photo<br>4.&nbsp; Air ticket<br>5.&nbsp; Travel insurance<br>6.&nbsp; Covering&nbsp; letter from applicant<div>7.&nbsp; Bank statement<br>8.&nbsp; Income tax returns&nbsp;<br>9.&nbsp; Hotel voucher<br>10. Balance certificate<br>11. NOC letter from parents/husband<br>12. Itinerary&nbsp;</div>', 1, '', '', ''),
(105, 'Israel', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<br>4. Air ticket<br>5. Travel insurance<br>6. Covering letter from applicant<br>7. Bank statement<br>8. Income tax returns&nbsp;<br>9. Aadhar card<br>10. Itinerary<br>11. Hotel voucher&nbsp;', 1, '', '', ''),
(106, 'Italy', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<br>4. Air ticket<br>5. Travel insurance<br>6. Internal air ticket<br>7. Bank statement<br>8. Income tax returns<br>9. Itinerary<br>10. Hotel voucher<div>11. Covering letter from applicant<br>12. Credit card</div>', 1, '', '', ''),
(107, 'Jamaica', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<br>4. Air ticket<br>5. Bank statement<div>6. Income tax returns<br>7. Hotel voucher</div>', 1, '', '', ''),
(108, 'Japan', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Photo<br>3. Air ticket<br>4. Old passport<br>5. Covering letter from applicants<br>6. Bank statement<br>7. Income tax returns<br>8. Hotel voucher<br>9. Itinerary&nbsp;<br>', 1, '', '', ''),
(109, 'Jordan', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Air ticket<br>3. Photo<br>4. Old passport<br>5. Covering letter from applicant<br>6. Hotel voucher<div>7. Bank statement<br><br></div>', 1, '', '', ''),
(110, 'Kazakstan', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<br>4. Air ticket<br>5. Covering letter from applicant<br>6. Bank statement<br>7. Income tax returns<br>8. Hotel voucher<br>9. Itinear&nbsp;<br>', 1, '', '', ''),
(111, 'Kenya', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Photo<br>3. Air ticket<div><br></div>', 1, '', '', ''),
(112, 'Kiribati', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Hold a passport valid at least six months beyond the period of intended stay, with two blank visa pages</div><div>2. Hold proof of sufficient funds</div><div>3. Hold proof of onward/return airline tickets</div><div>4. Hold proof of purpose of trip</div><div>5. Hold all documents required for the next destination</div><div>6. Hold a visa for the next country, where applicable</div><div>7. Confirm with their airline that boarding will be permitted without a visa as these conditions are subject to change</div>', 1, '', '', ''),
(113, 'Korea', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Passport</div><div>2. Validity - Six months</div><div>3. A photocopy of duly filled visa application form</div><div>4. Two color photographs</div><div>5. Covering letter from the applicant stating the purpose and duration of the visit</div><div>6. Original confirmed return/onward air ticket</div><div>7. Proof of hotel reservation</div><div>8. Original and photocopy of Income Tax Returns and photocopy of pan card</div><div>9. Original and photocopy of Investment documents</div><div>10. All specified documents</div><div>11. Old passports and visa</div><div>12. Copy of leave letters from employer, school or college</div><div>13. Proof of accommodation during entire stay in al Schengen countries</div><div>14. Salary slip for last 6 months</div><div>15. Income tax returns for last 3 years</div><div>16. Travel insurance</div><div>17. Retirement proof/company registration proof/school college ID and copy</div>', 1, '', '', ''),
(114, 'Kosovo', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. A completed and signed application form. Persons included in the applicantâ€™s travel document shall submit a separate application form. Minors shall submit an application form signed by a person exercising permanent or temporary parental authority or legal guardianship.</div><div>2. A recent (not older than 1 month) photograph in accordance with the international standards as set out in the International Civil Aviation Organization (ICAO) document 9303 Part 1, 6th edition.</div><div>3. A copy of your travel document. Its validity shall extend at least three months after the intended date of departure from the territory of the Republic of Kosovo. It shall contain at least two blank pages.</div><div>4. documents indicating the purpose of the journey.</div><div>5. documents in relation to accommodation, or proof of sufficient means to cover his/her accommodation;</div><div>6. documents indicating that the applicant possesses sufficient means of subsistence both for the duration of the intended stay and for the return to his country of origin or residence, or for the transit to a third country into which he is certain to be admitted, or that he is in a position to acquire such means lawfully;</div><div>7. Information enabling an assessment of the applicantâ€™s intention to leave the territory of the Republic of Kosovo before the expiry of the visa applied for.</div><div>8. Travel medical insurance valid throughout the territory of the Republic of Kosovo which covers the entire period of the personâ€™s intended stay or transit.</div><div>9. The visa fee payment of 40 EUR that applicants need to pay unless they are holders of diplomatic and official passports; children nder six (6) years old; or school children, students and teachers accompanying and visiting for studying or training purposes.</div>', 1, '', '', ''),
(115, 'Kuwait', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Photo<br>3. Air ticket<br>4. Pan card', 1, '', '', ''),
(116, 'Kyrgyzstan', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Photo<br>3. Air ticket<br>4. Old passport<br>5. Bank statement<br>6. Covering letter from applicant<br>7. Hotel vocuher&nbsp;', 1, '', '', ''),
(117, 'Lao Peoples Democratic Republic', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Photo<br>3. Air ticket', 1, '', '', ''),
(118, 'Latvia', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<div>2. Old passport<br>3. Photo<br>4. Air ticket<br>5. Travel insurance&nbsp;<br>6. Bank statement</div><div>7. Income tax returns<br>8. Itinerary<br>9. Hotel voucher<br>10. Covering&nbsp; letter from applicant&nbsp;&nbsp;</div>', 1, '', '', ''),
(119, 'Lebanon', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Photo<br>3. Air ticket<br>4. Old passport<br>5. Authority letter<div>6. Covering letter from applicant<br>7. Income tax returns&nbsp;<br>8. Hotel voucher&nbsp;<br>9. Bank statement&nbsp;</div>', 1, '', '', ''),
(120, 'Lesotho', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Passport</div><div>2. Confirmed paid Return Itinerary or Ticket</div><div>3. Invitation Letter</div><div>4. Introduction Letter</div><div>5. Bank Statement</div><div>6. Immunization Card</div><div>7. Travel Insurance</div><div>8. Other Document</div>', 1, '', '', ''),
(121, 'Liberia', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Travel insurance', 1, '', '', ''),
(122, 'Libyan Arab Jamahiriya', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Two completed Libya visa applications</div><div>2. Two passport type photos</div><div>3. One copy of proof of vaccination for yellow fever</div><div>4. Physical passport with 6 months validity beyond trip completion and one blank visa page</div><div>5. Non-USA passport holders must provide a copy of green card or US Visa and I-94</div><div>6. Authorization from your host that was provided by the Libya Ministry of Foreign Affairs</div><div>7. One copy of flight itinerary</div>', 1, '', '', ''),
(123, 'Liechtenstein', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old Passport<br>3. Photo<br>4. Air ticket<br>5. Travel insurance<br>6. Internal air ticket<br>7. Bank statement<br>8. Income tax returns<br>9. Itineary&nbsp;<br>&nbsp;', 1, '', '', ''),
(124, 'Lithuania', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<br>4. Air ticket<br>5. Travel insurance<br>6. Bank statement<br>7. Income tax returns<br>8. Itinerary<br>9. Covering letter from applicant<br>10. Hotel voucher<br>11. NOC letter from parents/husband&nbsp;<br>', 1, '', '', ''),
(125, 'Luxembourg', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<br>4. Air ticket<br>5. Travel insurance&nbsp;<br>6. Bank statement<br>7. Income tax returns&nbsp;<br>8. Itinearny<br>', 1, '', '', ''),
(126, 'Macau', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. A completed Macau Visa Application Form;&nbsp;</div><div>2. Photocopies of the bio data page and used inside pages of a valid passport/travel document.</div><div>3. Document of financial status (e.g. bank statement, deposit in savings account, tax payment receipt, employment certificate, etc.)</div><div>4. Document of transportation to Macao and accommodation arrangement (e.g. round-trip air ticket and hotel room reservation receipts, etc.)</div><div>5. Pages carrying important information in a travel document previously used to come to Macao (if any);</div><div>6. Valid entry visa or residence visa/permit of other countries or regions (if any);</div><div>7. Recent 1.5-inch full face white background color photo.</div><div>8. Proof of purpose of visit, such as:</div><div>Leisure â€“ Tour receipt, itinerary, etc.;</div><div>Family visit â€“ Photocopy of residence/stay document of family in Macao;</div><div>Study â€“ Admission document of a higher institute in Macao;</div><div>Employment â€“ Employment approval document of Macao authorities;</div><div>Residence on dependant basis â€“ Macao identity card of family, document of kinship, etc.;</div><div>Stay as relative of non-resident worker â€“ Approval document of Macao authorities;</div>', 1, '', '', ''),
(127, 'Macedonia', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<br>4. Bank statement<br>5. Travel insurance', 1, '', '', ''),
(128, 'Madagascar', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<br>4. Bank statement<br>5. Air ticket<br>6. Aadhar card<br>7. Pan card<br>8. Covering letter from applicant<br>9. Hotel voucher&nbsp;', 1, '', '', ''),
(129, 'Malawi', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Photo<br>3. Air ticket<br>4. Old passport<br>5. Bank statement<br>6. Itinerary<br>7. Covering letter from applicant<br>8. Hotel voucher&nbsp;&nbsp;', 1, '', '', ''),
(130, 'Malaysia', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div><ol><li><b>Valid Passport</b>: Your passport must be valid for at least 6 months from the date of entry.</li><li><b>Return or Onward Ticket</b>: A confirmed return or onward flight ticket within 30 days of arrival.</li><li><b>Proof of Accommodation</b>: Confirmed hotel booking or an invitation letter from a host in Malaysia.&nbsp;</li><li><b>Sufficient Funds</b>: Evidence of adequate financial means to cover your stay, such as at least USD 50 per day.</li><li><b>Malaysia Digital Arrival Card (MDAC)</b>: Complete the MDAC online at least 3 days before arrival.</li><li><b>Valid Passport</b>: With at least 6 months\' validity.</li><li><b>Recent Passport-Sized Photograph</b>: As per specifications.</li><li><b>Confirmed Flight Itinerary</b>: Including return or onward journey.</li><li><b>Proof of Accommodation</b>: Hotel bookings or invitation letter.</li><li><b>Financial Proof</b>: Bank statements or other evidence of sufficient funds.</li><li><b>Visa Application Form</b>: Duly completed and signed.</li></ol></div><div><br></div><div><div><i><b>In Additional Requirements for Indian Citizens</b></i></div><div><i style=\"box-sizing: border-box; color: rgb(33, 37, 41); font-family: system-ui, -apple-system, \" segoe=\"\" ui\",=\"\" roboto,=\"\" \"helvetica=\"\" neue\",=\"\" \"noto=\"\" sans\",=\"\" \"liberation=\"\" arial,=\"\" sans-serif,=\"\" \"apple=\"\" color=\"\" emoji\",=\"\" \"segoe=\"\" ui=\"\" symbol\",=\"\" emoji\";=\"\" font-size:=\"\" 16px;=\"\" background-color:=\"\" rgb(255,=\"\" 255,=\"\" 255);\"=\"\">If you\'re an Indian passport holder, additional documents may include:</i><br style=\"box-sizing: border-box; color: rgb(33, 37, 41); font-family: system-ui, -apple-system, \" segoe=\"\" ui\",=\"\" roboto,=\"\" \"helvetica=\"\" neue\",=\"\" \"noto=\"\" sans\",=\"\" \"liberation=\"\" arial,=\"\" sans-serif,=\"\" \"apple=\"\" color=\"\" emoji\",=\"\" \"segoe=\"\" ui=\"\" symbol\",=\"\" emoji\";=\"\" font-size:=\"\" 16px;=\"\" background-color:=\"\" rgb(255,=\"\" 255,=\"\" 255);\"=\"\"></div><div><br></div><div><ol><li><b>Valid passport</b></li><li><b>Return flight ticket (must be direct or via Singapore/Thailand)</b></li><li><b>Proof of accommodation</b></li><li><b>eNTRI registration printout</b></li><li><b>Proof of financial means</b></li></ol></div></div><div><br><br></div>', 1, '', '', ''),
(131, 'Maldives', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div><ol><li><b>Passport&nbsp;</b>: Must be valid for at least 1 month from the date of entry.</li><li><b>Confirmed Return/Onward Ticket</b> : Proof of travel out of Maldives within visa duration.</li><li><b>Hotel Reservation or Stay Address</b> : Proof of confirmed booking or sponsor’s address in Maldives.</li><li><b>Sufficient Funds</b> : At least USD 100 + USD 50 per day, or a credit card, or proof of sponsorship.</li><li><b>Health Declaration Form</b> : Submitted online via https://imuga.immigration.gov.mv within 96 hours before travel.</li><li><b>Visa Fee</b> : Free for first 30 days; extendable up to 90 days for a fee.</li></ol></div>', 1, '', '', ''),
(132, 'Mali', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br><div>2. Photo<br>3. Air ticket<br>4. Old passport<br>5. Bank statement<br><br></div>', 1, '', '', ''),
(133, 'Malta', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<br>4. Air ticket<br>5. Travel insurance<br>6. Bank statement<br>7. Income tax returns<br>8. Balance certificate<br>9. Aadhar card<br>10. Itinerary<br>11. Covering letter from applicant<br>12. NOC letter from parents/husband', 1, '', '', ''),
(134, 'Marshall Islands', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<br>4. Air ticket', 1, '', '', ''),
(135, 'Martinique', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Hold a passport valid at least six months on entry with two blank visa pages</div><div>2. Hold proof of sufficient funds</div><div>3. Hold proof of onward/return airline tickets</div><div>4. Hold all documents required for the next destination</div><div>5. Confirm with their airline that boarding will be permitted without a visa as these conditions are subject to change</div>', 1, '', '', ''),
(136, 'Mauritania', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Requires proof of transportation(round-trip ticket),letter of financial solvency from bank, proof of employment and an invitation letter.</div><div>2. A valid passport</div><div>3. Completed and signed applications forms</div><div>4. Passport-sized photographs</div>', 1, '', '', ''),
(137, 'Mauritius', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Air ticket<br>3. Hotel voucher<br>4. Photo<br>5. Forex receipt<br>6. Credit card', 1, '', '', ''),
(138, 'Mayotte', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Passport Requirements</div><div>2. Document Validity</div><div>3. Visa Issuance</div><div>4. Visa Exemptions</div><div>5. TWOV (Transit Without Visa)</div><div>6. Baggage Clearance regulations</div><div>7. Airport tax</div><div>8. Rules of Currency Import &amp; Export:</div>', 1, '', '', ''),
(139, 'Mexico', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<br>4. Air ticket<br>5. Marriage certificate<br>6. Birth certificate<br>7. Covering letter from applicant<br>8. Bank statement<br>9. Income tax returns', 1, '', '', ''),
(140, 'Micronesia', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Air ticket', 1, '', '', ''),
(141, 'Moldova', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Original Passport with at least 6 months validity and minimum 3 blank pages + all old passports if any</div><div>2. 2 Scanned recent colour photograph. (Photo Specification);</div><div>3. Visa Application forms: completed and signed</div><div>4. Personal Covering letter: explaining purpose of travel to the country</div><div>5. Proof of Financial subsistence: during the stay in Moldova, at least 30 EUR per day, but not less than 300 EUR for a stay shorter than 10 days (cash, travel checks, credit card, etc.)</div><div>6. Air tickets: proof of return flight tickets from and back to your home country</div><div>7. Hotel reservation: proof of accommodation for your entire stay</div><div>8. Travel Insurance: with minimum coverage of EUR 30000 and valid for entire duration of stay</div>', 1, '', '', ''),
(142, 'Monaco', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Visa Application Form</div><div>2. Passport Photo</div><div>3. Hotel Bookings</div><div>4. Bank Statement</div><div>5. Travel Insurance</div><div>6. Flight Bookings</div><div>7. Previous Passport</div><div>8. Cover Letter</div><div>9. Passport</div><div>10. Current Details</div>', 1, '', '', ''),
(143, 'Mongolia', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Photo<br>3. Air ticket<br>4. Old passport<br>5. Bank statement<br>6. Income tax returns<br>', 1, '', '', ''),
(144, 'Montserrat', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Air ticket<br>4. Travel insurance&nbsp;<br>5. Itineanry&nbsp;', 1, '', '', ''),
(145, 'Montenegro', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Photo<br>3. Air ticket<br>4. Old passport<br>5. Travel insurance<br>6. Bank statement<br>7. Credit card<br>8. Income tax returns<br>9. Itineanry&nbsp;', 1, '', '', ''),
(146, 'Morocco', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<br>4. Air ticket<br>5. Travel insurance<br>6. Authority letter&nbsp;<br>7. Covering letter from applicant<br>8. Bank statement<br>9. Income tax returns<br>10. Hotel voucher<br>11. Itineanry&nbsp;', 1, '', '', ''),
(147, 'Mozambique', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Photo<br>3. Air ticket<br>4. Yellow fever vaccination&nbsp;<br>5. Old passport<br>', 1, '', '', ''),
(148, 'Myanmar', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Photo<br>3. Air ticket<br>4. Hotel voucher<br>5. Covering letter from applicant<br>', 1, '', '', ''),
(149, 'Namibia', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<br>4. Air ticket<br>5. Yellow fever vaccination&nbsp;<br>6. Covering letter from applicant<br>7. Bank statement<br>8. Income tax returns&nbsp;<br>9. Credit card<br>', 1, '', '', ''),
(150, 'Nauru', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Completed Nauru visa application form.</div><div>2. A copy of your passport, valid for at least three more months beyond your intended stay in Nauru.</div><div>3. A recent passport photo with a white background.</div><div>4. A hotel reservation or sponsorship from a resident of Nauru.</div><div>5. Copies of your flight bookings to and from Nauru as well as any other Pacific islands you are visiting.</div><div>6. Criminal record certificate.</div><div>7. Certificate of medical fitness.</div><div>8. A certificate of employment/work contract.</div><div>9. A letter of invitation from a Nauruan citizen (for Australian and New Zealand passports only).</div><div>10. International Certificate of Vaccination for Yellow Fever required if arriving from infected area within 5 days.</div>', 1, '', '', ''),
(151, 'Nepal', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div><ol><li><b>Passport</b> : Valid for at least 6 months from arrival.</li><li><b>Visa Application Form&nbsp;</b>: Filled online or at the airport/border.</li><li><b>Passport-size Photo&nbsp;</b>: One recent photo (hard copy or digital).</li><li><b>Visa Fee&nbsp;</b>: USD 30 (15 days), USD 50 (30 days), USD 125 (90 days), payable in cash.</li><li><b>Return Ticket/Travel Itinerary (optional)&nbsp;</b>: Shows planned exit from Nepal.</li><li><b>Hotel Booking or Local Address (optional):</b> Proof of accommodation.</li><li><b>Online submission receipt (if applying online in advance</b>)</li></ol></div><div><blockquote data-start=\"855\" data-end=\"890\"><p data-start=\"857\" data-end=\"890\"><i><strong data-start=\"859\" data-end=\"887\"><br></strong></i></p><p data-start=\"857\" data-end=\"890\"><i><strong data-start=\"859\" data-end=\"887\">Special Note for Indians</strong>:</i></p><p data-start=\"857\" data-end=\"890\"><i>Indian citizens do NOT need a visa to enter Nepal.</i></p><p data-start=\"857\" data-end=\"890\"><i>Can enter using a valid passport or any government-issued photo ID (like voter ID).</i></p><p data-start=\"857\" data-end=\"890\"><i></i></p><p data-start=\"857\" data-end=\"890\"><i>Entry is permitted by air or land (open border) with minimal formalities.</i></p></blockquote></div>', 1, '', '', ''),
(152, 'Netherlands', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<div>4. Air ticket<br>5. Travel insurance<br>6. Income tax returns<br>7. Itinerary<br>8. Hotel voucher<br>9. Covering letter from applicant<br>&nbsp;<br><br></div>', 1, '', '', ''),
(153, 'Netherlands Antilles', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<span style=\\\"color: rgb(51, 51, 51); font-family: Roboto, sans-serif; font-size: 14px; background-color: rgb(255, 255, 255);\\\">1. Passport</span><br style=\\\"box-sizing: border-box; color: rgb(51, 51, 51); font-family: Roboto, sans-serif; font-size: 14px; background-color: rgb(255, 255, 255);\\\"><span style=\\\"color: rgb(51, 51, 51); font-family: Roboto, sans-serif; font-size: 14px; background-color: rgb(255, 255, 255);\\\">2. Old passport</span><br style=\\\"box-sizing: border-box; color: rgb(51, 51, 51); font-family: Roboto, sans-serif; font-size: 14px; background-color: rgb(255, 255, 255);\\\"><span style=\\\"color: rgb(51, 51, 51); font-family: Roboto, sans-serif; font-size: 14px; background-color: rgb(255, 255, 255);\\\">3. Photo</span><div style=\\\"box-sizing: border-box; color: rgb(51, 51, 51); font-family: Roboto, sans-serif; font-size: 14px; background-color: rgb(255, 255, 255);\\\">4. Air ticket<br style=\\\"box-sizing: border-box;\\\">5. Travel insurance<br style=\\\"box-sizing: border-box;\\\">6. Income tax returns<br style=\\\"box-sizing: border-box;\\\">7. Itinerary<br style=\\\"box-sizing: border-box;\\\">8. Hotel voucher<br style=\\\"box-sizing: border-box;\\\">9. Covering letter from applicant<br style=\\\"box-sizing: border-box;\\\">&nbsp;</div>', 1, '', '', ''),
(154, 'New Caledonia', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Hold a passport valid at least six months on entry with one blank visa page</div><div>2. Hold confirmed onward or return flight confirmation</div><div>3. Hold all documents required for the next destination</div><div>4. Hold proof of sufficient funds</div><div>5. Confirm with their airline that boarding will be permitted without a visa</div>', 1, '', '', ''),
(155, 'New Zealand', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<div>3. Photo<br>4. Air ticket<br>5. Covering letter from applicant<br>6. Bank statement<br>7. Income tax returns</div><div>8. NOC letter from parents/husband</div><div>9. Itinerary<br>10. Hotel voucher&nbsp;</div>', 1, '', '', ''),
(156, 'Nicaragua', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Hold a passport valid at least six months on entry with one blank visa page</div><div>2. Hold proof of sufficient funds</div><div>3. Hold proof of onward/return flights</div><div>4. Hold all documents required for the next destination</div><div>5. Check the latest immunization requirements at: http://www.safetravel.ch/</div>', 1, '', '', ''),
(157, 'Niger', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Yellow fever vaccination<br>2. Covering letter form applicant<br>3. Hotel voucher<br>4. Passport<br>5. Old passport<br>6. Photo<br>7. Air ticket<br>8. Bank statement<br>9. tineanry&nbsp;<br>', 1, '', '', ''),
(158, 'Nigeria', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<br>4. Air ticket<br>5. Yellow fever vaccination<br>6. Polio vaccination<br>7. Internal air ticket<br>8. ID proof of signatory authority person<div>9. Covering letter from applicant<br>10. Bank statement<br>11. Income tax returns<br>12. Hotel voucher&nbsp; &nbsp;</div>', 1, '', '', ''),
(159, 'Niue', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Hold a passport valid at least six months on entry with two blank visa pages</div><div>2. Hold proof of confirmed onward/return airline tickets</div><div>3. Hold proof of sufficient funds in the form of a bank statement or cash</div><div>4. Hold proof of confirmed accommodation</div><div>5. Hold documents showing proof of travel purpose (e.g., business cover or support letter, conference registrations, tour itinerary, etc.)</div><div>6. Hold all documents required for the next destination</div><div>7. Hold a visa for the next destination, if applicable</div><div>8. Confirm with their airline that boarding will be permitted without a visa as these conditions are subject to change</div>', 1, '', '', ''),
(160, 'Norfolk Island', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Passport Requirements</div><div>2. Document Validity</div><div>3. Warnings</div><div>4. Visa Issuance</div><div>5. Visa Exemptions</div><div>6. Additional information</div><div><br></div>', 1, '', '', ''),
(161, 'Northern Mariana Islands', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Passport Requirements</div><div>2. Document Validity</div><div>3. Additional information</div><div>4. Visa Issuance</div><div>5. Additional information</div><div>6. Import regulations</div><div>7. Airport tax</div>', 1, '', '', ''),
(162, 'Norway', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<br>4. Air ticket<br>5. Travel insurance<br>6. Covering letter from applicant<br>7. Bank statement<br>8. Income tax returns<br>9. Power of attorney<br>10. Itinerary<br>11. Hotel voucher<br>12. NOC letter from parents/husband&nbsp;', 1, '', '', ''),
(163, 'Oman', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div><ol><li><b>Passport:</b> Valid for at least 6 months from the date of entry.<span style=\"white-space:pre\">	</span></li><li><b>Photograph:</b> Recent passport-size photo (JPEG format).<span style=\"white-space: pre;\">	</span></li><li><b>Passport Scan:</b> Bio page in clear format (PDF or JPEG).<span style=\"white-space: pre;\">	</span></li><li><b>Travel Itinerary:</b> Optional but helps with processing.</li><li><b>Visa Fee:</b> ~OMR 5–20 depending on visa type.<span style=\"white-space: pre;\">	</span></li><li><b>Online Application:</b> Apply at https://evisa.rop.gov.om.<span style=\"white-space: pre;\">	</span></li><li><b>Processing Time:</b> 1–3 working days.<span style=\"white-space: pre;\">	</span></li><li><b>Confirmed Hotel Booking:</b> Required to validate tourism intent.</li><li><b>Air Ticket: </b>Return or onward confirmed ticket.<span style=\"white-space: pre;\">	</span></li><li><b>Visa Application Form:</b> Filled and signed by sponsor.<span style=\"white-space: pre;\">	</span></li></ol></div><div><span style=\"white-space: pre; white-space: normal;\">	</span></div><div><br></div><div><br></div><div><br></div><i \\\\\\\\\\\\trebuchet\\\\?\";\"=\"\" segoe=\"\" ui\",=\"\" roboto,=\"\" \"helvetica=\"\" neue\",=\"\" \"noto=\"\" sans\",=\"\" \"liberation=\"\" arial,=\"\" sans-serif,=\"\" \"apple=\"\" color=\"\" emoji\",=\"\" \"segoe=\"\" ui=\"\" symbol\",=\"\" emoji\";=\"\" font-size:=\"\" 16px;=\"\" background-color:=\"\" rgb(255,=\"\" 255,=\"\" 255);\"=\"\" style=\"box-sizing: border-box; color: rgb(33, 37, 41);\"><span style=\"box-sizing: border-box; font-weight: bolder;\">Additional Requirements for Indian Citizens</span><br style=\"box-sizing: border-box;\"></i><span \\\\\\\\\\\\trebuchet\\\\?\";\"=\"\" segoe=\"\" ui\",=\"\" roboto,=\"\" \"helvetica=\"\" neue\",=\"\" \"noto=\"\" sans\",=\"\" \"liberation=\"\" arial,=\"\" sans-serif,=\"\" \"apple=\"\" color=\"\" emoji\",=\"\" \"segoe=\"\" ui=\"\" symbol\",=\"\" emoji\";=\"\" font-size:=\"\" 16px;=\"\" background-color:=\"\" rgb(255,=\"\" 255,=\"\" 255);\"=\"\" style=\"box-sizing: border-box; color: rgb(33, 37, 41);\"><i style=\"box-sizing: border-box;\">If you\'re an Indian passport holder, additional documents may include:</i></span><br><div><span style=\"white-space: pre; white-space: normal;\"><i><b>	</b></i></span></div><div><ol><li>Indian citizens with a valid visa or residency for the USA, UK, Schengen, Canada, Australia, or Japan can apply for an Oman e-visa easily.<span style=\"white-space: pre;\">	</span></li><li>Others must apply through the Royal Oman Police website or embassy with more documents.<span style=\"white-space:pre\">	</span></li><li>Biometric and medical requirements are only for work and long-stay visas.<span style=\"white-space:pre\">	</span></li><li>Processing may take longer if not applying under e-Visa category.</li></ol></div><div><span style=\"white-space: pre; white-space: normal;\">	</span></div><div><span style=\"white-space: pre; white-space: normal;\">	</span></div><div><span style=\"white-space: pre; white-space: normal;\">	</span></div>', 1, '', '', ''),
(164, 'Pakistan', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<br>4. Air ticket<br>5. Visisting card&nbsp;', 1, '', '', ''),
(165, 'Palau', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Air ticket<div><br></div>', 1, '', '', ''),
(166, 'Palestinian Territory', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Air ticket<br>4. Itinerary&nbsp;', 1, '', '', ''),
(167, 'Panama', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<br>4. Air ticket<br>5. Covering letter of applicant<br>6. Bank statement<br>7. Income tax returns<br>8. Itinerary<br>9. Hotel vocuher&nbsp;<br>', 1, '', '', ''),
(168, 'Papua New Guinea', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Photo<br>3. Air ticket<br>4. Old passport<br>5. Medical reports<br>6. Itinerary<br>7. Bank statement<br>8. Income tax returns<br>9. Hotel voucher&nbsp;<br>&nbsp;', 1, '', '', ''),
(169, 'Paraguay', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Photo<br>3. Air ticket<br>4. Police clearance certificate pcc<br>5. Old passport<br>6. Bank statement<div>7. Visa application&nbsp;<br>&nbsp;</div>', 1, '', '', ''),
(170, 'Peru', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<br>4. Air ticket<br>5. Visa application form<br>6. Bank statement<br>7. Income tax returns&nbsp;', 1, '', '', ''),
(171, 'Philippines', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<br>4. Air ticket<br>5. Credit card<br>6. Credit card statement<br>7. Covering letter from applicant<br>8. Bank statement<br>9. Forex report<br>10. Income tax returns<br>11. Itinerary<br>12. Hotel voucher&nbsp;&nbsp;', 1, '', '', ''),
(172, 'Pitcairn', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Hold a passport valid at least six months on entry with one blank visa page</div><div>2. Hold proof of sufficient funds relative to your intended length of stay</div><div><br></div>', 1, '', '', ''),
(173, 'Poland', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<br>4. Air ticket<br>5. Travel insurance<br>6. Bank statement<br>7. Income tax returns<br>8. Itinerary<br>9. Hotel voucher<br>10. Covering letter from applicant<br>11. NOC letter from parnts/husband&nbsp;', 1, '', '', ''),
(174, 'Portugal', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<br>4. Air ticket<br>5. Travel insurance<br>6. Bank statement<br>7. Income tax returns<br>8. Itinerary<br>9. Hotel voucher<br>10. Covering letter from applicant<br>11. Sponsorship letter&nbsp;<br>', 1, '', '', ''),
(175, 'Puerto Rico', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Passport</div><div>2. Digital Photograph</div><div>3. Application form</div><div>4. Appointment booking confirmation</div><div>5. Letter of Invitation</div><div>6. Business Introduction Letter</div><div>7. Proof of Financial Means</div><div>8. Proof of Residency</div>', 1, '', '', ''),
(176, 'Qatar', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Photo<br>3. Pan card<br>4. Air ticket<br>5. Hotel vocuher', 1, '', '', ''),
(177, 'Reunion', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Two application forms instead of one.</div><div>2. A copy of the spouse\\\'s passport if they are an EU citizen.</div><div>3. A copy of the spouse\\\'s residency permits if they are not an EU citizen</div><div>4. A original copy of the marriage certificate.</div><div>5. Proof of basic german language skill.</div><div>6. Passport copies of both parents.</div><div>7. Birth certificate.</div><div>8. Proof of adoption(If applicable).</div><div>9. Custody decree(If parents are divorced).</div><div>10. Death certificate of parents(If one of the parents has passed away).</div><div>11. Letter of consent from parents.</div>', 1, '', '', ''),
(178, 'Romania', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<br>4. Air ticket<br>5. Authority letter<br>6. Travel insurance<br>7. Wavier form<div>8. Covering letter from applicant<br>9. Bank statement&nbsp;<br>10. Income tax returns</div><div>11. Hotel voucher<br>12. Credit card<br>13. Itineanry&nbsp;<br><br></div>', 1, '', '', ''),
(179, 'Russian Federation', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Photo<br>3. Air ticket<br>4. Old passport<br>5. Authority letter<br>6. Covering letter from applicant<div>7. Hotel vocuher</div>', 1, '', '', ''),
(180, 'Rwanda', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Photo<br>3. Air ticket<br><br>', 1, '', '', ''),
(181, 'Saint Helena', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Original Passport valid for 6 months from the date of arrival.</div><div>2. Visa Application Form.</div><div>3. Covering letter mentioning details of the travel.</div><div>4. 2 photos: 35 mm X 50 mm, White background, Matt Finish, face cover 3cm Head to the chin. With a clear view of the neck and shoulders along with the white background.</div><div>5. Confirmed Air Tickets with E-ticket No.</div><div>6. Original saving bank statements for last 3 months updated with bank seal &amp; sign on each and every page showing balance more than INR 30,000 per person.</div><div>7. Confirmed Hotel Bookings.</div>', 1, '', '', ''),
(182, 'Saint Kitts And Nevis', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. A valid passport with at least 6 months of validity left</div><div>2. Passport pictures from the last three months</div><div>3. Pay the application costs for the visa</div><div>4. A valid passport that will remain valid for at least 6 months after the day you leave St. Kitts and Nevis</div><div>5. Proof that you have sufficient funds to cover all of the costs associated with your trip</div><div>6. A departure voucher or ticket showing when and how you will leave St. Kitts and Nevis</div>', 1, '', '', ''),
(183, 'Saint Lucia', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Original Passport with at least 6 months validity and minimum 3 blank pages + all old passports if any</div><div>2. 2 Scanned recent colour photograph. (Photo Specification);</div><div>3. Visa Application forms: completed and signed</div><div>4. Personal Covering letter: explaining purpose of travel to the country</div><div>5. Original Bank Statement: stamped &amp; updated for last 3 months with bank seal</div><div>6. Air tickets: proof of return flight tickets from and back to your home country</div><div>7. Hotel reservation: proof of accommodation for your entire stay</div><div>8. Travel Itinerary: day-wise plan outlining all elements of the trip</div>', 1, '', '', ''),
(184, 'Saint Pierre And Miquelon', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Passport must be valid for a minimum of 6 months</div><div>2. Valid ID card(if required)</div><div>3. Original birth certificate (if required)</div>', 1, '', '', ''),
(185, 'Saint Vincent And The Grenadines', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. General documents</div><div>2. Birth,Death,Burial certificates</div><div>3. Marriage, Divorce certificates</div><div>4. Adoption certificates</div><div>5. Identity card</div><div>6. Police, court,prison records</div><div>7. Military records</div><div>8. Passports &amp; other travel documents</div><div>9. Other records</div><div>10. Visa issuing posts</div><div>11. Visa services</div><div><br></div>', 1, '', '', '');
INSERT INTO `visa_crm_master` (`entry_id`, `country_id`, `visa_type`, `fees`, `markup`, `time_taken`, `upload_url`, `upload_url2`, `list_of_documents`, `status`, `upload_url3`, `upload_url4`, `upload_url5`) VALUES
(186, 'Samoa', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Original Passport with at least 6 months validity and minimum 3 blank pages + all old passports if any</div><div>2. 2 Scanned recent colour photograph. (Photo Specification);</div><div>3. Confirmed return flight ticket</div><div>4. Accommodation proof (hotel booking or invitation letter if visiting relative/friend)</div><div>5. Sufficient financial funds (while in Samoa)</div><div>6. Supporting documents relating to Business trip</div>', 1, '', '', ''),
(187, 'San Marino', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Hold a passport valid for at least six months beyond your date of country exit and with one blank visa page</div><div>2. Hold proof of onward and return flights</div><div>3. Hold all documents required for the next destination</div><div>4. Hold documents showing proof of travel purpose (e.g. business cover or support letter, conference registrations, etc.)</div><div>5. Hold proof of sufficient funds relative to your intended length of stay</div><div>6. It is recommended that you confirm with your airline that boarding will be permitted without a visa</div>', 1, '', '', ''),
(188, 'Sao Tome And Principe', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Hold a biometric passport valid for at least six months with at least one blank visa page</div><div>2. Hold proof of onward and return flights</div><div>3. Hold all documents required for the next destination</div><div>4. Hold proof of sufficient funds relative to your intended length of stay</div><div>5. Confirm with your airline prior to your travel date that boarding will be permitted without a visa</div>', 1, '', '', ''),
(189, 'Saudi Arabia', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<br>4. Air ticket<div>5. Travel insurance&nbsp;<br>6. Covering letter from applicant<br>7. Hotel voucher<br>8. Bank statement<br>9. Bonafide letter&nbsp;</div>', 1, '', '', ''),
(190, 'Senegal', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<br><div>4. Air ticket<br>5. Bank statement</div><div>6. Hotel vocuher</div>', 1, '', '', ''),
(191, 'Serbia', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br><div>2. Old passport<br>3. Photo</div><div>4. Air ticket<br>5. Income tax returns<br>6. Travel insurance<br>7. Covering letter of applicants<br>8. Bank statements<br>9. Itinerary<br>10. Hotel vocuher&nbsp;&nbsp;</div>', 1, '', '', ''),
(192, 'Seychelles', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Air ticket<br>3. Bank statement<div><br><br><br></div>', 1, '', '', ''),
(193, 'Sierra Leone', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Passport</div><div>&nbsp; 1.1. With 6 months validity</div><div>&nbsp; 1.2. Must be original and signed</div><div>&nbsp; 1.3. With a blank page for entry stamp</div><div>2. Photographs</div><div>&nbsp; 2.1. 2*2 inches</div><div>&nbsp; 2.2. Must be in color with front view and a plain background</div><div>3. Proof of travel</div><div>&nbsp; 3.1 Requires a copy of your flight itinerary</div><div>&nbsp; 3.2 A copy of your airline ticket showing entry and exit from sierra leone&nbsp;&nbsp;</div>', 1, '', '', ''),
(194, 'Singapore', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div><ol><li><b>Visa Application Form (Form 14A) :</b> Complete and sign the official visa application form.</li><li><b>Passport : </b>Your passport must be valid for at least six months from your intended date of entry into Singapore and should have a minimum of two blank pages.<span style=\"white-space: pre;\">	</span></li><li><b>Photographs : </b>Two recent passport-sized color photographs (35mm x 45mm) taken within the last three months against a white background.<span style=\"white-space: pre;\">	</span></li><li><b>Cover Letter : </b>A signed cover letter detailing the purpose of your visit, duration of stay, and travel itinerary. For self-employed individuals, this should be on company letterhead.</li><li><b>Flight Itinerary : </b>Confirmed round-trip flight bookings.</li><li><b>Proof of Accommodation : </b>Hotel reservations or an invitation letter from a host in Singapore, if applicable.</li><li><b>Bank Statements : </b>Personal bank statements for the last six months, duly stamped and signed by the bank.</li><li><b>Letter of Introduction (Form V39A) : </b>May be required if requested by the authorities. This letter should be issued by a local contact in Singapore who is a citizen or permanent resident aged 21 or above.</li><li><b>Employment Proof :&nbsp;</b></li></ol></div><div><ul><li>For employed individuals: recent salary slips and an employment ID card.&nbsp;</li><li>For self-employed individuals: business registration documents.</li></ul><div><div><br></div><div><br></div><div><i><b>Special for Indians:</b></i></div><div><ol><li><i>Indian passport holders must apply for a visa before travel.</i></li><li><i>Can apply through Authorized Visa Agents in India or Singapore High Commission.</i></li><li><i>Biometrics not required for regular tourist visa.</i></li><li><i>Indian citizens with valid visas or residence permits from the US, UK, Schengen, Australia, New Zealand, or Japan may be eligible for a Singapore e-Visa (iVisa scheme).</i></li></ol></div></div></div><div><br></div>', 1, '', '', ''),
(195, 'Slovakia', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<br>4. Air ticket<br>5. Travel insurance<br>6. Bank statement<div>7. Income tax returns<br>8. Itinerary<br>9. Hotel voucher<br>10. Covering letter from applicant</div><div>11. Sponsorship letter<br>12. NOC letter from parents to child</div>', 1, '', '', ''),
(196, 'Slovenia', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<br>4. Air ticket<br>5. Travel insurance<br>6. Bank statement<br>7. Income tax returns<br>8. Itinerary<br>9. Hotel voucher<br>10. Visa application form<br>11. Covering letter from applicant<div>12. NOC letter from parents to child</div><div>13. Marriage certificate&nbsp;</div>', 1, '', '', ''),
(197, 'Solomon Islands', 'Tourist Visa', 0.00, 0.00, '30 Days ', '', '', '1. Passport<br>2. Photo<br>3. Bank statement<br>4. Air ticket<br>5. Itinerary&nbsp;<br>6. Hotel vocuher&nbsp;', 1, '', '', ''),
(198, 'Somalia', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<br>4. Air ticket<br>', 1, '', '', ''),
(199, 'South Africa', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<div>3. Photo<br>4. Air ticket<br>5. Yellow fever vaccination&nbsp;<br>6. Visa application form<br>7. Covering letter from applicant<br>8. Bank statement<br>9. Hotel voucher<br>10. NOC letter&nbsp; from parents to child&nbsp;<br>11. Relationship proof<br>12. Itinenary&nbsp;</div>', 1, '', '', ''),
(200, 'South Georgia And The South Sandwich Islands', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Visa application form</div><div>2. Passport photo</div><div>3. Passport</div><div>4. Previous passport</div><div>5. Residency proof</div><div>6. Proof of funds&nbsp;</div><div>7. Current details</div><div>8. Travel Itinerary</div><div>9. Hotel bookings</div><div><br></div>', 1, '', '', ''),
(201, 'Spain', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<br>4. Air ticket<br>5. Travel insurance<br>6. Bank statement<br>7. Income tax returns<br>8. Itinerary<br>9. Hotel voucher<br>10. Covering letter from applicant<br>11. Copies of all pages of passport<br>12. NOC letter from parents to child&nbsp;<br>13. Marriage certificate&nbsp;', 1, '', '', ''),
(202, 'Sri Lanka', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div><ol><li><b>Passport</b> : Must be valid for at least 6 months from arrival date.</li><li><b>ETA Application Form</b> : Completed online via https://www.eta.gov.lk.</li><li><b>Passport-size Photo (optional) </b>: Sometimes required depending on application method.</li><li><b>Return Air Ticket</b> : Proof of departure from Sri Lanka.</li><li><b>Proof of Accommodation</b> : Hotel booking or invitation letter.</li><li><b>Visa Fee </b>: Payable online (free or discounted for some nationalities).</li></ol></div>', 1, '', '', ''),
(203, 'Sudan', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<br>4. Air ticket<br>5. Medical report&nbsp;', 1, '', '', ''),
(204, 'Suriname', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<br>4. Air ticket<br>5. Travel insurance<br>6. Yellow fever vaccination<div>7. Medical report<br>8. Bank statement</div>', 1, '', '', ''),
(205, 'Svalbard And Jan Mayen', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Cover letter from the Application Portal, signed by the applicant. If the applicant is a minor, the</div><div>cover letter must be signed by the parent(s) or legal guardian.</div><div>2. One (1) passport photo, not older than six (6) months, in color with a light background, 35 â€“ 40 mm</div><div>in width.</div><div>3. Passport (both new and old), valid at least three (3) months after the intended date of departure from</div><div>the Schengen area, containing at least two blank pages, and issued within the previous 10 years.</div><div>4. Copy of passport(s) (all used pages including the bio data page)</div><div>5. Original invitation letter dated and signed by the inviter/sponsor in Svalbard/ Spitsbergen, stating</div><div>the purpose and duration of the visit, the relation with the applicant and any other information about</div><div>the applicants visit (not older than three (3) months).</div><div>6. Original Guarantee Form for Visits filled out by the inviter/sponsor in Svalbard and stamped by</div><div>Norwegian authorities + 1 copy (if the applicant does not have sufficient financial means to cover the</div><div>cost of travel).</div><div>7. Copy of inviter/sponsor passport</div><div>8. A valid travel medical insurance for the duration of the intended stay in the Schengen area with a</div><div>minimum coverage of EURO 30.000</div><div>9. Flight booking of roundtrip air ticket to Svalbard (Longyearbyen), and other travels within the</div><div>Schengen area, if applicable. Do not purchase the ticket until a visa has been granted.</div><div>10. Minors (under 18 years of age):</div><div>- student card and/or original letter from the school, mentioning:</div><div>o full address, telephone number(s) of the school</div><div>o name and function of the person giving permission</div><div>o approval for leave of absence</div><div>- Proof of relationship or guardianship.</div><div>- When applicant is travelling alone, or only with one parent: letter of permission to travel signed</div><div>by both parents or legal guardians, and copy of the passport of the parent not travelling.</div><div>11. Letter granting Power of Attorney (optional for applicants who want the sponsor or other person to</div><div>represent them in the case).</div><div>12. If applicable, a written explanation as to why the applicant cannot present any or some of the</div><div>documents</div>', 1, '', '', ''),
(206, 'Swaziland', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Passport requirements</div><div>2. Proof of travel arrangements</div><div>3. Special instructions</div>', 1, '', '', ''),
(207, 'Sweden', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<br>4. Air ticket<br>5. Travel insurance<br>6. Bank statement<br>7. Income tax returns<br>8. Itinerary<br>9. Relationship proof<br>10. Covering letter from applicants<br>11. Hotel vocuher', 1, '', '', ''),
(208, 'Switzerland', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<br>4. Air ticket<br>5. Travel insurance<br>6. Bank statement<br>7. Income tax returns<br>8. Itinerary<br>9. Hotel voucher<br>10. Covering letter from applicant&nbsp;', 1, '', '', ''),
(209, 'Syrian Arab Republic', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Photo<br>3. Air ticket<br>4. Guarantee letter&nbsp;<br>5. Old passport', 1, '', '', ''),
(210, 'Taiwan', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<br>4. Air ticket<br>5. Covering letter from applicant<br>6. Bank statement<br>7. Income tax returns<br>8. Itinenry&nbsp;', 1, '', '', ''),
(211, 'Tajikistan', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Air ticket<br>3. Photo<br>', 1, '', '', ''),
(212, 'Tanzania', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br><div>2. Photo<br>3. Air ticket<br>4. Yellow fever vaccination<br>5. Covering letter from applicant</div><div>6. Bank statement<br>7. Itinerary&nbsp;</div>', 1, '', '', ''),
(213, 'Thailand', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div><ol><li><b>Passport: </b>Valid for at least 30 days from entry, with 1 blank page.</li><li><b>Passport Photo: </b>One recent (4x6 cm), not older than 6 months.</li><li><b>Visa Application Form: </b>Filled on arrival or online via https://thaievisa.go.th.</li><li><b>Return Flight Ticket:</b> Proof of departure within 15 days.</li><li><b>Hotel Booking: </b>Confirmed accommodation for the entire stay.</li><li><b>Proof of Funds: </b>Minimum THB 10,000 per person / THB 20,000 per family (in cash or bank statement).</li><li><b>Visa Fee: </b>THB 2,000 (payable in Thai Baht, cash only, at airport).</li><li><b>COVID Insurance: </b>Not mandatory, but recommended.</li></ol></div><div><br></div><div><div><b><i>Special for Indians:</i></b></div><div><ol><li><i>Indian passport holders are eligible for Thailand Visa on Arrival.</i></li><li><i>E-VOA available via https://thailandevoa.vfsevisa.com for faster processing.</i></li><li><i>Must enter via designated airports (e.g., Bangkok, Phuket, Chiang Mai).</i></li></ol></div></div>', 1, '', '', ''),
(214, 'Togo', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Your passport, with a validity of at least another six months from the end of your stay and at least two blank pages.</div><div>2. Photocopies of the first two pages of your passport.</div><div>3. The Togo visa application form</div><div>4. Two recent passport-size pictures, with the following requirements:</div><div>5. Dimensions: 4.5 x 3.5 cm</div><div>6. White background</div><div>7. Neutral facial expression</div><div>8. Your face and head must be fully visible (headgear only accepted for religious purposes, provided it does not obstruct the face)</div><div>9. Proof you have purchased or booked a return flight ticket.</div><div>10. Travel insurance for the duration of your stay, or proof you have paid a repatriation deposit</div><div>11. Yellow Fever Certificate or the vaccination notebook</div><div>12. Proof of accommodation in Togo, such as a hotel reservation</div>', 1, '', '', ''),
(215, 'Tokelau', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Passport validity</div><div>2. Blank visa pages</div><div>3. Tokelau visa application form</div><div>4. Original, signed United State passport</div><div>5. (2) passport photographs</div><div>6. An itinerary of your trip</div><div>7. Proof of yellow fever vaccine</div><div><br></div>', 1, '', '', ''),
(216, 'Tonga', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Passport with minimum six months validity beyond intended stay and with two blank pages</div><div>2. 2 Scanned recent colour photograph. (Photo Specification);</div><div>3. Confirmed return flight ticket</div><div>4. Hotel Reservation or Invitation letter (If visiting family or friends)</div><div>5. Updated bank statement of last three months</div><div>6. Invitation letter from the host company (For Business Visa)</div><div>7. Birth Certificate for children</div><div>8. Enough funds to support the entire trip to Tanzania</div>', 1, '', '', ''),
(217, 'Trinidad And Tobago', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Hold a Machine Readable passport valid at least six months on entry with one blank visa page</div><div>2. Hold proof of sufficient funds in the form of a bank statement or cash</div><div>3. Hold proof of onward/return airline tickets</div><div>4. Hold documents showing proof of purpose of trip</div><div>5. Hold all documents required for the next destination</div><div>6. Hold a visa for the next destination, if required</div><div>7. Confirm with their airline that boarding will be permitted without a visa as these conditions are subject to change</div>', 1, '', '', ''),
(218, 'Tunisia', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<br>4. Air ticket<br>', 1, '', '', ''),
(219, 'Turkey', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<div>2. Photo<br>3. Air ticket<br>4. Old passport<br>5. Travel insurance</div><div>6. Income tax returns<br>7. Covering letter from applicants<br>8. Bank statements<br>9. Hotel vocuher&nbsp;</div>', 1, '', '', ''),
(220, 'Turkmenistan', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Photo<br>3. Air ticket<br>4. Old passport<br>5. Bank statement<div><br></div>', 1, '', '', ''),
(221, 'Turks And Caicos Islands', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Hold a passport valid for at least six months beyond your date of country exit and with one blank visa page</div><div>2. Hold proof of onward and return flights</div><div>3. Hold all documents required for the next destination</div><div>4. Hold documents showing proof of travel purpose (e.g. business cover or support letter, conference registrations, etc.)</div><div>5. Hold proof of sufficient funds relative to your intended length of stay</div><div>6. It is recommended that you confirm with your airline that boarding will be permitted without a visa</div>', 1, '', '', ''),
(222, 'Tuvalu', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Photos<br>3. Air ticket', 1, '', '', ''),
(223, 'Uganda', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br><div>2. Photo<br>3. Air ticket</div>', 1, '', '', ''),
(224, 'Ukraine', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Photo<br>3. Air ticket<br>4. Old passport<br>5. Travel insurance&nbsp;<br>6. Bank statement<br>7. Income tax returns<br>8. Itineanry&nbsp;&nbsp;', 1, '', '', ''),
(225, 'United Arab Emirates', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<p class=\"MsoListParagraphCxSpFirst\" style=\"box-sizing: border-box; margin-top: 0px; margin-bottom: 1rem; color: rgb(33, 37, 41); font-family: system-ui, -apple-system, \"Segoe UI\", Roboto, \"Helvetica Neue\", \"Noto Sans\", \"Liberation Sans\", Arial, sans-serif, \"Apple Color Emoji\", \"Segoe UI Emoji\", \"Segoe UI Symbol\", \"Noto Color Emoji\"; font-size: 16px; background-color: rgb(255, 255, 255); text-indent: -18pt; line-height: 24px;\">       1.<span style=\"box-sizing: border-box; font-variant-numeric: normal; font-variant-east-asian: normal; font-variant-alternates: normal; font-size-adjust: none; font-kerning: auto; font-optical-sizing: auto; font-feature-settings: normal; font-variation-settings: normal; font-variant-position: normal; font-variant-emoji: normal; font-stretch: normal; font-size: 7pt; line-height: normal;\">         </span><span style=\"box-sizing: border-box; font-weight: bolder;\">Passport :</span> A color copy of your passport\'s bio page, valid for at least six months from your intended date of arrival in the UAE. <o:p style=\"box-sizing: border-box;\"></o:p></p><p class=\"MsoListParagraphCxSpMiddle\" style=\"box-sizing: border-box; margin-top: 0px; margin-bottom: 1rem; color: rgb(33, 37, 41); font-family: system-ui, -apple-system, \"Segoe UI\", Roboto, \"Helvetica Neue\", \"Noto Sans\", \"Liberation Sans\", Arial, sans-serif, \"Apple Color Emoji\", \"Segoe UI Emoji\", \"Segoe UI Symbol\", \"Noto Color Emoji\"; font-size: 16px; background-color: rgb(255, 255, 255); text-indent: -18pt; line-height: 24px;\">       2.<span style=\"box-sizing: border-box; font-variant-numeric: normal; font-variant-east-asian: normal; font-variant-alternates: normal; font-size-adjust: none; font-kerning: auto; font-optical-sizing: auto; font-feature-settings: normal; font-variation-settings: normal; font-variant-position: normal; font-variant-emoji: normal; font-stretch: normal; font-size: 7pt; line-height: normal;\">        </span><span style=\"box-sizing: border-box; font-weight: bolder;\">Photograph :</span> A recent passport-sized color photograph with a white background.<o:p style=\"box-sizing: border-box;\"></o:p></p><p class=\"MsoListParagraphCxSpMiddle\" style=\"box-sizing: border-box; margin-top: 0px; margin-bottom: 1rem; color: rgb(33, 37, 41); font-family: system-ui, -apple-system, \"Segoe UI\", Roboto, \"Helvetica Neue\", \"Noto Sans\", \"Liberation Sans\", Arial, sans-serif, \"Apple Color Emoji\", \"Segoe UI Emoji\", \"Segoe UI Symbol\", \"Noto Color Emoji\"; font-size: 16px; background-color: rgb(255, 255, 255); text-indent: -18pt; line-height: 24px;\">       3.<span style=\"box-sizing: border-box; font-variant-numeric: normal; font-variant-east-asian: normal; font-variant-alternates: normal; font-size-adjust: none; font-kerning: auto; font-optical-sizing: auto; font-feature-settings: normal; font-variation-settings: normal; font-variant-position: normal; font-variant-emoji: normal; font-stretch: normal; font-size: 7pt; line-height: normal;\">        </span><span style=\"box-sizing: border-box; font-weight: bolder;\">Visa Application Form </span>: A completed visa application form.<o:p style=\"box-sizing: border-box;\"></o:p></p><p class=\"MsoListParagraphCxSpMiddle\" style=\"box-sizing: border-box; margin-top: 0px; margin-bottom: 1rem; color: rgb(33, 37, 41); font-family: system-ui, -apple-system, \"Segoe UI\", Roboto, \"Helvetica Neue\", \"Noto Sans\", \"Liberation Sans\", Arial, sans-serif, \"Apple Color Emoji\", \"Segoe UI Emoji\", \"Segoe UI Symbol\", \"Noto Color Emoji\"; font-size: 16px; background-color: rgb(255, 255, 255); text-indent: -18pt; line-height: 24px;\">       4.<span style=\"box-sizing: border-box; font-variant-numeric: normal; font-variant-east-asian: normal; font-variant-alternates: normal; font-size-adjust: none; font-kerning: auto; font-optical-sizing: auto; font-feature-settings: normal; font-variation-settings: normal; font-variant-position: normal; font-variant-emoji: normal; font-stretch: normal; font-size: 7pt; line-height: normal;\">        </span><span style=\"box-sizing: border-box; font-weight: bolder;\">Flight Itinerary :</span> A confirmed round-trip airline ticket or a ticket to another destination.<o:p style=\"box-sizing: border-box;\"></o:p></p><p class=\"MsoListParagraphCxSpMiddle\" style=\"box-sizing: border-box; margin-top: 0px; margin-bottom: 1rem; color: rgb(33, 37, 41); font-family: system-ui, -apple-system, \"Segoe UI\", Roboto, \"Helvetica Neue\", \"Noto Sans\", \"Liberation Sans\", Arial, sans-serif, \"Apple Color Emoji\", \"Segoe UI Emoji\", \"Segoe UI Symbol\", \"Noto Color Emoji\"; font-size: 16px; background-color: rgb(255, 255, 255); text-indent: -18pt; line-height: 24px;\">       5.<span style=\"box-sizing: border-box; font-variant-numeric: normal; font-variant-east-asian: normal; font-variant-alternates: normal; font-size-adjust: none; font-kerning: auto; font-optical-sizing: auto; font-feature-settings: normal; font-variation-settings: normal; font-variant-position: normal; font-variant-emoji: normal; font-stretch: normal; font-size: 7pt; line-height: normal;\">        </span><span style=\"box-sizing: border-box; font-weight: bolder;\">Proof of Accommodation :</span> Details of your hotel booking or residential address in the UAE. <o:p style=\"box-sizing: border-box;\"></o:p></p><p class=\"MsoListParagraphCxSpMiddle\" style=\"box-sizing: border-box; margin-top: 0px; margin-bottom: 1rem; color: rgb(33, 37, 41); font-family: system-ui, -apple-system, \"Segoe UI\", Roboto, \"Helvetica Neue\", \"Noto Sans\", \"Liberation Sans\", Arial, sans-serif, \"Apple Color Emoji\", \"Segoe UI Emoji\", \"Segoe UI Symbol\", \"Noto Color Emoji\"; font-size: 16px; background-color: rgb(255, 255, 255); text-indent: -18pt; line-height: 24px;\">       6.<span style=\"box-sizing: border-box; font-variant-numeric: normal; font-variant-east-asian: normal; font-variant-alternates: normal; font-size-adjust: none; font-kerning: auto; font-optical-sizing: auto; font-feature-settings: normal; font-variation-settings: normal; font-variant-position: normal; font-variant-emoji: normal; font-stretch: normal; font-size: 7pt; line-height: normal;\">        </span><span style=\"box-sizing: border-box; font-weight: bolder;\">Financial Proof: </span>A bank statement for the last six months showing a balance of at least USD 4,000 or its equivalent in foreign currency. <o:p style=\"box-sizing: border-box;\"></o:p></p><p class=\"MsoListParagraphCxSpLast\" style=\"box-sizing: border-box; margin-top: 0px; margin-bottom: 1rem; color: rgb(33, 37, 41); font-family: system-ui, -apple-system, \"Segoe UI\", Roboto, \"Helvetica Neue\", \"Noto Sans\", \"Liberation Sans\", Arial, sans-serif, \"Apple Color Emoji\", \"Segoe UI Emoji\", \"Segoe UI Symbol\", \"Noto Color Emoji\"; font-size: 16px; background-color: rgb(255, 255, 255); text-indent: -18pt; line-height: 24px;\">       7.<span style=\"box-sizing: border-box; font-variant-numeric: normal; font-variant-east-asian: normal; font-variant-alternates: normal; font-size-adjust: none; font-kerning: auto; font-optical-sizing: auto; font-feature-settings: normal; font-variation-settings: normal; font-variant-position: normal; font-variant-emoji: normal; font-stretch: normal; font-size: 7pt; line-height: normal;\">        </span><span style=\"box-sizing: border-box; font-weight: bolder;\">Health Insurance:</span> Valid health insurance coverage applicable in the UAE.</p><div style=\"text-align: justify;\"><font color=\"#212529\" face=\"system-ui, -apple-system, Segoe UI, Roboto, Helvetica Neue, Noto Sans, Liberation Sans, Arial, sans-serif, Apple Color Emoji, Segoe UI Emoji, Segoe UI Symbol, Noto Color Emoji\"><br></font></div><i \\\\\\\\\\\\trebuchet\\\\?\";\"=\"\" style=\"box-sizing: border-box; color: rgb(33, 37, 41); font-family: system-ui, -apple-system, \"Segoe UI\", Roboto, \"Helvetica Neue\", \"Noto Sans\", \"Liberation Sans\", Arial, sans-serif, \"Apple Color Emoji\", \"Segoe UI Emoji\", \"Segoe UI Symbol\", \"Noto Color Emoji\"; font-size: 16px; background-color: rgb(255, 255, 255);\"><span style=\"box-sizing: border-box; font-weight: bolder;\">Additional Requirements for Indian Citizens</span><br style=\"box-sizing: border-box;\"></i><span \\\\\\\\\\\\trebuchet\\\\?\";\"=\"\" style=\"box-sizing: border-box; color: rgb(33, 37, 41); font-family: system-ui, -apple-system, \"Segoe UI\", Roboto, \"Helvetica Neue\", \"Noto Sans\", \"Liberation Sans\", Arial, sans-serif, \"Apple Color Emoji\", \"Segoe UI Emoji\", \"Segoe UI Symbol\", \"Noto Color Emoji\"; font-size: 16px; background-color: rgb(255, 255, 255);\"><i style=\"box-sizing: border-box;\">If you\'re an Indian passport holder, additional documents may include:</i><br style=\"box-sizing: border-box;\"><span style=\"box-sizing: border-box; font-weight: bolder;\"><i style=\"box-sizing: border-box;\">1. </i>PAN Card:</span><i style=\"box-sizing: border-box;\"> A colored scanned copy of your PAN card</i><br style=\"box-sizing: border-box;\"></span><i style=\"box-sizing: border-box; color: rgb(33, 37, 41); font-family: system-ui, -apple-system, \"Segoe UI\", Roboto, \"Helvetica Neue\", \"Noto Sans\", \"Liberation Sans\", Arial, sans-serif, \"Apple Color Emoji\", \"Segoe UI Emoji\", \"Segoe UI Symbol\", \"Noto Color Emoji\"; font-size: 16px; background-color: rgb(255, 255, 255);\"><span style=\"box-sizing: border-box; font-weight: bolder;\">2. </span></i><span style=\"box-sizing: border-box; font-weight: bolder; color: rgb(33, 37, 41); font-family: system-ui, -apple-system, \"Segoe UI\", Roboto, \"Helvetica Neue\", \"Noto Sans\", \"Liberation Sans\", Arial, sans-serif, \"Apple Color Emoji\", \"Segoe UI Emoji\", \"Segoe UI Symbol\", \"Noto Color Emoji\"; font-size: 16px; background-color: rgb(255, 255, 255);\">Flight Tickets: </span><span style=\"color: rgb(33, 37, 41); font-family: system-ui, -apple-system, \"Segoe UI\", Roboto, \"Helvetica Neue\", \"Noto Sans\", \"Liberation Sans\", Arial, sans-serif, \"Apple Color Emoji\", \"Segoe UI Emoji\", \"Segoe UI Symbol\", \"Noto Color Emoji\"; font-size: 16px; background-color: rgb(255, 255, 255);\">Confirmed return flight tickets, which are mandatory for processing.</span>', 1, '', '', ''),
(226, 'United Kingdom', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<div>4. Air ticket<br>5. Covering letter from applicant<br>6. Bank statement&nbsp;</div><div>7. Income tax returns<br>8. Itinerary<br>9. Hotel vocuher&nbsp;<br><br></div>', 1, '', '', ''),
(227, 'United States', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<div>2. Old passport<br>3. Photo<br>4. Bank statement</div><div>5. Income tax returns<br>6. Itineanry&nbsp;</div>', 1, '', '', ''),
(228, 'Uruguay', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<div>2. Old passport<br>3. Photo<br>4. Air ticket<br>5. Credit card</div><div>6. Medical report<br>7. Bank statement</div><div>8. Income tax returns&nbsp;<br>9. Itinerary&nbsp;</div>', 1, '', '', ''),
(229, 'Uzbekistan', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<div>2. Photo<br>3. Air ticket<br>4. Hotel voucher</div>', 1, '', '', ''),
(230, 'Vanuatu', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<div>2. Photo<br>3. Air ticket<br>4. Hotel vocuher</div>', 1, '', '', ''),
(231, 'Venezuela', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<br>4. Air ticket<br>5. Medical report<br>6. Bank statement&nbsp;', 1, '', '', ''),
(232, 'Vietnam', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div><ol><li><b>Passport:</b> Valid for at least 6 months from date of entry.</li><li><b>e-Visa Application:</b> Apply online at https://evisa.xuatnhapcanh.gov.vn.</li><li><b>Passport-size Photo:</b> Recent (white background, no glasses).</li><li><b>Scanned Passport Page:</b> JPEG or PNG format.</li><li><b>Travel Itinerary:</b> Entry and exit dates, airport/land/sea port details.</li><li><b>Payment of Visa Fee:</b> USD 25 (single entry) or USD 50 (multiple entry), paid online.</li><li><b>e-Visa Approval Letter:</b> Must be printed and shown at immigration.</li></ol></div><div><br></div><div><i \\\\\\\\\\\\trebuchet\\\\?\";\"=\"\" segoe=\"\" ui\",=\"\" roboto,=\"\" \"helvetica=\"\" neue\",=\"\" \"noto=\"\" sans\",=\"\" \"liberation=\"\" arial,=\"\" sans-serif,=\"\" \"apple=\"\" color=\"\" emoji\",=\"\" \"segoe=\"\" ui=\"\" symbol\",=\"\" emoji\";=\"\" font-size:=\"\" 16px;=\"\" background-color:=\"\" rgb(255,=\"\" 255,=\"\" 255);\"=\"\" style=\"box-sizing: border-box; color: rgb(33, 37, 41);\"><span style=\"box-sizing: border-box; font-weight: bolder;\">Additional Requirements for Indian Citizens</span></i></div><div><span \\\\\\\\\\\\trebuchet\\\\?\";\"=\"\" segoe=\"\" ui\",=\"\" roboto,=\"\" \"helvetica=\"\" neue\",=\"\" \"noto=\"\" sans\",=\"\" \"liberation=\"\" arial,=\"\" sans-serif,=\"\" \"apple=\"\" color=\"\" emoji\",=\"\" \"segoe=\"\" ui=\"\" symbol\",=\"\" emoji\";=\"\" font-size:=\"\" 16px;=\"\" background-color:=\"\" rgb(255,=\"\" 255,=\"\" 255);\"=\"\" style=\"box-sizing: border-box; color: rgb(33, 37, 41);\"><i style=\"box-sizing: border-box;\">If you\'re an Indian passport holder, additional documents may include:</i></span></div><div><ol><li>Indian citizens are eligible for Vietnam e-Visa.</li><li>Processing time: ~3 working days.</li><li>Only enter/exit through listed ports specified in the e-Visa.</li></ol></div>', 1, '', '', ''),
(233, 'Virgin Islands', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Hold a passport valid for at least six months beyond your date of country exit and with one blank visa page</div><div>2. Hold proof of onward and return flights</div><div>3. Hold all documents required for the next destination</div><div>4. Hold documents showing proof of travel purpose (e.g. business cover or support letter, conference registrations, etc.)</div><div>5. Hold proof of sufficient funds relative to your intended length of stay</div><div>6. It is recommended that you confirm with your airline that boarding will be permitted without a visa</div>', 1, '', '', ''),
(234, 'Wallis And Futuna', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Original passport with at least 6-month validity.</div><div>2. A scanned copy of passport bio page.</div><div>3. Online visa application forms.</div><div>4. 2 Recent passport-size photos: 35 X 45 mm, white background Matt finish, 80% face size.</div><div>5. Return ticket.</div><div>6. Previous Yemen visa - if applicable.</div><div>7. Original saving bank statements last 6 months updated with a healthy balance.</div><div>8. Enough blank pages in your passport to fit the required entry visa.</div><div>9. Bank Statement.&nbsp; Copies of bank statements from the past 3 months.</div><div>10. Confirmation of round-trip airline ticket or airline ticket to another destination.</div><div>11. Medical travel insurance (Schengen). with a minimum coverage of â‚¬30,000 and validity for all Schengen states.</div><div>12. Employment Letter. A letter from your employer/school (on business letterhead, with contact details), stating that a leave of absence has been granted and that you will be returning to your current job. If you are self-employed, include a copy of your business license and tax return. If you are retired please submit proof of your retirement fund.</div><div>13. Pay Stubs. Copies of 3 most recent pay stubs.</div><div>14. Hotel Reservations. Copy of the Hotel Reservations.</div><div>15. Personal Invitation. If visiting friends or family, you must provide letter of invitation with the contact information of the host and visitor,&nbsp;</div><div>purpose and duration of the visit, confirmation of accommodation including the address, signature and date.&nbsp;</div><div>You will also need to provide proof of the host\\\'s status in Wallis Futuna Islands ie.&nbsp;</div><div>copy of their Wallis Futuna Islands passport\\\'s information page, or, if they are not a citizen of Wallis Futuna Islands,&nbsp;</div><div>copies of their Wallis Futuna Islands residence permit and their national passport\\\'s information pages.</div>', 1, '', '', ''),
(235, 'Western Sahara', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '<div>1. Visa Application Form</div><div>2. Passport Photo</div><div>3. Passport</div><div>4. Passport Copy</div><div>5. Residency Proof</div><div>6. Hotel Bookings(Hotel Itinerary)</div><div>7. Flight Bookings</div><div>8. Travel Insurance</div><div>9. Current Details</div><div>10. Invitation Letter</div><div><br></div>', 1, '', '', ''),
(236, 'Yemen', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Old passport<br>3. Photo<br>4. Air ticket<br>5. Approval from ministry&nbsp;', 1, '', '', ''),
(237, 'Zambia', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<div>2. Photo<br>3. Air ticket<br>4. Yellow fever vaccination</div>', 1, '', '', ''),
(238, 'Zimbabwe', 'Tourist Visa', 0.00, 0.00, '30 Days', '', '', '1. Passport<br>2. Photo<br>3. Air ticket', 1, '', '', ''),
(239, 'Algeria', 'Student Visa', 3000.00, 400.00, '2days', '../../uploads//Visa_document_required//2022//Jan//28//1643362222/cache_data.txt', '../../uploads//Visa_document_required//2022//Jan//28//1643362178/Way Explorers_Package&amp;Group tourQuotation.pdf', 'dghd', 1, '', '', ''),
(240, 'Afghanistan', 'Multi-Entry Long Term Visa: 90 Days', 3000.00, 200.00, '3days', '../../uploads//Visa_document_required//2023//Feb//08//1675856789/text1.txt', '../../uploads//Visa_document_required//2023//Feb//08//1675856793/text2.txt', 'ok', 1, '../../uploads//Visa_document_required//2023//Feb//08//1675856797/text3.txt', '../../uploads//Visa_document_required//2023//Feb//08//1675856800/text4.txt', '../../uploads//Visa_document_required//2023//Feb//08//1675856804/text5.txt');

-- --------------------------------------------------------

--
-- Table structure for table `visa_master`
--

CREATE TABLE `visa_master` (
  `visa_id` int(11) NOT NULL,
  `customer_id` int(11) NOT NULL,
  `branch_admin_id` int(11) NOT NULL,
  `financial_year_id` int(11) NOT NULL,
  `visa_issue_amount` decimal(50,2) NOT NULL,
  `service_charge` decimal(50,2) NOT NULL,
  `service_tax_subtotal` varchar(500) NOT NULL,
  `due_date` date NOT NULL,
  `visa_total_cost` decimal(50,2) NOT NULL,
  `cancel_amount` decimal(50,2) NOT NULL,
  `total_refund_amount` decimal(50,2) NOT NULL,
  `markup` decimal(50,2) NOT NULL,
  `markup_tax` varchar(500) NOT NULL,
  `reflections` text NOT NULL,
  `roundoff` varchar(10) NOT NULL,
  `created_at` date NOT NULL,
  `emp_id` int(11) NOT NULL,
  `service_show` decimal(50,2) NOT NULL,
  `markup_show` decimal(50,2) NOT NULL,
  `bsm_values` text NOT NULL,
  `currency_code` int(11) NOT NULL,
  `invoice_pr_id` int(11) NOT NULL,
  `cancel_flag` int(11) NOT NULL,
  `delete_status` int(11) NOT NULL,
  `tax_value` varchar(50) NOT NULL,
  `tax_amount` varchar(50) NOT NULL,
  `cancel_amount_exc` decimal(50,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `visa_master_entries`
--

CREATE TABLE `visa_master_entries` (
  `entry_id` int(11) NOT NULL,
  `visa_id` int(11) NOT NULL,
  `honorific` varchar(100) NOT NULL,
  `first_name` varchar(200) NOT NULL,
  `middle_name` varchar(200) NOT NULL,
  `last_name` varchar(200) NOT NULL,
  `birth_date` date NOT NULL,
  `adolescence` varchar(100) NOT NULL,
  `visa_country_name` varchar(200) NOT NULL,
  `visa_type` varchar(200) NOT NULL,
  `passport_id` varchar(200) NOT NULL,
  `issue_date` date NOT NULL,
  `expiry_date` date NOT NULL,
  `nationality` varchar(200) NOT NULL,
  `received_documents` text NOT NULL,
  `status` varchar(100) NOT NULL,
  `appointment_date` date NOT NULL,
  `passport_no` varchar(300) NOT NULL,
  `passport_issue_date` date NOT NULL,
  `passport_expiry_date` date NOT NULL,
  `id_proof_url` text NOT NULL,
  `pan_card_url` text NOT NULL,
  `pan_card_url3` text NOT NULL,
  `pan_card_url4` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `visa_payment_master`
--

CREATE TABLE `visa_payment_master` (
  `payment_id` int(11) NOT NULL,
  `visa_id` int(11) NOT NULL,
  `branch_admin_id` int(11) NOT NULL,
  `financial_year_id` int(11) NOT NULL,
  `payment_date` date NOT NULL,
  `payment_amount` decimal(50,2) NOT NULL,
  `payment_mode` varchar(200) NOT NULL,
  `bank_name` varchar(300) NOT NULL,
  `transaction_id` varchar(400) NOT NULL,
  `bank_id` int(11) NOT NULL,
  `clearance_status` varchar(100) NOT NULL,
  `credit_charges` decimal(50,2) NOT NULL,
  `credit_card_details` varchar(200) NOT NULL,
  `status` varchar(10) NOT NULL,
  `delete_status` int(11) NOT NULL,
  `currency_code` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `visa_refund_entries`
--

CREATE TABLE `visa_refund_entries` (
  `id` int(11) NOT NULL,
  `refund_id` int(11) NOT NULL,
  `entry_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `visa_refund_master`
--

CREATE TABLE `visa_refund_master` (
  `refund_id` int(11) NOT NULL,
  `visa_id` int(11) NOT NULL,
  `financial_year_id` int(11) NOT NULL,
  `refund_amount` decimal(50,2) NOT NULL,
  `refund_date` date NOT NULL,
  `refund_mode` varchar(200) NOT NULL,
  `bank_name` varchar(300) NOT NULL,
  `transaction_id` varchar(300) NOT NULL,
  `clearance_status` varchar(100) NOT NULL,
  `bank_id` int(11) NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `visa_status_entries`
--

CREATE TABLE `visa_status_entries` (
  `id` int(11) NOT NULL,
  `booking_type` varchar(300) NOT NULL,
  `booking_id` int(11) NOT NULL,
  `doc_status` varchar(300) NOT NULL,
  `traveler_id` int(11) NOT NULL,
  `comment` text NOT NULL,
  `created_at` datetime NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `visa_type_master`
--

CREATE TABLE `visa_type_master` (
  `visa_type_id` int(11) NOT NULL,
  `visa_type` varchar(300) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `visa_type_master`
--

INSERT INTO `visa_type_master` (`visa_type_id`, `visa_type`) VALUES
(1, 'Tourist Visa'),
(2, 'Business Visa'),
(3, 'Student Visa'),
(4, 'Exchange visitor Visa'),
(5, 'Transit Visa'),
(6, '30 Days Tourist Visa'),
(7, '96 Hour Transit Visa'),
(8, '90 Day Visit Visa'),
(9, 'Single Entry Long Term Visa: 90 Days'),
(10, 'Multi-Entry Long Term Visa: 90 Days'),
(11, 'Multi-Entry Short Term Visa: 30 Days');

-- --------------------------------------------------------

--
-- Table structure for table `visa_vendor`
--

CREATE TABLE `visa_vendor` (
  `vendor_id` int(11) NOT NULL,
  `vendor_name` varchar(300) NOT NULL,
  `email_id` text NOT NULL,
  `contact_person_name` varchar(200) NOT NULL,
  `immergency_contact_no` varchar(200) NOT NULL,
  `mobile_no` text NOT NULL,
  `landline_no` varchar(200) NOT NULL,
  `address` text NOT NULL,
  `website` varchar(200) NOT NULL,
  `opening_balance` decimal(50,2) NOT NULL,
  `bank_name` varchar(200) NOT NULL,
  `account_name` varchar(200) NOT NULL,
  `account_no` varchar(200) NOT NULL,
  `branch` varchar(200) NOT NULL,
  `ifsc_code` varchar(200) NOT NULL,
  `active_flag` varchar(100) NOT NULL,
  `service_tax_no` varchar(200) NOT NULL,
  `created_at` datetime NOT NULL,
  `city_id` int(11) NOT NULL,
  `state_id` int(11) NOT NULL,
  `side` varchar(6) NOT NULL,
  `pan_no` varchar(200) NOT NULL,
  `as_of_date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `references_master`
--
ALTER TABLE `references_master`
  ADD PRIMARY KEY (`reference_id`);

--
-- Indexes for table `refund_tour_estimate`
--
ALTER TABLE `refund_tour_estimate`
  ADD PRIMARY KEY (`estimate_id`);

--
-- Indexes for table `refund_traveler_cancelation`
--
ALTER TABLE `refund_traveler_cancelation`
  ADD PRIMARY KEY (`refund_id`);

--
-- Indexes for table `refund_traveler_estimate`
--
ALTER TABLE `refund_traveler_estimate`
  ADD PRIMARY KEY (`estimate_id`);

--
-- Indexes for table `remainder_status`
--
ALTER TABLE `remainder_status`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `roles`
--
ALTER TABLE `roles`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `room_category_master`
--
ALTER TABLE `room_category_master`
  ADD PRIMARY KEY (`entry_id`);

--
-- Indexes for table `sac_master`
--
ALTER TABLE `sac_master`
  ADD PRIMARY KEY (`sac_id`);

--
-- Indexes for table `sales_projection`
--
ALTER TABLE `sales_projection`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `service_duration_master`
--
ALTER TABLE `service_duration_master`
  ADD PRIMARY KEY (`entry_id`);

--
-- Indexes for table `sms_email_id`
--
ALTER TABLE `sms_email_id`
  ADD PRIMARY KEY (`email_id_id`);

--
-- Indexes for table `sms_group_entries`
--
ALTER TABLE `sms_group_entries`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `sms_mobile_no`
--
ALTER TABLE `sms_mobile_no`
  ADD PRIMARY KEY (`mobile_no_id`);

--
-- Indexes for table `state_master`
--
ALTER TABLE `state_master`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `subgroup_master`
--
ALTER TABLE `subgroup_master`
  ADD PRIMARY KEY (`subgroup_id`);

--
-- Indexes for table `supplier_packages`
--
ALTER TABLE `supplier_packages`
  ADD PRIMARY KEY (`package_id`);

--
-- Indexes for table `tasks_master`
--
ALTER TABLE `tasks_master`
  ADD PRIMARY KEY (`task_id`);

--
-- Indexes for table `tax_master`
--
ALTER TABLE `tax_master`
  ADD PRIMARY KEY (`entry_id`);

--
-- Indexes for table `tax_master_rules`
--
ALTER TABLE `tax_master_rules`
  ADD PRIMARY KEY (`rule_id`);

--
-- Indexes for table `tcs_master`
--
ALTER TABLE `tcs_master`
  ADD PRIMARY KEY (`entry_id`);

--
-- Indexes for table `terms_and_conditions`
--
ALTER TABLE `terms_and_conditions`
  ADD PRIMARY KEY (`terms_and_conditions_id`);

--
-- Indexes for table `ticket_master`
--
ALTER TABLE `ticket_master`
  ADD PRIMARY KEY (`ticket_id`);

--
-- Indexes for table `ticket_master_entries`
--
ALTER TABLE `ticket_master_entries`
  ADD PRIMARY KEY (`entry_id`);

--
-- Indexes for table `ticket_master_entries_airfile`
--
ALTER TABLE `ticket_master_entries_airfile`
  ADD PRIMARY KEY (`entry_id`);

--
-- Indexes for table `ticket_payment_master`
--
ALTER TABLE `ticket_payment_master`
  ADD PRIMARY KEY (`payment_id`);

--
-- Indexes for table `ticket_trip_entries`
--
ALTER TABLE `ticket_trip_entries`
  ADD PRIMARY KEY (`entry_id`);

--
-- Indexes for table `tourwise_traveler_details`
--
ALTER TABLE `tourwise_traveler_details`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `tour_groups`
--
ALTER TABLE `tour_groups`
  ADD PRIMARY KEY (`group_id`);

--
-- Indexes for table `tour_master`
--
ALTER TABLE `tour_master`
  ADD PRIMARY KEY (`tour_id`);

--
-- Indexes for table `tour_theme`
--
ALTER TABLE `tour_theme`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `to_do_entries`
--
ALTER TABLE `to_do_entries`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `train_ticket_master`
--
ALTER TABLE `train_ticket_master`
  ADD PRIMARY KEY (`train_ticket_id`);

--
-- Indexes for table `train_ticket_master_entries`
--
ALTER TABLE `train_ticket_master_entries`
  ADD PRIMARY KEY (`entry_id`);

--
-- Indexes for table `train_ticket_payment_master`
--
ALTER TABLE `train_ticket_payment_master`
  ADD PRIMARY KEY (`payment_id`);

--
-- Indexes for table `travelers_details`
--
ALTER TABLE `travelers_details`
  ADD PRIMARY KEY (`traveler_id`);

--
-- Indexes for table `updated_entries_log`
--
ALTER TABLE `updated_entries_log`
  ADD PRIMARY KEY (`entry_id`);

--
-- Indexes for table `user_assigned_roles`
--
ALTER TABLE `user_assigned_roles`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `vendor_estimate`
--
ALTER TABLE `vendor_estimate`
  ADD PRIMARY KEY (`estimate_id`);

--
-- Indexes for table `vendor_payment_master`
--
ALTER TABLE `vendor_payment_master`
  ADD PRIMARY KEY (`payment_id`);

--
-- Indexes for table `vendor_reply_master`
--
ALTER TABLE `vendor_reply_master`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `vendor_request_master`
--
ALTER TABLE `vendor_request_master`
  ADD PRIMARY KEY (`request_id`);

--
-- Indexes for table `vendor_type_master`
--
ALTER TABLE `vendor_type_master`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `video_itinerary_master`
--
ALTER TABLE `video_itinerary_master`
  ADD PRIMARY KEY (`entry_id`);

--
-- Indexes for table `visa_crm_master`
--
ALTER TABLE `visa_crm_master`
  ADD PRIMARY KEY (`entry_id`);

--
-- Indexes for table `visa_master`
--
ALTER TABLE `visa_master`
  ADD PRIMARY KEY (`visa_id`);

--
-- Indexes for table `visa_master_entries`
--
ALTER TABLE `visa_master_entries`
  ADD PRIMARY KEY (`entry_id`);

--
-- Indexes for table `visa_payment_master`
--
ALTER TABLE `visa_payment_master`
  ADD PRIMARY KEY (`payment_id`);

--
-- Indexes for table `visa_type_master`
--
ALTER TABLE `visa_type_master`
  ADD PRIMARY KEY (`visa_type_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
