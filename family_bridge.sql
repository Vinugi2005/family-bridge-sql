-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1:3306
-- Generation Time: Feb 26, 2026 at 12:32 PM
-- Server version: 11.5.2-MariaDB
-- PHP Version: 8.3.14

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `family_bridge`
--

-- --------------------------------------------------------

--
-- Table structure for table `applications`
--

DROP TABLE IF EXISTS `applications`;
CREATE TABLE IF NOT EXISTS `applications` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `registration_id` varchar(50) NOT NULL,
  `payment_confirmation` varchar(100) DEFAULT NULL,
  `husband_name` varchar(255) DEFAULT NULL,
  `husband_age` int(11) DEFAULT NULL,
  `husband_occupation` varchar(255) DEFAULT NULL,
  `husband_id` varchar(100) DEFAULT NULL,
  `husband_blood_group` varchar(10) DEFAULT NULL,
  `husband_medical` text DEFAULT NULL,
  `wife_name` varchar(255) DEFAULT NULL,
  `wife_age` int(11) DEFAULT NULL,
  `wife_occupation` varchar(255) DEFAULT NULL,
  `wife_id` varchar(100) DEFAULT NULL,
  `wife_blood_group` varchar(10) DEFAULT NULL,
  `wife_medical` text DEFAULT NULL,
  `district` varchar(100) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `privacy_consent` tinyint(1) DEFAULT 0,
  `terms_agreement` tinyint(1) DEFAULT 0,
  `eligibility_score` int(11) DEFAULT 0,
  `status` enum('pending','approved','rejected','under_review') DEFAULT 'pending',
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp(),
  `rejection_reason` text DEFAULT NULL,
  `monthly_income` int(11) DEFAULT 0,
  `marriage_date` date DEFAULT NULL,
  `eligibility_checked` tinyint(1) DEFAULT 0,
  `eligibility_passed` tinyint(1) DEFAULT 0,
  `marriage_years` int(11) DEFAULT NULL,
  `eligibility_status` enum('pending','checked') NOT NULL DEFAULT 'pending',
  `eligibility_result` enum('pending','eligible','not_eligible') NOT NULL DEFAULT 'pending',
  `eligibility_checked_at` datetime DEFAULT NULL,
  `adoption_status` enum('pending','adopted','failed') NOT NULL DEFAULT 'pending',
  `adopted_child_id` int(11) DEFAULT NULL,
  `adoption_decided_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `registration_id` (`registration_id`),
  KEY `user_id` (`user_id`)
) ENGINE=MyISAM AUTO_INCREMENT=8 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `applications`
--

INSERT INTO `applications` (`id`, `user_id`, `registration_id`, `payment_confirmation`, `husband_name`, `husband_age`, `husband_occupation`, `husband_id`, `husband_blood_group`, `husband_medical`, `wife_name`, `wife_age`, `wife_occupation`, `wife_id`, `wife_blood_group`, `wife_medical`, `district`, `address`, `privacy_consent`, `terms_agreement`, `eligibility_score`, `status`, `created_at`, `updated_at`, `rejection_reason`, `monthly_income`, `marriage_date`, `eligibility_checked`, `eligibility_passed`, `marriage_years`, `eligibility_status`, `eligibility_result`, `eligibility_checked_at`, `adoption_status`, `adopted_child_id`, `adoption_decided_at`) VALUES
(1, 1, 'FB-2026-202894', 'PAY-1769235433437-MNP3VSUDB', 'jawfar ahamed hafeel', 35, 'sdafds', '45456456', 'O+', 'good', 'jawfar ahamed hafeel', 34, 'dfssdf', '5454565475', 'A+', 'good', 'dsfsd', 'main street', 1, 1, 95, 'approved', '2026-01-24 11:47:51', '2026-02-08 12:51:50', NULL, 0, NULL, 0, 0, NULL, 'checked', 'eligible', NULL, 'pending', NULL, NULL),
(2, 2, 'FB-2026-162132', 'PAY-1769347028275-F62KQ3XBA', 'ahamed', 39, 'sdafds', '45456456', 'A+', '', 'hafeel', 37, 'dfssdf', '5454565475', 'A-', '', 'dsfsd', 'main street', 1, 1, 100, 'approved', '2026-01-25 18:49:00', '2026-02-08 12:51:50', NULL, 0, NULL, 0, 0, NULL, 'checked', 'eligible', NULL, 'pending', NULL, NULL),
(3, 3, 'FB-2026-685705', NULL, 'jawfar ahamed hafeel', 35, 'developer', '874512956', NULL, NULL, 'ahamed hafeel', 31, 'teacher', '2154764562', NULL, NULL, 'trincomalee', 'main street', 1, 1, 85, 'approved', '2026-02-07 22:12:24', '2026-02-08 12:51:50', NULL, 0, NULL, 0, 0, NULL, 'checked', 'eligible', NULL, 'pending', NULL, NULL),
(4, 4, 'FB-2026-893770', NULL, 'ahamed hafeel', 40, 'developer', '200436404187', NULL, NULL, 'maryam', 34, 'teacher', '200469858723', NULL, NULL, 'trincomalee', 'main street', 1, 1, 0, 'approved', '2026-02-08 05:11:04', '2026-02-08 12:51:50', NULL, 80000, NULL, 0, 0, 17, 'checked', 'eligible', '2026-02-08 05:11:04', 'pending', NULL, NULL),
(5, 5, 'FB-2026-629710', NULL, 'abdul', 32, 'developer', '200436404187', NULL, NULL, 'fathima', 28, 'teacher', '200469858723', NULL, NULL, 'trincomalee', 'main street', 1, 1, 0, 'approved', '2026-02-08 09:22:14', '2026-02-08 12:51:50', NULL, 100000, NULL, 0, 0, 9, 'checked', 'eligible', '2026-02-08 03:52:14', 'pending', NULL, NULL),
(6, 6, 'FB-2026-395821', NULL, 'mufthi', 39, 'businessman', '200436404187', NULL, NULL, 'fathima', 35, 'teacher', '2154764562', NULL, NULL, 'colombo', 'main street', 1, 1, 0, 'approved', '2026-02-09 09:19:00', NULL, NULL, 70000, NULL, 0, 0, 10, 'checked', 'eligible', '2026-02-09 03:49:00', 'pending', NULL, NULL),
(7, 7, 'FB-2026-370559', NULL, 'ahamed hafeel', 35, 'teacher', '200436404187', NULL, NULL, 'fathima', 31, 'fathima banu', '200574858956', NULL, NULL, 'colombo', 'main street', 1, 1, 0, 'approved', '2026-02-09 09:58:11', '2026-02-26 17:45:26', NULL, 100000, NULL, 0, 0, 7, 'checked', 'eligible', '2026-02-09 04:28:11', 'adopted', 7, '2026-02-26 17:45:26');

-- --------------------------------------------------------

--
-- Table structure for table `application_timeline`
--

DROP TABLE IF EXISTS `application_timeline`;
CREATE TABLE IF NOT EXISTS `application_timeline` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `application_id` int(11) DEFAULT NULL,
  `title` varchar(255) NOT NULL,
  `description` text DEFAULT NULL,
  `date` date DEFAULT NULL,
  `status` enum('completed','current','pending') DEFAULT 'pending',
  `stage_order` int(11) DEFAULT NULL,
  `percentage` int(11) DEFAULT 0,
  `details` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `application_id` (`application_id`)
) ENGINE=MyISAM DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

-- --------------------------------------------------------

--
-- Table structure for table `appointments`
--

DROP TABLE IF EXISTS `appointments`;
CREATE TABLE IF NOT EXISTS `appointments` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `appointment_type` varchar(50) NOT NULL,
  `title` varchar(255) DEFAULT NULL,
  `appointment_date` date NOT NULL,
  `appointment_time` time NOT NULL,
  `duration` varchar(50) DEFAULT '1 hour',
  `status` enum('scheduled','upcoming','completed','cancelled') DEFAULT 'scheduled',
  `outcome` enum('pending','pass','fail') DEFAULT 'pending',
  `outcome_notes` text DEFAULT NULL,
  `outcome_by` varchar(50) DEFAULT NULL,
  `outcome_at` datetime DEFAULT NULL,
  `caseworker` varchar(255) DEFAULT NULL,
  `meeting_location` varchar(50) NOT NULL,
  `address` text DEFAULT NULL,
  `appointment_notes` text DEFAULT NULL,
  `confirmed` tinyint(1) DEFAULT 0,
  `reminder_sent` tinyint(1) DEFAULT 0,
  `cancellation_reason` text DEFAULT NULL,
  `cancellation_notes` text DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `scheduled_date` datetime DEFAULT current_timestamp(),
  `completed_date` datetime DEFAULT NULL,
  `cancelled_date` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`)
) ENGINE=MyISAM AUTO_INCREMENT=5 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `appointments`
--

