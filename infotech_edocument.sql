-- phpMyAdmin SQL Dump
-- version 5.2.2
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Aug 21, 2025 at 07:19 AM
-- Server version: 10.11.14-MariaDB
-- PHP Version: 8.4.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `infotech_edocument`
--

-- --------------------------------------------------------

--
-- Table structure for table `doa_dashboard_view`
--

CREATE TABLE `doa_dashboard_view` (
  `tran_id` bigint(20) NOT NULL,
  `file_id` bigint(20) NOT NULL,
  `file_name` varchar(100) DEFAULT NULL,
  `view_yn` char(1) DEFAULT NULL,
  `download_yn` char(1) DEFAULT NULL,
  `trans_date` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `doa_dashboard_view`
--

INSERT INTO `doa_dashboard_view` (`tran_id`, `file_id`, `file_name`, `view_yn`, `download_yn`, `trans_date`) VALUES
(1, 1, 'Picture1', 'Y', 'N', '2025-08-11 16:08:59'),
(2, 1, 'Picture1', 'Y', 'N', '2025-08-11 16:09:31'),
(3, 2, 'PMT PAD with new address', 'Y', 'N', '2025-08-11 16:17:53'),
(4, 1, 'Picture1', 'Y', 'N', '2025-08-11 16:22:47');

-- --------------------------------------------------------

--
-- Table structure for table `doa_document_type`
--

CREATE TABLE `doa_document_type` (
  `doc_no` int(11) NOT NULL,
  `doc_type` varchar(200) DEFAULT NULL,
  `user_id` smallint(6) DEFAULT NULL,
  `entry_dt` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `doa_document_type`
--

INSERT INTO `doa_document_type` (`doc_no`, `doc_type`, `user_id`, `entry_dt`) VALUES
(1, 'history book', NULL, '2025-08-11 12:28:17');

-- --------------------------------------------------------

--
-- Table structure for table `doa_file_details`
--

CREATE TABLE `doa_file_details` (
  `tran_dtl_id` bigint(20) NOT NULL,
  `tran_mst_id` bigint(20) DEFAULT NULL,
  `file_path` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_estonian_ci NOT NULL,
  `file_size` bigint(20) DEFAULT NULL,
  `accessibility` varchar(20) DEFAULT NULL,
  `entry_date` datetime NOT NULL DEFAULT current_timestamp(),
  `file_name` varchar(1500) DEFAULT NULL,
  `file_type` varchar(40) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `doa_file_details`
--

INSERT INTO `doa_file_details` (`tran_dtl_id`, `tran_mst_id`, `file_path`, `file_size`, `accessibility`, `entry_date`, `file_name`, `file_type`) VALUES
(1, 1, 'picture1_1754906836513.png', NULL, 'public', '2025-08-11 16:07:16', 'Picture1', 'image/png'),
(2, 1, 'pmt pad with new address.pdf_1754907457831.png', NULL, 'private', '2025-08-11 16:17:41', 'PMT PAD with new address', 'image/png');

-- --------------------------------------------------------

--
-- Table structure for table `doa_file_master`
--

CREATE TABLE `doa_file_master` (
  `tran_mst_id` bigint(20) NOT NULL,
  `project_code` varchar(4) DEFAULT NULL,
  `branch_id` varchar(17) DEFAULT NULL,
  `policy_no` varchar(250) DEFAULT NULL,
  `holder_name` varchar(60) DEFAULT NULL,
  `user_id` smallint(6) DEFAULT NULL,
  `entry_date` datetime NOT NULL DEFAULT current_timestamp(),
  `file_name` varchar(150) NOT NULL,
  `mimetype` varchar(50) DEFAULT NULL,
  `doc_type` int(11) NOT NULL,
  `terminal_name` varchar(50) DEFAULT NULL,
  `terminal_ip` varchar(30) DEFAULT NULL,
  `transaction_time` datetime DEFAULT current_timestamp(),
  `dept_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `doa_file_master`
--

INSERT INTO `doa_file_master` (`tran_mst_id`, `project_code`, `branch_id`, `policy_no`, `holder_name`, `user_id`, `entry_date`, `file_name`, `mimetype`, `doc_type`, `terminal_name`, `terminal_ip`, `transaction_time`, `dept_id`) VALUES
(1, '1', '1', 'PRivate', NULL, 3, '2025-08-11 15:43:37', 'Book File ', NULL, 1, 'desktop', '::1', '2025-08-11 15:43:37', 1);

-- --------------------------------------------------------

--
-- Table structure for table `hrm_branch_info`
--

CREATE TABLE `hrm_branch_info` (
  `branch_id` int(11) NOT NULL,
  `branch_name` varchar(60) DEFAULT NULL,
  `user_id` smallint(6) DEFAULT NULL,
  `entry_dt` datetime DEFAULT current_timestamp(),
  `project_code` varchar(4) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `hrm_branch_info`
--

INSERT INTO `hrm_branch_info` (`branch_id`, `branch_name`, `user_id`, `entry_dt`, `project_code`) VALUES
(1, 'Dhaka', NULL, '2025-08-11 11:35:13', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `hrm_company_info`
--

CREATE TABLE `hrm_company_info` (
  `com_id` int(11) NOT NULL,
  `comp_name` varchar(100) NOT NULL,
  `comp_add` varchar(150) NOT NULL,
  `comp_phone` varchar(50) NOT NULL,
  `comp_email` varchar(50) DEFAULT NULL,
  `comp_web` varchar(50) DEFAULT NULL,
  `finc_year` date DEFAULT NULL,
  `comp_add2` varchar(200) DEFAULT NULL,
  `fax` varchar(50) DEFAULT NULL,
  `short_name` varchar(10) DEFAULT NULL,
  `code` int(11) DEFAULT NULL,
  `logo` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `hrm_company_info`
--

INSERT INTO `hrm_company_info` (`com_id`, `comp_name`, `comp_add`, `comp_phone`, `comp_email`, `comp_web`, `finc_year`, `comp_add2`, `fax`, `short_name`, `code`, `logo`) VALUES
(1, 'InfoTech IT Solutions', 'House-23, Road-15, Block-D, Pallabi, Mirpur, Dhaka-1216. Dhaka-1216.', '01720834873', 'infotechitsolutionsbd24@gmail.com', 'www.infotechitsolutionsbd.com', NULL, 'null', '1234', 'InfoPOS', NULL, 'artboard 3_1754805315746.png');

-- --------------------------------------------------------

--
-- Table structure for table `hrm_company_info_dtl`
--

CREATE TABLE `hrm_company_info_dtl` (
  `br_id` int(11) NOT NULL,
  `branch_code` int(11) DEFAULT NULL,
  `branch_name` varchar(150) DEFAULT NULL,
  `account_no` int(11) DEFAULT NULL,
  `com_id` int(11) NOT NULL,
  `routing_no` int(11) DEFAULT NULL,
  `bank_name` varchar(100) DEFAULT NULL,
  `bank_code` varchar(10) DEFAULT NULL,
  `user_name` varchar(20) DEFAULT NULL,
  `entry_dt` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `hrm_department_info`
--

CREATE TABLE `hrm_department_info` (
  `dept_id` int(11) NOT NULL,
  `dept_name` varchar(50) DEFAULT NULL,
  `dept_type` varchar(30) DEFAULT NULL,
  `user_name` varchar(30) DEFAULT NULL,
  `entry_dt` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `hrm_department_info`
--

INSERT INTO `hrm_department_info` (`dept_id`, `dept_name`, `dept_type`, `user_name`, `entry_dt`) VALUES
(1, 'IT', NULL, NULL, '2025-08-11 11:42:45');

-- --------------------------------------------------------

--
-- Table structure for table `hrm_designation_info`
--

CREATE TABLE `hrm_designation_info` (
  `desig_id` int(11) NOT NULL,
  `desig_name` varchar(100) DEFAULT NULL,
  `user_name` varchar(30) DEFAULT NULL,
  `entry_dt` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `desig_level` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `hrm_designation_info`
--

INSERT INTO `hrm_designation_info` (`desig_id`, `desig_name`, `user_name`, `entry_dt`, `desig_level`) VALUES
(1, 'programmer', NULL, '2025-08-11 12:31:38', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `hrm_employee_info`
--

CREATE TABLE `hrm_employee_info` (
  `employee_id` int(11) NOT NULL,
  `card_no` varchar(50) DEFAULT NULL,
  `emp_name` varchar(100) DEFAULT NULL,
  `nick_name` varchar(50) DEFAULT NULL,
  `father_name` varchar(100) DEFAULT NULL,
  `mother_name` varchar(100) DEFAULT NULL,
  `permanent_address` varchar(100) DEFAULT NULL,
  `present_address` varchar(400) DEFAULT NULL,
  `blood_group` varchar(10) DEFAULT NULL,
  `date_of_birth` date DEFAULT NULL,
  `religion` varchar(50) DEFAULT NULL,
  `sex` varchar(25) DEFAULT NULL,
  `marital_statue` varchar(25) DEFAULT NULL,
  `joining_date` date DEFAULT NULL,
  `emp_mobile` varchar(50) DEFAULT NULL,
  `emp_email` varchar(50) DEFAULT NULL,
  `dept_id` int(11) DEFAULT NULL,
  `desig_id` int(11) DEFAULT NULL,
  `pre_basic` decimal(12,2) DEFAULT NULL,
  `shift_id` int(11) DEFAULT NULL,
  `passport_no` char(50) DEFAULT NULL,
  `no_of_family_memeber` varchar(10) DEFAULT NULL,
  `com_id` int(11) DEFAULT NULL,
  `module_id` int(11) DEFAULT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `emp_disable` varchar(5) DEFAULT NULL,
  `emp_type_id` int(11) DEFAULT NULL,
  `pay_scale_id` int(11) DEFAULT NULL,
  `emp_status` varchar(25) DEFAULT NULL,
  `confirmation_date` date DEFAULT NULL,
  `current_net_salary` decimal(12,2) DEFAULT NULL,
  `dayoff` varchar(25) DEFAULT NULL,
  `branch_id` int(11) NOT NULL DEFAULT 1,
  `probation_period` int(11) DEFAULT NULL,
  `nationality` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `hrm_employee_info`
--

INSERT INTO `hrm_employee_info` (`employee_id`, `card_no`, `emp_name`, `nick_name`, `father_name`, `mother_name`, `permanent_address`, `present_address`, `blood_group`, `date_of_birth`, `religion`, `sex`, `marital_statue`, `joining_date`, `emp_mobile`, `emp_email`, `dept_id`, `desig_id`, `pre_basic`, `shift_id`, `passport_no`, `no_of_family_memeber`, `com_id`, `module_id`, `photo`, `emp_disable`, `emp_type_id`, `pay_scale_id`, `emp_status`, `confirmation_date`, `current_net_salary`, `dayoff`, `branch_id`, `probation_period`, `nationality`) VALUES
(3, '123485', 'Tariqul Islam Sakib', NULL, 'R Islam', 'J Akter', 'Dubai ,1323 ,UAE', 'Dubai ,1323 ,UAE', 'B+', '2025-08-04', 'Islam', 'Male', 'Unmarried', '2025-08-05', '01625796966', 'tariqbd1998@gmail.com', 1, 1, NULL, NULL, '295382943333', NULL, 1, NULL, 'à¦¬à¦¾à¦à¦²à¦¾à¦¦à§à¦¶_à¦¸à§à¦¤à§_à¦à¦°à§à¦¤à§à¦ªà¦à§à¦·_à¦à¦°_à¦²à§à¦à§_1754902721654.jpeg', NULL, NULL, NULL, 'Active', '2025-08-28', NULL, NULL, 1, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `hrm_project_info`
--

CREATE TABLE `hrm_project_info` (
  `project_code` int(11) NOT NULL,
  `project_name` varchar(40) DEFAULT NULL,
  `user_id` smallint(6) DEFAULT NULL,
  `entry_dt` datetime DEFAULT current_timestamp(),
  `com_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `hrm_project_info`
--

INSERT INTO `hrm_project_info` (`project_code`, `project_name`, `user_id`, `entry_dt`, `com_id`) VALUES
(1, 'Ganamukhi Bima', NULL, '2025-08-11 11:05:35', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `usr_audit_trail`
--

CREATE TABLE `usr_audit_trail` (
  `TRAN_ID` bigint(20) NOT NULL,
  `USER_NAME` varchar(50) DEFAULT NULL,
  `ACCESS_TIME` datetime(6) DEFAULT NULL,
  `EXIT_TIME` datetime(6) DEFAULT NULL,
  `CURR_FLAG` varchar(1) DEFAULT NULL,
  `USER_ID` bigint(20) DEFAULT NULL,
  `ENTRY_DT` datetime DEFAULT current_timestamp(),
  `DEVICE_TYPE` varchar(100) DEFAULT NULL,
  `IP_ADDRESS` varchar(30) DEFAULT NULL,
  `BROWSER_INFO` varchar(50) DEFAULT NULL,
  `LOG_SESSION` varchar(400) DEFAULT NULL,
  `PLATFORM` varchar(191) DEFAULT NULL,
  `STATUS` varchar(20) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `usr_audit_trail`
--

INSERT INTO `usr_audit_trail` (`TRAN_ID`, `USER_NAME`, `ACCESS_TIME`, `EXIT_TIME`, `CURR_FLAG`, `USER_ID`, `ENTRY_DT`, `DEVICE_TYPE`, `IP_ADDRESS`, `BROWSER_INFO`, `LOG_SESSION`, `PLATFORM`, `STATUS`) VALUES
(1, 'admin@gmail.com', '2025-07-16 13:10:25.000000', '2025-07-16 14:30:26.000000', NULL, 1001, '2025-07-16 13:10:25', 'desktop', '::1', 'Chrome', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJlbXBsb3llZV9pZCI6MTAwMSwiZW1haWwiOiJhZG1pbkBnbWFpbC5jb20iLCJyb2xlIjpbIlsxXSJdLCJ1c2VyX3R5cGUiOiJBRE1JTiIsInVzZXJfaWQiOjEsImlhdCI6MTc1MjY0OTgyNCwiZXhwIjoxNzUyNjc4NjI0fQ.EMP8CCFLMscOXgkGF0gDASB2fAkV06OCOGLM8KjzygY', 'Microsoft Windows', NULL),
(2, 'admin@gmail.com', '2025-07-16 14:30:37.000000', NULL, NULL, 1001, '2025-07-16 14:30:37', 'desktop', '::1', 'Chrome', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJlbXBsb3llZV9pZCI6MTAwMSwiZW1haWwiOiJhZG1pbkBnbWFpbC5jb20iLCJyb2xlIjpbIltcIjFcIiIsIlwiMlwiXSJdLCJ1c2VyX3R5cGUiOiJBRE1JTiIsInVzZXJfaWQiOjEsImlhdCI6MTc1MjY1NDYzNywiZXhwIjoxNzUyNjgzNDM3fQ.CFjDzuK4Ile7KpLUtvc_FdppN2yWr5_ZTviOjfpP7wk', 'Microsoft Windows', NULL),
(3, 'admin@gmail.com', '2025-08-09 22:31:32.000000', NULL, NULL, 1001, '2025-08-09 22:31:32', 'desktop', '::1', 'Chrome', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJlbXBsb3llZV9pZCI6MTAwMSwiZW1haWwiOiJhZG1pbkBnbWFpbC5jb20iLCJyb2xlIjpbIltcIjFcIiIsIlwiMlwiXSJdLCJ1c2VyX3R5cGUiOiJBRE1JTiIsInVzZXJfaWQiOjEsImlhdCI6MTc1NDc1NzA5MiwiZXhwIjoxNzU0Nzg1ODkyfQ.sfOt7P_LQGB3ciwpvVsHuUkdqorP2JhH_DEzWwe7kFo', 'Microsoft Windows', NULL),
(4, 'demo@gmail.com', '2025-08-10 00:28:20.000000', NULL, NULL, NULL, '2025-08-10 00:28:20', 'desktop', '::1', 'Chrome', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJlbXBsb3llZV9pZCI6bnVsbCwiZW1haWwiOiJkZW1vQGdtYWlsLmNvbSIsInJvbGUiOlsiWzFdIl0sInVzZXJfdHlwZSI6IkFETUlOIiwidXNlcl9pZCI6NywiaWF0IjoxNzU0NzY0MTAwLCJleHAiOjE3NTQ3OTI5MDB9.dpCSLRSJY6k0kZgGxuiCuygzIAlpjv1RNhZzusdTbuQ', 'Microsoft Windows', NULL),
(5, 'tariq@gmail.com', '2025-08-10 10:36:22.000000', NULL, NULL, NULL, '2025-08-10 10:36:22', 'desktop', '::1', 'Chrome', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJlbXBsb3llZV9pZCI6bnVsbCwiZW1haWwiOiJ0YXJpcUBnbWFpbC5jb20iLCJyb2xlIjpbIlsxXSJdLCJ1c2VyX3R5cGUiOiJBRE1JTiIsInVzZXJfaWQiOjcsImlhdCI6MTc1NDgwMDU4MiwiZXhwIjoxNzU0ODI5MzgyfQ.B97YHsNm7BEHAaXO5BfOO78XP8ekYAUaJpKtFHlQO4M', 'Microsoft Windows', NULL),
(6, 'tariq@gmail.com', '2025-08-10 10:41:46.000000', '2025-08-10 10:43:29.000000', NULL, NULL, '2025-08-10 10:41:46', 'desktop', '::1', 'Chrome', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJlbXBsb3llZV9pZCI6bnVsbCwiZW1haWwiOiJ0YXJpcUBnbWFpbC5jb20iLCJyb2xlIjpbIlsxXSJdLCJ1c2VyX3R5cGUiOiJBRE1JTiIsInVzZXJfaWQiOjcsImlhdCI6MTc1NDgwMDkwNiwiZXhwIjoxNzU0ODI5NzA2fQ.X6GSb2nq1p8J71TEiI_bwVzZi_-a9hir3b_zNQ_QXyo', 'Microsoft Windows', NULL),
(7, 'tariq@gmail.com', '2025-08-10 10:44:52.000000', NULL, NULL, NULL, '2025-08-10 10:44:52', 'desktop', '::1', 'Chrome', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJlbXBsb3llZV9pZCI6bnVsbCwiZW1haWwiOiJ0YXJpcUBnbWFpbC5jb20iLCJyb2xlIjpbIlsxXSJdLCJ1c2VyX3R5cGUiOiJBRE1JTiIsInVzZXJfaWQiOjcsImlhdCI6MTc1NDgwMTA5MiwiZXhwIjoxNzU0ODI5ODkyfQ.-vwvnxa2xBms5bN0PeY7e9XgYWLyyOZ-PrmxUzt_1YE', 'Microsoft Windows', NULL),
(8, 'tariq@gmail.com', '2025-08-10 10:45:11.000000', NULL, NULL, NULL, '2025-08-10 10:45:11', 'desktop', '::1', 'Chrome', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJlbXBsb3llZV9pZCI6bnVsbCwiZW1haWwiOiJ0YXJpcUBnbWFpbC5jb20iLCJyb2xlIjpbIlsxXSJdLCJ1c2VyX3R5cGUiOiJBRE1JTiIsInVzZXJfaWQiOjcsImlhdCI6MTc1NDgwMTExMSwiZXhwIjoxNzU0ODI5OTExfQ.SXmJr2PWiVl4tL7YHbNKpo6R3dMp8mPBD4MXQ_B5uFg', 'Microsoft Windows', NULL),
(9, 'tariq@gmail.com', '2025-08-10 10:45:40.000000', '2025-08-10 10:47:13.000000', NULL, NULL, '2025-08-10 10:45:40', 'desktop', '::1', 'Chrome', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJlbXBsb3llZV9pZCI6bnVsbCwiZW1haWwiOiJ0YXJpcUBnbWFpbC5jb20iLCJyb2xlIjpbIlsxXSJdLCJ1c2VyX3R5cGUiOiJBRE1JTiIsInVzZXJfaWQiOjcsImlhdCI6MTc1NDgwMTE0MCwiZXhwIjoxNzU0ODI5OTQwfQ.vFFJC7w-zsMKijswihVKy2mtwhveqt9wg5JPgKe3JTg', 'Microsoft Windows', NULL),
(10, 'tariq@gmail.com', '2025-08-10 10:47:15.000000', NULL, NULL, NULL, '2025-08-10 10:47:15', 'desktop', '::1', 'Chrome', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJlbXBsb3llZV9pZCI6bnVsbCwiZW1haWwiOiJ0YXJpcUBnbWFpbC5jb20iLCJyb2xlIjpbIlsxXSJdLCJ1c2VyX3R5cGUiOiJBRE1JTiIsInVzZXJfaWQiOjcsImlhdCI6MTc1NDgwMTIzNSwiZXhwIjoxNzU0ODMwMDM1fQ.tvq4G2zWIEgsYq42i130daqr7mHCizwDh2nti842Ty0', 'Microsoft Windows', NULL),
(11, 'tariq@gmail.com', '2025-08-10 12:52:10.000000', '2025-08-10 13:30:12.000000', NULL, NULL, '2025-08-10 12:52:10', 'desktop', '::1', 'Chrome', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJlbXBsb3llZV9pZCI6bnVsbCwiZW1haWwiOiJ0YXJpcUBnbWFpbC5jb20iLCJyb2xlIjpbIltcIjFcIl0iXSwidXNlcl90eXBlIjoiQURNSU4iLCJ1c2VyX2lkIjo3LCJpYXQiOjE3NTQ4MDg3MzAsImV4cCI6MTc1NDgzNzUzMH0.LwNUmB8Dr53V9OqvtM_8X93D6awWaT0GNFp2gNVw0BU', 'Microsoft Windows', NULL),
(12, 'tariq@gmail.com', '2025-08-10 13:30:12.000000', '2025-08-10 13:30:42.000000', NULL, NULL, '2025-08-10 13:30:12', 'desktop', '::1', 'Chrome', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJlbXBsb3llZV9pZCI6bnVsbCwiZW1haWwiOiJ0YXJpcUBnbWFpbC5jb20iLCJyb2xlIjpbIltcIjFcIl0iXSwidXNlcl90eXBlIjoiQURNSU4iLCJ1c2VyX2lkIjo3LCJpYXQiOjE3NTQ4MTEwMTAsImV4cCI6MTc1NDgzOTgxMH0.Zbv8zRpG-OfaUKn2IW9ENyTvmILY_5Hh7yM3xr_1E_Q', 'Microsoft Windows', NULL),
(13, 'tariq@gmail.com', '2025-08-10 13:30:46.000000', '2025-08-10 13:30:56.000000', NULL, NULL, '2025-08-10 13:30:46', 'desktop', '::1', 'Chrome', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJlbXBsb3llZV9pZCI6bnVsbCwiZW1haWwiOiJ0YXJpcUBnbWFpbC5jb20iLCJyb2xlIjpbIltcIjFcIl0iXSwidXNlcl90eXBlIjoiQURNSU4iLCJ1c2VyX2lkIjo3LCJpYXQiOjE3NTQ4MTEwNDYsImV4cCI6MTc1NDgzOTg0Nn0.RPh4xd4UaVx3-3PWjAQkzOCeweE6UNBkpyuBE1AHb7w', 'Microsoft Windows', NULL),
(14, 'tariq@gmail.com', '2025-08-10 13:37:05.000000', NULL, NULL, NULL, '2025-08-10 13:37:05', 'desktop', '::1', 'Chrome', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJlbXBsb3llZV9pZCI6bnVsbCwiZW1haWwiOiJ0YXJpcUBnbWFpbC5jb20iLCJyb2xlIjpbIltcIjFcIl0iXSwidXNlcl90eXBlIjoiQURNSU4iLCJ1c2VyX2lkIjo3LCJpYXQiOjE3NTQ4MTE0MjUsImV4cCI6MTc1NDg0MDIyNX0.9PR1e_FhsKJ9LRYP553xjWAxNYXF0qaRh-9YvFSYUYE', 'Microsoft Windows', NULL),
(15, 'tariq@gmail.com', '2025-08-11 10:54:41.000000', NULL, NULL, NULL, '2025-08-11 10:54:41', 'desktop', '::1', 'Chrome', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJlbXBsb3llZV9pZCI6bnVsbCwiZW1haWwiOiJ0YXJpcUBnbWFpbC5jb20iLCJyb2xlIjpbIltcIjFcIl0iXSwidXNlcl90eXBlIjoiQURNSU4iLCJ1c2VyX2lkIjo3LCJpYXQiOjE3NTQ4ODgwODEsImV4cCI6MTc1NDkxNjg4MX0.NtatUO2Y0y2AQmMNOAedJNN-NxsE7FrV5vYq6cc5y2o', 'Microsoft Windows', NULL),
(16, 'tariq@gmail.com', '2025-08-11 13:28:27.000000', '2025-08-11 15:28:20.000000', NULL, NULL, '2025-08-11 13:28:27', 'desktop', '::1', 'Chrome', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJlbXBsb3llZV9pZCI6bnVsbCwiZW1haWwiOiJ0YXJpcUBnbWFpbC5jb20iLCJyb2xlIjpbIltcIjFcIl0iXSwidXNlcl90eXBlIjoiQURNSU4iLCJ1c2VyX2lkIjo3LCJpYXQiOjE3NTQ4OTczMDcsImV4cCI6MTc1NDkyNjEwN30.EdGXkSlG9p6LUE9jIXCaH1QOF4pj5RUWTdi49UCHxKc', 'Microsoft Windows', NULL),
(17, 'tariq@gmail.com', '2025-08-11 15:28:21.000000', NULL, NULL, 3, '2025-08-11 15:28:21', 'desktop', '::1', 'Chrome', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJlbXBsb3llZV9pZCI6MywiZW1haWwiOiJ0YXJpcUBnbWFpbC5jb20iLCJyb2xlIjpbIltcIjFcIl0iXSwidXNlcl90eXBlIjoiQURNSU4iLCJ1c2VyX2lkIjo3LCJpYXQiOjE3NTQ5MDQ1MDEsImV4cCI6MTc1NDkzMzMwMX0.d016EQ911FA8ySkKQIY9ZTJjJ8GpqN22AtgI9PgikRA', 'Microsoft Windows', NULL),
(18, 'tariq@gmail.com', '2025-08-11 22:40:26.000000', NULL, NULL, 3, '2025-08-11 22:40:26', 'desktop', '::1', 'Chrome', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJlbXBsb3llZV9pZCI6MywiZW1haWwiOiJ0YXJpcUBnbWFpbC5jb20iLCJyb2xlIjpbIltcIjFcIl0iXSwidXNlcl90eXBlIjoiQURNSU4iLCJ1c2VyX2lkIjo3LCJpYXQiOjE3NTQ5MzA0MjYsImV4cCI6MTc1NDk1OTIyNn0.xcDi-kg5_o2bftT61k_1SAutcGhWzJ1tu5IaFQQn7HA', 'Microsoft Windows', NULL),
(19, 'tariq@gmail.com', '2025-08-11 22:40:31.000000', NULL, NULL, 3, '2025-08-11 22:40:31', 'desktop', '::1', 'Chrome', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJlbXBsb3llZV9pZCI6MywiZW1haWwiOiJ0YXJpcUBnbWFpbC5jb20iLCJyb2xlIjpbIltcIjFcIl0iXSwidXNlcl90eXBlIjoiQURNSU4iLCJ1c2VyX2lkIjo3LCJpYXQiOjE3NTQ5MzA0MzEsImV4cCI6MTc1NDk1OTIzMX0.j2CKc-pgSypIPwKcBkba-6sig1fx06a9A4w87WnKRBA', 'Microsoft Windows', NULL),
(20, 'tariq@gmail.com', '2025-08-11 22:40:33.000000', NULL, NULL, 3, '2025-08-11 22:40:33', 'desktop', '::1', 'Chrome', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJlbXBsb3llZV9pZCI6MywiZW1haWwiOiJ0YXJpcUBnbWFpbC5jb20iLCJyb2xlIjpbIltcIjFcIl0iXSwidXNlcl90eXBlIjoiQURNSU4iLCJ1c2VyX2lkIjo3LCJpYXQiOjE3NTQ5MzA0MzMsImV4cCI6MTc1NDk1OTIzM30.HwbUvjsiDZP0q5nNQjR7s_BsYMGfqaNG9Cr6l8u86q8', 'Microsoft Windows', NULL),
(21, 'tariq@gmail.com', '2025-08-12 00:41:20.000000', NULL, NULL, 3, '2025-08-12 00:41:20', 'desktop', '::1', 'Chrome', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJlbXBsb3llZV9pZCI6MywiZW1haWwiOiJ0YXJpcUBnbWFpbC5jb20iLCJyb2xlIjpbIltcIjFcIl0iXSwidXNlcl90eXBlIjoiQURNSU4iLCJ1c2VyX2lkIjo3LCJpYXQiOjE3NTQ5Mzc2ODAsImV4cCI6MTc1NDk2NjQ4MH0.2a8f4iHkhtoNFIehv4y-QAPWwPDUE7WrRxBP1vwaN68', 'Microsoft Windows', NULL),
(22, 'tariq@gmail.com', '2025-08-12 10:34:43.000000', '2025-08-12 11:38:45.000000', NULL, 3, '2025-08-12 10:34:43', 'desktop', '::1', 'Chrome', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJlbXBsb3llZV9pZCI6MywiZW1haWwiOiJ0YXJpcUBnbWFpbC5jb20iLCJyb2xlIjpbIltcIjFcIl0iXSwidXNlcl90eXBlIjoiQURNSU4iLCJ1c2VyX2lkIjo3LCJpYXQiOjE3NTQ5NzMyODIsImV4cCI6MTc1NTAwMjA4Mn0.Nc5vTI5AQkFcKLTtTABjw15mIfiyGoW6dD4YqBj9Gbg', 'Microsoft Windows', NULL),
(23, 'sakib@gmail.com', '2025-08-12 11:48:45.000000', '2025-08-12 12:08:51.000000', NULL, 3, '2025-08-12 11:48:45', 'desktop', '::1', 'Chrome', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJlbXBsb3llZV9pZCI6MywiZW1haWwiOiJzYWtpYkBnbWFpbC5jb20iLCJyb2xlIjpbNywxXSwidXNlcl90eXBlIjoiQURNSU4iLCJ1c2VyX2lkIjo5LCJpYXQiOjE3NTQ5Nzc3MjUsImV4cCI6MTc1NTAwNjUyNX0.lUXWrfirUevgsl1CDfsVWHlWbm_CL4hGEYExfTAdal8', 'Microsoft Windows', NULL),
(24, 'sakib@gmail.com', '2025-08-12 12:09:01.000000', '2025-08-12 12:12:55.000000', NULL, NULL, '2025-08-12 12:09:01', 'desktop', '::1', 'Chrome', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJlbXBsb3llZV9pZCI6bnVsbCwiZW1haWwiOiJzYWtpYkBnbWFpbC5jb20iLCJyb2xlIjpbMywyXSwidXNlcl90eXBlIjoiVVNFUiIsInVzZXJfaWQiOjgsImlhdCI6MTc1NDk3ODk0MSwiZXhwIjoxNzU1MDA3NzQxfQ.6rThGU7l4g2OdOE5fN4Qc9V9B8KgfrHuZ7V3iUgc6Sk', 'Microsoft Windows', NULL),
(25, 'tariq@gmail.com', '2025-08-12 12:13:05.000000', NULL, NULL, 3, '2025-08-12 12:13:05', 'desktop', '::1', 'Chrome', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJlbXBsb3llZV9pZCI6MywiZW1haWwiOiJ0YXJpcUBnbWFpbC5jb20iLCJyb2xlIjpbMV0sInVzZXJfdHlwZSI6IkFETUlOIiwidXNlcl9pZCI6NywiaWF0IjoxNzU0OTc5MTg1LCJleHAiOjE3NTUwMDc5ODV9.zSbVFFlFBjvAUBYwfLIpndQB8DnC5bxH5Q_tI1-pCQw', 'Microsoft Windows', NULL),
(26, 'tariq@gmail.com', '2025-08-21 05:52:39.000000', '2025-08-21 05:54:57.000000', NULL, 3, '2025-08-21 05:52:39', 'desktop', '115.127.139.233', 'Chrome', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJlbXBsb3llZV9pZCI6MywiZW1haWwiOiJ0YXJpcUBnbWFpbC5jb20iLCJyb2xlIjoiWzFdIiwidXNlcl90eXBlIjoiQURNSU4iLCJ1c2VyX2lkIjo3LCJpYXQiOjE3NTU3NDgzNTksImV4cCI6MTc1NTc3NzE1OX0.D9wH5Ll1lR08DJjEolQDISrtyDmsWFyxyyQMKZYdVqU', 'Microsoft Windows', NULL),
(27, 'tariq@gmail.com', '2025-08-21 05:55:10.000000', '2025-08-21 06:09:57.000000', NULL, 3, '2025-08-21 05:55:10', 'desktop', '115.127.139.233', 'Chrome', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJlbXBsb3llZV9pZCI6MywiZW1haWwiOiJ0YXJpcUBnbWFpbC5jb20iLCJyb2xlIjoiWzFdIiwidXNlcl90eXBlIjoiQURNSU4iLCJ1c2VyX2lkIjo3LCJpYXQiOjE3NTU3NDg1MTAsImV4cCI6MTc1NTc3NzMxMH0.biwazjkKWoNM2m7GDt6OlPjDax2pW_xIEZFSp7GO0e4', 'Microsoft Windows', NULL),
(28, 'tariq@gmail.com', '2025-08-21 06:10:09.000000', '2025-08-21 06:10:25.000000', NULL, 3, '2025-08-21 06:10:09', 'desktop', '115.127.139.233', 'Chrome', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJlbXBsb3llZV9pZCI6MywiZW1haWwiOiJ0YXJpcUBnbWFpbC5jb20iLCJyb2xlIjoiWzFdIiwidXNlcl90eXBlIjoiQURNSU4iLCJ1c2VyX2lkIjo3LCJpYXQiOjE3NTU3NDk0MDksImV4cCI6MTc1NTc3ODIwOX0.QVqx1jyJj9vXJO9tYqmglvIumYyFjkiphC-uEd0zB2U', 'Microsoft Windows', NULL),
(29, 'tariq@gmail.com', '2025-08-21 06:10:39.000000', NULL, NULL, 3, '2025-08-21 06:10:39', 'desktop', '115.127.139.233', 'Chrome', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJlbXBsb3llZV9pZCI6MywiZW1haWwiOiJ0YXJpcUBnbWFpbC5jb20iLCJyb2xlIjoiWzFdIiwidXNlcl90eXBlIjoiQURNSU4iLCJ1c2VyX2lkIjo3LCJpYXQiOjE3NTU3NDk0MzksImV4cCI6MTc1NTc3ODIzOX0.y_laOY_Ic6Fq7k_WSNBq67DDrcbFZygxpMCfWZDEQQc', 'Microsoft Windows', NULL),
(30, 'tariq@gmail.com', '2025-08-21 06:14:05.000000', '2025-08-21 06:15:03.000000', NULL, 3, '2025-08-21 06:14:05', 'desktop', '115.127.139.233', 'Chrome', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJlbXBsb3llZV9pZCI6MywiZW1haWwiOiJ0YXJpcUBnbWFpbC5jb20iLCJyb2xlIjoiWzFdIiwidXNlcl90eXBlIjoiQURNSU4iLCJ1c2VyX2lkIjo3LCJpYXQiOjE3NTU3NDk2NDUsImV4cCI6MTc1NTc3ODQ0NX0.wnBGfT0TpOYbM9cd1itm5O14TpiEVOfBKArwMklAzUE', 'Microsoft Windows', NULL),
(31, 'tariq@gmail.com', '2025-08-21 06:53:49.000000', '2025-08-21 07:01:36.000000', NULL, 3, '2025-08-21 06:53:49', 'desktop', '115.127.139.233', 'Chrome', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJlbXBsb3llZV9pZCI6MywiZW1haWwiOiJ0YXJpcUBnbWFpbC5jb20iLCJyb2xlIjoiWzFdIiwidXNlcl90eXBlIjoiQURNSU4iLCJ1c2VyX2lkIjo3LCJpYXQiOjE3NTU3NTIwMjksImV4cCI6MTc1NTc4MDgyOX0.V8NOEfMtiCA4MGTdfr3UfQZUPlCgO6Wofo3dfmpymuQ', 'Microsoft Windows', NULL),
(32, 'tariq@gmail.com', '2025-08-21 07:01:49.000000', '2025-08-21 07:03:45.000000', NULL, 3, '2025-08-21 07:01:49', 'desktop', '115.127.139.233', 'Chrome', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJlbXBsb3llZV9pZCI6MywiZW1haWwiOiJ0YXJpcUBnbWFpbC5jb20iLCJyb2xlIjoiWzFdIiwidXNlcl90eXBlIjoiQURNSU4iLCJ1c2VyX2lkIjo3LCJpYXQiOjE3NTU3NTI1MDksImV4cCI6MTc1NTc4MTMwOX0.Ro5eJpPG9LzhJsNGmwtHEJoa6wpZm_NRVBaV8pGsEGg', 'Microsoft Windows', NULL),
(33, 'tariq@gmail.com', '2025-08-21 07:10:46.000000', '2025-08-21 07:13:18.000000', NULL, 3, '2025-08-21 07:10:46', 'desktop', '115.127.139.233', 'Chrome', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJlbXBsb3llZV9pZCI6MywiZW1haWwiOiJ0YXJpcUBnbWFpbC5jb20iLCJyb2xlIjoiWzFdIiwidXNlcl90eXBlIjoiQURNSU4iLCJ1c2VyX2lkIjo3LCJpYXQiOjE3NTU3NTMwNDYsImV4cCI6MTc1NTc4MTg0Nn0.ebSXVF0zaUWjPtJzb_Sgm6lFhcol7wcinh3WQomOAu4', 'Microsoft Windows', NULL),
(34, 'tariq@gmail.com', '2025-08-21 07:13:56.000000', NULL, NULL, 3, '2025-08-21 07:13:56', 'desktop', '115.127.139.233', 'Chrome', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJlbXBsb3llZV9pZCI6MywiZW1haWwiOiJ0YXJpcUBnbWFpbC5jb20iLCJyb2xlIjoiWzFdIiwidXNlcl90eXBlIjoiQURNSU4iLCJ1c2VyX2lkIjo3LCJpYXQiOjE3NTU3NTMyMzYsImV4cCI6MTc1NTc4MjAzNn0.nih7jzDXJV_T8eCKiySKLBjONgFqUI_PQXCRKJI1MUU', 'Microsoft Windows', NULL),
(35, 'tariq@gmail.com', '2025-08-21 07:15:47.000000', NULL, NULL, 3, '2025-08-21 07:15:47', 'desktop', '115.127.139.233', 'Chrome', 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJlbXBsb3llZV9pZCI6MywiZW1haWwiOiJ0YXJpcUBnbWFpbC5jb20iLCJyb2xlIjoiWzFdIiwidXNlcl90eXBlIjoiQURNSU4iLCJ1c2VyX2lkIjo3LCJpYXQiOjE3NTU3NTMzNDcsImV4cCI6MTc1NTc4MjE0N30.I8ju3aqRSy4SmY3i7Qr5YBZnPW2EYoRTPnnlhcFmJ4c', 'Microsoft Windows', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `usr_audit_transaction`
--

CREATE TABLE `usr_audit_transaction` (
  `audit_id` bigint(20) NOT NULL,
  `tran_date` datetime NOT NULL,
  `tran_type` varchar(50) NOT NULL,
  `tran_method` varchar(100) DEFAULT NULL,
  `memo_no` varchar(100) DEFAULT NULL,
  `user_id` varchar(20) NOT NULL,
  `action_dt` datetime NOT NULL DEFAULT current_timestamp(),
  `ref_no` varchar(250) DEFAULT NULL,
  `narration` varchar(4000) DEFAULT NULL,
  `user_ip_address` varchar(45) DEFAULT NULL,
  `user_agent` varchar(500) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Triggers `usr_audit_transaction`
--
DELIMITER $$
CREATE TRIGGER `ORDERS_AFTER_DELETE` BEFORE DELETE ON `usr_audit_transaction` FOR EACH ROW BEGIN
    DECLARE V_MASSAGE VARCHAR(10);
    
    -- Set the error message
    SET V_MASSAGE = 'Cannot delete item';
    
    -- Raise an error using SIGNAL
    SIGNAL SQLSTATE '45000'
    SET MESSAGE_TEXT = V_MASSAGE;
    
END
$$
DELIMITER ;

-- --------------------------------------------------------

--
-- Table structure for table `usr_change_password`
--

CREATE TABLE `usr_change_password` (
  `id` int(11) NOT NULL,
  `user_name` varchar(100) DEFAULT NULL,
  `login_name` varchar(100) DEFAULT NULL,
  `old_password` varchar(100) DEFAULT NULL,
  `new_password` varchar(100) DEFAULT NULL,
  `confirm_password` varchar(100) DEFAULT NULL,
  `update_date` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `usr_change_password`
--

INSERT INTO `usr_change_password` (`id`, `user_name`, `login_name`, `old_password`, `new_password`, `confirm_password`, `update_date`) VALUES
(1, 'sakib@gmail.com', '3', 'undefined', '$2a$10$Sfxml61/eoy6xhSRvyCDJ.bl8sZsd/Fnjbyy.dXWDnMidBsH0RKv2', NULL, '2025-08-12 12:08:46');

-- --------------------------------------------------------

--
-- Table structure for table `usr_module_dtl`
--

CREATE TABLE `usr_module_dtl` (
  `module_dtl_id` int(11) NOT NULL,
  `module_mst_id` int(11) NOT NULL,
  `module_dtl_name` varchar(50) DEFAULT NULL,
  `user_name` varchar(50) DEFAULT NULL,
  `action_dt` datetime DEFAULT current_timestamp(),
  `app_page_no` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `usr_module_dtl`
--

INSERT INTO `usr_module_dtl` (`module_dtl_id`, `module_mst_id`, `module_dtl_name`, `user_name`, `action_dt`, `app_page_no`) VALUES
(1, 1, 'Company Information', NULL, '2024-10-24 00:00:00', '/admistration/companyinfo'),
(2, 1, 'Module Information', NULL, '2024-10-24 00:00:00', '/admistration/moduleinfo'),
(3, 1, 'User Creation', NULL, '2024-10-24 00:00:00', '/admistration/usercreation'),
(4, 1, 'User Role Access', NULL, '2024-10-24 00:00:00', '/admistration/userroleaccess'),
(5, 2, 'Project Information', NULL, '2024-10-24 00:00:00', '/setting/projectinfo'),
(6, 2, 'Branch Information', NULL, '2024-10-24 00:00:00', '/setting/branchinfo'),
(7, 2, 'Employee Information', NULL, '2024-10-24 00:00:00', '/setting/employeeinfo'),
(8, 2, 'Department Information', NULL, '2024-10-24 00:00:00', '/setting/departmentinfo'),
(9, 2, 'Designation Information', NULL, '2024-10-24 00:00:00', '/setting/designationinfo'),
(10, 2, 'Document Type Information', NULL, '2024-10-24 00:00:00', '/setting/documenttype'),
(12, 4, 'View all Documents', NULL, '2024-10-24 00:00:00', '/mis/viewalldoc'),
(13, 4, 'Project wise Document Information', NULL, '2024-10-24 00:00:00', '/mis/projectdoc'),
(14, 4, 'Branch wise Document Information', NULL, '2024-10-24 00:00:00', '/mis/branchdoc'),
(15, 4, 'Department wise Document Information', NULL, '2024-10-24 00:00:00', '/mis/departmentdoc'),
(16, 4, 'User wise Document Information', NULL, '2024-10-24 00:00:00', '/mis/userdoc'),
(21, 3, 'Add New Documents', NULL, '2024-12-01 00:00:00', '/AddDocuments'),
(22, 5, 'Help', NULL, '2024-12-08 00:00:00', NULL),
(61, 6, 'Admin Dashboard', NULL, '2025-05-08 00:00:00', NULL),
(62, 7, 'User Dashboard', NULL, '2025-05-08 00:00:00', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `usr_module_mst`
--

CREATE TABLE `usr_module_mst` (
  `module_mst_id` int(11) NOT NULL,
  `module_name` varchar(50) DEFAULT NULL,
  `user_name` varchar(50) DEFAULT NULL,
  `action_dt` datetime DEFAULT current_timestamp(),
  `app_page_no` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `usr_module_mst`
--

INSERT INTO `usr_module_mst` (`module_mst_id`, `module_name`, `user_name`, `action_dt`, `app_page_no`) VALUES
(1, 'Administration', NULL, '2024-10-24 00:00:00', NULL),
(2, 'Settings', NULL, '2024-10-24 00:00:00', NULL),
(3, 'Add New Documents', NULL, '2024-10-24 00:00:00', NULL),
(4, 'MIS Report', NULL, '2024-10-24 00:00:00', NULL),
(5, 'Help', NULL, '2024-10-24 00:00:00', NULL),
(6, 'Admin Dashboard', NULL, '2025-05-08 00:00:00', NULL),
(7, 'User Dashboard', NULL, '2025-05-08 00:00:00', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `usr_role_detail`
--

CREATE TABLE `usr_role_detail` (
  `tran_id` int(11) NOT NULL,
  `role_id` int(11) NOT NULL,
  `module_dtl_id` int(11) NOT NULL,
  `visible_flag` char(10) DEFAULT NULL,
  `write_flag` char(10) DEFAULT NULL,
  `edit_flag` char(10) DEFAULT NULL,
  `read_flag` char(10) DEFAULT NULL,
  `usr_creator` int(11) DEFAULT NULL,
  `usr_updater` int(11) DEFAULT NULL,
  `date_creator` datetime DEFAULT current_timestamp(),
  `date_updater` datetime DEFAULT NULL,
  `machine_creator` varchar(200) DEFAULT NULL,
  `machine_updater` varchar(200) DEFAULT NULL,
  `employee_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `usr_role_detail`
--

INSERT INTO `usr_role_detail` (`tran_id`, `role_id`, `module_dtl_id`, `visible_flag`, `write_flag`, `edit_flag`, `read_flag`, `usr_creator`, `usr_updater`, `date_creator`, `date_updater`, `machine_creator`, `machine_updater`, `employee_id`) VALUES
(1, 1, 19, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(2, 1, 20, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(3, 1, 21, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(4, 1, 22, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(5, 1, 23, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(6, 1, 24, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(7, 1, 1, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(8, 1, 2, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(9, 1, 3, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(10, 1, 4, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(11, 1, 15, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(12, 1, 16, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(13, 1, 17, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(14, 1, 18, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(15, 1, 25, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(16, 1, 26, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(17, 1, 27, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(18, 1, 28, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(19, 1, 29, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(20, 1, 30, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(21, 1, 31, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(22, 1, 32, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(23, 1, 33, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(24, 1, 34, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(25, 1, 35, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(26, 1, 36, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(27, 1, 37, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(28, 1, 38, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(29, 1, 39, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(30, 1, 40, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(31, 1, 41, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(32, 1, 42, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(33, 1, 43, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(34, 1, 44, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(35, 1, 45, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(36, 1, 5, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(37, 1, 7, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(38, 1, 8, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(39, 1, 9, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(40, 1, 10, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(41, 1, 12, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(42, 1, 13, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(43, 1, 14, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(44, 2, 19, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(45, 2, 20, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(46, 2, 21, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(47, 2, 22, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(48, 2, 23, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(49, 2, 24, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(50, 2, 3, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(51, 2, 4, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(52, 2, 25, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(53, 2, 26, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(54, 2, 27, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(55, 2, 28, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(56, 2, 29, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(57, 2, 30, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(58, 2, 5, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(59, 2, 7, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(60, 2, 8, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(61, 2, 9, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(62, 2, 10, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(63, 2, 12, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(64, 2, 13, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(65, 2, 14, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(66, 3, 5, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(67, 3, 7, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(68, 3, 8, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(69, 3, 9, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(70, 3, 10, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(71, 3, 12, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(72, 3, 13, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(73, 3, 14, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(74, 3, 25, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(75, 3, 26, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(76, 3, 36, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(77, 3, 37, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(78, 3, 38, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(79, 3, 39, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(80, 3, 40, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(81, 3, 41, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(82, 3, 35, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(83, 3, 31, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(84, 3, 32, '1', '1', '1', '1', NULL, NULL, '2024-10-31 00:00:00', NULL, NULL, NULL, NULL),
(116, 7, 62, 'false', 'false', 'false', 'false', NULL, NULL, '2025-08-12 10:53:10', NULL, NULL, NULL, NULL),
(117, 7, 61, 'true', 'true', 'true', 'true', NULL, NULL, '2025-08-12 10:53:10', NULL, NULL, NULL, NULL),
(118, 7, 12, 'true', 'true', 'true', 'true', NULL, NULL, '2025-08-12 10:53:11', NULL, NULL, NULL, NULL),
(119, 7, 13, 'true', 'true', 'true', 'true', NULL, NULL, '2025-08-12 10:53:11', NULL, NULL, NULL, NULL),
(120, 7, 14, 'true', 'true', 'true', 'true', NULL, NULL, '2025-08-12 10:53:11', NULL, NULL, NULL, NULL),
(121, 7, 15, 'true', 'true', 'true', 'true', NULL, NULL, '2025-08-12 10:53:11', NULL, NULL, NULL, NULL),
(122, 7, 16, 'true', 'true', 'true', 'true', NULL, NULL, '2025-08-12 10:53:11', NULL, NULL, NULL, NULL),
(123, 7, 21, 'true', 'true', 'true', 'true', NULL, NULL, '2025-08-12 10:53:11', NULL, NULL, NULL, NULL),
(124, 7, 5, 'true', 'true', 'true', 'true', NULL, NULL, '2025-08-12 10:53:11', NULL, NULL, NULL, NULL),
(125, 7, 6, 'true', 'true', 'true', 'true', NULL, NULL, '2025-08-12 10:53:11', NULL, NULL, NULL, NULL),
(126, 7, 7, 'true', 'true', 'true', 'true', NULL, NULL, '2025-08-12 10:53:11', NULL, NULL, NULL, NULL),
(127, 7, 8, 'true', 'true', 'true', 'true', NULL, NULL, '2025-08-12 10:53:11', NULL, NULL, NULL, NULL),
(128, 7, 9, 'true', 'true', 'true', 'true', NULL, NULL, '2025-08-12 10:53:11', NULL, NULL, NULL, NULL),
(129, 7, 10, 'true', 'true', 'true', 'true', NULL, NULL, '2025-08-12 10:53:11', NULL, NULL, NULL, NULL),
(130, 7, 1, 'true', 'true', 'true', 'true', NULL, NULL, '2025-08-12 10:53:11', NULL, NULL, NULL, NULL),
(131, 7, 2, 'true', 'true', 'true', 'true', NULL, NULL, '2025-08-12 10:53:11', NULL, NULL, NULL, NULL),
(132, 7, 3, 'true', 'true', 'true', 'true', NULL, NULL, '2025-08-12 10:53:11', NULL, NULL, NULL, NULL),
(133, 7, 4, 'true', 'true', 'true', 'true', NULL, NULL, '2025-08-12 10:53:11', NULL, NULL, NULL, NULL),
(134, 7, 22, 'true', 'true', 'true', 'true', NULL, NULL, '2025-08-12 10:53:11', NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `usr_role_master`
--

CREATE TABLE `usr_role_master` (
  `role_id` int(11) NOT NULL,
  `role_name` varchar(50) DEFAULT NULL,
  `role_desc` varchar(200) DEFAULT NULL,
  `user_id` varchar(4) DEFAULT NULL,
  `usr_creator` int(11) DEFAULT NULL,
  `usr_updater` int(11) DEFAULT NULL,
  `date_creator` datetime DEFAULT current_timestamp(),
  `date_updater` datetime DEFAULT NULL,
  `machine_creator` varchar(200) DEFAULT NULL,
  `machine_updater` varchar(200) DEFAULT NULL,
  `status` varchar(1) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `usr_role_master`
--

INSERT INTO `usr_role_master` (`role_id`, `role_name`, `role_desc`, `user_id`, `usr_creator`, `usr_updater`, `date_creator`, `date_updater`, `machine_creator`, `machine_updater`, `status`) VALUES
(1, 'Admin', 'administration', '1', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(2, 'Branch manager', 'Branch manager', '1', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(3, 'Store officer', 'Store officer', '1', NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(7, 'SUPER ADMIN', 'All Sub module Access', '3', NULL, NULL, '2025-08-12 00:15:02', NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `usr_users_info`
--

CREATE TABLE `usr_users_info` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(191) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `phone_number` varchar(20) DEFAULT NULL,
  `user_status` varchar(7) DEFAULT NULL,
  `user_type` varchar(40) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `create_time` varchar(200) DEFAULT NULL,
  `updated_at` datetime DEFAULT NULL,
  `employee_id` int(11) DEFAULT NULL,
  `roles` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`roles`))
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `usr_users_info`
--

INSERT INTO `usr_users_info` (`id`, `name`, `email`, `password`, `phone_number`, `user_status`, `user_type`, `created_at`, `create_time`, `updated_at`, `employee_id`, `roles`) VALUES
(1, 'Administrative User', 'admin@gmail.com', '$2y$12$EYFzf6DaRgIrQH7OT.kjpejDiBkNRnYb/0UnL8abVuQ9D89gKSU8C', '01720834873', 'VALID', 'ADMIN', NULL, NULL, '2024-06-09 00:00:00', 1001, '[1, 2]'),
(6, 'Dhaka Motors', 'dhakamotors@gmail.com', '$2y$12$EYFzf6DaRgIrQH7OT.kjpejDiBkNRnYb/0UnL8abVuQ9D89gKSU8C', '01720834873', 'VALID', 'ADMIN', '2024-06-23 00:00:00', NULL, NULL, 1001, '[1]'),
(7, 'Demo User', 'tariq@gmail.com', '$2b$10$LkjR7aSYNW2N.89p1Jg9MODZXL9ljSXZWtpwUz1he5POcP1TQFb.G', '01720834873', 'VALID', 'ADMIN', '2024-11-17 00:00:00', NULL, NULL, 3, '[1]'),
(8, 'MD. SABUJ HOSSAIN', 'sakib@gmail.com', '$2a$10$Sfxml61/eoy6xhSRvyCDJ.bl8sZsd/Fnjbyy.dXWDnMidBsH0RKv2', '01720834873', 'VALID', 'USER', '2024-12-08 00:00:00', NULL, NULL, NULL, '[3, 2]'),
(9, 'Tariqul Islam Sakib', 'sakib@gmail.com', '$2a$10$Sfxml61/eoy6xhSRvyCDJ.bl8sZsd/Fnjbyy.dXWDnMidBsH0RKv2', 'undefined', 'VALID', 'ADMIN', '2025-08-12 11:37:00', NULL, NULL, 3, '[7, 1]');

-- --------------------------------------------------------

--
-- Table structure for table `usr_user_role`
--

CREATE TABLE `usr_user_role` (
  `user_id` int(11) DEFAULT NULL,
  `role_id` int(11) NOT NULL,
  `module_id` int(11) DEFAULT NULL,
  `enable_flag` char(1) DEFAULT NULL,
  `service_id` int(11) DEFAULT NULL,
  `company_id` int(11) DEFAULT NULL,
  `usr_creator` int(11) DEFAULT NULL,
  `usr_updater` int(11) DEFAULT NULL,
  `date_creator` datetime DEFAULT current_timestamp(),
  `date_updater` datetime DEFAULT NULL,
  `machine_creator` varchar(200) DEFAULT NULL,
  `machine_updater` varchar(200) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `usr_user_role`
--

INSERT INTO `usr_user_role` (`user_id`, `role_id`, `module_id`, `enable_flag`, `service_id`, `company_id`, `usr_creator`, `usr_updater`, `date_creator`, `date_updater`, `machine_creator`, `machine_updater`) VALUES
(7, 1, NULL, NULL, NULL, NULL, NULL, NULL, '2024-11-17 00:00:00', NULL, NULL, NULL),
(8, 2, NULL, NULL, NULL, NULL, NULL, NULL, '2024-12-08 00:00:00', NULL, NULL, NULL),
(8, 3, NULL, NULL, NULL, NULL, NULL, NULL, '2024-12-08 00:00:00', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_all_documents`
-- (See below for the actual view)
--
CREATE TABLE `vw_all_documents` (
`TRAN_MST_ID` bigint(20)
,`PROJECT_CODE` varchar(4)
,`PROJECT_NAME` varchar(40)
,`BRANCH_ID` varchar(17)
,`BRANCH_NAME` varchar(60)
,`DEPT_ID` int(11)
,`DEPT_NAME` varchar(50)
,`FILE_NAME` varchar(150)
,`POLICY_NO` varchar(250)
,`DOC_TYPE` int(11)
,`USER_ID` smallint(6)
,`DTLS_FILE_NM` varchar(1500)
,`FILE_PATH` varchar(150)
,`ACCESSIBILITY` varchar(20)
,`ENTRY_DATE` datetime
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_category_wise_files`
-- (See below for the actual view)
--
CREATE TABLE `vw_category_wise_files` (
`DOC_TYPE` int(11)
,`DOC_TYPE_NAME` varchar(200)
,`NO_OF_FILES` decimal(42,0)
,`USER_ID` smallint(6)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_dashboard_details`
-- (See below for the actual view)
--
CREATE TABLE `vw_dashboard_details` (
`NO_OF_ACTIVE_USERS` decimal(42,0)
,`TOT_NO_OF_FILES` decimal(42,0)
,`TOT_NO_OF_VIEW` decimal(42,0)
,`TOT_NO_OF_DOWNLOAD` decimal(42,0)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_department_wise_files`
-- (See below for the actual view)
--
CREATE TABLE `vw_department_wise_files` (
`DEPT_ID` int(11)
,`DEPT_NAME` varchar(50)
,`NO_OF_FILES` decimal(42,0)
,`USER_ID` smallint(6)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_doa_file_details`
-- (See below for the actual view)
--
CREATE TABLE `vw_doa_file_details` (
`TRAN_MST_ID` bigint(20)
,`TRAN_DTL_ID` bigint(20)
,`PROJECT_CODE` varchar(4)
,`PROJECT_NAME` varchar(40)
,`BRANCH_ID` varchar(17)
,`BRANCH_NAME` varchar(60)
,`DEPT_ID` int(11)
,`DEPT_NAME` varchar(50)
,`DOC_TYPE` int(11)
,`DOC_CAT` varchar(200)
,`USER_ID` smallint(6)
,`POLICY_NO` varchar(250)
,`FILE_NAME` varchar(150)
,`ACCESSIBILITY` varchar(20)
,`DTLS_FILE_NAME` varchar(1500)
,`FILE_PATH` varchar(150)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_mostly_downloaded_document`
-- (See below for the actual view)
--
CREATE TABLE `vw_mostly_downloaded_document` (
`TRAN_DTL_ID` bigint(20)
,`FILE_NAME` varchar(100)
,`FILE_PATH` varchar(150)
,`MAX_DOWNLOAD` char(1)
,`NO_OF_VIEW` bigint(21)
,`USER_ID` smallint(6)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_mostly_viewed_document`
-- (See below for the actual view)
--
CREATE TABLE `vw_mostly_viewed_document` (
`TRAN_DTL_ID` bigint(20)
,`FILE_NAME` varchar(100)
,`FILE_PATH` varchar(150)
,`MAX_VIEWS` char(1)
,`NO_OF_VIEW` bigint(21)
,`USER_ID` smallint(6)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_recently_added_documents`
-- (See below for the actual view)
--
CREATE TABLE `vw_recently_added_documents` (
`TRAN_DTL_ID` bigint(20)
,`TRAN_MST_ID` bigint(20)
,`FILE_PATH` varchar(150)
,`FILE_SIZE` bigint(20)
,`ACCESSIBILITY` varchar(20)
,`ENTRY_DATE` datetime
,`FILE_NAME` varchar(1500)
,`USER_ID` smallint(6)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_user_dashboard_details`
-- (See below for the actual view)
--
CREATE TABLE `vw_user_dashboard_details` (
`NO_OF_ACTIVE_USERS` decimal(42,0)
,`TOT_NO_OF_FILES` decimal(42,0)
,`TOT_NO_OF_VIEW` decimal(42,0)
,`TOT_NO_OF_DOWNLOAD` decimal(42,0)
,`USER_ID` bigint(20)
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `vw_user_module_access`
-- (See below for the actual view)
--
CREATE TABLE `vw_user_module_access` (
`role_id` int(11)
,`role_name` varchar(50)
,`module_dtl_id` int(11)
,`module_mst_id` int(11)
,`module_name` varchar(50)
,`module_dtl_name` varchar(50)
,`visible_flag` char(10)
,`write_flag` char(10)
,`read_flag` char(10)
,`edit_flag` char(10)
);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `doa_dashboard_view`
--
ALTER TABLE `doa_dashboard_view`
  ADD PRIMARY KEY (`tran_id`);

--
-- Indexes for table `doa_document_type`
--
ALTER TABLE `doa_document_type`
  ADD PRIMARY KEY (`doc_no`);

--
-- Indexes for table `doa_file_details`
--
ALTER TABLE `doa_file_details`
  ADD PRIMARY KEY (`tran_dtl_id`);

--
-- Indexes for table `doa_file_master`
--
ALTER TABLE `doa_file_master`
  ADD PRIMARY KEY (`tran_mst_id`);

--
-- Indexes for table `hrm_branch_info`
--
ALTER TABLE `hrm_branch_info`
  ADD PRIMARY KEY (`branch_id`);

--
-- Indexes for table `hrm_company_info`
--
ALTER TABLE `hrm_company_info`
  ADD PRIMARY KEY (`com_id`);

--
-- Indexes for table `hrm_company_info_dtl`
--
ALTER TABLE `hrm_company_info_dtl`
  ADD PRIMARY KEY (`br_id`);

--
-- Indexes for table `hrm_department_info`
--
ALTER TABLE `hrm_department_info`
  ADD PRIMARY KEY (`dept_id`);

--
-- Indexes for table `hrm_designation_info`
--
ALTER TABLE `hrm_designation_info`
  ADD PRIMARY KEY (`desig_id`);

--
-- Indexes for table `hrm_employee_info`
--
ALTER TABLE `hrm_employee_info`
  ADD PRIMARY KEY (`employee_id`);

--
-- Indexes for table `hrm_project_info`
--
ALTER TABLE `hrm_project_info`
  ADD PRIMARY KEY (`project_code`);

--
-- Indexes for table `usr_audit_trail`
--
ALTER TABLE `usr_audit_trail`
  ADD PRIMARY KEY (`TRAN_ID`);

--
-- Indexes for table `usr_audit_transaction`
--
ALTER TABLE `usr_audit_transaction`
  ADD PRIMARY KEY (`audit_id`);

--
-- Indexes for table `usr_change_password`
--
ALTER TABLE `usr_change_password`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `usr_module_dtl`
--
ALTER TABLE `usr_module_dtl`
  ADD PRIMARY KEY (`module_dtl_id`);

--
-- Indexes for table `usr_module_mst`
--
ALTER TABLE `usr_module_mst`
  ADD PRIMARY KEY (`module_mst_id`);

--
-- Indexes for table `usr_role_detail`
--
ALTER TABLE `usr_role_detail`
  ADD PRIMARY KEY (`tran_id`);

--
-- Indexes for table `usr_role_master`
--
ALTER TABLE `usr_role_master`
  ADD PRIMARY KEY (`role_id`);

--
-- Indexes for table `usr_users_info`
--
ALTER TABLE `usr_users_info`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `doa_dashboard_view`
--
ALTER TABLE `doa_dashboard_view`
  MODIFY `tran_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `doa_document_type`
--
ALTER TABLE `doa_document_type`
  MODIFY `doc_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `doa_file_details`
--
ALTER TABLE `doa_file_details`
  MODIFY `tran_dtl_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `doa_file_master`
--
ALTER TABLE `doa_file_master`
  MODIFY `tran_mst_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `hrm_branch_info`
--
ALTER TABLE `hrm_branch_info`
  MODIFY `branch_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `hrm_company_info`
--
ALTER TABLE `hrm_company_info`
  MODIFY `com_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `hrm_company_info_dtl`
--
ALTER TABLE `hrm_company_info_dtl`
  MODIFY `br_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `hrm_department_info`
--
ALTER TABLE `hrm_department_info`
  MODIFY `dept_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `hrm_designation_info`
--
ALTER TABLE `hrm_designation_info`
  MODIFY `desig_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `hrm_employee_info`
--
ALTER TABLE `hrm_employee_info`
  MODIFY `employee_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `hrm_project_info`
--
ALTER TABLE `hrm_project_info`
  MODIFY `project_code` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `usr_audit_trail`
--
ALTER TABLE `usr_audit_trail`
  MODIFY `TRAN_ID` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=36;

--
-- AUTO_INCREMENT for table `usr_audit_transaction`
--
ALTER TABLE `usr_audit_transaction`
  MODIFY `audit_id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `usr_change_password`
--
ALTER TABLE `usr_change_password`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `usr_module_dtl`
--
ALTER TABLE `usr_module_dtl`
  MODIFY `module_dtl_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=63;

--
-- AUTO_INCREMENT for table `usr_module_mst`
--
ALTER TABLE `usr_module_mst`
  MODIFY `module_mst_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `usr_role_detail`
--
ALTER TABLE `usr_role_detail`
  MODIFY `tran_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=135;

--
-- AUTO_INCREMENT for table `usr_role_master`
--
ALTER TABLE `usr_role_master`
  MODIFY `role_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `usr_users_info`
--
ALTER TABLE `usr_users_info`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

-- --------------------------------------------------------

--
-- Structure for view `vw_all_documents`
--
DROP TABLE IF EXISTS `vw_all_documents`;

CREATE ALGORITHM=UNDEFINED DEFINER=`infotech`@`localhost` SQL SECURITY DEFINER VIEW `vw_all_documents`  AS SELECT `a`.`tran_mst_id` AS `TRAN_MST_ID`, `a`.`project_code` AS `PROJECT_CODE`, `c`.`project_name` AS `PROJECT_NAME`, `a`.`branch_id` AS `BRANCH_ID`, `d`.`branch_name` AS `BRANCH_NAME`, `a`.`dept_id` AS `DEPT_ID`, `e`.`dept_name` AS `DEPT_NAME`, `a`.`file_name` AS `FILE_NAME`, `a`.`policy_no` AS `POLICY_NO`, `a`.`doc_type` AS `DOC_TYPE`, `a`.`user_id` AS `USER_ID`, `b`.`file_name` AS `DTLS_FILE_NM`, `b`.`file_path` AS `FILE_PATH`, `b`.`accessibility` AS `ACCESSIBILITY`, `b`.`entry_date` AS `ENTRY_DATE` FROM (((((`doa_file_master` `a` left join `doa_file_details` `b` on(`a`.`tran_mst_id` = `b`.`tran_mst_id`)) left join `hrm_project_info` `c` on(`a`.`project_code` = `c`.`project_code`)) left join `hrm_branch_info` `d` on(`a`.`branch_id` = `d`.`branch_id`)) left join `hrm_department_info` `e` on(`a`.`dept_id` = `e`.`dept_id`)) left join `doa_document_type` `f` on(`a`.`doc_type` = `f`.`doc_no`)) ORDER BY `a`.`tran_mst_id` DESC ;

-- --------------------------------------------------------

--
-- Structure for view `vw_category_wise_files`
--
DROP TABLE IF EXISTS `vw_category_wise_files`;

CREATE ALGORITHM=UNDEFINED DEFINER=`infotech`@`localhost` SQL SECURITY DEFINER VIEW `vw_category_wise_files`  AS SELECT `t`.`DOC_TYPE` AS `DOC_TYPE`, `t`.`DOC_TYPE_NAME` AS `DOC_TYPE_NAME`, sum(`t`.`NO_OF_FILES`) AS `NO_OF_FILES`, `t`.`USER_ID` AS `USER_ID` FROM (select `a`.`doc_type` AS `DOC_TYPE`,`c`.`doc_type` AS `DOC_TYPE_NAME`,count(`b`.`file_path`) AS `NO_OF_FILES`,`a`.`user_id` AS `USER_ID` from ((`doa_file_master` `a` join `doa_file_details` `b` on(`a`.`tran_mst_id` = `b`.`tran_mst_id`)) join `doa_document_type` `c` on(`a`.`doc_type` = `c`.`doc_no`)) group by `a`.`doc_type`,`c`.`doc_type`,`a`.`user_id` limit 10) AS `t` GROUP BY `t`.`DOC_TYPE`, `t`.`DOC_TYPE_NAME`, `t`.`USER_ID` ORDER BY `t`.`DOC_TYPE` ASC ;

-- --------------------------------------------------------

--
-- Structure for view `vw_dashboard_details`
--
DROP TABLE IF EXISTS `vw_dashboard_details`;

CREATE ALGORITHM=UNDEFINED DEFINER=`infotech`@`localhost` SQL SECURITY DEFINER VIEW `vw_dashboard_details`  AS SELECT sum(`t`.`NO_OF_ACTIVE_USERS`) AS `NO_OF_ACTIVE_USERS`, sum(`t`.`TOT_NO_OF_FILES`) AS `TOT_NO_OF_FILES`, sum(`t`.`TOT_NO_OF_VIEW`) AS `TOT_NO_OF_VIEW`, sum(`t`.`TOT_NO_OF_DOWNLOAD`) AS `TOT_NO_OF_DOWNLOAD` FROM (select 0 AS `NO_OF_ACTIVE_USERS`,0 AS `TOT_NO_OF_FILES`,count(`doa_dashboard_view`.`view_yn`) AS `TOT_NO_OF_VIEW`,0 AS `TOT_NO_OF_DOWNLOAD` from `doa_dashboard_view` where `doa_dashboard_view`.`view_yn` = 'Y' union all select 0 AS `NO_OF_ACTIVE_USERS`,0 AS `TOT_NO_OF_FILES`,0 AS `TOT_NO_OF_VIEW`,count(`doa_dashboard_view`.`download_yn`) AS `TOT_NO_OF_DOWNLOAD` from `doa_dashboard_view` where `doa_dashboard_view`.`download_yn` = 'Y' union all select 0 AS `NO_OF_ACTIVE_USERS`,count(`doa_file_details`.`tran_dtl_id`) AS `TOT_NO_OF_FILES`,0 AS `TOT_NO_OF_VIEW`,0 AS `TOT_NO_OF_DOWNLOAD` from `doa_file_details` where `doa_file_details`.`file_path` is not null union all select count(distinct `usr_audit_trail`.`USER_NAME`) AS `NO_OF_ACTIVE_USERS`,0 AS `TOT_NO_OF_FILES`,0 AS `TOT_NO_OF_VIEW`,0 AS `TOT_NO_OF_DOWNLOAD` from `usr_audit_trail` where `usr_audit_trail`.`ACCESS_TIME` >= current_timestamp() - interval 15 minute and `usr_audit_trail`.`EXIT_TIME` is null) AS `t` ;

-- --------------------------------------------------------

--
-- Structure for view `vw_department_wise_files`
--
DROP TABLE IF EXISTS `vw_department_wise_files`;

CREATE ALGORITHM=UNDEFINED DEFINER=`infotech`@`localhost` SQL SECURITY DEFINER VIEW `vw_department_wise_files`  AS SELECT `t`.`DEPT_ID` AS `DEPT_ID`, `t`.`DEPT_NAME` AS `DEPT_NAME`, sum(`t`.`NO_OF_FILES`) AS `NO_OF_FILES`, `t`.`USER_ID` AS `USER_ID` FROM (select `a`.`dept_id` AS `DEPT_ID`,`c`.`dept_name` AS `DEPT_NAME`,count(`b`.`file_path`) AS `NO_OF_FILES`,`a`.`user_id` AS `USER_ID` from ((`doa_file_master` `a` join `doa_file_details` `b` on(`a`.`tran_mst_id` = `b`.`tran_mst_id`)) join `hrm_department_info` `c` on(`a`.`dept_id` = `c`.`dept_id`)) group by `a`.`dept_id`,`c`.`dept_name`,`a`.`user_id` limit 10) AS `t` GROUP BY `t`.`DEPT_ID`, `t`.`DEPT_NAME`, `t`.`USER_ID` ORDER BY `t`.`DEPT_ID` ASC ;

-- --------------------------------------------------------

--
-- Structure for view `vw_doa_file_details`
--
DROP TABLE IF EXISTS `vw_doa_file_details`;

CREATE ALGORITHM=UNDEFINED DEFINER=`infotech`@`localhost` SQL SECURITY DEFINER VIEW `vw_doa_file_details`  AS SELECT `a`.`tran_mst_id` AS `TRAN_MST_ID`, `b`.`tran_dtl_id` AS `TRAN_DTL_ID`, `a`.`project_code` AS `PROJECT_CODE`, `c`.`project_name` AS `PROJECT_NAME`, `a`.`branch_id` AS `BRANCH_ID`, `d`.`branch_name` AS `BRANCH_NAME`, `a`.`dept_id` AS `DEPT_ID`, `e`.`dept_name` AS `DEPT_NAME`, `a`.`doc_type` AS `DOC_TYPE`, `f`.`doc_type` AS `DOC_CAT`, `a`.`user_id` AS `USER_ID`, `a`.`policy_no` AS `POLICY_NO`, `a`.`file_name` AS `FILE_NAME`, `b`.`accessibility` AS `ACCESSIBILITY`, `b`.`file_name` AS `DTLS_FILE_NAME`, `b`.`file_path` AS `FILE_PATH` FROM (((((`doa_file_master` `a` left join `doa_file_details` `b` on(`a`.`tran_mst_id` = `b`.`tran_mst_id`)) left join `hrm_project_info` `c` on(`a`.`project_code` = `c`.`project_code`)) left join `hrm_branch_info` `d` on(`a`.`branch_id` = `d`.`branch_id`)) left join `hrm_department_info` `e` on(`a`.`dept_id` = `e`.`dept_id`)) left join `doa_document_type` `f` on(`a`.`doc_type` = `f`.`doc_no`)) ORDER BY `a`.`tran_mst_id` ASC, `b`.`tran_dtl_id` ASC ;

-- --------------------------------------------------------

--
-- Structure for view `vw_mostly_downloaded_document`
--
DROP TABLE IF EXISTS `vw_mostly_downloaded_document`;

CREATE ALGORITHM=UNDEFINED DEFINER=`infotech`@`localhost` SQL SECURITY DEFINER VIEW `vw_mostly_downloaded_document`  AS SELECT `t`.`TRAN_DTL_ID` AS `TRAN_DTL_ID`, `t`.`FILE_NAME` AS `FILE_NAME`, `t`.`FILE_PATH` AS `FILE_PATH`, `t`.`MAX_DOWNLOAD` AS `MAX_DOWNLOAD`, `t`.`NO_OF_VIEW` AS `NO_OF_VIEW`, `t`.`USER_ID` AS `USER_ID` FROM (select `b`.`tran_dtl_id` AS `TRAN_DTL_ID`,`a`.`file_name` AS `FILE_NAME`,`b`.`file_path` AS `FILE_PATH`,max(`a`.`download_yn`) AS `MAX_DOWNLOAD`,count(`a`.`download_yn`) AS `NO_OF_VIEW`,`c`.`user_id` AS `USER_ID` from ((`doa_dashboard_view` `a` join `doa_file_details` `b` on(`a`.`file_id` = `b`.`tran_dtl_id`)) join `doa_file_master` `c` on(`b`.`tran_mst_id` = `c`.`tran_mst_id`)) where `a`.`download_yn` = 'Y' group by `b`.`tran_dtl_id`,`a`.`file_name`,`b`.`file_path`,`c`.`user_id` order by max(`a`.`download_yn`) desc limit 5) AS `t` ;

-- --------------------------------------------------------

--
-- Structure for view `vw_mostly_viewed_document`
--
DROP TABLE IF EXISTS `vw_mostly_viewed_document`;

CREATE ALGORITHM=UNDEFINED DEFINER=`infotech`@`localhost` SQL SECURITY DEFINER VIEW `vw_mostly_viewed_document`  AS SELECT `b`.`tran_dtl_id` AS `TRAN_DTL_ID`, `a`.`file_name` AS `FILE_NAME`, `b`.`file_path` AS `FILE_PATH`, max(`a`.`view_yn`) AS `MAX_VIEWS`, count(`a`.`view_yn`) AS `NO_OF_VIEW`, max(`c`.`user_id`) AS `USER_ID` FROM ((`doa_dashboard_view` `a` join `doa_file_details` `b` on(`a`.`file_id` = `b`.`tran_dtl_id`)) join `doa_file_master` `c` on(`b`.`tran_mst_id` = `c`.`tran_mst_id`)) WHERE `a`.`view_yn` = 'Y' GROUP BY `b`.`tran_dtl_id`, `a`.`file_name`, `b`.`file_path` ORDER BY count(`a`.`view_yn`) DESC LIMIT 0, 5 ;

-- --------------------------------------------------------

--
-- Structure for view `vw_recently_added_documents`
--
DROP TABLE IF EXISTS `vw_recently_added_documents`;

CREATE ALGORITHM=UNDEFINED DEFINER=`infotech`@`localhost` SQL SECURITY DEFINER VIEW `vw_recently_added_documents`  AS SELECT `t`.`TRAN_DTL_ID` AS `TRAN_DTL_ID`, `t`.`TRAN_MST_ID` AS `TRAN_MST_ID`, `t`.`FILE_PATH` AS `FILE_PATH`, `t`.`FILE_SIZE` AS `FILE_SIZE`, `t`.`ACCESSIBILITY` AS `ACCESSIBILITY`, `t`.`ENTRY_DATE` AS `ENTRY_DATE`, `t`.`FILE_NAME` AS `FILE_NAME`, `t`.`USER_ID` AS `USER_ID` FROM (select `a`.`tran_dtl_id` AS `TRAN_DTL_ID`,`a`.`tran_mst_id` AS `TRAN_MST_ID`,`a`.`file_path` AS `FILE_PATH`,`a`.`file_size` AS `FILE_SIZE`,`a`.`accessibility` AS `ACCESSIBILITY`,`a`.`entry_date` AS `ENTRY_DATE`,`a`.`file_name` AS `FILE_NAME`,`b`.`user_id` AS `USER_ID` from (`doa_file_details` `a` left join `doa_file_master` `b` on(`a`.`tran_mst_id` = `b`.`tran_mst_id`)) order by `a`.`tran_dtl_id` desc limit 5) AS `t` ;

-- --------------------------------------------------------

--
-- Structure for view `vw_user_dashboard_details`
--
DROP TABLE IF EXISTS `vw_user_dashboard_details`;

CREATE ALGORITHM=UNDEFINED DEFINER=`infotech`@`localhost` SQL SECURITY DEFINER VIEW `vw_user_dashboard_details`  AS SELECT sum(`t`.`NO_OF_ACTIVE_USERS`) AS `NO_OF_ACTIVE_USERS`, sum(`t`.`TOT_NO_OF_FILES`) AS `TOT_NO_OF_FILES`, sum(`t`.`TOT_NO_OF_VIEW`) AS `TOT_NO_OF_VIEW`, sum(`t`.`TOT_NO_OF_DOWNLOAD`) AS `TOT_NO_OF_DOWNLOAD`, `t`.`USER_ID` AS `USER_ID` FROM (select 0 AS `NO_OF_ACTIVE_USERS`,0 AS `TOT_NO_OF_FILES`,count(`a`.`view_yn`) AS `TOT_NO_OF_VIEW`,0 AS `TOT_NO_OF_DOWNLOAD`,`c`.`user_id` AS `USER_ID` from ((`doa_dashboard_view` `a` join `doa_file_details` `b` on(`a`.`file_id` = `b`.`tran_dtl_id`)) join `doa_file_master` `c` on(`b`.`tran_mst_id` = `c`.`tran_mst_id`)) where `a`.`view_yn` = 'Y' group by `c`.`user_id` union all select 0 AS `NO_OF_ACTIVE_USERS`,0 AS `TOT_NO_OF_FILES`,0 AS `TOT_NO_OF_VIEW`,count(`a`.`download_yn`) AS `TOT_NO_OF_DOWNLOAD`,`c`.`user_id` AS `USER_ID` from ((`doa_dashboard_view` `a` join `doa_file_details` `b` on(`a`.`file_id` = `b`.`tran_dtl_id`)) join `doa_file_master` `c` on(`b`.`tran_mst_id` = `c`.`tran_mst_id`)) where `a`.`download_yn` = 'Y' group by `c`.`user_id` union all select 0 AS `NO_OF_ACTIVE_USERS`,count(`b`.`tran_dtl_id`) AS `TOT_NO_OF_FILES`,0 AS `TOT_NO_OF_VIEW`,0 AS `TOT_NO_OF_DOWNLOAD`,`c`.`user_id` AS `USER_ID` from (`doa_file_details` `b` join `doa_file_master` `c` on(`b`.`tran_mst_id` = `c`.`tran_mst_id`)) group by `c`.`user_id` union all select count(distinct `usr_audit_trail`.`USER_NAME`) AS `NO_OF_ACTIVE_USERS`,0 AS `TOT_NO_OF_FILES`,0 AS `TOT_NO_OF_VIEW`,0 AS `TOT_NO_OF_DOWNLOAD`,`usr_audit_trail`.`USER_ID` AS `USER_ID` from `usr_audit_trail` where `usr_audit_trail`.`ACCESS_TIME` >= current_timestamp() - interval 15 minute and `usr_audit_trail`.`EXIT_TIME` is null group by `usr_audit_trail`.`USER_ID`) AS `t` GROUP BY `t`.`USER_ID` ;

-- --------------------------------------------------------

--
-- Structure for view `vw_user_module_access`
--
DROP TABLE IF EXISTS `vw_user_module_access`;

CREATE ALGORITHM=UNDEFINED DEFINER=`infotech`@`localhost` SQL SECURITY DEFINER VIEW `vw_user_module_access`  AS SELECT `a`.`role_id` AS `role_id`, `a`.`role_name` AS `role_name`, `b`.`module_dtl_id` AS `module_dtl_id`, `d`.`module_mst_id` AS `module_mst_id`, `d`.`module_name` AS `module_name`, `c`.`module_dtl_name` AS `module_dtl_name`, `b`.`visible_flag` AS `visible_flag`, `b`.`write_flag` AS `write_flag`, `b`.`read_flag` AS `read_flag`, `b`.`edit_flag` AS `edit_flag` FROM (((`usr_role_master` `a` join `usr_role_detail` `b` on(`a`.`role_id` = `b`.`role_id`)) join `usr_module_dtl` `c` on(`b`.`module_dtl_id` = `c`.`module_dtl_id`)) join `usr_module_mst` `d` on(`c`.`module_mst_id` = `d`.`module_mst_id`)) ;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
