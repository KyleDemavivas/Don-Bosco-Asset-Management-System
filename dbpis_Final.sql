-- phpMyAdmin SQL Dump
-- version 4.9.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Oct 07, 2025 at 12:31 PM
-- Server version: 10.4.8-MariaDB
-- PHP Version: 7.3.11

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
SET AUTOCOMMIT = 0;
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `dbpis`
--

-- --------------------------------------------------------

--
-- Table structure for table `dbpis_department`
--

CREATE TABLE `dbpis_department` (
  `dept_id` int(11) NOT NULL,
  `dept_name` varchar(255) DEFAULT NULL,
  `dept_group` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `dbpis_department`
--

INSERT INTO `dbpis_department` (`dept_id`, `dept_name`, `dept_group`) VALUES
(1, 'College Department', 'Teaching'),
(2, 'Purchase Department', 'Non-Teaching'),
(3, 'Administrative Department', 'Admin'),
(4, 'Asset Management', 'Staff\r\n                                                                  ');

-- --------------------------------------------------------

--
-- Table structure for table `dbpis_df`
--

CREATE TABLE `dbpis_df` (
  `df_no` int(11) NOT NULL,
  `staff_id` varchar(50) NOT NULL,
  `dept_id` int(11) NOT NULL,
  `unit_id` int(11) NOT NULL,
  `df_date` date NOT NULL,
  `df_reqstby` varchar(100) DEFAULT NULL,
  `rr_no` int(11) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `dbpis_df`
--

INSERT INTO `dbpis_df` (`df_no`, `staff_id`, `dept_id`, `unit_id`, `df_date`, `df_reqstby`, `rr_no`, `updated_at`) VALUES
(3, 'Joey R. Siervo', 1, 101, '2025-09-12', 'Mark C. Garcia', 4, '2025-09-12 02:50:57'),
(4, 'Axel Rei E. Cayno', 1, 103, '2025-09-12', 'Mark C. Garcia', 6, '2025-09-12 03:25:12');

-- --------------------------------------------------------

--
-- Table structure for table `dbpis_df_details`
--

CREATE TABLE `dbpis_df_details` (
  `df_details_id` int(11) NOT NULL,
  `df_no` int(11) DEFAULT NULL,
  `it_no` int(11) DEFAULT NULL,
  `df_qty` int(11) DEFAULT NULL,
  `df_unit` varchar(50) DEFAULT NULL,
  `df_amount` decimal(10,2) DEFAULT NULL,
  `eq_no` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `dbpis_df_details`
--

INSERT INTO `dbpis_df_details` (`df_details_id`, `df_no`, `it_no`, `df_qty`, `df_unit`, `df_amount`, `eq_no`, `created_at`, `updated_at`) VALUES
(7, 3, 10001, 5, 'sets', '500.00', NULL, '2025-09-12 02:50:57', '2025-09-12 02:50:57'),
(8, 4, 10003, 1, 'pcs', '10000.00', '6', '2025-09-12 03:25:12', '2025-09-12 03:25:12'),
(9, 4, 10003, 1, 'pcs', '10000.00', '7', '2025-09-12 03:25:12', '2025-09-12 03:25:12'),
(10, 4, 10003, 1, 'pcs', '10000.00', '8', '2025-09-12 03:25:12', '2025-09-12 03:25:12'),
(11, 4, 10003, 1, 'pcs', '10000.00', '9', '2025-09-12 03:25:12', '2025-09-12 03:25:12'),
(12, 4, 10003, 1, 'pcs', '10000.00', '10', '2025-09-12 03:25:12', '2025-09-12 03:25:12'),
(13, 4, 10003, 1, 'pcs', '10000.00', '11', '2025-09-12 03:25:12', '2025-09-12 03:25:12'),
(14, 4, 10003, 1, 'pcs', '10000.00', '12', '2025-09-12 03:25:12', '2025-09-12 03:25:12'),
(15, 4, 10003, 1, 'pcs', '10000.00', '13', '2025-09-12 03:25:12', '2025-09-12 03:25:12'),
(16, 4, 10003, 1, 'pcs', '10000.00', '14', '2025-09-12 03:25:12', '2025-09-12 03:25:12'),
(17, 4, 10003, 1, 'pcs', '10000.00', '15', '2025-09-12 03:25:12', '2025-09-12 03:25:12');

-- --------------------------------------------------------

--
-- Table structure for table `dbpis_eq_tagging`
--

CREATE TABLE `dbpis_eq_tagging` (
  `eq_no` int(11) NOT NULL,
  `emp_id` varchar(50) DEFAULT NULL,
  `eq_loc` varchar(255) DEFAULT NULL,
  `eq_date` date DEFAULT NULL,
  `eq_dept` varchar(100) DEFAULT NULL,
  `rr_no` int(11) DEFAULT NULL,
  `status` varchar(50) DEFAULT 'Processing'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `dbpis_eq_tagging`
--

INSERT INTO `dbpis_eq_tagging` (`eq_no`, `emp_id`, `eq_loc`, `eq_date`, `eq_dept`, `rr_no`, `status`) VALUES
(6, 'Mark C. Garcia', 'Automotive Lab', '2025-09-12', 'College Department', 6, 'Deployed'),
(7, 'Mark C. Garcia', 'Automotive Lab', '2025-09-12', 'College Department', 6, 'Deployed'),
(8, 'Mark C. Garcia', 'Automotive Lab', '2025-09-12', 'College Department', 6, 'Deployed'),
(9, 'Mark C. Garcia', 'Automotive Lab', '2025-09-12', 'College Department', 6, 'Deployed'),
(10, 'Mark C. Garcia', 'Automotive Lab', '2025-09-12', 'College Department', 6, 'Deployed'),
(11, 'Mark C. Garcia', 'Automotive Lab', '2025-09-12', 'College Department', 6, 'Deployed'),
(12, 'Mark C. Garcia', 'Automotive Lab', '2025-09-12', 'College Department', 6, 'Deployed'),
(13, 'Mark C. Garcia', 'Automotive Lab', '2025-09-12', 'College Department', 6, 'Deployed'),
(14, 'Mark C. Garcia', 'Automotive Lab', '2025-09-12', 'College Department', 6, 'Deployed'),
(15, 'Mark C. Garcia', 'Automotive Lab', '2025-09-12', 'College Department', 6, 'Deployed');

-- --------------------------------------------------------

--
-- Table structure for table `dbpis_eq_tag_details`
--

CREATE TABLE `dbpis_eq_tag_details` (
  `eqd_id` int(11) NOT NULL,
  `eq_no` int(11) DEFAULT NULL,
  `it_no` varchar(255) DEFAULT NULL,
  `pr_code` varchar(255) DEFAULT NULL,
  `eq_remarks` text DEFAULT NULL,
  `quantity` int(11) DEFAULT NULL,
  `status` varchar(50) DEFAULT NULL,
  `expected_life_span` float(3,1) NOT NULL DEFAULT 1.0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `dbpis_eq_tag_details`
--

INSERT INTO `dbpis_eq_tag_details` (`eqd_id`, `eq_no`, `it_no`, `pr_code`, `eq_remarks`, `quantity`, `status`, `expected_life_span`) VALUES
(6, 6, '10003', '00624_DBCAUTL_10003_001', 'Good condition', 1, 'Good', 1.0),
(7, 7, '10003', '00624_DBCAUTL_10003_002', 'Good condition', 1, 'Good', 1.0),
(8, 8, '10003', '00624_DBCAUTL_10003_003', 'Good condition', 1, 'Good', 1.0),
(9, 9, '10003', '00624_DBCAUTL_10003_004', 'Good condition', 1, 'Good', 1.0),
(10, 10, '10003', '00624_DBCAUTL_10003_005', 'Good condition', 1, 'Good', 1.0),
(11, 11, '10003', '00624_DBCAUTL_10003_006', 'Good condition', 1, 'Good', 1.0),
(12, 12, '10003', '00624_DBCAUTL_10003_007', 'Good condition', 1, 'Good', 1.0),
(13, 13, '10003', '00624_DBCAUTL_10003_008', 'Good condition', 1, 'Good', 1.0),
(14, 14, '10003', '00624_DBCAUTL_10003_009', 'Good condition', 1, 'Good', 1.0),
(15, 15, '10003', '00624_DBCAUTL_10003_010', 'Good condition', 1, 'Good', 1.0);

-- --------------------------------------------------------

--
-- Stand-in structure for view `dbpis_get_rr`
-- (See below for the actual view)
--
CREATE TABLE `dbpis_get_rr` (
`rr_no` int(11)
,`date_received` date
,`invoice_no` varchar(50)
,`invoice_date` date
,`received_by` varchar(255)
,`received_from` varchar(255)
,`department` varchar(255)
,`prs_id` int(11)
,`prs_no` varchar(50)
,`prs_date` date
,`po_no` varchar(50)
,`po_date` date
,`item_barcode` varchar(255)
,`item_brand` varchar(255)
,`item_particular` varchar(255)
,`quantity` int(11)
,`unit` varchar(50)
,`unit_price` decimal(10,2)
,`total_price` decimal(12,2)
,`status` varchar(50)
,`rr_created_at` timestamp
,`rr_updated_at` timestamp
,`detail_created_at` timestamp
,`detail_updated_at` timestamp
);

-- --------------------------------------------------------

--
-- Table structure for table `dbpis_itemcategory_group`
--

CREATE TABLE `dbpis_itemcategory_group` (
  `itemcatgrp_id` int(11) NOT NULL,
  `itemcatgrp_name` varchar(255) DEFAULT NULL,
  `for_tagging` tinyint(1) DEFAULT NULL,
  `default_expense_type` enum('CAPEX','OPEX') NOT NULL,
  `apply_value_lifespan_rule` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `dbpis_itemcategory_group`
--

INSERT INTO `dbpis_itemcategory_group` (`itemcatgrp_id`, `itemcatgrp_name`, `for_tagging`, `default_expense_type`, `apply_value_lifespan_rule`) VALUES
(1, 'Tools', 1, 'CAPEX', 1),
(2, 'Equipment', 1, 'CAPEX', 1),
(3, 'Tables and Fixtures', 1, 'CAPEX', 1),
(4, 'Consumables', 0, 'OPEX', 0);

-- --------------------------------------------------------

--
-- Table structure for table `dbpis_itemcategory_type`
--

CREATE TABLE `dbpis_itemcategory_type` (
  `itcat_type_id` int(11) NOT NULL,
  `itcat_name` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `dbpis_itemcategory_type`
--

INSERT INTO `dbpis_itemcategory_type` (`itcat_type_id`, `itcat_name`) VALUES
(1, 'Office Supply'),
(2, 'Info Tech'),
(3, 'Automotive Tech'),
(4, 'Mechanical Tech'),
(5, 'Electromechanical');

-- --------------------------------------------------------

--
-- Table structure for table `dbpis_items`
--

CREATE TABLE `dbpis_items` (
  `id` int(11) NOT NULL,
  `barcode` varchar(255) NOT NULL,
  `particular` varchar(255) NOT NULL,
  `brand` varchar(255) DEFAULT NULL,
  `quantity` int(11) DEFAULT 0,
  `units` varchar(20) DEFAULT NULL,
  `last_updated` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `category` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `dbpis_items`
--

INSERT INTO `dbpis_items` (`id`, `barcode`, `particular`, `brand`, `quantity`, `units`, `last_updated`, `category`) VALUES
(523, '10001', 'Screwdriver Set', 'Stanley', 15, 'sets', '2025-08-12 06:28:04', 1),
(524, '10002', 'Multimeter', 'Fluke', 10, 'pcs', '2025-08-12 06:28:04', 2),
(525, '10003', 'Automotive Diagnostic Tool', 'Bosch', 5, 'pcs', '2025-08-12 06:28:04', 3),
(526, '10004', 'Wrench Set', 'Craftsman', 12, 'sets', '2025-08-12 06:28:04', 4),
(527, '10005', 'Electric Drill', 'DeWalt', 8, 'pcs', '2025-08-12 06:28:04', 5),
(528, '20001', 'Laser Printer', 'HP', 4, 'unit', '2025-08-12 09:48:55', 6),
(529, '20002', 'Laptop', 'Dell', 10, 'unit', '2025-08-12 09:48:52', 7),
(530, '20003', 'Engine Analyzer', 'Snap-on', 2, 'unit', '2025-08-12 09:48:49', 8),
(531, '20004', 'Hydraulic Press', 'Enerpac', 1, 'unit', '2025-08-12 06:28:04', 9),
(532, '20005', 'Industrial Generator', 'Caterpillar', 1, 'unit', '2025-08-12 06:28:04', 10),
(533, '30001', 'Office Chair', 'IKEA', 20, 'pcs', '2025-08-12 06:28:04', 11),
(534, '30002', 'Projector', 'Epson', 3, 'unit', '2025-08-12 09:48:59', 12),
(535, '30003', 'Tool Rack', 'Local Brand', 5, 'pcs', '2025-08-12 06:28:04', 13),
(536, '30004', 'Workbench', 'Steelcase', 10, 'pcs', '2025-08-12 06:28:04', 14),
(537, '30005', 'Electrical Panel', 'Schneider', 2, 'pcs', '2025-08-12 06:28:04', 15),
(538, '40001', 'Bond Paper', 'Double A', 1000, 'reams', '2025-08-18 10:47:00', 16),
(539, '40002', 'Printer Ink Cartridge', 'HP', 50, 'pcs', '2025-08-12 06:28:04', 17),
(540, '40003', 'Lubricant Oil', 'Mobil', 200, 'liters', '2025-08-12 06:28:04', 18),
(541, '40004', 'Hydraulic Fluid', 'Shell', 150, 'liters', '2025-08-12 06:28:04', 19),
(542, '40005', 'Electrical Tape', '3M', 300, 'rolls', '2025-08-12 06:28:04', 20),
(583, '30006', 'Stapler Heavy Duty', 'Max', 50, 'pcs', '2025-09-02 04:44:48', 1),
(584, '30007', 'Ballpen Black', 'Pilot', 200, 'pcs', '2025-09-02 04:44:53', 1),
(585, '30008', 'Bond Paper A4', 'PaperOne', 500, 'reams', '2025-09-02 04:44:56', 1),
(586, '30009', 'Whiteboard Marker', 'Snowman', 100, 'pcs', '2025-09-02 04:44:58', 1),
(587, '30010', 'File Organizer', 'Deli', 30, 'pcs', '2025-09-02 04:45:01', 1),
(588, '30006', 'Ethernet Cable 5m', 'Belkin', 80, 'pcs', '2025-08-18 13:04:20', 6),
(589, '30007', 'Wireless Mouse', 'Logitech', 40, 'pcs', '2025-08-18 13:04:20', 6),
(590, '30008', 'Keyboard Mechanical', 'Razer', 20, 'pcs', '2025-08-18 13:04:20', 6),
(591, '30009', 'External Hard Drive 1TB', 'Seagate', 15, 'pcs', '2025-08-18 13:04:20', 6),
(592, '30010', 'UPS 650VA', 'APC', 10, 'pcs', '2025-08-18 13:04:20', 6),
(593, '30011', 'Torque Wrench', 'Stanley', 12, 'pcs', '2025-08-18 13:04:20', 11),
(594, '30012', 'Car Jack', 'BigRed', 5, 'pcs', '2025-08-18 13:04:20', 11),
(595, '30013', 'Oil Filter Wrench', 'Craftsman', 20, 'pcs', '2025-08-18 13:04:20', 11),
(596, '30014', 'Spark Plug Tester', 'Bosch', 25, 'pcs', '2025-08-18 13:04:20', 11),
(597, '30015', 'Hydraulic Press', 'Strongway', 2, 'pcs', '2025-08-18 13:04:20', 11),
(598, '30016', 'Lathe Cutting Tool', 'Sandvik', 18, 'pcs', '2025-08-18 13:04:20', 16),
(599, '30017', 'Drill Bit Set', 'Makita', 40, 'sets', '2025-08-18 13:04:20', 16),
(600, '30018', 'Bearing Puller', 'SKF', 10, 'pcs', '2025-08-18 13:04:20', 16),
(601, '30019', 'Caliper Vernier', 'Mitutoyo', 25, 'pcs', '2025-08-18 13:04:20', 16),
(602, '30020', 'Welding Helmet', 'Lincoln', 15, 'pcs', '2025-08-18 13:04:20', 16);

-- --------------------------------------------------------

--
-- Table structure for table `dbpis_item_category`
--

CREATE TABLE `dbpis_item_category` (
  `itcat_id` int(11) NOT NULL,
  `itemcatgrp_id` int(11) NOT NULL,
  `itcat_type_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `dbpis_item_category`
--

INSERT INTO `dbpis_item_category` (`itcat_id`, `itemcatgrp_id`, `itcat_type_id`) VALUES
(1, 1, 1),
(2, 1, 2),
(3, 1, 3),
(4, 1, 4),
(5, 1, 5),
(6, 2, 1),
(7, 2, 2),
(8, 2, 3),
(9, 2, 4),
(10, 2, 5),
(11, 3, 1),
(12, 3, 2),
(13, 3, 3),
(14, 3, 4),
(15, 3, 5),
(16, 4, 1),
(17, 4, 2),
(18, 4, 3),
(19, 4, 4),
(20, 4, 5);

-- --------------------------------------------------------

--
-- Table structure for table `dbpis_item_suppliers`
--

CREATE TABLE `dbpis_item_suppliers` (
  `item_id` int(11) NOT NULL,
  `supplier_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `dbpis_item_unit`
--

CREATE TABLE `dbpis_item_unit` (
  `id` int(11) NOT NULL,
  `barcode` varchar(255) NOT NULL,
  `unit_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `dbpis_item_unit`
--

INSERT INTO `dbpis_item_unit` (`id`, `barcode`, `unit_id`) VALUES
(48, '10001', 101),
(49, '20001', 101),
(50, '30001', 101),
(51, '40001', 101),
(55, '10002', 102),
(56, '20002', 102),
(57, '30002', 102),
(58, '40002', 102),
(62, '10003', 103),
(63, '20003', 103),
(64, '30003', 103),
(65, '40003', 103),
(69, '10004', 104),
(70, '20004', 104),
(71, '30004', 104),
(72, '40004', 104),
(76, '10005', 105),
(77, '20005', 105),
(78, '30005', 105),
(79, '40005', 105),
(200, '30001', 101),
(201, '30002', 101),
(202, '30003', 101),
(203, '30004', 101),
(204, '30005', 101),
(205, '30006', 102),
(206, '30007', 102),
(207, '30008', 102),
(208, '30009', 102),
(209, '30010', 102),
(210, '30011', 103),
(211, '30012', 103),
(212, '30013', 103),
(213, '30014', 103),
(214, '30015', 103),
(215, '30016', 104),
(216, '30017', 104),
(217, '30018', 104),
(218, '30019', 104),
(219, '30020', 104);

-- --------------------------------------------------------

--
-- Table structure for table `dbpis_menusidebar`
--

CREATE TABLE `dbpis_menusidebar` (
  `menu_id` int(11) NOT NULL,
  `menu_name` varchar(255) NOT NULL,
  `menu_icon` varchar(1000) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `menu_link` varchar(255) DEFAULT NULL,
  `modid` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `dbpis_menusidebar`
--

INSERT INTO `dbpis_menusidebar` (`menu_id`, `menu_name`, `menu_icon`, `menu_link`, `modid`) VALUES
(1, 'Home', '<svg  xmlns=\"http://www.w3.org/2000/svg\"  width=\"24\"  height=\"24\"  viewBox=\"0 0 24 24\"  fill=\"none\"  stroke=\"currentColor\"  stroke-width=\"2\"  stroke-linecap=\"round\"  stroke-linejoin=\"round\"  class=\"icon icon-tabler icons-tabler-outline icon-tabler-home\"><path stroke=\"none\" d=\"M0 0h24v24H0z\" fill=\"none\"/><path d=\"M5 12l-2 0l9 -9l9 9l-2 0\" /><path d=\"M5 12v7a2 2 0 0 0 2 2h10a2 2 0 0 0 2 -2v-7\" /><path d=\"M9 21v-6a2 2 0 0 1 2 -2h2a2 2 0 0 1 2 2v6\" /></svg>', 'index.php', 2),
(2, 'Home', '<svg  xmlns=\"http://www.w3.org/2000/svg\"  width=\"24\"  height=\"24\"  viewBox=\"0 0 24 24\"  fill=\"none\"  stroke=\"currentColor\"  stroke-width=\"2\"  stroke-linecap=\"round\"  stroke-linejoin=\"round\"  class=\"icon icon-tabler icons-tabler-outline icon-tabler-home\"><path stroke=\"none\" d=\"M0 0h24v24H0z\" fill=\"none\"/><path d=\"M5 12l-2 0l9 -9l9 9l-2 0\" /><path d=\"M5 12v7a2 2 0 0 0 2 2h10a2 2 0 0 0 2 -2v-7\" /><path d=\"M9 21v-6a2 2 0 0 1 2 -2h2a2 2 0 0 1 2 2v6\" /></svg>', '../custodian', 1),
(3, 'Home', '<svg  xmlns=\"http://www.w3.org/2000/svg\"  width=\"24\"  height=\"24\"  viewBox=\"0 0 24 24\"  fill=\"none\"  stroke=\"currentColor\"  stroke-width=\"2\"  stroke-linecap=\"round\"  stroke-linejoin=\"round\"  class=\"icon icon-tabler icons-tabler-outline icon-tabler-home\"><path stroke=\"none\" d=\"M0 0h24v24H0z\" fill=\"none\"/><path d=\"M5 12l-2 0l9 -9l9 9l-2 0\" /><path d=\"M5 12v7a2 2 0 0 0 2 2h10a2 2 0 0 0 2 -2v-7\" /><path d=\"M9 21v-6a2 2 0 0 1 2 -2h2a2 2 0 0 1 2 2v6\" /></svg>', '../dept_head', 3),
(4, 'Home', '<svg  xmlns=\"http://www.w3.org/2000/svg\"  width=\"24\"  height=\"24\"  viewBox=\"0 0 24 24\"  fill=\"none\"  stroke=\"currentColor\"  stroke-width=\"2\"  stroke-linecap=\"round\"  stroke-linejoin=\"round\"  class=\"icon icon-tabler icons-tabler-outline icon-tabler-home\"><path stroke=\"none\" d=\"M0 0h24v24H0z\" fill=\"none\"/><path d=\"M5 12l-2 0l9 -9l9 9l-2 0\" /><path d=\"M5 12v7a2 2 0 0 0 2 2h10a2 2 0 0 0 2 -2v-7\" /><path d=\"M9 21v-6a2 2 0 0 1 2 -2h2a2 2 0 0 1 2 2v6\" /></svg>', '../purchaser', 5),
(5, 'Home', '<svg  xmlns=\"http://www.w3.org/2000/svg\"  width=\"24\"  height=\"24\"  viewBox=\"0 0 24 24\"  fill=\"none\"  stroke=\"currentColor\"  stroke-width=\"2\"  stroke-linecap=\"round\"  stroke-linejoin=\"round\"  class=\"icon icon-tabler icons-tabler-outline icon-tabler-home\"><path stroke=\"none\" d=\"M0 0h24v24H0z\" fill=\"none\"/><path d=\"M5 12l-2 0l9 -9l9 9l-2 0\" /><path d=\"M5 12v7a2 2 0 0 0 2 2h10a2 2 0 0 0 2 -2v-7\" /><path d=\"M9 21v-6a2 2 0 0 1 2 -2h2a2 2 0 0 1 2 2v6\" /></svg>', '../dept_head', 4),
(6, 'PRS Per Item ', '<svg  xmlns=\"http://www.w3.org/2000/svg\"  width=\"24\"  height=\"24\"  viewBox=\"0 0 24 24\"  fill=\"none\"  stroke=\"currentColor\"  stroke-width=\"2\"  stroke-linecap=\"round\"  stroke-linejoin=\"round\"  class=\"icon icon-tabler icons-tabler-outline icon-tabler-script\"><path stroke=\"none\" d=\"M0 0h24v24H0z\" fill=\"none\"/><path d=\"M17 20h-11a3 3 0 0 1 0 -6h11a3 3 0 0 0 0 6h1a3 3 0 0 0 3 -3v-11a2 2 0 0 0 -2 -2h-10a2 2 0 0 0 -2 2v8\" /></svg>', '../requestor/prs_item.php', 4),
(7, 'PRS Per Item ', '<svg  xmlns=\"http://www.w3.org/2000/svg\"  width=\"24\"  height=\"24\"  viewBox=\"0 0 24 24\"  fill=\"none\"  stroke=\"currentColor\"  stroke-width=\"2\"  stroke-linecap=\"round\"  stroke-linejoin=\"round\"  class=\"icon icon-tabler icons-tabler-outline icon-tabler-script\"><path stroke=\"none\" d=\"M0 0h24v24H0z\" fill=\"none\"/><path d=\"M17 20h-11a3 3 0 0 1 0 -6h11a3 3 0 0 0 0 6h1a3 3 0 0 0 3 -3v-11a2 2 0 0 0 -2 -2h-10a2 2 0 0 0 -2 2v8\" /></svg>', '../requestor/prs_item.php', 3),
(8, 'PRS Per Item ', '<svg  xmlns=\"http://www.w3.org/2000/svg\"  width=\"24\"  height=\"24\"  viewBox=\"0 0 24 24\"  fill=\"none\"  stroke=\"currentColor\"  stroke-width=\"2\"  stroke-linecap=\"round\"  stroke-linejoin=\"round\"  class=\"icon icon-tabler icons-tabler-outline icon-tabler-script\"><path stroke=\"none\" d=\"M0 0h24v24H0z\" fill=\"none\"/><path d=\"M17 20h-11a3 3 0 0 1 0 -6h11a3 3 0 0 0 0 6h1a3 3 0 0 0 3 -3v-11a2 2 0 0 0 -2 -2h-10a2 2 0 0 0 -2 2v8\" /></svg>', 'prs_item.php', 2),
(9, 'PRS per item', '<svg  xmlns=\"http://www.w3.org/2000/svg\"  width=\"24\"  height=\"24\"  viewBox=\"0 0 24 24\"  fill=\"none\"  stroke=\"currentColor\"  stroke-width=\"2\"  stroke-linecap=\"round\"  stroke-linejoin=\"round\"  class=\"icon icon-tabler icons-tabler-outline icon-tabler-script\"><path stroke=\"none\" d=\"M0 0h24v24H0z\" fill=\"none\"/><path d=\"M17 20h-11a3 3 0 0 1 0 -6h11a3 3 0 0 0 0 6h1a3 3 0 0 0 3 -3v-11a2 2 0 0 0 -2 -2h-10a2 2 0 0 0 -2 2v8\" /></svg>', '../requestor/prs_item.php', 5),
(10, 'Home', '<svg  xmlns=\"http://www.w3.org/2000/svg\"  width=\"24\"  height=\"24\"  viewBox=\"0 0 24 24\"  fill=\"none\"  stroke=\"currentColor\"  stroke-width=\"2\"  stroke-linecap=\"round\"  stroke-linejoin=\"round\"  class=\"icon icon-tabler icons-tabler-outline icon-tabler-home\"><path stroke=\"none\" d=\"M0 0h24v24H0z\" fill=\"none\"/><path d=\"M5 12l-2 0l9 -9l9 9l-2 0\" /><path d=\"M5 12v7a2 2 0 0 0 2 2h10a2 2 0 0 0 2 -2v-7\" /><path d=\"M9 21v-6a2 2 0 0 1 2 -2h2a2 2 0 0 1 2 2v6\" /></svg>', '../custodian', 6);

-- --------------------------------------------------------

--
-- Table structure for table `dbpis_password_resets`
--

CREATE TABLE `dbpis_password_resets` (
  `id` int(11) NOT NULL,
  `uaid` int(11) NOT NULL,
  `otp_code` varchar(6) NOT NULL,
  `expires_at` datetime NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `dbpis_pricelist`
--

CREATE TABLE `dbpis_pricelist` (
  `price_id` int(11) NOT NULL,
  `supplier_id` int(11) NOT NULL,
  `item_code` varchar(50) NOT NULL,
  `unit_price` decimal(10,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `dbpis_prs`
--

CREATE TABLE `dbpis_prs` (
  `prs_id` int(11) NOT NULL,
  `prs_code` varchar(50) NOT NULL,
  `requested_by` varchar(100) NOT NULL,
  `department` varchar(100) DEFAULT NULL,
  `date_requested` date NOT NULL,
  `dept_head` varchar(255) NOT NULL,
  `approval_status` enum('Pending','Approved','Rejected','Deployed','Received','Purchase') DEFAULT 'Pending',
  `approved_by` varchar(255) NOT NULL,
  `date_needed` date DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `unit_id` int(11) NOT NULL DEFAULT 101,
  `admin_remarks` text DEFAULT NULL,
  `purchase_remarks` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `dbpis_prs`
--

INSERT INTO `dbpis_prs` (`prs_id`, `prs_code`, `requested_by`, `department`, `date_requested`, `dept_head`, `approval_status`, `approved_by`, `date_needed`, `remarks`, `created_at`, `updated_at`, `unit_id`, `admin_remarks`, `purchase_remarks`) VALUES
(1, '5300', 'Mark C. Garcia', 'College Department', '2025-08-18', 'Jennifer R. Silao', 'Approved', 'Ulysses S. Rimbawa', '2025-08-19', 'for fixations', '2025-08-18 11:04:11', '2025-09-01 10:35:07', 101, NULL, NULL),
(7, '5301', 'Mark C. Garcia', 'College Department', '2025-08-18', 'Jennifer R. Silao', 'Rejected', '', '2025-08-19', 'ncii', '2025-08-18 11:05:05', '2025-09-06 13:59:50', 102, NULL, NULL),
(8, '5302', 'Mark C. Garcia', 'College Department', '2025-08-18', 'Jennifer R. Silao', 'Approved', 'Ulysses S. Rimbawa', '2025-08-19', 'for ncii', '2025-08-18 11:05:36', '2025-09-12 01:59:03', 103, NULL, 'Tool-Rack Not needed'),
(9, '5303', 'Mark C. Garcia', 'College Department', '2025-08-18', 'Jennifer R. Silao', 'Rejected', '', '2025-08-19', 'ncii', '2025-08-18 11:07:24', '2025-09-08 01:34:47', 104, NULL, NULL),
(10, '5304', 'Mark C. Garcia', 'College Department', '2025-08-18', 'Jennifer R. Silao', 'Pending', '', '2025-08-19', 'for testing', '2025-08-18 11:08:01', '2025-09-07 14:08:51', 103, NULL, NULL),
(11, '5305', 'Mark C. Garcia', 'College Department', '2025-08-18', 'Jennifer R. Silao', 'Approved', 'Ulysses S. Rimbawa', '2025-08-19', 'testing purpose', '2025-08-18 11:08:42', '2025-09-12 02:08:27', 105, NULL, NULL),
(12, '5306', 'Mark C. Garcia', 'College Department', '2025-08-18', '', 'Pending', '', '2025-08-19', 'replacement', '2025-08-18 11:09:01', '2025-09-07 13:13:45', 101, NULL, NULL),
(13, '5307', 'Mark C. Garcia', 'College Department', '2025-08-18', '', 'Pending', '', '2025-08-19', 'for bsit test', '2025-08-18 11:12:35', '2025-08-18 11:12:35', 102, NULL, NULL),
(14, '5308', 'Mark C. Garcia', 'College Department', '2025-08-18', '', 'Pending', '', '2025-08-19', 'for test', '2025-08-18 11:13:35', '2025-08-18 11:13:35', 101, NULL, NULL),
(15, '5309', 'Mark C. Garcia', 'College Department', '2025-08-18', '', 'Pending', '', '2025-08-19', 'for safety purposes', '2025-08-18 11:16:02', '2025-08-18 11:16:02', 105, NULL, NULL),
(16, '5310', 'Mark C. Garcia', 'College Department', '2025-08-18', '', 'Pending', '', '2025-08-19', 'for new sem', '2025-08-18 11:16:26', '2025-08-18 11:16:26', 101, NULL, NULL),
(17, '5311', 'Mark C. Garcia', 'College Department', '2025-09-01', '', 'Pending', '', '2025-09-02', 'for smaple', '2025-09-01 09:29:45', '2025-09-01 09:29:45', 105, NULL, NULL),
(18, '5312', 'Mark C. Garcia', 'College Department', '2025-09-01', '', 'Pending', '', '2025-09-02', 'for samepe', '2025-09-01 09:31:34', '2025-09-06 13:35:13', 103, NULL, NULL),
(19, '5313', 'Mark C. Garcia', 'College Department', '2025-09-02', 'Jennifer R. Silao', 'Pending', '', '2025-09-03', 'asd', '2025-09-02 04:38:22', '2025-09-07 14:51:49', 103, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `dbpis_prsdetails`
--

CREATE TABLE `dbpis_prsdetails` (
  `prsdetails_id` int(11) NOT NULL,
  `prs_code` varchar(50) NOT NULL,
  `item_code` int(11) NOT NULL,
  `item_description` varchar(255) DEFAULT NULL,
  `quantity` int(11) NOT NULL,
  `supplier` varchar(255) DEFAULT NULL,
  `unit_price` decimal(10,2) DEFAULT NULL,
  `total_price` decimal(10,2) GENERATED ALWAYS AS (`quantity` * `unit_price`) STORED,
  `unit_type` varchar(50) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `original_quantity` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `dbpis_prsdetails`
--

INSERT INTO `dbpis_prsdetails` (`prsdetails_id`, `prs_code`, `item_code`, `item_description`, `quantity`, `supplier`, `unit_price`, `unit_type`, `status`, `created_at`, `updated_at`, `original_quantity`) VALUES
(9, '5301', 10002, 'Multimeter - Fluke', 5, NULL, NULL, 'pcs', 1, '2025-08-18 11:05:05', '2025-08-18 11:05:05', NULL),
(10, '5302', 20003, 'Engine Analyzer - Snap-on', 10, 'Electro World', '5000.00', 'unit', 3, '2025-08-18 11:05:36', '2025-09-05 12:51:30', 10),
(11, '5302', 30003, 'Tool Rack - Local Brand', 5, '', '0.00', 'pcs', 0, '2025-08-18 11:05:36', '2025-09-02 04:15:55', 5),
(12, '5302', 10003, 'Automotive Diagnostic Tool - Bosch', 10, 'Electro World', '10000.00', 'pcs', 2, '2025-08-18 11:05:36', '2025-09-12 03:09:14', 10),
(13, '5303', 10004, 'Wrench Set - Craftsman', 20, NULL, NULL, 'set', 1, '2025-08-18 11:07:24', '2025-08-18 11:07:24', NULL),
(14, '5304', 40003, 'Lubricant Oil - Mobil', 5, NULL, NULL, 'L', 1, '2025-08-18 11:08:01', '2025-08-18 11:08:01', NULL),
(15, '5305', 10005, 'Electric Drill - DeWalt', 10, NULL, NULL, 'pcs', 1, '2025-08-18 11:08:42', '2025-08-18 11:08:42', NULL),
(16, '5305', 40005, 'Electrical Tape - 3M', 2, NULL, NULL, 'roll', 1, '2025-08-18 11:08:42', '2025-08-18 11:08:42', NULL),
(17, '5306', 30001, 'Office Chair - IKEA', 5, NULL, NULL, 'pcs', 1, '2025-08-18 11:09:01', '2025-08-18 11:09:01', NULL),
(18, '5307', 20002, 'Laptop - Dell', 10, NULL, NULL, 'unit', 1, '2025-08-18 11:12:35', '2025-08-18 11:12:35', NULL),
(19, '5308', 20001, 'Laser Printer - HP', 5, NULL, NULL, 'unit', 1, '2025-08-18 11:13:35', '2025-08-18 11:13:35', NULL),
(20, '5309', 20005, 'Industrial Generator - Caterpillar', 1, NULL, NULL, 'unit', 1, '2025-08-18 11:16:02', '2025-08-18 11:16:02', NULL),
(21, '5310', 40001, 'Bond Paper - Double A', 5, NULL, NULL, 'ream', 1, '2025-08-18 11:16:26', '2025-08-18 11:16:26', NULL),
(26, '5300', 10001, 'Screwdriver Set - Stanley', 5, 'Tech Supply Co.', '500.00', 'set', 2, '2025-09-01 09:29:06', '2025-09-01 10:36:37', 5),
(27, '5311', 20005, 'Industrial Generator - Caterpillar', 2, NULL, NULL, 'unit', 1, '2025-09-01 09:29:45', '2025-09-01 09:29:45', NULL),
(28, '5311', 30005, 'Electrical Panel - Schneider', 2, NULL, NULL, 'pcs', 1, '2025-09-01 09:29:45', '2025-09-01 09:29:45', NULL),
(29, '5312', 10003, 'Automotive Diagnostic Tool - Bosch', 2, NULL, NULL, 'pcs', 1, '2025-09-01 09:31:34', '2025-09-01 09:31:34', NULL),
(30, '5313', 30003, 'Tool Rack - Local Brand', 2, NULL, NULL, 'pcs', 1, '2025-09-02 04:38:22', '2025-09-02 04:38:22', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `dbpis_rr`
--

CREATE TABLE `dbpis_rr` (
  `rr_no` int(11) NOT NULL,
  `received_from` int(11) NOT NULL,
  `date_received` date NOT NULL,
  `invoice_no` varchar(50) DEFAULT NULL,
  `invoice_date` date DEFAULT NULL,
  `received_by` varchar(255) NOT NULL,
  `department_id` int(11) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `dbpis_rr`
--

INSERT INTO `dbpis_rr` (`rr_no`, `received_from`, `date_received`, `invoice_no`, `invoice_date`, `received_by`, `department_id`, `created_at`, `updated_at`) VALUES
(4, 1, '2025-09-01', 'INV-2025-967024', '2025-09-01', 'Joey R. Siervo', 1, '2025-09-01 10:36:35', '2025-09-01 10:36:35'),
(5, 4, '2025-09-05', 'INV-2025-628570', '2025-09-05', 'Joey R. Siervo', 1, '2025-09-05 12:51:28', '2025-09-05 12:51:28'),
(6, 4, '2025-09-12', 'INV-2025-766582', '2025-09-12', 'Joey R. Siervo', 1, '2025-09-12 03:09:13', '2025-09-12 03:09:13');

-- --------------------------------------------------------

--
-- Table structure for table `dbpis_rr_details`
--

CREATE TABLE `dbpis_rr_details` (
  `rr_detail_id` int(11) NOT NULL,
  `rr_no` int(11) NOT NULL,
  `prs_id` int(11) DEFAULT NULL,
  `prs_date` date DEFAULT NULL,
  `po_no` varchar(50) DEFAULT NULL,
  `po_date` date DEFAULT NULL,
  `quantity` int(11) NOT NULL,
  `unit` varchar(50) DEFAULT NULL,
  `particulars` varchar(255) DEFAULT NULL,
  `unit_price` decimal(10,2) NOT NULL,
  `total_price` decimal(12,2) NOT NULL,
  `status` varchar(50) DEFAULT 'Received',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `dbpis_rr_details`
--

INSERT INTO `dbpis_rr_details` (`rr_detail_id`, `rr_no`, `prs_id`, `prs_date`, `po_no`, `po_date`, `quantity`, `unit`, `particulars`, `unit_price`, `total_price`, `status`, `created_at`, `updated_at`) VALUES
(4, 4, 1, '2025-08-18', NULL, NULL, 5, 'set', '10001', '500.00', '2500.00', 'Deployed', '2025-09-01 10:36:35', '2025-09-12 02:50:57'),
(5, 5, 8, '2025-08-18', NULL, NULL, 5, 'unit', '20003', '5000.00', '25000.00', 'Received', '2025-09-05 12:51:28', '2025-09-05 12:51:28'),
(6, 6, 8, '2025-08-18', NULL, NULL, 10, 'pcs', '10003', '10000.00', '100000.00', 'Deployed', '2025-09-12 03:09:13', '2025-09-12 03:25:12');

-- --------------------------------------------------------

--
-- Table structure for table `dbpis_staff`
--

CREATE TABLE `dbpis_staff` (
  `staff_id` int(11) NOT NULL,
  `surname` varchar(50) NOT NULL,
  `midname` varchar(50) DEFAULT NULL,
  `firstname` varchar(50) NOT NULL,
  `extension` varchar(10) DEFAULT NULL,
  `dept_id` varchar(20) NOT NULL,
  `staff_email` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `dbpis_staff`
--

INSERT INTO `dbpis_staff` (`staff_id`, `surname`, `midname`, `firstname`, `extension`, `dept_id`, `staff_email`) VALUES
(1, 'Garcia', 'C.', 'Mark', '', '1', 'mcgarcia@one-bosco.org1'),
(2, 'Silao', 'R.', 'Jennifer', '', '1', 'jrsilao@one-bosco.org1'),
(3, 'Rimbawa', 'S.', 'Ulysses', '', '1', 'usrimbawa@one-bosco.org1'),
(4, 'Peralta', 'C.', 'Jessie', '', '1', 'jcdperalta@one-bosco.org1'),
(5, 'Siervo', 'R.', 'Joey', '', '1', 'jrsiervo@one-bosco.org1'),
(6, 'Cayno', 'E.', 'Axel Rei', '', '1', 'arecayno@one-bosco.org1'),
(7, 'Batayon', 'M.', 'Erizza', '', '1', 'embatayon@one-bosco.org1'),
(8, 'Santiago', 'N.', 'Godwin', '', '1', 'gnsantiago@donbosco.edu.ph');

-- --------------------------------------------------------

--
-- Table structure for table `dbpis_supplier`
--

CREATE TABLE `dbpis_supplier` (
  `supplier_id` int(11) NOT NULL,
  `supplier_name` varchar(255) NOT NULL,
  `contact_name` varchar(255) DEFAULT NULL,
  `contact_email` varchar(255) DEFAULT NULL,
  `contact_phone` varchar(20) DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `status` varchar(20) DEFAULT 'Active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `dbpis_supplier`
--

INSERT INTO `dbpis_supplier` (`supplier_id`, `supplier_name`, `contact_name`, `contact_email`, `contact_phone`, `address`, `created_at`, `updated_at`, `status`) VALUES
(1, 'Tech Supply Co.', 'fred-joe', 'fred.joe@techsupply.com', '555-1234', '123 Tech Street', '2024-10-15 12:57:22', '2024-10-21 11:49:39', 'Active'),
(2, 'Office Essentials', 'janett.smith', 'janett.smith@officeessentials.com', '555-5678', '456 Office Ave', '2024-10-15 12:57:22', '2024-10-21 11:49:18', 'Active'),
(3, 'Warehouse Supplies Ltd.', 'Robert Brown', 'robert.brown@warehousesupplies.com', '555-8765', '789 Warehouse Blvd', '2024-10-15 12:57:22', '2024-10-15 12:57:22', 'Active'),
(4, 'Electro World', 'Alice Green', 'alice.green@electroworld.com', '555-4321', '101 Electro Way', '2024-10-15 12:57:22', '2025-06-13 08:06:49', 'Active'),
(19, 'PC TECZH', 'Kuya Rens', 'PCTECH23@gmail.com', '0921345123', 'blk 1 lot 35 mercury avenue', '2025-02-21 05:06:01', '2025-02-21 05:06:01', 'Active');

-- --------------------------------------------------------

--
-- Table structure for table `dbpis_transfer`
--

CREATE TABLE `dbpis_transfer` (
  `trans_id` int(11) NOT NULL,
  `eq_no` int(11) NOT NULL,
  `dept_unit` int(11) NOT NULL,
  `transfer_date` date NOT NULL,
  `received_by` varchar(100) NOT NULL,
  `old_unit` varchar(50) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `dbpis_unit`
--

CREATE TABLE `dbpis_unit` (
  `unit_id` int(11) NOT NULL,
  `unit_name` varchar(255) DEFAULT NULL,
  `dept_id` int(11) DEFAULT NULL,
  `itcat_type_id` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `dbpis_unit`
--

INSERT INTO `dbpis_unit` (`unit_id`, `unit_name`, `dept_id`, `itcat_type_id`) VALUES
(101, 'Faculty Office', 1, 1),
(102, 'Info Tech Lab', 1, 2),
(103, 'Automotive Lab', 1, 3),
(104, 'Mechanical Lab', 1, 4),
(105, 'Electromechanical Lab', 1, 5);

-- --------------------------------------------------------

--
-- Table structure for table `dbpis_useraccounts`
--

CREATE TABLE `dbpis_useraccounts` (
  `uaid` int(11) NOT NULL,
  `name` varchar(50) NOT NULL,
  `username` varchar(50) DEFAULT NULL,
  `password` varchar(30) DEFAULT NULL,
  `status` varchar(11) DEFAULT NULL,
  `modid` int(11) DEFAULT NULL,
  `position` varchar(255) NOT NULL,
  `last_activity` datetime DEFAULT NULL,
  `failed_attempts` int(11) DEFAULT 0,
  `lock_until` datetime DEFAULT NULL,
  `dept_id` int(11) DEFAULT 1,
  `otp_code` varchar(6) DEFAULT NULL,
  `otp_expiry` datetime DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `dbpis_useraccounts`
--

INSERT INTO `dbpis_useraccounts` (`uaid`, `name`, `username`, `password`, `status`, `modid`, `position`, `last_activity`, `failed_attempts`, `lock_until`, `dept_id`, `otp_code`, `otp_expiry`) VALUES
(1, '8', 'admin', '123456', '1', 0, 'System Admin', '2025-10-07 18:28:35', 0, NULL, 1, NULL, NULL),
(47, '1', 'requestor', '123456', '1', 2, 'Requestor', '2025-09-12 13:21:43', 0, NULL, 1, NULL, NULL),
(48, '2', 'dept_head', '123456', '1', 3, 'Dept. Head', '2025-09-12 10:31:19', 0, NULL, 1, NULL, NULL),
(49, '3', 'approver', '123456', '1', 4, 'Admin', '2025-09-12 10:40:01', 0, NULL, 3, NULL, NULL),
(50, '4', 'purchaser', '123456', '1', 5, 'Purchaser', '2025-09-12 10:41:53', 0, NULL, 2, NULL, NULL),
(51, '5', 'stockroom', '123456', '1', 6, 'Stockroom Clerk', '2025-10-07 18:28:44', 0, NULL, 4, NULL, NULL),
(52, '6', 'custodian', '123456', '1', 1, 'Property Custodian', '2025-09-12 13:25:13', 0, NULL, 4, NULL, NULL);

-- --------------------------------------------------------

--
-- Stand-in structure for view `view_df_full`
-- (See below for the actual view)
--
CREATE TABLE `view_df_full` (
`df_no` int(11)
,`staff_id` varchar(50)
,`dept_id` int(11)
,`dept_name` varchar(255)
,`unit_id` int(11)
,`unit_name` varchar(255)
,`df_date` date
,`df_reqstby` varchar(100)
,`rr_no` int(11)
,`updated_at` timestamp
,`it_no` int(11)
,`particular` text
,`category` int(11)
,`df_qty` int(11)
,`df_unit` varchar(50)
,`df_amount` decimal(10,2)
,`eq_no` varchar(50)
,`tagged_to` varchar(50)
,`equipment_location` varchar(255)
,`tagged_date` date
);

-- --------------------------------------------------------

--
-- Stand-in structure for view `view_prs_full`
-- (See below for the actual view)
--
CREATE TABLE `view_prs_full` (
`prs_id` int(11)
,`prs_code` varchar(50)
,`requested_by` varchar(100)
,`requested_by_name` varchar(50)
,`department` varchar(100)
,`unit_id` int(11)
,`unit_name` varchar(255)
,`date_requested` date
,`date_needed` date
,`dept_head` varchar(255)
,`dept_head_name` varchar(50)
,`approval_status` enum('Pending','Approved','Rejected','Deployed','Received','Purchase')
,`approved_by` varchar(255)
,`approved_by_name` varchar(50)
,`created_at` timestamp
,`updated_at` timestamp
,`prsdetails_id` int(11)
,`item_code` int(11)
,`particular` varchar(255)
,`brand` varchar(255)
,`category` int(11)
,`quantity` int(11)
,`unit_type` varchar(50)
,`unit_price` decimal(10,2)
,`total_price` decimal(10,2)
,`supplier_name` varchar(255)
);

-- --------------------------------------------------------

--
-- Structure for view `dbpis_get_rr`
--
DROP TABLE IF EXISTS `dbpis_get_rr`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `dbpis_get_rr`  AS  select `rr`.`rr_no` AS `rr_no`,`rr`.`date_received` AS `date_received`,`rr`.`invoice_no` AS `invoice_no`,`rr`.`invoice_date` AS `invoice_date`,`rr`.`received_by` AS `received_by`,`su`.`supplier_name` AS `received_from`,`d`.`dept_name` AS `department`,`rd`.`prs_id` AS `prs_id`,`p`.`prs_code` AS `prs_no`,`p`.`date_requested` AS `prs_date`,`rd`.`po_no` AS `po_no`,`rd`.`po_date` AS `po_date`,`i`.`barcode` AS `item_barcode`,`i`.`brand` AS `item_brand`,`i`.`particular` AS `item_particular`,`rd`.`quantity` AS `quantity`,`rd`.`unit` AS `unit`,`rd`.`unit_price` AS `unit_price`,`rd`.`total_price` AS `total_price`,`rd`.`status` AS `status`,`rr`.`created_at` AS `rr_created_at`,`rr`.`updated_at` AS `rr_updated_at`,`rd`.`created_at` AS `detail_created_at`,`rd`.`updated_at` AS `detail_updated_at` from (((((`dbpis_rr` `rr` join `dbpis_supplier` `su` on(`rr`.`received_from` = `su`.`supplier_id`)) left join `dbpis_department` `d` on(`rr`.`department_id` = `d`.`dept_id`)) join `dbpis_rr_details` `rd` on(`rr`.`rr_no` = `rd`.`rr_no`)) left join `dbpis_prs` `p` on(`rd`.`prs_id` = `p`.`prs_id`)) left join `dbpis_items` `i` on(`rd`.`particulars` = `i`.`barcode`)) ;

-- --------------------------------------------------------

--
-- Structure for view `view_df_full`
--
DROP TABLE IF EXISTS `view_df_full`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `view_df_full`  AS  select `df`.`df_no` AS `df_no`,`df`.`staff_id` AS `staff_id`,`df`.`dept_id` AS `dept_id`,`dept`.`dept_name` AS `dept_name`,`df`.`unit_id` AS `unit_id`,`unit`.`unit_name` AS `unit_name`,`df`.`df_date` AS `df_date`,`df`.`df_reqstby` AS `df_reqstby`,`df`.`rr_no` AS `rr_no`,`df`.`updated_at` AS `updated_at`,`dfd`.`it_no` AS `it_no`,concat(`items`.`particular`,' - ',`items`.`brand`) AS `particular`,`items`.`category` AS `category`,`dfd`.`df_qty` AS `df_qty`,`dfd`.`df_unit` AS `df_unit`,`dfd`.`df_amount` AS `df_amount`,`dfd`.`eq_no` AS `eq_no`,`eq`.`emp_id` AS `tagged_to`,`eq`.`eq_loc` AS `equipment_location`,`eq`.`eq_date` AS `tagged_date` from (((((`dbpis_df` `df` join `dbpis_df_details` `dfd` on(`df`.`df_no` = `dfd`.`df_no`)) left join `dbpis_department` `dept` on(`df`.`dept_id` = `dept`.`dept_id`)) left join `dbpis_unit` `unit` on(`df`.`unit_id` = `unit`.`unit_id`)) left join `dbpis_items` `items` on(`dfd`.`it_no` = `items`.`barcode`)) left join `dbpis_eq_tagging` `eq` on(`dfd`.`eq_no` = `eq`.`eq_no`)) ;

-- --------------------------------------------------------

--
-- Structure for view `view_prs_full`
--
DROP TABLE IF EXISTS `view_prs_full`;

CREATE ALGORITHM=UNDEFINED DEFINER=`root`@`localhost` SQL SECURITY DEFINER VIEW `view_prs_full`  AS  select `p`.`prs_id` AS `prs_id`,`p`.`prs_code` AS `prs_code`,`p`.`requested_by` AS `requested_by`,`ua1`.`name` AS `requested_by_name`,`p`.`department` AS `department`,`p`.`unit_id` AS `unit_id`,`u`.`unit_name` AS `unit_name`,`p`.`date_requested` AS `date_requested`,`p`.`date_needed` AS `date_needed`,`p`.`dept_head` AS `dept_head`,`ua2`.`name` AS `dept_head_name`,`p`.`approval_status` AS `approval_status`,`p`.`approved_by` AS `approved_by`,`ua3`.`name` AS `approved_by_name`,`p`.`created_at` AS `created_at`,`p`.`updated_at` AS `updated_at`,`pd`.`prsdetails_id` AS `prsdetails_id`,`pd`.`item_code` AS `item_code`,`i`.`particular` AS `particular`,`i`.`brand` AS `brand`,`i`.`category` AS `category`,`pd`.`quantity` AS `quantity`,`pd`.`unit_type` AS `unit_type`,`pd`.`unit_price` AS `unit_price`,`pd`.`total_price` AS `total_price`,`s`.`supplier_name` AS `supplier_name` from ((((((((`dbpis_prs` `p` left join `dbpis_prsdetails` `pd` on(`p`.`prs_code` = `pd`.`prs_code`)) left join `dbpis_items` `i` on(`pd`.`item_code` = `i`.`barcode`)) left join `dbpis_supplier` `s` on(`pd`.`supplier` = `s`.`supplier_name`)) left join `dbpis_useraccounts` `ua1` on(`ua1`.`name` = `p`.`requested_by`)) left join `dbpis_useraccounts` `ua2` on(`ua2`.`name` = `p`.`dept_head`)) left join `dbpis_useraccounts` `ua3` on(`ua3`.`name` = `p`.`approved_by`)) left join `dbpis_department` `d` on(`d`.`dept_id` = `p`.`department`)) left join `dbpis_unit` `u` on(`p`.`unit_id` = `u`.`unit_id`)) ;

--
-- Indexes for dumped tables
--

--
-- Indexes for table `dbpis_department`
--
ALTER TABLE `dbpis_department`
  ADD PRIMARY KEY (`dept_id`);

--
-- Indexes for table `dbpis_df`
--
ALTER TABLE `dbpis_df`
  ADD PRIMARY KEY (`df_no`);

--
-- Indexes for table `dbpis_df_details`
--
ALTER TABLE `dbpis_df_details`
  ADD PRIMARY KEY (`df_details_id`),
  ADD KEY `df_no` (`df_no`);

--
-- Indexes for table `dbpis_eq_tagging`
--
ALTER TABLE `dbpis_eq_tagging`
  ADD PRIMARY KEY (`eq_no`);

--
-- Indexes for table `dbpis_eq_tag_details`
--
ALTER TABLE `dbpis_eq_tag_details`
  ADD PRIMARY KEY (`eqd_id`),
  ADD KEY `eq_no` (`eq_no`);

--
-- Indexes for table `dbpis_itemcategory_group`
--
ALTER TABLE `dbpis_itemcategory_group`
  ADD PRIMARY KEY (`itemcatgrp_id`);

--
-- Indexes for table `dbpis_itemcategory_type`
--
ALTER TABLE `dbpis_itemcategory_type`
  ADD PRIMARY KEY (`itcat_type_id`);

--
-- Indexes for table `dbpis_items`
--
ALTER TABLE `dbpis_items`
  ADD PRIMARY KEY (`id`),
  ADD KEY `category` (`category`);

--
-- Indexes for table `dbpis_item_category`
--
ALTER TABLE `dbpis_item_category`
  ADD PRIMARY KEY (`itcat_id`),
  ADD KEY `itemcatgrp_id` (`itemcatgrp_id`),
  ADD KEY `itcat_type_id` (`itcat_type_id`);

--
-- Indexes for table `dbpis_item_suppliers`
--
ALTER TABLE `dbpis_item_suppliers`
  ADD PRIMARY KEY (`item_id`,`supplier_id`),
  ADD KEY `supplier_id` (`supplier_id`);

--
-- Indexes for table `dbpis_item_unit`
--
ALTER TABLE `dbpis_item_unit`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_barcode` (`barcode`),
  ADD KEY `idx_unit_id` (`unit_id`);

--
-- Indexes for table `dbpis_menusidebar`
--
ALTER TABLE `dbpis_menusidebar`
  ADD PRIMARY KEY (`menu_id`);

--
-- Indexes for table `dbpis_password_resets`
--
ALTER TABLE `dbpis_password_resets`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `dbpis_pricelist`
--
ALTER TABLE `dbpis_pricelist`
  ADD PRIMARY KEY (`price_id`);

--
-- Indexes for table `dbpis_prs`
--
ALTER TABLE `dbpis_prs`
  ADD PRIMARY KEY (`prs_id`),
  ADD KEY `fk_unit_id` (`unit_id`);

--
-- Indexes for table `dbpis_prsdetails`
--
ALTER TABLE `dbpis_prsdetails`
  ADD PRIMARY KEY (`prsdetails_id`);

--
-- Indexes for table `dbpis_rr`
--
ALTER TABLE `dbpis_rr`
  ADD PRIMARY KEY (`rr_no`),
  ADD KEY `fk_received_from` (`received_from`),
  ADD KEY `fk_department` (`department_id`);

--
-- Indexes for table `dbpis_rr_details`
--
ALTER TABLE `dbpis_rr_details`
  ADD PRIMARY KEY (`rr_detail_id`),
  ADD KEY `fk_rr` (`rr_no`),
  ADD KEY `fk_prs` (`prs_id`);

--
-- Indexes for table `dbpis_staff`
--
ALTER TABLE `dbpis_staff`
  ADD PRIMARY KEY (`staff_id`),
  ADD UNIQUE KEY `staff_email` (`staff_email`);

--
-- Indexes for table `dbpis_supplier`
--
ALTER TABLE `dbpis_supplier`
  ADD PRIMARY KEY (`supplier_id`);

--
-- Indexes for table `dbpis_transfer`
--
ALTER TABLE `dbpis_transfer`
  ADD PRIMARY KEY (`trans_id`),
  ADD KEY `eq_no` (`eq_no`),
  ADD KEY `dept_unit` (`dept_unit`);

--
-- Indexes for table `dbpis_unit`
--
ALTER TABLE `dbpis_unit`
  ADD PRIMARY KEY (`unit_id`),
  ADD KEY `dept_id` (`dept_id`);

--
-- Indexes for table `dbpis_useraccounts`
--
ALTER TABLE `dbpis_useraccounts`
  ADD PRIMARY KEY (`uaid`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `dbpis_department`
--
ALTER TABLE `dbpis_department`
  MODIFY `dept_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `dbpis_df`
--
ALTER TABLE `dbpis_df`
  MODIFY `df_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `dbpis_df_details`
--
ALTER TABLE `dbpis_df_details`
  MODIFY `df_details_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `dbpis_eq_tagging`
--
ALTER TABLE `dbpis_eq_tagging`
  MODIFY `eq_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `dbpis_eq_tag_details`
--
ALTER TABLE `dbpis_eq_tag_details`
  MODIFY `eqd_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `dbpis_itemcategory_group`
--
ALTER TABLE `dbpis_itemcategory_group`
  MODIFY `itemcatgrp_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=18;

--
-- AUTO_INCREMENT for table `dbpis_itemcategory_type`
--
ALTER TABLE `dbpis_itemcategory_type`
  MODIFY `itcat_type_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `dbpis_items`
--
ALTER TABLE `dbpis_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=603;

--
-- AUTO_INCREMENT for table `dbpis_item_category`
--
ALTER TABLE `dbpis_item_category`
  MODIFY `itcat_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `dbpis_item_unit`
--
ALTER TABLE `dbpis_item_unit`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=220;

--
-- AUTO_INCREMENT for table `dbpis_menusidebar`
--
ALTER TABLE `dbpis_menusidebar`
  MODIFY `menu_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `dbpis_password_resets`
--
ALTER TABLE `dbpis_password_resets`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `dbpis_pricelist`
--
ALTER TABLE `dbpis_pricelist`
  MODIFY `price_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=60;

--
-- AUTO_INCREMENT for table `dbpis_prs`
--
ALTER TABLE `dbpis_prs`
  MODIFY `prs_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `dbpis_prsdetails`
--
ALTER TABLE `dbpis_prsdetails`
  MODIFY `prsdetails_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=31;

--
-- AUTO_INCREMENT for table `dbpis_rr`
--
ALTER TABLE `dbpis_rr`
  MODIFY `rr_no` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `dbpis_rr_details`
--
ALTER TABLE `dbpis_rr_details`
  MODIFY `rr_detail_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `dbpis_staff`
--
ALTER TABLE `dbpis_staff`
  MODIFY `staff_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `dbpis_supplier`
--
ALTER TABLE `dbpis_supplier`
  MODIFY `supplier_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `dbpis_transfer`
--
ALTER TABLE `dbpis_transfer`
  MODIFY `trans_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `dbpis_useraccounts`
--
ALTER TABLE `dbpis_useraccounts`
  MODIFY `uaid` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=53;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `dbpis_df_details`
--
ALTER TABLE `dbpis_df_details`
  ADD CONSTRAINT `dbpis_df_details_ibfk_1` FOREIGN KEY (`df_no`) REFERENCES `dbpis_df` (`df_no`);

--
-- Constraints for table `dbpis_eq_tag_details`
--
ALTER TABLE `dbpis_eq_tag_details`
  ADD CONSTRAINT `dbpis_eq_tag_details_ibfk_1` FOREIGN KEY (`eq_no`) REFERENCES `dbpis_eq_tagging` (`eq_no`);

--
-- Constraints for table `dbpis_items`
--
ALTER TABLE `dbpis_items`
  ADD CONSTRAINT `dbpis_items_ibfk_1` FOREIGN KEY (`category`) REFERENCES `dbpis_item_category` (`itcat_id`);

--
-- Constraints for table `dbpis_item_category`
--
ALTER TABLE `dbpis_item_category`
  ADD CONSTRAINT `dbpis_item_category_ibfk_1` FOREIGN KEY (`itemcatgrp_id`) REFERENCES `dbpis_itemcategory_group` (`itemcatgrp_id`),
  ADD CONSTRAINT `dbpis_item_category_ibfk_2` FOREIGN KEY (`itcat_type_id`) REFERENCES `dbpis_itemcategory_type` (`itcat_type_id`);

--
-- Constraints for table `dbpis_item_suppliers`
--
ALTER TABLE `dbpis_item_suppliers`
  ADD CONSTRAINT `dbpis_item_suppliers_ibfk_1` FOREIGN KEY (`item_id`) REFERENCES `dbpis_items` (`id`),
  ADD CONSTRAINT `dbpis_item_suppliers_ibfk_2` FOREIGN KEY (`supplier_id`) REFERENCES `dbpis_supplier` (`supplier_id`);

--
-- Constraints for table `dbpis_item_unit`
--
ALTER TABLE `dbpis_item_unit`
  ADD CONSTRAINT `dbpis_item_unit_ibfk_1` FOREIGN KEY (`unit_id`) REFERENCES `dbpis_unit` (`unit_id`);

--
-- Constraints for table `dbpis_prs`
--
ALTER TABLE `dbpis_prs`
  ADD CONSTRAINT `fk_unit_id` FOREIGN KEY (`unit_id`) REFERENCES `dbpis_unit` (`unit_id`) ON UPDATE CASCADE;

--
-- Constraints for table `dbpis_rr`
--
ALTER TABLE `dbpis_rr`
  ADD CONSTRAINT `fk_department` FOREIGN KEY (`department_id`) REFERENCES `dbpis_department` (`dept_id`),
  ADD CONSTRAINT `fk_received_from` FOREIGN KEY (`received_from`) REFERENCES `dbpis_supplier` (`supplier_id`);

--
-- Constraints for table `dbpis_rr_details`
--
ALTER TABLE `dbpis_rr_details`
  ADD CONSTRAINT `fk_prs` FOREIGN KEY (`prs_id`) REFERENCES `dbpis_prs` (`prs_id`),
  ADD CONSTRAINT `fk_rr` FOREIGN KEY (`rr_no`) REFERENCES `dbpis_rr` (`rr_no`);

--
-- Constraints for table `dbpis_transfer`
--
ALTER TABLE `dbpis_transfer`
  ADD CONSTRAINT `dbpis_transfer_ibfk_1` FOREIGN KEY (`eq_no`) REFERENCES `dbpis_eq_tagging` (`eq_no`),
  ADD CONSTRAINT `dbpis_transfer_ibfk_2` FOREIGN KEY (`dept_unit`) REFERENCES `dbpis_unit` (`unit_id`);

--
-- Constraints for table `dbpis_unit`
--
ALTER TABLE `dbpis_unit`
  ADD CONSTRAINT `dbpis_unit_ibfk_1` FOREIGN KEY (`dept_id`) REFERENCES `dbpis_department` (`dept_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