INSERT INTO `appointments` (`id`, `user_id`, `appointment_type`, `title`, `appointment_date`, `appointment_time`, `duration`, `status`, `outcome`, `outcome_notes`, `outcome_by`, `outcome_at`, `caseworker`, `meeting_location`, `address`, `appointment_notes`, `confirmed`, `reminder_sent`, `cancellation_reason`, `cancellation_notes`, `created_at`, `scheduled_date`, `completed_date`, `cancelled_date`) VALUES
(4, 4, 'meeting', 'afds', '2026-02-26', '23:21:00', '1 hour', 'scheduled', 'pending', NULL, NULL, NULL, NULL, 'online', 'fasd', 'sadf', 1, 0, NULL, NULL, '2026-02-26 11:22:04', '2026-02-26 11:22:04', NULL, NULL),
(3, 7, 'meeting', '', '2026-02-26', '16:20:00', '1 hour', 'completed', 'pass', '', 'chief', '2026-02-26 17:45:26', NULL, 'online', 'dugcbn', 'ytghvb\r\n\r\n[TYPE CHANGE REQUEST by client on 2026-02-26 05:46] Requested type: online. Message:\r\n\r\n[RESCHEDULE REQUEST by client on 2026-02-26 05:48] Preferred: 2026-02-27 01:18. Message:', 1, 0, 'emergency', NULL, '2026-02-26 11:16:05', '2026-02-26 11:16:05', NULL, '2026-02-26 11:22:23');

