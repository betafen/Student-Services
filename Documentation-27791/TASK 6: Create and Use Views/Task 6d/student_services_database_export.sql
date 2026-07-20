-- phpMyAdmin SQL Dump
-- version 5.2.1deb3
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Jul 20, 2026 at 06:40 AM
-- Server version: 10.11.14-MariaDB-0ubuntu0.24.04.1
-- PHP Version: 8.3.6

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `student_services`
--

-- --------------------------------------------------------

--
-- Table structure for table `Assessments`
--

DROP TABLE IF EXISTS `Assessments`;
CREATE TABLE `Assessments` (
  `assessment_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `subject_id` int(11) NOT NULL,
  `term` int(11) NOT NULL,
  `academic_year` varchar(10) NOT NULL,
  `cat1_score` decimal(4,1) DEFAULT NULL,
  `cat2_score` decimal(4,1) DEFAULT NULL,
  `exam_score` decimal(4,1) DEFAULT NULL,
  `attendance_pct` decimal(5,2) DEFAULT NULL
) ;

--
-- Dumping data for table `Assessments`
--

INSERT INTO `Assessments` (`assessment_id`, `student_id`, `subject_id`, `term`, `academic_year`, `cat1_score`, `cat2_score`, `exam_score`, `attendance_pct`) VALUES
(1, 1, 1, 1, '2024/2025', 18.0, 16.5, 52.0, 88.00),
(2, 1, 2, 1, '2024/2025', 15.0, 17.0, 45.0, 78.00),
(3, 1, 3, 1, '2024/2025', 19.0, 18.0, 55.0, 92.00),
(4, 2, 1, 1, '2024/2025', 14.0, 13.5, 40.0, 76.00),
(5, 2, 2, 1, '2024/2025', 16.0, 15.0, 48.0, 80.00),
(6, 3, 1, 1, '2024/2025', 12.0, 11.0, 35.0, 70.00),
(7, 4, 1, 1, '2024/2025', 17.0, 18.0, 50.0, 90.00),
(8, 5, 1, 1, '2024/2025', 20.0, 19.0, 58.0, 95.00),
(9, 5, 3, 1, '2024/2025', 18.0, 17.0, 54.0, 88.00),
(10, 6, 8, 1, '2024/2025', 15.0, 14.0, 42.0, 82.00),
(11, 7, 1, 1, '2024/2025', 13.0, 12.0, 38.0, 75.00),
(12, 9, 10, 1, '2024/2025', 16.0, 17.0, 46.0, 85.00),
(13, 10, 10, 1, '2024/2025', 18.0, 19.0, 53.0, 91.00);

-- --------------------------------------------------------

--
-- Table structure for table `Attachments`
--

DROP TABLE IF EXISTS `Attachments`;
CREATE TABLE `Attachments` (
  `attachment_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `firm_id` int(11) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `attachment_type` varchar(20) NOT NULL,
  `status` varchar(20) NOT NULL DEFAULT 'ongoing'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Attachments`
--

INSERT INTO `Attachments` (`attachment_id`, `student_id`, `firm_id`, `start_date`, `end_date`, `attachment_type`, `status`) VALUES
(1, 4, 1, '2024-09-01', '2025-02-28', 'attachment', 'ongoing'),
(2, 11, 2, '2024-09-01', '2025-02-28', 'attachment', 'ongoing'),
(3, 8, 3, '2023-09-01', '2024-02-28', 'internship', 'completed'),
(4, 5, 4, '2024-09-01', '2025-02-28', 'attachment', 'ongoing'),
(5, 4, 5, '2023-03-01', '2023-08-31', 'attachment', 'completed'),
(6, 11, 6, '2023-03-01', '2023-08-31', 'attachment', 'completed'),
(7, 8, 7, '2022-09-01', '2023-02-28', 'internship', 'completed'),
(8, 5, 8, '2023-09-01', '2024-02-28', 'attachment', 'completed'),
(9, 4, 9, '2022-03-01', '2022-08-31', 'attachment', 'completed'),
(10, 11, 10, '2022-09-01', '2023-02-28', 'attachment', 'completed');

-- --------------------------------------------------------

--
-- Table structure for table `Classes`
--

DROP TABLE IF EXISTS `Classes`;
CREATE TABLE `Classes` (
  `class_id` int(11) NOT NULL,
  `class_name` varchar(50) NOT NULL,
  `intake_year` year(4) NOT NULL,
  `intake_month` varchar(15) NOT NULL,
  `course_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Classes`
--

INSERT INTO `Classes` (`class_id`, `class_name`, `intake_year`, `intake_month`, `course_id`) VALUES
(1, 'DCS-2024-JAN', '2024', 'January', 1),
(2, 'DCS-2024-SEP', '2024', 'September', 1),
(3, 'CCS-2024-JAN', '2024', 'January', 2),
(4, 'ACR-2024-JAN', '2024', 'January', 3),
(5, 'DBM-2024-JAN', '2024', 'January', 4),
(6, 'DCS-2025-JAN', '2025', 'January', 1),
(7, 'CCS-2025-SEP', '2025', 'September', 2),
(8, 'DBM-2025-JAN', '2025', 'January', 4),
(9, 'CAC-2024-SEP', '2024', 'September', 5),
(10, 'DIT-2024-JAN', '2024', 'January', 10);

-- --------------------------------------------------------

--
-- Table structure for table `ClubMemberships`
--

DROP TABLE IF EXISTS `ClubMemberships`;
CREATE TABLE `ClubMemberships` (
  `membership_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `club_id` int(11) NOT NULL,
  `year_joined` year(4) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `ClubMemberships`
--

INSERT INTO `ClubMemberships` (`membership_id`, `student_id`, `club_id`, `year_joined`) VALUES
(1, 1, 1, '2024'),
(4, 1, 2, '2024'),
(2, 2, 1, '2024'),
(9, 2, 4, '2024'),
(3, 3, 1, '2024'),
(8, 3, 3, '2024'),
(5, 4, 2, '2024'),
(6, 5, 3, '2024'),
(10, 6, 4, '2024'),
(7, 7, 3, '2024'),
(11, 9, 4, '2024'),
(12, 10, 1, '2024'),
(13, 11, 2, '2024'),
(14, 12, 3, '2024');

-- --------------------------------------------------------

--
-- Table structure for table `Clubs`
--

DROP TABLE IF EXISTS `Clubs`;
CREATE TABLE `Clubs` (
  `club_id` int(11) NOT NULL,
  `club_name` varchar(100) NOT NULL,
  `patron_id` int(11) DEFAULT NULL,
  `chairperson_id` int(11) DEFAULT NULL,
  `founding_year` year(4) DEFAULT NULL,
  `active` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Clubs`
--

INSERT INTO `Clubs` (`club_id`, `club_name`, `patron_id`, `chairperson_id`, `founding_year`, `active`) VALUES
(1, 'Programming Club', 1, 4, '2020', 1),
(2, 'Debate Club', 2, 2, '2019', 1),
(3, 'Football Club', 5, 3, '2018', 1),
(4, 'Music Club', 6, 5, '2021', 1),
(5, 'Environmental Club', 4, NULL, '2022', 0),
(6, 'Chess Club', 3, NULL, '2020', 0),
(7, 'Drama Club', 7, 6, '2021', 0),
(8, 'Science Club', 8, 7, '2022', 0),
(9, 'Entrepreneurship Club', 9, 9, '2023', 0),
(10, 'Sports Club', 10, 10, '2019', 0);

-- --------------------------------------------------------

--
-- Table structure for table `Courses`
--

DROP TABLE IF EXISTS `Courses`;
CREATE TABLE `Courses` (
  `course_id` int(11) NOT NULL,
  `course_name` varchar(150) NOT NULL,
  `course_type` enum('diploma','certificate','artisan') NOT NULL,
  `department_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Courses`
--

INSERT INTO `Courses` (`course_id`, `course_name`, `course_type`, `department_id`) VALUES
(1, 'Diploma in Computer Science', 'diploma', 6),
(2, 'Certificate in Computer Science', 'certificate', 6),
(3, 'Artisan in Computer Repair', 'artisan', 6),
(4, 'Diploma in Business Management', 'diploma', 7),
(5, 'Certificate in Accounting', 'certificate', 7),
(6, 'Diploma in Electrical Engineering', 'diploma', 8),
(7, 'Certificate in Electrical Installation', 'certificate', 8),
(8, 'Diploma in Civil Engineering', 'diploma', 9),
(9, 'Certificate in Fashion Design', 'certificate', 10),
(10, 'Diploma in Information Technology', 'diploma', 6);

-- --------------------------------------------------------

--
-- Table structure for table `Departments`
--

DROP TABLE IF EXISTS `Departments`;
CREATE TABLE `Departments` (
  `department_id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `location` varchar(50) NOT NULL,
  `head_of_dept` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Departments`
--

INSERT INTO `Departments` (`department_id`, `name`, `location`, `head_of_dept`) VALUES
(6, 'Computer Science', 'Block A', 'Mr. Kamau'),
(7, 'Business Studies', 'Block B', 'Ms. Wanjiku'),
(8, 'Electrical Engineering', 'Block C', 'Mr. Otieno'),
(9, 'Civil Engineering', 'Block D', 'Ms. Achieng'),
(10, 'Fashion and Design', 'Block E', 'Mrs. Njeri'),
(11, 'Information Technology', 'Block F', 'Mr. Mutua'),
(12, 'Hospitality Management', 'Block G', 'Ms. Auma'),
(13, 'Automotive Engineering', 'Block H', 'Mr. Kipchoge'),
(14, 'Applied Sciences', 'Block I', 'Dr. Waweru'),
(15, 'Media and Communication', 'Block J', 'Ms. Adhiambo');

-- --------------------------------------------------------

--
-- Table structure for table `Fees`
--

DROP TABLE IF EXISTS `Fees`;
CREATE TABLE `Fees` (
  `fee_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `amount_billed` decimal(10,2) NOT NULL,
  `amount_paid` decimal(10,2) NOT NULL DEFAULT 0.00,
  `term` int(11) NOT NULL,
  `academic_year` varchar(10) NOT NULL,
  `payment_date` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Fees`
--

INSERT INTO `Fees` (`fee_id`, `student_id`, `amount_billed`, `amount_paid`, `term`, `academic_year`, `payment_date`) VALUES
(1, 1, 45000.00, 45000.00, 1, '2024/2025', '2024-01-15'),
(2, 2, 45000.00, 30000.00, 1, '2024/2025', '2024-01-20'),
(3, 3, 45000.00, 45000.00, 1, '2024/2025', '2024-01-10'),
(4, 4, 45000.00, 20000.00, 1, '2024/2025', '2024-01-18'),
(5, 5, 45000.00, 45000.00, 1, '2024/2025', '2024-01-12'),
(6, 6, 38000.00, 38000.00, 1, '2024/2025', '2024-01-14'),
(7, 7, 30000.00, 10000.00, 1, '2024/2025', '2024-01-16'),
(8, 8, 38000.00, 38000.00, 1, '2024/2025', '2024-01-11'),
(9, 9, 45000.00, 45000.00, 1, '2024/2025', '2024-01-09'),
(10, 10, 45000.00, 45000.00, 1, '2024/2025', '2024-01-13'),
(11, 11, 45000.00, 45000.00, 1, '2024/2025', '2024-01-08'),
(12, 12, 38000.00, 25000.00, 1, '2024/2025', '2024-01-17');

-- --------------------------------------------------------

--
-- Table structure for table `Firms`
--

DROP TABLE IF EXISTS `Firms`;
CREATE TABLE `Firms` (
  `firm_id` int(11) NOT NULL,
  `firm_name` varchar(150) NOT NULL,
  `location` varchar(100) NOT NULL,
  `contact_person` varchar(100) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Firms`
--

INSERT INTO `Firms` (`firm_id`, `firm_name`, `location`, `contact_person`, `phone`, `email`) VALUES
(1, 'Safaricom PLC', 'Nairobi', 'Mr. Gitonga', '0720000001', 'hr@safaricom.co.ke'),
(2, 'Kenya Power', 'Nairobi', 'Ms. Adhiambo', '0720000002', 'hr@kplc.co.ke'),
(3, 'Equity Bank', 'Nairobi', 'Mr. Mwenda', '0720000003', 'hr@equitybank.co.ke'),
(4, 'Nation Media Group', 'Nairobi', 'Ms. Kamau', '0720000004', 'hr@nmg.co.ke'),
(5, 'Kenya Airways', 'Nairobi', 'Mr. Odhiambo', '0720000005', 'hr@kenya-airways.com'),
(6, 'KCB Bank', 'Nairobi', 'Ms. Wanjiru', '0720000006', 'hr@kcbgroup.com'),
(7, 'Cooperative Bank', 'Nairobi', 'Mr. Njoroge', '0720000007', 'hr@co-opbank.co.ke'),
(8, 'Kenya Revenue Authority', 'Nairobi', 'Ms. Achieng', '0720000008', 'hr@kra.go.ke'),
(9, 'Kenya Broadcasting Corporation', 'Nairobi', 'Mr. Otieno', '0720000009', 'hr@kbc.co.ke'),
(10, 'East African Breweries', 'Nairobi', 'Ms. Muthoni', '0720000010', 'hr@eabl.com');

-- --------------------------------------------------------

--
-- Table structure for table `HostelAllocations`
--

DROP TABLE IF EXISTS `HostelAllocations`;
CREATE TABLE `HostelAllocations` (
  `allocation_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `room_id` int(11) NOT NULL,
  `term` int(11) NOT NULL,
  `academic_year` varchar(10) NOT NULL,
  `payment_confirmed` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `HostelAllocations`
--

INSERT INTO `HostelAllocations` (`allocation_id`, `student_id`, `room_id`, `term`, `academic_year`, `payment_confirmed`) VALUES
(1, 1, 1, 1, '2024/2025', 1),
(2, 3, 2, 1, '2024/2025', 1),
(3, 5, 3, 1, '2024/2025', 1),
(4, 2, 4, 1, '2024/2025', 1),
(5, 6, 5, 1, '2024/2025', 1),
(6, 7, 7, 1, '2024/2025', 1),
(7, 9, 8, 1, '2024/2025', 1),
(8, 10, 9, 1, '2024/2025', 0),
(9, 12, 6, 1, '2024/2025', 1),
(10, 8, 10, 1, '2024/2025', 1);

-- --------------------------------------------------------

--
-- Table structure for table `HostelRooms`
--

DROP TABLE IF EXISTS `HostelRooms`;
CREATE TABLE `HostelRooms` (
  `room_id` int(11) NOT NULL,
  `hostel_id` int(11) NOT NULL,
  `room_number` varchar(10) NOT NULL,
  `capacity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `HostelRooms`
--

INSERT INTO `HostelRooms` (`room_id`, `hostel_id`, `room_number`, `capacity`) VALUES
(1, 1, '101', 2),
(2, 1, '102', 2),
(3, 1, '103', 3),
(4, 2, '201', 2),
(5, 2, '202', 2),
(6, 2, '203', 3),
(7, 3, '301', 2),
(8, 3, '302', 4),
(9, 4, '401', 2),
(10, 4, '402', 3);

-- --------------------------------------------------------

--
-- Table structure for table `Hostels`
--

DROP TABLE IF EXISTS `Hostels`;
CREATE TABLE `Hostels` (
  `hostel_id` int(11) NOT NULL,
  `hostel_name` varchar(100) NOT NULL,
  `gender_type` varchar(10) NOT NULL
) ;

--
-- Dumping data for table `Hostels`
--

INSERT INTO `Hostels` (`hostel_id`, `hostel_name`, `gender_type`) VALUES
(1, 'Sunrise Hostel', 'Male'),
(2, 'Maendeleo Hostel', 'Female'),
(3, 'Unity Hostel', 'Mixed'),
(4, 'Tumaini Hostel', 'Male'),
(5, 'Amani Hostel', 'Female'),
(6, 'Furaha Hostel', 'Mixed'),
(7, 'Imara Hostel', 'Male'),
(8, 'Neema Hostel', 'Female'),
(9, 'Pamoja Hostel', 'Mixed'),
(10, 'Nguvu Hostel', 'Male');

-- --------------------------------------------------------

--
-- Table structure for table `Lecturers`
--

DROP TABLE IF EXISTS `Lecturers`;
CREATE TABLE `Lecturers` (
  `lecturer_id` int(11) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `specialty` varchar(100) NOT NULL,
  `has_extra_role` tinyint(1) NOT NULL DEFAULT 0,
  `department_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Lecturers`
--

INSERT INTO `Lecturers` (`lecturer_id`, `first_name`, `last_name`, `email`, `phone`, `specialty`, `has_extra_role`, `department_id`) VALUES
(1, 'James', 'Mwangi', 'j.mwangi@pcktti.ac.ke', '0712345678', 'Programming', 0, 6),
(2, 'Alice', 'Wambui', 'a.wambui@pcktti.ac.ke', '0723456789', 'Networking', 1, 6),
(3, 'Peter', 'Odhiambo', 'p.odhiambo@pcktti.ac.ke', '0734567890', 'Databases', 0, 6),
(4, 'Grace', 'Muthoni', 'g.muthoni@pcktti.ac.ke', '0745678901', 'Cybersecurity', 0, 6),
(5, 'Samuel', 'Kariuki', 's.kariuki@pcktti.ac.ke', '0756789012', 'Hardware', 1, 6),
(6, 'Esther', 'Adhiambo', 'e.adhiambo@pcktti.ac.ke', '0767890123', 'Web Development', 0, 6),
(7, 'David', 'Njoroge', 'd.njoroge@pcktti.ac.ke', '0778901234', 'Management', 0, 7),
(8, 'Mary', 'Aoko', 'm.aoko@pcktti.ac.ke', '0789012345', 'Accounting', 0, 7),
(9, 'John', 'Kimani', 'j.kimani@pcktti.ac.ke', '0790123456', 'Electrical Engineering', 1, 8),
(10, 'Faith', 'Wanjiru', 'f.wanjiru@pcktti.ac.ke', '0701234567', 'Civil Engineering', 0, 9);

-- --------------------------------------------------------

--
-- Table structure for table `Modules`
--

DROP TABLE IF EXISTS `Modules`;
CREATE TABLE `Modules` (
  `module_id` int(11) NOT NULL,
  `module_code` varchar(20) NOT NULL,
  `module_name` varchar(150) NOT NULL,
  `module_number` int(11) NOT NULL,
  `course_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `Modules`
--

INSERT INTO `Modules` (`module_id`, `module_code`, `module_name`, `module_number`, `course_id`) VALUES
(1, 'DCS-M1', 'Fundamentals of Computer Science', 1, 1),
(2, 'DCS-M2', 'Intermediate Computer Science', 2, 1),
(3, 'DCS-M3', 'Advanced Computer Science', 3, 1),
(4, 'CCS-M1', 'Core Computing Skills', 1, 2),
(5, 'CCS-M2', 'Applied Computing Skills', 2, 2),
(6, 'ACR-M1', 'Computer Repair Basics', 1, 3),
(7, 'DBM-M1', 'Introduction to Business', 1, 4),
(8, 'DBM-M2', 'Business Operations', 2, 4),
(9, 'DBM-M3', 'Strategic Management', 3, 4),
(10, 'CAC-M1', 'Fundamentals of Accounting', 1, 5);

-- --------------------------------------------------------

--
-- Table structure for table `Students`
--

DROP TABLE IF EXISTS `Students`;
CREATE TABLE `Students` (
  `student_id` int(11) NOT NULL,
  `first_name` varchar(50) NOT NULL,
  `last_name` varchar(50) NOT NULL,
  `date_of_birth` date NOT NULL,
  `gender` varchar(10) NOT NULL,
  `address` varchar(150) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `academic_background` text DEFAULT NULL,
  `enrollment_status` varchar(20) NOT NULL DEFAULT 'in session',
  `class_id` int(11) NOT NULL,
  `nationality` varchar(50) DEFAULT 'Kenyan'
) ;

--
-- Dumping data for table `Students`
--

INSERT INTO `Students` (`student_id`, `first_name`, `last_name`, `date_of_birth`, `gender`, `address`, `phone`, `email`, `academic_background`, `enrollment_status`, `class_id`, `nationality`) VALUES
(1, 'Brian', 'Otieno', '2002-03-15', 'Male', 'Nairobi', '0799000001', 'brian.otieno.updated@gmail.com', 'KCSE 2021', 'in session', 1, 'Kenyan'),
(2, 'Catherine', 'Mwangi', '2001-07-22', 'Female', 'Nakuru', '0712000002', 'c.mwangi@gmail.com', 'KCSE 2020', 'in session', 1, 'Kenyan'),
(3, 'Dennis', 'Kamau', '2003-01-10', 'Male', 'Mombasa', '0712000003', 'd.kamau@gmail.com', 'KCSE 2022', 'in session', 2, 'Kenyan'),
(4, 'Elaine', 'Achieng', '2002-11-05', 'Female', 'Kisumu', '0712000004', 'e.achieng@gmail.com', 'KCSE 2021', 'on attachment', 1, 'Kenyan'),
(5, 'Felix', 'Njuguna', '2001-05-30', 'Male', 'Thika', '0712000005', 'f.njuguna@gmail.com', 'KCSE 2020', 'on attachment', 1, 'Kenyan'),
(6, 'Grace', 'Wanjiku', '2003-09-18', 'Female', 'Eldoret', '0712000006', 'g.wanjiku@gmail.com', 'KCSE 2022', 'in session', 3, 'Kenyan'),
(7, 'Henry', 'Oduya', '2002-02-28', 'Male', 'Nairobi', '0712000007', 'h.oduya@gmail.com', 'KCSE 2021', 'in session', 4, 'Kenyan'),
(8, 'Irene', 'Muthoni', '2001-08-14', 'Female', 'Naivasha', '0712000008', 'i.muthoni@gmail.com', 'KCSE 2020', 'completed', 3, 'Kenyan'),
(9, 'James', 'Opiyo', '2003-04-03', 'Male', 'Nyeri', '0712000009', 'j.opiyo@gmail.com', 'KCSE 2022', 'on attachment', 5, 'Kenyan'),
(10, 'Karen', 'Njeri', '2002-12-25', 'Female', 'Meru', '0712000010', 'k.njeri@gmail.com', 'KCSE 2021', 'in session', 5, 'Kenyan'),
(11, 'Larry', 'Bett', '2001-06-19', 'Male', 'Kericho', '0712000011', 'l.bett@gmail.com', 'KCSE 2020', 'on attachment', 2, 'Kenyan'),
(12, 'Monica', 'Atieno', '2003-03-07', 'Female', 'Siaya', '0712000012', 'm.atieno@gmail.com', 'KCSE 2022', 'in session', 6, 'Kenyan');

-- --------------------------------------------------------

--
-- Table structure for table `Subjects`
--

DROP TABLE IF EXISTS `Subjects`;
CREATE TABLE `Subjects` (
  `subject_id` int(11) NOT NULL,
  `subject_code` varchar(30) NOT NULL,
  `subject_name` varchar(150) NOT NULL,
  `module_id` int(11) NOT NULL,
  `hours_per_week` int(11) NOT NULL
) ;

--
-- Dumping data for table `Subjects`
--

INSERT INTO `Subjects` (`subject_id`, `subject_code`, `subject_name`, `module_id`, `hours_per_week`) VALUES
(1, 'DCS-M1-S01', 'Introduction to Programming', 1, 4),
(2, 'DCS-M1-S02', 'Computer Hardware', 1, 3),
(3, 'DCS-M1-S03', 'Database Management', 1, 4),
(4, 'DCS-M2-S01', 'Web Development', 2, 5),
(5, 'DCS-M2-S02', 'Networking Basics', 2, 3),
(6, 'DCS-M3-S01', 'Cybersecurity', 3, 4),
(7, 'DCS-M3-S02', 'Software Engineering', 3, 4),
(8, 'CCS-M1-S01', 'Office Applications', 4, 3),
(9, 'CCS-M1-S02', 'Basic Programming', 4, 4),
(10, 'DBM-M1-S01', 'Principles of Management', 7, 2);

-- --------------------------------------------------------

--
-- Table structure for table `SupplementaryExams`
--

DROP TABLE IF EXISTS `SupplementaryExams`;
CREATE TABLE `SupplementaryExams` (
  `supp_id` int(11) NOT NULL,
  `student_id` int(11) NOT NULL,
  `subject_id` int(11) NOT NULL,
  `term` int(11) NOT NULL,
  `academic_year` varchar(10) NOT NULL,
  `supp_score` decimal(4,1) DEFAULT NULL,
  `fee_paid` tinyint(1) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `SupplementaryExams`
--

INSERT INTO `SupplementaryExams` (`supp_id`, `student_id`, `subject_id`, `term`, `academic_year`, `supp_score`, `fee_paid`) VALUES
(1, 3, 1, 1, '2024/2025', 38.0, 1),
(2, 7, 1, 1, '2024/2025', 40.0, 1),
(3, 2, 1, 1, '2024/2025', NULL, 0),
(4, 6, 8, 1, '2024/2025', 32.0, 1),
(5, 9, 10, 1, '2024/2025', 45.0, 1),
(6, 10, 10, 1, '2024/2025', NULL, 0),
(7, 1, 2, 1, '2024/2025', 36.0, 1),
(8, 4, 1, 1, '2024/2025', 42.0, 1),
(9, 5, 3, 1, '2024/2025', NULL, 0),
(10, 12, 3, 1, '2024/2025', 39.0, 1);

-- --------------------------------------------------------

--
-- Stand-in structure for view `view_accounts`
-- (See below for the actual view)
--
DROP VIEW IF EXISTS `view_accounts`;
CREATE TABLE `view_accounts` (
`student_id` int(11)
,`student_name` varchar(101)
,`department` varchar(100)
,`course_name` varchar(150)
,`term` int(11)
,`academic_year` varchar(10)
,`amount_billed` decimal(10,2)
,`amount_paid` decimal(10,2)
,`balance` decimal(11,2)
,`payment_date` date
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `view_dean`
-- (See below for the actual view)
--
DROP VIEW IF EXISTS `view_dean`;
CREATE TABLE `view_dean` (
`department` varchar(100)
,`course_name` varchar(150)
,`course_type` enum('diploma','certificate','artisan')
,`class_name` varchar(50)
,`intake_year` year(4)
,`intake_month` varchar(15)
,`enrolled_students` bigint(21)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `view_exam_performance`
-- (See below for the actual view)
--
DROP VIEW IF EXISTS `view_exam_performance`;
CREATE TABLE `view_exam_performance` (
`student_id` int(11)
,`student_name` varchar(101)
,`subject_name` varchar(150)
,`term` int(11)
,`academic_year` varchar(10)
,`cat1_score` decimal(4,1)
,`cat2_score` decimal(4,1)
,`exam_score` decimal(4,1)
,`total_marks` decimal(6,1)
,`attendance_pct` decimal(5,2)
,`supp_score` decimal(4,1)
,`supp_fee_paid` tinyint(1)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `view_hod`
-- (See below for the actual view)
--
DROP VIEW IF EXISTS `view_hod`;
CREATE TABLE `view_hod` (
`department` varchar(100)
,`lecturer` varchar(101)
,`specialty` varchar(100)
,`has_extra_role` tinyint(1)
,`subject_name` varchar(150)
,`class_name` varchar(50)
,`term` int(11)
,`academic_year` varchar(10)
,`hours_allocated` int(11)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `view_lecturer`
-- (See below for the actual view)
--
DROP VIEW IF EXISTS `view_lecturer`;
CREATE TABLE `view_lecturer` (
`lecturer_name` varchar(101)
,`specialty` varchar(100)
,`has_extra_role` tinyint(1)
,`subject_name` varchar(150)
,`hours_per_week` int(11)
,`class_name` varchar(50)
,`term` int(11)
,`academic_year` varchar(10)
,`hours_allocated` int(11)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `view_registrar`
-- (See below for the actual view)
--
DROP VIEW IF EXISTS `view_registrar`;
CREATE TABLE `view_registrar` (
`student_id` int(11)
,`student_name` varchar(101)
,`date_of_birth` date
,`gender` varchar(10)
,`phone` varchar(20)
,`email` varchar(100)
,`enrollment_status` varchar(20)
,`nationality` varchar(50)
,`class_name` varchar(50)
,`course_name` varchar(150)
,`course_type` enum('diploma','certificate','artisan')
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `view_workload`
-- (See below for the actual view)
--
DROP VIEW IF EXISTS `view_workload`;
CREATE TABLE `view_workload` (
`lecturer_id` int(11)
,`first_name` varchar(50)
,`last_name` varchar(50)
,`specialty` varchar(100)
,`has_extra_role` tinyint(1)
,`department` varchar(100)
,`term` int(11)
,`academic_year` varchar(10)
,`subjects_count` bigint(21)
,`total_hours` decimal(32,0)
);

-- --------------------------------------------------------

--
-- Table structure for table `WorkloadAllocations`
--

DROP TABLE IF EXISTS `WorkloadAllocations`;
CREATE TABLE `WorkloadAllocations` (
  `allocation_id` int(11) NOT NULL,
  `lecturer_id` int(11) NOT NULL,
  `subject_id` int(11) NOT NULL,
  `class_id` int(11) NOT NULL,
  `term` int(11) NOT NULL,
  `academic_year` varchar(10) NOT NULL,
  `hours_allocated` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `WorkloadAllocations`
--

INSERT INTO `WorkloadAllocations` (`allocation_id`, `lecturer_id`, `subject_id`, `class_id`, `term`, `academic_year`, `hours_allocated`) VALUES
(1, 1, 1, 1, 1, '2024/2025', 4),
(2, 2, 2, 1, 1, '2024/2025', 3),
(3, 3, 3, 1, 1, '2024/2025', 4),
(4, 4, 6, 3, 1, '2024/2025', 4),
(5, 5, 2, 2, 1, '2024/2025', 3),
(6, 6, 4, 2, 2, '2024/2025', 5),
(7, 1, 9, 3, 1, '2024/2025', 4),
(8, 7, 10, 5, 1, '2024/2025', 2),
(9, 3, 3, 3, 1, '2024/2025', 4),
(10, 2, 5, 2, 2, '2024/2025', 3);

-- --------------------------------------------------------

--
-- Structure for view `view_accounts`
--
DROP TABLE IF EXISTS `view_accounts`;

DROP VIEW IF EXISTS `view_accounts`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `view_accounts`  AS SELECT `s`.`student_id` AS `student_id`, concat(`s`.`first_name`,' ',`s`.`last_name`) AS `student_name`, `d`.`name` AS `department`, `co`.`course_name` AS `course_name`, `f`.`term` AS `term`, `f`.`academic_year` AS `academic_year`, `f`.`amount_billed` AS `amount_billed`, `f`.`amount_paid` AS `amount_paid`, `f`.`amount_billed`- `f`.`amount_paid` AS `balance`, `f`.`payment_date` AS `payment_date` FROM ((((`Fees` `f` join `Students` `s` on(`f`.`student_id` = `s`.`student_id`)) join `Classes` `cl` on(`s`.`class_id` = `cl`.`class_id`)) join `Courses` `co` on(`cl`.`course_id` = `co`.`course_id`)) join `Departments` `d` on(`co`.`department_id` = `d`.`department_id`)) ;

-- --------------------------------------------------------

--
-- Structure for view `view_dean`
--
DROP TABLE IF EXISTS `view_dean`;

DROP VIEW IF EXISTS `view_dean`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `view_dean`  AS SELECT `d`.`name` AS `department`, `co`.`course_name` AS `course_name`, `co`.`course_type` AS `course_type`, `c`.`class_name` AS `class_name`, `c`.`intake_year` AS `intake_year`, `c`.`intake_month` AS `intake_month`, count(`s`.`student_id`) AS `enrolled_students` FROM (((`Courses` `co` join `Departments` `d` on(`co`.`department_id` = `d`.`department_id`)) join `Classes` `c` on(`co`.`course_id` = `c`.`course_id`)) left join `Students` `s` on(`c`.`class_id` = `s`.`class_id`)) GROUP BY `d`.`name`, `co`.`course_name`, `co`.`course_type`, `c`.`class_name`, `c`.`intake_year`, `c`.`intake_month` ;

-- --------------------------------------------------------

--
-- Structure for view `view_exam_performance`
--
DROP TABLE IF EXISTS `view_exam_performance`;

DROP VIEW IF EXISTS `view_exam_performance`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `view_exam_performance`  AS SELECT `s`.`student_id` AS `student_id`, concat(`s`.`first_name`,' ',`s`.`last_name`) AS `student_name`, `sub`.`subject_name` AS `subject_name`, `a`.`term` AS `term`, `a`.`academic_year` AS `academic_year`, `a`.`cat1_score` AS `cat1_score`, `a`.`cat2_score` AS `cat2_score`, `a`.`exam_score` AS `exam_score`, `a`.`cat1_score`+ `a`.`cat2_score` + `a`.`exam_score` AS `total_marks`, `a`.`attendance_pct` AS `attendance_pct`, `se`.`supp_score` AS `supp_score`, `se`.`fee_paid` AS `supp_fee_paid` FROM (((`Assessments` `a` join `Students` `s` on(`a`.`student_id` = `s`.`student_id`)) join `Subjects` `sub` on(`a`.`subject_id` = `sub`.`subject_id`)) left join `SupplementaryExams` `se` on(`se`.`student_id` = `a`.`student_id` and `se`.`subject_id` = `a`.`subject_id` and `se`.`term` = `a`.`term` and `se`.`academic_year` = `a`.`academic_year`)) ;

-- --------------------------------------------------------

--
-- Structure for view `view_hod`
--
DROP TABLE IF EXISTS `view_hod`;

DROP VIEW IF EXISTS `view_hod`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `view_hod`  AS SELECT `d`.`name` AS `department`, concat(`l`.`first_name`,' ',`l`.`last_name`) AS `lecturer`, `l`.`specialty` AS `specialty`, `l`.`has_extra_role` AS `has_extra_role`, `sub`.`subject_name` AS `subject_name`, `c`.`class_name` AS `class_name`, `wa`.`term` AS `term`, `wa`.`academic_year` AS `academic_year`, `wa`.`hours_allocated` AS `hours_allocated` FROM ((((`WorkloadAllocations` `wa` join `Lecturers` `l` on(`wa`.`lecturer_id` = `l`.`lecturer_id`)) join `Subjects` `sub` on(`wa`.`subject_id` = `sub`.`subject_id`)) join `Classes` `c` on(`wa`.`class_id` = `c`.`class_id`)) join `Departments` `d` on(`l`.`department_id` = `d`.`department_id`)) ;

-- --------------------------------------------------------

--
-- Structure for view `view_lecturer`
--
DROP TABLE IF EXISTS `view_lecturer`;

DROP VIEW IF EXISTS `view_lecturer`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `view_lecturer`  AS SELECT concat(`l`.`first_name`,' ',`l`.`last_name`) AS `lecturer_name`, `l`.`specialty` AS `specialty`, `l`.`has_extra_role` AS `has_extra_role`, `sub`.`subject_name` AS `subject_name`, `sub`.`hours_per_week` AS `hours_per_week`, `c`.`class_name` AS `class_name`, `wa`.`term` AS `term`, `wa`.`academic_year` AS `academic_year`, `wa`.`hours_allocated` AS `hours_allocated` FROM (((`WorkloadAllocations` `wa` join `Lecturers` `l` on(`wa`.`lecturer_id` = `l`.`lecturer_id`)) join `Subjects` `sub` on(`wa`.`subject_id` = `sub`.`subject_id`)) join `Classes` `c` on(`wa`.`class_id` = `c`.`class_id`)) ;

-- --------------------------------------------------------

--
-- Structure for view `view_registrar`
--
DROP TABLE IF EXISTS `view_registrar`;

DROP VIEW IF EXISTS `view_registrar`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `view_registrar`  AS SELECT `s`.`student_id` AS `student_id`, concat(`s`.`first_name`,' ',`s`.`last_name`) AS `student_name`, `s`.`date_of_birth` AS `date_of_birth`, `s`.`gender` AS `gender`, `s`.`phone` AS `phone`, `s`.`email` AS `email`, `s`.`enrollment_status` AS `enrollment_status`, `s`.`nationality` AS `nationality`, `c`.`class_name` AS `class_name`, `co`.`course_name` AS `course_name`, `co`.`course_type` AS `course_type` FROM ((`Students` `s` join `Classes` `c` on(`s`.`class_id` = `c`.`class_id`)) join `Courses` `co` on(`c`.`course_id` = `co`.`course_id`)) ;

-- --------------------------------------------------------

--
-- Structure for view `view_workload`
--
DROP TABLE IF EXISTS `view_workload`;

DROP VIEW IF EXISTS `view_workload`;
CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `view_workload`  AS SELECT `l`.`lecturer_id` AS `lecturer_id`, `l`.`first_name` AS `first_name`, `l`.`last_name` AS `last_name`, `l`.`specialty` AS `specialty`, `l`.`has_extra_role` AS `has_extra_role`, `d`.`name` AS `department`, `wa`.`term` AS `term`, `wa`.`academic_year` AS `academic_year`, count(`wa`.`subject_id`) AS `subjects_count`, sum(`wa`.`hours_allocated`) AS `total_hours` FROM ((`WorkloadAllocations` `wa` join `Lecturers` `l` on(`wa`.`lecturer_id` = `l`.`lecturer_id`)) join `Departments` `d` on(`l`.`department_id` = `d`.`department_id`)) GROUP BY `l`.`lecturer_id`, `l`.`first_name`, `l`.`last_name`, `l`.`specialty`, `l`.`has_extra_role`, `d`.`name`, `wa`.`term`, `wa`.`academic_year` ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `Assessments`
--
ALTER TABLE `Assessments`
  ADD PRIMARY KEY (`assessment_id`),
  ADD KEY `student_id` (`student_id`),
  ADD KEY `subject_id` (`subject_id`);

--
-- Indexes for table `Attachments`
--
ALTER TABLE `Attachments`
  ADD PRIMARY KEY (`attachment_id`),
  ADD KEY `student_id` (`student_id`),
  ADD KEY `firm_id` (`firm_id`);

--
-- Indexes for table `Classes`
--
ALTER TABLE `Classes`
  ADD PRIMARY KEY (`class_id`),
  ADD KEY `course_id` (`course_id`);

--
-- Indexes for table `ClubMemberships`
--
ALTER TABLE `ClubMemberships`
  ADD PRIMARY KEY (`membership_id`),
  ADD UNIQUE KEY `student_id` (`student_id`,`club_id`,`year_joined`),
  ADD KEY `club_id` (`club_id`);

--
-- Indexes for table `Clubs`
--
ALTER TABLE `Clubs`
  ADD PRIMARY KEY (`club_id`),
  ADD KEY `patron_id` (`patron_id`),
  ADD KEY `chairperson_id` (`chairperson_id`);

--
-- Indexes for table `Courses`
--
ALTER TABLE `Courses`
  ADD PRIMARY KEY (`course_id`),
  ADD KEY `department_id` (`department_id`);

--
-- Indexes for table `Departments`
--
ALTER TABLE `Departments`
  ADD PRIMARY KEY (`department_id`);

--
-- Indexes for table `Fees`
--
ALTER TABLE `Fees`
  ADD PRIMARY KEY (`fee_id`),
  ADD KEY `student_id` (`student_id`);

--
-- Indexes for table `Firms`
--
ALTER TABLE `Firms`
  ADD PRIMARY KEY (`firm_id`);

--
-- Indexes for table `HostelAllocations`
--
ALTER TABLE `HostelAllocations`
  ADD PRIMARY KEY (`allocation_id`),
  ADD UNIQUE KEY `student_id` (`student_id`),
  ADD KEY `room_id` (`room_id`);

--
-- Indexes for table `HostelRooms`
--
ALTER TABLE `HostelRooms`
  ADD PRIMARY KEY (`room_id`),
  ADD KEY `hostel_id` (`hostel_id`);

--
-- Indexes for table `Hostels`
--
ALTER TABLE `Hostels`
  ADD PRIMARY KEY (`hostel_id`);

--
-- Indexes for table `Lecturers`
--
ALTER TABLE `Lecturers`
  ADD PRIMARY KEY (`lecturer_id`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `department_id` (`department_id`);

--
-- Indexes for table `Modules`
--
ALTER TABLE `Modules`
  ADD PRIMARY KEY (`module_id`),
  ADD UNIQUE KEY `module_code` (`module_code`),
  ADD KEY `course_id` (`course_id`);

--
-- Indexes for table `Students`
--
ALTER TABLE `Students`
  ADD PRIMARY KEY (`student_id`),
  ADD UNIQUE KEY `first_name` (`first_name`,`last_name`,`date_of_birth`),
  ADD KEY `class_id` (`class_id`);

--
-- Indexes for table `Subjects`
--
ALTER TABLE `Subjects`
  ADD PRIMARY KEY (`subject_id`),
  ADD UNIQUE KEY `subject_code` (`subject_code`),
  ADD KEY `module_id` (`module_id`);

--
-- Indexes for table `SupplementaryExams`
--
ALTER TABLE `SupplementaryExams`
  ADD PRIMARY KEY (`supp_id`),
  ADD KEY `student_id` (`student_id`),
  ADD KEY `subject_id` (`subject_id`);

--
-- Indexes for table `WorkloadAllocations`
--
ALTER TABLE `WorkloadAllocations`
  ADD PRIMARY KEY (`allocation_id`),
  ADD KEY `lecturer_id` (`lecturer_id`),
  ADD KEY `subject_id` (`subject_id`),
  ADD KEY `class_id` (`class_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `Assessments`
--
ALTER TABLE `Assessments`
  MODIFY `assessment_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `Attachments`
--
ALTER TABLE `Attachments`
  MODIFY `attachment_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `Classes`
--
ALTER TABLE `Classes`
  MODIFY `class_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `ClubMemberships`
--
ALTER TABLE `ClubMemberships`
  MODIFY `membership_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=15;

--
-- AUTO_INCREMENT for table `Clubs`
--
ALTER TABLE `Clubs`
  MODIFY `club_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `Courses`
--
ALTER TABLE `Courses`
  MODIFY `course_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `Departments`
--
ALTER TABLE `Departments`
  MODIFY `department_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `Fees`
--
ALTER TABLE `Fees`
  MODIFY `fee_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `Firms`
--
ALTER TABLE `Firms`
  MODIFY `firm_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `HostelAllocations`
--
ALTER TABLE `HostelAllocations`
  MODIFY `allocation_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `HostelRooms`
--
ALTER TABLE `HostelRooms`
  MODIFY `room_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `Hostels`
--
ALTER TABLE `Hostels`
  MODIFY `hostel_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `Lecturers`
--
ALTER TABLE `Lecturers`
  MODIFY `lecturer_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `Modules`
--
ALTER TABLE `Modules`
  MODIFY `module_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `Students`
--
ALTER TABLE `Students`
  MODIFY `student_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `Subjects`
--
ALTER TABLE `Subjects`
  MODIFY `subject_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `SupplementaryExams`
--
ALTER TABLE `SupplementaryExams`
  MODIFY `supp_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT for table `WorkloadAllocations`
--
ALTER TABLE `WorkloadAllocations`
  MODIFY `allocation_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `Assessments`
--
ALTER TABLE `Assessments`
  ADD CONSTRAINT `Assessments_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `Students` (`student_id`),
  ADD CONSTRAINT `Assessments_ibfk_2` FOREIGN KEY (`subject_id`) REFERENCES `Subjects` (`subject_id`);

--
-- Constraints for table `Attachments`
--
ALTER TABLE `Attachments`
  ADD CONSTRAINT `Attachments_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `Students` (`student_id`),
  ADD CONSTRAINT `Attachments_ibfk_2` FOREIGN KEY (`firm_id`) REFERENCES `Firms` (`firm_id`);

--
-- Constraints for table `Classes`
--
ALTER TABLE `Classes`
  ADD CONSTRAINT `Classes_ibfk_1` FOREIGN KEY (`course_id`) REFERENCES `Courses` (`course_id`);

--
-- Constraints for table `ClubMemberships`
--
ALTER TABLE `ClubMemberships`
  ADD CONSTRAINT `ClubMemberships_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `Students` (`student_id`),
  ADD CONSTRAINT `ClubMemberships_ibfk_2` FOREIGN KEY (`club_id`) REFERENCES `Clubs` (`club_id`);

--
-- Constraints for table `Clubs`
--
ALTER TABLE `Clubs`
  ADD CONSTRAINT `Clubs_ibfk_1` FOREIGN KEY (`patron_id`) REFERENCES `Lecturers` (`lecturer_id`),
  ADD CONSTRAINT `Clubs_ibfk_2` FOREIGN KEY (`chairperson_id`) REFERENCES `Students` (`student_id`);

--
-- Constraints for table `Courses`
--
ALTER TABLE `Courses`
  ADD CONSTRAINT `Courses_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `Departments` (`department_id`);

--
-- Constraints for table `Fees`
--
ALTER TABLE `Fees`
  ADD CONSTRAINT `Fees_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `Students` (`student_id`);

--
-- Constraints for table `HostelAllocations`
--
ALTER TABLE `HostelAllocations`
  ADD CONSTRAINT `HostelAllocations_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `Students` (`student_id`),
  ADD CONSTRAINT `HostelAllocations_ibfk_2` FOREIGN KEY (`room_id`) REFERENCES `HostelRooms` (`room_id`);

--
-- Constraints for table `HostelRooms`
--
ALTER TABLE `HostelRooms`
  ADD CONSTRAINT `HostelRooms_ibfk_1` FOREIGN KEY (`hostel_id`) REFERENCES `Hostels` (`hostel_id`);

--
-- Constraints for table `Lecturers`
--
ALTER TABLE `Lecturers`
  ADD CONSTRAINT `Lecturers_ibfk_1` FOREIGN KEY (`department_id`) REFERENCES `Departments` (`department_id`);

--
-- Constraints for table `Modules`
--
ALTER TABLE `Modules`
  ADD CONSTRAINT `Modules_ibfk_1` FOREIGN KEY (`course_id`) REFERENCES `Courses` (`course_id`);

--
-- Constraints for table `Students`
--
ALTER TABLE `Students`
  ADD CONSTRAINT `Students_ibfk_1` FOREIGN KEY (`class_id`) REFERENCES `Classes` (`class_id`);

--
-- Constraints for table `Subjects`
--
ALTER TABLE `Subjects`
  ADD CONSTRAINT `Subjects_ibfk_1` FOREIGN KEY (`module_id`) REFERENCES `Modules` (`module_id`);

--
-- Constraints for table `SupplementaryExams`
--
ALTER TABLE `SupplementaryExams`
  ADD CONSTRAINT `SupplementaryExams_ibfk_1` FOREIGN KEY (`student_id`) REFERENCES `Students` (`student_id`),
  ADD CONSTRAINT `SupplementaryExams_ibfk_2` FOREIGN KEY (`subject_id`) REFERENCES `Subjects` (`subject_id`);

--
-- Constraints for table `WorkloadAllocations`
--
ALTER TABLE `WorkloadAllocations`
  ADD CONSTRAINT `WorkloadAllocations_ibfk_1` FOREIGN KEY (`lecturer_id`) REFERENCES `Lecturers` (`lecturer_id`),
  ADD CONSTRAINT `WorkloadAllocations_ibfk_2` FOREIGN KEY (`subject_id`) REFERENCES `Subjects` (`subject_id`),
  ADD CONSTRAINT `WorkloadAllocations_ibfk_3` FOREIGN KEY (`class_id`) REFERENCES `Classes` (`class_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
