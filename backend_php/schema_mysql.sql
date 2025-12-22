-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: pms_db
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `audit_logs`
--

DROP TABLE IF EXISTS `audit_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `audit_logs` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` varchar(50) DEFAULT NULL,
  `user_name` varchar(255) DEFAULT NULL,
  `action` varchar(100) NOT NULL,
  `entity_type` varchar(50) DEFAULT NULL,
  `entity_id` varchar(50) DEFAULT NULL,
  `details` text DEFAULT NULL,
  `old_values` text DEFAULT NULL,
  `new_values` text DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `timestamp` timestamp NOT NULL DEFAULT current_timestamp(),
  `branch_id` varchar(50) DEFAULT NULL,
  `severity` enum('INFO','WARNING','CRITICAL') DEFAULT 'INFO',
  PRIMARY KEY (`id`),
  KEY `branch_id` (`branch_id`),
  KEY `idx_audit_timestamp` (`timestamp`),
  KEY `idx_audit_user` (`user_id`),
  KEY `idx_audit_entity` (`entity_type`,`entity_id`),
  KEY `idx_audit_timestamp_new` (`timestamp`),
  CONSTRAINT `audit_logs_ibfk_1` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `audit_logs`
--

LOCK TABLES `audit_logs` WRITE;
/*!40000 ALTER TABLE `audit_logs` DISABLE KEYS */;
/*!40000 ALTER TABLE `audit_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `branch_inventory`
--

DROP TABLE IF EXISTS `branch_inventory`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `branch_inventory` (
  `branch_id` varchar(50) NOT NULL,
  `product_id` varchar(50) NOT NULL,
  `quantity` int(11) NOT NULL DEFAULT 0,
  `custom_price` decimal(10,2) DEFAULT NULL,
  PRIMARY KEY (`branch_id`,`product_id`),
  KEY `product_id` (`product_id`),
  KEY `idx_inventory_branch` (`branch_id`),
  CONSTRAINT `branch_inventory_ibfk_1` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`id`),
  CONSTRAINT `branch_inventory_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `branch_inventory`
--

LOCK TABLES `branch_inventory` WRITE;
/*!40000 ALTER TABLE `branch_inventory` DISABLE KEYS */;
INSERT INTO `branch_inventory` (`branch_id`, `product_id`, `quantity`, `custom_price`) VALUES
('HEAD_OFFICE', 'P-1766086369927-yg8zjpxvo', 0, 6000.00);
/*!40000 ALTER TABLE `branch_inventory` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `branches`
--

DROP TABLE IF EXISTS `branches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `branches` (
  `id` varchar(50) NOT NULL,
  `name` varchar(255) NOT NULL,
  `location` text DEFAULT NULL,
  `manager_id` varchar(50) DEFAULT NULL,
  `status` enum('ACTIVE','INACTIVE') DEFAULT 'ACTIVE',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `branches`
--

LOCK TABLES `branches` WRITE;
/*!40000 ALTER TABLE `branches` DISABLE KEYS */;
INSERT INTO `branches` (`id`, `name`, `location`, `manager_id`, `status`, `created_at`) VALUES
('BR002', 'SAYUNI MEDICS', 'MPANDA-KATAVI', 'ADMIN-001', 'ACTIVE', '2025-12-18 20:29:39'),
('BR003', 'MALENYA KINGDOM PHARMACY WHOLESALE MPANDA', 'MPANDA-KATAVI', 'ADMIN-001', 'ACTIVE', '2025-12-17 20:47:33'),
('BR004', 'MALENYA UKOMBOZI PHARMACY', 'SINGIDA', 'ADMIN-001', 'ACTIVE', '2025-12-18 20:32:00'),
('BR005', 'MALENYA MAJIMOTO WHOLESALE PHARMACY', 'MAJIMOTO, MPIMBWE', 'ADMIN-001', 'ACTIVE', '2025-12-19 17:49:21'),
('HEAD_OFFICE', 'Head Office (Global View)', 'HQ', NULL, 'ACTIVE', '2025-12-16 15:44:38');
/*!40000 ALTER TABLE `branches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `drug_batches`
--

DROP TABLE IF EXISTS `drug_batches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `drug_batches` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `branch_id` varchar(50) DEFAULT NULL,
  `product_id` varchar(50) DEFAULT NULL,
  `batch_number` varchar(100) NOT NULL,
  `expiry_date` date NOT NULL,
  `quantity` int(11) NOT NULL,
  `status` enum('ACTIVE','EXPIRED','REJECTED') DEFAULT 'ACTIVE',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `product_id` (`product_id`),
  KEY `idx_batches_branch_product` (`branch_id`,`product_id`),
  CONSTRAINT `drug_batches_ibfk_1` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`id`),
  CONSTRAINT `drug_batches_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `drug_batches`
--

LOCK TABLES `drug_batches` WRITE;
/*!40000 ALTER TABLE `drug_batches` DISABLE KEYS */;
/*!40000 ALTER TABLE `drug_batches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `expenses`
--

DROP TABLE IF EXISTS `expenses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `expenses` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `category` varchar(100) NOT NULL,
  `description` text DEFAULT NULL,
  `amount` decimal(10,2) NOT NULL,
  `date` date NOT NULL,
  `status` enum('Pending','Approved','Rejected') DEFAULT 'Pending',
  `branch_id` varchar(50) DEFAULT NULL,
  `archived` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_expenses_branch` (`branch_id`),
  CONSTRAINT `expenses_ibfk_1` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `expenses`
--

LOCK TABLES `expenses` WRITE;
/*!40000 ALTER TABLE `expenses` DISABLE KEYS */;
/*!40000 ALTER TABLE `expenses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `inventory_adjustments`
--

DROP TABLE IF EXISTS `inventory_adjustments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `inventory_adjustments` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `branch_id` varchar(50) DEFAULT NULL,
  `product_id` varchar(50) DEFAULT NULL,
  `adjustment` int(11) NOT NULL,
  `reason` text DEFAULT NULL,
  `created_by` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `branch_id` (`branch_id`),
  KEY `product_id` (`product_id`),
  KEY `created_by` (`created_by`),
  CONSTRAINT `inventory_adjustments_ibfk_1` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`id`),
  CONSTRAINT `inventory_adjustments_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`),
  CONSTRAINT `inventory_adjustments_ibfk_3` FOREIGN KEY (`created_by`) REFERENCES `staff` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `inventory_adjustments`
--

LOCK TABLES `inventory_adjustments` WRITE;
/*!40000 ALTER TABLE `inventory_adjustments` DISABLE KEYS */;
/*!40000 ALTER TABLE `inventory_adjustments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `invoice_payments`
--

DROP TABLE IF EXISTS `invoice_payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `invoice_payments` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `invoice_id` varchar(50) DEFAULT NULL,
  `amount` decimal(10,2) NOT NULL,
  `method` varchar(50) DEFAULT NULL,
  `receipt_number` varchar(100) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `invoice_id` (`invoice_id`),
  CONSTRAINT `invoice_payments_ibfk_1` FOREIGN KEY (`invoice_id`) REFERENCES `invoices` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `invoice_payments`
--

LOCK TABLES `invoice_payments` WRITE;
/*!40000 ALTER TABLE `invoice_payments` DISABLE KEYS */;
/*!40000 ALTER TABLE `invoice_payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `invoices`
--

DROP TABLE IF EXISTS `invoices`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `invoices` (
  `id` varchar(50) NOT NULL,
  `branch_id` varchar(50) DEFAULT NULL,
  `customer_name` varchar(255) DEFAULT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `paid_amount` decimal(10,2) DEFAULT 0.00,
  `status` enum('PAID','PARTIAL','UNPAID') DEFAULT 'UNPAID',
  `due_date` date DEFAULT NULL,
  `description` text DEFAULT NULL,
  `source` varchar(50) DEFAULT 'MANUAL',
  `items` text DEFAULT NULL,
  `archived` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_invoices_branch` (`branch_id`),
  CONSTRAINT `invoices_ibfk_1` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `invoices`
--

LOCK TABLES `invoices` WRITE;
/*!40000 ALTER TABLE `invoices` DISABLE KEYS */;
/*!40000 ALTER TABLE `invoices` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patients`
--

DROP TABLE IF EXISTS `patients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `patients` (
  `id` varchar(50) NOT NULL,
  `name` varchar(255) NOT NULL,
  `age` int(11) DEFAULT NULL,
  `gender` enum('Male','Female','Other') DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `emergency_contact` varchar(255) DEFAULT NULL,
  `emergency_phone` varchar(20) DEFAULT NULL,
  `allergies` text DEFAULT NULL,
  `medical_conditions` text DEFAULT NULL,
  `current_medications` text DEFAULT NULL,
  `branch_id` varchar(50) DEFAULT NULL,
  `created_by` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `last_visit` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `created_by` (`created_by`),
  KEY `idx_patients_branch` (`branch_id`),
  KEY `idx_patients_phone` (`phone`),
  KEY `idx_patients_name` (`name`),
  CONSTRAINT `patients_ibfk_1` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`id`),
  CONSTRAINT `patients_ibfk_2` FOREIGN KEY (`created_by`) REFERENCES `staff` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patients`
--

LOCK TABLES `patients` WRITE;
/*!40000 ALTER TABLE `patients` DISABLE KEYS */;
/*!40000 ALTER TABLE `patients` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prescription_items`
--

DROP TABLE IF EXISTS `prescription_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `prescription_items` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `prescription_id` varchar(50) DEFAULT NULL,
  `medication_name` varchar(255) NOT NULL,
  `generic_name` varchar(255) DEFAULT NULL,
  `dosage` varchar(100) DEFAULT NULL,
  `frequency` varchar(100) DEFAULT NULL,
  `duration` varchar(100) DEFAULT NULL,
  `instructions` text DEFAULT NULL,
  `quantity_prescribed` int(11) DEFAULT NULL,
  `quantity_dispensed` int(11) DEFAULT 0,
  `product_id` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_prescription_items_prescription` (`prescription_id`),
  KEY `idx_prescription_items_product` (`product_id`),
  CONSTRAINT `prescription_items_ibfk_1` FOREIGN KEY (`prescription_id`) REFERENCES `prescriptions` (`id`),
  CONSTRAINT `prescription_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prescription_items`
--

LOCK TABLES `prescription_items` WRITE;
/*!40000 ALTER TABLE `prescription_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `prescription_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prescriptions`
--

DROP TABLE IF EXISTS `prescriptions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `prescriptions` (
  `id` varchar(50) NOT NULL,
  `patient_id` varchar(50) DEFAULT NULL,
  `doctor_name` varchar(255) DEFAULT NULL,
  `diagnosis` text DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `status` enum('ACTIVE','COMPLETED','CANCELLED') DEFAULT 'ACTIVE',
  `branch_id` varchar(50) DEFAULT NULL,
  `created_by` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `created_by` (`created_by`),
  KEY `idx_prescriptions_patient` (`patient_id`),
  KEY `idx_prescriptions_branch` (`branch_id`),
  CONSTRAINT `prescriptions_ibfk_1` FOREIGN KEY (`patient_id`) REFERENCES `patients` (`id`),
  CONSTRAINT `prescriptions_ibfk_2` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`id`),
  CONSTRAINT `prescriptions_ibfk_3` FOREIGN KEY (`created_by`) REFERENCES `staff` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prescriptions`
--

LOCK TABLES `prescriptions` WRITE;
/*!40000 ALTER TABLE `prescriptions` DISABLE KEYS */;
/*!40000 ALTER TABLE `prescriptions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `products` (
  `id` varchar(50) NOT NULL,
  `name` varchar(255) NOT NULL,
  `generic_name` varchar(255) DEFAULT NULL,
  `category` varchar(100) DEFAULT NULL,
  `cost_price` decimal(10,2) NOT NULL,
  `base_price` decimal(10,2) NOT NULL,
  `unit` varchar(50) DEFAULT 'Strip',
  `min_stock_level` int(11) DEFAULT 10,
  `requires_prescription` tinyint(1) DEFAULT 0,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` (`id`, `name`, `generic_name`, `category`, `cost_price`, `base_price`, `unit`, `min_stock_level`, `requires_prescription`, `created_at`) VALUES
('P-1766085883597-ofl9i9x41', 'ACECLOFENAC TABS', 'ACECLOFENAC TABS', 'General', 490.00, 550.00, 'Box', 750, 0, '2025-12-18 19:24:43'),
('P-1766085883924-dj87m7pn5', 'ALU CAT 1', 'ALU CAT 1', 'General', 637.03, 750.00, 'Box', 30, 0, '2025-12-18 19:24:43'),
('P-1766085884239-b3shg8wu2', 'AMPICILLIN INJ 500MG VIAL', 'AMPICILLIN INJ 500MG VIAL', 'General', 550.00, 950.00, 'Box', 171, 0, '2025-12-18 19:24:44'),
('P-1766085884541-hho5a7arx', 'AMPICLOX INJ 500MG VIAL', 'AMPICLOX INJ 500MG VIAL', 'General', 650.00, 850.00, 'Box', 515, 0, '2025-12-18 19:24:44'),
('P-1766085884851-rttsnibcv', 'ARTEMETHER INJ 80MG', 'ARTEMETHER INJ 80MG', 'General', 467.00, 600.00, 'Box', 555, 0, '2025-12-18 19:24:44'),
('P-1766085885173-dig3suad3', 'BENZATHINE PENICILLIN INJ PENAD', 'BENZATHINE PENICILLIN INJ PENAD', 'General', 796.34, 950.00, 'Box', 126, 0, '2025-12-18 19:24:45'),
('P-1766085885480-r15nps25s', 'BENZYL PENICILLIN INJ 5000000IU', 'BENZYL PENICILLIN INJ 5000000IU', 'General', 800.00, 950.00, 'Box', 146, 0, '2025-12-18 19:24:45'),
('P-1766085885794-29facwtjz', 'CANNULA 18G GREEN', 'CANNULA 18G GREEN', 'General', 185.09, 300.00, 'Box', 248, 0, '2025-12-18 19:24:45'),
('P-1766085886122-5a91es5px', 'CANNULA 20G PINK', 'CANNULA 20G PINK', 'General', 175.13, 300.00, 'Box', 446, 0, '2025-12-18 19:24:46'),
('P-1766085886464-td8isrb5x', 'CANNULA 22G BLUE', 'CANNULA 22G BLUE', 'General', 207.07, 300.00, 'Box', 312, 0, '2025-12-18 19:24:46'),
('P-1766085886763-la9kak9mb', 'CHLORAMPHENICOL EYE DROP BOTTLE', 'CHLORAMPHENICOL EYE DROP BOTTLE', 'General', 325.37, 550.00, 'Box', 39, 0, '2025-12-18 19:24:46'),
('P-1766085887077-kl4prwmdz', 'CIPROFLOXACIN IV', 'CIPROFLOXACIN IV', 'General', 750.00, 900.00, 'Box', 110, 0, '2025-12-18 19:24:47'),
('P-1766085887416-s0wxhkzrv', 'CLOTRIMAZOLE CREAM (OTHERS) PRI', 'CLOTRIMAZOLE CREAM (OTHERS) PRI', 'General', 401.10, 650.00, 'Box', 486, 0, '2025-12-18 19:24:47'),
('P-1766085887732-en5petcjo', 'CONDOM FIESTA', 'CONDOM FIESTA', 'General', 535.52, 750.00, 'Box', 30, 0, '2025-12-18 19:24:47'),
('P-1766085888044-ui4a3u6co', 'CONDOM FLAME', 'CONDOM FLAME', 'General', 780.00, 980.00, 'Box', 14, 0, '2025-12-18 19:24:47'),
('P-1766085888344-30gdtfq6i', 'CONDOM REGULAR (DUME)', 'CONDOM REGULAR (DUME)', 'General', 283.64, 350.00, 'Box', 10, 0, '2025-12-18 19:24:48'),
('P-1766085888673-xe8c2hw51', 'COTTON WOOL 50G', 'COTTON WOOL 50G', 'General', 505.00, 700.00, 'Box', 10, 0, '2025-12-18 19:24:48'),
('P-1766085888967-xidzmfjx3', 'DAWA YA MBA LOTION 100ML BOTTLE', 'DAWA YA MBA LOTION 100ML BOTTLE', 'General', 550.00, 750.00, 'Box', 29, 0, '2025-12-18 19:24:48'),
('P-1766085889272-u2ojsptxn', 'DICLOFENAC GEL TUBE', 'DICLOFENAC GEL TUBE', 'General', 549.99, 750.00, 'Box', 102, 0, '2025-12-18 19:24:49'),
('P-1766085889598-irgblvfgk', 'EUSOL 100ML BOTTLE', 'EUSOL 100ML BOTTLE', 'General', 425.00, 550.00, 'Box', 22, 0, '2025-12-18 19:24:49'),
('P-1766085889917-kw5j59nhd', 'FEEDING TUBE SIZE 16', 'FEEDING TUBE SIZE 16', 'General', 550.00, 700.00, 'Box', 10, 0, '2025-12-18 19:24:49'),
('P-1766085890231-x2fy3b5pp', 'FLUCAN TAB 150MG', 'FLUCAN TAB 150MG', 'General', 450.00, 550.00, 'Box', 10, 0, '2025-12-18 19:24:50'),
('P-1766085890564-0r87hxzrn', 'FLUCONAZOLE TABS 150 MG LOW PRI', 'FLUCONAZOLE TABS 150 MG LOW PRI', 'General', 220.00, 350.00, 'Box', 10, 0, '2025-12-18 19:24:50'),
('P-1766085890901-otmdy1la4', 'FUROSEMIDE INJECTION', 'FUROSEMIDE INJECTION', 'General', 350.26, 600.00, 'Box', 397, 0, '2025-12-18 19:24:50'),
('P-1766085891234-jdaujbn2q', 'GAUZE BANDAGE 15 CM 12s', 'GAUZE BANDAGE 15 CM 12s', 'General', 252.02, 300.00, 'Box', 703, 0, '2025-12-18 19:24:51'),
('P-1766085891552-ff6c0j69d', 'GAUZE BANDAGE 7.5 CM 12s', 'GAUZE BANDAGE 7.5 CM 12s', 'General', 104.17, 130.00, 'Box', 523, 0, '2025-12-18 19:24:51'),
('P-1766085891940-9veh9rag0', 'GENTAMYCIN EYE DROP BOTTLE', 'GENTAMYCIN EYE DROP BOTTLE', 'General', 300.00, 450.00, 'Box', 85, 0, '2025-12-18 19:24:51'),
('P-1766085892261-87195mbec', 'GENTIAN VIOLET GV BOTTLE', 'GENTIAN VIOLET GV BOTTLE', 'General', 482.26, 900.00, 'Box', 77, 0, '2025-12-18 19:24:52'),
('P-1766085892574-u8qbey7jh', 'GLOVES SURGICAL 1PAIR', 'GLOVES SURGICAL 1PAIR', 'General', 300.00, 500.00, 'Box', 35, 0, '2025-12-18 19:24:52'),
('P-1766085892874-m2ezapz94', 'GLUCOSE 50G', 'GLUCOSE 50G', 'General', 305.56, 390.00, 'Box', 472, 0, '2025-12-18 19:24:52'),
('P-1766085893171-0ow14z9ld', 'GLUCOSE 80G', 'GLUCOSE 80G', 'General', 389.98, 450.00, 'Box', 363, 0, '2025-12-18 19:24:53'),
('P-1766085893468-qyb2zsvt6', 'HYDROGEN PEROXIDE 3% BOTTLE', 'HYDROGEN PEROXIDE 3% BOTTLE', 'General', 350.24, 650.00, 'Box', 848, 0, '2025-12-18 19:24:53'),
('P-1766085893785-9yct6xqp2', 'HYDROGEN PEROXIDE 6%', 'HYDROGEN PEROXIDE 6%', 'General', 350.10, 600.00, 'Box', 339, 0, '2025-12-18 19:24:53'),
('P-1766085894097-jv2u8yocw', 'JOINT SUPPORT TAB 30\'S', 'JOINT SUPPORT TAB 30\'S', 'General', 538.89, 550.00, 'Box', 210, 0, '2025-12-18 19:24:53'),
('P-1766085894380-cmv7xnsmu', 'MAJI MADOGO', 'MAJI MADOGO', 'General', 375.00, 400.00, 'Box', 10, 0, '2025-12-18 19:24:54'),
('P-1766085894671-i4ax7bz3a', 'MAJI MAKUBWA', 'MAJI MAKUBWA', 'General', 833.05, 800.00, 'Box', 10, 0, '2025-12-18 19:24:54'),
('P-1766085894996-mh76dot9q', 'METHYLATED SPIRIT 100ML', 'METHYLATED SPIRIT 100ML', 'General', 403.68, 650.00, 'Box', 454, 0, '2025-12-18 19:24:54'),
('P-1766085895316-3tsoa1q3z', 'METRONIDAZOLE INJ', 'METRONIDAZOLE INJ', 'General', 550.00, 950.00, 'Box', 614, 0, '2025-12-18 19:24:55'),
('P-1766085895653-qabk6b86z', 'MICONAZOLE CREAM OTHERSLOW PRIC', 'MICONAZOLE CREAM OTHERSLOW PRIC', 'General', 665.00, 790.00, 'Box', 392, 0, '2025-12-18 19:24:55'),
('P-1766085895975-sixc2s75n', 'MISWAKI 550', 'MISWAKI 550', 'General', 417.00, 550.00, 'Box', 10, 0, '2025-12-18 19:24:55'),
('P-1766085896355-6v94udqok', 'MISWAKI YA SH 500', 'MISWAKI YA SH 500', 'General', 183.00, 250.00, 'Box', 10, 0, '2025-12-18 19:24:56'),
('P-1766085896677-7awcg1qx8', 'MOSQUITOR REPELANT FAMILY 70ML', 'MOSQUITOR REPELANT FAMILY 70ML', 'General', 648.04, 950.00, 'Box', 10, 0, '2025-12-18 19:24:56'),
('P-1766085896974-0w9c3iqxy', 'NASAL GASTRIC FEEDING TUBE 10', 'NASAL GASTRIC FEEDING TUBE 10', 'General', 536.12, 800.00, 'Box', 10, 0, '2025-12-18 19:24:56'),
('P-1766085897274-w26mztho8', 'NASAL GASTRIC FEEDING TUBE 18', 'NASAL GASTRIC FEEDING TUBE 18', 'General', 550.00, 800.00, 'Box', 10, 0, '2025-12-18 19:24:57'),
('P-1766085897591-r9i67se58', 'PAMBA STICK EAR 1000', 'PAMBA STICK EAR 1000', 'General', 500.00, 750.00, 'Box', 10, 0, '2025-12-18 19:24:57'),
('P-1766085897899-van1ojq64', 'PAMBA STICK EAR 500', 'PAMBA STICK EAR 500', 'General', 375.00, 350.00, 'Box', 10, 0, '2025-12-18 19:24:57'),
('P-1766085898199-jljk6u6mz', 'PEDZINC TAB PACKET', 'PEDZINC TAB PACKET', 'General', 498.89, 600.00, 'Box', 146, 0, '2025-12-18 19:24:58'),
('P-1766085898500-odqlowxkf', 'PLASTER 1.25CM', 'PLASTER 1.25CM', 'General', 520.00, 700.00, 'Box', 202, 0, '2025-12-18 19:24:58'),
('P-1766085898786-hk1empagy', 'POTTASIUM PERMANGANATE 100MLS', 'POTTASIUM PERMANGANATE 100MLS', 'General', 510.74, 800.00, 'Box', 102, 0, '2025-12-18 19:24:58'),
('P-1766085899072-4v5y36vcv', 'PPF INJ', 'PPF INJ', 'General', 800.00, 950.00, 'Box', 17, 0, '2025-12-18 19:24:58'),
('P-1766085899381-ekybpp2lf', 'PROMETHAZINE INJECTION', 'PROMETHAZINE INJECTION', 'General', 380.00, 650.00, 'Box', 10, 0, '2025-12-18 19:24:59'),
('P-1766085899674-32stdj6jc', 'SCALP VEIN (BUTTERFLY)', 'SCALP VEIN (BUTTERFLY)', 'General', 150.16, 250.00, 'Box', 60, 0, '2025-12-18 19:24:59'),
('P-1766085899971-390uv6kuw', 'SYRINGE 20 cc', 'SYRINGE 20 cc', 'General', 465.00, 550.00, 'Box', 140, 0, '2025-12-18 19:24:59'),
('P-1766085900272-vsopxiszp', 'SYRINGE 2CC', 'SYRINGE 2CC', 'General', 85.00, 100.00, 'Box', 80, 0, '2025-12-18 19:25:00'),
('P-1766085900605-k8y6sh5u2', 'SYRINGE 50ML FEEDING', 'SYRINGE 50ML FEEDING', 'General', 490.00, 600.00, 'Box', 63, 0, '2025-12-18 19:25:00'),
('P-1766085900909-y3jnh2tmk', 'TETRACYCLINE SKIN OINTMENT TUBE', 'TETRACYCLINE SKIN OINTMENT TUBE', 'General', 607.12, 900.00, 'Box', 10, 0, '2025-12-18 19:25:00'),
('P-1766085901228-3en36y3n8', 'TRUSTLY /FLEX P/ FAMILIA COC TA', 'TRUSTLY /FLEX P/ FAMILIA COC TA', 'General', 655.89, 900.00, 'Box', 186, 0, '2025-12-18 19:25:01'),
('P-1766085901525-ocj05z9a7', 'URINE BAG', 'URINE BAG', 'General', 550.00, 750.00, 'Box', 230, 0, '2025-12-18 19:25:01'),
('P-1766085901821-65ih175hz', 'VISKING RUBB KUBWA 25G', 'VISKING RUBB KUBWA 25G', 'General', 666.00, 800.00, 'Box', 10, 0, '2025-12-18 19:25:01'),
('P-1766085902211-t05g8p4c8', 'VISKING RUBB NDOGO 4GM', 'VISKING RUBB NDOGO 4GM', 'General', 167.00, 250.00, 'Box', 10, 0, '2025-12-18 19:25:02'),
('P-1766085902565-a4lvwp241', 'WHITEFIELD KOPO', 'WHITEFIELD KOPO', 'General', 650.00, 750.00, 'Box', 15, 0, '2025-12-18 19:25:02'),
('P-1766085903053-53nsmd4g5', 'WHITEFIELD OINTMENT TUBE', 'WHITEFIELD OINTMENT TUBE', 'General', 598.32, 750.00, 'Box', 361, 0, '2025-12-18 19:25:02'),
('P-1766085903415-11v4hodqh', 'ZOA ZOA NDOGO', 'ZOA ZOA NDOGO', 'General', 500.00, 550.00, 'Box', 10, 0, '2025-12-18 19:25:03'),
('P-1766086369927-yg8zjpxvo', 'ABDOMINAL BELT XXL', 'ABDOMINAL BELT XXL', 'General', 22300.00, 55000.00, 'Box', 2, 0, '2025-12-18 19:32:50'),
('P-1766086371306-khbfqn122', 'ABITOL TABS 4MG', 'ABITOL TABS 4MG', 'General', 2000.00, 7500.00, 'Box', 10, 0, '2025-12-18 19:32:51'),
('P-1766086371596-ap0og9gbo', 'ACNE FREE TUBE', 'ACNE FREE TUBE', 'General', 6831.95, 8500.00, 'Box', 75, 0, '2025-12-18 19:32:51'),
('P-1766086371882-dean4yn1x', 'ACRASON CREAM TUBE', 'ACRASON CREAM TUBE', 'General', 2900.00, 3200.00, 'Box', 10, 0, '2025-12-18 19:32:51'),
('P-1766086372151-6sppt18ua', 'ACTINAC PLUS TABLET', 'ACTINAC PLUS TABLET', 'General', 2545.76, 3000.00, 'Box', 225, 0, '2025-12-18 19:32:52'),
('P-1766086372468-jbaymtjh8', 'ACTION TAB', 'ACTION TAB', 'General', 6250.00, 7000.00, 'Box', 10, 0, '2025-12-18 19:32:52'),
('P-1766086372958-u051w00uu', 'ACYCLOVIR EYE OINTMENT', 'ACYCLOVIR EYE OINTMENT', 'General', 3000.00, 3500.00, 'Box', 10, 0, '2025-12-18 19:32:52'),
('P-1766086373237-yb2r7zs3x', 'ACYCLOVIR SKIN CREAM TUBE', 'ACYCLOVIR SKIN CREAM TUBE', 'General', 1280.06, 1700.00, 'Box', 81, 0, '2025-12-18 19:32:53'),
('P-1766086373517-4rgexi322', 'ACYCLOVIR TAB 200MG', 'ACYCLOVIR TAB 200MG', 'General', 9200.00, 11900.00, 'Box', 52, 0, '2025-12-18 19:32:53'),
('P-1766086373872-b3bvev5u4', 'ADRENALINE INJ', 'ADRENALINE INJ', 'General', 1154.54, 1200.00, 'Box', 60, 0, '2025-12-18 19:32:53'),
('P-1766086374145-jj9s3eald', 'ADULT DIAPERS', 'ADULT DIAPERS', 'General', 944.14, 1250.00, 'Box', 306, 0, '2025-12-18 19:32:54'),
('P-1766086374427-r39shfxp3', 'ALBENDAZOLE SYRUP BOTTLE', 'ALBENDAZOLE SYRUP BOTTLE', 'General', 550.00, 700.00, 'Box', 10041, 0, '2025-12-18 19:32:54'),
('P-1766086374713-yg1xp3roq', 'ALBENDAZOLE TAB 2\'S PACKET (ALB', 'ALBENDAZOLE TAB 2\'S PACKET (ALB', 'General', 269.65, 310.00, 'Box', 23577, 0, '2025-12-18 19:32:54'),
('P-1766086374989-7npepj5qe', 'ALLOPURINOL TAB 300MG 100\'S', 'ALLOPURINOL TAB 300MG 100\'S', 'General', 8034.51, 8900.00, 'Box', 10, 0, '2025-12-18 19:32:54'),
('P-1766086375342-rwx8h26it', 'ALTAPHAM SYRUP BOTTLE', 'ALTAPHAM SYRUP BOTTLE', 'General', 1500.00, 1750.00, 'Box', 10, 0, '2025-12-18 19:32:55'),
('P-1766086375598-xtlm4srxr', 'ALU CAT 2', 'ALU CAT 2', 'General', 900.00, 1050.00, 'Box', 10, 0, '2025-12-18 19:32:55'),
('P-1766086375973-b2z6uv2f2', 'ALU CAT 4 PACKET', 'ALU CAT 4 PACKET', 'General', 802.82, 1100.00, 'Box', 23677, 0, '2025-12-18 19:32:55'),
('P-1766086376272-qcaosj9zf', 'ALU SYRUP 60ML BOTTLE', 'ALU SYRUP 60ML BOTTLE', 'General', 2700.00, 3300.00, 'Box', 220, 0, '2025-12-18 19:32:56'),
('P-1766086376592-0vt52fggk', 'ALUGEL SYRUP BOTTLE', 'ALUGEL SYRUP BOTTLE', 'General', 1485.00, 1750.00, 'Box', 3, 0, '2025-12-18 19:32:56'),
('P-1766086376855-xqino4gpt', 'AMINOPHYLINE INJ', 'AMINOPHYLINE INJ', 'General', 985.00, 1150.00, 'Box', 55, 0, '2025-12-18 19:32:56'),
('P-1766086377117-burjkifdq', 'AMINOPHYLINE TAB PKT', 'AMINOPHYLINE TAB PKT', 'General', 2400.00, 3150.00, 'Box', 259, 0, '2025-12-18 19:32:56'),
('P-1766086377398-nuqmd3rva', 'AMITRIPTYLINE TAB', 'AMITRIPTYLINE TAB', 'General', 7763.77, 9800.00, 'Box', 1, 0, '2025-12-18 19:32:57'),
('P-1766086377852-no88sczw5', 'AMLODIPINE TAB 10MG', 'AMLODIPINE TAB 10MG', 'General', 1500.84, 2250.00, 'Box', 490, 0, '2025-12-18 19:32:57'),
('P-1766086378142-9rkhomj5b', 'AMLODIPINE TAB 5MG', 'AMLODIPINE TAB 5MG', 'General', 1097.50, 1800.00, 'Box', 366, 0, '2025-12-18 19:32:58'),
('P-1766086378437-pcf1pxpep', 'AMOL G CREAM TUBE', 'AMOL G CREAM TUBE', 'General', 2700.00, 3100.00, 'Box', 10, 0, '2025-12-18 19:32:58'),
('P-1766086378725-p0f76yqet', 'AMOX-CLAV SYRUP 228.5', 'AMOX-CLAV SYRUP 228.5', 'General', 3400.00, 4200.00, 'Box', 262, 0, '2025-12-18 19:32:58'),
('P-1766086379015-tjf05o9aw', 'AMOXCLAV TAB PACKET', 'AMOXCLAV TAB PACKET', 'General', 3804.78, 4300.00, 'Box', 2144, 0, '2025-12-18 19:32:58'),
('P-1766086379279-l9kiu2nar', 'AMOXLAV INJ', 'AMOXLAV INJ', 'General', 3209.11, 3950.00, 'Box', 408, 0, '2025-12-18 19:32:59'),
('P-1766086379579-pm7fz2au1', 'AMOXYLLIN CAP 250MG', 'AMOXYLLIN CAP 250MG', 'General', 3461.30, 4200.00, 'Box', 791, 0, '2025-12-18 19:32:59'),
('P-1766086379849-fm1tfovch', 'AMOXYLLIN DT TABS', 'AMOXYLLIN DT TABS', 'General', 5700.00, 7700.00, 'Box', 126, 0, '2025-12-18 19:32:59'),
('P-1766086380168-hghnlmxce', 'AMOXYLLINE SYRUP 100ML BOTTLE', 'AMOXYLLINE SYRUP 100ML BOTTLE', 'General', 843.97, 1150.00, 'Box', 3372, 0, '2025-12-18 19:33:00'),
('P-1766086380431-sq2sfha54', 'AMPICILLIN + SULBACTUM 375MG TA', 'AMPICILLIN + SULBACTUM 375MG TA', 'General', 11500.00, 15000.00, 'Box', 10, 0, '2025-12-18 19:33:00'),
('P-1766086380717-x1gm2zkoh', 'AMPICILLIN CAPS 250MG', 'AMPICILLIN CAPS 250MG', 'General', 6265.38, 7600.00, 'Box', 10, 0, '2025-12-18 19:33:00'),
('P-1766086381033-gz48hu2hx', 'AMPICILLIN SYRUP 100ML BOTTLE', 'AMPICILLIN SYRUP 100ML BOTTLE', 'General', 1100.00, 1350.00, 'Box', 10, 0, '2025-12-18 19:33:00'),
('P-1766086381310-tq3tqd6ra', 'AMPICLOX CAPS 500MG', 'AMPICLOX CAPS 500MG', 'General', 8542.20, 10000.00, 'Box', 4693, 0, '2025-12-18 19:33:01'),
('P-1766086381601-vi29blugp', 'AMPICLOX NEONATAL', 'AMPICLOX NEONATAL', 'General', 2450.00, 3100.00, 'Box', 54, 0, '2025-12-18 19:33:01'),
('P-1766086381891-3txero5z0', 'AMPICLOX SYRUP 100ML BOTTLE', 'AMPICLOX SYRUP 100ML BOTTLE', 'General', 1450.00, 1850.00, 'Box', 296, 0, '2025-12-18 19:33:01'),
('P-1766086382160-ui2grobtv', 'ANT-RABIES IMMUNOGLOBIN', 'ANT-RABIES IMMUNOGLOBIN', 'General', 20022.59, 24500.00, 'Box', 101, 0, '2025-12-18 19:33:02'),
('P-1766086382446-a76x8fnbj', 'ANTI-D IMMUNOGLOBULIN', 'ANTI-D IMMUNOGLOBULIN', 'General', 121000.00, 170000.00, 'Box', 3, 0, '2025-12-18 19:33:02'),
('P-1766086382744-6273fxg99', 'ANTIHISTAMINE CREAM TUBE', 'ANTIHISTAMINE CREAM TUBE', 'General', 1150.00, 1450.00, 'Box', 37, 0, '2025-12-18 19:33:02'),
('P-1766086383025-9c3ulvslp', 'ANUSOL OINTMENT TUBE', 'ANUSOL OINTMENT TUBE', 'General', 7500.00, 13000.00, 'Box', 10, 0, '2025-12-18 19:33:02'),
('P-1766086383325-n8euud4yl', 'ANUSOL SUPOSSITORY TABS', 'ANUSOL SUPOSSITORY TABS', 'General', 1033.60, 1400.00, 'Box', 10, 0, '2025-12-18 19:33:03'),
('P-1766086383664-068owsbv1', 'APCALIS CT 20MG', 'APCALIS CT 20MG', 'General', 2625.00, 3000.00, 'Box', 10, 0, '2025-12-18 19:33:03'),
('P-1766086383979-xrzs41muo', 'APDYL- H HERBAL SYRUP', 'APDYL- H HERBAL SYRUP', 'General', 1950.00, 2100.00, 'Box', 10, 0, '2025-12-18 19:33:03'),
('P-1766086384317-3e96wujh0', 'ARTEQUICK TAB 6s PACKET', 'ARTEQUICK TAB 6s PACKET', 'General', 7250.00, 8400.00, 'Box', 13, 0, '2025-12-18 19:33:04'),
('P-1766086384581-ws0weurdu', 'ARTESUNATE INJ 30MG', 'ARTESUNATE INJ 30MG', 'General', 2500.00, 2900.00, 'Box', 10, 0, '2025-12-18 19:33:04'),
('P-1766086384936-6kd88wfks', 'ARTESUNATE INJ. 60MG', 'ARTESUNATE INJ. 60MG', 'General', 1800.00, 2700.00, 'Box', 10, 0, '2025-12-18 19:33:04'),
('P-1766086385271-77lum5bkb', 'ASCARD TAB 75MG', 'ASCARD TAB 75MG', 'General', 1800.00, 2300.00, 'Box', 118, 0, '2025-12-18 19:33:05'),
('P-1766086385575-gfyot6dgh', 'ASCORIL D SYRUP', 'ASCORIL D SYRUP', 'General', 2700.00, 3400.00, 'Box', 45, 0, '2025-12-18 19:33:05'),
('P-1766086385837-9nxm5235d', 'ATENOLOL TAB 50MG', 'ATENOLOL TAB 50MG', 'General', 2303.95, 3400.00, 'Box', 47, 0, '2025-12-18 19:33:05'),
('P-1766086386163-8plaouy5y', 'ATORVASTATIN TAB 10MG', 'ATORVASTATIN TAB 10MG', 'General', 2215.54, 2500.00, 'Box', 66, 0, '2025-12-18 19:33:06'),
('P-1766086386460-vm4jvqjn0', 'ATORVASTATIN TABS 20MG', 'ATORVASTATIN TABS 20MG', 'General', 1614.63, 2900.00, 'Box', 70, 0, '2025-12-18 19:33:06'),
('P-1766086386847-79rwspukb', 'ATROPINE INJ', 'ATROPINE INJ', 'General', 997.11, 1350.00, 'Box', 110, 0, '2025-12-18 19:33:06'),
('P-1766086387130-iqaieruff', 'AZITHROMYCIN SYRUP BOTTLE 15MLS', 'AZITHROMYCIN SYRUP BOTTLE 15MLS', 'General', 1300.00, 1750.00, 'Box', 105, 0, '2025-12-18 19:33:07'),
('P-1766086387491-2cml5v3k5', 'AZITHROMYCIN TAB 500MG NOT AZUM', 'AZITHROMYCIN TAB 500MG NOT AZUM', 'General', 1100.14, 1300.00, 'Box', 1010, 0, '2025-12-18 19:33:07'),
('P-1766086387778-jo7b21yxg', 'AZUMA TAB 250MG', 'AZUMA TAB 250MG', 'General', 1100.00, 1450.00, 'Box', 164, 0, '2025-12-18 19:33:07'),
('P-1766086388078-qcce4pu24', 'AZUMA TAB 500MG', 'AZUMA TAB 500MG', 'General', 1800.54, 2150.00, 'Box', 2709, 0, '2025-12-18 19:33:07'),
('P-1766086388354-p6yh7ewhj', 'BABY WIPES', 'BABY WIPES', 'General', 2750.00, 2500.00, 'Box', 10, 0, '2025-12-18 19:33:08'),
('P-1766086388702-fu9bsq9an', 'BAHASHA KAKI 100\'S', 'BAHASHA KAKI 100\'S', 'General', 719.90, 1000.00, 'Box', 70, 0, '2025-12-18 19:33:08'),
('P-1766086388985-1plandd77', 'BAHASHA KAKI KUBWA 120\'S', 'BAHASHA KAKI KUBWA 120\'S', 'General', 4687.75, 6000.00, 'Box', 10, 0, '2025-12-18 19:33:08'),
('P-1766086389318-p3m1n85q2', 'BBE SOLUTION', 'BBE SOLUTION', 'General', 754.20, 1000.00, 'Box', 199, 0, '2025-12-18 19:33:09'),
('P-1766086389955-qp3sxa690', 'BELLADONA SYRUP 100ML BOTTLE', 'BELLADONA SYRUP 100ML BOTTLE', 'General', 1000.00, 1300.00, 'Box', 359, 0, '2025-12-18 19:33:09'),
('P-1766086390425-wz2c5pdkg', 'BENDROFLUMETHIAZIDE TAB', 'BENDROFLUMETHIAZIDE TAB', 'General', 6100.13, 6500.00, 'Box', 33, 0, '2025-12-18 19:33:10'),
('P-1766086390686-so8q78nka', 'BETACORT N CREAM', 'BETACORT N CREAM', 'General', 2050.20, 2350.00, 'Box', 320, 0, '2025-12-18 19:33:10'),
('P-1766086390974-hgnkhwal4', 'BETADERM CREAM', 'BETADERM CREAM', 'General', 2652.07, 3300.00, 'Box', 3, 0, '2025-12-18 19:33:10'),
('P-1766086391621-zb8bf09t7', 'BETASIL SYRUP CHILD', 'BETASIL SYRUP CHILD', 'General', 1000.00, 2200.00, 'Box', 10, 0, '2025-12-18 19:33:11'),
('P-1766086391929-1wr08gsgz', 'BETROZOLE SYRUP', 'BETROZOLE SYRUP', 'General', 2175.00, 2450.00, 'Box', 113, 0, '2025-12-18 19:33:11'),
('P-1766086392229-md6qth39y', 'BISACODYL TAB', 'BISACODYL TAB', 'General', 3700.04, 4500.00, 'Box', 135, 0, '2025-12-18 19:33:12'),
('P-1766086392915-sw9eqld93', 'BISOPROLOL TABLET 5MG', 'BISOPROLOL TABLET 5MG', 'General', 6630.14, 10500.00, 'Box', 123, 0, '2025-12-18 19:33:12'),
('P-1766086393341-jzfuv1bun', 'BISOPROLOL TABLET10MG', 'BISOPROLOL TABLET10MG', 'General', 8693.92, 10800.00, 'Box', 210, 0, '2025-12-18 19:33:13'),
('P-1766086393607-iomipcjno', 'BLOOD GIVING SET', 'BLOOD GIVING SET', 'General', 610.69, 1400.00, 'Box', 21, 0, '2025-12-18 19:33:13'),
('P-1766086393891-peop7vjgo', 'BONISAN', 'BONISAN', 'General', 6794.12, 8000.00, 'Box', 10, 0, '2025-12-18 19:33:13'),
('P-1766086394224-vvhs3yvbo', 'BORIC ACID EAR DROP BOTTLE', 'BORIC ACID EAR DROP BOTTLE', 'General', 650.00, 1000.00, 'Box', 18, 0, '2025-12-18 19:33:14'),
('P-1766086394780-q6svr19db', 'BROMOCRIPTINE TAB', 'BROMOCRIPTINE TAB', 'General', 16500.00, 18900.00, 'Box', 4, 0, '2025-12-18 19:33:14'),
('P-1766086395066-sv8m3xvm3', 'BROZEN SYRUP 100ML BOTTLE', 'BROZEN SYRUP 100ML BOTTLE', 'General', 857.12, 2250.00, 'Box', 139, 0, '2025-12-18 19:33:14'),
('P-1766086395336-7lr2jqwyw', 'BRUSTAN TAB PACKET', 'BRUSTAN TAB PACKET', 'General', 1852.91, 2000.00, 'Box', 3, 0, '2025-12-18 19:33:15'),
('P-1766086395775-dxo7auxfq', 'BURN CREAM 20G', 'BURN CREAM 20G', 'General', 1100.00, 1800.00, 'Box', 38, 0, '2025-12-18 19:33:15'),
('P-1766086396036-we1rmxkgk', 'BURNOX CREAM 30G TUBE', 'BURNOX CREAM 30G TUBE', 'General', 1838.80, 2100.00, 'Box', 10, 0, '2025-12-18 19:33:15'),
('P-1766086396308-zg942mk30', 'BURRETE GIVING SET', 'BURRETE GIVING SET', 'General', 2350.00, 2800.00, 'Box', 74, 0, '2025-12-18 19:33:16'),
('P-1766086396621-8fyn8he30', 'CALAMINE LOTION BOTTLE', 'CALAMINE LOTION BOTTLE', 'General', 762.20, 1200.00, 'Box', 109, 0, '2025-12-18 19:33:16'),
('P-1766086396916-ex5ss4yh3', 'CANDESARTAN TABS 16MG', 'CANDESARTAN TABS 16MG', 'General', 12066.79, 13800.00, 'Box', 153, 0, '2025-12-18 19:33:16'),
('P-1766086397216-dho4p9pdy', 'CANDESARTAN TABS 8MG 30\'s', 'CANDESARTAN TABS 8MG 30\'s', 'General', 6418.13, 7900.00, 'Box', 100, 0, '2025-12-18 19:33:17'),
('P-1766086397483-0v2qt26b1', 'CANDID POWDER', 'CANDID POWDER', 'General', 3455.00, 3700.00, 'Box', 22, 0, '2025-12-18 19:33:17'),
('P-1766086397754-a8gmsgxj4', 'CANDIDERM CREAM TUBE', 'CANDIDERM CREAM TUBE', 'General', 2150.00, 2300.00, 'Box', 10, 0, '2025-12-18 19:33:17'),
('P-1766086398013-momrzuc29', 'CANDISTAT CREAM TUBE', 'CANDISTAT CREAM TUBE', 'General', 1073.21, 1350.00, 'Box', 33, 0, '2025-12-18 19:33:17'),
('P-1766086398282-5qbdvd76d', 'CANNULA 24G YELLOW', 'CANNULA 24G YELLOW', 'General', 180.68, 300.00, 'Box', 2709, 0, '2025-12-18 19:33:18'),
('P-1766086398558-cgyf0c3pr', 'CAPTOPRIL TAB 25MG', 'CAPTOPRIL TAB 25MG', 'General', 6215.27, 8900.00, 'Box', 10, 0, '2025-12-18 19:33:18'),
('P-1766086398827-e04ges1pc', 'CARBAMAZEPINE TABS 200MG', 'CARBAMAZEPINE TABS 200MG', 'General', 9362.52, 11500.00, 'Box', 10, 0, '2025-12-18 19:33:18'),
('P-1766086399124-363n6qz59', 'CARBOCISTEINE SYRUP ADULT 5%', 'CARBOCISTEINE SYRUP ADULT 5%', 'General', 1900.00, 2250.00, 'Box', 24, 0, '2025-12-18 19:33:18'),
('P-1766086399408-aup4bwksf', 'CARBOCISTEINE SYRUP CHILD 2%', 'CARBOCISTEINE SYRUP CHILD 2%', 'General', 1760.00, 2250.00, 'Box', 77, 0, '2025-12-18 19:33:19'),
('P-1766086399732-702sw94ic', 'CARVEDILOL 12.5MG', 'CARVEDILOL 12.5MG', 'General', 3806.80, 4200.00, 'Box', 172, 0, '2025-12-18 19:33:19'),
('P-1766086399994-kb4xewwbb', 'CARVEDILOL 6.25MG', 'CARVEDILOL 6.25MG', 'General', 3300.00, 3700.00, 'Box', 161, 0, '2025-12-18 19:33:19'),
('P-1766086400267-w30z4exbs', 'CASTOR OIL BOTTLE', 'CASTOR OIL BOTTLE', 'General', 2700.00, 3100.00, 'Box', 9, 0, '2025-12-18 19:33:20'),
('P-1766086400552-pv9kg44v6', 'CATHY SANITARY PADS', 'CATHY SANITARY PADS', 'General', 3667.00, 4000.00, 'Box', 10, 0, '2025-12-18 19:33:20'),
('P-1766086400816-c7vbs9722', 'CEFADROXIL CAPS 500MG 10\'S', 'CEFADROXIL CAPS 500MG 10\'S', 'General', 3200.00, 3650.00, 'Box', 80, 0, '2025-12-18 19:33:20'),
('P-1766086401082-z5ogi908r', 'CEFIXIME 200MG TAB', 'CEFIXIME 200MG TAB', 'General', 3119.59, 3900.00, 'Box', 494, 0, '2025-12-18 19:33:20'),
('P-1766086401363-r6879lzp9', 'CEFIXIME 400MG TAB', 'CEFIXIME 400MG TAB', 'General', 6957.42, 8800.00, 'Box', 4428, 0, '2025-12-18 19:33:21'),
('P-1766086401767-9s24f15vb', 'CEFIXIME SYRUP', 'CEFIXIME SYRUP', 'General', 2550.00, 3950.00, 'Box', 10, 0, '2025-12-18 19:33:21'),
('P-1766086402039-h18ta93x4', 'CEFPODOXIME 200MG 10\'S', 'CEFPODOXIME 200MG 10\'S', 'General', 8800.00, 9600.00, 'Box', 10, 0, '2025-12-18 19:33:21'),
('P-1766086402321-h7u0cgbjo', 'CEFTRIAXONE + SULBACTAM INJ', 'CEFTRIAXONE + SULBACTAM INJ', 'General', 2100.00, 3000.00, 'Box', 697, 0, '2025-12-18 19:33:22'),
('P-1766086402614-0vwmjsm31', 'CEFTRIAXONE INJ 1G', 'CEFTRIAXONE INJ 1G', 'General', 680.32, 1000.00, 'Box', 201, 0, '2025-12-18 19:33:22'),
('P-1766086402909-a0z2d1yuf', 'CEFUROXIME 250MG 10\'S', 'CEFUROXIME 250MG 10\'S', 'General', 7729.03, 9400.00, 'Box', 10, 0, '2025-12-18 19:33:22'),
('P-1766086403240-qt3qqi8yz', 'CELESTAMINE TABS', 'CELESTAMINE TABS', 'General', 7500.00, 13000.00, 'Box', 10, 0, '2025-12-18 19:33:23'),
('P-1766086403579-wtq6nf526', 'CEPHALEXIN CAP 500MG', 'CEPHALEXIN CAP 500MG', 'General', 14179.84, 16900.00, 'Box', 29, 0, '2025-12-18 19:33:23'),
('P-1766086403860-ubtrsl7ro', 'CEPHALEXIN CAPS 250MG', 'CEPHALEXIN CAPS 250MG', 'General', 7000.00, 7900.00, 'Box', 1, 0, '2025-12-18 19:33:23'),
('P-1766086404130-d48lf8k98', 'CEPHALEXIN SYRUP 100ML BOTTLE', 'CEPHALEXIN SYRUP 100ML BOTTLE', 'General', 1405.36, 2100.00, 'Box', 615, 0, '2025-12-18 19:33:24'),
('P-1766086404431-rbuvf0in0', 'CERVICAL COLLAR', 'CERVICAL COLLAR', 'General', 15000.00, 22500.00, 'Box', 10, 0, '2025-12-18 19:33:24'),
('P-1766086404699-pao6w259s', 'CETRIZINE SYRUP BOTTLE', 'CETRIZINE SYRUP BOTTLE', 'General', 804.73, 1350.00, 'Box', 4010, 0, '2025-12-18 19:33:24'),
('P-1766086404951-lokbg5rt0', 'CETRIZINE TABS', 'CETRIZINE TABS', 'General', 1529.86, 2050.00, 'Box', 619, 0, '2025-12-18 19:33:24'),
('P-1766086405231-rdg7vchsc', 'CHESTCOF LOZENGES', 'CHESTCOF LOZENGES', 'General', 6400.00, 8400.00, 'Box', 68, 0, '2025-12-18 19:33:25'),
('P-1766086405550-3wpsozkka', 'CHESTCOF SYRUP BOTTLE', 'CHESTCOF SYRUP BOTTLE', 'General', 1800.00, 2200.00, 'Box', 285, 0, '2025-12-18 19:33:25'),
('P-1766086405808-cpax9c8fm', 'CHLORAMPHENICOL CAPS', 'CHLORAMPHENICOL CAPS', 'General', 6140.64, 7950.00, 'Box', 327, 0, '2025-12-18 19:33:25'),
('P-1766086406069-tqgjq3ttz', 'CHLORAMPHENICOL EYE OINT TUBE', 'CHLORAMPHENICOL EYE OINT TUBE', 'General', 505.33, 750.00, 'Box', 1372, 0, '2025-12-18 19:33:25'),
('P-1766086406325-3jspbj94c', 'CHLORAMPHENICOL SYRUP 100ML', 'CHLORAMPHENICOL SYRUP 100ML', 'General', 1400.00, 1800.00, 'Box', 422, 0, '2025-12-18 19:33:26'),
('P-1766086406572-eqkyl95vg', 'CHROMC CUTGUT NO. 2/0  P12', 'CHROMC CUTGUT NO. 2/0  P12', 'General', 11580.00, 18000.00, 'Box', 20, 0, '2025-12-18 19:33:26'),
('P-1766086406838-39zx075fk', 'CIFRAN CT-100', 'CIFRAN CT-100', 'General', 3593.00, 4300.00, 'Box', 255, 0, '2025-12-18 19:33:26'),
('P-1766086407107-rn4r1scz5', 'CIMETIDINE TAB 400MG', 'CIMETIDINE TAB 400MG', 'General', 24300.00, 25500.00, 'Box', 20, 0, '2025-12-18 19:33:26'),
('P-1766086407407-aieg5fomx', 'CIPRO EYE/EAR DROP BOTTLE', 'CIPRO EYE/EAR DROP BOTTLE', 'General', 400.00, 1100.00, 'Box', 22, 0, '2025-12-18 19:33:27'),
('P-1766086407773-ihopaegzf', 'CIPROFLOXACIN TAB', 'CIPROFLOXACIN TAB', 'General', 4790.89, 6350.00, 'Box', 39, 0, '2025-12-18 19:33:27'),
('P-1766086408110-jmb6o70v1', 'CITAL SYRUP', 'CITAL SYRUP', 'General', 5800.00, 7200.00, 'Box', 140, 0, '2025-12-18 19:33:27'),
('P-1766086408381-68oxfu69h', 'CLARITHROMYCIN 20\'S TAB', 'CLARITHROMYCIN 20\'S TAB', 'General', 14560.00, 18800.00, 'Box', 46, 0, '2025-12-18 19:33:28'),
('P-1766086408644-d72k9r9rv', 'CLEAV KIT', 'CLEAV KIT', 'General', 6660.71, 30000.00, 'Box', 77, 0, '2025-12-18 19:33:28'),
('P-1766086408912-9017qogyh', 'CLEAV TABS 4\'S', 'CLEAV TABS 4\'S', 'General', 2300.00, 3900.00, 'Box', 64, 0, '2025-12-18 19:33:28'),
('P-1766086409251-arw25x15r', 'CLINDAMYCIN CAPS 150MG', 'CLINDAMYCIN CAPS 150MG', 'General', 7119.45, 7900.00, 'Box', 10, 0, '2025-12-18 19:33:29'),
('P-1766086409520-d4j1fla45', 'CLINDAMYCIN GEL 1%', 'CLINDAMYCIN GEL 1%', 'General', 1300.00, 2500.00, 'Box', 64, 0, '2025-12-18 19:33:29'),
('P-1766086409803-nnx91eqop', 'CLOMIPHENE TAB', 'CLOMIPHENE TAB', 'General', 2700.00, 3000.00, 'Box', 127, 0, '2025-12-18 19:33:29'),
('P-1766086410067-shae7doh8', 'CLOPIDOGREL TAB', 'CLOPIDOGREL TAB', 'General', 3497.54, 3950.00, 'Box', 148, 0, '2025-12-18 19:33:29'),
('P-1766086475122-i0sf82w7v', 'CLOTRILIN V CREAM', 'CLOTRILIN V CREAM', 'General', 1000.00, 1350.00, 'Box', 608, 0, '2025-12-18 19:34:35'),
('P-1766086475970-xrr3oydda', 'CLOTRIMAZOLE PESSARY 6s PACKET', 'CLOTRIMAZOLE PESSARY 6s PACKET', 'General', 650.00, 1000.00, 'Box', 1263, 0, '2025-12-18 19:34:35'),
('P-1766086476280-9tbuxvh4j', 'COFFNIL HERBAL SYRUP', 'COFFNIL HERBAL SYRUP', 'General', 1500.00, 1800.00, 'Box', 347, 0, '2025-12-18 19:34:36'),
('P-1766086476561-d4dafqep7', 'COFTA LOZENGES', 'COFTA LOZENGES', 'General', 6596.83, 7800.00, 'Box', 10, 0, '2025-12-18 19:34:36'),
('P-1766086476827-dpecgt4nn', 'COLD CAP SYRUP', 'COLD CAP SYRUP', 'General', 2500.00, 3000.00, 'Box', 10, 0, '2025-12-18 19:34:36'),
('P-1766086477130-hqpw2qrho', 'COLD OFF CAP', 'COLD OFF CAP', 'General', 7550.00, 7950.00, 'Box', 10, 0, '2025-12-18 19:34:36'),
('P-1766086477533-39616oeu7', 'COLD OIL (SEVEN SEAS)', 'COLD OIL (SEVEN SEAS)', 'General', 8000.00, 9000.00, 'Box', 10, 0, '2025-12-18 19:34:37'),
('P-1766086477811-0chln1heg', 'COLD VAN CAPS', 'COLD VAN CAPS', 'General', 0.00, 7900.00, 'Box', 3, 0, '2025-12-18 19:34:37'),
('P-1766086478084-eqn1u0gim', 'COLDCAP 96\'S CAPS', 'COLDCAP 96\'S CAPS', 'General', 12500.00, 14400.00, 'Box', 10, 0, '2025-12-18 19:34:37'),
('P-1766086478356-vahzvxa7b', 'COLDRIL CAPS', 'COLDRIL CAPS', 'General', 1800.00, 2100.00, 'Box', 443, 0, '2025-12-18 19:34:38'),
('P-1766086478650-j515az9t2', 'COLDRIL SYRUP BOTTLE', 'COLDRIL SYRUP BOTTLE', 'General', 1601.98, 2000.00, 'Box', 346, 0, '2025-12-18 19:34:38'),
('P-1766086478920-fsz6icne1', 'COLGATE  140G', 'COLGATE  140G', 'General', 3326.58, 3900.00, 'Box', 10, 0, '2025-12-18 19:34:38'),
('P-1766086479187-8qi82gh2x', 'COLGATE  70G', 'COLGATE  70G', 'General', 1920.00, 2300.00, 'Box', 61, 0, '2025-12-18 19:34:39'),
('P-1766086479476-qiapkrkmr', 'COLGATE CHARCOAL 120G', 'COLGATE CHARCOAL 120G', 'General', 4400.00, 4700.00, 'Box', 10, 0, '2025-12-18 19:34:39'),
('P-1766086479752-r3vbum5kw', 'COLGATE MAXFRESH 130G', 'COLGATE MAXFRESH 130G', 'General', 3792.00, 4000.00, 'Box', 10, 0, '2025-12-18 19:34:39'),
('P-1766086480031-6cqw6ulrl', 'COLGATE MAXFRESH 65G', 'COLGATE MAXFRESH 65G', 'General', 2000.00, 2300.00, 'Box', 10, 0, '2025-12-18 19:34:39'),
('P-1766086480321-hqsz8woy6', 'COLGATE MISWAKI', 'COLGATE MISWAKI', 'General', 1151.86, 1400.00, 'Box', 36, 0, '2025-12-18 19:34:40'),
('P-1766086480628-0o0b99sc6', 'COPHYDEX SYRUP BOTTLE', 'COPHYDEX SYRUP BOTTLE', 'General', 1500.44, 1950.00, 'Box', 2, 0, '2025-12-18 19:34:40'),
('P-1766086480911-84pseo6hs', 'CORD CLAMP', 'CORD CLAMP', 'General', 111.17, 250.00, 'Box', 1410, 0, '2025-12-18 19:34:40'),
('P-1766086481178-q7zks9imv', 'COTTON WOOL 100G', 'COTTON WOOL 100G', 'General', 895.51, 1300.00, 'Box', 620, 0, '2025-12-18 19:34:41'),
('P-1766086481446-f5dfnd4bt', 'CREPE BANDAGE 10CM', 'CREPE BANDAGE 10CM', 'General', 1079.31, 1600.00, 'Box', 10, 0, '2025-12-18 19:34:41'),
('P-1766086481712-z3g7xqcxy', 'CREPE BANDAGE 15 CM', 'CREPE BANDAGE 15 CM', 'General', 1268.92, 1900.00, 'Box', 89, 0, '2025-12-18 19:34:41'),
('P-1766086481980-ptm861iya', 'CREPE BANDAGE 5CM', 'CREPE BANDAGE 5CM', 'General', 736.76, 1200.00, 'Box', 587, 0, '2025-12-18 19:34:41'),
('P-1766086482239-qq7x4kgfn', 'CREPE BANDAGE 7.5 CM', 'CREPE BANDAGE 7.5 CM', 'General', 648.20, 1400.00, 'Box', 358, 0, '2025-12-18 19:34:42'),
('P-1766086482502-9yojleh1g', 'DAWA TATU TABS', 'DAWA TATU TABS', 'General', 8499.50, 9300.00, 'Box', 36, 0, '2025-12-18 19:34:42'),
('P-1766086482769-a0rc9j3ks', 'DEEP HEAT SPRAY', 'DEEP HEAT SPRAY', 'General', 13590.91, 17800.00, 'Box', 54, 0, '2025-12-18 19:34:42'),
('P-1766086483135-hdzi0d5a6', 'DENTAMOL TAB', 'DENTAMOL TAB', 'General', 1956.31, 2200.00, 'Box', 4, 0, '2025-12-18 19:34:43'),
('P-1766086483423-9il88j76e', 'DENTAWISS 125MLS', 'DENTAWISS 125MLS', 'General', 3000.00, 3400.00, 'Box', 10, 0, '2025-12-18 19:34:43'),
('P-1766086483808-ko2d9dith', 'DEPO PROVERA INJ', 'DEPO PROVERA INJ', 'General', 1000.00, 1600.00, 'Box', 185, 0, '2025-12-18 19:34:43'),
('P-1766086484062-dsjem0rkp', 'DEPROFOS INJ.', 'DEPROFOS INJ.', 'General', 18000.00, 22000.00, 'Box', 12, 0, '2025-12-18 19:34:43'),
('P-1766086484326-rdvuduimn', 'DERMAQUIT CREAM 15MG', 'DERMAQUIT CREAM 15MG', 'General', 3200.00, 3500.00, 'Box', 6, 0, '2025-12-18 19:34:44'),
('P-1766086484593-0ozn0q3k8', 'DESLORATADINE TABS 30\'S', 'DESLORATADINE TABS 30\'S', 'General', 5493.29, 8000.00, 'Box', 10, 0, '2025-12-18 19:34:44'),
('P-1766086484861-xkcwxqg6s', 'DETTOL BRND 60MLS', 'DETTOL BRND 60MLS', 'General', 1672.14, 1950.00, 'Box', 10, 0, '2025-12-18 19:34:44'),
('P-1766086485120-yfn3lru0o', 'DETTOL SOAP', 'DETTOL SOAP', 'General', 1583.33, 1300.00, 'Box', 10, 0, '2025-12-18 19:34:44'),
('P-1766086485679-zbi352pye', 'DETTOL SOAP JUNIOR', 'DETTOL SOAP JUNIOR', 'General', 1007.00, 1280.00, 'Box', 10, 0, '2025-12-18 19:34:45'),
('P-1766086485947-ogsflkoaf', 'DETTOL SOAP KUBWA', 'DETTOL SOAP KUBWA', 'General', 2222.22, 2300.00, 'Box', 10, 0, '2025-12-18 19:34:45'),
('P-1766086486203-onb02whza', 'DETTOL SOLN 125ML', 'DETTOL SOLN 125ML', 'General', 3650.00, 3950.00, 'Box', 10, 0, '2025-12-18 19:34:46'),
('P-1766086486463-c0bhul0se', 'DETTOL SOLN 50MLS', 'DETTOL SOLN 50MLS', 'General', 1668.00, 1950.00, 'Box', 12, 0, '2025-12-18 19:34:46'),
('P-1766086486727-lcz0ke9t0', 'DETTOL SOLUTION 100MLS BOTTLE', 'DETTOL SOLUTION 100MLS BOTTLE', 'General', 1178.00, 1350.00, 'Box', 10, 0, '2025-12-18 19:34:46'),
('P-1766086486984-douk5garj', 'DETTTOL SOLN 500MLS', 'DETTTOL SOLN 500MLS', 'General', 9500.00, 11000.00, 'Box', 10, 0, '2025-12-18 19:34:46'),
('P-1766086487271-z4dg4mjp9', 'DEXA-CHLORO EYE DROP BOTTLE', 'DEXA-CHLORO EYE DROP BOTTLE', 'General', 1300.00, 1750.00, 'Box', 175, 0, '2025-12-18 19:34:47'),
('P-1766086487565-7nwp3gjdy', 'DEXA-GENTA EYE DROP', 'DEXA-GENTA EYE DROP', 'General', 1700.00, 2150.00, 'Box', 10, 0, '2025-12-18 19:34:47'),
('P-1766086487842-6p2x5fqi8', 'DEXA-NEO EYE DROP BOTTLE', 'DEXA-NEO EYE DROP BOTTLE', 'General', 769.46, 950.00, 'Box', 1139, 0, '2025-12-18 19:34:47'),
('P-1766086488135-f9u9ktzec', 'DEXAMETHASONE EYE DROPS', 'DEXAMETHASONE EYE DROPS', 'General', 700.00, 1200.00, 'Box', 960, 0, '2025-12-18 19:34:47'),
('P-1766086488390-8xsjtgx5z', 'DEXAMETHASONE INJ', 'DEXAMETHASONE INJ', 'General', 718.85, 1400.00, 'Box', 100, 0, '2025-12-18 19:34:48'),
('P-1766086488704-vzj03he3r', 'DEXAMETHASONE TAB', 'DEXAMETHASONE TAB', 'General', 9500.00, 10950.00, 'Box', 10, 0, '2025-12-18 19:34:48'),
('P-1766086488947-0ujhucmuv', 'DEXTROSE 10%', 'DEXTROSE 10%', 'General', 1325.00, 1900.00, 'Box', 10, 0, '2025-12-18 19:34:48'),
('P-1766086489377-xo2qdgx0y', 'DEXTROSE 5%', 'DEXTROSE 5%', 'General', 949.40, 1100.00, 'Box', 10, 0, '2025-12-18 19:34:49'),
('P-1766086489645-2xnn6j5zg', 'DEXTROSE+ NORMAL SALINE (DNS)', 'DEXTROSE+ NORMAL SALINE (DNS)', 'General', 1325.00, 1900.00, 'Box', 10, 0, '2025-12-18 19:34:49'),
('P-1766086489938-ri0hyrc4u', 'DIAZEPAM INJ', 'DIAZEPAM INJ', 'General', 1100.00, 1250.00, 'Box', 50, 0, '2025-12-18 19:34:49'),
('P-1766086490196-953og6yyi', 'DIAZEPAM TABS PKT', 'DIAZEPAM TABS PKT', 'General', 2000.00, 3300.00, 'Box', 27, 0, '2025-12-18 19:34:50'),
('P-1766086490503-siqgnuc4s', 'DICLOFENAC INJ 75MG AMP', 'DICLOFENAC INJ 75MG AMP', 'General', 150.17, 250.00, 'Box', 2555, 0, '2025-12-18 19:34:50'),
('P-1766086490929-rkcck4xfj', 'DICLOFENAC TABS PACKET', 'DICLOFENAC TABS PACKET', 'General', 1160.00, 1700.00, 'Box', 115, 0, '2025-12-18 19:34:50'),
('P-1766086491270-g4hvoseb6', 'DICLOPAR CHUI TABS PACKET', 'DICLOPAR CHUI TABS PACKET', 'General', 4183.24, 4800.00, 'Box', 532, 0, '2025-12-18 19:34:51'),
('P-1766086491548-3md2xltb3', 'DICLOPAR GEL TUBE', 'DICLOPAR GEL TUBE', 'General', 2099.70, 2350.00, 'Box', 153, 0, '2025-12-18 19:34:51'),
('P-1766086491843-2wzq7c20t', 'DICLOPAR MR TAB', 'DICLOPAR MR TAB', 'General', 1150.00, 1300.00, 'Box', 10, 0, '2025-12-18 19:34:51'),
('P-1766086492111-l8n60a4z5', 'DIGOXIN TAB', 'DIGOXIN TAB', 'General', 9000.00, 14000.00, 'Box', 10, 0, '2025-12-18 19:34:51'),
('P-1766086492401-88vx5jl0q', 'DOMPERIDONE 10MG TAB', 'DOMPERIDONE 10MG TAB', 'General', 7750.00, 9800.00, 'Box', 134, 0, '2025-12-18 19:34:52'),
('P-1766086492669-ya6cbt4hv', 'DOXYCYCLINE CAPS PACKET', 'DOXYCYCLINE CAPS PACKET', 'General', 4582.00, 6400.00, 'Box', 82, 0, '2025-12-18 19:34:52'),
('P-1766086492942-d1s5qb2o6', 'DR COLD SYRUP BOTTLE', 'DR COLD SYRUP BOTTLE', 'General', 2097.00, 2250.00, 'Box', 10, 0, '2025-12-18 19:34:52'),
('P-1766086493242-dpnspmunj', 'DR COLD TAB 4\'S', 'DR COLD TAB 4\'S', 'General', 292.00, 340.00, 'Box', 1800, 0, '2025-12-18 19:34:53'),
('P-1766086493523-yp9ko8s3v', 'DUO-COTECXIN CHILD PACKET', 'DUO-COTECXIN CHILD PACKET', 'General', 3578.00, 4800.00, 'Box', 10, 0, '2025-12-18 19:34:53'),
('P-1766086493789-dxt8fbhhc', 'DUO-COTECXIN TAB ADULT 9s PACK', 'DUO-COTECXIN TAB ADULT 9s PACK', 'General', 6250.00, 7900.00, 'Box', 10, 0, '2025-12-18 19:34:53'),
('P-1766086494063-g6rdkcxkq', 'DUPHASTON TAB', 'DUPHASTON TAB', 'General', 19820.00, 30000.00, 'Box', 20, 0, '2025-12-18 19:34:53'),
('P-1766086494325-k7w5thllf', 'ECONAZINE CREAM 10G', 'ECONAZINE CREAM 10G', 'General', 1300.00, 2500.00, 'Box', 50, 0, '2025-12-18 19:34:54'),
('P-1766086494599-jpr5y1t4p', 'EKEFLIN TAB PACKET', 'EKEFLIN TAB PACKET', 'General', 1655.42, 1850.00, 'Box', 10, 0, '2025-12-18 19:34:54'),
('P-1766086494953-13bpimq5h', 'ELBOW SUPPORT XL', 'ELBOW SUPPORT XL', 'General', 8850.00, 12400.00, 'Box', 10, 0, '2025-12-18 19:34:54'),
('P-1766086495219-h76joo8zl', 'ELYCLOB G CREAM TUBE', 'ELYCLOB G CREAM TUBE', 'General', 2200.00, 2350.00, 'Box', 198, 0, '2025-12-18 19:34:55'),
('P-1766086495496-22ohel2xs', 'ELYCORT CREAM TUBE', 'ELYCORT CREAM TUBE', 'General', 1309.30, 1850.00, 'Box', 275, 0, '2025-12-18 19:34:55'),
('P-1766086495767-yqwxbdxe3', 'ELYCORT OINTMENT TUBE', 'ELYCORT OINTMENT TUBE', 'General', 1550.00, 1800.00, 'Box', 68, 0, '2025-12-18 19:34:55'),
('P-1766086496050-gd4d7oh9q', 'ELYVATE CREAM TUBE', 'ELYVATE CREAM TUBE', 'General', 1302.10, 1450.00, 'Box', 141, 0, '2025-12-18 19:34:55'),
('P-1766086496334-bu1l2fpm0', 'ELYVATE OINTMENT TUBE', 'ELYVATE OINTMENT TUBE', 'General', 1375.25, 1550.00, 'Box', 6, 0, '2025-12-18 19:34:56'),
('P-1766086496602-8kv6110ij', 'EMDELYN SYRUP ADULT BOTTLE', 'EMDELYN SYRUP ADULT BOTTLE', 'General', 1811.21, 2250.00, 'Box', 131, 0, '2025-12-18 19:34:56'),
('P-1766086496879-b1q7vmis9', 'EMDELYN SYRUP CHILD 100ML', 'EMDELYN SYRUP CHILD 100ML', 'General', 1800.00, 1950.00, 'Box', 10, 0, '2025-12-18 19:34:56'),
('P-1766086497183-uejc98562', 'ENALAPRIL TAB', 'ENALAPRIL TAB', 'General', 6555.00, 8000.00, 'Box', 31, 0, '2025-12-18 19:34:57'),
('P-1766086497448-e1f0ho4mj', 'ENEMAX', 'ENEMAX', 'General', 5166.67, 5600.00, 'Box', 46, 0, '2025-12-18 19:34:57'),
('P-1766086497718-oknq0z4o9', 'ENO LEMON SACHET', 'ENO LEMON SACHET', 'General', 13710.16, 16200.00, 'Box', 10, 0, '2025-12-18 19:34:57'),
('P-1766086497994-hgs8c9ebz', 'ENO TABS', 'ENO TABS', 'General', 11097.67, 13500.00, 'Box', 10, 0, '2025-12-18 19:34:57'),
('P-1766086498275-8hnsygt34', 'ENOXAPARIN INJ', 'ENOXAPARIN INJ', 'General', 13500.00, 15800.00, 'Box', 9, 0, '2025-12-18 19:34:58'),
('P-1766086498536-3t90aa8n6', 'ENTEZMA OINTMENT TUBE 30GM', 'ENTEZMA OINTMENT TUBE 30GM', 'General', 4213.99, 4800.00, 'Box', 10, 0, '2025-12-18 19:34:58'),
('P-1766086498800-joiz4yf06', 'EPHEDRINE INJ.', 'EPHEDRINE INJ.', 'General', 535.00, 1200.00, 'Box', 10, 0, '2025-12-18 19:34:58'),
('P-1766086499066-gs8o9nk8a', 'EPHEDRINE NASAL DROP ISORYN CHD', 'EPHEDRINE NASAL DROP ISORYN CHD', 'General', 1550.00, 1850.00, 'Box', 696, 0, '2025-12-18 19:34:58'),
('P-1766086499327-c064fqppq', 'EPHEDRINE NASAL ISORYN DROP ADT', 'EPHEDRINE NASAL ISORYN DROP ADT', 'General', 1550.00, 1850.00, 'Box', 34, 0, '2025-12-18 19:34:59'),
('P-1766086499605-w3endi7un', 'ERECTO TAB 100MG 1s  PACKET', 'ERECTO TAB 100MG 1s  PACKET', 'General', 2785.00, 3100.00, 'Box', 237, 0, '2025-12-18 19:34:59'),
('P-1766086499910-9gyi5evs1', 'ERECTO TAB 50MG 1s PACKET', 'ERECTO TAB 50MG 1s PACKET', 'General', 1620.21, 1850.00, 'Box', 778, 0, '2025-12-18 19:34:59'),
('P-1766086500190-irbbp7rl2', 'ERYTHROMYCIN TAB PACKET', 'ERYTHROMYCIN TAB PACKET', 'General', 7976.67, 8800.00, 'Box', 469, 0, '2025-12-18 19:35:00'),
('P-1766086500480-bh6d8rqua', 'ERYTHROMYCINE SYRUP 100ML BOTTL', 'ERYTHROMYCINE SYRUP 100ML BOTTL', 'General', 1300.00, 1500.00, 'Box', 756, 0, '2025-12-18 19:35:00'),
('P-1766086500752-yknrccwq3', 'ESOMEPRAZOLE 40MG TABS', 'ESOMEPRAZOLE 40MG TABS', 'General', 5350.00, 5900.00, 'Box', 62, 0, '2025-12-18 19:35:00'),
('P-1766086501033-blmj1jc8b', 'FASTUM CAP', 'FASTUM CAP', 'General', 19500.00, 21500.00, 'Box', 10, 0, '2025-12-18 19:35:00'),
('P-1766086501321-ch45gf3wp', 'FASTUM GEL 30MG', 'FASTUM GEL 30MG', 'General', 4600.00, 5350.00, 'Box', 10, 0, '2025-12-18 19:35:01'),
('P-1766086501625-cmqrmci43', 'FEFO TAB 100s PACKET', 'FEFO TAB 100s PACKET', 'General', 2749.43, 3400.00, 'Box', 40, 0, '2025-12-18 19:35:01'),
('P-1766086501916-d9ekkanzs', 'FERRO/ FERROTONE B SYRUP 100ML', 'FERRO/ FERROTONE B SYRUP 100ML', 'General', 0.00, 1800.00, 'Box', 10, 0, '2025-12-18 19:35:01'),
('P-1766086502209-0udgziv4a', 'FERROTONE CAPS 50\'S', 'FERROTONE CAPS 50\'S', 'General', 6006.33, 7950.00, 'Box', 10, 0, '2025-12-18 19:35:02'),
('P-1766086502549-nsro5xhf9', 'FINASTERIDE TABS 5MG 30\'s', 'FINASTERIDE TABS 5MG 30\'s', 'General', 9363.00, 12500.00, 'Box', 88, 0, '2025-12-18 19:35:02'),
('P-1766086502846-ww5hzsnvx', 'FLAMAR MX TABS PACKET', 'FLAMAR MX TABS PACKET', 'General', 3650.00, 3950.00, 'Box', 10, 0, '2025-12-18 19:35:02'),
('P-1766086503148-5fvyj0xfw', 'FLAVOUR TAB', 'FLAVOUR TAB', 'General', 182.50, 400.00, 'Box', 2332, 0, '2025-12-18 19:35:03'),
('P-1766086503455-m49f343wb', 'FLUCAMOX CAPS PACKET', 'FLUCAMOX CAPS PACKET', 'General', 6809.62, 7500.00, 'Box', 328, 0, '2025-12-18 19:35:03'),
('P-1766086503783-epam8ttq6', 'FLUCAMOX SYRUP 100ML BOTTLE', 'FLUCAMOX SYRUP 100ML BOTTLE', 'General', 5400.00, 8500.00, 'Box', 9, 0, '2025-12-18 19:35:03'),
('P-1766086504064-cixkl8d45', 'FLUCOMOL CAPS', 'FLUCOMOL CAPS', 'General', 18250.00, 22000.00, 'Box', 10, 0, '2025-12-18 19:35:03'),
('P-1766086504351-zro3uycmu', 'FLUCONAZOLE INJ', 'FLUCONAZOLE INJ', 'General', 1997.04, 2350.00, 'Box', 28, 0, '2025-12-18 19:35:04'),
('P-1766086504651-19gwjv6da', 'FLUCONAZOLE TABS 200MG', 'FLUCONAZOLE TABS 200MG', 'General', 1400.00, 3500.00, 'Box', 423, 0, '2025-12-18 19:35:04'),
('P-1766086504964-v0ko59cyu', 'FLUCOR DAY', 'FLUCOR DAY', 'General', 3200.00, 3200.00, 'Box', 10, 0, '2025-12-18 19:35:04'),
('P-1766086505279-bmiah2x80', 'FLUTICASONE NASAL SPRAY', 'FLUTICASONE NASAL SPRAY', 'General', 8000.00, 11300.00, 'Box', 55, 0, '2025-12-18 19:35:05'),
('P-1766086505551-fnaqr0t3s', 'FOLIC ACID TAB PKT', 'FOLIC ACID TAB PKT', 'General', 1359.21, 1950.00, 'Box', 39, 0, '2025-12-18 19:35:05'),
('P-1766086505859-gcbdycbzc', 'FOLLEY BALOON CATHETER 2 WAY 16', 'FOLLEY BALOON CATHETER 2 WAY 16', 'General', 899.94, 1100.00, 'Box', 532, 0, '2025-12-18 19:35:05'),
('P-1766086506147-zr3g5n12k', 'FOLLEY BALOON CATHETER 2 WAY 18', 'FOLLEY BALOON CATHETER 2 WAY 18', 'General', 995.44, 1100.00, 'Box', 508, 0, '2025-12-18 19:35:06'),
('P-1766086506460-g8d7cmqst', 'FREE STYLE PAD KUBWA', 'FREE STYLE PAD KUBWA', 'General', 1625.00, 1600.00, 'Box', 10, 0, '2025-12-18 19:35:06'),
('P-1766086506737-uyrt6muh4', 'FREE STYLE PAD NDOGO', 'FREE STYLE PAD NDOGO', 'General', 1562.50, 1600.00, 'Box', 10, 0, '2025-12-18 19:35:06'),
('P-1766086507020-nkw436uxs', 'FUNGISTAT CREAM TUBE', 'FUNGISTAT CREAM TUBE', 'General', 1250.15, 1550.00, 'Box', 264, 0, '2025-12-18 19:35:06'),
('P-1766086507322-dg1c171uy', 'FURAZOL SYRUP', 'FURAZOL SYRUP', 'General', 0.00, 5800.00, 'Box', 10, 0, '2025-12-18 19:35:07'),
('P-1766086507614-mmghambrs', 'FURAZOLE TABS', 'FURAZOLE TABS', 'General', 2700.00, 3950.00, 'Box', 10, 0, '2025-12-18 19:35:07'),
('P-1766086507893-3ysg2b67b', 'FUROSEMIDE TAB PKT', 'FUROSEMIDE TAB PKT', 'General', 2379.67, 2850.00, 'Box', 196, 0, '2025-12-18 19:35:07'),
('P-1766086508166-y35auz878', 'FUSIDIC ACID TUBE', 'FUSIDIC ACID TUBE', 'General', 3845.81, 5000.00, 'Box', 10, 0, '2025-12-18 19:35:08'),
('P-1766086508530-ng7dqjz4k', 'GAUZE KUBWA', 'GAUZE KUBWA', 'General', 17000.00, 29000.00, 'Box', 19, 0, '2025-12-18 19:35:08'),
('P-1766086508803-i9hl463gf', 'GENTALENE C CREAM TUBE', 'GENTALENE C CREAM TUBE', 'General', 2800.00, 3200.00, 'Box', 33, 0, '2025-12-18 19:35:08'),
('P-1766086509073-akak0ul3a', 'GENTAMYCIN INJ 80MG AMP', 'GENTAMYCIN INJ 80MG AMP', 'General', 130.00, 240.00, 'Box', 2279, 0, '2025-12-18 19:35:08'),
('P-1766086509351-c76pdzbs0', 'GENTRIDERM CREAM TUBE', 'GENTRIDERM CREAM TUBE', 'General', 2508.00, 2850.00, 'Box', 50, 0, '2025-12-18 19:35:09'),
('P-1766086509638-pekhmbqte', 'GENTRISONE CREAM TUBE', 'GENTRISONE CREAM TUBE', 'General', 2950.00, 3150.00, 'Box', 87, 0, '2025-12-18 19:35:09'),
('P-1766086509917-k9zci9kol', 'GLIBENCLAMIDE TAB PACKET', 'GLIBENCLAMIDE TAB PACKET', 'General', 2004.00, 2500.00, 'Box', 19, 0, '2025-12-18 19:35:09'),
('P-1766086510182-pvx912tvm', 'GLOVES EXAMINATION', 'GLOVES EXAMINATION', 'General', 6329.93, 7700.00, 'Box', 96, 0, '2025-12-18 19:35:10'),
('P-1766086510439-n6c2lzzds', 'GLUCOPLUS MACHINE NO STRIPS', 'GLUCOPLUS MACHINE NO STRIPS', 'General', 33000.00, 40000.00, 'Box', 1, 0, '2025-12-18 19:35:10'),
('P-1766086510709-tt7nxibss', 'GLUCOPLUS STRIPS 25\'S', 'GLUCOPLUS STRIPS 25\'S', 'General', 15856.91, 22500.00, 'Box', 4, 0, '2025-12-18 19:35:10'),
('P-1766086510994-hzjv9o74n', 'GOFEN 200MG(IBUPROFEN)', 'GOFEN 200MG(IBUPROFEN)', 'General', 12750.00, 16000.00, 'Box', 10, 0, '2025-12-18 19:35:10'),
('P-1766086511270-6xanqs1qg', 'GOFEN 400MG(IBUPROFEN)', 'GOFEN 400MG(IBUPROFEN)', 'General', 31495.34, 33000.00, 'Box', 1503, 0, '2025-12-18 19:35:11'),
('P-1766086511604-0o7r8qr42', 'GOODMORNING LOZENGE PACKET', 'GOODMORNING LOZENGE PACKET', 'General', 7200.00, 7600.00, 'Box', 10, 0, '2025-12-18 19:35:11'),
('P-1766086511873-hmwnq0aw0', 'GOODMORNING SYRUP BOTTLE', 'GOODMORNING SYRUP BOTTLE', 'General', 1655.45, 1900.00, 'Box', 361, 0, '2025-12-18 19:35:11'),
('P-1766086512131-jndmgq9z5', 'GRIPE WATER BABY 100ML BOTTLE', 'GRIPE WATER BABY 100ML BOTTLE', 'General', 853.15, 1100.00, 'Box', 7680, 0, '2025-12-18 19:35:11'),
('P-1766086512401-n9aaufv2a', 'GRIPEWATER WWODWARD\'S', 'GRIPEWATER WWODWARD\'S', 'General', 1950.00, 2150.00, 'Box', 330, 0, '2025-12-18 19:35:12'),
('P-1766086512660-xxq2rhzhh', 'GRISEOFLUVIN TAB 500MG PKT', 'GRISEOFLUVIN TAB 500MG PKT', 'General', 15372.42, 19800.00, 'Box', 130, 0, '2025-12-18 19:35:12'),
('P-1766086513132-x3ej9ffm9', 'GYNAZOLE CREAM TUBE', 'GYNAZOLE CREAM TUBE', 'General', 4800.00, 5600.00, 'Box', 10, 0, '2025-12-18 19:35:13'),
('P-1766086513404-rctre3o29', 'GYNAZOLE PESSARY 3s PACKET', 'GYNAZOLE PESSARY 3s PACKET', 'General', 5300.00, 5600.00, 'Box', 297, 0, '2025-12-18 19:35:13'),
('P-1766086513669-8btzeu4lu', 'HALOPERIDOL TAB', 'HALOPERIDOL TAB', 'General', 6825.00, 7400.00, 'Box', 10, 0, '2025-12-18 19:35:13'),
('P-1766086513924-exh8w5nkp', 'HEDAPAN TABS', 'HEDAPAN TABS', 'General', 0.00, 4500.00, 'Box', 10, 0, '2025-12-18 19:35:13'),
('P-1766086514187-t516ot7k0', 'HEDEX TABS PACKET', 'HEDEX TABS PACKET', 'General', 7534.95, 8900.00, 'Box', 49, 0, '2025-12-18 19:35:14'),
('P-1766086514472-8s93dtpxq', 'HEDON TABS PACKET', 'HEDON TABS PACKET', 'General', 3816.88, 4100.00, 'Box', 83, 0, '2025-12-18 19:35:14'),
('P-1766086514750-a7giysiaz', 'HEKOTOS COUGH LOZENGES', 'HEKOTOS COUGH LOZENGES', 'General', 7021.43, 8000.00, 'Box', 10, 0, '2025-12-18 19:35:14'),
('P-1766086515022-3zec06ozv', 'HELIGO KIT TABS 42s PACKET', 'HELIGO KIT TABS 42s PACKET', 'General', 20000.00, 28500.00, 'Box', 147, 0, '2025-12-18 19:35:14'),
('P-1766086515305-bj2dw6owb', 'HEMOVIT CAPS 30\'S', 'HEMOVIT CAPS 30\'S', 'General', 2333.33, 4500.00, 'Box', 2, 0, '2025-12-18 19:35:15'),
('P-1766086515564-p3xusc7s8', 'HEMOVIT SYRUP 200ML BOTTLE', 'HEMOVIT SYRUP 200ML BOTTLE', 'General', 3650.00, 4500.00, 'Box', 10, 0, '2025-12-18 19:35:15'),
('P-1766086515842-dawtms9l3', 'HIV KIT', 'HIV KIT', 'General', 12644.23, 14000.00, 'Box', 10, 0, '2025-12-18 19:35:15'),
('P-1766086516147-xk16ttaw0', 'HOMADEX TABS ACKET', 'HOMADEX TABS ACKET', 'General', 6500.00, 8800.00, 'Box', 277, 0, '2025-12-18 19:35:16'),
('P-1766086516432-r9k6wwl9s', 'HQ PAD 290MM', 'HQ PAD 290MM', 'General', 3291.67, 3500.00, 'Box', 10, 0, '2025-12-18 19:35:16'),
('P-1766086516741-kret7r895', 'HQ PAD 338MM', 'HQ PAD 338MM', 'General', 3250.00, 3500.00, 'Box', 10, 0, '2025-12-18 19:35:16'),
('P-1766086516999-bvkg8z25v', 'HYDRALAZINE TAB', 'HYDRALAZINE TAB', 'General', 13620.45, 15800.00, 'Box', 10, 0, '2025-12-18 19:35:16'),
('P-1766086517267-lmwmnavt5', 'HYDROXUREA 500MG', 'HYDROXUREA 500MG', 'General', 37000.00, 40500.00, 'Box', 20, 0, '2025-12-18 19:35:17'),
('P-1766086517536-4vw8tbx28', 'HYOSCINE  TAB', 'HYOSCINE  TAB', 'General', 6247.30, 12000.00, 'Box', 41, 0, '2025-12-18 19:35:17'),
('P-1766086517815-enpmiks4z', 'HYDROGEN PEROXIDE EAR DROP BTL', 'HYDROGEN PEROXIDE EAR DROP BTL', 'General', 750.00, 1250.00, 'Box', 156, 0, '2025-12-18 19:35:17'),
('P-1766086518073-o6aw79iv4', 'HYDROXUREA 500MG', 'HYDROXUREA 500MG', 'General', 37000.00, 40500.00, 'Box', 20, 0, '2025-12-18 19:35:17'),
('P-1766086518335-raqjrctte', 'HYOSCINE  TAB', 'HYOSCINE  TAB', 'General', 6247.30, 12000.00, 'Box', 41, 0, '2025-12-18 19:35:18'),
('P-1766086518622-54nv24088', 'I.V PARACETAMOL', 'I.V PARACETAMOL', 'General', 1755.90, 2100.00, 'Box', 351, 0, '2025-12-18 19:35:18'),
('P-1766086518936-4kjul7gh6', 'IBUPROFEN SYRUP BOTTLE', 'IBUPROFEN SYRUP BOTTLE', 'General', 1447.52, 1650.00, 'Box', 10, 0, '2025-12-18 19:35:18'),
('P-1766086519203-l3zace3jk', 'IBUPROFEN TABS PKT', 'IBUPROFEN TABS PKT', 'General', 1800.00, 2450.00, 'Box', 120, 0, '2025-12-18 19:35:19'),
('P-1766086519492-pnopl7bnt', 'ILET B2', 'ILET B2', 'General', 5627.71, 9950.00, 'Box', 10, 0, '2025-12-18 19:35:19'),
('P-1766086519777-phh7g5osv', 'IMIQUAD CREAM', 'IMIQUAD CREAM', 'General', 13800.00, 14800.00, 'Box', 10, 0, '2025-12-18 19:35:19'),
('P-1766086520037-99irim6it', 'INDOMETHACIN CAPS  PACKET', 'INDOMETHACIN CAPS  PACKET', 'General', 3098.04, 4500.00, 'Box', 74, 0, '2025-12-18 19:35:19'),
('P-1766086520340-i4p5crm60', 'INFLAZONE GEL TUBE', 'INFLAZONE GEL TUBE', 'General', 2039.55, 2350.00, 'Box', 1, 0, '2025-12-18 19:35:20'),
('P-1766086520609-qj8sahbod', 'INSULIN LENTE', 'INSULIN LENTE', 'General', 9000.00, 11800.00, 'Box', 10, 0, '2025-12-18 19:35:20'),
('P-1766086520877-savsp59ir', 'INSULIN MIXTARD', 'INSULIN MIXTARD', 'General', 8500.00, 11500.00, 'Box', 10, 0, '2025-12-18 19:35:20'),
('P-1766086521143-y5dkceo3l', 'INSULIN SOLUBLE', 'INSULIN SOLUBLE', 'General', 7750.30, 11800.00, 'Box', 168, 0, '2025-12-18 19:35:20'),
('P-1766086521391-gkf3f689s', 'IODINE TOPICAL BOTTLE', 'IODINE TOPICAL BOTTLE', 'General', 905.37, 1250.00, 'Box', 434, 0, '2025-12-18 19:35:21'),
('P-1766086521660-jdemby13w', 'ISOSORBIDE DINITRATE TAB', 'ISOSORBIDE DINITRATE TAB', 'General', 6850.00, 7500.00, 'Box', 10, 0, '2025-12-18 19:35:21'),
('P-1766086521926-9xgsior02', 'ISOSORBIDE MONONITRATE TAB', 'ISOSORBIDE MONONITRATE TAB', 'General', 22000.00, 24500.00, 'Box', 10, 0, '2025-12-18 19:35:21'),
('P-1766086522217-gpr6bi7e6', 'ITRACONAZOLE 4\'S CAPS', 'ITRACONAZOLE 4\'S CAPS', 'General', 2485.71, 2750.00, 'Box', 10, 0, '2025-12-18 19:35:22'),
('P-1766086522471-46amlzsrs', 'IV GIVING SET', 'IV GIVING SET', 'General', 307.36, 500.00, 'Box', 5535, 0, '2025-12-18 19:35:22'),
('P-1766086522750-bbprskjfg', 'IVYTUS SYRUP BOTTLE', 'IVYTUS SYRUP BOTTLE', 'General', 0.00, 3300.00, 'Box', 10, 0, '2025-12-18 19:35:22'),
('P-1766086523002-sdck65je0', 'JUNIOR CARE SYRUP BOTTLE', 'JUNIOR CARE SYRUP BOTTLE', 'General', 1899.16, 2200.00, 'Box', 172, 0, '2025-12-18 19:35:22'),
('P-1766086523350-1c4loge4w', 'KAMAGRA CT 100MG', 'KAMAGRA CT 100MG', 'General', 1399.74, 2000.00, 'Box', 21, 0, '2025-12-18 19:35:23'),
('P-1766086523625-q982lj76t', 'KETAMINE INJECTION', 'KETAMINE INJECTION', 'General', 6904.33, 8900.00, 'Box', 17, 0, '2025-12-18 19:35:23'),
('P-1766086523890-kf8j9xo0e', 'KETOGESIC CAPS PACKET', 'KETOGESIC CAPS PACKET', 'General', 0.00, 6500.00, 'Box', 10, 0, '2025-12-18 19:35:23'),
('P-1766086524172-dneap21dk', 'KETOKONAZOLE CREAM TUBE 15G', 'KETOKONAZOLE CREAM TUBE 15G', 'General', 932.93, 1850.00, 'Box', 41, 0, '2025-12-18 19:35:24'),
('P-1766086524443-ov535ejr0', 'KINHEAL CREAM', 'KINHEAL CREAM', 'General', 2117.42, 2450.00, 'Box', 345, 0, '2025-12-18 19:35:24'),
('P-1766086524730-2mfc6srrb', 'KNEE WRAP WITH LOOP ELASTIC TEC', 'KNEE WRAP WITH LOOP ELASTIC TEC', 'General', 15500.00, 22500.00, 'Box', 10, 0, '2025-12-18 19:35:24'),
('P-1766086525034-9cvvayrs6', 'KOFLAME TABS  PACKET 10\'S', 'KOFLAME TABS  PACKET 10\'S', 'General', 1100.00, 1250.00, 'Box', 495, 0, '2025-12-18 19:35:24'),
('P-1766086525369-qy52p0arc', 'KOFLYN SYRUP ADULT BOTTLE', 'KOFLYN SYRUP ADULT BOTTLE', 'General', 1300.00, 1750.00, 'Box', 585, 0, '2025-12-18 19:35:25'),
('P-1766086525669-bzfnyrt6j', 'KOFLYN SYRUP CHILD BOTTLE', 'KOFLYN SYRUP CHILD BOTTLE', 'General', 1207.12, 1750.00, 'Box', 2, 0, '2025-12-18 19:35:25'),
('P-1766086525926-byyfps9ap', 'KOFOL SYRUP', 'KOFOL SYRUP', 'General', 949.04, 1850.00, 'Box', 19, 0, '2025-12-18 19:35:25'),
('P-1766086526187-f0lqeewei', 'KY GEL', 'KY GEL', 'General', 4300.00, 7500.00, 'Box', 67, 0, '2025-12-18 19:35:26'),
('P-1766086526463-u9eohq7pe', 'LACTOGEN 1 FORMULAR 400G', 'LACTOGEN 1 FORMULAR 400G', 'General', 18000.00, 25000.00, 'Box', 10, 0, '2025-12-18 19:35:26'),
('P-1766086526739-791wno2ll', 'LACTULOSE 100ML BOTT', 'LACTULOSE 100ML BOTT', 'General', 3500.00, 3800.00, 'Box', 69, 0, '2025-12-18 19:35:26'),
('P-1766086527105-w02jmbno9', 'LAEFIN TAB PACKET', 'LAEFIN TAB PACKET', 'General', 656.64, 850.00, 'Box', 1735, 0, '2025-12-18 19:35:26'),
('P-1766086527420-nxxt1kokg', 'LANSOPRAZOLE CAP 30\'s', 'LANSOPRAZOLE CAP 30\'s', 'General', 5963.48, 4950.00, 'Box', 296, 0, '2025-12-18 19:35:27'),
('P-1766086527713-42xtnokx9', 'LEVAMISOLE SYRUP BOTTLE', 'LEVAMISOLE SYRUP BOTTLE', 'General', 900.39, 1150.00, 'Box', 1898, 0, '2025-12-18 19:35:27'),
('P-1766086528009-ac9thoerw', 'LEVAMISOLE TAB 3s PACK', 'LEVAMISOLE TAB 3s PACK', 'General', 3487.18, 4450.00, 'Box', 40, 0, '2025-12-18 19:35:27'),
('P-1766086528522-pyts3l5xa', 'LEVOFLOXACIN TAB 10\'S', 'LEVOFLOXACIN TAB 10\'S', 'General', 4240.57, 6000.00, 'Box', 224, 0, '2025-12-18 19:35:28'),
('P-1766086528902-m5kfo67hz', 'LIGNOCAINE INJ.', 'LIGNOCAINE INJ.', 'General', 548.34, 1500.00, 'Box', 331, 0, '2025-12-18 19:35:28'),
('P-1766086529253-6i0xf0994', 'LINCODERM CREAM TUBE', 'LINCODERM CREAM TUBE', 'General', 1676.75, 1900.00, 'Box', 10, 0, '2025-12-18 19:35:29'),
('P-1766086529511-ul42no25n', 'LOPERAMIDE TAB', 'LOPERAMIDE TAB', 'General', 6500.00, 7400.00, 'Box', 10, 0, '2025-12-18 19:35:29'),
('P-1766086529875-bc9ab525g', 'LORATADINE SYRUP', 'LORATADINE SYRUP', 'General', 5500.00, 6200.00, 'Box', 10, 0, '2025-12-18 19:35:30'),
('P-1766086530820-kqzc26c57', 'LORATIDINE TAB 100\'S', 'LORATIDINE TAB 100\'S', 'General', 6401.69, 7800.00, 'Box', 51, 0, '2025-12-18 19:35:30'),
('P-1766086531099-5lrubvasv', 'LOSARTAN-HYDROCHLOROTHIAZIDE TB', 'LOSARTAN-HYDROCHLOROTHIAZIDE TB', 'General', 2259.09, 3500.00, 'Box', 354, 0, '2025-12-18 19:35:30'),
('P-1766086531382-crxkft0r8', 'LOSARTAN TAB 50MG', 'LOSARTAN TAB 50MG', 'General', 2300.00, 2950.00, 'Box', 196, 0, '2025-12-18 19:35:31'),
('P-1766086531634-l8qfdvev5', 'LUCIN CREAM TUBE', 'LUCIN CREAM TUBE', 'General', 1000.00, 1400.00, 'Box', 501, 0, '2025-12-18 19:35:31'),
('P-1766086532243-r4c9kwkd7', 'LUCIN OINTMENT TUBE', 'LUCIN OINTMENT TUBE', 'General', 1000.00, 1200.00, 'Box', 240, 0, '2025-12-18 19:35:32'),
('P-1766086532541-tfqlzjit1', 'LUMERAX/LONART-DS 6TAB', 'LUMERAX/LONART-DS 6TAB', 'General', 2650.00, 3050.00, 'Box', 58, 0, '2025-12-18 19:35:32'),
('P-1766086532985-9h5v5r40d', 'M2 TONE TAB 60\'S', 'M2 TONE TAB 60\'S', 'General', 10966.38, 18000.00, 'Box', 36, 0, '2025-12-18 19:35:32'),
('P-1766086533270-8cu6w74rm', 'MAGNESIUM TAB BLISTER 100\'S MAG', 'MAGNESIUM TAB BLISTER 100\'S MAG', 'General', 1450.00, 1650.00, 'Box', 927, 0, '2025-12-18 19:35:33'),
('P-1766086533623-x35me4grc', 'MALAFIN 1PKT', 'MALAFIN 1PKT', 'General', 600.06, 790.00, 'Box', 3001, 0, '2025-12-18 19:35:33'),
('P-1766086533925-e9s1nl9mp', 'MARAMOL TABS PACKET', 'MARAMOL TABS PACKET', 'General', 0.00, 8000.00, 'Box', 10, 0, '2025-12-18 19:35:33'),
('P-1766086534211-fkktghouz', 'MEBENDAZOLE 1TAB', 'MEBENDAZOLE 1TAB', 'General', 2200.00, 2700.00, 'Box', 65, 0, '2025-12-18 19:35:34'),
('P-1766086534483-vkx42ny4y', 'MEBENDAZOLE SYRUP BOTTLE', 'MEBENDAZOLE SYRUP BOTTLE', 'General', 750.67, 1050.00, 'Box', 3600, 0, '2025-12-18 19:35:34'),
('P-1766086534769-v8oqho89v', 'MEBO OINTMENT TUBE', 'MEBO OINTMENT TUBE', 'General', 4000.00, 16000.00, 'Box', 10, 0, '2025-12-18 19:35:34'),
('P-1766086535046-o79n7jx5v', 'MEDI-ORAL BOTTLE', 'MEDI-ORAL BOTTLE', 'General', 2600.19, 2800.00, 'Box', 130, 0, '2025-12-18 19:35:34'),
('P-1766086535313-c13muloe9', 'MEDIPLAST', 'MEDIPLAST', 'General', 2498.93, 2800.00, 'Box', 4167, 0, '2025-12-18 19:35:35'),
('P-1766086535585-ni3f86guk', 'MEDIVEN CREAM TUBE', 'MEDIVEN CREAM TUBE', 'General', 1015.40, 1350.00, 'Box', 10, 0, '2025-12-18 19:35:35'),
('P-1766086535846-x74o5m26d', 'MEDIVEN OINTMENT TUBE', 'MEDIVEN OINTMENT TUBE', 'General', 1001.87, 1350.00, 'Box', 34, 0, '2025-12-18 19:35:35'),
('P-1766086536116-emcv1vlq1', 'MEFENAMIC ACID TAB PKT', 'MEFENAMIC ACID TAB PKT', 'General', 5565.22, 6400.00, 'Box', 11, 0, '2025-12-18 19:35:35'),
('P-1766086536420-ftyk0j5qz', 'MELOXICAM TAB 15MG', 'MELOXICAM TAB 15MG', 'General', 8047.10, 12500.00, 'Box', 14, 0, '2025-12-18 19:35:36'),
('P-1766086536708-w5jjtxrxt', 'MENTHO PLUS KUBWA', 'MENTHO PLUS KUBWA', 'General', 0.00, 1700.00, 'Box', 10, 0, '2025-12-18 19:35:36'),
('P-1766086537020-ehcmzpue2', 'MENTHO PLUS NDOGO', 'MENTHO PLUS NDOGO', 'General', 0.00, 1400.00, 'Box', 10, 0, '2025-12-18 19:35:36'),
('P-1766086537294-nz9rmgj04', 'MENTHODEX LOZENGES 6s PACKET', 'MENTHODEX LOZENGES 6s PACKET', 'General', 3140.00, 3650.00, 'Box', 10, 0, '2025-12-18 19:35:37'),
('P-1766086537551-9hbmtugk2', 'MENTHODEX SYRUP 100MLS BOTTLE', 'MENTHODEX SYRUP 100MLS BOTTLE', 'General', 6000.00, 6800.00, 'Box', 241, 0, '2025-12-18 19:35:37'),
('P-1766086537805-tuht7fhx2', 'METFORMIN TAB PACKET', 'METFORMIN TAB PACKET', 'General', 2500.00, 3300.00, 'Box', 19, 0, '2025-12-18 19:35:37'),
('P-1766086538098-sjkdtm8tf', 'METHYLCELLULOSE EYE DROP', 'METHYLCELLULOSE EYE DROP', 'General', 3600.00, 4900.00, 'Box', 10, 0, '2025-12-18 19:35:37'),
('P-1766086538358-jn5zo1nae', 'METHYLDOPA TAB PACKET', 'METHYLDOPA TAB PACKET', 'General', 9500.00, 12500.00, 'Box', 10, 0, '2025-12-18 19:35:38'),
('P-1766086538615-md45s2tk0', 'METOCLOPOPAMIDE INJ', 'METOCLOPOPAMIDE INJ', 'General', 395.00, 650.00, 'Box', 2900, 0, '2025-12-18 19:35:38'),
('P-1766086538881-eh7ydgcee', 'METOCLOPOPAMIDE TAB', 'METOCLOPOPAMIDE TAB', 'General', 8752.85, 11000.00, 'Box', 3, 0, '2025-12-18 19:35:38'),
('P-1766086539145-lkpqlmckd', 'METOPROLOL TABS', 'METOPROLOL TABS', 'General', 8500.00, 9300.00, 'Box', 80, 0, '2025-12-18 19:35:39'),
('P-1766086539416-3tqi0gaaa', 'METRO ORAL GEL (DENTA) TUBE', 'METRO ORAL GEL (DENTA) TUBE', 'General', 3169.05, 3350.00, 'Box', 132, 0, '2025-12-18 19:35:39'),
('P-1766086539734-hkowe7vg2', 'METRO SKIN GEL TUBE', 'METRO SKIN GEL TUBE', 'General', 3500.00, 3850.00, 'Box', 72, 0, '2025-12-18 19:35:39'),
('P-1766086540052-8tobiukyt', 'METROGYL TAB COATED', 'METROGYL TAB COATED', 'General', 1500.00, 1850.00, 'Box', 1428, 0, '2025-12-18 19:35:39'),
('P-1766086540323-x7kdkmufw', 'METRONIDAZOLE SYRUP 100ML BOTTL', 'METRONIDAZOLE SYRUP 100ML BOTTL', 'General', 946.51, 1100.00, 'Box', 1464, 0, '2025-12-18 19:35:40'),
('P-1766086540605-bsfi0q9lg', 'METRONIDAZOLE TAB NOT COATED', 'METRONIDAZOLE TAB NOT COATED', 'General', 1650.00, 1850.00, 'Box', 10, 0, '2025-12-18 19:35:40'),
('P-1766086540872-zr7hklbt5', 'MICONAZOLE ORAL GEL TUBE', 'MICONAZOLE ORAL GEL TUBE', 'General', 2000.00, 2400.00, 'Box', 251, 0, '2025-12-18 19:35:40'),
('P-1766086541150-dr9xspu1i', 'MIFUPEN TAB  PACKET', 'MIFUPEN TAB  PACKET', 'General', 4594.82, 5950.00, 'Box', 25, 0, '2025-12-18 19:35:41'),
('P-1766086541452-ofvsl0ew9', 'MONTELUKAST TAB 10MG', 'MONTELUKAST TAB 10MG', 'General', 7500.00, 12000.00, 'Box', 33, 0, '2025-12-18 19:35:41'),
('P-1766086541722-c1g9tpj5z', 'MOSQUITOR REPELANT FAMILY 100ML', 'MOSQUITOR REPELANT FAMILY 100ML', 'General', 1159.12, 1550.00, 'Box', 10, 0, '2025-12-18 19:35:41'),
('P-1766086542053-qni6l69we', 'MRDT KIT', 'MRDT KIT', 'General', 13000.00, 16000.00, 'Box', 10, 0, '2025-12-18 19:35:41'),
('P-1766086542362-edtjfef9h', 'MUCKINTOSH PER 1METRE', 'MUCKINTOSH PER 1METRE', 'General', 3000.00, 4000.00, 'Box', 206, 0, '2025-12-18 19:35:42'),
('P-1766086542965-pxny6u24q', 'MUCOGEL SYRUP BOTTLE', 'MUCOGEL SYRUP BOTTLE', 'General', 3080.00, 3900.00, 'Box', 10, 0, '2025-12-18 19:35:42'),
('P-1766086543222-2cx0vhdzd', 'MUCOLYN SYRUP ADULT BOTTLE', 'MUCOLYN SYRUP ADULT BOTTLE', 'General', 1631.92, 1950.00, 'Box', 480, 0, '2025-12-18 19:35:43'),
('P-1766086543623-n4tsf7931', 'MUCOLYN SYRUP CHILD BOTTLE', 'MUCOLYN SYRUP CHILD BOTTLE', 'General', 1600.00, 1950.00, 'Box', 459, 0, '2025-12-18 19:35:43'),
('P-1766086543883-ppq8ek4hg', 'MULTIVITAMIN SYRUP 100ML BOTTLE', 'MULTIVITAMIN SYRUP 100ML BOTTLE', 'General', 1200.00, 1450.00, 'Box', 18, 0, '2025-12-18 19:35:43'),
('P-1766086544213-sw7z7taqe', 'MULTIVITAMIN TAB PKT', 'MULTIVITAMIN TAB PKT', 'General', 6072.26, 9500.00, 'Box', 134, 0, '2025-12-18 19:35:44'),
('P-1766086544526-qxolbibvo', 'MUPIROCIN OINTMENT', 'MUPIROCIN OINTMENT', 'General', 2637.19, 3950.00, 'Box', 25, 0, '2025-12-18 19:35:44'),
('P-1766086544782-8w9u1toqj', 'MUSCLE PLUS TAB 20\'S PKT', 'MUSCLE PLUS TAB 20\'S PKT', 'General', 2623.77, 3000.00, 'Box', 191, 0, '2025-12-18 19:35:44'),
('P-1766086545051-zd48j3i3j', 'N.S NASAL SPRAY', 'N.S NASAL SPRAY', 'General', 1401.14, 1750.00, 'Box', 114, 0, '2025-12-18 19:35:44'),
('P-1766086545331-x2bwruw74', 'NASAL GASTRIC FEEDING TUBE 16', 'NASAL GASTRIC FEEDING TUBE 16', 'General', 850.00, 1200.00, 'Box', 180, 0, '2025-12-18 19:35:45'),
('P-1766086545601-ytr2ifn0n', 'NAT B TAB', 'NAT B TAB', 'General', 11950.00, 12500.00, 'Box', 6, 0, '2025-12-18 19:35:45'),
('P-1766086545914-7t9pf4wsw', 'NATURAL TEARS DROP', 'NATURAL TEARS DROP', 'General', 8500.00, 8900.00, 'Box', 10, 0, '2025-12-18 19:35:45'),
('P-1766086546175-65b17od9a', 'NAUMA GEL', 'NAUMA GEL', 'General', 1413.13, 1800.00, 'Box', 10, 0, '2025-12-18 19:35:46'),
('P-1766086546489-r5q2oo13f', 'NEURO FORTE TABS', 'NEURO FORTE TABS', 'General', 6224.11, 6950.00, 'Box', 104, 0, '2025-12-18 19:35:46'),
('P-1766086546763-ejsx05r2d', 'NEURO SUPPORT TAB', 'NEURO SUPPORT TAB', 'General', 378.98, 450.00, 'Box', 1730, 0, '2025-12-18 19:35:46'),
('P-1766086547108-xxuaftawr', 'NEUROBION FORTE 30\'S TAB', 'NEUROBION FORTE 30\'S TAB', 'General', 2166.00, 3900.00, 'Box', 43, 0, '2025-12-18 19:35:46'),
('P-1766086547365-f1f7no4ux', 'NEUROTON TAB', 'NEUROTON TAB', 'General', 10500.00, 13500.00, 'Box', 65, 0, '2025-12-18 19:35:47'),
('P-1766086547656-uwydy9sx2', 'NIFEDIPINE TAB', 'NIFEDIPINE TAB', 'General', 2601.87, 3900.00, 'Box', 28, 0, '2025-12-18 19:35:47'),
('P-1766086547915-38506mbk1', 'NITAZOXANIDE TABS 500MG', 'NITAZOXANIDE TABS 500MG', 'General', 4624.46, 6800.00, 'Box', 80, 0, '2025-12-18 19:35:47'),
('P-1766086548179-mcwoq4k2k', 'NITROFURANTOIN TAB', 'NITROFURANTOIN TAB', 'General', 5626.12, 6300.00, 'Box', 10, 0, '2025-12-18 19:35:48'),
('P-1766086548446-cigpy1i02', 'NJOI TAB PACKET', 'NJOI TAB PACKET', 'General', 300.00, 600.00, 'Box', 1045, 0, '2025-12-18 19:35:48'),
('P-1766086548748-7r5rbtro6', 'NOR-T TAB 10\'S', 'NOR-T TAB 10\'S', 'General', 1900.00, 1950.00, 'Box', 949, 0, '2025-12-18 19:35:48'),
('P-1766086548997-z5ag33bpm', 'NORETHISTERONE TAB 30\'S', 'NORETHISTERONE TAB 30\'S', 'General', 6300.00, 8400.00, 'Box', 10, 0, '2025-12-18 19:35:48'),
('P-1766086549256-pnk6clh6t', 'NORFLOXACIN TAB', 'NORFLOXACIN TAB', 'General', 17000.00, 19800.00, 'Box', 510, 0, '2025-12-18 19:35:49'),
('P-1766086549509-mke72u7ky', 'NORMAL SALINE  (N.S) BOTTLE', 'NORMAL SALINE  (N.S) BOTTLE', 'General', 942.13, 1200.00, 'Box', 10, 0, '2025-12-18 19:35:49'),
('P-1766086549767-a2n6sjnsj', 'NORZOLE TAB BOX 10\'S', 'NORZOLE TAB BOX 10\'S', 'General', 1400.00, 2350.00, 'Box', 32, 0, '2025-12-18 19:35:49'),
('P-1766086550031-u3050d05o', 'NYLON SIZE 2', 'NYLON SIZE 2', 'General', 1838.00, 2400.00, 'Box', 12, 0, '2025-12-18 19:35:49'),
('P-1766086550300-f3xwenhh3', 'NYSTATIN PESSARIES', 'NYSTATIN PESSARIES', 'General', 1400.00, 1650.00, 'Box', 5, 0, '2025-12-18 19:35:50'),
('P-1766086550559-3ae6z42ux', 'NYSTATIN SUSPENSION ORAL BOTTLE', 'NYSTATIN SUSPENSION ORAL BOTTLE', 'General', 1300.00, 1600.00, 'Box', 204, 0, '2025-12-18 19:35:50'),
('P-1766086550819-ng6n2kq1c', 'NYSTATIN TAB', 'NYSTATIN TAB', 'General', 17000.00, 23500.00, 'Box', 4, 0, '2025-12-18 19:35:50'),
('P-1766086551092-9jmdox589', 'OMEPRAZOLE CAP', 'OMEPRAZOLE CAP', 'General', 2829.03, 3200.00, 'Box', 133, 0, '2025-12-18 19:35:50'),
('P-1766086551363-34zlexojl', 'OMEPRAZOLE INJ', 'OMEPRAZOLE INJ', 'General', 3000.00, 3450.00, 'Box', 10, 0, '2025-12-18 19:35:51'),
('P-1766086551640-k14krragg', 'OPELELOTION BOTTLE', 'OPELELOTION BOTTLE', 'General', 2669.15, 3100.00, 'Box', 76, 0, '2025-12-18 19:35:51'),
('P-1766086551968-m5g6wa153', 'ORACURE GEL', 'ORACURE GEL', 'General', 4410.00, 5500.00, 'Box', 7, 0, '2025-12-18 19:35:51'),
('P-1766086552244-0wy6dg75v', 'ORNIDAZOLE TABS 500MG', 'ORNIDAZOLE TABS 500MG', 'General', 36134.92, 47400.00, 'Box', 10, 0, '2025-12-18 19:35:52'),
('P-1766086552516-3x8w6vd5c', 'ORODAR TAB 3s PACKET', 'ORODAR TAB 3s PACKET', 'General', 1700.00, 2000.00, 'Box', 10, 0, '2025-12-18 19:35:52'),
('P-1766086552813-i5wcduqbi', 'ORS SACHET', 'ORS SACHET', 'General', 180.00, 220.00, 'Box', 11082, 0, '2025-12-18 19:35:52'),
('P-1766086553099-8m64j10mh', 'OSTEOMIN TABS 30\'s', 'OSTEOMIN TABS 30\'s', 'General', 18907.69, 35000.00, 'Box', 10, 0, '2025-12-18 19:35:52'),
('P-1766086553362-lujiryzgb', 'OXYTOCIN INJ', 'OXYTOCIN INJ', 'General', 950.00, 1300.00, 'Box', 234, 0, '2025-12-18 19:35:53'),
('P-1766086553614-s5ur0vbs5', 'P.O.P 15CM', 'P.O.P 15CM', 'General', 1108.54, 1600.00, 'Box', 122, 0, '2025-12-18 19:35:53'),
('P-1766086553868-jl5q56d5k', 'P2 BRAND', 'P2 BRAND', 'General', 1300.00, 1400.00, 'Box', 300, 0, '2025-12-18 19:35:53'),
('P-1766086554119-w0ydguhgm', 'P2 TAB PACKET 1/P', 'P2 TAB PACKET 1/P', 'General', 759.25, 1100.00, 'Box', 2935, 0, '2025-12-18 19:35:53'),
('P-1766086554417-530o13mzr', 'P2 TABS 2/P', 'P2 TABS 2/P', 'General', 1002.88, 1400.00, 'Box', 1338, 0, '2025-12-18 19:35:54'),
('P-1766086554671-xehi4j2h7', 'PACIFY ORGANIC PADS', 'PACIFY ORGANIC PADS', 'General', 2500.00, 3000.00, 'Box', 48, 0, '2025-12-18 19:35:54'),
('P-1766086555023-i15l0ef1y', 'PAMPERS 0-6KG [14]', 'PAMPERS 0-6KG [14]', 'General', 3373.82, 3800.00, 'Box', 10, 0, '2025-12-18 19:35:54'),
('P-1766086555293-gzglave37', 'PAMPERS 0-6KG[48]', 'PAMPERS 0-6KG[48]', 'General', 0.00, 15000.00, 'Box', 10, 0, '2025-12-18 19:35:55'),
('P-1766086555604-nbzmmbyue', 'PAMPERS 6-9 [12]', 'PAMPERS 6-9 [12]', 'General', 2840.91, 3800.00, 'Box', 10, 0, '2025-12-18 19:35:55'),
('P-1766086555890-dh5bkiq2q', 'PAMPERS 6-9KG[42]', 'PAMPERS 6-9KG[42]', 'General', 0.00, 15000.00, 'Box', 10, 0, '2025-12-18 19:35:55'),
('P-1766086556161-jjzdwlmtg', 'PAMPERS 9-15[40]', 'PAMPERS 9-15[40]', 'General', 375.00, 15000.00, 'Box', 10, 0, '2025-12-18 19:35:56'),
('P-1766086556482-c2km8qkau', 'PAMPERS 9-15KG[10]', 'PAMPERS 9-15KG[10]', 'General', 3500.00, 3800.00, 'Box', 10, 0, '2025-12-18 19:35:56'),
('P-1766086556759-sui5pd1t0', 'PANADOL ADVANCE TAB', 'PANADOL ADVANCE TAB', 'General', 5950.00, 8900.00, 'Box', 133, 0, '2025-12-18 19:35:56'),
('P-1766086557066-l82jz8g18', 'PANADOL EXTRA TAB', 'PANADOL EXTRA TAB', 'General', 9600.00, 11000.00, 'Box', 10, 0, '2025-12-18 19:35:56'),
('P-1766086557334-q85yxryny', 'PANTOPRAZOLE INJ', 'PANTOPRAZOLE INJ', 'General', 2400.00, 4800.00, 'Box', 167, 0, '2025-12-18 19:35:57'),
('P-1766086557628-gr77aorki', 'PANTOPRAZOLE TAB 30\'S', 'PANTOPRAZOLE TAB 30\'S', 'General', 3319.21, 4400.00, 'Box', 202, 0, '2025-12-18 19:35:57'),
('P-1766086557915-ftvoad9ay', 'PARACETAMOL SUPPOSITORIES 10\'s', 'PARACETAMOL SUPPOSITORIES 10\'s', 'General', 5000.00, 6900.00, 'Box', 9, 0, '2025-12-18 19:35:57'),
('P-1766086558186-7yz98e5cz', 'PARACETAMOL SYRUP BOTTLE', 'PARACETAMOL SYRUP BOTTLE', 'General', 840.58, 1000.00, 'Box', 9153, 0, '2025-12-18 19:35:58'),
('P-1766086558500-mw0ewdu49', 'PARACETAMOL TABS PACKET', 'PARACETAMOL TABS PACKET', 'General', 1082.84, 1450.00, 'Box', 2846, 0, '2025-12-18 19:35:58'),
('P-1766086558853-3fr2kzcdb', 'PARAFIN GAUZE', 'PARAFIN GAUZE', 'General', 600.00, 1000.00, 'Box', 460, 0, '2025-12-18 19:35:58'),
('P-1766086559169-q13oo6cj5', 'PEDZINC SYRUP BOTTLE', 'PEDZINC SYRUP BOTTLE', 'General', 1359.17, 2100.00, 'Box', 10, 0, '2025-12-18 19:35:59'),
('P-1766086559485-pnjtny8cu', 'PEN V SYRUP 100ML BOTTLE', 'PEN V SYRUP 100ML BOTTLE', 'General', 2300.00, 2550.00, 'Box', 10, 0, '2025-12-18 19:35:59'),
('P-1766086559757-74oz9dboe', 'PEN V TAB PACKET', 'PEN V TAB PACKET', 'General', 4945.30, 6950.00, 'Box', 76, 0, '2025-12-18 19:35:59'),
('P-1766086560072-nmza7tfj7', 'PERSOL 2.5 GEL TUBE', 'PERSOL 2.5 GEL TUBE', 'General', 3000.84, 3350.00, 'Box', 39, 0, '2025-12-18 19:36:00'),
('P-1766086560367-ntcf6rler', 'PERSOL 5 GEL TUBE', 'PERSOL 5 GEL TUBE', 'General', 3300.00, 3500.00, 'Box', 66, 0, '2025-12-18 19:36:00'),
('P-1766086560696-yxxsi3uk5', 'PERSOL FORTE TUBE', 'PERSOL FORTE TUBE', 'General', 3619.53, 4150.00, 'Box', 379, 0, '2025-12-18 19:36:00'),
('P-1766086561040-lo9n4g7u3', 'PHAMACTIN SYRUP 100ML BOTTLE', 'PHAMACTIN SYRUP 100ML BOTTLE', 'General', 2299.44, 2400.00, 'Box', 54, 0, '2025-12-18 19:36:00'),
('P-1766086561345-xzj3ef1k6', 'PHENOBABITONE INJECTION', 'PHENOBABITONE INJECTION', 'General', 3460.36, 7000.00, 'Box', 10, 0, '2025-12-18 19:36:01'),
('P-1766086561698-dv92ejzlb', 'PHENOBARBITONE TAB 30MG PKT', 'PHENOBARBITONE TAB 30MG PKT', 'General', 3000.00, 4200.00, 'Box', 17, 0, '2025-12-18 19:36:01'),
('P-1766086562049-nismjc1zn', 'PIRITON SYRUP BOTTLE', 'PIRITON SYRUP BOTTLE', 'General', 1000.09, 1250.00, 'Box', 291, 0, '2025-12-18 19:36:02'),
('P-1766086562451-42crqoays', 'PIRITON TABS  PACKET', 'PIRITON TABS  PACKET', 'General', 1200.00, 1550.00, 'Box', 10, 0, '2025-12-18 19:36:02'),
('P-1766086563074-u5makg80l', 'PIROXICAM CAP PACKET', 'PIROXICAM CAP PACKET', 'General', 2700.00, 3400.00, 'Box', 966, 0, '2025-12-18 19:36:02'),
('P-1766086563385-ik5hs0yy0', 'PIROXICAM GEL B.P', 'PIROXICAM GEL B.P', 'General', 2500.00, 4500.00, 'Box', 10, 0, '2025-12-18 19:36:03'),
('P-1766086563744-wp8iosfs0', 'PLASTER 2.5 CM', 'PLASTER 2.5 CM', 'General', 860.00, 1250.00, 'Box', 11, 0, '2025-12-18 19:36:03'),
('P-1766086564014-100c9vkte', 'PLASTER 5 CM', 'PLASTER 5 CM', 'General', 1342.35, 1700.00, 'Box', 69, 0, '2025-12-18 19:36:03'),
('P-1766086564319-xfmsvfv38', 'PLASTER 7.5 CM', 'PLASTER 7.5 CM', 'General', 1850.00, 2050.00, 'Box', 149, 0, '2025-12-18 19:36:04'),
('P-1766086564611-i7vuatzyg', 'PODOPHYLLIN OINT.', 'PODOPHYLLIN OINT.', 'General', 32000.00, 40000.00, 'Box', 10, 0, '2025-12-18 19:36:04'),
('P-1766086564939-nrgm109ed', 'POVIDONE IODINE 250MLS', 'POVIDONE IODINE 250MLS', 'General', 509.20, 3000.00, 'Box', 434, 0, '2025-12-18 19:36:04'),
('P-1766086565200-8ed2zlext', 'PRAZIQUANTEL TAB 600MG', 'PRAZIQUANTEL TAB 600MG', 'General', 30406.55, 34500.00, 'Box', 3, 0, '2025-12-18 19:36:05'),
('P-1766086565480-lloqjmo1w', 'PREDNISOLONE EYE DROP', 'PREDNISOLONE EYE DROP', 'General', 1804.88, 2300.00, 'Box', 10, 0, '2025-12-18 19:36:05'),
('P-1766086565756-fa97nb8dc', 'PREDNISOLONE TAB PACKET', 'PREDNISOLONE TAB PACKET', 'General', 1850.00, 2400.00, 'Box', 1375, 0, '2025-12-18 19:36:05'),
('P-1766086566024-ucy6oiyyq', 'PREGABALIN 75MG TAB', 'PREGABALIN 75MG TAB', 'General', 3337.88, 4400.00, 'Box', 94, 0, '2025-12-18 19:36:05'),
('P-1766086566331-w5t49tfvu', 'PRINALYN ADULT SYRUP', 'PRINALYN ADULT SYRUP', 'General', 1000.00, 1200.00, 'Box', 10, 0, '2025-12-18 19:36:06'),
('P-1766086566650-ypdpkvdzb', 'PRINALYN CHILD SYRUP', 'PRINALYN CHILD SYRUP', 'General', 1000.00, 1200.00, 'Box', 236, 0, '2025-12-18 19:36:06'),
('P-1766086566953-vsu1wzkku', 'PROMETHAZINE SYRUP BOTTLE', 'PROMETHAZINE SYRUP BOTTLE', 'General', 1664.79, 2000.00, 'Box', 10, 0, '2025-12-18 19:36:06'),
('P-1766086567257-fvbhmgcg1', 'PROMETHAZINE TABS', 'PROMETHAZINE TABS', 'General', 2300.00, 3200.00, 'Box', 35, 0, '2025-12-18 19:36:07'),
('P-1766086567533-vr0bodcuj', 'PROPRANOLOL TAB', 'PROPRANOLOL TAB', 'General', 9880.00, 10000.00, 'Box', 10, 0, '2025-12-18 19:36:07'),
('P-1766086567868-vo4clr2rc', 'PROTEX SOAP 150G KUBWA', 'PROTEX SOAP 150G KUBWA', 'General', 2222.00, 2350.00, 'Box', 10, 0, '2025-12-18 19:36:07'),
('P-1766086568196-kvks5zspr', 'PROTEX SOAP 90G NDOGO', 'PROTEX SOAP 90G NDOGO', 'General', 1440.00, 1750.00, 'Box', 228, 0, '2025-12-18 19:36:08'),
('P-1766086568468-e1949c684', 'PYRIDOXINE VITAMIN B6 60\'S', 'PYRIDOXINE VITAMIN B6 60\'S', 'General', 15544.32, 19800.00, 'Box', 14, 0, '2025-12-18 19:36:08'),
('P-1766086568859-v9ct6bbnp', 'QUININE INJ 600MG', 'QUININE INJ 600MG', 'General', 1000.00, 1650.00, 'Box', 10, 0, '2025-12-18 19:36:08'),
('P-1766086569175-r3yis5aqk', 'QUININE SYRUP 100ML BOTTLE', 'QUININE SYRUP 100ML BOTTLE', 'General', 1517.49, 1850.00, 'Box', 10, 0, '2025-12-18 19:36:09'),
('P-1766086569469-id8vjt9bq', 'QUININE TAB', 'QUININE TAB', 'General', 9298.71, 12500.00, 'Box', 10, 0, '2025-12-18 19:36:09'),
('P-1766086569747-wv2wzkq9k', 'RABEPRAZOLE 30MG TABS', 'RABEPRAZOLE 30MG TABS', 'General', 2000.00, 1850.00, 'Box', 45, 0, '2025-12-18 19:36:09'),
('P-1766086570028-83pkfmff9', 'RELCER GEL 100ML', 'RELCER GEL 100ML', 'General', 1413.13, 1700.00, 'Box', 268, 0, '2025-12-18 19:36:09'),
('P-1766086570288-7aaq6k8rv', 'RELCER GEL 180ML', 'RELCER GEL 180ML', 'General', 3113.12, 3550.00, 'Box', 148, 0, '2025-12-18 19:36:10'),
('P-1766086570562-wjamv5jst', 'REPACE - H 30\'s', 'REPACE - H 30\'s', 'General', 12690.83, 15000.00, 'Box', 49, 0, '2025-12-18 19:36:10'),
('P-1766086570912-68iilc0rd', 'RINGER LACTATE (R.L)', 'RINGER LACTATE (R.L)', 'General', 980.00, 1200.00, 'Box', 49, 0, '2025-12-18 19:36:10'),
('P-1766086571187-lei17d3wd', 'ROSUVASTATIN TABS 20MG', 'ROSUVASTATIN TABS 20MG', 'General', 9000.00, 12500.00, 'Box', 24, 0, '2025-12-18 19:36:11'),
('P-1766086571448-agqjh9rpy', 'ROUGH RIDER', 'ROUGH RIDER', 'General', 2791.62, 3100.00, 'Box', 10, 0, '2025-12-18 19:36:11'),
('P-1766086571716-djkfu5sp7', 'SAFI CREAM TUBE', 'SAFI CREAM TUBE', 'General', 2700.86, 2950.00, 'Box', 1, 0, '2025-12-18 19:36:11'),
('P-1766086571987-hu6wk49ne', 'SALBUTAMOL INHALER', 'SALBUTAMOL INHALER', 'General', 3500.00, 3990.00, 'Box', 273, 0, '2025-12-18 19:36:11'),
('P-1766086572269-hv9yq394b', 'SALBUTAMOL SYRUP BOTTLE', 'SALBUTAMOL SYRUP BOTTLE', 'General', 800.00, 1100.00, 'Box', 306, 0, '2025-12-18 19:36:12'),
('P-1766086572571-waoaasfap', 'SALBUTAMOL TAB  PACKET', 'SALBUTAMOL TAB  PACKET', 'General', 1300.00, 1950.00, 'Box', 189, 0, '2025-12-18 19:36:12'),
('P-1766086573177-3ii8ivs6c', 'SALIMIA LINIMENT 60MLS', 'SALIMIA LINIMENT 60MLS', 'General', 2485.00, 2900.00, 'Box', 10, 0, '2025-12-18 19:36:13'),
('P-1766086573440-f03l43mrg', 'SCOTT\'S SYRUP ORANGE 100ML', 'SCOTT\'S SYRUP ORANGE 100ML', 'General', 5000.00, 5500.00, 'Box', 6, 0, '2025-12-18 19:36:13'),
('P-1766086573720-lflyivf3c', 'SCOTT\'S SYRUP ORIGINAL 100ML', 'SCOTT\'S SYRUP ORIGINAL 100ML', 'General', 5000.00, 5500.00, 'Box', 60, 0, '2025-12-18 19:36:13'),
('P-1766086573980-ry0ngkz3y', 'SECNIDAZOLE TAB 2s PACKET', 'SECNIDAZOLE TAB 2s PACKET', 'General', 800.00, 1100.00, 'Box', 1518, 0, '2025-12-18 19:36:13'),
('P-1766086574268-khizas5kq', 'SEDITON SYRUP GREEN BOTTLE', 'SEDITON SYRUP GREEN BOTTLE', 'General', 2100.00, 2300.00, 'Box', 1, 0, '2025-12-18 19:36:14'),
('P-1766086574760-m6fkvpgdf', 'SEDITON SYRUP YELLOW BOTTLE', 'SEDITON SYRUP YELLOW BOTTLE', 'General', 1700.00, 2150.00, 'Box', 10, 0, '2025-12-18 19:36:14'),
('P-1766086575027-ac8itx35p', 'SENSODYNE 100ML TUBE', 'SENSODYNE 100ML TUBE', 'General', 6000.00, 7200.00, 'Box', 10, 0, '2025-12-18 19:36:14'),
('P-1766086575346-j18pt3agw', 'SENSODYNE 40ML TUBE', 'SENSODYNE 40ML TUBE', 'General', 4111.69, 4900.00, 'Box', 10, 0, '2025-12-18 19:36:15'),
('P-1766086575754-sofrmvkx4', 'SENSODYNE 75ML TUBE', 'SENSODYNE 75ML TUBE', 'General', 7359.78, 8300.00, 'Box', 10, 0, '2025-12-18 19:36:15'),
('P-1766086576022-h5q3ffztb', 'SEPTRIN SYRUP 100ML BOTTLE', 'SEPTRIN SYRUP 100ML BOTTLE', 'General', 880.00, 1000.00, 'Box', 721, 0, '2025-12-18 19:36:15'),
('P-1766086576286-tq59us1qr', 'SEPTRIN TAB KIJANI', 'SEPTRIN TAB KIJANI', 'General', 3450.00, 4500.00, 'Box', 1, 0, '2025-12-18 19:36:16'),
('P-1766086576546-jqzmwx7yz', 'SEPTRIN TAB PKT', 'SEPTRIN TAB PKT', 'General', 2665.67, 3250.00, 'Box', 10, 0, '2025-12-18 19:36:16'),
('P-1766086576906-q511wr0i4', 'SILK', 'SILK', 'General', 1248.05, 1500.00, 'Box', 10, 0, '2025-12-18 19:36:16'),
('P-1766086577169-gqk0ofcix', 'SILVER NITRIC PENCIL', 'SILVER NITRIC PENCIL', 'General', 7150.00, 8500.00, 'Box', 63, 0, '2025-12-18 19:36:17'),
('P-1766086577427-4n5ss9d30', 'SILVERKANT CREAM 15MG TUBE', 'SILVERKANT CREAM 15MG TUBE', 'General', 1109.09, 1350.00, 'Box', 10, 0, '2025-12-18 19:36:17'),
('P-1766086577702-3jax86hdr', 'SITCOM CREAM', 'SITCOM CREAM', 'General', 11500.00, 13500.00, 'Box', 3, 0, '2025-12-18 19:36:17'),
('P-1766086577980-vjk3bu3dj', 'SITCOM TABS', 'SITCOM TABS', 'General', 36069.99, 48000.00, 'Box', 19, 0, '2025-12-18 19:36:17'),
('P-1766086578260-l356pipa9', 'SKDERM CREAM 15G  TUBE', 'SKDERM CREAM 15G  TUBE', 'General', 1853.63, 2300.00, 'Box', 324, 0, '2025-12-18 19:36:18'),
('P-1766086578548-d1z7uhdvo', 'SKDERM CREAM 30G TUBE', 'SKDERM CREAM 30G TUBE', 'General', 2115.91, 2500.00, 'Box', 949, 0, '2025-12-18 19:36:18'),
('P-1766086578857-i2dn4cra9', 'SKTONE 100MLS BOTTLE', 'SKTONE 100MLS BOTTLE', 'General', 1700.00, 2100.00, 'Box', 7, 0, '2025-12-18 19:36:18'),
('P-1766086579148-mfpi14mgb', 'SKTONE 200ML BOTTLE', 'SKTONE 200ML BOTTLE', 'General', 3100.00, 3600.00, 'Box', 109, 0, '2025-12-18 19:36:19'),
('P-1766086579509-hfri4dcbm', 'SODIUM CROMOGLYCATE EYE DROP', 'SODIUM CROMOGLYCATE EYE DROP', 'General', 1682.76, 1990.00, 'Box', 159, 0, '2025-12-18 19:36:19'),
('P-1766086579811-ihdp6gwno', 'SOFT CARE NDOGO', 'SOFT CARE NDOGO', 'General', 1500.00, 1600.00, 'Box', 10, 0, '2025-12-18 19:36:19'),
('P-1766086580093-qxh52fa06', 'SOFTCARE PAD KUBWA', 'SOFTCARE PAD KUBWA', 'General', 1500.00, 1600.00, 'Box', 10, 0, '2025-12-18 19:36:19'),
('P-1766086580358-va36c8hfw', 'SONADERM CREAM 10G TUBE', 'SONADERM CREAM 10G TUBE', 'General', 2398.25, 2750.00, 'Box', 86, 0, '2025-12-18 19:36:20'),
('P-1766086580644-bj9kftkgo', 'SPIRIT 1 Lt', 'SPIRIT 1 Lt', 'General', 3145.30, 3600.00, 'Box', 23, 0, '2025-12-18 19:36:20'),
('P-1766086580918-vlpgrwhho', 'SPIRIT 500mls', 'SPIRIT 500mls', 'General', 2000.00, 2350.00, 'Box', 130, 0, '2025-12-18 19:36:20'),
('P-1766086581286-6l02s0xfq', 'SPIRIT 5LT', 'SPIRIT 5LT', 'General', 13500.00, 23000.00, 'Box', 14, 0, '2025-12-18 19:36:21'),
('P-1766086581547-gl745in5x', 'SPIRONOLACTONE TAB 25MG', 'SPIRONOLACTONE TAB 25MG', 'General', 5808.37, 7300.00, 'Box', 4, 0, '2025-12-18 19:36:21'),
('P-1766086581831-k6kshrlsq', 'SULPHADAR TABS 3s PKT', 'SULPHADAR TABS 3s PKT', 'General', 759.81, 850.00, 'Box', 7684, 0, '2025-12-18 19:36:21'),
('P-1766086582128-23vqg4le6', 'SULPHUR OINTMENT TUBE', 'SULPHUR OINTMENT TUBE', 'General', 853.56, 1150.00, 'Box', 117, 0, '2025-12-18 19:36:21'),
('P-1766086582393-mwso27ixh', 'SURGICAL BLADES 24G', 'SURGICAL BLADES 24G', 'General', 10500.00, 14000.00, 'Box', 3, 0, '2025-12-18 19:36:22'),
('P-1766086582657-tskgjlbsg', 'SYRINGE 10CC', 'SYRINGE 10CC', 'General', 140.00, 170.00, 'Box', 49249, 0, '2025-12-18 19:36:22'),
('P-1766086582935-kn6oq0041', 'SYRINGE 5CC', 'SYRINGE 5CC', 'General', 50.00, 100.00, 'Box', 18045, 0, '2025-12-18 19:36:22'),
('P-1766086583204-n5oab7mxn', 'TAMSULOSINE TAB', 'TAMSULOSINE TAB', 'General', 8300.00, 11900.00, 'Box', 233, 0, '2025-12-18 19:36:23'),
('P-1766086583481-c7fuo774u', 'TASOL GM', 'TASOL GM', 'General', 3672.13, 1900.00, 'Box', 46, 0, '2025-12-18 19:36:23'),
('P-1766086583751-k0nlmll89', 'TELMISARTAN-H TABS 80MG 30\'S', 'TELMISARTAN-H TABS 80MG 30\'S', 'General', 8762.94, 9500.00, 'Box', 13, 0, '2025-12-18 19:36:23'),
('P-1766086584010-848wobjzj', 'TELMISARTAN TABS 40MG 30\'S', 'TELMISARTAN TABS 40MG 30\'S', 'General', 6832.36, 8900.00, 'Box', 66, 0, '2025-12-18 19:36:23'),
('P-1766086584302-vhryehanf', 'TELMISARTAN TABS 80MG', 'TELMISARTAN TABS 80MG', 'General', 7800.00, 8900.00, 'Box', 57, 0, '2025-12-18 19:36:24'),
('P-1766086584648-huptr8qpg', 'TERBINAFINE CREAM TUBE', 'TERBINAFINE CREAM TUBE', 'General', 1990.00, 2550.00, 'Box', 409, 0, '2025-12-18 19:36:24'),
('P-1766086584918-69fmumnbq', 'TERMIDOL SYRUP', 'TERMIDOL SYRUP', 'General', 1800.00, 2100.00, 'Box', 142, 0, '2025-12-18 19:36:24'),
('P-1766086585182-3wmmiq3ck', 'TETMOSOL SOAP 100G', 'TETMOSOL SOAP 100G', 'General', 1500.00, 1900.00, 'Box', 328, 0, '2025-12-18 19:36:25'),
('P-1766086585596-pjtijysc3', 'TETMOSOL SOAP 75G', 'TETMOSOL SOAP 75G', 'General', 1348.11, 2200.00, 'Box', 10, 0, '2025-12-18 19:36:25'),
('P-1766086585906-aqsnbd76a', 'TETRACYCLINE CAP', 'TETRACYCLINE CAP', 'General', 5522.84, 7400.00, 'Box', 219, 0, '2025-12-18 19:36:25'),
('P-1766086586203-398oj2t9p', 'TETRACYCLINE EYE OINTMENT TUBE', 'TETRACYCLINE EYE OINTMENT TUBE', 'General', 650.00, 750.00, 'Box', 1950, 0, '2025-12-18 19:36:26'),
('P-1766086586541-vzmw1t2h7', 'TIMOLOL EYE DROP', 'TIMOLOL EYE DROP', 'General', 1750.00, 2100.00, 'Box', 296, 0, '2025-12-18 19:36:26'),
('P-1766086586920-cyikxkrep', 'TINIDAZOLE TABS 4S PACKET', 'TINIDAZOLE TABS 4S PACKET', 'General', 252.67, 400.00, 'Box', 3815, 0, '2025-12-18 19:36:26'),
('P-1766086587173-1t50hre21', 'TIZANIDINE TABS', 'TIZANIDINE TABS', 'General', 4500.00, 5900.00, 'Box', 7, 0, '2025-12-18 19:36:27'),
('P-1766086587492-qiok3evsm', 'TOFFPLUS CAPS 20s PACKET', 'TOFFPLUS CAPS 20s PACKET', 'General', 3000.00, 4250.00, 'Box', 47, 0, '2025-12-18 19:36:27'),
('P-1766086587745-ocpwa8elf', 'TOSSIL', 'TOSSIL', 'General', 1600.00, 1800.00, 'Box', 140, 0, '2025-12-18 19:36:27'),
('P-1766086588050-0dmri9im0', 'TOTOLYN SYRUP', 'TOTOLYN SYRUP', 'General', 1128.65, 1450.00, 'Box', 204, 0, '2025-12-18 19:36:27'),
('P-1766086588327-nlzl58iel', 'TRAMADOL CAP', 'TRAMADOL CAP', 'General', 4824.10, 5900.00, 'Box', 93, 0, '2025-12-18 19:36:28'),
('P-1766086588599-4xgkosqjp', 'TRAMADOL INJ', 'TRAMADOL INJ', 'General', 858.26, 1250.00, 'Box', 511, 0, '2025-12-18 19:36:28'),
('P-1766086588853-whj4r4leg', 'TRANEXAMIC ACID INJ', 'TRANEXAMIC ACID INJ', 'General', 1329.19, 1800.00, 'Box', 50, 0, '2025-12-18 19:36:28'),
('P-1766086589137-kftweqc0c', 'TRANEXAMIC ACID TABS', 'TRANEXAMIC ACID TABS', 'General', 5400.00, 7000.00, 'Box', 59, 0, '2025-12-18 19:36:29'),
('P-1766086589422-3er2f0esk', 'TRIAMCINOLONE INJECTION', 'TRIAMCINOLONE INJECTION', 'General', 2950.00, 3900.00, 'Box', 10, 0, '2025-12-18 19:36:29'),
('P-1766086589690-p1hvss1ho', 'UPT PACKET', 'UPT PACKET', 'General', 93.78, 150.00, 'Box', 18129, 0, '2025-12-18 19:36:29'),
('P-1766086589966-gh6xn0124', 'VASELINE JELLY 95MLS', 'VASELINE JELLY 95MLS', 'General', 2462.89, 3000.00, 'Box', 10, 0, '2025-12-18 19:36:29'),
('P-1766086590222-cdygi12fv', 'VASOGRAIN TAB', 'VASOGRAIN TAB', 'General', 4200.00, 5000.00, 'Box', 10, 0, '2025-12-18 19:36:30'),
('P-1766086590484-aufzdl4uv', 'VICRY NO. 2', 'VICRY NO. 2', 'General', 2019.98, 2500.00, 'Box', 52, 0, '2025-12-18 19:36:30'),
('P-1766086590769-w81m4q4sr', 'VIGOMAX FORTE TAB', 'VIGOMAX FORTE TAB', 'General', 8362.32, 11500.00, 'Box', 10, 0, '2025-12-18 19:36:30'),
('P-1766086591026-m0cg3ispi', 'VIGOR DOCTOR  100G', 'VIGOR DOCTOR  100G', 'General', 1223.00, 1500.00, 'Box', 10, 0, '2025-12-18 19:36:30'),
('P-1766086591287-t5fhe862k', 'VIRUTUBISHO', 'VIRUTUBISHO', 'General', 0.00, 4500.00, 'Box', 10, 0, '2025-12-18 19:36:31'),
('P-1766086591549-hytywtm9z', 'VISKING HERBAL SYRUP', 'VISKING HERBAL SYRUP', 'General', 1625.00, 2100.00, 'Box', 10, 0, '2025-12-18 19:36:31'),
('P-1766086591808-fjw9e0yr8', 'VISKING LOZENGES', 'VISKING LOZENGES', 'General', 15950.00, 17500.00, 'Box', 10, 0, '2025-12-18 19:36:31'),
('P-1766086592057-y89bn7y8g', 'VITAMIN B INJECTION', 'VITAMIN B INJECTION', 'General', 1300.00, 1500.00, 'Box', 8, 0, '2025-12-18 19:36:31'),
('P-1766086592312-le8arzzpd', 'VITAMIN B SYRUP 100ML BOTTLE', 'VITAMIN B SYRUP 100ML BOTTLE', 'General', 950.00, 1200.00, 'Box', 7, 0, '2025-12-18 19:36:32'),
('P-1766086592580-jnmg2u7ec', 'VITAMIN B TAB BLISTER', 'VITAMIN B TAB BLISTER', 'General', 1315.22, 1700.00, 'Box', 296, 0, '2025-12-18 19:36:32'),
('P-1766086592833-2drtxu2zw', 'VITAMIN C TAB BLISTER', 'VITAMIN C TAB BLISTER', 'General', 6110.36, 9800.00, 'Box', 143, 0, '2025-12-18 19:36:32'),
('P-1766086593082-euf9wjgg7', 'VITAMIN D3 5000IU', 'VITAMIN D3 5000IU', 'General', 4000.00, 8000.00, 'Box', 6, 0, '2025-12-18 19:36:32'),
('P-1766086593332-68r7qd6w9', 'VITAMIN K INJECTION.', 'VITAMIN K INJECTION.', 'General', 4671.43, 6400.00, 'Box', 46, 0, '2025-12-18 19:36:33'),
('P-1766086593616-6497j5dcx', 'VIVIAN GEL TUBE', 'VIVIAN GEL TUBE', 'General', 3102.95, 3300.00, 'Box', 99, 0, '2025-12-18 19:36:33'),
('P-1766086593868-6jrig90vx', 'VIVIAN PLUS TAB PKT', 'VIVIAN PLUS TAB PKT', 'General', 6250.00, 7000.00, 'Box', 10, 0, '2025-12-18 19:36:33'),
('P-1766086594122-75wwxz2of', 'VOLIN GEL TUBE', 'VOLIN GEL TUBE', 'General', 1900.00, 3650.00, 'Box', 65, 0, '2025-12-18 19:36:34'),
('P-1766086594402-7cgzo3101', 'VOMIDOXINE TAB', 'VOMIDOXINE TAB', 'General', 2133.00, 2650.00, 'Box', 25, 0, '2025-12-18 19:36:34'),
('P-1766086594683-a41sfqxuw', 'WATER FOR INJ 10ML VIAL', 'WATER FOR INJ 10ML VIAL', 'General', 71.40, 100.00, 'Box', 1295, 0, '2025-12-18 19:36:34'),
('P-1766086594999-j3leub0dt', 'WATER GUARD TAB', 'WATER GUARD TAB', 'General', 0.00, 6800.00, 'Box', 10, 0, '2025-12-18 19:36:34'),
('P-1766086595254-t5yw3iu37', 'XYLOMETAZOLINE NASAL DROPS', 'XYLOMETAZOLINE NASAL DROPS', 'General', 1000.00, 1600.00, 'Box', 10, 0, '2025-12-18 19:36:35'),
('P-1766086595511-0dimx0phn', 'ZECUF LOZENGES 2s', 'ZECUF LOZENGES 2s', 'General', 2750.00, 2950.00, 'Box', 10, 0, '2025-12-18 19:36:35'),
('P-1766086595770-nakuslt7c', 'ZECUF SYRUP BOTTLE', 'ZECUF SYRUP BOTTLE', 'General', 1800.00, 2100.00, 'Box', 376, 0, '2025-12-18 19:36:35'),
('P-1766086596031-h133hb3mp', 'ZENDEX TAB', 'ZENDEX TAB', 'General', 5000.00, 5500.00, 'Box', 10, 0, '2025-12-18 19:36:35'),
('P-1766086596307-ez4ws34b9', 'ZENKOF SYRUP BOTTLE', 'ZENKOF SYRUP BOTTLE', 'General', 2100.00, 2350.00, 'Box', 10, 0, '2025-12-18 19:36:36'),
('P-1766086596566-v8nq4goeq', 'ZENTEL SYRUP', 'ZENTEL SYRUP', 'General', 4938.60, 4850.00, 'Box', 10, 0, '2025-12-18 19:36:36'),
('P-1766086596823-gbku8oqux', 'ZENTEL TAB PACKET', 'ZENTEL TAB PACKET', 'General', 4700.00, 5000.00, 'Box', 65, 0, '2025-12-18 19:36:36'),
('P-1766086597100-fjva5vwra', 'ZOAZOA SOAP', 'ZOAZOA SOAP', 'General', 1389.00, 1150.00, 'Box', 10, 0, '2025-12-18 19:36:36');
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `requisition_approvers`
--

DROP TABLE IF EXISTS `requisition_approvers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `requisition_approvers` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `requisition_id` varchar(50) NOT NULL,
  `approver_id` varchar(50) NOT NULL,
  `status` enum('PENDING','APPROVED','REJECTED') DEFAULT 'PENDING',
  `comments` text DEFAULT NULL,
  `responded_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `requisition_id` (`requisition_id`),
  KEY `approver_id` (`approver_id`),
  CONSTRAINT `requisition_approvers_ibfk_1` FOREIGN KEY (`requisition_id`) REFERENCES `stock_requisitions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `requisition_approvers_ibfk_2` FOREIGN KEY (`approver_id`) REFERENCES `staff` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `requisition_approvers`
--

LOCK TABLES `requisition_approvers` WRITE;
/*!40000 ALTER TABLE `requisition_approvers` DISABLE KEYS */;
/*!40000 ALTER TABLE `requisition_approvers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sale_items`
--

DROP TABLE IF EXISTS `sale_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sale_items` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `sale_id` varchar(50) DEFAULT NULL,
  `product_id` varchar(50) DEFAULT NULL,
  `quantity` int(11) NOT NULL,
  `price` decimal(10,2) NOT NULL,
  `cost` decimal(10,2) DEFAULT NULL,
  `batch_number` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `sale_id` (`sale_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `sale_items_ibfk_1` FOREIGN KEY (`sale_id`) REFERENCES `sales` (`id`),
  CONSTRAINT `sale_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sale_items`
--

LOCK TABLES `sale_items` WRITE;
/*!40000 ALTER TABLE `sale_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `sale_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sales`
--

DROP TABLE IF EXISTS `sales`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sales` (
  `id` varchar(50) NOT NULL,
  `branch_id` varchar(50) DEFAULT NULL,
  `total_amount` decimal(10,2) NOT NULL,
  `profit` decimal(10,2) DEFAULT NULL,
  `payment_method` varchar(50) DEFAULT NULL,
  `customer_name` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_sales_branch` (`branch_id`),
  KEY `idx_sales_date` (`created_at`),
  CONSTRAINT `sales_ibfk_1` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales`
--

LOCK TABLES `sales` WRITE;
/*!40000 ALTER TABLE `sales` DISABLE KEYS */;
/*!40000 ALTER TABLE `sales` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shipment_approvers`
--

DROP TABLE IF EXISTS `shipment_approvers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `shipment_approvers` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `shipment_id` varchar(50) DEFAULT NULL,
  `approver_id` varchar(50) DEFAULT NULL,
  `role` varchar(50) NOT NULL,
  `notified_at` timestamp NULL DEFAULT NULL,
  `responded_at` timestamp NULL DEFAULT NULL,
  `response` enum('APPROVED','REJECTED','PENDING') DEFAULT 'PENDING',
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_shipment_approver` (`shipment_id`,`approver_id`),
  KEY `approver_id` (`approver_id`),
  CONSTRAINT `shipment_approvers_ibfk_1` FOREIGN KEY (`shipment_id`) REFERENCES `shipments` (`id`),
  CONSTRAINT `shipment_approvers_ibfk_2` FOREIGN KEY (`approver_id`) REFERENCES `staff` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shipment_approvers`
--

LOCK TABLES `shipment_approvers` WRITE;
/*!40000 ALTER TABLE `shipment_approvers` DISABLE KEYS */;
/*!40000 ALTER TABLE `shipment_approvers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `shipments`
--

DROP TABLE IF EXISTS `shipments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `shipments` (
  `id` varchar(50) NOT NULL,
  `transfer_id` varchar(50) DEFAULT NULL,
  `from_branch_id` varchar(50) DEFAULT NULL,
  `to_branch_id` varchar(50) DEFAULT NULL,
  `status` enum('PENDING','APPROVED','REJECTED','IN_TRANSIT','DELIVERED') DEFAULT 'PENDING',
  `verification_code` varchar(10) DEFAULT NULL,
  `total_value` decimal(10,2) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_by` varchar(50) DEFAULT NULL,
  `approved_by` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `approved_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `verification_code` (`verification_code`),
  KEY `transfer_id` (`transfer_id`),
  KEY `from_branch_id` (`from_branch_id`),
  KEY `to_branch_id` (`to_branch_id`),
  KEY `created_by` (`created_by`),
  KEY `approved_by` (`approved_by`),
  CONSTRAINT `shipments_ibfk_1` FOREIGN KEY (`transfer_id`) REFERENCES `stock_transfers` (`id`),
  CONSTRAINT `shipments_ibfk_2` FOREIGN KEY (`from_branch_id`) REFERENCES `branches` (`id`),
  CONSTRAINT `shipments_ibfk_3` FOREIGN KEY (`to_branch_id`) REFERENCES `branches` (`id`),
  CONSTRAINT `shipments_ibfk_4` FOREIGN KEY (`created_by`) REFERENCES `staff` (`id`),
  CONSTRAINT `shipments_ibfk_5` FOREIGN KEY (`approved_by`) REFERENCES `staff` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `shipments`
--

LOCK TABLES `shipments` WRITE;
/*!40000 ALTER TABLE `shipments` DISABLE KEYS */;
/*!40000 ALTER TABLE `shipments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `staff`
--

DROP TABLE IF EXISTS `staff`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `staff` (
  `id` varchar(50) NOT NULL,
  `name` varchar(255) NOT NULL,
  `role` enum('SUPER_ADMIN','BRANCH_MANAGER','ACCOUNTANT','INVENTORY_CONTROLLER','PHARMACIST','DISPENSER','STOREKEEPER') DEFAULT NULL,
  `branch_id` varchar(50) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `status` enum('ACTIVE','INACTIVE') DEFAULT 'ACTIVE',
  `username` varchar(100) NOT NULL,
  `password_hash` text NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `last_login` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `username` (`username`),
  UNIQUE KEY `email` (`email`),
  KEY `idx_staff_username` (`username`),
  KEY `idx_staff_branch` (`branch_id`),
  CONSTRAINT `staff_ibfk_1` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `staff`
--

LOCK TABLES `staff` WRITE;
/*!40000 ALTER TABLE `staff` DISABLE KEYS */;
INSERT INTO `staff` (`id`, `name`, `role`, `branch_id`, `email`, `phone`, `status`, `username`, `password_hash`, `created_at`, `last_login`) VALUES
('ADMIN-001', 'System Administrator', 'SUPER_ADMIN', 'HEAD_OFFICE', NULL, NULL, 'ACTIVE', 'admin', '$2y$10$.kJk4I3oKIy7rxo5IKcmrePl4R82CxUQdZNVF/ONM18fZNoprFWwi', '2025-12-16 16:07:44', '2025-12-22 11:21:58');
/*!40000 ALTER TABLE `staff` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stock_requisition_items`
--

DROP TABLE IF EXISTS `stock_requisition_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `stock_requisition_items` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `requisition_id` varchar(50) NOT NULL,
  `product_id` varchar(50) NOT NULL,
  `quantity_requested` int(11) NOT NULL,
  `quantity_approved` int(11) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `requisition_id` (`requisition_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `stock_requisition_items_ibfk_1` FOREIGN KEY (`requisition_id`) REFERENCES `stock_requisitions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `stock_requisition_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stock_requisition_items`
--

LOCK TABLES `stock_requisition_items` WRITE;
/*!40000 ALTER TABLE `stock_requisition_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `stock_requisition_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stock_requisitions`
--

DROP TABLE IF EXISTS `stock_requisitions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `stock_requisitions` (
  `id` varchar(50) NOT NULL,
  `branch_id` varchar(50) NOT NULL,
  `requested_by` varchar(50) NOT NULL,
  `status` enum('PENDING','APPROVED','REJECTED','FULFILLED') DEFAULT 'PENDING',
  `total_items` int(11) DEFAULT 0,
  `notes` text DEFAULT NULL,
  `priority` enum('LOW','NORMAL','HIGH','URGENT') DEFAULT 'NORMAL',
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `approved_by` varchar(50) DEFAULT NULL,
  `approved_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `branch_id` (`branch_id`),
  KEY `requested_by` (`requested_by`),
  KEY `approved_by` (`approved_by`),
  CONSTRAINT `stock_requisitions_ibfk_1` FOREIGN KEY (`branch_id`) REFERENCES `branches` (`id`),
  CONSTRAINT `stock_requisitions_ibfk_2` FOREIGN KEY (`requested_by`) REFERENCES `staff` (`id`),
  CONSTRAINT `stock_requisitions_ibfk_3` FOREIGN KEY (`approved_by`) REFERENCES `staff` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stock_requisitions`
--

LOCK TABLES `stock_requisitions` WRITE;
/*!40000 ALTER TABLE `stock_requisitions` DISABLE KEYS */;
/*!40000 ALTER TABLE `stock_requisitions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stock_transfer_items`
--

DROP TABLE IF EXISTS `stock_transfer_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `stock_transfer_items` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `transfer_id` varchar(50) DEFAULT NULL,
  `product_id` varchar(50) DEFAULT NULL,
  `product_name` varchar(255) DEFAULT NULL,
  `quantity` int(11) NOT NULL,
  `batch_number` varchar(100) DEFAULT NULL,
  `expiry_date` date DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `transfer_id` (`transfer_id`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `stock_transfer_items_ibfk_1` FOREIGN KEY (`transfer_id`) REFERENCES `stock_transfers` (`id`),
  CONSTRAINT `stock_transfer_items_ibfk_2` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stock_transfer_items`
--

LOCK TABLES `stock_transfer_items` WRITE;
/*!40000 ALTER TABLE `stock_transfer_items` DISABLE KEYS */;
/*!40000 ALTER TABLE `stock_transfer_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stock_transfers`
--

DROP TABLE IF EXISTS `stock_transfers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `stock_transfers` (
  `id` varchar(50) NOT NULL,
  `from_branch_id` varchar(50) NOT NULL,
  `to_branch_id` varchar(50) NOT NULL,
  `products` text NOT NULL,
  `status` enum('IN_TRANSIT','COMPLETED','CANCELLED') DEFAULT 'IN_TRANSIT',
  `date_sent` timestamp NOT NULL DEFAULT current_timestamp(),
  `date_received` timestamp NULL DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_by` varchar(50) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_transfers_from_branch` (`from_branch_id`),
  KEY `idx_transfers_to_branch` (`to_branch_id`),
  KEY `idx_transfers_status` (`status`),
  CONSTRAINT `stock_transfers_ibfk_1` FOREIGN KEY (`from_branch_id`) REFERENCES `branches` (`id`) ON DELETE CASCADE,
  CONSTRAINT `stock_transfers_ibfk_2` FOREIGN KEY (`to_branch_id`) REFERENCES `branches` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stock_transfers`
--

LOCK TABLES `stock_transfers` WRITE;
/*!40000 ALTER TABLE `stock_transfers` DISABLE KEYS */;
/*!40000 ALTER TABLE `stock_transfers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `system_settings`
--

DROP TABLE IF EXISTS `system_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `system_settings` (
  `id` varchar(100) NOT NULL,
  `category` varchar(50) NOT NULL,
  `setting_key` varchar(100) NOT NULL,
  `setting_value` mediumtext DEFAULT NULL,
  `data_type` enum('string','number','boolean','json') DEFAULT 'string',
  `description` text DEFAULT NULL,
  `updated_by` varchar(50) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_category_key` (`category`,`setting_key`),
  KEY `updated_by` (`updated_by`),
  KEY `idx_system_settings_category` (`category`),
  CONSTRAINT `system_settings_ibfk_1` FOREIGN KEY (`updated_by`) REFERENCES `staff` (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `system_settings`
--

LOCK TABLES `system_settings` WRITE;
/*!40000 ALTER TABLE `system_settings` DISABLE KEYS */;
INSERT INTO `system_settings` (`id`, `category`, `setting_key`, `setting_value`, `data_type`, `description`, `updated_by`, `updated_at`) VALUES
('address', 'general', 'address', '', 'string', 'general address setting', NULL, '2025-12-17 19:50:30'),
('apiKey', 'integrations', 'apiKey', 'sk_live_51Mk...90xZ', 'string', 'integrations apiKey setting', NULL, '2025-12-17 16:54:19'),
('companyName', 'general', 'companyName', '', 'string', 'general companyName setting', NULL, '2025-12-17 19:50:30'),
('currency', 'general', 'currency', '', 'string', 'general currency setting', NULL, '2025-12-17 19:50:30'),
('dailyReportSms', 'notifications', 'dailyReportSms', '', 'string', 'notifications dailyReportSms setting', NULL, '2025-12-17 19:50:30'),
('email', 'general', 'email', '', 'string', 'general email setting', NULL, '2025-12-17 19:50:30'),
('emailRecipients', 'notifications', 'emailRecipients', '', 'string', 'notifications emailRecipients setting', NULL, '2025-12-17 19:50:30'),
('enforceStrongPasswords', 'security', 'enforceStrongPasswords', '', 'string', 'security enforceStrongPasswords setting', NULL, '2025-12-17 19:50:30'),
('expiryAlertSms', 'notifications', 'expiryAlertSms', '', 'string', 'notifications expiryAlertSms setting', NULL, '2025-12-17 19:50:30'),
('language', 'general', 'language', '', 'string', 'general language setting', NULL, '2025-12-17 19:50:30');
/*!40000 ALTER TABLE `system_settings` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-12-22 13:59:31