-- --------------------------------------------------------

--
-- Table structure for table `children`
--

DROP TABLE IF EXISTS `children`;
CREATE TABLE IF NOT EXISTS `children` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `child_code` varchar(50) NOT NULL,
  `name` varchar(255) NOT NULL,
  `age` int(11) NOT NULL,
  `gender` enum('male','female') NOT NULL,
  `date_of_birth` date DEFAULT NULL,
  `location` varchar(255) DEFAULT NULL,
  `background` text DEFAULT NULL,
  `health_status` varchar(255) DEFAULT NULL,
  `special_needs` text DEFAULT NULL,
  `photo_url` varchar(500) DEFAULT NULL,
  `status` enum('available','matched','processing','adopted') DEFAULT 'available',
  `added_by` int(11) DEFAULT NULL,
  `added_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp(),
  `institute_id` int(11) DEFAULT NULL,
  `photo` varchar(255) DEFAULT NULL,
  `full_name` varchar(150) DEFAULT NULL,
  `blood_group` varchar(10) DEFAULT NULL,
  `hair_color` varchar(50) DEFAULT NULL,
  `eyes_color` varchar(50) DEFAULT NULL,
  `skin_color` varchar(50) DEFAULT NULL,
  `height_cm` decimal(5,2) DEFAULT NULL,
  `weight_kg` decimal(5,2) DEFAULT NULL,
  `religion` varchar(60) DEFAULT NULL,
  `medical_condition` text DEFAULT NULL,
  `district` varchar(60) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `child_code` (`child_code`),
  KEY `fk_children_institute` (`institute_id`)
) ENGINE=MyISAM AUTO_INCREMENT=8 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `children`
--

INSERT INTO `children` (`id`, `child_code`, `name`, `age`, `gender`, `date_of_birth`, `location`, `background`, `health_status`, `special_needs`, `photo_url`, `status`, `added_by`, `added_at`, `updated_at`, `institute_id`, `photo`, `full_name`, `blood_group`, `hair_color`, `eyes_color`, `skin_color`, `height_cm`, `weight_kg`, `religion`, `medical_condition`, `district`) VALUES
(1, 'CH-2023-001', 'Emma Johnson', 5, 'female', NULL, 'Colombo', 'Friendly and active child who loves drawing and playing outdoors.', 'Good health, no major issues', NULL, NULL, 'available', NULL, '2026-01-24 20:40:34', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(2, 'CH-2023-002', 'Noah Williams', 3, 'male', NULL, 'Kandy', 'Curious and loving toddler who enjoys story time and puzzles.', 'Minor asthma, well-controlled', NULL, NULL, 'available', NULL, '2026-01-24 20:40:34', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(3, 'CH-2023-003', 'Olivia Brown', 7, 'female', NULL, 'Galle', 'Bright student who excels in mathematics and enjoys reading.', 'Excellent health', NULL, NULL, 'available', NULL, '2026-01-24 20:40:34', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(4, 'CH-2023-004', 'Liam Davis', 4, 'male', NULL, 'Jaffna', 'Energetic preschooler who loves animals and music.', 'Good health', NULL, NULL, 'available', NULL, '2026-01-24 20:40:34', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(5, 'CH-2023-005', 'Ava Miller', 6, 'female', NULL, 'Negombo', 'Creative child who enjoys painting and dancing.', 'Allergic to peanuts', NULL, NULL, 'available', NULL, '2026-01-24 20:40:34', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(6, 'CH-2026-001', 'ahamed hafeel', 1, 'male', '2024-08-01', NULL, NULL, 'good', 'good child', NULL, 'available', NULL, '2026-02-02 00:00:00', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(7, 'CH-2026-002', 'jawfar hafeel', 0, 'male', '2026-01-06', NULL, 'fd', 'good', '54re', NULL, 'adopted', NULL, '2026-02-04 20:34:34', '2026-02-26 17:45:26', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `documents`
--

DROP TABLE IF EXISTS `documents`;
CREATE TABLE IF NOT EXISTS `documents` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `requirement_id` int(11) DEFAULT NULL,
  `file_name` varchar(255) NOT NULL,
  `original_name` varchar(255) NOT NULL,
  `file_path` varchar(500) NOT NULL,
  `file_size` int(11) NOT NULL,
  `file_type` varchar(50) DEFAULT NULL,
  `category` enum('identity','home-study','medical','legal','financial','other') NOT NULL,
  `description` text DEFAULT NULL,
  `status` enum('uploaded','pending','approved','rejected') DEFAULT 'uploaded',
  `uploaded_by` int(11) DEFAULT NULL,
  `reviewed_by` int(11) DEFAULT NULL,
  `review_notes` text DEFAULT NULL,
  `review_date` timestamp NULL DEFAULT NULL,
  `upload_date` timestamp NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `uploaded_by` (`uploaded_by`),
  KEY `reviewed_by` (`reviewed_by`),
  KEY `idx_user_status` (`user_id`,`status`),
  KEY `idx_category` (`category`),
  KEY `fk_documents_requirement` (`requirement_id`)
) ENGINE=MyISAM AUTO_INCREMENT=14 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `documents`
--

INSERT INTO `documents` (`id`, `user_id`, `requirement_id`, `file_name`, `original_name`, `file_path`, `file_size`, `file_type`, `category`, `description`, `status`, `uploaded_by`, `reviewed_by`, `review_notes`, `review_date`, `upload_date`) VALUES
(10, 5, 2, 'REQ2_U5_20260208_072238_b41c779d.jpeg', 'WhatsApp_Image_2026-01-11_at_6.32.51_PM.jpeg', '/uploads/5/REQ2_U5_20260208_072238_b41c779d.jpeg', 111730, 'image/jpeg', 'identity', 'good', 'approved', NULL, NULL, NULL, NULL, '2026-02-08 07:22:38'),
(11, 5, 3, 'REQ3_U5_20260208_084155_2d1fabbe.jpeg', 'WhatsApp_Image_2026-01-11_at_6.32.51_PM.jpeg', '/uploads/5/REQ3_U5_20260208_084155_2d1fabbe.jpeg', 111730, 'image/jpeg', 'legal', 'good', 'approved', NULL, 2, 'fake', '2026-02-08 15:24:32', '2026-02-08 08:41:55'),
(12, 1, 3, 'REQ3_U1_20260225_110709_74fc0e5c.jpeg', 'Sony_Playstation_5_PS5_Street_Fighter_6-1.jpeg', '/uploads/1/REQ3_U1_20260225_110709_74fc0e5c.jpeg', 348614, 'image/jpeg', 'legal', '', 'approved', NULL, 2, '', '2026-02-26 04:46:27', '2026-02-25 11:07:09'),
(13, 7, 3, 'REQ3_U7_20260226_033414_51d0eead.png', 'Bamini_Tamil_03_bg_3_.png', '/uploads/7/REQ3_U7_20260226_033414_51d0eead.png', 25656, 'image/png', 'legal', '', 'approved', NULL, NULL, NULL, NULL, '2026-02-26 03:34:14'),
(9, 4, 2, 'REQ2_U4_20260208_031048_82905a85.jpeg', 'WhatsApp_Image_2026-01-11_at_6.32.51_PM.jpeg', '/uploads/4/REQ2_U4_20260208_031048_82905a85.jpeg', 111730, 'image/jpeg', 'identity', 'llllllll', 'approved', NULL, NULL, NULL, NULL, '2026-02-08 03:10:48');

-- --------------------------------------------------------

--
-- Table structure for table `document_requirements`
--

DROP TABLE IF EXISTS `document_requirements`;
CREATE TABLE IF NOT EXISTS `document_requirements` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `requirement_name` varchar(200) NOT NULL,
  `category` enum('identity','home-study','medical','legal','financial','other') NOT NULL,
  `required_for` enum('single','couple','both') NOT NULL DEFAULT 'both',
  `description` text DEFAULT NULL,
  `is_required` tinyint(1) DEFAULT 1,
  `max_files` int(11) NOT NULL DEFAULT 1,
  `max_size_mb` int(11) DEFAULT 10,
  `allowed_formats` varchar(100) DEFAULT NULL,
  `sort_order` int(11) DEFAULT 0,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` timestamp NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_req_name_cat` (`requirement_name`,`category`)
) ENGINE=MyISAM AUTO_INCREMENT=61 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `document_requirements`
--

INSERT INTO `document_requirements` (`id`, `requirement_name`, `category`, `required_for`, `description`, `is_required`, `max_files`, `max_size_mb`, `allowed_formats`, `sort_order`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'National Identity Cards (NIC)', 'identity', 'both', 'Scanned copies of both husband and wife\'s NIC (front and back)', 1, 1, 10, 'pdf,jpg,jpeg,png', 0, 1, '2026-01-24 17:24:54', NULL),
(2, 'Marriage Certificate', 'legal', 'both', 'Official marriage certificate issued by relevant authority', 1, 1, 10, 'pdf,jpg,jpeg,png', 0, 1, '2026-01-24 17:24:54', NULL),
(3, 'Home Study Report', 'home-study', 'both', 'Complete home study report from approved agency', 1, 1, 10, 'pdf', 0, 1, '2026-01-24 17:24:54', NULL),
(4, 'Medical Fitness Certificates', 'medical', 'both', 'Health certificates from registered medical practitioners', 1, 1, 10, 'pdf,jpg,jpeg,png', 0, 1, '2026-01-24 17:24:54', NULL),
(5, 'Financial Statements', 'financial', 'both', 'Bank statements, salary slips, or income tax returns', 1, 1, 10, 'pdf,jpg,jpeg,png', 0, 1, '2026-01-24 17:24:54', NULL),
(6, 'Birth Certificates', 'identity', 'both', 'Birth certificates of both partners', 1, 1, 10, 'pdf,jpg,jpeg,png', 0, 1, '2026-01-24 17:24:54', NULL),
(7, 'Police Clearance', 'legal', 'both', 'Police clearance certificates for both partners', 1, 1, 10, 'pdf,jpg,jpeg,png', 0, 1, '2026-01-24 17:24:54', NULL),
(8, 'Employment Letters', 'financial', 'both', 'Employment verification letters', 1, 1, 10, 'pdf,jpg,jpeg,png', 0, 1, '2026-01-24 17:24:54', NULL),
(9, 'Reference Letters', 'other', 'both', 'Character reference letters', 1, 1, 10, 'pdf,jpg,jpeg,png', 0, 1, '2026-01-24 17:24:54', NULL),
(10, 'Passport Photos', 'identity', 'both', 'Recent passport-sized photographs', 1, 1, 10, 'jpg,jpeg,png', 0, 1, '2026-01-24 17:24:54', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `guidelines`
--

DROP TABLE IF EXISTS `guidelines`;
CREATE TABLE IF NOT EXISTS `guidelines` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `section_key` varchar(50) NOT NULL,
  `title` varchar(255) NOT NULL,
  `description` varchar(500) NOT NULL,
  `content_json` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`content_json`)),
  `status` enum('active','draft','archived') NOT NULL DEFAULT 'active',
  `updated_by` int(11) DEFAULT NULL,
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `section_key` (`section_key`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `guidelines`
--

INSERT INTO `guidelines` (`id`, `section_key`, `title`, `description`, `content_json`, `status`, `updated_by`, `updated_at`, `created_at`) VALUES
(1, 'eligibility', 'Eligibility & Requirements', 'Minimum requirements and qualifications for prospective adoptive parents.', '[{\"heading\": \"Eligibility Criteria (Weighted Scoring)\", \"text\": \"Age (20%): Both partners must be between 25–45 years (optimal range).\\nStable Income (25%): Combined household income must meet the required threshold.\\nMarriage Duration (15%): Minimum 3 years of marriage.\\nHealth Status (20%): No serious chronic medical conditions.\\nResidential Stability (10%): Living at current address for 2+ years.\\nCriminal Record (10%): No criminal history for either partner.\\n\\nThreshold for approval: 75% or higher.\"}, {\"heading\": \"Disqualifications\", \"text\": \"History of domestic violence.\\nSubstance abuse issues.\\nFalse documentation or fraud.\\nChild abuse / neglect records.\"}]', 'active', NULL, '2026-02-04 13:14:15', '2026-02-04 13:14:15'),
(2, 'application', 'Application Process', 'Step-by-step guide to the adoption application and approval process.', '[{\"heading\": \"Step 1: Initial Inquiry & Orientation\", \"text\": \"Attend the orientation session.\\nSubmit the initial inquiry form.\\nSchedule the first consultation.\"}, {\"heading\": \"Step 2: Submit Documents\", \"text\": \"Complete the application.\\nSubmit required documents.\\nPay the application fee (if applicable).\"}, {\"heading\": \"Step 3: Home Study Process\", \"text\": \"Home visits by a social worker.\\nInterviews with household members.\\nBackground checks and references.\"}, {\"heading\": \"Step 4: Matching & Placement\", \"text\": \"Review available child profiles.\\nAttend meetings as scheduled.\\nPlacement decision is made based on best interests of the child.\"}]', 'active', NULL, '2026-02-04 13:14:15', '2026-02-04 13:14:15'),
(3, 'legal', 'Legal Procedures', 'Legal requirements and court procedures for adoption finalization.', '[{\"heading\": \"Legal Requirements\", \"text\": \"Applicants must provide legal identity documents.\\nConsent must be properly recorded as required by law.\\nAll court-required forms must be completed accurately.\"}, {\"heading\": \"Court Process\", \"text\": \"File adoption petition.\\nCourt hearing will be scheduled.\\nCourt issues final adoption decree upon approval.\"}, {\"heading\": \"Post-Adoption Laws\", \"text\": \"Obtain updated birth certificate (if applicable).\\nFollow reporting requirements (if any).\\nMaintain legal records for future reference.\"}]', 'active', NULL, '2026-02-04 13:14:15', '2026-02-04 13:14:15'),
(4, 'child_welfare', 'Child Welfare', 'Policies ensuring the safety, rights, and wellbeing of children.', '[{\"heading\": \"Child Rights\", \"text\": \"Every child has the right to safety and dignity.\\nThe child’s best interest is the primary priority.\\nPrivacy and confidentiality must be protected.\"}, {\"heading\": \"Matching Process\", \"text\": \"Matching is based on child needs and family suitability.\\nMedical and emotional readiness are considered.\\nFinal approval is required before placement.\"}, {\"heading\": \"Post-Placement Support\", \"text\": \"Follow-up home visits.\\nSupport and counselling services.\\nProgress reports during the supervision period.\"}]', 'active', NULL, '2026-02-04 13:14:15', '2026-02-04 13:14:15'),
(5, 'international', 'International Adoption', 'Rules and requirements for inter-country adoption processes.', '[{\"heading\": \"International Laws\", \"text\": \"Follow all national and international adoption regulations.\\nVerify country-specific adoption requirements.\\nEnsure legal immigration compliance for the child.\"}, {\"heading\": \"Travel Procedures\", \"text\": \"Prepare travel documents in advance.\\nFollow embassy/consulate procedures.\\nKeep originals and copies of all adoption papers.\"}, {\"heading\": \"Immigration Process\", \"text\": \"Complete immigration applications as required.\\nAttend interviews if scheduled.\\nEnsure child entry and citizenship documentation is completed.\"}]', 'active', NULL, '2026-02-04 13:14:15', '2026-02-04 13:14:15');

-- --------------------------------------------------------

--
-- Table structure for table `inquiries`
--

DROP TABLE IF EXISTS `inquiries`;
CREATE TABLE IF NOT EXISTS `inquiries` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `client_name` varchar(100) DEFAULT NULL,
  `client_email` varchar(150) DEFAULT NULL,
  `subject` varchar(255) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `type` enum('general','adoption','children','technical','other') DEFAULT 'general',
  `priority` enum('low','medium','high') DEFAULT 'low',
  `status` enum('new','inprogress','resolved') DEFAULT 'new',
  `created_at` datetime DEFAULT current_timestamp(),
  `reply_message` text DEFAULT NULL,
  `replied_by` int(11) DEFAULT NULL,
  `replied_at` datetime DEFAULT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=MyISAM AUTO_INCREMENT=5 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `inquiries`
--

INSERT INTO `inquiries` (`id`, `client_name`, `client_email`, `subject`, `message`, `type`, `priority`, `status`, `created_at`, `reply_message`, `replied_by`, `replied_at`, `is_read`) VALUES
(1, 'ahamed hafeel & fathima', 'ahamedhafee@gmail.com', 'document approve', 'hi sir eanna seiring', 'adoption', 'low', 'resolved', '2026-02-26 10:02:20', '(Status updated)', NULL, '2026-02-26 12:41:29', 1),
(2, 'ahamed hafeel & fathima', 'ahamedhafee@gmail.com', 'sdfdsa', 'dsafadsfwefreawfaew', 'technical', 'low', 'resolved', '2026-02-26 10:27:58', '(Status updated)', NULL, '2026-02-26 12:41:22', 1),
(3, 'ahamed hafeel & fathima', 'ahamedhafee@gmail.com', 'assdcfdsa', 'afsdddddddddddd', 'adoption', 'low', 'resolved', '2026-02-26 12:56:24', 'sdafsdfasdf', NULL, '2026-02-26 17:19:29', 0),
(4, 'ahamed hafeel & fathima', 'ahamedhafee@gmail.com', 'sfadddddddddd', 'The automobile industry considered as one of the major contributing industries for world’s economic and technology development. Specially American, German, European and Japanese companies pioneered for the automobile revolution of the world by introducing innovative engineering technologies and methodologies for automobile manufacturing.', 'other', 'low', 'resolved', '2026-02-26 12:59:37', 'dfadsfasd', NULL, '2026-02-26 17:55:38', 0);

-- --------------------------------------------------------

--
-- Table structure for table `institutes`
--

DROP TABLE IF EXISTS `institutes`;
CREATE TABLE IF NOT EXISTS `institutes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `institute_code` varchar(20) DEFAULT NULL,
  `name` varchar(150) NOT NULL,
  `address` varchar(255) DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `contact_person` varchar(120) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `email` varchar(120) DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `institute_code` (`institute_code`)
) ENGINE=MyISAM AUTO_INCREMENT=2 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `institutes`
--

INSERT INTO `institutes` (`id`, `institute_code`, `name`, `address`, `city`, `contact_person`, `phone`, `email`, `status`, `created_at`, `updated_at`) VALUES
(1, 'INS-2026-001', 'Nitro foundation', 'main street', 'kinniya', 'jawfar Ahamed ahamed hafeel', '0757005600', 'ahamedhafeel29@gmail.com', 'active', '2026-02-26 11:27:47', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `officers`
--

DROP TABLE IF EXISTS `officers`;
CREATE TABLE IF NOT EXISTS `officers` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `email` varchar(255) NOT NULL,
  `full_name` varchar(255) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `role` enum('admin','chief') NOT NULL DEFAULT 'admin',
  `status` enum('active','suspended') NOT NULL DEFAULT 'active',
  `created_by` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `last_login` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `officers`
--

INSERT INTO `officers` (`id`, `email`, `full_name`, `password_hash`, `role`, `status`, `created_by`, `created_at`, `last_login`) VALUES
(2, 'ahmdhfl2023@gmail.com', 'System Admin', '$2y$10$qCEuAIAKDyWzCZ11tyI4o.U0PoCVt.7t9t4zyj3Hn5w6w9/Xfdt.S', 'admin', 'active', NULL, '2026-02-01 20:08:35', '2026-02-26 12:57:09'),
(3, 'Chief@gmail.com', 'chief Officer', '$2y$10$KQl1uH0vJbzDHwvdvaHGnuZz1IHAT7wYUqqUPYFimS1SiRX3xKwtG', 'chief', 'active', NULL, '2026-02-01 20:08:35', '2026-02-26 11:25:22');

-- --------------------------------------------------------

--
-- Table structure for table `required_documents`
--

DROP TABLE IF EXISTS `required_documents`;
CREATE TABLE IF NOT EXISTS `required_documents` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `requirement_name` varchar(255) NOT NULL,
  `category` enum('identity','legal','medical','financial','home-study','employment','reference','other') NOT NULL,
  `description` text DEFAULT NULL,
  `is_required` tinyint(1) NOT NULL DEFAULT 1,
  `max_files` int(11) NOT NULL DEFAULT 1,
  `max_size_mb` int(11) NOT NULL DEFAULT 10,
  `allowed_formats` varchar(255) DEFAULT 'pdf,jpg,jpeg,png',
  `required_for` enum('single','couple','both') DEFAULT 'both',
  `sort_order` int(11) DEFAULT 0,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT NULL ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_req_name_cat` (`requirement_name`,`category`)
) ENGINE=MyISAM AUTO_INCREMENT=4 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `required_documents`
--

INSERT INTO `required_documents` (`id`, `requirement_name`, `category`, `description`, `is_required`, `max_files`, `max_size_mb`, `allowed_formats`, `required_for`, `sort_order`, `is_active`, `created_at`, `updated_at`) VALUES
(2, 'NIC', 'identity', '', 1, 1, 10, 'pdf,jpg,jpeg,png', 'both', 1, 1, '2026-02-08 08:35:37', '2026-02-26 11:26:51'),
(3, 'Marriage certificate', 'legal', '', 1, 1, 10, 'pdf,jpg,jpeg,png', 'both', 2, 1, '2026-02-08 14:11:28', '2026-02-08 18:10:44');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
CREATE TABLE IF NOT EXISTS `users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `email` varchar(255) NOT NULL,
  `phone` varchar(20) DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `registration_id` varchar(50) NOT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `last_login` datetime DEFAULT NULL,
  `status` enum('active','pending','suspended') DEFAULT 'pending',
  `remember_token_hash` varchar(64) DEFAULT NULL,
  `remember_token_expiry` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `registration_id` (`registration_id`)
) ENGINE=MyISAM AUTO_INCREMENT=8 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `email`, `phone`, `password`, `registration_id`, `created_at`, `last_login`, `status`, `remember_token_hash`, `remember_token_expiry`) VALUES
(1, 'ahamedhafeel29@gmail.com', '0757005600', '$2y$10$5meMhLad0iVeX3d/KbVvMuIme/qTElRJWz34gnVDGsN045gF5KzIi', 'FB-2026-202894', '2026-01-24 11:47:51', '2026-02-26 08:19:59', 'active', NULL, NULL),
(2, 'hafeel@gmail.com', NULL, '$2y$10$4n.F5Irgj89WR7ZFghJJyObYD82Xwgo3OVKMHmJ4uEey9M90bBCfO', 'FB-2026-162132', '2026-01-25 18:49:00', '2026-01-25 18:49:54', 'active', NULL, NULL),
(3, 'ahmdhfl2023@gmail.com', NULL, '$2y$10$9nqgPRExy0KyoWFrc3GEg.BjG7AAWZoOQQzXVWCRQexxSbGOmFgXO', 'FB-2026-685705', '2026-02-07 22:12:24', NULL, 'active', NULL, NULL),
(4, 'ahamed@gmail.com', NULL, '$2y$10$SvMIJM3sskXHirrn1ckRjOYwYFngbSgJm2FpbdxuJszIrHhFs18Ve', 'FB-2026-893770', '2026-02-08 05:11:04', '2026-02-08 15:44:26', 'active', NULL, NULL),
(5, 'haf@gmail.com', NULL, '$2y$10$05PyK7DlnSh61mq/VPdyp.ShPgsQa/fIsdrVBUT4UC4Sd3.crc8z6', 'FB-2026-629710', '2026-02-08 09:22:14', '2026-02-08 21:38:56', 'active', NULL, NULL),
(6, 'mufthi@gmail.com', NULL, '$2y$10$1eGgXIT1zk6vDrgqurjevOMBDJoJdR/8Fe8udzdcfy0biU9GSuQ.W', 'FB-2026-395821', '2026-02-09 09:19:00', NULL, 'active', NULL, NULL),
(7, 'ahamedhafee@gmail.com', NULL, '$2y$10$8q0fEE9KIx3FOf2xMbYSkuuRs0Xfdl5dwhHD85NWB2NPdC40PwTmq', 'FB-2026-370559', '2026-02-09 09:58:11', '2026-02-26 13:56:29', 'active', NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `user_activities`
--

DROP TABLE IF EXISTS `user_activities`;
CREATE TABLE IF NOT EXISTS `user_activities` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `activity_type` varchar(50) NOT NULL,
  `title` varchar(255) NOT NULL,
  `message` text NOT NULL,
  `is_read` tinyint(1) DEFAULT 0,
  `created_at` datetime DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `user_id` (`user_id`)
) ENGINE=MyISAM AUTO_INCREMENT=5 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `user_activities`
--

INSERT INTO `user_activities` (`id`, `user_id`, `activity_type`, `title`, `message`, `is_read`, `created_at`) VALUES
(1, 1, 'info', 'New Children Available', '3 new children profiles added to the system', 0, '2026-01-24 20:40:34'),
(2, 1, 'success', 'Document Review', 'Your NIC documents have been verified and approved', 0, '2026-01-24 20:40:34'),
(3, 1, 'appointment', 'Appointment Scheduled', 'Home visit scheduled for December 5, 2023', 0, '2026-01-24 20:40:34'),
(4, 1, 'profile', 'Profile Updated', 'You updated your contact information', 0, '2026-01-24 20:40:34');

-- --------------------------------------------------------

--
-- Table structure for table `user_votes`
--

DROP TABLE IF EXISTS `user_votes`;
CREATE TABLE IF NOT EXISTS `user_votes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `child_id` int(11) NOT NULL,
  `vote_date` datetime DEFAULT current_timestamp(),
  `status` enum('active','withdrawn','processed') DEFAULT 'active',
  PRIMARY KEY (`id`),
  UNIQUE KEY `unique_user_vote_user` (`user_id`),
  UNIQUE KEY `unique_active_vote` (`user_id`,`status`),
  KEY `child_id` (`child_id`)
) ENGINE=MyISAM AUTO_INCREMENT=4 DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Dumping data for table `user_votes`
--

INSERT INTO `user_votes` (`id`, `user_id`, `child_id`, `vote_date`, `status`) VALUES
(1, 5, 6, '2026-02-08 13:49:36', 'active'),
(2, 4, 6, '2026-02-08 15:44:39', 'active'),
(3, 7, 7, '2026-02-26 09:41:38', 'processed');
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
