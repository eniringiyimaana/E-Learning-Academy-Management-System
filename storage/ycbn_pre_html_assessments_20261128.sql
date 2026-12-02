/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19-11.4.10-MariaDB, for Win64 (AMD64)
--
-- Host: 127.0.0.1    Database: ycbn_career_academy
-- ------------------------------------------------------
-- Server version	11.4.10-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Table structure for table `academy_settings`
--

DROP TABLE IF EXISTS `academy_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `academy_settings` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `key` varchar(100) NOT NULL,
  `value` text DEFAULT NULL,
  `group` varchar(60) NOT NULL DEFAULT 'general',
  `type` varchar(30) NOT NULL DEFAULT 'text',
  `label` varchar(150) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `key` (`key`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `academy_settings`
--

LOCK TABLES `academy_settings` WRITE;
/*!40000 ALTER TABLE `academy_settings` DISABLE KEYS */;
INSERT INTO `academy_settings` VALUES
(1,'site_name','YCBN Career & Leadership Academy','general','text','Academy name','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(2,'site_tagline','Build your skills 路 Explore your future 路 Lead with confidence','general','text','Tagline','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(3,'site_email','info@ycbn.org','general','email','Contact email','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(4,'site_phone','+256 756 173 796 / +256 760 315 494','general','text','Contact phone','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(5,'site_address','Kampala, Uganda','general','text','Physical address','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(6,'about_text','Youth Capacity Building Network (YCBN) is a youth-led development organisation working with communities across Uganda to advance sustainable Water, Sanitation and Hygiene (WASH) and youth empowerment through innovation and skills development.','general','textarea','About text','2026-11-25 10:14:57','2026-11-25 17:41:56'),
(7,'currency','UGX','finance','text','Currency code','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(8,'payment_instructions','Pay by Airtel Money Pay: dial *185*9#, choose Pay / Merchant Payment, enter Merchant ID 7254276, confirm the account name Youth Capacity Building Network, enter the amount shown on the programme page and complete with your PIN. Then send your full name and payment confirmation to info@ycbn.org or WhatsApp +256 760 315 494.','finance','textarea','Payment instructions','2026-11-25 10:14:57','2026-11-25 10:58:12'),
(9,'certificate_signatory','YCBN Academy Team','certificates','text','Authorised signatory','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(10,'certificate_second_signatory','Youth Capacity Building Network','certificates','text','Second signatory','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(11,'facebook_url','https://www.facebook.com/profile.php?id=61579627535321','social','text','Facebook URL','2026-11-25 10:14:57','2026-11-25 10:22:53'),
(12,'twitter_url','#','social','text','Twitter URL','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(13,'linkedin_url','https://www.linkedin.com/company/tiny-bit-wiser/','social','text','LinkedIn URL','2026-11-25 10:14:57','2026-11-25 10:22:53'),
(14,'instagram_url','https://www.instagram.com/youthcapacitybuildingnetwork','social','text','Instagram URL','2026-11-25 10:22:53','2026-11-25 10:22:53');
/*!40000 ALTER TABLE `academy_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `activity_logs`
--

DROP TABLE IF EXISTS `activity_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `activity_logs` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned DEFAULT NULL,
  `action` varchar(100) NOT NULL,
  `module` varchar(60) NOT NULL,
  `description` text DEFAULT NULL,
  `severity` enum('info','warning','error') NOT NULL DEFAULT 'info',
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_logs_created` (`created_at`),
  KEY `idx_logs_user` (`user_id`),
  KEY `idx_logs_module_created` (`module`,`created_at`),
  CONSTRAINT `fk_log_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=1204 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `activity_logs`
--

LOCK TABLES `activity_logs` WRITE;
/*!40000 ALTER TABLE `activity_logs` DISABLE KEYS */;
INSERT INTO `activity_logs` VALUES
(1,1,'install','system','Academy portal installed with demonstration data.','info',NULL,NULL,'2026-11-25 10:14:57'),
(2,2,'verify','payments','Payment PAY-2026-000011 is awaiting verification.','warning',NULL,NULL,'2026-11-25 10:14:57'),
(3,3,'create','assignments','Created the Career direction reflection assignment.','info',NULL,NULL,'2026-11-25 10:14:57'),
(4,4,'grade','assignments','Graded a leadership scenario submission for student 6.','info',NULL,NULL,'2026-11-25 10:14:57'),
(5,NULL,'register','auth','New student registered: test.student.1ad88f@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:14:59'),
(6,24,'login','auth','User logged in: test.student.1ad88f@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:14:59'),
(7,24,'logout','auth','User logged out','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:14:59'),
(8,24,'login','auth','User logged in: test.student.1ad88f@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:14:59'),
(9,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:14:59'),
(10,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:14:59'),
(11,3,'update','profile','Instructor updated own profile','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:14:59'),
(12,3,'update','profile','Instructor updated own profile','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:00'),
(13,3,'update','profile','Instructor updated own profile','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:00'),
(14,1,'create','categories','Created categories #10','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:00'),
(15,1,'create','users','Created users #25','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:00'),
(16,NULL,'login','auth','User logged in: test.instructor.1ad88f@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:00'),
(17,1,'delete','users','Deleted users #25','warning','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:01'),
(18,24,'enroll','courses','Student enrolled in course #1','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:01'),
(19,24,'submit','payments','Payment reference SMOKE-BDD427E5 submitted','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:01'),
(20,1,'verify','payments','Verified payment SMOKE-BDD427E5','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:01'),
(21,24,'download','messages','Downloaded attachment from message #6','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:01'),
(22,1,'download','messages','Downloaded attachment from message #6','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:01'),
(23,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:02'),
(24,3,'download','messages','Downloaded attachment from message #7','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:02'),
(25,24,'complete','courses','Student completed enrollment #12','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:04'),
(26,3,'grade','exams','Graded exam answer #14','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:04'),
(27,1,'export','reports','CSV report: enrollment','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:04'),
(28,1,'export','reports','PDF report: revenue','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:04'),
(29,1,'export','reports','PDF report: enrollment','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:04'),
(30,24,'download','certificates','Certificate YCBN-CERT-2026-0003 downloaded','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:04'),
(31,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:05'),
(32,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:06'),
(33,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:06'),
(34,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:09'),
(35,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:09'),
(36,3,'create','classroom','Scheduled live class: Automated classroom check','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:09'),
(37,8,'login','auth','User logged in: emmanuel.t@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:10'),
(38,3,'update','classroom','Edited classroom session: Edited classroom check','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:10'),
(39,3,'delete','classroom','Deleted classroom session #2','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:10'),
(40,NULL,'register','auth','New student registered: admission.test.1795590911@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:11'),
(41,26,'login','auth','User logged in: admission.test.1795590911@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:11'),
(42,26,'enroll','courses','Student enrolled in course #1','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:12'),
(43,26,'download','admissions','Admission letter YCBN-ADM-2026-0013 downloaded','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:12'),
(44,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:13'),
(45,NULL,'register','auth','New student registered: access.test.65103e24@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:14'),
(46,27,'login','auth','User logged in: access.test.65103e24@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:14'),
(47,27,'logout','auth','User logged out','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:14'),
(48,27,'login','auth','User logged in: access.test.65103e24@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:14'),
(49,27,'logout','auth','User logged out','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:14'),
(50,NULL,'password_reset_request','auth','Password reset link created for user #27','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:15'),
(51,NULL,'password_reset','auth','Password reset completed for user #27','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:15'),
(52,27,'login','auth','User logged in: access.test.65103e24@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:15'),
(53,27,'logout','auth','User logged out','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:15'),
(54,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:15'),
(55,1,'update','users','Updated users #27','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:16'),
(56,27,'login','auth','User logged in: access.test.65103e24@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:16'),
(57,27,'logout','auth','User logged out','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:16'),
(58,1,'password_reset_request','auth','Password reset link created for user #27','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:16'),
(59,NULL,'password_reset','auth','Password reset completed for user #27','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:16'),
(60,27,'login','auth','User logged in: access.test.65103e24@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:16'),
(61,27,'logout','auth','User logged out','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:16'),
(62,1,'update','users','Cleared failed-login lock for user #27','warning','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:17'),
(63,27,'login','auth','User logged in: access.test.65103e24@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:18'),
(64,NULL,'register','auth','New student registered: concurrent.student.9d0c3cb2.2@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:19'),
(65,28,'login','auth','User logged in: concurrent.student.9d0c3cb2.2@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:19'),
(66,NULL,'register','auth','New student registered: concurrent.student.9d0c3cb2.10@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:20'),
(67,29,'login','auth','User logged in: concurrent.student.9d0c3cb2.10@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:20'),
(68,NULL,'register','auth','New student registered: concurrent.student.9d0c3cb2.4@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:20'),
(69,30,'login','auth','User logged in: concurrent.student.9d0c3cb2.4@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:20'),
(70,NULL,'register','auth','New student registered: concurrent.student.9d0c3cb2.17@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:20'),
(71,31,'login','auth','User logged in: concurrent.student.9d0c3cb2.17@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:20'),
(72,NULL,'register','auth','New student registered: concurrent.student.9d0c3cb2.0@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:20'),
(73,32,'login','auth','User logged in: concurrent.student.9d0c3cb2.0@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:20'),
(74,NULL,'register','auth','New student registered: concurrent.student.9d0c3cb2.3@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:20'),
(75,33,'login','auth','User logged in: concurrent.student.9d0c3cb2.3@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:20'),
(76,NULL,'register','auth','New student registered: concurrent.student.9d0c3cb2.11@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:20'),
(77,34,'login','auth','User logged in: concurrent.student.9d0c3cb2.11@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:20'),
(78,NULL,'register','auth','New student registered: concurrent.student.9d0c3cb2.7@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:20'),
(79,35,'login','auth','User logged in: concurrent.student.9d0c3cb2.7@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:20'),
(80,NULL,'register','auth','New student registered: concurrent.student.9d0c3cb2.14@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:20'),
(81,36,'login','auth','User logged in: concurrent.student.9d0c3cb2.14@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:20'),
(82,NULL,'register','auth','New student registered: concurrent.student.9d0c3cb2.5@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:20'),
(83,37,'login','auth','User logged in: concurrent.student.9d0c3cb2.5@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:20'),
(84,NULL,'register','auth','New student registered: concurrent.student.9d0c3cb2.12@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:21'),
(85,38,'login','auth','User logged in: concurrent.student.9d0c3cb2.12@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:21'),
(86,NULL,'register','auth','New student registered: concurrent.student.9d0c3cb2.1@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:21'),
(87,39,'login','auth','User logged in: concurrent.student.9d0c3cb2.1@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:21'),
(88,NULL,'register','auth','New student registered: concurrent.student.9d0c3cb2.9@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:21'),
(89,40,'login','auth','User logged in: concurrent.student.9d0c3cb2.9@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:21'),
(90,NULL,'register','auth','New student registered: concurrent.student.9d0c3cb2.6@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:21'),
(91,41,'login','auth','User logged in: concurrent.student.9d0c3cb2.6@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:21'),
(92,NULL,'register','auth','New student registered: concurrent.student.9d0c3cb2.16@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:21'),
(93,42,'login','auth','User logged in: concurrent.student.9d0c3cb2.16@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:21'),
(94,NULL,'register','auth','New student registered: concurrent.student.9d0c3cb2.13@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:21'),
(95,43,'login','auth','User logged in: concurrent.student.9d0c3cb2.13@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:21'),
(96,NULL,'register','auth','New student registered: concurrent.student.9d0c3cb2.15@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:21'),
(97,44,'login','auth','User logged in: concurrent.student.9d0c3cb2.15@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:21'),
(98,NULL,'register','auth','New student registered: concurrent.student.9d0c3cb2.8@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:21'),
(99,45,'login','auth','User logged in: concurrent.student.9d0c3cb2.8@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:21'),
(100,NULL,'register','auth','New student registered: concurrent.student.9d0c3cb2.18@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:21'),
(101,46,'login','auth','User logged in: concurrent.student.9d0c3cb2.18@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:21'),
(102,NULL,'register','auth','New student registered: concurrent.student.9d0c3cb2.19@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:22'),
(103,47,'login','auth','User logged in: concurrent.student.9d0c3cb2.19@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:22'),
(104,39,'login','auth','User logged in: concurrent.student.9d0c3cb2.1@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:23'),
(105,28,'login','auth','User logged in: concurrent.student.9d0c3cb2.2@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:23'),
(106,32,'login','auth','User logged in: concurrent.student.9d0c3cb2.0@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:23'),
(107,30,'login','auth','User logged in: concurrent.student.9d0c3cb2.4@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:23'),
(108,33,'login','auth','User logged in: concurrent.student.9d0c3cb2.3@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:23'),
(109,35,'login','auth','User logged in: concurrent.student.9d0c3cb2.7@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:23'),
(110,37,'login','auth','User logged in: concurrent.student.9d0c3cb2.5@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:24'),
(111,41,'login','auth','User logged in: concurrent.student.9d0c3cb2.6@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:24'),
(112,45,'login','auth','User logged in: concurrent.student.9d0c3cb2.8@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:24'),
(113,40,'login','auth','User logged in: concurrent.student.9d0c3cb2.9@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:24'),
(114,29,'login','auth','User logged in: concurrent.student.9d0c3cb2.10@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:24'),
(115,34,'login','auth','User logged in: concurrent.student.9d0c3cb2.11@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:24'),
(116,38,'login','auth','User logged in: concurrent.student.9d0c3cb2.12@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:24'),
(117,43,'login','auth','User logged in: concurrent.student.9d0c3cb2.13@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:24'),
(118,36,'login','auth','User logged in: concurrent.student.9d0c3cb2.14@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:24'),
(119,44,'login','auth','User logged in: concurrent.student.9d0c3cb2.15@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:24'),
(120,42,'login','auth','User logged in: concurrent.student.9d0c3cb2.16@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:25'),
(121,31,'login','auth','User logged in: concurrent.student.9d0c3cb2.17@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:25'),
(122,46,'login','auth','User logged in: concurrent.student.9d0c3cb2.18@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:25'),
(123,47,'login','auth','User logged in: concurrent.student.9d0c3cb2.19@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:25'),
(124,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:15:25'),
(125,1,'logout','auth','User logged out','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-25 10:23:14'),
(126,NULL,'register','auth','New student registered: test.student.582f0e@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:23:20'),
(127,48,'login','auth','User logged in: test.student.582f0e@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:23:20'),
(128,48,'logout','auth','User logged out','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:23:20'),
(129,48,'login','auth','User logged in: test.student.582f0e@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:23:21'),
(130,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:23:21'),
(131,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:23:21'),
(132,3,'update','profile','Instructor updated own profile','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:23:21'),
(133,3,'update','profile','Instructor updated own profile','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:23:22'),
(134,3,'update','profile','Instructor updated own profile','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:23:22'),
(135,1,'create','users','Created users #49','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:23:22'),
(136,NULL,'login','auth','User logged in: test.instructor.582f0e@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:23:22'),
(137,1,'delete','users','Deleted users #49','warning','127.0.0.1','Python-urllib/3.13','2026-11-25 10:23:23'),
(138,48,'enroll','courses','Student enrolled in course #1','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:23:23'),
(139,48,'submit','payments','Payment reference SMOKE-607BC8E6 submitted','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:23:23'),
(140,1,'verify','payments','Verified payment SMOKE-607BC8E6','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:23:23'),
(141,48,'download','messages','Downloaded attachment from message #8','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:23:23'),
(142,1,'download','messages','Downloaded attachment from message #8','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:23:23'),
(143,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:23:24'),
(144,3,'download','messages','Downloaded attachment from message #9','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:23:24'),
(145,48,'complete','courses','Student completed enrollment #15','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:23:26'),
(146,3,'grade','exams','Graded exam answer #19','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:23:26'),
(147,1,'export','reports','CSV report: enrollment','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:23:26'),
(148,1,'export','reports','PDF report: revenue','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:23:26'),
(149,1,'export','reports','PDF report: enrollment','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:23:26'),
(150,48,'download','certificates','Certificate YCBN-CERT-2026-0004 downloaded','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:23:26'),
(151,NULL,'register','auth','New student registered: test.student.ac2753@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:30:45'),
(152,50,'login','auth','User logged in: test.student.ac2753@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:30:45'),
(153,50,'logout','auth','User logged out','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:30:45'),
(154,50,'login','auth','User logged in: test.student.ac2753@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:30:45'),
(155,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:30:46'),
(156,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:30:46'),
(157,3,'update','profile','Instructor updated own profile','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:30:46'),
(158,3,'update','profile','Instructor updated own profile','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:30:46'),
(159,3,'update','profile','Instructor updated own profile','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:30:47'),
(160,1,'create','users','Created users #51','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:30:47'),
(161,NULL,'login','auth','User logged in: test.instructor.ac2753@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:30:47'),
(162,1,'delete','users','Deleted users #51','warning','127.0.0.1','Python-urllib/3.13','2026-11-25 10:30:47'),
(163,50,'enroll','courses','Student enrolled in course #1','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:30:47'),
(164,50,'submit','payments','Payment reference SMOKE-C99D0E9C submitted','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:30:48'),
(165,1,'verify','payments','Verified payment SMOKE-C99D0E9C','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:30:48'),
(166,50,'download','messages','Downloaded attachment from message #10','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:30:48'),
(167,1,'download','messages','Downloaded attachment from message #10','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:30:48'),
(168,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:30:48'),
(169,3,'download','messages','Downloaded attachment from message #11','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:30:49'),
(170,50,'complete','courses','Student completed enrollment #16','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:30:51'),
(171,3,'grade','exams','Graded exam answer #24','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:30:52'),
(172,1,'export','reports','CSV report: enrollment','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:30:52'),
(173,1,'export','reports','PDF report: revenue','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:30:52'),
(174,1,'export','reports','PDF report: enrollment','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:30:52'),
(175,50,'download','certificates','Certificate YCBN-CERT-2026-0005 downloaded','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:30:52'),
(176,NULL,'register','auth','New student registered: test.student.d27489@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:46:12'),
(177,52,'login','auth','User logged in: test.student.d27489@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:46:12'),
(178,52,'logout','auth','User logged out','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:46:12'),
(179,52,'login','auth','User logged in: test.student.d27489@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:46:12'),
(180,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:46:12'),
(181,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:46:13'),
(182,3,'update','profile','Instructor updated own profile','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:46:13'),
(183,3,'update','profile','Instructor updated own profile','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:46:13'),
(184,3,'update','profile','Instructor updated own profile','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:46:13'),
(185,1,'create','users','Created users #53','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:46:14'),
(186,NULL,'login','auth','User logged in: test.instructor.d27489@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:46:14'),
(187,1,'delete','users','Deleted users #53','warning','127.0.0.1','Python-urllib/3.13','2026-11-25 10:46:14'),
(188,52,'enroll','courses','Student enrolled in course #1','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:46:14'),
(189,52,'submit','payments','Payment reference SMOKE-AF4A5F4B submitted','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:46:14'),
(190,1,'verify','payments','Verified payment SMOKE-AF4A5F4B','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:46:14'),
(191,52,'download','messages','Downloaded attachment from message #12','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:46:15'),
(192,1,'download','messages','Downloaded attachment from message #12','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:46:15'),
(193,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:46:15'),
(194,3,'download','messages','Downloaded attachment from message #13','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:46:15'),
(195,52,'complete','courses','Student completed enrollment #17','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:46:18'),
(196,3,'grade','exams','Graded exam answer #29','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:46:18'),
(197,1,'export','reports','CSV report: enrollment','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:46:18'),
(198,1,'export','reports','PDF report: revenue','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:46:18'),
(199,1,'export','reports','PDF report: enrollment','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:46:18'),
(200,52,'download','certificates','Certificate YCBN-CERT-2026-0006 downloaded','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:46:18'),
(201,NULL,'register','auth','New student registered: test.student.ffaed6@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:51:44'),
(202,54,'login','auth','User logged in: test.student.ffaed6@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:51:44'),
(203,54,'logout','auth','User logged out','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:51:44'),
(204,54,'login','auth','User logged in: test.student.ffaed6@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:51:44'),
(205,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:51:45'),
(206,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:51:45'),
(207,3,'update','profile','Instructor updated own profile','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:51:45'),
(208,3,'update','profile','Instructor updated own profile','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:51:45'),
(209,3,'update','profile','Instructor updated own profile','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:51:45'),
(210,1,'create','users','Created users #55','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:51:46'),
(211,NULL,'login','auth','User logged in: test.instructor.ffaed6@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:51:46'),
(212,1,'delete','users','Deleted users #55','warning','127.0.0.1','Python-urllib/3.13','2026-11-25 10:51:46'),
(213,54,'enroll','courses','Student enrolled in course #1','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:51:46'),
(214,54,'submit','payments','Payment reference SMOKE-B6C8AFCD submitted','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:51:46'),
(215,1,'verify','payments','Verified payment SMOKE-B6C8AFCD','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:51:46'),
(216,54,'download','messages','Downloaded attachment from message #14','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:51:47'),
(217,1,'download','messages','Downloaded attachment from message #14','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:51:47'),
(218,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:51:47'),
(219,3,'download','messages','Downloaded attachment from message #15','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:51:47'),
(220,54,'complete','courses','Student completed enrollment #18','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:51:50'),
(221,3,'grade','exams','Graded exam answer #34','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:51:50'),
(222,1,'export','reports','CSV report: enrollment','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:51:50'),
(223,1,'export','reports','PDF report: revenue','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:51:50'),
(224,1,'export','reports','PDF report: enrollment','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:51:50'),
(225,54,'download','certificates','Certificate YCBN-CERT-2026-0007 downloaded','info','127.0.0.1','Python-urllib/3.13','2026-11-25 10:51:50'),
(226,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-25 10:57:46'),
(227,3,'logout','auth','User logged out','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-25 11:00:33'),
(228,NULL,'register','auth','New student registered: test.student.e574b0@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:26'),
(229,56,'login','auth','User logged in: test.student.e574b0@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:26'),
(230,56,'logout','auth','User logged out','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:26'),
(231,56,'login','auth','User logged in: test.student.e574b0@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:26'),
(232,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:26'),
(233,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:27'),
(234,3,'update','profile','Instructor updated own profile','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:27'),
(235,3,'update','profile','Instructor updated own profile','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:27'),
(236,3,'update','profile','Instructor updated own profile','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:27'),
(237,1,'create','users','Created users #57','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:28'),
(238,NULL,'login','auth','User logged in: test.instructor.e574b0@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:28'),
(239,1,'delete','users','Deleted users #57','warning','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:28'),
(240,56,'enroll','courses','Student enrolled in course #1','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:28'),
(241,56,'submit','payments','Payment reference SMOKE-E3C3A3C4 submitted','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:28'),
(242,1,'verify','payments','Verified payment SMOKE-E3C3A3C4','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:29'),
(243,56,'download','messages','Downloaded attachment from message #16','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:29'),
(244,1,'download','messages','Downloaded attachment from message #16','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:29'),
(245,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:29'),
(246,3,'download','messages','Downloaded attachment from message #17','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:30'),
(247,56,'complete','courses','Student completed enrollment #19','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:33'),
(248,3,'grade','exams','Graded exam answer #39','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:33'),
(249,1,'export','reports','CSV report: enrollment','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:33'),
(250,1,'export','reports','PDF report: revenue','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:33'),
(251,1,'export','reports','PDF report: enrollment','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:33'),
(252,56,'download','certificates','Certificate YCBN-CERT-2026-0008 downloaded','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:34'),
(253,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:35'),
(254,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:35'),
(255,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:35'),
(256,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:39'),
(257,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:39'),
(258,3,'create','classroom','Scheduled live class: Automated classroom check','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:39'),
(259,8,'login','auth','User logged in: emmanuel.t@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:40'),
(260,3,'update','classroom','Edited classroom session: Edited classroom check','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:41'),
(261,3,'delete','classroom','Deleted classroom session #3','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:41'),
(262,NULL,'register','auth','New student registered: admission.test.1795593762@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:42'),
(263,58,'login','auth','User logged in: admission.test.1795593762@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:42'),
(264,58,'enroll','courses','Student enrolled in course #1','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:43'),
(265,58,'download','admissions','Admission letter YCBN-ADM-2026-0019 downloaded','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:43'),
(266,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:44'),
(267,NULL,'register','auth','New student registered: access.test.5284d4aa@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:45'),
(268,59,'login','auth','User logged in: access.test.5284d4aa@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:45'),
(269,59,'logout','auth','User logged out','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:45'),
(270,59,'login','auth','User logged in: access.test.5284d4aa@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:45'),
(271,59,'logout','auth','User logged out','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:46'),
(272,NULL,'password_reset_request','auth','Password reset link created for user #59','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:46'),
(273,NULL,'password_reset','auth','Password reset completed for user #59','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:46'),
(274,59,'login','auth','User logged in: access.test.5284d4aa@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:46'),
(275,59,'logout','auth','User logged out','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:47'),
(276,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:47'),
(277,1,'update','users','Updated users #59','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:47'),
(278,59,'login','auth','User logged in: access.test.5284d4aa@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:47'),
(279,59,'logout','auth','User logged out','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:47'),
(280,1,'password_reset_request','auth','Password reset link created for user #59','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:47'),
(281,NULL,'password_reset','auth','Password reset completed for user #59','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:48'),
(282,59,'login','auth','User logged in: access.test.5284d4aa@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:48'),
(283,59,'logout','auth','User logged out','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:48'),
(284,1,'update','users','Cleared failed-login lock for user #59','warning','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:49'),
(285,59,'login','auth','User logged in: access.test.5284d4aa@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:49'),
(286,NULL,'register','auth','New student registered: concurrent.student.214cef61.6@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:51'),
(287,60,'login','auth','User logged in: concurrent.student.214cef61.6@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:51'),
(288,NULL,'register','auth','New student registered: concurrent.student.214cef61.4@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:51'),
(289,61,'login','auth','User logged in: concurrent.student.214cef61.4@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:51'),
(290,NULL,'register','auth','New student registered: concurrent.student.214cef61.11@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:51'),
(291,62,'login','auth','User logged in: concurrent.student.214cef61.11@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:51'),
(292,NULL,'register','auth','New student registered: concurrent.student.214cef61.9@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:51'),
(293,63,'login','auth','User logged in: concurrent.student.214cef61.9@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:51'),
(294,NULL,'register','auth','New student registered: concurrent.student.214cef61.10@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:51'),
(295,64,'login','auth','User logged in: concurrent.student.214cef61.10@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:51'),
(296,NULL,'register','auth','New student registered: concurrent.student.214cef61.7@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:51'),
(297,65,'login','auth','User logged in: concurrent.student.214cef61.7@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:51'),
(298,NULL,'register','auth','New student registered: concurrent.student.214cef61.0@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:52'),
(299,66,'login','auth','User logged in: concurrent.student.214cef61.0@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:52'),
(300,NULL,'register','auth','New student registered: concurrent.student.214cef61.12@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:52'),
(301,67,'login','auth','User logged in: concurrent.student.214cef61.12@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:52'),
(302,NULL,'register','auth','New student registered: concurrent.student.214cef61.3@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:52'),
(303,68,'login','auth','User logged in: concurrent.student.214cef61.3@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:52'),
(304,NULL,'register','auth','New student registered: concurrent.student.214cef61.1@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:52'),
(305,69,'login','auth','User logged in: concurrent.student.214cef61.1@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:52'),
(306,NULL,'register','auth','New student registered: concurrent.student.214cef61.8@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:52'),
(307,70,'login','auth','User logged in: concurrent.student.214cef61.8@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:52'),
(308,NULL,'register','auth','New student registered: concurrent.student.214cef61.2@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:52'),
(309,71,'login','auth','User logged in: concurrent.student.214cef61.2@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:52'),
(310,NULL,'register','auth','New student registered: concurrent.student.214cef61.5@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:52'),
(311,72,'login','auth','User logged in: concurrent.student.214cef61.5@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:52'),
(312,NULL,'register','auth','New student registered: concurrent.student.214cef61.14@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:52'),
(313,73,'login','auth','User logged in: concurrent.student.214cef61.14@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:52'),
(314,NULL,'register','auth','New student registered: concurrent.student.214cef61.13@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:52'),
(315,74,'login','auth','User logged in: concurrent.student.214cef61.13@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:52'),
(316,NULL,'register','auth','New student registered: concurrent.student.214cef61.16@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:53'),
(317,75,'login','auth','User logged in: concurrent.student.214cef61.16@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:53'),
(318,NULL,'register','auth','New student registered: concurrent.student.214cef61.17@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:53'),
(319,76,'login','auth','User logged in: concurrent.student.214cef61.17@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:53'),
(320,NULL,'register','auth','New student registered: concurrent.student.214cef61.15@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:53'),
(321,77,'login','auth','User logged in: concurrent.student.214cef61.15@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:53'),
(322,NULL,'register','auth','New student registered: concurrent.student.214cef61.18@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:53'),
(323,78,'login','auth','User logged in: concurrent.student.214cef61.18@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:53'),
(324,NULL,'register','auth','New student registered: concurrent.student.214cef61.19@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:53'),
(325,79,'login','auth','User logged in: concurrent.student.214cef61.19@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:53'),
(326,69,'login','auth','User logged in: concurrent.student.214cef61.1@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:54'),
(327,68,'login','auth','User logged in: concurrent.student.214cef61.3@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:54'),
(328,71,'login','auth','User logged in: concurrent.student.214cef61.2@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:54'),
(329,66,'login','auth','User logged in: concurrent.student.214cef61.0@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:54'),
(330,61,'login','auth','User logged in: concurrent.student.214cef61.4@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:54'),
(331,60,'login','auth','User logged in: concurrent.student.214cef61.6@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:55'),
(332,72,'login','auth','User logged in: concurrent.student.214cef61.5@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:55'),
(333,65,'login','auth','User logged in: concurrent.student.214cef61.7@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:55'),
(334,70,'login','auth','User logged in: concurrent.student.214cef61.8@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:55'),
(335,63,'login','auth','User logged in: concurrent.student.214cef61.9@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:55'),
(336,64,'login','auth','User logged in: concurrent.student.214cef61.10@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:55'),
(337,62,'login','auth','User logged in: concurrent.student.214cef61.11@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:55'),
(338,67,'login','auth','User logged in: concurrent.student.214cef61.12@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:55'),
(339,74,'login','auth','User logged in: concurrent.student.214cef61.13@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:55'),
(340,73,'login','auth','User logged in: concurrent.student.214cef61.14@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:55'),
(341,77,'login','auth','User logged in: concurrent.student.214cef61.15@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:56'),
(342,75,'login','auth','User logged in: concurrent.student.214cef61.16@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:56'),
(343,76,'login','auth','User logged in: concurrent.student.214cef61.17@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:56'),
(344,79,'login','auth','User logged in: concurrent.student.214cef61.19@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:56'),
(345,78,'login','auth','User logged in: concurrent.student.214cef61.18@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:56'),
(346,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:02:57'),
(347,NULL,'register','auth','New student registered: test.student.32297e@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:04:42'),
(348,80,'login','auth','User logged in: test.student.32297e@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:04:42'),
(349,80,'logout','auth','User logged out','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:04:42'),
(350,80,'login','auth','User logged in: test.student.32297e@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:04:43'),
(351,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:04:43'),
(352,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:04:43'),
(353,3,'update','profile','Instructor updated own profile','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:04:43'),
(354,3,'update','profile','Instructor updated own profile','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:04:44'),
(355,3,'update','profile','Instructor updated own profile','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:04:44'),
(356,1,'create','users','Created users #81','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:04:44'),
(357,NULL,'login','auth','User logged in: test.instructor.32297e@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:04:45'),
(358,1,'delete','users','Deleted users #81','warning','127.0.0.1','Python-urllib/3.13','2026-11-25 11:04:45'),
(359,80,'enroll','courses','Student enrolled in course #1','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:04:45'),
(360,80,'submit','payments','Payment reference SMOKE-9916E23E submitted','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:04:45'),
(361,1,'verify','payments','Verified payment SMOKE-9916E23E','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:04:45'),
(362,80,'download','messages','Downloaded attachment from message #18','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:04:46'),
(363,1,'download','messages','Downloaded attachment from message #18','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:04:46'),
(364,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:04:46'),
(365,3,'download','messages','Downloaded attachment from message #19','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:04:46'),
(366,80,'complete','courses','Student completed enrollment #22','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:04:49'),
(367,3,'grade','exams','Graded exam answer #44','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:04:49'),
(368,1,'export','reports','CSV report: enrollment','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:04:50'),
(369,1,'export','reports','PDF report: revenue','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:04:50'),
(370,1,'export','reports','PDF report: enrollment','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:04:50'),
(371,80,'download','certificates','Certificate YCBN-CERT-2026-0009 downloaded','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:04:50'),
(372,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-25 11:07:43'),
(373,NULL,'register','auth','New student registered: test.student.5b2162@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:07:44'),
(374,82,'login','auth','User logged in: test.student.5b2162@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:07:44'),
(375,82,'logout','auth','User logged out','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:07:44'),
(376,82,'login','auth','User logged in: test.student.5b2162@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:07:44'),
(377,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:07:44'),
(378,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:07:45'),
(379,3,'update','profile','Instructor updated own profile','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:07:45'),
(380,3,'update','profile','Instructor updated own profile','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:07:45'),
(381,3,'update','profile','Instructor updated own profile','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:07:45'),
(382,1,'create','users','Created users #83','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:07:46'),
(383,NULL,'login','auth','User logged in: test.instructor.5b2162@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:07:46'),
(384,1,'delete','users','Deleted users #83','warning','127.0.0.1','Python-urllib/3.13','2026-11-25 11:07:46'),
(385,82,'enroll','courses','Student enrolled in course #1','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:07:46'),
(386,82,'submit','payments','Payment reference SMOKE-4DA4A65A submitted','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:07:47'),
(387,1,'verify','payments','Verified payment SMOKE-4DA4A65A','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:07:47'),
(388,82,'download','messages','Downloaded attachment from message #20','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:07:47'),
(389,1,'download','messages','Downloaded attachment from message #20','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:07:47'),
(390,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:07:47'),
(391,3,'download','messages','Downloaded attachment from message #21','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:07:48'),
(392,82,'complete','courses','Student completed enrollment #23','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:07:51'),
(393,3,'grade','exams','Graded exam answer #49','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:07:51'),
(394,1,'export','reports','CSV report: enrollment','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:07:51'),
(395,1,'export','reports','PDF report: revenue','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:07:51'),
(396,1,'export','reports','PDF report: enrollment','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:07:51'),
(397,82,'download','certificates','Certificate YCBN-CERT-2026-0010 downloaded','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:07:51'),
(398,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:08:21'),
(399,3,'update','profile','Instructor updated own profile','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:08:21'),
(400,NULL,'register','auth','New student registered: test.student.48b31a@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:08:30'),
(401,84,'login','auth','User logged in: test.student.48b31a@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:08:30'),
(402,84,'logout','auth','User logged out','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:08:30'),
(403,84,'login','auth','User logged in: test.student.48b31a@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:08:30'),
(404,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:08:30'),
(405,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:08:30'),
(406,3,'update','profile','Instructor updated own profile','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:08:31'),
(407,3,'update','profile','Instructor updated own profile','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:08:31'),
(408,3,'update','profile','Instructor updated own profile','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:08:31'),
(409,1,'create','users','Created users #85','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:08:32'),
(410,NULL,'login','auth','User logged in: test.instructor.48b31a@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:08:32'),
(411,1,'delete','users','Deleted users #85','warning','127.0.0.1','Python-urllib/3.13','2026-11-25 11:08:32'),
(412,84,'enroll','courses','Student enrolled in course #1','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:08:33'),
(413,84,'submit','payments','Payment reference SMOKE-0C8C216F submitted','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:08:33'),
(414,1,'verify','payments','Verified payment SMOKE-0C8C216F','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:08:33'),
(415,84,'download','messages','Downloaded attachment from message #22','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:08:33'),
(416,1,'download','messages','Downloaded attachment from message #22','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:08:33'),
(417,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:08:34'),
(418,3,'download','messages','Downloaded attachment from message #23','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:08:34'),
(419,84,'complete','courses','Student completed enrollment #24','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:08:37'),
(420,3,'grade','exams','Graded exam answer #54','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:08:37'),
(421,1,'export','reports','CSV report: enrollment','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:08:38'),
(422,1,'export','reports','PDF report: revenue','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:08:38'),
(423,1,'export','reports','PDF report: enrollment','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:08:38'),
(424,84,'download','certificates','Certificate YCBN-CERT-2026-0011 downloaded','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:08:38'),
(425,1,'update','users','Cleared failed-login lock for user #84','warning','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-25 11:09:09'),
(426,NULL,'register','auth','New student registered: test.student.60e5b0@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:09:45'),
(427,86,'login','auth','User logged in: test.student.60e5b0@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:09:45'),
(428,86,'logout','auth','User logged out','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:09:45'),
(429,86,'login','auth','User logged in: test.student.60e5b0@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:09:45'),
(430,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:09:45'),
(431,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:09:46'),
(432,3,'update','profile','Instructor updated own profile','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:09:46'),
(433,3,'update','profile','Instructor updated own profile','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:09:46'),
(434,3,'update','profile','Instructor updated own profile','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:09:46'),
(435,1,'create','users','Created users #87','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:09:47'),
(436,NULL,'login','auth','User logged in: test.instructor.60e5b0@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:09:47'),
(437,1,'delete','users','Deleted users #87','warning','127.0.0.1','Python-urllib/3.13','2026-11-25 11:09:47'),
(438,86,'enroll','courses','Student enrolled in course #1','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:09:47'),
(439,86,'submit','payments','Payment reference SMOKE-D42A9B41 submitted','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:09:48'),
(440,1,'verify','payments','Verified payment SMOKE-D42A9B41','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:09:48'),
(441,86,'download','messages','Downloaded attachment from message #24','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:09:48'),
(442,1,'download','messages','Downloaded attachment from message #24','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:09:48'),
(443,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:09:48'),
(444,3,'download','messages','Downloaded attachment from message #25','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:09:49'),
(445,86,'complete','courses','Student completed enrollment #25','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:09:52'),
(446,3,'grade','exams','Graded exam answer #59','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:09:52'),
(447,1,'export','reports','CSV report: enrollment','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:09:52'),
(448,1,'export','reports','PDF report: revenue','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:09:52'),
(449,1,'export','reports','PDF report: enrollment','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:09:52'),
(450,86,'download','certificates','Certificate YCBN-CERT-2026-0012 downloaded','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:09:52'),
(451,NULL,'register','auth','New student registered: test.student.b63c01@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:38'),
(452,88,'login','auth','User logged in: test.student.b63c01@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:38'),
(453,88,'logout','auth','User logged out','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:39'),
(454,88,'login','auth','User logged in: test.student.b63c01@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:39'),
(455,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:39'),
(456,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:39'),
(457,3,'update','profile','Instructor updated own profile','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:39'),
(458,3,'update','profile','Instructor updated own profile','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:40'),
(459,3,'update','profile','Instructor updated own profile','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:40'),
(460,1,'create','users','Created users #89','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:40'),
(461,NULL,'login','auth','User logged in: test.instructor.b63c01@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:41'),
(462,1,'delete','users','Deleted users #89','warning','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:41'),
(463,88,'enroll','courses','Student enrolled in course #1','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:41'),
(464,88,'submit','payments','Payment reference SMOKE-ADC11167 submitted','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:41'),
(465,1,'verify','payments','Verified payment SMOKE-ADC11167','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:41'),
(466,88,'download','messages','Downloaded attachment from message #26','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:42'),
(467,1,'download','messages','Downloaded attachment from message #26','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:42'),
(468,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:42'),
(469,3,'download','messages','Downloaded attachment from message #27','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:42'),
(470,88,'complete','courses','Student completed enrollment #26','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:45'),
(471,3,'grade','exams','Graded exam answer #64','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:45'),
(472,1,'export','reports','CSV report: enrollment','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:46'),
(473,1,'export','reports','PDF report: revenue','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:46'),
(474,1,'export','reports','PDF report: enrollment','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:46'),
(475,88,'download','certificates','Certificate YCBN-CERT-2026-0013 downloaded','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:46'),
(476,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:47'),
(477,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:47'),
(478,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:47'),
(479,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:51'),
(480,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:51'),
(481,3,'create','classroom','Scheduled live class: Automated classroom check','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:52'),
(482,8,'login','auth','User logged in: emmanuel.t@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:53'),
(483,3,'update','classroom','Edited classroom session: Edited classroom check','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:53'),
(484,3,'delete','classroom','Deleted classroom session #4','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:53'),
(485,NULL,'register','auth','New student registered: admission.test.1795594254@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:54'),
(486,90,'login','auth','User logged in: admission.test.1795594254@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:54'),
(487,90,'enroll','courses','Student enrolled in course #1','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:55'),
(488,90,'download','admissions','Admission letter YCBN-ADM-2026-0025 downloaded','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:55'),
(489,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:56'),
(490,NULL,'register','auth','New student registered: access.test.17f3d1c5@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:57'),
(491,91,'login','auth','User logged in: access.test.17f3d1c5@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:57'),
(492,91,'logout','auth','User logged out','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:57'),
(493,91,'login','auth','User logged in: access.test.17f3d1c5@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:58'),
(494,91,'logout','auth','User logged out','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:58'),
(495,NULL,'password_reset_request','auth','Password reset link created for user #91','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:58'),
(496,NULL,'password_reset','auth','Password reset completed for user #91','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:58'),
(497,91,'login','auth','User logged in: access.test.17f3d1c5@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:59'),
(498,91,'logout','auth','User logged out','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:59'),
(499,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:59'),
(500,1,'update','users','Updated users #91','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:59'),
(501,91,'login','auth','User logged in: access.test.17f3d1c5@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:10:59'),
(502,91,'logout','auth','User logged out','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:00'),
(503,1,'password_reset_request','auth','Password reset link created for user #91','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:00'),
(504,NULL,'password_reset','auth','Password reset completed for user #91','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:00'),
(505,91,'login','auth','User logged in: access.test.17f3d1c5@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:00'),
(506,91,'logout','auth','User logged out','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:00'),
(507,1,'update','users','Cleared failed-login lock for user #91','warning','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:01'),
(508,91,'login','auth','User logged in: access.test.17f3d1c5@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:01'),
(509,NULL,'register','auth','New student registered: concurrent.student.ddb7eedc.9@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:03'),
(510,92,'login','auth','User logged in: concurrent.student.ddb7eedc.9@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:03'),
(511,NULL,'register','auth','New student registered: concurrent.student.ddb7eedc.3@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:03'),
(512,93,'login','auth','User logged in: concurrent.student.ddb7eedc.3@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:03'),
(513,NULL,'register','auth','New student registered: concurrent.student.ddb7eedc.14@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:03'),
(514,94,'login','auth','User logged in: concurrent.student.ddb7eedc.14@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:03'),
(515,NULL,'register','auth','New student registered: concurrent.student.ddb7eedc.19@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:03'),
(516,95,'login','auth','User logged in: concurrent.student.ddb7eedc.19@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:03'),
(517,NULL,'register','auth','New student registered: concurrent.student.ddb7eedc.6@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:03'),
(518,96,'login','auth','User logged in: concurrent.student.ddb7eedc.6@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:03'),
(519,NULL,'register','auth','New student registered: concurrent.student.ddb7eedc.15@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:04'),
(520,97,'login','auth','User logged in: concurrent.student.ddb7eedc.15@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:04'),
(521,NULL,'register','auth','New student registered: concurrent.student.ddb7eedc.2@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:04'),
(522,98,'login','auth','User logged in: concurrent.student.ddb7eedc.2@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:04'),
(523,NULL,'register','auth','New student registered: concurrent.student.ddb7eedc.1@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:04'),
(524,99,'login','auth','User logged in: concurrent.student.ddb7eedc.1@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:04'),
(525,NULL,'register','auth','New student registered: concurrent.student.ddb7eedc.8@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:04'),
(526,100,'login','auth','User logged in: concurrent.student.ddb7eedc.8@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:04'),
(527,NULL,'register','auth','New student registered: concurrent.student.ddb7eedc.17@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:04'),
(528,101,'login','auth','User logged in: concurrent.student.ddb7eedc.17@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:04'),
(529,NULL,'register','auth','New student registered: concurrent.student.ddb7eedc.7@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:04'),
(530,102,'login','auth','User logged in: concurrent.student.ddb7eedc.7@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:04'),
(531,NULL,'register','auth','New student registered: concurrent.student.ddb7eedc.11@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:04'),
(532,103,'login','auth','User logged in: concurrent.student.ddb7eedc.11@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:04'),
(533,NULL,'register','auth','New student registered: concurrent.student.ddb7eedc.13@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:04'),
(534,104,'login','auth','User logged in: concurrent.student.ddb7eedc.13@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:04'),
(535,NULL,'register','auth','New student registered: concurrent.student.ddb7eedc.16@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:04'),
(536,105,'login','auth','User logged in: concurrent.student.ddb7eedc.16@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:04'),
(537,NULL,'register','auth','New student registered: concurrent.student.ddb7eedc.4@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:05'),
(538,106,'login','auth','User logged in: concurrent.student.ddb7eedc.4@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:05'),
(539,NULL,'register','auth','New student registered: concurrent.student.ddb7eedc.18@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:05'),
(540,107,'login','auth','User logged in: concurrent.student.ddb7eedc.18@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:05'),
(541,NULL,'register','auth','New student registered: concurrent.student.ddb7eedc.5@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:05'),
(542,108,'login','auth','User logged in: concurrent.student.ddb7eedc.5@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:05'),
(543,NULL,'register','auth','New student registered: concurrent.student.ddb7eedc.0@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:05'),
(544,109,'login','auth','User logged in: concurrent.student.ddb7eedc.0@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:05'),
(545,NULL,'register','auth','New student registered: concurrent.student.ddb7eedc.12@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:05'),
(546,110,'login','auth','User logged in: concurrent.student.ddb7eedc.12@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:05'),
(547,NULL,'register','auth','New student registered: concurrent.student.ddb7eedc.10@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:05'),
(548,111,'login','auth','User logged in: concurrent.student.ddb7eedc.10@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:05'),
(549,109,'login','auth','User logged in: concurrent.student.ddb7eedc.0@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:06'),
(550,99,'login','auth','User logged in: concurrent.student.ddb7eedc.1@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:06'),
(551,106,'login','auth','User logged in: concurrent.student.ddb7eedc.4@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:06'),
(552,98,'login','auth','User logged in: concurrent.student.ddb7eedc.2@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:07'),
(553,93,'login','auth','User logged in: concurrent.student.ddb7eedc.3@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:07'),
(554,96,'login','auth','User logged in: concurrent.student.ddb7eedc.6@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:07'),
(555,102,'login','auth','User logged in: concurrent.student.ddb7eedc.7@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:07'),
(556,108,'login','auth','User logged in: concurrent.student.ddb7eedc.5@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:07'),
(557,100,'login','auth','User logged in: concurrent.student.ddb7eedc.8@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:07'),
(558,92,'login','auth','User logged in: concurrent.student.ddb7eedc.9@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:07'),
(559,111,'login','auth','User logged in: concurrent.student.ddb7eedc.10@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:08'),
(560,110,'login','auth','User logged in: concurrent.student.ddb7eedc.12@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:08'),
(561,103,'login','auth','User logged in: concurrent.student.ddb7eedc.11@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:08'),
(562,104,'login','auth','User logged in: concurrent.student.ddb7eedc.13@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:08'),
(563,94,'login','auth','User logged in: concurrent.student.ddb7eedc.14@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:08'),
(564,97,'login','auth','User logged in: concurrent.student.ddb7eedc.15@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:08'),
(565,105,'login','auth','User logged in: concurrent.student.ddb7eedc.16@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:08'),
(566,101,'login','auth','User logged in: concurrent.student.ddb7eedc.17@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:08'),
(567,95,'login','auth','User logged in: concurrent.student.ddb7eedc.19@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:08'),
(568,107,'login','auth','User logged in: concurrent.student.ddb7eedc.18@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:09'),
(569,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 11:11:09'),
(570,1,'logout','auth','User logged out','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-25 11:13:04'),
(571,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-25 11:13:22'),
(572,3,'create','classroom','Scheduled live class: YCBN Career & Leadership Academy','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-25 11:14:30'),
(573,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 11:47:57'),
(574,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 11:52:03'),
(575,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 11:56:09'),
(576,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 11:58:31'),
(577,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:02:53'),
(578,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:02:55'),
(579,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:02:56'),
(580,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:03:08'),
(581,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:03:09'),
(582,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:03:11'),
(583,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:03:15'),
(584,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:03:17'),
(585,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:03:18'),
(586,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:03:40'),
(587,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:03:41'),
(588,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:03:42'),
(589,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:03:42'),
(590,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:03:43'),
(591,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:03:43'),
(592,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:03:44'),
(593,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:03:45'),
(594,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:04:53'),
(595,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:04:54'),
(596,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:04:56'),
(597,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:05:04'),
(598,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:05:05'),
(599,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:05:05'),
(600,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:05:06'),
(601,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:05:06'),
(602,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:05:07'),
(603,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:05:08'),
(604,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:05:08'),
(605,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:06:05'),
(606,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:06:06'),
(607,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:06:08'),
(608,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:06:12'),
(609,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:06:14'),
(610,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:06:15'),
(611,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:06:20'),
(612,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:06:21'),
(613,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:06:23'),
(614,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:06:28'),
(615,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:06:29'),
(616,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:06:31'),
(617,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:07:02'),
(618,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:07:02'),
(619,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:07:03'),
(620,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:07:03'),
(621,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:07:04'),
(622,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:07:05'),
(623,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:07:05'),
(624,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:07:06'),
(625,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:07:06'),
(626,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:07:07'),
(627,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:07:07'),
(628,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:07:08'),
(629,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:07:08'),
(630,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:07:09'),
(631,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:07:09'),
(632,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:07:10'),
(633,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:07:10'),
(634,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:07:11'),
(635,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:07:12'),
(636,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:07:12'),
(637,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:07:13'),
(638,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:07:13'),
(639,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:07:14'),
(640,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:07:14'),
(641,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:07:15'),
(642,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:07:15'),
(643,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:07:16'),
(644,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:07:17'),
(645,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:07:17'),
(646,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:07:18'),
(647,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:07:18'),
(648,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:07:19'),
(649,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:07:53'),
(650,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:08:20'),
(651,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:08:20'),
(652,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:08:21'),
(653,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:08:21'),
(654,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:08:22'),
(655,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:08:22'),
(656,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:08:23'),
(657,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:08:23'),
(658,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:08:24'),
(659,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:08:24'),
(660,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:08:25'),
(661,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:08:25'),
(662,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:08:26'),
(663,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:08:26'),
(664,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:08:26'),
(665,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:08:27'),
(666,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:08:27'),
(667,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:08:28'),
(668,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:08:28'),
(669,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:08:29'),
(670,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:08:29'),
(671,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:08:30'),
(672,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:08:30'),
(673,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:08:31'),
(674,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:08:31'),
(675,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:08:31'),
(676,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:08:32'),
(677,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:08:33'),
(678,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:08:33'),
(679,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:08:33'),
(680,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:08:34'),
(681,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:08:34'),
(682,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:08:45'),
(683,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:08:46'),
(684,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:08:47'),
(685,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:08:47'),
(686,3,'download','messages','Downloaded attachment from message #27','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-25 12:08:49'),
(687,NULL,'register','auth','New student registered: test.student.53e384@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:09:42'),
(688,112,'login','auth','User logged in: test.student.53e384@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:09:42'),
(689,112,'logout','auth','User logged out','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:09:42'),
(690,112,'login','auth','User logged in: test.student.53e384@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:09:42'),
(691,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:09:42'),
(692,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:09:42'),
(693,3,'update','profile','Instructor updated own profile','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:09:43'),
(694,3,'update','profile','Instructor updated own profile','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:09:43'),
(695,3,'update','profile','Instructor updated own profile','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:09:43'),
(696,1,'create','users','Created users #113','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:09:44'),
(697,NULL,'login','auth','User logged in: test.instructor.53e384@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:09:44'),
(698,1,'delete','users','Deleted users #113','warning','127.0.0.1','Python-urllib/3.13','2026-11-25 12:09:44'),
(699,112,'enroll','courses','Student enrolled in course #1','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:09:44'),
(700,112,'submit','payments','Payment reference SMOKE-AB4426E0 submitted','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:09:45'),
(701,1,'verify','payments','Verified payment SMOKE-AB4426E0','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:09:45'),
(702,112,'download','messages','Downloaded attachment from message #28','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:09:45'),
(703,1,'download','messages','Downloaded attachment from message #28','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:09:45'),
(704,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:09:46'),
(705,3,'download','messages','Downloaded attachment from message #29','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:09:46'),
(706,112,'complete','courses','Student completed enrollment #29','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:09:50'),
(707,3,'grade','exams','Graded exam answer #69','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:09:50'),
(708,1,'export','reports','CSV report: enrollment','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:09:50'),
(709,1,'export','reports','PDF report: revenue','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:09:50'),
(710,1,'export','reports','PDF report: enrollment','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:09:50'),
(711,112,'download','certificates','Certificate YCBN-CERT-2026-0014 downloaded','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:09:51'),
(712,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:09:52'),
(713,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:09:52'),
(714,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:09:52'),
(715,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:09:56'),
(716,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:09:56'),
(717,3,'create','classroom','Scheduled live class: Automated classroom check','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:09:57'),
(718,8,'login','auth','User logged in: emmanuel.t@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:09:57'),
(719,3,'update','classroom','Edited classroom session: Edited classroom check','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:09:58'),
(720,3,'delete','classroom','Deleted classroom session #6','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:09:58'),
(721,NULL,'register','auth','New student registered: admission.test.1795597799@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:09:59'),
(722,114,'login','auth','User logged in: admission.test.1795597799@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:09:59'),
(723,114,'enroll','courses','Student enrolled in course #1','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:00'),
(724,114,'download','admissions','Admission letter YCBN-ADM-2026-0027 downloaded','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:00'),
(725,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:01'),
(726,NULL,'register','auth','New student registered: access.test.b54fefe1@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:02'),
(727,115,'login','auth','User logged in: access.test.b54fefe1@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:02'),
(728,115,'logout','auth','User logged out','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:02'),
(729,115,'login','auth','User logged in: access.test.b54fefe1@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:03'),
(730,115,'logout','auth','User logged out','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:03'),
(731,NULL,'password_reset_request','auth','Password reset link created for user #115','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:03'),
(732,NULL,'password_reset','auth','Password reset completed for user #115','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:03'),
(733,115,'login','auth','User logged in: access.test.b54fefe1@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:04'),
(734,115,'logout','auth','User logged out','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:04'),
(735,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:04'),
(736,1,'update','users','Updated users #115','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:04'),
(737,115,'login','auth','User logged in: access.test.b54fefe1@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:05'),
(738,115,'logout','auth','User logged out','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:05'),
(739,1,'password_reset_request','auth','Password reset link created for user #115','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:05'),
(740,NULL,'password_reset','auth','Password reset completed for user #115','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:05'),
(741,115,'login','auth','User logged in: access.test.b54fefe1@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:05'),
(742,115,'logout','auth','User logged out','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:06'),
(743,1,'update','users','Cleared failed-login lock for user #115','warning','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:07'),
(744,115,'login','auth','User logged in: access.test.b54fefe1@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:07'),
(745,NULL,'register','auth','New student registered: concurrent.student.d77c9cca.11@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:09'),
(746,116,'login','auth','User logged in: concurrent.student.d77c9cca.11@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:09'),
(747,NULL,'register','auth','New student registered: concurrent.student.d77c9cca.6@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:09'),
(748,117,'login','auth','User logged in: concurrent.student.d77c9cca.6@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:09'),
(749,NULL,'register','auth','New student registered: concurrent.student.d77c9cca.7@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:09'),
(750,118,'login','auth','User logged in: concurrent.student.d77c9cca.7@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:09'),
(751,NULL,'register','auth','New student registered: concurrent.student.d77c9cca.13@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:09'),
(752,119,'login','auth','User logged in: concurrent.student.d77c9cca.13@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:09'),
(753,NULL,'register','auth','New student registered: concurrent.student.d77c9cca.5@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:09'),
(754,120,'login','auth','User logged in: concurrent.student.d77c9cca.5@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:09'),
(755,NULL,'register','auth','New student registered: concurrent.student.d77c9cca.8@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:09'),
(756,121,'login','auth','User logged in: concurrent.student.d77c9cca.8@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:09'),
(757,NULL,'register','auth','New student registered: concurrent.student.d77c9cca.10@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:09'),
(758,122,'login','auth','User logged in: concurrent.student.d77c9cca.10@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:09'),
(759,NULL,'register','auth','New student registered: concurrent.student.d77c9cca.4@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:09'),
(760,123,'login','auth','User logged in: concurrent.student.d77c9cca.4@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:09'),
(761,NULL,'register','auth','New student registered: concurrent.student.d77c9cca.15@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:09'),
(762,124,'login','auth','User logged in: concurrent.student.d77c9cca.15@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:09'),
(763,NULL,'register','auth','New student registered: concurrent.student.d77c9cca.0@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:10'),
(764,125,'login','auth','User logged in: concurrent.student.d77c9cca.0@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:10'),
(765,NULL,'register','auth','New student registered: concurrent.student.d77c9cca.2@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:10'),
(766,126,'login','auth','User logged in: concurrent.student.d77c9cca.2@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:10'),
(767,NULL,'register','auth','New student registered: concurrent.student.d77c9cca.1@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:10'),
(768,127,'login','auth','User logged in: concurrent.student.d77c9cca.1@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:10'),
(769,NULL,'register','auth','New student registered: concurrent.student.d77c9cca.12@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:10'),
(770,128,'login','auth','User logged in: concurrent.student.d77c9cca.12@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:10'),
(771,NULL,'register','auth','New student registered: concurrent.student.d77c9cca.3@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:10'),
(772,129,'login','auth','User logged in: concurrent.student.d77c9cca.3@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:10'),
(773,NULL,'register','auth','New student registered: concurrent.student.d77c9cca.9@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:10'),
(774,130,'login','auth','User logged in: concurrent.student.d77c9cca.9@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:10'),
(775,NULL,'register','auth','New student registered: concurrent.student.d77c9cca.16@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:10'),
(776,131,'login','auth','User logged in: concurrent.student.d77c9cca.16@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:10'),
(777,NULL,'register','auth','New student registered: concurrent.student.d77c9cca.18@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:10'),
(778,132,'login','auth','User logged in: concurrent.student.d77c9cca.18@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:10'),
(779,NULL,'register','auth','New student registered: concurrent.student.d77c9cca.14@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:10'),
(780,133,'login','auth','User logged in: concurrent.student.d77c9cca.14@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:10'),
(781,NULL,'register','auth','New student registered: concurrent.student.d77c9cca.19@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:10'),
(782,134,'login','auth','User logged in: concurrent.student.d77c9cca.19@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:10'),
(783,NULL,'register','auth','New student registered: concurrent.student.d77c9cca.17@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:11'),
(784,135,'login','auth','User logged in: concurrent.student.d77c9cca.17@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:11'),
(785,126,'login','auth','User logged in: concurrent.student.d77c9cca.2@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:12'),
(786,127,'login','auth','User logged in: concurrent.student.d77c9cca.1@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:12'),
(787,125,'login','auth','User logged in: concurrent.student.d77c9cca.0@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:12'),
(788,123,'login','auth','User logged in: concurrent.student.d77c9cca.4@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:12'),
(789,129,'login','auth','User logged in: concurrent.student.d77c9cca.3@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:12'),
(790,120,'login','auth','User logged in: concurrent.student.d77c9cca.5@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:12'),
(791,117,'login','auth','User logged in: concurrent.student.d77c9cca.6@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:12'),
(792,118,'login','auth','User logged in: concurrent.student.d77c9cca.7@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:12'),
(793,121,'login','auth','User logged in: concurrent.student.d77c9cca.8@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:13'),
(794,130,'login','auth','User logged in: concurrent.student.d77c9cca.9@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:13'),
(795,122,'login','auth','User logged in: concurrent.student.d77c9cca.10@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:13'),
(796,116,'login','auth','User logged in: concurrent.student.d77c9cca.11@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:13'),
(797,128,'login','auth','User logged in: concurrent.student.d77c9cca.12@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:13'),
(798,133,'login','auth','User logged in: concurrent.student.d77c9cca.14@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:13'),
(799,124,'login','auth','User logged in: concurrent.student.d77c9cca.15@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:13'),
(800,119,'login','auth','User logged in: concurrent.student.d77c9cca.13@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:13'),
(801,131,'login','auth','User logged in: concurrent.student.d77c9cca.16@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:13'),
(802,135,'login','auth','User logged in: concurrent.student.d77c9cca.17@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:13'),
(803,132,'login','auth','User logged in: concurrent.student.d77c9cca.18@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:14'),
(804,134,'login','auth','User logged in: concurrent.student.d77c9cca.19@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:14'),
(805,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:10:14'),
(806,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:36:04'),
(807,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:36:06'),
(808,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:36:07'),
(809,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:36:11'),
(810,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:36:12'),
(811,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:36:14'),
(812,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:36:24'),
(813,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:36:25'),
(814,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:36:26'),
(815,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:36:37'),
(816,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:36:38'),
(817,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:43:12'),
(818,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:43:13'),
(819,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:44:09'),
(820,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:44:10'),
(821,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:45:12'),
(822,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:45:13'),
(823,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:45:14'),
(824,NULL,'register','auth','New student registered: test.student.159ede@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:31'),
(825,136,'login','auth','User logged in: test.student.159ede@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:31'),
(826,136,'logout','auth','User logged out','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:31'),
(827,136,'login','auth','User logged in: test.student.159ede@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:31'),
(828,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:32'),
(829,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:32'),
(830,3,'update','profile','Instructor updated own profile','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:32'),
(831,3,'update','profile','Instructor updated own profile','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:33'),
(832,3,'update','profile','Instructor updated own profile','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:33'),
(833,1,'create','users','Created users #137','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:33'),
(834,NULL,'login','auth','User logged in: test.instructor.159ede@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:33'),
(835,1,'delete','users','Deleted users #137','warning','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:34'),
(836,136,'enroll','courses','Student enrolled in course #1','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:34'),
(837,136,'submit','payments','Payment reference SMOKE-37ED7AC9 submitted','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:34'),
(838,1,'verify','payments','Verified payment SMOKE-37ED7AC9','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:34'),
(839,136,'download','messages','Downloaded attachment from message #30','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:35'),
(840,1,'download','messages','Downloaded attachment from message #30','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:35'),
(841,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:35'),
(842,3,'download','messages','Downloaded attachment from message #31','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:36'),
(843,136,'complete','courses','Student completed enrollment #32','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:39'),
(844,3,'grade','exams','Graded exam answer #74','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:39'),
(845,1,'export','reports','CSV report: enrollment','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:39'),
(846,1,'export','reports','PDF report: revenue','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:39'),
(847,1,'export','reports','PDF report: enrollment','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:39'),
(848,136,'download','certificates','Certificate YCBN-CERT-2026-0015 downloaded','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:39'),
(849,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:40'),
(850,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:41'),
(851,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:41'),
(852,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:45'),
(853,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:45'),
(854,3,'create','classroom','Scheduled live class: Automated classroom check','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:45'),
(855,8,'login','auth','User logged in: emmanuel.t@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:46'),
(856,3,'update','classroom','Edited classroom session: Edited classroom check','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:47'),
(857,3,'delete','classroom','Deleted classroom session #7','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:47'),
(858,NULL,'register','auth','New student registered: admission.test.1795599948@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:48'),
(859,138,'login','auth','User logged in: admission.test.1795599948@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:48'),
(860,138,'enroll','courses','Student enrolled in course #1','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:49'),
(861,138,'download','admissions','Admission letter YCBN-ADM-2026-0029 downloaded','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:49'),
(862,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:49'),
(863,NULL,'register','auth','New student registered: access.test.5e9b8fc9@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:51'),
(864,139,'login','auth','User logged in: access.test.5e9b8fc9@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:51'),
(865,139,'logout','auth','User logged out','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:51'),
(866,139,'login','auth','User logged in: access.test.5e9b8fc9@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:51'),
(867,139,'logout','auth','User logged out','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:51'),
(868,NULL,'password_reset_request','auth','Password reset link created for user #139','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:52'),
(869,NULL,'password_reset','auth','Password reset completed for user #139','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:52'),
(870,139,'login','auth','User logged in: access.test.5e9b8fc9@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:52'),
(871,139,'logout','auth','User logged out','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:52'),
(872,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:53'),
(873,1,'update','users','Updated users #139','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:53'),
(874,139,'login','auth','User logged in: access.test.5e9b8fc9@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:53'),
(875,139,'logout','auth','User logged out','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:54'),
(876,1,'password_reset_request','auth','Password reset link created for user #139','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:54'),
(877,NULL,'password_reset','auth','Password reset completed for user #139','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:54'),
(878,139,'login','auth','User logged in: access.test.5e9b8fc9@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:54'),
(879,139,'logout','auth','User logged out','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:54'),
(880,1,'update','users','Cleared failed-login lock for user #139','warning','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:56'),
(881,139,'login','auth','User logged in: access.test.5e9b8fc9@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:56'),
(882,NULL,'register','auth','New student registered: concurrent.student.7eaff197.4@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:57'),
(883,140,'login','auth','User logged in: concurrent.student.7eaff197.4@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:57'),
(884,NULL,'register','auth','New student registered: concurrent.student.7eaff197.12@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:58'),
(885,141,'login','auth','User logged in: concurrent.student.7eaff197.12@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:58'),
(886,NULL,'register','auth','New student registered: concurrent.student.7eaff197.11@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:58'),
(887,142,'login','auth','User logged in: concurrent.student.7eaff197.11@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:58'),
(888,NULL,'register','auth','New student registered: concurrent.student.7eaff197.1@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:58'),
(889,143,'login','auth','User logged in: concurrent.student.7eaff197.1@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:58'),
(890,NULL,'register','auth','New student registered: concurrent.student.7eaff197.15@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:58'),
(891,144,'login','auth','User logged in: concurrent.student.7eaff197.15@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:58'),
(892,NULL,'register','auth','New student registered: concurrent.student.7eaff197.2@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:58'),
(893,145,'login','auth','User logged in: concurrent.student.7eaff197.2@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:58'),
(894,NULL,'register','auth','New student registered: concurrent.student.7eaff197.6@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:58'),
(895,146,'login','auth','User logged in: concurrent.student.7eaff197.6@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:58'),
(896,NULL,'register','auth','New student registered: concurrent.student.7eaff197.3@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:58'),
(897,147,'login','auth','User logged in: concurrent.student.7eaff197.3@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:58'),
(898,NULL,'register','auth','New student registered: concurrent.student.7eaff197.0@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:58'),
(899,148,'login','auth','User logged in: concurrent.student.7eaff197.0@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:58'),
(900,NULL,'register','auth','New student registered: concurrent.student.7eaff197.7@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:58'),
(901,149,'login','auth','User logged in: concurrent.student.7eaff197.7@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:58'),
(902,NULL,'register','auth','New student registered: concurrent.student.7eaff197.5@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:58'),
(903,150,'login','auth','User logged in: concurrent.student.7eaff197.5@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:58'),
(904,NULL,'register','auth','New student registered: concurrent.student.7eaff197.10@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:59'),
(905,151,'login','auth','User logged in: concurrent.student.7eaff197.10@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:59'),
(906,NULL,'register','auth','New student registered: concurrent.student.7eaff197.14@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:59'),
(907,152,'login','auth','User logged in: concurrent.student.7eaff197.14@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:59'),
(908,NULL,'register','auth','New student registered: concurrent.student.7eaff197.13@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:59'),
(909,153,'login','auth','User logged in: concurrent.student.7eaff197.13@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:59'),
(910,NULL,'register','auth','New student registered: concurrent.student.7eaff197.9@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:59'),
(911,154,'login','auth','User logged in: concurrent.student.7eaff197.9@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:59'),
(912,NULL,'register','auth','New student registered: concurrent.student.7eaff197.8@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:59'),
(913,155,'login','auth','User logged in: concurrent.student.7eaff197.8@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:59'),
(914,NULL,'register','auth','New student registered: concurrent.student.7eaff197.17@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:59'),
(915,156,'login','auth','User logged in: concurrent.student.7eaff197.17@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:59'),
(916,NULL,'register','auth','New student registered: concurrent.student.7eaff197.16@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:59'),
(917,157,'login','auth','User logged in: concurrent.student.7eaff197.16@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:59'),
(918,NULL,'register','auth','New student registered: concurrent.student.7eaff197.18@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:59'),
(919,158,'login','auth','User logged in: concurrent.student.7eaff197.18@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:59'),
(920,NULL,'register','auth','New student registered: concurrent.student.7eaff197.19@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:59'),
(921,159,'login','auth','User logged in: concurrent.student.7eaff197.19@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:45:59'),
(922,148,'login','auth','User logged in: concurrent.student.7eaff197.0@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:46:00'),
(923,143,'login','auth','User logged in: concurrent.student.7eaff197.1@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:46:01'),
(924,147,'login','auth','User logged in: concurrent.student.7eaff197.3@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:46:01'),
(925,145,'login','auth','User logged in: concurrent.student.7eaff197.2@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:46:01'),
(926,140,'login','auth','User logged in: concurrent.student.7eaff197.4@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:46:01'),
(927,150,'login','auth','User logged in: concurrent.student.7eaff197.5@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:46:01'),
(928,146,'login','auth','User logged in: concurrent.student.7eaff197.6@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:46:01'),
(929,154,'login','auth','User logged in: concurrent.student.7eaff197.9@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:46:01'),
(930,155,'login','auth','User logged in: concurrent.student.7eaff197.8@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:46:01'),
(931,149,'login','auth','User logged in: concurrent.student.7eaff197.7@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:46:02'),
(932,151,'login','auth','User logged in: concurrent.student.7eaff197.10@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:46:02'),
(933,142,'login','auth','User logged in: concurrent.student.7eaff197.11@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:46:02'),
(934,141,'login','auth','User logged in: concurrent.student.7eaff197.12@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:46:02'),
(935,152,'login','auth','User logged in: concurrent.student.7eaff197.14@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:46:02'),
(936,153,'login','auth','User logged in: concurrent.student.7eaff197.13@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:46:02'),
(937,144,'login','auth','User logged in: concurrent.student.7eaff197.15@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:46:02'),
(938,157,'login','auth','User logged in: concurrent.student.7eaff197.16@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:46:02'),
(939,156,'login','auth','User logged in: concurrent.student.7eaff197.17@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:46:03'),
(940,158,'login','auth','User logged in: concurrent.student.7eaff197.18@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:46:03'),
(941,159,'login','auth','User logged in: concurrent.student.7eaff197.19@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:46:03'),
(942,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:46:03'),
(943,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:48:43'),
(944,NULL,'register','auth','New student registered: test.student.3df359@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:00'),
(945,160,'login','auth','User logged in: test.student.3df359@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:00'),
(946,160,'logout','auth','User logged out','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:00'),
(947,160,'login','auth','User logged in: test.student.3df359@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:00'),
(948,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:01'),
(949,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:01'),
(950,3,'update','profile','Instructor updated own profile','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:01'),
(951,3,'update','profile','Instructor updated own profile','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:01'),
(952,3,'update','profile','Instructor updated own profile','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:02'),
(953,1,'create','users','Created users #161','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:02'),
(954,NULL,'login','auth','User logged in: test.instructor.3df359@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:02'),
(955,1,'delete','users','Deleted users #161','warning','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:03'),
(956,160,'enroll','courses','Student enrolled in course #1','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:03'),
(957,160,'submit','payments','Payment reference SMOKE-F11C6280 submitted','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:03'),
(958,1,'verify','payments','Verified payment SMOKE-F11C6280','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:03'),
(959,160,'download','messages','Downloaded attachment from message #32','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:04'),
(960,1,'download','messages','Downloaded attachment from message #32','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:04'),
(961,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:04'),
(962,3,'download','messages','Downloaded attachment from message #33','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:04'),
(963,160,'complete','courses','Student completed enrollment #35','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:08'),
(964,3,'grade','exams','Graded exam answer #79','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:08'),
(965,1,'export','reports','CSV report: enrollment','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:08'),
(966,1,'export','reports','PDF report: revenue','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:08'),
(967,1,'export','reports','PDF report: enrollment','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:08'),
(968,160,'download','certificates','Certificate YCBN-CERT-2026-0016 downloaded','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:09'),
(969,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:10'),
(970,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:10'),
(971,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:10'),
(972,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:14'),
(973,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:14'),
(974,3,'create','classroom','Scheduled live class: Automated classroom check','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:15'),
(975,8,'login','auth','User logged in: emmanuel.t@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:15'),
(976,3,'update','classroom','Edited classroom session: Edited classroom check','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:16'),
(977,3,'delete','classroom','Deleted classroom session #8','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:16'),
(978,NULL,'register','auth','New student registered: admission.test.1795600157@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:17'),
(979,162,'login','auth','User logged in: admission.test.1795600157@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:17'),
(980,162,'enroll','courses','Student enrolled in course #1','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:18'),
(981,162,'download','admissions','Admission letter YCBN-ADM-2026-0031 downloaded','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:18'),
(982,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:18'),
(983,NULL,'register','auth','New student registered: access.test.566da9b0@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:20'),
(984,163,'login','auth','User logged in: access.test.566da9b0@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:20'),
(985,163,'logout','auth','User logged out','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:20'),
(986,163,'login','auth','User logged in: access.test.566da9b0@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:20'),
(987,163,'logout','auth','User logged out','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:20'),
(988,NULL,'password_reset_request','auth','Password reset link created for user #163','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:21'),
(989,NULL,'password_reset','auth','Password reset completed for user #163','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:21'),
(990,163,'login','auth','User logged in: access.test.566da9b0@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:21'),
(991,163,'logout','auth','User logged out','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:21'),
(992,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:22'),
(993,1,'update','users','Updated users #163','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:22'),
(994,163,'login','auth','User logged in: access.test.566da9b0@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:22'),
(995,163,'logout','auth','User logged out','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:22'),
(996,1,'password_reset_request','auth','Password reset link created for user #163','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:23'),
(997,NULL,'password_reset','auth','Password reset completed for user #163','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:23'),
(998,163,'login','auth','User logged in: access.test.566da9b0@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:23'),
(999,163,'logout','auth','User logged out','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:23'),
(1000,1,'update','users','Cleared failed-login lock for user #163','warning','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:25'),
(1001,163,'login','auth','User logged in: access.test.566da9b0@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:25'),
(1002,NULL,'register','auth','New student registered: concurrent.student.2ece39ea.10@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:26'),
(1003,164,'login','auth','User logged in: concurrent.student.2ece39ea.10@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:26'),
(1004,NULL,'register','auth','New student registered: concurrent.student.2ece39ea.4@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:26'),
(1005,165,'login','auth','User logged in: concurrent.student.2ece39ea.4@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:26'),
(1006,NULL,'register','auth','New student registered: concurrent.student.2ece39ea.3@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:27'),
(1007,166,'login','auth','User logged in: concurrent.student.2ece39ea.3@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:27'),
(1008,NULL,'register','auth','New student registered: concurrent.student.2ece39ea.5@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:27'),
(1009,167,'login','auth','User logged in: concurrent.student.2ece39ea.5@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:27'),
(1010,NULL,'register','auth','New student registered: concurrent.student.2ece39ea.17@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:27'),
(1011,168,'login','auth','User logged in: concurrent.student.2ece39ea.17@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:27'),
(1012,NULL,'register','auth','New student registered: concurrent.student.2ece39ea.16@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:27'),
(1013,169,'login','auth','User logged in: concurrent.student.2ece39ea.16@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:27'),
(1014,NULL,'register','auth','New student registered: concurrent.student.2ece39ea.19@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:27'),
(1015,170,'login','auth','User logged in: concurrent.student.2ece39ea.19@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:27'),
(1016,NULL,'register','auth','New student registered: concurrent.student.2ece39ea.14@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:27'),
(1017,171,'login','auth','User logged in: concurrent.student.2ece39ea.14@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:27'),
(1018,NULL,'register','auth','New student registered: concurrent.student.2ece39ea.13@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:27'),
(1019,172,'login','auth','User logged in: concurrent.student.2ece39ea.13@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:27'),
(1020,NULL,'register','auth','New student registered: concurrent.student.2ece39ea.7@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:27'),
(1021,173,'login','auth','User logged in: concurrent.student.2ece39ea.7@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:27'),
(1022,NULL,'register','auth','New student registered: concurrent.student.2ece39ea.11@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:27'),
(1023,174,'login','auth','User logged in: concurrent.student.2ece39ea.11@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:27'),
(1024,NULL,'register','auth','New student registered: concurrent.student.2ece39ea.6@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:27'),
(1025,175,'login','auth','User logged in: concurrent.student.2ece39ea.6@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:27'),
(1026,NULL,'register','auth','New student registered: concurrent.student.2ece39ea.12@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:28'),
(1027,176,'login','auth','User logged in: concurrent.student.2ece39ea.12@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:28'),
(1028,NULL,'register','auth','New student registered: concurrent.student.2ece39ea.1@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:28'),
(1029,177,'login','auth','User logged in: concurrent.student.2ece39ea.1@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:28'),
(1030,NULL,'register','auth','New student registered: concurrent.student.2ece39ea.18@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:28'),
(1031,178,'login','auth','User logged in: concurrent.student.2ece39ea.18@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:28'),
(1032,NULL,'register','auth','New student registered: concurrent.student.2ece39ea.9@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:28'),
(1033,179,'login','auth','User logged in: concurrent.student.2ece39ea.9@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:28'),
(1034,NULL,'register','auth','New student registered: concurrent.student.2ece39ea.15@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:28'),
(1035,180,'login','auth','User logged in: concurrent.student.2ece39ea.15@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:28'),
(1036,NULL,'register','auth','New student registered: concurrent.student.2ece39ea.2@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:28'),
(1037,181,'login','auth','User logged in: concurrent.student.2ece39ea.2@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:28'),
(1038,NULL,'register','auth','New student registered: concurrent.student.2ece39ea.0@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:28'),
(1039,182,'login','auth','User logged in: concurrent.student.2ece39ea.0@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:28'),
(1040,NULL,'register','auth','New student registered: concurrent.student.2ece39ea.8@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:28'),
(1041,183,'login','auth','User logged in: concurrent.student.2ece39ea.8@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:28'),
(1042,181,'login','auth','User logged in: concurrent.student.2ece39ea.2@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:29'),
(1043,182,'login','auth','User logged in: concurrent.student.2ece39ea.0@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:30'),
(1044,166,'login','auth','User logged in: concurrent.student.2ece39ea.3@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:30'),
(1045,177,'login','auth','User logged in: concurrent.student.2ece39ea.1@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:30'),
(1046,165,'login','auth','User logged in: concurrent.student.2ece39ea.4@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:30'),
(1047,167,'login','auth','User logged in: concurrent.student.2ece39ea.5@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:30'),
(1048,173,'login','auth','User logged in: concurrent.student.2ece39ea.7@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:30'),
(1049,175,'login','auth','User logged in: concurrent.student.2ece39ea.6@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:30'),
(1050,183,'login','auth','User logged in: concurrent.student.2ece39ea.8@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:30'),
(1051,179,'login','auth','User logged in: concurrent.student.2ece39ea.9@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:31'),
(1052,164,'login','auth','User logged in: concurrent.student.2ece39ea.10@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:31'),
(1053,174,'login','auth','User logged in: concurrent.student.2ece39ea.11@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:31'),
(1054,172,'login','auth','User logged in: concurrent.student.2ece39ea.13@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:31'),
(1055,171,'login','auth','User logged in: concurrent.student.2ece39ea.14@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:31'),
(1056,176,'login','auth','User logged in: concurrent.student.2ece39ea.12@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:31'),
(1057,180,'login','auth','User logged in: concurrent.student.2ece39ea.15@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:31'),
(1058,169,'login','auth','User logged in: concurrent.student.2ece39ea.16@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:31'),
(1059,168,'login','auth','User logged in: concurrent.student.2ece39ea.17@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:31'),
(1060,178,'login','auth','User logged in: concurrent.student.2ece39ea.18@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:32'),
(1061,170,'login','auth','User logged in: concurrent.student.2ece39ea.19@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:32'),
(1062,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 12:49:32'),
(1063,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:50:43'),
(1064,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:50:44'),
(1065,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/151.0.0.0 Safari/537.36 Edg/151.0.0.0','2026-11-25 12:50:45'),
(1066,NULL,'register','auth','New student registered: test.student.edef0e@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:35'),
(1067,184,'login','auth','User logged in: test.student.edef0e@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:35'),
(1068,184,'logout','auth','User logged out','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:35'),
(1069,184,'login','auth','User logged in: test.student.edef0e@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:35'),
(1070,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:36'),
(1071,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:36'),
(1072,3,'update','profile','Instructor updated own profile','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:36'),
(1073,3,'update','profile','Instructor updated own profile','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:37'),
(1074,3,'update','profile','Instructor updated own profile','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:37'),
(1075,1,'create','users','Created users #185','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:37'),
(1076,NULL,'login','auth','User logged in: test.instructor.edef0e@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:37'),
(1077,1,'delete','users','Deleted users #185','warning','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:38'),
(1078,184,'enroll','courses','Student enrolled in course #1','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:38'),
(1079,184,'submit','payments','Payment reference SMOKE-BA0342B0 submitted','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:38'),
(1080,1,'verify','payments','Verified payment SMOKE-BA0342B0','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:38'),
(1081,184,'download','messages','Downloaded attachment from message #34','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:38'),
(1082,1,'download','messages','Downloaded attachment from message #34','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:38'),
(1083,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:39'),
(1084,3,'download','messages','Downloaded attachment from message #35','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:39'),
(1085,184,'complete','courses','Student completed enrollment #38','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:42'),
(1086,3,'grade','exams','Graded exam answer #84','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:42'),
(1087,1,'export','reports','CSV report: enrollment','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:42'),
(1088,1,'export','reports','PDF report: revenue','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:42'),
(1089,1,'export','reports','PDF report: enrollment','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:42'),
(1090,184,'download','certificates','Certificate YCBN-CERT-2026-0017 downloaded','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:43'),
(1091,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:44'),
(1092,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:44'),
(1093,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:44'),
(1094,3,'login','auth','User logged in: sarah.wanjiku@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:48'),
(1095,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:48'),
(1096,3,'create','classroom','Scheduled live class: Automated classroom check','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:48'),
(1097,8,'login','auth','User logged in: emmanuel.t@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:49'),
(1098,3,'update','classroom','Edited classroom session: Edited classroom check','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:50'),
(1099,3,'delete','classroom','Deleted classroom session #9','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:50'),
(1100,NULL,'register','auth','New student registered: admission.test.1795601271@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:51'),
(1101,186,'login','auth','User logged in: admission.test.1795601271@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:51'),
(1102,186,'enroll','courses','Student enrolled in course #1','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:51'),
(1103,186,'download','admissions','Admission letter YCBN-ADM-2026-0033 downloaded','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:52'),
(1104,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:52'),
(1105,NULL,'register','auth','New student registered: access.test.ab7feca0@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:54'),
(1106,187,'login','auth','User logged in: access.test.ab7feca0@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:54'),
(1107,187,'logout','auth','User logged out','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:54'),
(1108,187,'login','auth','User logged in: access.test.ab7feca0@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:54'),
(1109,187,'logout','auth','User logged out','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:54'),
(1110,NULL,'password_reset_request','auth','Password reset link created for user #187','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:54'),
(1111,NULL,'password_reset','auth','Password reset completed for user #187','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:55'),
(1112,187,'login','auth','User logged in: access.test.ab7feca0@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:55'),
(1113,187,'logout','auth','User logged out','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:55'),
(1114,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:56'),
(1115,1,'update','users','Updated users #187','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:56'),
(1116,187,'login','auth','User logged in: access.test.ab7feca0@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:56'),
(1117,187,'logout','auth','User logged out','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:56'),
(1118,1,'password_reset_request','auth','Password reset link created for user #187','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:56'),
(1119,NULL,'password_reset','auth','Password reset completed for user #187','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:57'),
(1120,187,'login','auth','User logged in: access.test.ab7feca0@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:57'),
(1121,187,'logout','auth','User logged out','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:57'),
(1122,1,'update','users','Cleared failed-login lock for user #187','warning','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:58'),
(1123,187,'login','auth','User logged in: access.test.ab7feca0@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:07:58'),
(1124,NULL,'register','auth','New student registered: concurrent.student.dfee2f01.9@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:00'),
(1125,188,'login','auth','User logged in: concurrent.student.dfee2f01.9@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:00'),
(1126,NULL,'register','auth','New student registered: concurrent.student.dfee2f01.5@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:00'),
(1127,189,'login','auth','User logged in: concurrent.student.dfee2f01.5@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:00'),
(1128,NULL,'register','auth','New student registered: concurrent.student.dfee2f01.14@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:00'),
(1129,190,'login','auth','User logged in: concurrent.student.dfee2f01.14@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:00'),
(1130,NULL,'register','auth','New student registered: concurrent.student.dfee2f01.11@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:00'),
(1131,191,'login','auth','User logged in: concurrent.student.dfee2f01.11@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:00'),
(1132,NULL,'register','auth','New student registered: concurrent.student.dfee2f01.0@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:00'),
(1133,192,'login','auth','User logged in: concurrent.student.dfee2f01.0@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:00'),
(1134,NULL,'register','auth','New student registered: concurrent.student.dfee2f01.4@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:00'),
(1135,193,'login','auth','User logged in: concurrent.student.dfee2f01.4@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:00'),
(1136,NULL,'register','auth','New student registered: concurrent.student.dfee2f01.2@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:00'),
(1137,194,'login','auth','User logged in: concurrent.student.dfee2f01.2@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:00'),
(1138,NULL,'register','auth','New student registered: concurrent.student.dfee2f01.12@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:00'),
(1139,195,'login','auth','User logged in: concurrent.student.dfee2f01.12@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:00'),
(1140,NULL,'register','auth','New student registered: concurrent.student.dfee2f01.6@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:01'),
(1141,196,'login','auth','User logged in: concurrent.student.dfee2f01.6@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:01'),
(1142,NULL,'register','auth','New student registered: concurrent.student.dfee2f01.16@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:01'),
(1143,197,'login','auth','User logged in: concurrent.student.dfee2f01.16@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:01'),
(1144,NULL,'register','auth','New student registered: concurrent.student.dfee2f01.3@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:01'),
(1145,198,'login','auth','User logged in: concurrent.student.dfee2f01.3@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:01'),
(1146,NULL,'register','auth','New student registered: concurrent.student.dfee2f01.10@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:01'),
(1147,199,'login','auth','User logged in: concurrent.student.dfee2f01.10@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:01'),
(1148,NULL,'register','auth','New student registered: concurrent.student.dfee2f01.7@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:01'),
(1149,200,'login','auth','User logged in: concurrent.student.dfee2f01.7@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:01'),
(1150,NULL,'register','auth','New student registered: concurrent.student.dfee2f01.15@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:01'),
(1151,201,'login','auth','User logged in: concurrent.student.dfee2f01.15@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:01'),
(1152,NULL,'register','auth','New student registered: concurrent.student.dfee2f01.1@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:01'),
(1153,202,'login','auth','User logged in: concurrent.student.dfee2f01.1@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:01'),
(1154,NULL,'register','auth','New student registered: concurrent.student.dfee2f01.17@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:01'),
(1155,203,'login','auth','User logged in: concurrent.student.dfee2f01.17@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:01'),
(1156,NULL,'register','auth','New student registered: concurrent.student.dfee2f01.13@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:01'),
(1157,204,'login','auth','User logged in: concurrent.student.dfee2f01.13@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:01'),
(1158,NULL,'register','auth','New student registered: concurrent.student.dfee2f01.8@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:01'),
(1159,205,'login','auth','User logged in: concurrent.student.dfee2f01.8@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:01'),
(1160,NULL,'register','auth','New student registered: concurrent.student.dfee2f01.18@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:01'),
(1161,206,'login','auth','User logged in: concurrent.student.dfee2f01.18@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:01'),
(1162,NULL,'register','auth','New student registered: concurrent.student.dfee2f01.19@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:02'),
(1163,207,'login','auth','User logged in: concurrent.student.dfee2f01.19@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:02'),
(1164,192,'login','auth','User logged in: concurrent.student.dfee2f01.0@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:03'),
(1165,194,'login','auth','User logged in: concurrent.student.dfee2f01.2@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:03'),
(1166,202,'login','auth','User logged in: concurrent.student.dfee2f01.1@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:03'),
(1167,193,'login','auth','User logged in: concurrent.student.dfee2f01.4@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:03'),
(1168,198,'login','auth','User logged in: concurrent.student.dfee2f01.3@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:03'),
(1169,189,'login','auth','User logged in: concurrent.student.dfee2f01.5@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:03'),
(1170,200,'login','auth','User logged in: concurrent.student.dfee2f01.7@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:03'),
(1171,196,'login','auth','User logged in: concurrent.student.dfee2f01.6@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:04'),
(1172,205,'login','auth','User logged in: concurrent.student.dfee2f01.8@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:04'),
(1173,188,'login','auth','User logged in: concurrent.student.dfee2f01.9@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:04'),
(1174,199,'login','auth','User logged in: concurrent.student.dfee2f01.10@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:04'),
(1175,191,'login','auth','User logged in: concurrent.student.dfee2f01.11@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:04'),
(1176,195,'login','auth','User logged in: concurrent.student.dfee2f01.12@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:04'),
(1177,204,'login','auth','User logged in: concurrent.student.dfee2f01.13@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:04'),
(1178,190,'login','auth','User logged in: concurrent.student.dfee2f01.14@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:04'),
(1179,201,'login','auth','User logged in: concurrent.student.dfee2f01.15@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:04'),
(1180,203,'login','auth','User logged in: concurrent.student.dfee2f01.17@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:04'),
(1181,197,'login','auth','User logged in: concurrent.student.dfee2f01.16@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:04'),
(1182,207,'login','auth','User logged in: concurrent.student.dfee2f01.19@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:05'),
(1183,206,'login','auth','User logged in: concurrent.student.dfee2f01.18@example.com','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:05'),
(1184,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Python-urllib/3.13','2026-11-25 13:08:05'),
(1185,3,'logout','auth','User logged out','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-25 14:57:45'),
(1186,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-25 14:58:18'),
(1187,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0','2026-11-25 15:18:39'),
(1188,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0','2026-11-25 15:19:05'),
(1189,1,'logout','auth','User logged out','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-25 16:39:11'),
(1190,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-25 16:39:27'),
(1191,6,'download','admissions','Admission letter YCBN-ADM-2026-0003 downloaded','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-25 16:39:52'),
(1192,9,'login','auth','User logged in: faith.nakimuli@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0','2026-11-25 16:57:26'),
(1193,9,'login','auth','User logged in: faith.nakimuli@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) HeadlessChrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0','2026-11-25 16:57:44'),
(1194,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-26 14:29:11'),
(1195,1,'login','auth','User logged in: admin@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-28 13:37:35'),
(1196,1,'create','instructors','Created instructors #208','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-28 14:41:13'),
(1197,1,'logout','auth','User logged out','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-28 14:41:26'),
(1198,208,'login','auth','User logged in: emmanuelniringiyimaana@gmail.com','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-28 14:41:58'),
(1199,208,'update','profile','Instructor updated own profile','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-28 14:42:49'),
(1200,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','curl/8.21.0','2026-11-28 15:39:52'),
(1201,208,'save','courses','Instructor saved a course','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-28 15:45:51'),
(1202,6,'login','auth','User logged in: brian.okello@ycbn.org','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-28 15:49:28'),
(1203,6,'enroll','courses','Student enrolled in course #11','info','127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-28 15:49:53');
/*!40000 ALTER TABLE `activity_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `admission_letters`
--

DROP TABLE IF EXISTS `admission_letters`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `admission_letters` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `student_id` int(10) unsigned NOT NULL,
  `enrollment_id` int(10) unsigned NOT NULL,
  `course_id` int(10) unsigned NOT NULL,
  `letter_number` varchar(60) NOT NULL,
  `verification_code` varchar(80) NOT NULL,
  `issued_at` datetime NOT NULL DEFAULT current_timestamp(),
  `status` enum('issued','revoked') NOT NULL DEFAULT 'issued',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `enrollment_id` (`enrollment_id`),
  UNIQUE KEY `letter_number` (`letter_number`),
  UNIQUE KEY `verification_code` (`verification_code`),
  KEY `fk_al_course` (`course_id`),
  KEY `idx_al_student_issued` (`student_id`,`issued_at`),
  CONSTRAINT `fk_al_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_al_enrollment` FOREIGN KEY (`enrollment_id`) REFERENCES `enrollments` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_al_student` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=39 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admission_letters`
--

LOCK TABLES `admission_letters` WRITE;
/*!40000 ALTER TABLE `admission_letters` DISABLE KEYS */;
INSERT INTO `admission_letters` VALUES
(1,6,1,1,'YCBN-ADM-2026-0001','ADM-6FF7E085B69037BEE184E167E5E7C81BC815E39B','2026-08-27 10:14:57','issued','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(2,6,2,2,'YCBN-ADM-2026-0002','ADM-6910DC2B2C25C96BAA302BA95BF1361E9A9F6576','2026-10-31 10:14:57','issued','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(3,6,3,6,'YCBN-ADM-2026-0003','ADM-FF4C0B02E6EC15BF478DAFB09BE74496402E1E01','2026-11-15 10:14:57','issued','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(4,7,4,1,'YCBN-ADM-2026-0004','ADM-85504A97B4C6CB728B14C238FB9C58C6930684B8','2026-11-19 10:14:57','issued','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(5,7,5,3,'YCBN-ADM-2026-0005','ADM-BA048E325000854EC69BC838D7CE37E76748931F','2026-11-05 10:14:57','issued','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(6,8,6,8,'YCBN-ADM-2026-0006','ADM-909C5580F93929C8E3B1F0147C637B5C8E59EB50','2026-11-10 10:14:57','issued','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(7,9,7,7,'YCBN-ADM-2026-0007','ADM-F418711F0BA117369765C515CA47D2D98451348D','2026-11-23 10:14:57','issued','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(8,10,8,1,'YCBN-ADM-2026-0008','ADM-9E0454F039E423794C8B65ED52FB28F4F07568BD','2026-09-06 10:14:57','issued','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(9,11,9,4,'YCBN-ADM-2026-0009','ADM-281E9A8D74EAF891A2B0E1E23F8C4A3325952419','2026-11-13 10:14:57','issued','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(10,12,10,5,'YCBN-ADM-2026-0010','ADM-A212631CD09F9154597EABD4CB9EDE8D1DF70615','2026-11-07 10:14:57','issued','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(11,13,11,1,'YCBN-ADM-2026-0011','ADM-CA00A5305BE7FD68B0D3C579BB167610E93D6A65','2026-11-24 10:14:57','issued','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(16,24,12,1,'YCBN-ADM-2026-0012','ADM-5CF73897ED5E','2026-11-25 10:15:01','issued','2026-11-25 10:15:01','2026-11-25 10:15:01'),
(17,26,13,1,'YCBN-ADM-2026-0013','ADM-DD0D62AEAA08','2026-11-25 10:15:12','issued','2026-11-25 10:15:12','2026-11-25 10:15:12'),
(18,48,15,1,'YCBN-ADM-2026-0014','ADM-88D31CCC8475','2026-11-25 10:23:23','issued','2026-11-25 10:23:23','2026-11-25 10:23:23'),
(19,50,16,1,'YCBN-ADM-2026-0015','ADM-D71BAA9B9B34','2026-11-25 10:30:47','issued','2026-11-25 10:30:47','2026-11-25 10:30:47'),
(20,52,17,1,'YCBN-ADM-2026-0016','ADM-C9ECEE605945','2026-11-25 10:46:14','issued','2026-11-25 10:46:14','2026-11-25 10:46:14'),
(21,54,18,1,'YCBN-ADM-2026-0017','ADM-A57EA2A9E426','2026-11-25 10:51:46','issued','2026-11-25 10:51:46','2026-11-25 10:51:46'),
(22,56,19,1,'YCBN-ADM-2026-0018','ADM-523B7062C154','2026-11-25 11:02:28','issued','2026-11-25 11:02:28','2026-11-25 11:02:28'),
(23,58,20,1,'YCBN-ADM-2026-0019','ADM-47549762079E','2026-11-25 11:02:43','issued','2026-11-25 11:02:43','2026-11-25 11:02:43'),
(24,80,22,1,'YCBN-ADM-2026-0020','ADM-570475B8D0FD','2026-11-25 11:04:45','issued','2026-11-25 11:04:45','2026-11-25 11:04:45'),
(25,82,23,1,'YCBN-ADM-2026-0021','ADM-59704AE63A81','2026-11-25 11:07:46','issued','2026-11-25 11:07:46','2026-11-25 11:07:46'),
(26,84,24,1,'YCBN-ADM-2026-0022','ADM-60767EDDB517','2026-11-25 11:08:33','issued','2026-11-25 11:08:33','2026-11-25 11:08:33'),
(27,86,25,1,'YCBN-ADM-2026-0023','ADM-AEECAC971C3A','2026-11-25 11:09:47','issued','2026-11-25 11:09:47','2026-11-25 11:09:47'),
(28,88,26,1,'YCBN-ADM-2026-0024','ADM-4DED42E49D58','2026-11-25 11:10:41','issued','2026-11-25 11:10:41','2026-11-25 11:10:41'),
(29,90,27,1,'YCBN-ADM-2026-0025','ADM-4393A9E5A985','2026-11-25 11:10:55','issued','2026-11-25 11:10:55','2026-11-25 11:10:55'),
(30,112,29,1,'YCBN-ADM-2026-0026','ADM-4324C75A115A','2026-11-25 12:09:44','issued','2026-11-25 12:09:44','2026-11-25 12:09:44'),
(31,114,30,1,'YCBN-ADM-2026-0027','ADM-30936C2DE871','2026-11-25 12:10:00','issued','2026-11-25 12:10:00','2026-11-25 12:10:00'),
(32,136,32,1,'YCBN-ADM-2026-0028','ADM-E6B7B6AEF867','2026-11-25 12:45:34','issued','2026-11-25 12:45:34','2026-11-25 12:45:34'),
(33,138,33,1,'YCBN-ADM-2026-0029','ADM-6525EE892D2E','2026-11-25 12:45:49','issued','2026-11-25 12:45:49','2026-11-25 12:45:49'),
(34,160,35,1,'YCBN-ADM-2026-0030','ADM-27A5BEF0B521','2026-11-25 12:49:03','issued','2026-11-25 12:49:03','2026-11-25 12:49:03'),
(35,162,36,1,'YCBN-ADM-2026-0031','ADM-F1D9E697AA7F','2026-11-25 12:49:18','issued','2026-11-25 12:49:18','2026-11-25 12:49:18'),
(36,184,38,1,'YCBN-ADM-2026-0032','ADM-ADE0367E45D1','2026-11-25 13:07:38','issued','2026-11-25 13:07:38','2026-11-25 13:07:38'),
(37,186,39,1,'YCBN-ADM-2026-0033','ADM-7F2F8DA3570B','2026-11-25 13:07:51','issued','2026-11-25 13:07:51','2026-11-25 13:07:51'),
(38,6,42,11,'YCBN-ADM-2026-0034','ADM-9804BDDD03D8','2026-11-28 15:49:53','issued','2026-11-28 15:49:53','2026-11-28 15:49:53');
/*!40000 ALTER TABLE `admission_letters` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `alumni_profiles`
--

DROP TABLE IF EXISTS `alumni_profiles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `alumni_profiles` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL,
  `graduation_year` year(4) DEFAULT NULL,
  `employment_status` enum('employed','self_employed','studying','unemployed') DEFAULT NULL,
  `employer` varchar(150) DEFAULT NULL,
  `job_title` varchar(150) DEFAULT NULL,
  `linkedin` varchar(255) DEFAULT NULL,
  `bio` text DEFAULT NULL,
  `is_public` tinyint(1) NOT NULL DEFAULT 1,
  `status` enum('pending','approved','hidden') NOT NULL DEFAULT 'pending',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_id` (`user_id`),
  CONSTRAINT `fk_alumni_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `alumni_profiles`
--

LOCK TABLES `alumni_profiles` WRITE;
/*!40000 ALTER TABLE `alumni_profiles` DISABLE KEYS */;
/*!40000 ALTER TABLE `alumni_profiles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `announcements`
--

DROP TABLE IF EXISTS `announcements`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `announcements` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `author_id` int(10) unsigned NOT NULL,
  `course_id` int(10) unsigned DEFAULT NULL,
  `title` varchar(200) NOT NULL,
  `content` text NOT NULL,
  `type` enum('general','course','system') NOT NULL DEFAULT 'general',
  `audience` enum('all','students','instructors') NOT NULL DEFAULT 'all',
  `published_at` datetime DEFAULT NULL,
  `status` enum('draft','published') NOT NULL DEFAULT 'published',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `fk_ann_author` (`author_id`),
  KEY `fk_ann_course` (`course_id`),
  KEY `idx_ann_status` (`status`,`published_at`),
  CONSTRAINT `fk_ann_author` FOREIGN KEY (`author_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_ann_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `announcements`
--

LOCK TABLES `announcements` WRITE;
/*!40000 ALTER TABLE `announcements` DISABLE KEYS */;
INSERT INTO `announcements` VALUES
(1,1,NULL,'Welcome to the Career & Leadership Academy','Welcome to the Academy! Orientation materials for your current intake are now available in your dashboard.','general','all','2026-11-22 10:14:57','published','2026-11-25 10:14:57','2026-11-25 10:58:12'),
(2,3,1,'Live sessions for the current intake','Live online sessions for the current intake are listed in your dashboard. The joining link and session plan are in your course materials.','course','students','2026-11-23 10:14:57','published','2026-11-25 10:14:57','2026-11-25 16:35:28'),
(3,4,1,'AI and digital skills resources','Additional practice resources have been added to the AI & Digital Skills learning area.','course','students','2026-11-24 10:14:57','published','2026-11-25 10:14:57','2026-11-25 15:12:25'),
(4,2,NULL,'Payment verification turnaround','Airtel Money Pay confirmations are verified within one business day. Send your payment details to info@ycbn.org with your full name.','system','all','2026-11-20 10:14:57','published','2026-11-25 10:14:57','2026-11-25 10:14:57');
/*!40000 ALTER TABLE `announcements` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `api_tokens`
--

DROP TABLE IF EXISTS `api_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `api_tokens` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL,
  `name` varchar(100) NOT NULL,
  `token_hash` varchar(64) NOT NULL,
  `last_used_at` datetime DEFAULT NULL,
  `expires_at` datetime DEFAULT NULL,
  `status` enum('active','revoked') NOT NULL DEFAULT 'active',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `token_hash` (`token_hash`),
  KEY `fk_api_user` (`user_id`),
  CONSTRAINT `fk_api_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `api_tokens`
--

LOCK TABLES `api_tokens` WRITE;
/*!40000 ALTER TABLE `api_tokens` DISABLE KEYS */;
/*!40000 ALTER TABLE `api_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `assignment_submissions`
--

DROP TABLE IF EXISTS `assignment_submissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `assignment_submissions` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `assignment_id` int(10) unsigned NOT NULL,
  `student_id` int(10) unsigned NOT NULL,
  `enrollment_id` int(10) unsigned DEFAULT NULL,
  `file_path` varchar(255) DEFAULT NULL,
  `comment` text DEFAULT NULL,
  `submitted_at` datetime NOT NULL DEFAULT current_timestamp(),
  `status` enum('submitted','under_review','graded','returned') NOT NULL DEFAULT 'submitted',
  `score` decimal(6,2) DEFAULT NULL,
  `feedback` text DEFAULT NULL,
  `graded_by` int(10) unsigned DEFAULT NULL,
  `graded_at` datetime DEFAULT NULL,
  `attempts` tinyint(3) unsigned NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_assignment_submission` (`assignment_id`,`student_id`),
  KEY `fk_as_enrollment` (`enrollment_id`),
  KEY `fk_as_grader` (`graded_by`),
  KEY `idx_as_status` (`status`),
  KEY `idx_as_student_status` (`student_id`,`status`),
  CONSTRAINT `fk_as_assignment` FOREIGN KEY (`assignment_id`) REFERENCES `assignments` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_as_enrollment` FOREIGN KEY (`enrollment_id`) REFERENCES `enrollments` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_as_grader` FOREIGN KEY (`graded_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_as_student` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `assignment_submissions`
--

LOCK TABLES `assignment_submissions` WRITE;
/*!40000 ALTER TABLE `assignment_submissions` DISABLE KEYS */;
INSERT INTO `assignment_submissions` VALUES
(1,1,6,1,NULL,'My first career reflection.','2026-11-25 10:14:57','graded',82.00,'Clear strengths. Make your next step more specific.',3,'2026-11-22 10:14:57',1,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(2,1,7,4,NULL,'Please review my reflection.','2026-11-25 10:14:57','submitted',NULL,NULL,NULL,NULL,1,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(3,3,10,8,NULL,'Leadership scenario attached.','2026-11-25 10:14:57','graded',90.00,'Thoughtful answer. Include one more real example.',3,'2026-11-23 10:14:57',1,'2026-11-25 10:14:57','2026-11-25 10:14:57');
/*!40000 ALTER TABLE `assignment_submissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `assignments`
--

DROP TABLE IF EXISTS `assignments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `assignments` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `course_id` int(10) unsigned NOT NULL,
  `module_id` int(10) unsigned DEFAULT NULL,
  `instructor_id` int(10) unsigned DEFAULT NULL,
  `title` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `instructions` text DEFAULT NULL,
  `due_date` datetime DEFAULT NULL,
  `max_score` decimal(6,2) NOT NULL DEFAULT 100.00,
  `rubric_id` int(10) unsigned DEFAULT NULL,
  `allowed_extensions` varchar(255) NOT NULL DEFAULT 'pdf,doc,docx,jpg,png',
  `max_file_size` int(10) unsigned NOT NULL DEFAULT 15728640,
  `allow_late` tinyint(1) NOT NULL DEFAULT 0,
  `status` enum('draft','published','closed') NOT NULL DEFAULT 'published',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `fk_assign_module` (`module_id`),
  KEY `fk_assign_instructor` (`instructor_id`),
  KEY `idx_assign_course` (`course_id`),
  CONSTRAINT `fk_assign_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_assign_instructor` FOREIGN KEY (`instructor_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_assign_module` FOREIGN KEY (`module_id`) REFERENCES `course_modules` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `assignments`
--

LOCK TABLES `assignments` WRITE;
/*!40000 ALTER TABLE `assignments` DISABLE KEYS */;
INSERT INTO `assignments` VALUES
(1,1,1,3,'Personal development reflection','Describe your strengths, your goals and the leadership habit you most want to build.','Upload a PDF or Word document of at least 400 words.','2026-12-05 10:14:57',100.00,NULL,'pdf,doc,docx',15728640,0,'published','2026-11-25 10:14:57','2026-11-25 15:14:03'),
(2,1,2,4,'AI and digital skills task','Complete the practical spreadsheet and AI-assistance exercise.','Upload your completed spreadsheet as PDF or XLSX.','2026-12-13 10:14:57',50.00,NULL,'pdf,xlsx,xls,docx',15728640,0,'published','2026-11-25 10:14:57','2026-11-25 15:14:03'),
(3,1,4,3,'Public speaking plan','Outline a three-minute talk on a topic you care about, with an opening, three points and a close.','Upload a short written response as PDF or DOCX.','2026-12-02 10:14:57',100.00,NULL,'pdf,doc,docx',15728640,0,'published','2026-11-25 10:14:57','2026-11-25 15:14:03');
/*!40000 ALTER TABLE `assignments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `backups`
--

DROP TABLE IF EXISTS `backups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `backups` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `filename` varchar(180) NOT NULL,
  `size_bytes` int(10) unsigned NOT NULL DEFAULT 0,
  `created_by` int(10) unsigned DEFAULT NULL,
  `status` enum('complete','failed') NOT NULL DEFAULT 'complete',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `filename` (`filename`),
  KEY `idx_backup_created` (`created_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `backups`
--

LOCK TABLES `backups` WRITE;
/*!40000 ALTER TABLE `backups` DISABLE KEYS */;
/*!40000 ALTER TABLE `backups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `calendar_events`
--

DROP TABLE IF EXISTS `calendar_events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `calendar_events` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `event_type` enum('class','exam','assignment','holiday','general') NOT NULL DEFAULT 'general',
  `starts_at` datetime NOT NULL,
  `ends_at` datetime DEFAULT NULL,
  `course_id` int(10) unsigned DEFAULT NULL,
  `cohort_id` int(10) unsigned DEFAULT NULL,
  `instructor_id` int(10) unsigned DEFAULT NULL,
  `location` varchar(150) DEFAULT NULL,
  `created_by` int(10) unsigned DEFAULT NULL,
  `status` enum('draft','published','cancelled') NOT NULL DEFAULT 'published',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `fk_cal_course` (`course_id`),
  KEY `fk_cal_cohort` (`cohort_id`),
  KEY `fk_cal_instructor` (`instructor_id`),
  KEY `idx_cal_start` (`starts_at`,`status`),
  CONSTRAINT `fk_cal_cohort` FOREIGN KEY (`cohort_id`) REFERENCES `cohorts` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_cal_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_cal_instructor` FOREIGN KEY (`instructor_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `calendar_events`
--

LOCK TABLES `calendar_events` WRITE;
/*!40000 ALTER TABLE `calendar_events` DISABLE KEYS */;
/*!40000 ALTER TABLE `calendar_events` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `certificate_renewals`
--

DROP TABLE IF EXISTS `certificate_renewals`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `certificate_renewals` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `certificate_id` int(10) unsigned NOT NULL,
  `student_id` int(10) unsigned NOT NULL,
  `reason` text DEFAULT NULL,
  `status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  `reviewed_by` int(10) unsigned DEFAULT NULL,
  `review_notes` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `decided_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_renew_cert` (`certificate_id`),
  KEY `fk_renew_student` (`student_id`),
  KEY `idx_renew_status` (`status`),
  CONSTRAINT `fk_renew_cert` FOREIGN KEY (`certificate_id`) REFERENCES `certificates` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_renew_student` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `certificate_renewals`
--

LOCK TABLES `certificate_renewals` WRITE;
/*!40000 ALTER TABLE `certificate_renewals` DISABLE KEYS */;
/*!40000 ALTER TABLE `certificate_renewals` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `certificate_verifications`
--

DROP TABLE IF EXISTS `certificate_verifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `certificate_verifications` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `certificate_id` int(10) unsigned DEFAULT NULL,
  `code_checked` varchar(80) DEFAULT NULL,
  `verifier_name` varchar(120) DEFAULT NULL,
  `verifier_email` varchar(150) DEFAULT NULL,
  `verifier_ip` varchar(45) DEFAULT NULL,
  `result` enum('valid','invalid','revoked') NOT NULL DEFAULT 'invalid',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `fk_cv_certificate` (`certificate_id`),
  KEY `idx_cv_result` (`result`),
  CONSTRAINT `fk_cv_certificate` FOREIGN KEY (`certificate_id`) REFERENCES `certificates` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `certificate_verifications`
--

LOCK TABLES `certificate_verifications` WRITE;
/*!40000 ALTER TABLE `certificate_verifications` DISABLE KEYS */;
INSERT INTO `certificate_verifications` VALUES
(1,1,'VER-8F3A2C91B7',NULL,NULL,'127.0.0.1','valid','2026-11-25 10:15:04'),
(2,NULL,'VER-SMOKE123456',NULL,NULL,'127.0.0.1','invalid','2026-11-25 10:15:04'),
(3,1,'VER-8F3A2C91B7',NULL,NULL,'127.0.0.1','valid','2026-11-25 10:23:26'),
(4,NULL,'VER-SMOKE123456',NULL,NULL,'127.0.0.1','invalid','2026-11-25 10:23:27'),
(5,1,'VER-8F3A2C91B7',NULL,NULL,'127.0.0.1','valid','2026-11-25 10:30:52'),
(6,NULL,'VER-SMOKE123456',NULL,NULL,'127.0.0.1','invalid','2026-11-25 10:30:52'),
(7,1,'VER-8F3A2C91B7',NULL,NULL,'127.0.0.1','valid','2026-11-25 10:46:18'),
(8,NULL,'VER-SMOKE123456',NULL,NULL,'127.0.0.1','invalid','2026-11-25 10:46:18'),
(9,1,'VER-8F3A2C91B7',NULL,NULL,'127.0.0.1','valid','2026-11-25 10:51:50'),
(10,NULL,'VER-SMOKE123456',NULL,NULL,'127.0.0.1','invalid','2026-11-25 10:51:50'),
(11,1,'VER-8F3A2C91B7',NULL,NULL,'127.0.0.1','valid','2026-11-25 11:02:34'),
(12,NULL,'VER-SMOKE123456',NULL,NULL,'127.0.0.1','invalid','2026-11-25 11:02:34'),
(13,1,'VER-8F3A2C91B7',NULL,NULL,'127.0.0.1','valid','2026-11-25 11:04:50'),
(14,NULL,'VER-SMOKE123456',NULL,NULL,'127.0.0.1','invalid','2026-11-25 11:04:50'),
(15,1,'VER-8F3A2C91B7',NULL,NULL,'127.0.0.1','valid','2026-11-25 11:07:52'),
(16,NULL,'VER-SMOKE123456',NULL,NULL,'127.0.0.1','invalid','2026-11-25 11:07:52'),
(17,1,'VER-8F3A2C91B7',NULL,NULL,'127.0.0.1','valid','2026-11-25 11:08:38'),
(18,NULL,'VER-SMOKE123456',NULL,NULL,'127.0.0.1','invalid','2026-11-25 11:08:38'),
(19,1,'VER-8F3A2C91B7',NULL,NULL,'127.0.0.1','valid','2026-11-25 11:09:52'),
(20,NULL,'VER-SMOKE123456',NULL,NULL,'127.0.0.1','invalid','2026-11-25 11:09:53'),
(21,1,'VER-8F3A2C91B7',NULL,NULL,'127.0.0.1','valid','2026-11-25 11:10:46'),
(22,NULL,'VER-SMOKE123456',NULL,NULL,'127.0.0.1','invalid','2026-11-25 11:10:46'),
(23,1,'VER-8F3A2C91B7',NULL,NULL,'127.0.0.1','valid','2026-11-25 12:09:51'),
(24,NULL,'VER-SMOKE123456',NULL,NULL,'127.0.0.1','invalid','2026-11-25 12:09:51'),
(25,1,'VER-8F3A2C91B7',NULL,NULL,'127.0.0.1','valid','2026-11-25 12:45:39'),
(26,NULL,'VER-SMOKE123456',NULL,NULL,'127.0.0.1','invalid','2026-11-25 12:45:40'),
(27,1,'VER-8F3A2C91B7',NULL,NULL,'127.0.0.1','valid','2026-11-25 12:49:09'),
(28,NULL,'VER-SMOKE123456',NULL,NULL,'127.0.0.1','invalid','2026-11-25 12:49:09'),
(29,1,'VER-8F3A2C91B7',NULL,NULL,'127.0.0.1','valid','2026-11-25 13:07:43'),
(30,NULL,'VER-SMOKE123456',NULL,NULL,'127.0.0.1','invalid','2026-11-25 13:07:43');
/*!40000 ALTER TABLE `certificate_verifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `certificates`
--

DROP TABLE IF EXISTS `certificates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `certificates` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `student_id` int(10) unsigned NOT NULL,
  `course_id` int(10) unsigned NOT NULL,
  `enrollment_id` int(10) unsigned NOT NULL,
  `certificate_number` varchar(80) NOT NULL,
  `verification_code` varchar(80) NOT NULL,
  `completion_date` date NOT NULL,
  `expires_at` date DEFAULT NULL,
  `renewal_count` int(10) unsigned NOT NULL DEFAULT 0,
  `issued_at` datetime NOT NULL DEFAULT current_timestamp(),
  `issued_by` int(10) unsigned DEFAULT NULL,
  `status` enum('active','revoked') NOT NULL DEFAULT 'active',
  `revoked_at` datetime DEFAULT NULL,
  `revoked_by` int(10) unsigned DEFAULT NULL,
  `revoke_reason` text DEFAULT NULL,
  `file_path` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `enrollment_id` (`enrollment_id`),
  UNIQUE KEY `certificate_number` (`certificate_number`),
  UNIQUE KEY `verification_code` (`verification_code`),
  KEY `fk_cert_student` (`student_id`),
  KEY `fk_cert_course` (`course_id`),
  KEY `fk_cert_issuer` (`issued_by`),
  KEY `fk_cert_revoker` (`revoked_by`),
  CONSTRAINT `fk_cert_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_cert_enrollment` FOREIGN KEY (`enrollment_id`) REFERENCES `enrollments` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_cert_issuer` FOREIGN KEY (`issued_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_cert_revoker` FOREIGN KEY (`revoked_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_cert_student` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=50 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `certificates`
--

LOCK TABLES `certificates` WRITE;
/*!40000 ALTER TABLE `certificates` DISABLE KEYS */;
INSERT INTO `certificates` VALUES
(1,6,1,1,'YCBN-CERT-2026-0001','VER-8F3A2C91B7','2026-10-26',NULL,0,'2026-11-25 10:14:57',1,'active',NULL,NULL,NULL,NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(2,10,1,8,'YCBN-CERT-2026-0002','VER-4D7E1A62C9','2026-10-31',NULL,0,'2026-11-25 10:14:57',1,'active',NULL,NULL,NULL,NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(3,24,1,12,'YCBN-CERT-2026-0003','VER-69019277D939','2026-11-25',NULL,0,'2026-11-25 10:15:04',1,'active',NULL,NULL,NULL,NULL,'2026-11-25 10:15:04','2026-11-25 10:15:04'),
(10,48,1,15,'YCBN-CERT-2026-0004','VER-1CA7FCF2E25A','2026-11-25',NULL,0,'2026-11-25 10:23:26',1,'active',NULL,NULL,NULL,NULL,'2026-11-25 10:23:26','2026-11-25 10:23:26'),
(11,50,1,16,'YCBN-CERT-2026-0005','VER-28C4D31BE2BE','2026-11-25',NULL,0,'2026-11-25 10:30:51',1,'active',NULL,NULL,NULL,NULL,'2026-11-25 10:30:51','2026-11-25 10:30:51'),
(12,52,1,17,'YCBN-CERT-2026-0006','VER-AA1A0C3DADAC','2026-11-25',NULL,0,'2026-11-25 10:46:18',1,'active',NULL,NULL,NULL,NULL,'2026-11-25 10:46:18','2026-11-25 10:46:18'),
(13,54,1,18,'YCBN-CERT-2026-0007','VER-4E209CAF4754','2026-11-25',NULL,0,'2026-11-25 10:51:50',1,'active',NULL,NULL,NULL,NULL,'2026-11-25 10:51:50','2026-11-25 10:51:50'),
(14,56,1,19,'YCBN-CERT-2026-0008','VER-2DE024E42BEA','2026-11-25',NULL,0,'2026-11-25 11:02:33',1,'active',NULL,NULL,NULL,NULL,'2026-11-25 11:02:33','2026-11-25 11:02:33'),
(21,80,1,22,'YCBN-CERT-2026-0009','VER-F6BBC15F279A','2026-11-25',NULL,0,'2026-11-25 11:04:49',1,'active',NULL,NULL,NULL,NULL,'2026-11-25 11:04:49','2026-11-25 11:04:49'),
(22,82,1,23,'YCBN-CERT-2026-0010','VER-9D48239E27BF','2026-11-25',NULL,0,'2026-11-25 11:07:51',1,'active',NULL,NULL,NULL,NULL,'2026-11-25 11:07:51','2026-11-25 11:07:51'),
(23,84,1,24,'YCBN-CERT-2026-0011','VER-18FFA8329DE8','2026-11-25',NULL,0,'2026-11-25 11:08:37',1,'active',NULL,NULL,NULL,NULL,'2026-11-25 11:08:37','2026-11-25 11:08:37'),
(24,86,1,25,'YCBN-CERT-2026-0012','VER-D8EB96E8CEEC','2026-11-25',NULL,0,'2026-11-25 11:09:52',1,'active',NULL,NULL,NULL,NULL,'2026-11-25 11:09:52','2026-11-25 11:09:52'),
(25,88,1,26,'YCBN-CERT-2026-0013','VER-A7610BC4C8BF','2026-11-25',NULL,0,'2026-11-25 11:10:45',1,'active',NULL,NULL,NULL,NULL,'2026-11-25 11:10:45','2026-11-25 11:10:45'),
(27,112,1,29,'YCBN-CERT-2026-0014','VER-55397A65F06E','2026-11-25',NULL,0,'2026-11-25 12:09:50',1,'active',NULL,NULL,NULL,NULL,'2026-11-25 12:09:50','2026-11-25 12:09:50'),
(34,136,1,32,'YCBN-CERT-2026-0015','VER-B2969550CF8A','2026-11-25',NULL,0,'2026-11-25 12:45:39',1,'active',NULL,NULL,NULL,NULL,'2026-11-25 12:45:39','2026-11-25 12:45:39'),
(41,160,1,35,'YCBN-CERT-2026-0016','VER-1DBB2BD08EC6','2026-11-25',NULL,0,'2026-11-25 12:49:08',1,'active',NULL,NULL,NULL,NULL,'2026-11-25 12:49:08','2026-11-25 12:49:08'),
(48,184,1,38,'YCBN-CERT-2026-0017','VER-8C421CFD0C7A','2026-11-25',NULL,0,'2026-11-25 13:07:42',1,'active',NULL,NULL,NULL,NULL,'2026-11-25 13:07:42','2026-11-25 13:07:42');
/*!40000 ALTER TABLE `certificates` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `classroom_messages`
--

DROP TABLE IF EXISTS `classroom_messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `classroom_messages` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `session_id` int(10) unsigned NOT NULL,
  `user_id` int(10) unsigned NOT NULL,
  `role` enum('instructor','student') NOT NULL,
  `message` varchar(1000) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `fk_cm_user` (`user_id`),
  KEY `idx_cm_timeline` (`session_id`,`id`),
  CONSTRAINT `fk_cm_session` FOREIGN KEY (`session_id`) REFERENCES `classroom_sessions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_cm_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `classroom_messages`
--

LOCK TABLES `classroom_messages` WRITE;
/*!40000 ALTER TABLE `classroom_messages` DISABLE KEYS */;
INSERT INTO `classroom_messages` VALUES
(1,1,6,'student','Hello class <b>test</b> — can you hear me?','2026-11-25 10:15:10'),
(2,1,3,'instructor','Yes, loud and clear — welcome!','2026-11-25 10:15:10'),
(3,1,6,'student','Hello class <b>test</b> — can you hear me?','2026-11-25 11:02:40'),
(4,1,3,'instructor','Yes, loud and clear — welcome!','2026-11-25 11:02:40'),
(5,1,6,'student','Hello class <b>test</b> — can you hear me?','2026-11-25 11:10:52'),
(6,1,3,'instructor','Yes, loud and clear — welcome!','2026-11-25 11:10:52'),
(7,1,6,'student','Hello class <b>test</b> — can you hear me?','2026-11-25 12:09:57'),
(8,1,3,'instructor','Yes, loud and clear — welcome!','2026-11-25 12:09:57'),
(9,1,6,'student','Hello class <b>test</b> — can you hear me?','2026-11-25 12:45:46'),
(10,1,3,'instructor','Yes, loud and clear — welcome!','2026-11-25 12:45:46'),
(11,1,6,'student','Hello class <b>test</b> — can you hear me?','2026-11-25 12:49:15'),
(12,1,3,'instructor','Yes, loud and clear — welcome!','2026-11-25 12:49:15'),
(13,1,6,'student','Hello class <b>test</b> — can you hear me?','2026-11-25 13:07:49'),
(14,1,3,'instructor','Yes, loud and clear — welcome!','2026-11-25 13:07:49');
/*!40000 ALTER TABLE `classroom_messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `classroom_participants`
--

DROP TABLE IF EXISTS `classroom_participants`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `classroom_participants` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `session_id` int(10) unsigned NOT NULL,
  `user_id` int(10) unsigned NOT NULL,
  `role` enum('instructor','student') NOT NULL,
  `last_seen_at` datetime NOT NULL DEFAULT current_timestamp(),
  `left_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_classroom_participant` (`session_id`,`user_id`),
  KEY `fk_cp_user` (`user_id`),
  KEY `idx_cp_active` (`session_id`,`last_seen_at`),
  CONSTRAINT `fk_cp_session` FOREIGN KEY (`session_id`) REFERENCES `classroom_sessions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_cp_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `classroom_participants`
--

LOCK TABLES `classroom_participants` WRITE;
/*!40000 ALTER TABLE `classroom_participants` DISABLE KEYS */;
INSERT INTO `classroom_participants` VALUES
(1,1,6,'student','2026-11-25 13:07:49','2026-11-25 13:07:49','2026-11-25 10:15:09'),
(2,1,3,'instructor','2026-11-25 12:09:57','2026-11-25 12:09:58','2026-11-25 10:58:45');
/*!40000 ALTER TABLE `classroom_participants` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `classroom_sessions`
--

DROP TABLE IF EXISTS `classroom_sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `classroom_sessions` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `course_id` int(10) unsigned NOT NULL,
  `instructor_id` int(10) unsigned NOT NULL,
  `title` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `scheduled_at` datetime DEFAULT NULL,
  `starts_at` datetime DEFAULT NULL,
  `ends_at` datetime DEFAULT NULL,
  `status` enum('scheduled','live','ended') NOT NULL DEFAULT 'scheduled',
  `recording_path` varchar(255) DEFAULT NULL,
  `recording_mime` varchar(80) DEFAULT 'video/webm',
  `recording_size` int(10) unsigned DEFAULT NULL,
  `recording_status` enum('none','uploading','ready','failed') NOT NULL DEFAULT 'none',
  `duration_seconds` int(10) unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_classroom_course_status` (`course_id`,`status`),
  KEY `idx_classroom_instructor_scheduled` (`instructor_id`,`scheduled_at`),
  CONSTRAINT `fk_classroom_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_classroom_instructor` FOREIGN KEY (`instructor_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `classroom_sessions`
--

LOCK TABLES `classroom_sessions` WRITE;
/*!40000 ALTER TABLE `classroom_sessions` DISABLE KEYS */;
INSERT INTO `classroom_sessions` VALUES
(1,1,3,'Session 1: Leadership & Personal Development','Join the live online room for guided goal setting and questions.','2026-11-26 10:14:57','2026-11-25 13:07:50','2026-11-25 13:07:50','ended',NULL,'video/webm',NULL,'none',NULL,'2026-11-25 10:14:57','2026-11-25 16:35:28'),
(5,1,3,'YCBN Career & Leadership Academy — current intake','YCBN Career & Leadership Academy','2026-11-25 11:14:00',NULL,NULL,'scheduled',NULL,'video/webm',NULL,'none',NULL,'2026-11-25 11:14:30','2026-11-25 15:14:03');
/*!40000 ALTER TABLE `classroom_sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `classroom_signals`
--

DROP TABLE IF EXISTS `classroom_signals`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `classroom_signals` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `session_id` int(10) unsigned NOT NULL,
  `from_user_id` int(10) unsigned NOT NULL,
  `to_user_id` int(10) unsigned NOT NULL,
  `kind` enum('hello','offer','answer','candidate','leave') NOT NULL,
  `payload` mediumtext DEFAULT NULL,
  `consumed_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `fk_cs_from` (`from_user_id`),
  KEY `fk_cs_to` (`to_user_id`),
  KEY `idx_cs_delivery` (`session_id`,`to_user_id`,`consumed_at`,`id`),
  CONSTRAINT `fk_cs_from` FOREIGN KEY (`from_user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_cs_session` FOREIGN KEY (`session_id`) REFERENCES `classroom_sessions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_cs_to` FOREIGN KEY (`to_user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `classroom_signals`
--

LOCK TABLES `classroom_signals` WRITE;
/*!40000 ALTER TABLE `classroom_signals` DISABLE KEYS */;
/*!40000 ALTER TABLE `classroom_signals` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cohorts`
--

DROP TABLE IF EXISTS `cohorts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `cohorts` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `intake_id` int(10) unsigned NOT NULL,
  `course_id` int(10) unsigned NOT NULL,
  `name` varchar(120) NOT NULL,
  `capacity` int(10) unsigned DEFAULT NULL,
  `status` enum('planned','open','closed') NOT NULL DEFAULT 'open',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_cohort` (`intake_id`,`course_id`,`name`),
  KEY `fk_cohort_course` (`course_id`),
  CONSTRAINT `fk_cohort_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_cohort_intake` FOREIGN KEY (`intake_id`) REFERENCES `intakes` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cohorts`
--

LOCK TABLES `cohorts` WRITE;
/*!40000 ALTER TABLE `cohorts` DISABLE KEYS */;
/*!40000 ALTER TABLE `cohorts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `consents`
--

DROP TABLE IF EXISTS `consents`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `consents` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL,
  `kind` enum('terms','privacy','marketing') NOT NULL,
  `accepted` tinyint(1) NOT NULL DEFAULT 1,
  `accepted_at` datetime DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_consent` (`user_id`,`kind`),
  CONSTRAINT `fk_consent_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `consents`
--

LOCK TABLES `consents` WRITE;
/*!40000 ALTER TABLE `consents` DISABLE KEYS */;
/*!40000 ALTER TABLE `consents` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `contact_inquiries`
--

DROP TABLE IF EXISTS `contact_inquiries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `contact_inquiries` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(120) NOT NULL,
  `email` varchar(150) NOT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `subject` varchar(200) NOT NULL,
  `message` text NOT NULL,
  `status` enum('new','contacted','closed') NOT NULL DEFAULT 'new',
  `handled_by` int(10) unsigned DEFAULT NULL,
  `replied_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `fk_inquiry_handler` (`handled_by`),
  KEY `idx_inquiry_status` (`status`),
  CONSTRAINT `fk_inquiry_handler` FOREIGN KEY (`handled_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `contact_inquiries`
--

LOCK TABLES `contact_inquiries` WRITE;
/*!40000 ALTER TABLE `contact_inquiries` DISABLE KEYS */;
INSERT INTO `contact_inquiries` VALUES
(1,'Hassan Musa','hassan.musa@example.com','+256700400001','Registration help','How do I complete the Airtel Money payment and send my confirmation?','new',NULL,NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(2,'Nora Kemigisa','nora.k@example.com','+256700400002','Supported places','Do you have supported places for participants who cannot afford the fee?','contacted',NULL,NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(3,'Samuel Ore','samuel.ore@example.com','+254700400003','Group sponsorship','Can an organisation sponsor a group of participants?','closed',NULL,NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(4,'Niringiyimaana Emmanuel','emmanuelniringiyimaana@gmail.com','0706131928','Information Systems','Questions about the Academy, registration, payments or sponsoring participants? Send us a message.','new',NULL,NULL,'2026-11-25 11:07:19','2026-11-25 11:07:19');
/*!40000 ALTER TABLE `contact_inquiries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `coupons`
--

DROP TABLE IF EXISTS `coupons`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `coupons` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(40) NOT NULL,
  `type` enum('percent','fixed') NOT NULL DEFAULT 'percent',
  `value` decimal(10,2) NOT NULL,
  `course_id` int(10) unsigned DEFAULT NULL,
  `max_uses` int(10) unsigned DEFAULT NULL,
  `used_count` int(10) unsigned NOT NULL DEFAULT 0,
  `starts_at` datetime DEFAULT NULL,
  `expires_at` datetime DEFAULT NULL,
  `status` enum('active','disabled') NOT NULL DEFAULT 'active',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `code` (`code`),
  KEY `fk_coupon_course` (`course_id`),
  CONSTRAINT `fk_coupon_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `coupons`
--

LOCK TABLES `coupons` WRITE;
/*!40000 ALTER TABLE `coupons` DISABLE KEYS */;
/*!40000 ALTER TABLE `coupons` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `course_categories`
--

DROP TABLE IF EXISTS `course_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `course_categories` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(120) NOT NULL,
  `slug` varchar(120) NOT NULL,
  `description` text DEFAULT NULL,
  `icon` varchar(60) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `status` enum('active','inactive') NOT NULL DEFAULT 'active',
  `sort_order` int(10) unsigned NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`),
  UNIQUE KEY `slug` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `course_categories`
--

LOCK TABLES `course_categories` WRITE;
/*!40000 ALTER TABLE `course_categories` DISABLE KEYS */;
INSERT INTO `course_categories` VALUES
(1,'Leadership & Personal Development','leadership-personal-development','Self-awareness, goal setting, decision-making and leading others with integrity — the foundation area of the Academy.','users',NULL,'active',1,'2026-11-25 10:14:57','2026-11-25 15:10:44'),
(2,'Career Guidance & Personal Development','career-guidance-personal-development','Understand your strengths and map a direction that fits your circumstances','target',NULL,'inactive',2,'2026-11-25 10:14:57','2026-11-25 15:10:44'),
(3,'Preparing for University','preparing-for-university','Applications, finances and making the most of higher education','globe',NULL,'inactive',3,'2026-11-25 10:14:57','2026-11-25 15:10:44'),
(4,'Scholarship Opportunities','scholarship-opportunities','Finding funding and writing strong scholarship applications','award',NULL,'inactive',4,'2026-11-25 10:14:57','2026-11-25 15:10:44'),
(5,'Universities & Course Choices','universities-course-choices','Compare institutions, courses and real career pathways','book',NULL,'inactive',5,'2026-11-25 10:14:57','2026-11-25 15:10:44'),
(6,'Advanced AI & Computer Skills','advanced-ai-computer-skills','Practical digital and AI skills for study, work and business','briefcase',NULL,'inactive',6,'2026-11-25 10:14:57','2026-11-25 15:10:44'),
(7,'Leadership Skills & Teamwork','leadership-skills-teamwork','Communication, self-leadership, collaboration and integrity','users',NULL,'inactive',7,'2026-11-25 10:14:57','2026-11-25 15:10:44'),
(8,'General Consultation','general-consultation','Open academic and career consultation with the facilitators','clipboard',NULL,'inactive',8,'2026-11-25 10:14:57','2026-11-25 15:10:44'),
(9,'Academic Consultation','academic-consultation','Focused guidance on study choices and progression routes','chart',NULL,'inactive',9,'2026-11-25 10:14:57','2026-11-25 15:10:44'),
(10,'Smoke Test Category','smoke-test-category','Created by the automated smoke test','book',NULL,'inactive',9,'2026-11-25 10:15:00','2026-11-25 15:10:51'),
(11,'AI & Digital Skills','ai-digital-skills','Practical AI and computer skills for study, work and business, from everyday office tools to emerging AI assistants.','briefcase',NULL,'active',2,'2026-11-25 15:10:44','2026-11-25 15:10:44'),
(12,'Financial Literacy & Entrepreneurship','financial-literacy-entrepreneurship','Budgeting, saving, managing money and turning a small idea into a viable business.','coins',NULL,'active',3,'2026-11-25 15:10:44','2026-11-25 15:10:44'),
(13,'Communication & Public Speaking','communication-public-speaking','Speaking clearly and confidently in public, writing well and putting your point across to any audience.','megaphone',NULL,'active',4,'2026-11-25 15:10:44','2026-11-25 15:10:44'),
(14,'Career Development','career-development','Choosing a career path and getting there — self-assessment, university and course choices, scholarship applications, CVs, interviews and workplace readiness.','route',NULL,'active',5,'2026-11-25 15:10:44','2026-11-25 15:10:44'),
(15,'Digital Citizenship & Online Safety','digital-citizenship-online-safety','Using the internet responsibly and safely: privacy, digital footprints, online scams, misinformation and respectful conduct online.','shield',NULL,'active',6,'2026-11-25 15:10:44','2026-11-25 15:10:44'),
(16,'Civic Education & Social Responsibility','civic-education-social-responsibility','Understanding your rights and duties, how communities and government work, and how to take part and serve responsibly.','globe',NULL,'active',7,'2026-11-25 15:10:44','2026-11-25 15:10:44'),
(17,'Climate Action & Job Creation','climate-action-job-creation','Understanding climate change and building green skills, sustainable livelihoods and enterprises that create jobs.','leaf',NULL,'active',8,'2026-11-25 15:10:44','2026-11-25 15:10:44'),
(18,'Personal Branding & Professional Networking','personal-branding-professional-networking','Building a clear personal brand, an online presence and the professional relationships that support your next step.','user',NULL,'active',9,'2026-11-28 15:38:01','2026-11-28 15:38:01');
/*!40000 ALTER TABLE `course_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `course_instructors`
--

DROP TABLE IF EXISTS `course_instructors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `course_instructors` (
  `course_id` int(10) unsigned NOT NULL,
  `instructor_id` int(10) unsigned NOT NULL,
  `is_lead` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`course_id`,`instructor_id`),
  KEY `fk_ci_instructor` (`instructor_id`),
  CONSTRAINT `fk_ci_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_ci_instructor` FOREIGN KEY (`instructor_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `course_instructors`
--

LOCK TABLES `course_instructors` WRITE;
/*!40000 ALTER TABLE `course_instructors` DISABLE KEYS */;
INSERT INTO `course_instructors` VALUES
(1,3,1),
(1,4,0),
(1,5,0),
(10,3,1),
(11,208,1);
/*!40000 ALTER TABLE `course_instructors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `course_modules`
--

DROP TABLE IF EXISTS `course_modules`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `course_modules` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `course_id` int(10) unsigned NOT NULL,
  `title` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `sort_order` int(10) unsigned NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_modules_course_order` (`course_id`,`sort_order`),
  CONSTRAINT `fk_modules_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `course_modules`
--

LOCK TABLES `course_modules` WRITE;
/*!40000 ALTER TABLE `course_modules` DISABLE KEYS */;
INSERT INTO `course_modules` VALUES
(1,1,'Leadership & Personal Development',NULL,1,'2026-11-25 10:14:57','2026-11-25 15:13:45'),
(2,1,'AI & Digital Skills',NULL,2,'2026-11-25 10:14:57','2026-11-25 15:13:45'),
(3,1,'Financial Literacy & Entrepreneurship',NULL,3,'2026-11-25 10:14:57','2026-11-25 15:13:45'),
(4,1,'Communication & Public Speaking',NULL,4,'2026-11-25 10:14:57','2026-11-25 15:13:45'),
(5,1,'Career Development',NULL,5,'2026-11-25 10:14:57','2026-11-25 15:13:45'),
(6,1,'Digital Citizenship & Online Safety',NULL,6,'2026-11-25 10:14:57','2026-11-25 15:13:45'),
(7,1,'Civic Education & Social Responsibility',NULL,7,'2026-11-25 10:14:57','2026-11-25 15:13:45'),
(8,1,'Climate Action & Job Creation',NULL,8,'2026-11-25 10:14:57','2026-11-25 15:13:45'),
(9,2,'Leadership & Personal Development',NULL,1,'2026-11-25 16:55:02','2026-11-25 16:55:02'),
(10,3,'AI & Digital Skills',NULL,1,'2026-11-25 16:55:30','2026-11-25 16:55:30'),
(11,4,'Financial Literacy & Entrepreneurship',NULL,1,'2026-11-25 16:55:30','2026-11-25 16:55:30'),
(12,5,'Communication & Public Speaking',NULL,1,'2026-11-25 16:55:30','2026-11-25 16:55:30'),
(13,6,'Career Development',NULL,1,'2026-11-25 16:55:30','2026-11-25 16:55:30'),
(14,7,'Digital Citizenship & Online Safety',NULL,1,'2026-11-25 16:55:30','2026-11-25 16:55:30'),
(15,8,'Civic Education & Social Responsibility',NULL,1,'2026-11-25 16:55:30','2026-11-25 16:55:30'),
(16,9,'Climate Action & Job Creation',NULL,1,'2026-11-25 16:55:30','2026-11-25 16:55:30'),
(17,1,'Personal Branding & Professional Networking',NULL,9,'2026-11-28 15:38:01','2026-11-28 15:38:01'),
(18,10,'Personal Branding & Professional Networking',NULL,1,'2026-11-28 15:38:01','2026-11-28 15:38:01'),
(20,11,'Getting Started with HTML','How HTML works, your first page, elements, attributes and document metadata.',1,'2026-11-28 15:38:01','2026-11-28 15:38:01'),
(21,11,'Building Page Content','Headings, links, images, lists and tables - the content building blocks of a page.',2,'2026-11-28 15:38:01','2026-11-28 15:38:01'),
(22,11,'Forms, Semantics and Practice','Forms, semantic structure, a short practice project and the course knowledge check.',3,'2026-11-28 15:38:01','2026-11-28 15:38:01');
/*!40000 ALTER TABLE `course_modules` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `course_prerequisites`
--

DROP TABLE IF EXISTS `course_prerequisites`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `course_prerequisites` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `course_id` int(10) unsigned NOT NULL,
  `prerequisite_course_id` int(10) unsigned NOT NULL,
  `minimum_score` decimal(6,2) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_prereq` (`course_id`,`prerequisite_course_id`),
  KEY `fk_prereq_required` (`prerequisite_course_id`),
  CONSTRAINT `fk_prereq_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_prereq_required` FOREIGN KEY (`prerequisite_course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `course_prerequisites`
--

LOCK TABLES `course_prerequisites` WRITE;
/*!40000 ALTER TABLE `course_prerequisites` DISABLE KEYS */;
/*!40000 ALTER TABLE `course_prerequisites` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `courses`
--

DROP TABLE IF EXISTS `courses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `courses` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `category_id` int(10) unsigned NOT NULL,
  `instructor_id` int(10) unsigned DEFAULT NULL,
  `code` varchar(40) NOT NULL,
  `title` varchar(200) NOT NULL,
  `slug` varchar(220) NOT NULL,
  `subtitle` varchar(255) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `objectives` text DEFAULT NULL,
  `requirements` text DEFAULT NULL,
  `duration_hours` int(10) unsigned NOT NULL DEFAULT 0,
  `price` decimal(10,2) NOT NULL DEFAULT 0.00,
  `old_price` decimal(10,2) DEFAULT NULL,
  `thumbnail` varchar(255) DEFAULT NULL,
  `level` enum('beginner','intermediate','advanced','all_levels') NOT NULL DEFAULT 'all_levels',
  `language` varchar(40) DEFAULT 'English',
  `max_students` int(10) unsigned DEFAULT NULL,
  `completion_rule` tinyint(3) unsigned NOT NULL DEFAULT 80,
  `status` enum('draft','published','archived') NOT NULL DEFAULT 'draft',
  `featured` tinyint(1) NOT NULL DEFAULT 0,
  `rating` decimal(3,2) NOT NULL DEFAULT 0.00,
  `rating_count` int(10) unsigned NOT NULL DEFAULT 0,
  `enrolled_count` int(10) unsigned NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `code` (`code`),
  UNIQUE KEY `slug` (`slug`),
  KEY `fk_courses_instructor` (`instructor_id`),
  KEY `idx_courses_status_featured` (`status`,`featured`),
  KEY `idx_courses_category` (`category_id`),
  CONSTRAINT `fk_courses_category` FOREIGN KEY (`category_id`) REFERENCES `course_categories` (`id`),
  CONSTRAINT `fk_courses_instructor` FOREIGN KEY (`instructor_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `courses`
--

LOCK TABLES `courses` WRITE;
/*!40000 ALTER TABLE `courses` DISABLE KEYS */;
INSERT INTO `courses` VALUES
(1,1,3,'YCBN-CLA','YCBN Career & Leadership Academy','ycbn-career-leadership-academy','13 Dec 2026 – 31 Jan 2027 · holiday intake','Ongoing programmes from Youth Capacity Building Network covering eight learning areas — leadership and personal development, AI and digital skills, financial literacy and entrepreneurship, communication and public speaking, career development, digital citizenship and online safety, civic education and social responsibility, and climate action and job creation. Open to everyone, delivered live online, with a YCBN certificate on completion.','Develop self-awareness, goals and leadership with integrity; Use AI and practical computer skills confidently; Budget, save and build a small enterprise; Speak and write clearly in public; Plan a career path and a strong university or scholarship application; Stay safe and responsible online; Understand civic rights, duties and social responsibility; Build green skills and climate-smart livelihoods','No enrolment, qualification, employer or age requirement. Time to attend the live online sessions in your intake, and a phone, tablet or computer with an internet connection.',48,50000.00,NULL,NULL,'all_levels','English',500,80,'published',1,4.90,0,30,'2026-11-25 10:14:57','2026-11-25 17:28:17'),
(2,1,3,'YCBN-LPD','Leadership & Personal Development','leadership-personal-development','13 Dec 2026 – 31 Jan 2027 · holiday intake','Self-awareness, goal setting, decision-making and leading others with integrity — the foundation area of the Academy.','Know your strengths and values; Set goals you can actually achieve; Lead yourself and others with integrity','No enrolment, qualification, employer or age requirement. A phone, tablet or computer with an internet connection is all you need to join the live online sessions.',6,50000.00,NULL,NULL,'all_levels','English',500,80,'published',0,0.00,0,0,'2026-11-25 10:14:57','2026-11-25 17:28:17'),
(3,11,4,'YCBN-AID','AI & Digital Skills','ai-digital-skills','13 Dec 2026 – 31 Jan 2027 · holiday intake','Practical AI and computer skills for study, work and business, from everyday office tools to emerging AI assistants.','Use AI tools effectively; Strengthen computer and spreadsheet skills; Work safely and ethically online','No enrolment, qualification, employer or age requirement. A phone, tablet or computer with an internet connection is all you need to join the live online sessions.',6,50000.00,NULL,NULL,'all_levels','English',500,80,'published',0,0.00,0,0,'2026-11-25 10:14:57','2026-11-25 17:28:17'),
(4,12,5,'YCBN-FLE','Financial Literacy & Entrepreneurship','financial-literacy-entrepreneurship','13 Dec 2026 – 31 Jan 2027 · holiday intake','Budgeting, saving, managing money and turning a small idea into a viable business.','Build and follow a personal budget; Understand credit and mobile money; Test and cost a small business idea','No enrolment, qualification, employer or age requirement. A phone, tablet or computer with an internet connection is all you need to join the live online sessions.',6,50000.00,NULL,NULL,'all_levels','English',500,80,'published',0,0.00,0,0,'2026-11-25 10:14:57','2026-11-25 17:28:17'),
(5,13,3,'YCBN-CPS','Communication & Public Speaking','communication-public-speaking','13 Dec 2026 – 31 Jan 2027 · holiday intake','Speaking clearly and confidently in public, writing well and putting your point across to any audience.','Structure and deliver a short talk; Handle nerves and questions; Write clear emails, applications and reports','No enrolment, qualification, employer or age requirement. A phone, tablet or computer with an internet connection is all you need to join the live online sessions.',6,50000.00,NULL,NULL,'all_levels','English',500,80,'published',0,0.00,0,0,'2026-11-25 10:14:57','2026-11-25 17:28:17'),
(6,14,5,'YCBN-CD','Career Development','career-development','13 Dec 2026 – 31 Jan 2027 · holiday intake','Choosing a career path and getting there — self-assessment, university and course choices, scholarship applications, CVs, interviews and workplace readiness.','Map your strengths to career options; Build a strong university or scholarship application; Prepare a CV and interview confidently','No enrolment, qualification, employer or age requirement. A phone, tablet or computer with an internet connection is all you need to join the live online sessions.',6,50000.00,NULL,NULL,'all_levels','English',500,80,'published',0,0.00,0,0,'2026-11-25 10:14:57','2026-11-25 17:28:17'),
(7,15,4,'YCBN-DCO','Digital Citizenship & Online Safety','digital-citizenship-online-safety','13 Dec 2026 – 31 Jan 2027 · holiday intake','Using the internet responsibly and safely: privacy, digital footprints, online scams, misinformation and respectful conduct online.','Understand and manage your digital footprint; Recognise scams and protect accounts; Check information before sharing','No enrolment, qualification, employer or age requirement. A phone, tablet or computer with an internet connection is all you need to join the live online sessions.',6,50000.00,NULL,NULL,'all_levels','English',500,80,'published',0,0.00,0,0,'2026-11-25 10:14:57','2026-11-25 17:28:17'),
(8,16,3,'YCBN-CES','Civic Education & Social Responsibility','civic-education-social-responsibility','13 Dec 2026 – 31 Jan 2027 · holiday intake','Understanding your rights and duties, how communities and government work, and how to take part and serve responsibly.','Know your rights and duties; Understand local government and participation; Take part in community service','No enrolment, qualification, employer or age requirement. A phone, tablet or computer with an internet connection is all you need to join the live online sessions.',6,50000.00,NULL,NULL,'all_levels','English',500,80,'published',0,0.00,0,0,'2026-11-25 10:14:57','2026-11-25 17:28:17'),
(9,17,5,'YCBN-CAJ','Climate Action & Job Creation','climate-action-job-creation','13 Dec 2026 – 31 Jan 2027 · holiday intake','Understanding climate change and building green skills, sustainable livelihoods and enterprises that create jobs.','Explain climate change locally; Apply green skills and sustainable practices; Plan a climate-smart enterprise','No enrolment, qualification, employer or age requirement. A phone, tablet or computer with an internet connection is all you need to join the live online sessions.',6,50000.00,NULL,NULL,'all_levels','English',500,80,'published',0,0.00,0,0,'2026-11-25 10:14:57','2026-11-25 17:28:17'),
(10,18,3,'YCBN-PBN','Personal Branding & Professional Networking','personal-branding-professional-networking','13 Dec 2026 – 31 Jan 2027 · holiday intake','Building a clear personal brand, an online presence and the professional relationships that support your next step.','Define your strengths and the story you tell; Build a professional online presence; Start and grow useful professional relationships','No enrolment, qualification, employer or age requirement. A phone, tablet or computer with an internet connection is all you need to join the live online sessions.',6,50000.00,NULL,NULL,'all_levels','English',500,80,'published',0,0.00,0,0,'2026-11-28 15:38:01','2026-11-28 15:38:01'),
(11,11,208,'YCBN-HTML1','Introduction to HTML','introduction-to-html','Beginner-friendly web fundamentals · self-paced','Learn the building blocks of the web with lessons adapted from the W3Schools HTML Tutorial. Start with the document skeleton, then practise elements, links, images, lists, tables, forms and semantic structure. Every lesson includes original short notes, example code and a link to the matching W3Schools reference and Try it exercise. Content is summarised for teaching purposes; full tutorials and exercises remain on W3Schools.','Explain what HTML does and how a browser uses it; Write a valid HTML5 document skeleton; Use elements, tags and attributes correctly; Create headings, paragraphs, links, images, lists and tables; Build a simple form and recognise common input types; Structure a page with semantic elements; Apply the skills in a small practice web page','No programming experience needed. A phone, tablet or computer with an internet connection and a browser. Use a simple text editor on your device or the free W3Schools Try it editor.',8,50000.00,NULL,'uploads/thumbnails/emmanuel-1-cf05cb28.webp','beginner','English',500,80,'published',1,0.00,0,1,'2026-11-28 15:38:01','2026-11-28 15:49:53');
/*!40000 ALTER TABLE `courses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `email_queue`
--

DROP TABLE IF EXISTS `email_queue`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `email_queue` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned DEFAULT NULL,
  `to_email` varchar(150) NOT NULL,
  `subject` varchar(200) NOT NULL,
  `body` text NOT NULL,
  `status` enum('pending','sent','failed') NOT NULL DEFAULT 'pending',
  `attempts` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `send_at` datetime DEFAULT NULL,
  `sent_at` datetime DEFAULT NULL,
  `error` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `fk_email_user` (`user_id`),
  KEY `idx_email_status` (`status`,`send_at`),
  CONSTRAINT `fk_email_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `email_queue`
--

LOCK TABLES `email_queue` WRITE;
/*!40000 ALTER TABLE `email_queue` DISABLE KEYS */;
/*!40000 ALTER TABLE `email_queue` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `enrollments`
--

DROP TABLE IF EXISTS `enrollments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `enrollments` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `student_id` int(10) unsigned NOT NULL,
  `course_id` int(10) unsigned NOT NULL,
  `cohort_id` int(10) unsigned DEFAULT NULL,
  `status` enum('pending','active','completed','cancelled') NOT NULL DEFAULT 'pending',
  `payment_status` enum('not_required','pending','verified','refunded') NOT NULL DEFAULT 'pending',
  `enrolled_at` datetime NOT NULL DEFAULT current_timestamp(),
  `approved_at` datetime DEFAULT NULL,
  `approved_by` int(10) unsigned DEFAULT NULL,
  `completed_at` datetime DEFAULT NULL,
  `progress_percent` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_enrollment` (`student_id`,`course_id`),
  KEY `fk_enroll_approver` (`approved_by`),
  KEY `idx_enroll_status` (`status`),
  KEY `idx_enroll_course` (`course_id`),
  CONSTRAINT `fk_enroll_approver` FOREIGN KEY (`approved_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_enroll_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_enroll_student` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=43 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `enrollments`
--

LOCK TABLES `enrollments` WRITE;
/*!40000 ALTER TABLE `enrollments` DISABLE KEYS */;
INSERT INTO `enrollments` VALUES
(1,6,1,NULL,'completed','verified','2026-08-27 10:14:57','2026-08-28 10:14:57',2,'2026-10-26 10:14:57',100,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(2,6,2,NULL,'cancelled','verified','2026-10-31 10:14:57','2026-11-01 10:14:57',2,NULL,50,'2026-11-25 10:14:57','2026-11-25 15:14:21'),
(3,6,6,NULL,'cancelled','verified','2026-11-15 10:14:57','2026-11-16 10:14:57',2,NULL,25,'2026-11-25 10:14:57','2026-11-25 15:14:27'),
(4,7,1,NULL,'active','pending','2026-11-19 10:14:57',NULL,NULL,NULL,0,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(5,7,3,NULL,'cancelled','verified','2026-11-05 10:14:57','2026-11-06 10:14:57',2,NULL,40,'2026-11-25 10:14:57','2026-11-25 15:14:21'),
(6,8,1,NULL,'active','verified','2026-11-10 10:14:57','2026-11-11 10:14:57',2,NULL,25,'2026-11-25 10:14:57','2026-11-25 15:14:21'),
(7,9,1,NULL,'pending','pending','2026-11-23 10:14:57',NULL,NULL,NULL,0,'2026-11-25 10:14:57','2026-11-25 15:14:21'),
(8,10,1,NULL,'completed','verified','2026-09-06 10:14:57','2026-09-07 10:14:57',2,'2026-10-31 10:14:57',100,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(9,11,1,NULL,'active','verified','2026-11-13 10:14:57','2026-11-14 10:14:57',2,NULL,20,'2026-11-25 10:14:57','2026-11-25 15:14:21'),
(10,12,1,NULL,'active','verified','2026-11-07 10:14:57','2026-11-08 10:14:57',2,NULL,35,'2026-11-25 10:14:57','2026-11-25 15:14:21'),
(11,13,1,NULL,'pending','pending','2026-11-24 10:14:57',NULL,NULL,NULL,0,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(12,24,1,NULL,'completed','verified','2026-11-25 10:15:01','2026-11-25 10:15:01',1,'2026-11-25 10:15:04',83,'2026-11-25 10:15:01','2026-11-25 10:15:04'),
(13,26,1,NULL,'pending','pending','2026-11-25 10:15:12',NULL,NULL,NULL,0,'2026-11-25 10:15:12','2026-11-25 10:15:12'),
(15,48,1,NULL,'completed','verified','2026-11-25 10:23:23','2026-11-25 10:23:23',1,'2026-11-25 10:23:26',83,'2026-11-25 10:23:23','2026-11-25 10:23:26'),
(16,50,1,NULL,'completed','verified','2026-11-25 10:30:47','2026-11-25 10:30:48',1,'2026-11-25 10:30:51',83,'2026-11-25 10:30:47','2026-11-25 10:30:51'),
(17,52,1,NULL,'completed','verified','2026-11-25 10:46:14','2026-11-25 10:46:14',1,'2026-11-25 10:46:18',83,'2026-11-25 10:46:14','2026-11-25 10:46:18'),
(18,54,1,NULL,'completed','verified','2026-11-25 10:51:46','2026-11-25 10:51:46',1,'2026-11-25 10:51:50',83,'2026-11-25 10:51:46','2026-11-25 10:51:50'),
(19,56,1,NULL,'completed','verified','2026-11-25 11:02:28','2026-11-25 11:02:29',1,'2026-11-25 11:02:33',83,'2026-11-25 11:02:28','2026-11-25 11:02:33'),
(20,58,1,NULL,'pending','pending','2026-11-25 11:02:42',NULL,NULL,NULL,0,'2026-11-25 11:02:42','2026-11-25 11:02:42'),
(22,80,1,NULL,'completed','verified','2026-11-25 11:04:45','2026-11-25 11:04:45',1,'2026-11-25 11:04:49',83,'2026-11-25 11:04:45','2026-11-25 11:04:49'),
(23,82,1,NULL,'completed','verified','2026-11-25 11:07:46','2026-11-25 11:07:47',1,'2026-11-25 11:07:51',83,'2026-11-25 11:07:46','2026-11-25 11:07:51'),
(24,84,1,NULL,'completed','verified','2026-11-25 11:08:32','2026-11-25 11:08:33',1,'2026-11-25 11:08:37',83,'2026-11-25 11:08:32','2026-11-25 11:08:37'),
(25,86,1,NULL,'completed','verified','2026-11-25 11:09:47','2026-11-25 11:09:48',1,'2026-11-25 11:09:52',83,'2026-11-25 11:09:47','2026-11-25 11:09:52'),
(26,88,1,NULL,'completed','verified','2026-11-25 11:10:41','2026-11-25 11:10:41',1,'2026-11-25 11:10:45',83,'2026-11-25 11:10:41','2026-11-25 11:10:45'),
(27,90,1,NULL,'pending','pending','2026-11-25 11:10:55',NULL,NULL,NULL,0,'2026-11-25 11:10:55','2026-11-25 11:10:55'),
(29,112,1,NULL,'completed','verified','2026-11-25 12:09:44','2026-11-25 12:09:45',1,'2026-11-25 12:09:50',83,'2026-11-25 12:09:44','2026-11-25 12:09:50'),
(30,114,1,NULL,'pending','pending','2026-11-25 12:10:00',NULL,NULL,NULL,0,'2026-11-25 12:10:00','2026-11-25 12:10:00'),
(32,136,1,NULL,'completed','verified','2026-11-25 12:45:34','2026-11-25 12:45:34',1,'2026-11-25 12:45:39',83,'2026-11-25 12:45:34','2026-11-25 12:45:39'),
(33,138,1,NULL,'pending','pending','2026-11-25 12:45:49',NULL,NULL,NULL,0,'2026-11-25 12:45:49','2026-11-25 12:45:49'),
(35,160,1,NULL,'completed','verified','2026-11-25 12:49:03','2026-11-25 12:49:03',1,'2026-11-25 12:49:08',83,'2026-11-25 12:49:03','2026-11-25 12:49:08'),
(36,162,1,NULL,'pending','pending','2026-11-25 12:49:18',NULL,NULL,NULL,0,'2026-11-25 12:49:18','2026-11-25 12:49:18'),
(38,184,1,NULL,'completed','verified','2026-11-25 13:07:38','2026-11-25 13:07:38',1,'2026-11-25 13:07:42',83,'2026-11-25 13:07:38','2026-11-25 13:07:42'),
(39,186,1,NULL,'pending','pending','2026-11-25 13:07:51',NULL,NULL,NULL,0,'2026-11-25 13:07:51','2026-11-25 13:07:51'),
(42,6,11,NULL,'pending','pending','2026-11-28 15:49:53',NULL,NULL,NULL,0,'2026-11-28 15:49:53','2026-11-28 15:49:53');
/*!40000 ALTER TABLE `enrollments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `exam_answers`
--

DROP TABLE IF EXISTS `exam_answers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `exam_answers` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `attempt_id` int(10) unsigned NOT NULL,
  `question_id` int(10) unsigned NOT NULL,
  `answer_text` text DEFAULT NULL,
  `selected_answer` varchar(500) DEFAULT NULL,
  `is_correct` tinyint(1) DEFAULT NULL,
  `points_earned` decimal(6,2) NOT NULL DEFAULT 0.00,
  `graded_by` int(10) unsigned DEFAULT NULL,
  `graded_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_exam_answer` (`attempt_id`,`question_id`),
  KEY `fk_eans_question` (`question_id`),
  KEY `fk_eans_grader` (`graded_by`),
  CONSTRAINT `fk_eans_attempt` FOREIGN KEY (`attempt_id`) REFERENCES `exam_attempts` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_eans_grader` FOREIGN KEY (`graded_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_eans_question` FOREIGN KEY (`question_id`) REFERENCES `exam_questions` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=86 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `exam_answers`
--

LOCK TABLES `exam_answers` WRITE;
/*!40000 ALTER TABLE `exam_answers` DISABLE KEYS */;
INSERT INTO `exam_answers` VALUES
(1,1,1,NULL,'Nine',1,15.00,NULL,NULL,'2026-11-25 10:14:57','2026-11-28 15:38:01'),
(2,1,2,NULL,'False',1,15.00,NULL,NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(3,1,3,NULL,'Airtel Money Pay',1,15.00,NULL,NULL,'2026-11-25 10:14:57','2026-11-25 10:58:12'),
(4,1,4,'Sessions run live online, so participants can join from anywhere.',NULL,NULL,25.00,NULL,NULL,'2026-11-25 10:14:57','2026-11-25 16:35:28'),
(5,1,5,'Delivery=Live online','Delivery=Google Meet',1,30.00,NULL,NULL,'2026-11-25 10:14:57','2026-11-25 16:35:28'),
(6,2,1,NULL,'Seven',0,0.00,NULL,NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(7,2,2,NULL,'False',1,15.00,NULL,NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(8,2,3,NULL,'Bank transfer',0,0.00,NULL,NULL,'2026-11-25 10:14:57','2026-11-25 10:58:12'),
(9,2,4,'Sessions run live online, so participants can join from anywhere.',NULL,NULL,0.00,NULL,NULL,'2026-11-25 10:14:57','2026-11-25 16:35:28'),
(10,2,5,'Delivery=Live online','Intakes=Regular new intakes',0,0.00,NULL,NULL,'2026-11-25 10:14:57','2026-11-25 16:35:28'),
(11,3,1,NULL,'Eight',1,15.00,NULL,NULL,'2026-11-25 10:15:04','2026-11-25 10:15:04'),
(12,3,2,NULL,'False',1,15.00,NULL,NULL,'2026-11-25 10:15:04','2026-11-25 10:15:04'),
(13,3,3,NULL,'50000',1,15.00,NULL,NULL,'2026-11-25 10:15:04','2026-11-25 10:15:04'),
(14,3,4,'Sessions run live online, so participants can join from anywhere.',NULL,1,20.00,3,'2026-11-25 10:15:04','2026-11-25 10:15:04','2026-11-25 16:35:28'),
(15,3,5,'Delivery=Live online','Delivery=Google Meet',1,30.00,NULL,NULL,'2026-11-25 10:15:04','2026-11-25 16:35:28'),
(16,14,1,NULL,'Eight',1,15.00,NULL,NULL,'2026-11-25 10:23:26','2026-11-25 10:23:26'),
(17,14,2,NULL,'False',1,15.00,NULL,NULL,'2026-11-25 10:23:26','2026-11-25 10:23:26'),
(18,14,3,NULL,'50000',1,15.00,NULL,NULL,'2026-11-25 10:23:26','2026-11-25 10:23:26'),
(19,14,4,'Sessions run live online, so participants can join from anywhere.',NULL,1,20.00,3,'2026-11-25 10:23:26','2026-11-25 10:23:26','2026-11-25 16:35:28'),
(20,14,5,'Delivery=Live online','Delivery=Google Meet',1,30.00,NULL,NULL,'2026-11-25 10:23:26','2026-11-25 16:35:28'),
(21,15,1,NULL,'Eight',1,15.00,NULL,NULL,'2026-11-25 10:30:51','2026-11-25 10:30:51'),
(22,15,2,NULL,'False',1,15.00,NULL,NULL,'2026-11-25 10:30:51','2026-11-25 10:30:51'),
(23,15,3,NULL,'50000',1,15.00,NULL,NULL,'2026-11-25 10:30:51','2026-11-25 10:30:51'),
(24,15,4,'Sessions run live online, so participants can join from anywhere.',NULL,1,20.00,3,'2026-11-25 10:30:51','2026-11-25 10:30:51','2026-11-25 16:35:28'),
(25,15,5,'Delivery=Live online','Delivery=Google Meet',1,30.00,NULL,NULL,'2026-11-25 10:30:51','2026-11-25 16:35:28'),
(26,16,1,NULL,'Eight',1,15.00,NULL,NULL,'2026-11-25 10:46:18','2026-11-25 10:46:18'),
(27,16,2,NULL,'False',1,15.00,NULL,NULL,'2026-11-25 10:46:18','2026-11-25 10:46:18'),
(28,16,3,NULL,'50000',1,15.00,NULL,NULL,'2026-11-25 10:46:18','2026-11-25 10:46:18'),
(29,16,4,'Sessions run live online, so participants can join from anywhere.',NULL,1,20.00,3,'2026-11-25 10:46:18','2026-11-25 10:46:18','2026-11-25 16:35:28'),
(30,16,5,'Delivery=Live online','Delivery=Google Meet',1,30.00,NULL,NULL,'2026-11-25 10:46:18','2026-11-25 16:35:28'),
(31,17,1,NULL,'Eight',1,15.00,NULL,NULL,'2026-11-25 10:51:50','2026-11-25 10:51:50'),
(32,17,2,NULL,'False',1,15.00,NULL,NULL,'2026-11-25 10:51:50','2026-11-25 10:51:50'),
(33,17,3,NULL,'50000',1,15.00,NULL,NULL,'2026-11-25 10:51:50','2026-11-25 10:51:50'),
(34,17,4,'Sessions run live online, so participants can join from anywhere.',NULL,1,20.00,3,'2026-11-25 10:51:50','2026-11-25 10:51:50','2026-11-25 16:35:28'),
(35,17,5,'Delivery=Live online','Delivery=Google Meet',1,30.00,NULL,NULL,'2026-11-25 10:51:50','2026-11-25 16:35:28'),
(36,18,1,NULL,'Eight',1,15.00,NULL,NULL,'2026-11-25 11:02:33','2026-11-25 11:02:33'),
(37,18,2,NULL,'False',1,15.00,NULL,NULL,'2026-11-25 11:02:33','2026-11-25 11:02:33'),
(38,18,3,NULL,'Airtel Money Pay',1,15.00,NULL,NULL,'2026-11-25 11:02:33','2026-11-25 11:02:33'),
(39,18,4,'Sessions run live online, so participants can join from anywhere.',NULL,1,20.00,3,'2026-11-25 11:02:33','2026-11-25 11:02:33','2026-11-25 16:35:28'),
(40,18,5,'Delivery=Live online','Delivery=Google Meet',1,30.00,NULL,NULL,'2026-11-25 11:02:33','2026-11-25 16:35:28'),
(41,29,1,NULL,'Eight',1,15.00,NULL,NULL,'2026-11-25 11:04:49','2026-11-25 11:04:49'),
(42,29,2,NULL,'False',1,15.00,NULL,NULL,'2026-11-25 11:04:49','2026-11-25 11:04:49'),
(43,29,3,NULL,'Airtel Money Pay',1,15.00,NULL,NULL,'2026-11-25 11:04:49','2026-11-25 11:04:49'),
(44,29,4,'Sessions run live online, so participants can join from anywhere.',NULL,1,20.00,3,'2026-11-25 11:04:49','2026-11-25 11:04:49','2026-11-25 16:35:28'),
(45,29,5,'Delivery=Live online','Delivery=Google Meet',1,30.00,NULL,NULL,'2026-11-25 11:04:49','2026-11-25 16:35:28'),
(46,30,1,NULL,'Eight',1,15.00,NULL,NULL,'2026-11-25 11:07:51','2026-11-25 11:07:51'),
(47,30,2,NULL,'False',1,15.00,NULL,NULL,'2026-11-25 11:07:51','2026-11-25 11:07:51'),
(48,30,3,NULL,'Airtel Money Pay',1,15.00,NULL,NULL,'2026-11-25 11:07:51','2026-11-25 11:07:51'),
(49,30,4,'Sessions run live online, so participants can join from anywhere.',NULL,1,20.00,3,'2026-11-25 11:07:51','2026-11-25 11:07:51','2026-11-25 16:35:28'),
(50,30,5,'Delivery=Live online','Delivery=Google Meet',1,30.00,NULL,NULL,'2026-11-25 11:07:51','2026-11-25 16:35:28'),
(51,31,1,NULL,'Eight',1,15.00,NULL,NULL,'2026-11-25 11:08:37','2026-11-25 11:08:37'),
(52,31,2,NULL,'False',1,15.00,NULL,NULL,'2026-11-25 11:08:37','2026-11-25 11:08:37'),
(53,31,3,NULL,'Airtel Money Pay',1,15.00,NULL,NULL,'2026-11-25 11:08:37','2026-11-25 11:08:37'),
(54,31,4,'Sessions run live online, so participants can join from anywhere.',NULL,1,20.00,3,'2026-11-25 11:08:37','2026-11-25 11:08:37','2026-11-25 16:35:28'),
(55,31,5,'Delivery=Live online','Delivery=Google Meet',1,30.00,NULL,NULL,'2026-11-25 11:08:37','2026-11-25 16:35:28'),
(56,32,1,NULL,'Eight',1,15.00,NULL,NULL,'2026-11-25 11:09:52','2026-11-25 11:09:52'),
(57,32,2,NULL,'False',1,15.00,NULL,NULL,'2026-11-25 11:09:52','2026-11-25 11:09:52'),
(58,32,3,NULL,'Airtel Money Pay',1,15.00,NULL,NULL,'2026-11-25 11:09:52','2026-11-25 11:09:52'),
(59,32,4,'Sessions run live online, so participants can join from anywhere.',NULL,1,20.00,3,'2026-11-25 11:09:52','2026-11-25 11:09:52','2026-11-25 16:35:28'),
(60,32,5,'Delivery=Live online','Delivery=Google Meet',1,30.00,NULL,NULL,'2026-11-25 11:09:52','2026-11-25 16:35:28'),
(61,33,1,NULL,'Eight',1,15.00,NULL,NULL,'2026-11-25 11:10:45','2026-11-25 11:10:45'),
(62,33,2,NULL,'False',1,15.00,NULL,NULL,'2026-11-25 11:10:45','2026-11-25 11:10:45'),
(63,33,3,NULL,'Airtel Money Pay',1,15.00,NULL,NULL,'2026-11-25 11:10:45','2026-11-25 11:10:45'),
(64,33,4,'Sessions run live online, so participants can join from anywhere.',NULL,1,20.00,3,'2026-11-25 11:10:45','2026-11-25 11:10:45','2026-11-25 16:35:28'),
(65,33,5,'Delivery=Live online','Delivery=Google Meet',1,30.00,NULL,NULL,'2026-11-25 11:10:45','2026-11-25 16:35:28'),
(66,44,1,NULL,'Eight',1,15.00,NULL,NULL,'2026-11-25 12:09:50','2026-11-25 12:09:50'),
(67,44,2,NULL,'False',1,15.00,NULL,NULL,'2026-11-25 12:09:50','2026-11-25 12:09:50'),
(68,44,3,NULL,'Airtel Money Pay',1,15.00,NULL,NULL,'2026-11-25 12:09:50','2026-11-25 12:09:50'),
(69,44,4,'Sessions run live online, so participants can join from anywhere.',NULL,1,20.00,3,'2026-11-25 12:09:50','2026-11-25 12:09:50','2026-11-25 16:35:28'),
(70,44,5,'Delivery=Live online','Delivery=Google Meet',1,30.00,NULL,NULL,'2026-11-25 12:09:50','2026-11-25 16:35:28'),
(71,55,1,NULL,'Eight',1,15.00,NULL,NULL,'2026-11-25 12:45:39','2026-11-25 12:45:39'),
(72,55,2,NULL,'False',1,15.00,NULL,NULL,'2026-11-25 12:45:39','2026-11-25 12:45:39'),
(73,55,3,NULL,'Airtel Money Pay',1,15.00,NULL,NULL,'2026-11-25 12:45:39','2026-11-25 12:45:39'),
(74,55,4,'Sessions run live online, so participants can join from anywhere.',NULL,1,20.00,3,'2026-11-25 12:45:39','2026-11-25 12:45:39','2026-11-25 16:35:28'),
(75,55,5,'Delivery=Live online','Delivery=Google Meet',1,30.00,NULL,NULL,'2026-11-25 12:45:39','2026-11-25 16:35:28'),
(76,66,1,NULL,'Eight',1,15.00,NULL,NULL,'2026-11-25 12:49:08','2026-11-25 12:49:08'),
(77,66,2,NULL,'False',1,15.00,NULL,NULL,'2026-11-25 12:49:08','2026-11-25 12:49:08'),
(78,66,3,NULL,'Airtel Money Pay',1,15.00,NULL,NULL,'2026-11-25 12:49:08','2026-11-25 12:49:08'),
(79,66,4,'Sessions run live online, so participants can join from anywhere.',NULL,1,20.00,3,'2026-11-25 12:49:08','2026-11-25 12:49:08','2026-11-25 16:35:28'),
(80,66,5,'Delivery=Live online','Delivery=Google Meet',1,30.00,NULL,NULL,'2026-11-25 12:49:08','2026-11-25 16:35:28'),
(81,77,1,NULL,'Eight',1,15.00,NULL,NULL,'2026-11-25 13:07:42','2026-11-25 13:07:42'),
(82,77,2,NULL,'False',1,15.00,NULL,NULL,'2026-11-25 13:07:42','2026-11-25 13:07:42'),
(83,77,3,NULL,'Airtel Money Pay',1,15.00,NULL,NULL,'2026-11-25 13:07:42','2026-11-25 13:07:42'),
(84,77,4,'Sessions run live online, so participants can join from anywhere.',NULL,1,20.00,3,'2026-11-25 13:07:42','2026-11-25 13:07:42','2026-11-25 16:35:28'),
(85,77,5,'Delivery=Live online','Delivery=Google Meet',1,30.00,NULL,NULL,'2026-11-25 13:07:42','2026-11-25 16:35:28');
/*!40000 ALTER TABLE `exam_answers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `exam_attempts`
--

DROP TABLE IF EXISTS `exam_attempts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `exam_attempts` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `exam_id` int(10) unsigned NOT NULL,
  `student_id` int(10) unsigned NOT NULL,
  `enrollment_id` int(10) unsigned DEFAULT NULL,
  `attempt_number` tinyint(3) unsigned NOT NULL DEFAULT 1,
  `started_at` datetime NOT NULL DEFAULT current_timestamp(),
  `submitted_at` datetime DEFAULT NULL,
  `deadline_at` datetime DEFAULT NULL,
  `auto_submitted` tinyint(1) NOT NULL DEFAULT 0,
  `proctor_enabled` tinyint(1) NOT NULL DEFAULT 0,
  `score` decimal(8,2) DEFAULT NULL,
  `max_score` decimal(8,2) NOT NULL DEFAULT 0.00,
  `status` enum('in_progress','submitted','graded','expired') NOT NULL DEFAULT 'in_progress',
  `active_key` tinyint(1) GENERATED ALWAYS AS (if(`status` = 'in_progress',1,NULL)) STORED,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_exam_attempt_number` (`exam_id`,`student_id`,`attempt_number`),
  UNIQUE KEY `uq_exam_active_attempt` (`exam_id`,`student_id`,`active_key`),
  KEY `fk_ea_enroll` (`enrollment_id`),
  KEY `idx_ea_student_exam` (`student_id`,`exam_id`),
  KEY `idx_ea_student_submitted` (`student_id`,`submitted_at`),
  KEY `idx_ea_status` (`status`),
  CONSTRAINT `fk_ea_enroll` FOREIGN KEY (`enrollment_id`) REFERENCES `enrollments` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_ea_exam` FOREIGN KEY (`exam_id`) REFERENCES `examinations` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_ea_student` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=88 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `exam_attempts`
--

LOCK TABLES `exam_attempts` WRITE;
/*!40000 ALTER TABLE `exam_attempts` DISABLE KEYS */;
INSERT INTO `exam_attempts` VALUES
(1,1,6,1,1,'2026-11-17 10:14:57','2026-11-17 10:34:57','2026-11-17 10:44:57',0,0,85.00,100.00,'graded',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(2,1,10,8,1,'2026-11-21 10:14:57','2026-11-21 10:36:57','2026-11-21 10:44:57',0,0,45.00,100.00,'graded',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(3,1,24,NULL,1,'2026-11-25 10:15:04','2026-11-25 10:15:04','2026-11-25 10:45:04',0,0,95.00,100.00,'graded',NULL,'2026-11-25 10:15:04','2026-11-25 10:15:04'),
(14,1,48,NULL,1,'2026-11-25 10:23:26','2026-11-25 10:23:26','2026-11-25 10:53:26',0,0,95.00,100.00,'graded',NULL,'2026-11-25 10:23:26','2026-11-25 10:23:26'),
(15,1,50,NULL,1,'2026-11-25 10:30:51','2026-11-25 10:30:51','2026-11-25 11:00:51',0,0,95.00,100.00,'graded',NULL,'2026-11-25 10:30:51','2026-11-25 10:30:51'),
(16,1,52,NULL,1,'2026-11-25 10:46:18','2026-11-25 10:46:18','2026-11-25 11:16:18',0,0,95.00,100.00,'graded',NULL,'2026-11-25 10:46:18','2026-11-25 10:46:18'),
(17,1,54,NULL,1,'2026-11-25 10:51:50','2026-11-25 10:51:50','2026-11-25 11:21:50',0,0,95.00,100.00,'graded',NULL,'2026-11-25 10:51:50','2026-11-25 10:51:50'),
(18,1,56,NULL,1,'2026-11-25 11:02:33','2026-11-25 11:02:33','2026-11-25 11:32:33',0,0,95.00,100.00,'graded',NULL,'2026-11-25 11:02:33','2026-11-25 11:02:33'),
(29,1,80,NULL,1,'2026-11-25 11:04:49','2026-11-25 11:04:49','2026-11-25 11:34:49',0,0,95.00,100.00,'graded',NULL,'2026-11-25 11:04:49','2026-11-25 11:04:49'),
(30,1,82,NULL,1,'2026-11-25 11:07:51','2026-11-25 11:07:51','2026-11-25 11:37:51',0,0,95.00,100.00,'graded',NULL,'2026-11-25 11:07:51','2026-11-25 11:07:51'),
(31,1,84,NULL,1,'2026-11-25 11:08:37','2026-11-25 11:08:37','2026-11-25 11:38:37',0,0,95.00,100.00,'graded',NULL,'2026-11-25 11:08:37','2026-11-25 11:08:37'),
(32,1,86,NULL,1,'2026-11-25 11:09:52','2026-11-25 11:09:52','2026-11-25 11:39:52',0,0,95.00,100.00,'graded',NULL,'2026-11-25 11:09:52','2026-11-25 11:09:52'),
(33,1,88,NULL,1,'2026-11-25 11:10:45','2026-11-25 11:10:45','2026-11-25 11:40:45',0,0,95.00,100.00,'graded',NULL,'2026-11-25 11:10:45','2026-11-25 11:10:45'),
(44,1,112,NULL,1,'2026-11-25 12:09:50','2026-11-25 12:09:50','2026-11-25 12:39:50',0,0,95.00,100.00,'graded',NULL,'2026-11-25 12:09:50','2026-11-25 12:09:50'),
(55,1,136,NULL,1,'2026-11-25 12:45:39','2026-11-25 12:45:39','2026-11-25 13:15:39',0,0,95.00,100.00,'graded',NULL,'2026-11-25 12:45:39','2026-11-25 12:45:39'),
(66,1,160,NULL,1,'2026-11-25 12:49:08','2026-11-25 12:49:08','2026-11-25 13:19:08',0,0,95.00,100.00,'graded',NULL,'2026-11-25 12:49:08','2026-11-25 12:49:08'),
(77,1,184,NULL,1,'2026-11-25 13:07:42','2026-11-25 13:07:42','2026-11-25 13:37:42',0,0,95.00,100.00,'graded',NULL,'2026-11-25 13:07:42','2026-11-25 13:07:42');
/*!40000 ALTER TABLE `exam_attempts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `exam_questions`
--

DROP TABLE IF EXISTS `exam_questions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `exam_questions` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `exam_id` int(10) unsigned NOT NULL,
  `type` enum('multiple_choice','true_false','short_answer','essay','matching') NOT NULL DEFAULT 'multiple_choice',
  `question` text NOT NULL,
  `choices` text DEFAULT NULL,
  `correct_answer` varchar(500) DEFAULT NULL,
  `matching_pairs` text DEFAULT NULL,
  `points` decimal(6,2) NOT NULL DEFAULT 1.00,
  `sort_order` int(10) unsigned NOT NULL DEFAULT 0,
  `explanation` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `fk_eq_exam` (`exam_id`),
  CONSTRAINT `fk_eq_exam` FOREIGN KEY (`exam_id`) REFERENCES `examinations` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `exam_questions`
--

LOCK TABLES `exam_questions` WRITE;
/*!40000 ALTER TABLE `exam_questions` DISABLE KEYS */;
INSERT INTO `exam_questions` VALUES
(1,1,'multiple_choice','How many learning areas does the Career & Leadership Academy cover?','Seven|Eight|Nine|Ten','Nine',NULL,15.00,1,NULL,'2026-11-25 10:14:57','2026-11-28 15:38:01'),
(2,1,'true_false','The Academy is open only to students currently enrolled at school.','','False',NULL,15.00,2,NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(3,1,'short_answer','Which payment method does YCBN use for Academy registration?','','Airtel Money Pay',NULL,15.00,3,NULL,'2026-11-25 10:14:57','2026-11-25 10:58:12'),
(4,1,'essay','Name one way the Academy removes distance as a barrier to participation.','','',NULL,25.00,4,NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(5,1,'matching','Match each item to its detail: Intakes / Delivery / Certificate','Intakes=Regular new intakes|Delivery=Live online|Certificate=YCBN','Delivery=Live online',NULL,30.00,5,NULL,'2026-11-25 10:14:57','2026-11-25 16:35:28');
/*!40000 ALTER TABLE `exam_questions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `examinations`
--

DROP TABLE IF EXISTS `examinations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `examinations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `course_id` int(10) unsigned NOT NULL,
  `instructor_id` int(10) unsigned DEFAULT NULL,
  `title` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `instructions` text DEFAULT NULL,
  `duration_minutes` int(10) unsigned NOT NULL DEFAULT 60,
  `pass_score` decimal(6,2) NOT NULL DEFAULT 50.00,
  `max_score` decimal(8,2) NOT NULL DEFAULT 100.00,
  `max_attempts` tinyint(3) unsigned NOT NULL DEFAULT 1,
  `randomize_questions` tinyint(1) NOT NULL DEFAULT 0,
  `randomize_options` tinyint(1) NOT NULL DEFAULT 0,
  `prevent_duplicate` tinyint(1) NOT NULL DEFAULT 1,
  `auto_submit` tinyint(1) NOT NULL DEFAULT 1,
  `status` enum('draft','published','closed') NOT NULL DEFAULT 'published',
  `scheduled_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `fk_exam_instructor` (`instructor_id`),
  KEY `idx_exam_course` (`course_id`),
  CONSTRAINT `fk_exam_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_exam_instructor` FOREIGN KEY (`instructor_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `examinations`
--

LOCK TABLES `examinations` WRITE;
/*!40000 ALTER TABLE `examinations` DISABLE KEYS */;
INSERT INTO `examinations` VALUES
(1,1,3,'Academy Readiness Check','A short check of the programme basics and the support available to participants.','Answer all questions. Objective questions are graded automatically; essays are reviewed by a facilitator.',30,50.00,100.00,2,0,0,1,1,'published',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57');
/*!40000 ALTER TABLE `examinations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `forum_categories`
--

DROP TABLE IF EXISTS `forum_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `forum_categories` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `course_id` int(10) unsigned DEFAULT NULL,
  `name` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `status` enum('open','closed') NOT NULL DEFAULT 'open',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `fk_forum_cat_course` (`course_id`),
  CONSTRAINT `fk_forum_cat_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `forum_categories`
--

LOCK TABLES `forum_categories` WRITE;
/*!40000 ALTER TABLE `forum_categories` DISABLE KEYS */;
INSERT INTO `forum_categories` VALUES
(1,NULL,'General discussion','Questions and conversation about Academy life','open','2026-11-25 10:14:57');
/*!40000 ALTER TABLE `forum_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `forum_posts`
--

DROP TABLE IF EXISTS `forum_posts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `forum_posts` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `topic_id` int(10) unsigned NOT NULL,
  `user_id` int(10) unsigned NOT NULL,
  `body` text NOT NULL,
  `status` enum('visible','hidden') NOT NULL DEFAULT 'visible',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `fk_post_user` (`user_id`),
  KEY `idx_post_topic` (`topic_id`,`created_at`),
  CONSTRAINT `fk_post_topic` FOREIGN KEY (`topic_id`) REFERENCES `forum_topics` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_post_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `forum_posts`
--

LOCK TABLES `forum_posts` WRITE;
/*!40000 ALTER TABLE `forum_posts` DISABLE KEYS */;
/*!40000 ALTER TABLE `forum_posts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `forum_topics`
--

DROP TABLE IF EXISTS `forum_topics`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `forum_topics` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `category_id` int(10) unsigned NOT NULL,
  `course_id` int(10) unsigned DEFAULT NULL,
  `user_id` int(10) unsigned NOT NULL,
  `title` varchar(200) NOT NULL,
  `body` text NOT NULL,
  `is_pinned` tinyint(1) NOT NULL DEFAULT 0,
  `is_locked` tinyint(1) NOT NULL DEFAULT 0,
  `status` enum('open','hidden','closed') NOT NULL DEFAULT 'open',
  `last_post_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `fk_topic_user` (`user_id`),
  KEY `idx_topic_cat` (`category_id`,`status`,`last_post_at`),
  CONSTRAINT `fk_topic_cat` FOREIGN KEY (`category_id`) REFERENCES `forum_categories` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_topic_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `forum_topics`
--

LOCK TABLES `forum_topics` WRITE;
/*!40000 ALTER TABLE `forum_topics` DISABLE KEYS */;
/*!40000 ALTER TABLE `forum_topics` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gateway_webhook_events`
--

DROP TABLE IF EXISTS `gateway_webhook_events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `gateway_webhook_events` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `gateway` varchar(40) NOT NULL,
  `event_id` varchar(150) NOT NULL,
  `event_type` varchar(100) DEFAULT NULL,
  `payload` text DEFAULT NULL,
  `status` enum('received','processed','ignored','failed') NOT NULL DEFAULT 'received',
  `error` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_gateway_event` (`gateway`,`event_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gateway_webhook_events`
--

LOCK TABLES `gateway_webhook_events` WRITE;
/*!40000 ALTER TABLE `gateway_webhook_events` DISABLE KEYS */;
/*!40000 ALTER TABLE `gateway_webhook_events` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gdpr_requests`
--

DROP TABLE IF EXISTS `gdpr_requests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `gdpr_requests` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL,
  `type` enum('export','delete') NOT NULL,
  `status` enum('pending','completed','rejected') NOT NULL DEFAULT 'pending',
  `file_path` varchar(255) DEFAULT NULL,
  `reviewed_by` int(10) unsigned DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `completed_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `fk_gdpr_user` (`user_id`),
  KEY `idx_gdpr_status` (`status`),
  CONSTRAINT `fk_gdpr_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gdpr_requests`
--

LOCK TABLES `gdpr_requests` WRITE;
/*!40000 ALTER TABLE `gdpr_requests` DISABLE KEYS */;
/*!40000 ALTER TABLE `gdpr_requests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `gradebook_entries`
--

DROP TABLE IF EXISTS `gradebook_entries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `gradebook_entries` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `enrollment_id` int(10) unsigned NOT NULL,
  `title` varchar(150) NOT NULL,
  `category` enum('exam','assignment','quiz','participation','manual') NOT NULL DEFAULT 'manual',
  `source_id` int(10) unsigned DEFAULT NULL,
  `score` decimal(8,2) NOT NULL DEFAULT 0.00,
  `max_score` decimal(8,2) NOT NULL DEFAULT 100.00,
  `weight` tinyint(3) unsigned NOT NULL DEFAULT 100,
  `letter_grade` varchar(4) DEFAULT NULL,
  `published` tinyint(1) NOT NULL DEFAULT 1,
  `graded_by` int(10) unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_grade_enroll` (`enrollment_id`,`published`),
  CONSTRAINT `fk_grade_enroll` FOREIGN KEY (`enrollment_id`) REFERENCES `enrollments` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `gradebook_entries`
--

LOCK TABLES `gradebook_entries` WRITE;
/*!40000 ALTER TABLE `gradebook_entries` DISABLE KEYS */;
/*!40000 ALTER TABLE `gradebook_entries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `grading_rubrics`
--

DROP TABLE IF EXISTS `grading_rubrics`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `grading_rubrics` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `course_id` int(10) unsigned NOT NULL,
  `title` varchar(150) NOT NULL,
  `criteria_json` text NOT NULL,
  `total_points` decimal(8,2) NOT NULL DEFAULT 100.00,
  `status` enum('draft','published') NOT NULL DEFAULT 'published',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `fk_rubric_course` (`course_id`),
  CONSTRAINT `fk_rubric_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `grading_rubrics`
--

LOCK TABLES `grading_rubrics` WRITE;
/*!40000 ALTER TABLE `grading_rubrics` DISABLE KEYS */;
/*!40000 ALTER TABLE `grading_rubrics` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `instructor_profiles`
--

DROP TABLE IF EXISTS `instructor_profiles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `instructor_profiles` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL,
  `employee_id` varchar(40) NOT NULL,
  `specialization` varchar(150) DEFAULT NULL,
  `qualifications` text DEFAULT NULL,
  `bio` text DEFAULT NULL,
  `years_experience` tinyint(3) unsigned NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_id` (`user_id`),
  UNIQUE KEY `employee_id` (`employee_id`),
  CONSTRAINT `fk_instructor_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `instructor_profiles`
--

LOCK TABLES `instructor_profiles` WRITE;
/*!40000 ALTER TABLE `instructor_profiles` DISABLE KEYS */;
INSERT INTO `instructor_profiles` VALUES
(1,3,'YCBN-EMP-001','Leadership & Personal Development','MA Counselling Psychology, Certified Career Coach','',12,'2026-11-25 10:14:57','2026-11-25 15:12:25'),
(2,4,'YCBN-EMP-002','AI & Digital Skills','MSc Information Systems, Google Certified Trainer',NULL,9,'2026-11-25 10:14:57','2026-11-25 15:12:25'),
(3,5,'YCBN-EMP-003','Career Development','MA Education, Former Admissions Officer',NULL,8,'2026-11-25 10:14:57','2026-11-25 15:12:25'),
(19,208,'YCBN-ICT-005','ICT','EDUCATION & CERTIFICATIONS\r\n\r\nBachelor of Information Systems and Technology– Makerere University (2024)\r\nUACE–Buyimbaazi Secondary School, Kyankwanzi District (2018)\r\nUCE–Ntwetwe Citizen Secondary School, Kyankwanzi District (2016)\r\nPLE–Ntwetwe Parents Primary School, Kyankwanzi District (2012)\r\n\r\nCertifications & Additional Training:\r\n\r\n✔Entrepreneurship and Problem-Solving– StartHub Africa\r\n✔Leading a Classroom Virtual Experience Program– Forage\r\n✔Basic HTML, CSS, and JavaScript– Great Learning Academy','I graduated with a Bachelor\'s degree in Information Systems and Technology from Makerere University in 2024. My educational journey includes my Primary Leaving Examination from Ntwetwe Parents Primary School, followed by my Uganda Certificate of Education from Ntwetwe Citizen Secondary School in 2016, and my Uganda Advanced Certificate of Education from Buyimbaazi Secondary School in 2018.\r\n\r\nBeyond my degree, I have enhanced my skills with certifications in Entrepreneurship and Problem-Solving from StartHub Africa, a Classroom Virtual Experience Program through Forage, and foundational web development skills in HTML, CSS, and JavaScript from Great Learning Academy.\r\n\r\nMy teaching approach focuses on fostering an engaging and inclusive environment that promotes collaboration and critical thinking. I integrate real-world applications into lessons to inspire students to be lifelong learners, equipping them with the skills needed to tackle challenges and seize opportunities.',5,'2026-11-28 14:41:13','2026-11-28 14:42:49');
/*!40000 ALTER TABLE `instructor_profiles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `intakes`
--

DROP TABLE IF EXISTS `intakes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `intakes` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(40) NOT NULL,
  `name` varchar(120) NOT NULL,
  `start_date` date NOT NULL,
  `end_date` date DEFAULT NULL,
  `status` enum('planned','open','closed') NOT NULL DEFAULT 'planned',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `code` (`code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `intakes`
--

LOCK TABLES `intakes` WRITE;
/*!40000 ALTER TABLE `intakes` DISABLE KEYS */;
/*!40000 ALTER TABLE `intakes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `learning_materials`
--

DROP TABLE IF EXISTS `learning_materials`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `learning_materials` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `lesson_id` int(10) unsigned NOT NULL,
  `course_id` int(10) unsigned NOT NULL,
  `title` varchar(200) NOT NULL,
  `type` enum('pdf','ppt','audio','video','document','link') NOT NULL DEFAULT 'pdf',
  `file_path` varchar(255) DEFAULT NULL,
  `external_url` varchar(500) DEFAULT NULL,
  `file_size` int(10) unsigned DEFAULT NULL,
  `mime_type` varchar(120) DEFAULT NULL,
  `downloadable` tinyint(1) NOT NULL DEFAULT 1,
  `sort_order` int(10) unsigned NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `fk_materials_lesson` (`lesson_id`),
  KEY `idx_materials_course` (`course_id`),
  CONSTRAINT `fk_materials_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_materials_lesson` FOREIGN KEY (`lesson_id`) REFERENCES `lessons` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=54 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `learning_materials`
--

LOCK TABLES `learning_materials` WRITE;
/*!40000 ALTER TABLE `learning_materials` DISABLE KEYS */;
INSERT INTO `learning_materials` VALUES
(1,1,1,'Official Academy programme page','link',NULL,'https://ycbn.org/programs/student-career-leadership-academy/index.html',NULL,NULL,0,0,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(2,7,1,'Official programme flyer','link',NULL,'https://ycbn.org/resources/career-leadership-academy-holiday-programme.webp',NULL,NULL,0,0,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(3,9,1,'YCBN contact and registration help','link',NULL,'https://ycbn.org/contact.html',NULL,NULL,0,0,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(29,82,11,'W3Schools: HTML Introduction','link',NULL,'https://www.w3schools.com/html/html_intro.asp',NULL,NULL,0,1,'2026-11-28 15:38:01','2026-11-28 15:38:01'),
(30,82,11,'Try it: a simple HTML document','link',NULL,'https://www.w3schools.com/html/tryit.asp?filename=tryhtml_default',NULL,NULL,0,1,'2026-11-28 15:38:01','2026-11-28 15:38:01'),
(31,83,11,'W3Schools: HTML Basic','link',NULL,'https://www.w3schools.com/html/html_basic.asp',NULL,NULL,0,1,'2026-11-28 15:38:01','2026-11-28 15:38:01'),
(32,83,11,'Try it: basic HTML structure','link',NULL,'https://www.w3schools.com/html/tryit.asp?filename=tryhtml_basic',NULL,NULL,0,1,'2026-11-28 15:38:01','2026-11-28 15:38:01'),
(33,84,11,'W3Schools: HTML Elements','link',NULL,'https://www.w3schools.com/html/html_elements.asp',NULL,NULL,0,1,'2026-11-28 15:38:01','2026-11-28 15:38:01'),
(34,84,11,'W3Schools tag reference','link',NULL,'https://www.w3schools.com/tags/default.asp',NULL,NULL,0,1,'2026-11-28 15:38:01','2026-11-28 15:38:01'),
(35,85,11,'W3Schools: HTML Attributes','link',NULL,'https://www.w3schools.com/html/html_attributes.asp',NULL,NULL,0,1,'2026-11-28 15:38:01','2026-11-28 15:38:01'),
(36,85,11,'W3Schools: HTML Head','link',NULL,'https://www.w3schools.com/html/html_head.asp',NULL,NULL,0,1,'2026-11-28 15:38:01','2026-11-28 15:38:01'),
(37,86,11,'W3Schools: HTML Headings','link',NULL,'https://www.w3schools.com/html/html_headings.asp',NULL,NULL,0,1,'2026-11-28 15:38:01','2026-11-28 15:38:01'),
(38,86,11,'W3Schools: HTML Paragraphs','link',NULL,'https://www.w3schools.com/html/html_paragraphs.asp',NULL,NULL,0,1,'2026-11-28 15:38:01','2026-11-28 15:38:01'),
(39,87,11,'W3Schools: HTML Links','link',NULL,'https://www.w3schools.com/html/html_links.asp',NULL,NULL,0,1,'2026-11-28 15:38:01','2026-11-28 15:38:01'),
(40,87,11,'Try it: link to another page','link',NULL,'https://www.w3schools.com/html/tryit.asp?filename=tryhtml_links_w3schools',NULL,NULL,0,1,'2026-11-28 15:38:01','2026-11-28 15:38:01'),
(41,88,11,'W3Schools: HTML Images','link',NULL,'https://www.w3schools.com/html/html_images.asp',NULL,NULL,0,1,'2026-11-28 15:38:01','2026-11-28 15:38:01'),
(42,88,11,'Try it: add an image','link',NULL,'https://www.w3schools.com/html/tryit.asp?filename=tryhtml_images',NULL,NULL,0,1,'2026-11-28 15:38:01','2026-11-28 15:38:01'),
(43,89,11,'W3Schools: HTML Lists','link',NULL,'https://www.w3schools.com/html/html_lists.asp',NULL,NULL,0,1,'2026-11-28 15:38:01','2026-11-28 15:38:01'),
(44,89,11,'W3Schools: HTML Tables','link',NULL,'https://www.w3schools.com/html/html_tables.asp',NULL,NULL,0,1,'2026-11-28 15:38:01','2026-11-28 15:38:01'),
(45,90,11,'W3Schools: HTML Forms','link',NULL,'https://www.w3schools.com/html/html_forms.asp',NULL,NULL,0,1,'2026-11-28 15:38:01','2026-11-28 15:38:01'),
(46,90,11,'W3Schools: HTML Input Types','link',NULL,'https://www.w3schools.com/html/html_form_input_types.asp',NULL,NULL,0,1,'2026-11-28 15:38:01','2026-11-28 15:38:01'),
(47,91,11,'W3Schools: HTML Semantic Elements','link',NULL,'https://www.w3schools.com/html/html5_semantic_elements.asp',NULL,NULL,0,1,'2026-11-28 15:38:01','2026-11-28 15:38:01'),
(48,91,11,'W3Schools: HTML Summary','link',NULL,'https://www.w3schools.com/html/html_summary.asp',NULL,NULL,0,1,'2026-11-28 15:38:01','2026-11-28 15:38:01'),
(49,92,11,'W3Schools: HTML Projects','link',NULL,'https://www.w3schools.com/html/html_projects.php',NULL,NULL,0,1,'2026-11-28 15:38:01','2026-11-28 15:38:01'),
(50,92,11,'W3Schools: HTML Examples','link',NULL,'https://www.w3schools.com/html/html_examples.asp',NULL,NULL,0,1,'2026-11-28 15:38:01','2026-11-28 15:38:01'),
(51,93,11,'W3Schools: HTML Quiz','link',NULL,'https://www.w3schools.com/html/html_quiz.asp',NULL,NULL,0,1,'2026-11-28 15:38:01','2026-11-28 15:38:01'),
(52,93,11,'W3Schools: HTML Exercises','link',NULL,'https://www.w3schools.com/html/html_exercises.asp',NULL,NULL,0,1,'2026-11-28 15:38:01','2026-11-28 15:38:01'),
(53,93,11,'W3Schools: HTML Tutorial home','link',NULL,'https://www.w3schools.com/html/default.asp',NULL,NULL,0,1,'2026-11-28 15:38:01','2026-11-28 15:38:01');
/*!40000 ALTER TABLE `learning_materials` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lesson_progress`
--

DROP TABLE IF EXISTS `lesson_progress`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `lesson_progress` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `enrollment_id` int(10) unsigned NOT NULL,
  `lesson_id` int(10) unsigned NOT NULL,
  `student_id` int(10) unsigned NOT NULL,
  `completed_at` datetime NOT NULL DEFAULT current_timestamp(),
  `time_spent_seconds` int(10) unsigned NOT NULL DEFAULT 0,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_lesson_progress` (`enrollment_id`,`lesson_id`),
  KEY `fk_lp_lesson` (`lesson_id`),
  KEY `fk_lp_student` (`student_id`),
  CONSTRAINT `fk_lp_enrollment` FOREIGN KEY (`enrollment_id`) REFERENCES `enrollments` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_lp_lesson` FOREIGN KEY (`lesson_id`) REFERENCES `lessons` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_lp_student` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=311 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lesson_progress`
--

LOCK TABLES `lesson_progress` WRITE;
/*!40000 ALTER TABLE `lesson_progress` DISABLE KEYS */;
INSERT INTO `lesson_progress` VALUES
(1,1,1,6,'2026-11-25 10:14:57',0,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(2,1,2,6,'2026-11-25 10:14:57',0,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(3,1,3,6,'2026-11-25 10:14:57',0,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(4,1,4,6,'2026-11-25 10:14:57',0,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(5,4,7,7,'2026-11-25 10:14:57',0,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(6,4,8,7,'2026-11-25 10:14:57',0,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(7,8,1,10,'2026-11-25 10:14:57',0,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(8,8,2,10,'2026-11-25 10:14:57',0,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(9,8,3,10,'2026-11-25 10:14:57',0,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(10,8,4,10,'2026-11-25 10:14:57',0,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(11,12,1,24,'2026-11-25 10:15:02',0,'2026-11-25 10:15:02','2026-11-25 10:15:02'),
(12,12,2,24,'2026-11-25 10:15:02',0,'2026-11-25 10:15:02','2026-11-25 10:15:02'),
(13,12,3,24,'2026-11-25 10:15:02',0,'2026-11-25 10:15:02','2026-11-25 10:15:02'),
(14,12,4,24,'2026-11-25 10:15:02',0,'2026-11-25 10:15:02','2026-11-25 10:15:02'),
(15,12,5,24,'2026-11-25 10:15:02',0,'2026-11-25 10:15:02','2026-11-25 10:15:02'),
(16,12,6,24,'2026-11-25 10:15:02',0,'2026-11-25 10:15:02','2026-11-25 10:15:02'),
(17,12,7,24,'2026-11-25 10:15:02',0,'2026-11-25 10:15:02','2026-11-25 10:15:02'),
(18,12,8,24,'2026-11-25 10:15:03',0,'2026-11-25 10:15:03','2026-11-25 10:15:03'),
(19,12,9,24,'2026-11-25 10:15:03',0,'2026-11-25 10:15:03','2026-11-25 10:15:03'),
(20,12,10,24,'2026-11-25 10:15:03',0,'2026-11-25 10:15:03','2026-11-25 10:15:03'),
(21,12,11,24,'2026-11-25 10:15:03',0,'2026-11-25 10:15:03','2026-11-25 10:15:03'),
(22,12,12,24,'2026-11-25 10:15:03',0,'2026-11-25 10:15:03','2026-11-25 10:15:03'),
(23,12,13,24,'2026-11-25 10:15:03',0,'2026-11-25 10:15:03','2026-11-25 10:15:03'),
(24,12,14,24,'2026-11-25 10:15:03',0,'2026-11-25 10:15:03','2026-11-25 10:15:03'),
(25,12,15,24,'2026-11-25 10:15:03',0,'2026-11-25 10:15:03','2026-11-25 10:15:03'),
(26,12,16,24,'2026-11-25 10:15:03',0,'2026-11-25 10:15:03','2026-11-25 10:15:03'),
(27,12,17,24,'2026-11-25 10:15:03',0,'2026-11-25 10:15:03','2026-11-25 10:15:03'),
(28,12,18,24,'2026-11-25 10:15:03',0,'2026-11-25 10:15:03','2026-11-25 10:15:03'),
(29,12,19,24,'2026-11-25 10:15:04',0,'2026-11-25 10:15:04','2026-11-25 10:15:04'),
(30,12,20,24,'2026-11-25 10:15:04',0,'2026-11-25 10:15:04','2026-11-25 10:15:04'),
(31,15,1,48,'2026-11-25 10:23:24',0,'2026-11-25 10:23:24','2026-11-25 10:23:24'),
(32,15,2,48,'2026-11-25 10:23:24',0,'2026-11-25 10:23:24','2026-11-25 10:23:24'),
(33,15,3,48,'2026-11-25 10:23:24',0,'2026-11-25 10:23:24','2026-11-25 10:23:24'),
(34,15,4,48,'2026-11-25 10:23:24',0,'2026-11-25 10:23:24','2026-11-25 10:23:24'),
(35,15,5,48,'2026-11-25 10:23:24',0,'2026-11-25 10:23:24','2026-11-25 10:23:24'),
(36,15,6,48,'2026-11-25 10:23:24',0,'2026-11-25 10:23:24','2026-11-25 10:23:24'),
(37,15,7,48,'2026-11-25 10:23:25',0,'2026-11-25 10:23:25','2026-11-25 10:23:25'),
(38,15,8,48,'2026-11-25 10:23:25',0,'2026-11-25 10:23:25','2026-11-25 10:23:25'),
(39,15,9,48,'2026-11-25 10:23:25',0,'2026-11-25 10:23:25','2026-11-25 10:23:25'),
(40,15,10,48,'2026-11-25 10:23:25',0,'2026-11-25 10:23:25','2026-11-25 10:23:25'),
(41,15,11,48,'2026-11-25 10:23:25',0,'2026-11-25 10:23:25','2026-11-25 10:23:25'),
(42,15,12,48,'2026-11-25 10:23:25',0,'2026-11-25 10:23:25','2026-11-25 10:23:25'),
(43,15,13,48,'2026-11-25 10:23:25',0,'2026-11-25 10:23:25','2026-11-25 10:23:25'),
(44,15,14,48,'2026-11-25 10:23:25',0,'2026-11-25 10:23:25','2026-11-25 10:23:25'),
(45,15,15,48,'2026-11-25 10:23:25',0,'2026-11-25 10:23:25','2026-11-25 10:23:25'),
(46,15,16,48,'2026-11-25 10:23:25',0,'2026-11-25 10:23:25','2026-11-25 10:23:25'),
(47,15,17,48,'2026-11-25 10:23:25',0,'2026-11-25 10:23:25','2026-11-25 10:23:25'),
(48,15,18,48,'2026-11-25 10:23:26',0,'2026-11-25 10:23:26','2026-11-25 10:23:26'),
(49,15,19,48,'2026-11-25 10:23:26',0,'2026-11-25 10:23:26','2026-11-25 10:23:26'),
(50,15,20,48,'2026-11-25 10:23:26',0,'2026-11-25 10:23:26','2026-11-25 10:23:26'),
(51,16,1,50,'2026-11-25 10:30:49',0,'2026-11-25 10:30:49','2026-11-25 10:30:49'),
(52,16,2,50,'2026-11-25 10:30:49',0,'2026-11-25 10:30:49','2026-11-25 10:30:49'),
(53,16,3,50,'2026-11-25 10:30:49',0,'2026-11-25 10:30:49','2026-11-25 10:30:49'),
(54,16,4,50,'2026-11-25 10:30:49',0,'2026-11-25 10:30:49','2026-11-25 10:30:49'),
(55,16,5,50,'2026-11-25 10:30:49',0,'2026-11-25 10:30:49','2026-11-25 10:30:49'),
(56,16,6,50,'2026-11-25 10:30:49',0,'2026-11-25 10:30:49','2026-11-25 10:30:49'),
(57,16,7,50,'2026-11-25 10:30:50',0,'2026-11-25 10:30:50','2026-11-25 10:30:50'),
(58,16,8,50,'2026-11-25 10:30:50',0,'2026-11-25 10:30:50','2026-11-25 10:30:50'),
(59,16,9,50,'2026-11-25 10:30:50',0,'2026-11-25 10:30:50','2026-11-25 10:30:50'),
(60,16,10,50,'2026-11-25 10:30:50',0,'2026-11-25 10:30:50','2026-11-25 10:30:50'),
(61,16,11,50,'2026-11-25 10:30:50',0,'2026-11-25 10:30:50','2026-11-25 10:30:50'),
(62,16,12,50,'2026-11-25 10:30:50',0,'2026-11-25 10:30:50','2026-11-25 10:30:50'),
(63,16,13,50,'2026-11-25 10:30:50',0,'2026-11-25 10:30:50','2026-11-25 10:30:50'),
(64,16,14,50,'2026-11-25 10:30:50',0,'2026-11-25 10:30:50','2026-11-25 10:30:50'),
(65,16,15,50,'2026-11-25 10:30:50',0,'2026-11-25 10:30:50','2026-11-25 10:30:50'),
(66,16,16,50,'2026-11-25 10:30:51',0,'2026-11-25 10:30:51','2026-11-25 10:30:51'),
(67,16,17,50,'2026-11-25 10:30:51',0,'2026-11-25 10:30:51','2026-11-25 10:30:51'),
(68,16,18,50,'2026-11-25 10:30:51',0,'2026-11-25 10:30:51','2026-11-25 10:30:51'),
(69,16,19,50,'2026-11-25 10:30:51',0,'2026-11-25 10:30:51','2026-11-25 10:30:51'),
(70,16,20,50,'2026-11-25 10:30:51',0,'2026-11-25 10:30:51','2026-11-25 10:30:51'),
(71,17,1,52,'2026-11-25 10:46:15',0,'2026-11-25 10:46:15','2026-11-25 10:46:15'),
(72,17,2,52,'2026-11-25 10:46:15',0,'2026-11-25 10:46:15','2026-11-25 10:46:15'),
(73,17,3,52,'2026-11-25 10:46:15',0,'2026-11-25 10:46:15','2026-11-25 10:46:15'),
(74,17,4,52,'2026-11-25 10:46:16',0,'2026-11-25 10:46:16','2026-11-25 10:46:16'),
(75,17,5,52,'2026-11-25 10:46:16',0,'2026-11-25 10:46:16','2026-11-25 10:46:16'),
(76,17,6,52,'2026-11-25 10:46:16',0,'2026-11-25 10:46:16','2026-11-25 10:46:16'),
(77,17,7,52,'2026-11-25 10:46:16',0,'2026-11-25 10:46:16','2026-11-25 10:46:16'),
(78,17,8,52,'2026-11-25 10:46:16',0,'2026-11-25 10:46:16','2026-11-25 10:46:16'),
(79,17,9,52,'2026-11-25 10:46:16',0,'2026-11-25 10:46:16','2026-11-25 10:46:16'),
(80,17,10,52,'2026-11-25 10:46:16',0,'2026-11-25 10:46:16','2026-11-25 10:46:16'),
(81,17,11,52,'2026-11-25 10:46:16',0,'2026-11-25 10:46:16','2026-11-25 10:46:16'),
(82,17,12,52,'2026-11-25 10:46:17',0,'2026-11-25 10:46:17','2026-11-25 10:46:17'),
(83,17,13,52,'2026-11-25 10:46:17',0,'2026-11-25 10:46:17','2026-11-25 10:46:17'),
(84,17,14,52,'2026-11-25 10:46:17',0,'2026-11-25 10:46:17','2026-11-25 10:46:17'),
(85,17,15,52,'2026-11-25 10:46:17',0,'2026-11-25 10:46:17','2026-11-25 10:46:17'),
(86,17,16,52,'2026-11-25 10:46:17',0,'2026-11-25 10:46:17','2026-11-25 10:46:17'),
(87,17,17,52,'2026-11-25 10:46:17',0,'2026-11-25 10:46:17','2026-11-25 10:46:17'),
(88,17,18,52,'2026-11-25 10:46:17',0,'2026-11-25 10:46:17','2026-11-25 10:46:17'),
(89,17,19,52,'2026-11-25 10:46:17',0,'2026-11-25 10:46:17','2026-11-25 10:46:17'),
(90,17,20,52,'2026-11-25 10:46:17',0,'2026-11-25 10:46:17','2026-11-25 10:46:17'),
(91,18,1,54,'2026-11-25 10:51:47',0,'2026-11-25 10:51:47','2026-11-25 10:51:47'),
(92,18,2,54,'2026-11-25 10:51:48',0,'2026-11-25 10:51:48','2026-11-25 10:51:48'),
(93,18,3,54,'2026-11-25 10:51:48',0,'2026-11-25 10:51:48','2026-11-25 10:51:48'),
(94,18,4,54,'2026-11-25 10:51:48',0,'2026-11-25 10:51:48','2026-11-25 10:51:48'),
(95,18,5,54,'2026-11-25 10:51:48',0,'2026-11-25 10:51:48','2026-11-25 10:51:48'),
(96,18,6,54,'2026-11-25 10:51:48',0,'2026-11-25 10:51:48','2026-11-25 10:51:48'),
(97,18,7,54,'2026-11-25 10:51:48',0,'2026-11-25 10:51:48','2026-11-25 10:51:48'),
(98,18,8,54,'2026-11-25 10:51:48',0,'2026-11-25 10:51:48','2026-11-25 10:51:48'),
(99,18,9,54,'2026-11-25 10:51:48',0,'2026-11-25 10:51:48','2026-11-25 10:51:48'),
(100,18,10,54,'2026-11-25 10:51:48',0,'2026-11-25 10:51:48','2026-11-25 10:51:48'),
(101,18,11,54,'2026-11-25 10:51:49',0,'2026-11-25 10:51:49','2026-11-25 10:51:49'),
(102,18,12,54,'2026-11-25 10:51:49',0,'2026-11-25 10:51:49','2026-11-25 10:51:49'),
(103,18,13,54,'2026-11-25 10:51:49',0,'2026-11-25 10:51:49','2026-11-25 10:51:49'),
(104,18,14,54,'2026-11-25 10:51:49',0,'2026-11-25 10:51:49','2026-11-25 10:51:49'),
(105,18,15,54,'2026-11-25 10:51:49',0,'2026-11-25 10:51:49','2026-11-25 10:51:49'),
(106,18,16,54,'2026-11-25 10:51:49',0,'2026-11-25 10:51:49','2026-11-25 10:51:49'),
(107,18,17,54,'2026-11-25 10:51:49',0,'2026-11-25 10:51:49','2026-11-25 10:51:49'),
(108,18,18,54,'2026-11-25 10:51:49',0,'2026-11-25 10:51:49','2026-11-25 10:51:49'),
(109,18,19,54,'2026-11-25 10:51:49',0,'2026-11-25 10:51:49','2026-11-25 10:51:49'),
(110,18,20,54,'2026-11-25 10:51:50',0,'2026-11-25 10:51:50','2026-11-25 10:51:50'),
(111,19,1,56,'2026-11-25 11:02:30',0,'2026-11-25 11:02:30','2026-11-25 11:02:30'),
(112,19,2,56,'2026-11-25 11:02:30',0,'2026-11-25 11:02:30','2026-11-25 11:02:30'),
(113,19,3,56,'2026-11-25 11:02:30',0,'2026-11-25 11:02:30','2026-11-25 11:02:30'),
(114,19,4,56,'2026-11-25 11:02:30',0,'2026-11-25 11:02:30','2026-11-25 11:02:30'),
(115,19,5,56,'2026-11-25 11:02:30',0,'2026-11-25 11:02:30','2026-11-25 11:02:30'),
(116,19,6,56,'2026-11-25 11:02:31',0,'2026-11-25 11:02:31','2026-11-25 11:02:31'),
(117,19,7,56,'2026-11-25 11:02:31',0,'2026-11-25 11:02:31','2026-11-25 11:02:31'),
(118,19,8,56,'2026-11-25 11:02:31',0,'2026-11-25 11:02:31','2026-11-25 11:02:31'),
(119,19,9,56,'2026-11-25 11:02:31',0,'2026-11-25 11:02:31','2026-11-25 11:02:31'),
(120,19,10,56,'2026-11-25 11:02:31',0,'2026-11-25 11:02:31','2026-11-25 11:02:31'),
(121,19,11,56,'2026-11-25 11:02:31',0,'2026-11-25 11:02:31','2026-11-25 11:02:31'),
(122,19,12,56,'2026-11-25 11:02:31',0,'2026-11-25 11:02:31','2026-11-25 11:02:31'),
(123,19,13,56,'2026-11-25 11:02:32',0,'2026-11-25 11:02:32','2026-11-25 11:02:32'),
(124,19,14,56,'2026-11-25 11:02:32',0,'2026-11-25 11:02:32','2026-11-25 11:02:32'),
(125,19,15,56,'2026-11-25 11:02:32',0,'2026-11-25 11:02:32','2026-11-25 11:02:32'),
(126,19,16,56,'2026-11-25 11:02:32',0,'2026-11-25 11:02:32','2026-11-25 11:02:32'),
(127,19,17,56,'2026-11-25 11:02:32',0,'2026-11-25 11:02:32','2026-11-25 11:02:32'),
(128,19,18,56,'2026-11-25 11:02:32',0,'2026-11-25 11:02:32','2026-11-25 11:02:32'),
(129,19,19,56,'2026-11-25 11:02:32',0,'2026-11-25 11:02:32','2026-11-25 11:02:32'),
(130,19,20,56,'2026-11-25 11:02:33',0,'2026-11-25 11:02:33','2026-11-25 11:02:33'),
(131,22,1,80,'2026-11-25 11:04:46',0,'2026-11-25 11:04:46','2026-11-25 11:04:46'),
(132,22,2,80,'2026-11-25 11:04:47',0,'2026-11-25 11:04:47','2026-11-25 11:04:47'),
(133,22,3,80,'2026-11-25 11:04:47',0,'2026-11-25 11:04:47','2026-11-25 11:04:47'),
(134,22,4,80,'2026-11-25 11:04:47',0,'2026-11-25 11:04:47','2026-11-25 11:04:47'),
(135,22,5,80,'2026-11-25 11:04:47',0,'2026-11-25 11:04:47','2026-11-25 11:04:47'),
(136,22,6,80,'2026-11-25 11:04:47',0,'2026-11-25 11:04:47','2026-11-25 11:04:47'),
(137,22,7,80,'2026-11-25 11:04:47',0,'2026-11-25 11:04:47','2026-11-25 11:04:47'),
(138,22,8,80,'2026-11-25 11:04:48',0,'2026-11-25 11:04:48','2026-11-25 11:04:48'),
(139,22,9,80,'2026-11-25 11:04:48',0,'2026-11-25 11:04:48','2026-11-25 11:04:48'),
(140,22,10,80,'2026-11-25 11:04:48',0,'2026-11-25 11:04:48','2026-11-25 11:04:48'),
(141,22,11,80,'2026-11-25 11:04:48',0,'2026-11-25 11:04:48','2026-11-25 11:04:48'),
(142,22,12,80,'2026-11-25 11:04:48',0,'2026-11-25 11:04:48','2026-11-25 11:04:48'),
(143,22,13,80,'2026-11-25 11:04:48',0,'2026-11-25 11:04:48','2026-11-25 11:04:48'),
(144,22,14,80,'2026-11-25 11:04:48',0,'2026-11-25 11:04:48','2026-11-25 11:04:48'),
(145,22,15,80,'2026-11-25 11:04:48',0,'2026-11-25 11:04:48','2026-11-25 11:04:48'),
(146,22,16,80,'2026-11-25 11:04:48',0,'2026-11-25 11:04:48','2026-11-25 11:04:48'),
(147,22,17,80,'2026-11-25 11:04:48',0,'2026-11-25 11:04:48','2026-11-25 11:04:48'),
(148,22,18,80,'2026-11-25 11:04:49',0,'2026-11-25 11:04:49','2026-11-25 11:04:49'),
(149,22,19,80,'2026-11-25 11:04:49',0,'2026-11-25 11:04:49','2026-11-25 11:04:49'),
(150,22,20,80,'2026-11-25 11:04:49',0,'2026-11-25 11:04:49','2026-11-25 11:04:49'),
(151,23,1,82,'2026-11-25 11:07:48',0,'2026-11-25 11:07:48','2026-11-25 11:07:48'),
(152,23,2,82,'2026-11-25 11:07:48',0,'2026-11-25 11:07:48','2026-11-25 11:07:48'),
(153,23,3,82,'2026-11-25 11:07:48',0,'2026-11-25 11:07:48','2026-11-25 11:07:48'),
(154,23,4,82,'2026-11-25 11:07:48',0,'2026-11-25 11:07:48','2026-11-25 11:07:48'),
(155,23,5,82,'2026-11-25 11:07:49',0,'2026-11-25 11:07:49','2026-11-25 11:07:49'),
(156,23,6,82,'2026-11-25 11:07:49',0,'2026-11-25 11:07:49','2026-11-25 11:07:49'),
(157,23,7,82,'2026-11-25 11:07:49',0,'2026-11-25 11:07:49','2026-11-25 11:07:49'),
(158,23,8,82,'2026-11-25 11:07:49',0,'2026-11-25 11:07:49','2026-11-25 11:07:49'),
(159,23,9,82,'2026-11-25 11:07:49',0,'2026-11-25 11:07:49','2026-11-25 11:07:49'),
(160,23,10,82,'2026-11-25 11:07:49',0,'2026-11-25 11:07:49','2026-11-25 11:07:49'),
(161,23,11,82,'2026-11-25 11:07:49',0,'2026-11-25 11:07:49','2026-11-25 11:07:49'),
(162,23,12,82,'2026-11-25 11:07:49',0,'2026-11-25 11:07:49','2026-11-25 11:07:49'),
(163,23,13,82,'2026-11-25 11:07:50',0,'2026-11-25 11:07:50','2026-11-25 11:07:50'),
(164,23,14,82,'2026-11-25 11:07:50',0,'2026-11-25 11:07:50','2026-11-25 11:07:50'),
(165,23,15,82,'2026-11-25 11:07:50',0,'2026-11-25 11:07:50','2026-11-25 11:07:50'),
(166,23,16,82,'2026-11-25 11:07:50',0,'2026-11-25 11:07:50','2026-11-25 11:07:50'),
(167,23,17,82,'2026-11-25 11:07:50',0,'2026-11-25 11:07:50','2026-11-25 11:07:50'),
(168,23,18,82,'2026-11-25 11:07:50',0,'2026-11-25 11:07:50','2026-11-25 11:07:50'),
(169,23,19,82,'2026-11-25 11:07:50',0,'2026-11-25 11:07:50','2026-11-25 11:07:50'),
(170,23,20,82,'2026-11-25 11:07:51',0,'2026-11-25 11:07:51','2026-11-25 11:07:51'),
(171,24,1,84,'2026-11-25 11:08:34',0,'2026-11-25 11:08:34','2026-11-25 11:08:34'),
(172,24,2,84,'2026-11-25 11:08:34',0,'2026-11-25 11:08:34','2026-11-25 11:08:34'),
(173,24,3,84,'2026-11-25 11:08:34',0,'2026-11-25 11:08:34','2026-11-25 11:08:34'),
(174,24,4,84,'2026-11-25 11:08:34',0,'2026-11-25 11:08:34','2026-11-25 11:08:34'),
(175,24,5,84,'2026-11-25 11:08:35',0,'2026-11-25 11:08:35','2026-11-25 11:08:35'),
(176,24,6,84,'2026-11-25 11:08:35',0,'2026-11-25 11:08:35','2026-11-25 11:08:35'),
(177,24,7,84,'2026-11-25 11:08:35',0,'2026-11-25 11:08:35','2026-11-25 11:08:35'),
(178,24,8,84,'2026-11-25 11:08:35',0,'2026-11-25 11:08:35','2026-11-25 11:08:35'),
(179,24,9,84,'2026-11-25 11:08:35',0,'2026-11-25 11:08:35','2026-11-25 11:08:35'),
(180,24,10,84,'2026-11-25 11:08:35',0,'2026-11-25 11:08:35','2026-11-25 11:08:35'),
(181,24,11,84,'2026-11-25 11:08:35',0,'2026-11-25 11:08:35','2026-11-25 11:08:35'),
(182,24,12,84,'2026-11-25 11:08:36',0,'2026-11-25 11:08:36','2026-11-25 11:08:36'),
(183,24,13,84,'2026-11-25 11:08:36',0,'2026-11-25 11:08:36','2026-11-25 11:08:36'),
(184,24,14,84,'2026-11-25 11:08:36',0,'2026-11-25 11:08:36','2026-11-25 11:08:36'),
(185,24,15,84,'2026-11-25 11:08:36',0,'2026-11-25 11:08:36','2026-11-25 11:08:36'),
(186,24,16,84,'2026-11-25 11:08:36',0,'2026-11-25 11:08:36','2026-11-25 11:08:36'),
(187,24,17,84,'2026-11-25 11:08:36',0,'2026-11-25 11:08:36','2026-11-25 11:08:36'),
(188,24,18,84,'2026-11-25 11:08:37',0,'2026-11-25 11:08:37','2026-11-25 11:08:37'),
(189,24,19,84,'2026-11-25 11:08:37',0,'2026-11-25 11:08:37','2026-11-25 11:08:37'),
(190,24,20,84,'2026-11-25 11:08:37',0,'2026-11-25 11:08:37','2026-11-25 11:08:37'),
(191,25,1,86,'2026-11-25 11:09:49',0,'2026-11-25 11:09:49','2026-11-25 11:09:49'),
(192,25,2,86,'2026-11-25 11:09:49',0,'2026-11-25 11:09:49','2026-11-25 11:09:49'),
(193,25,3,86,'2026-11-25 11:09:49',0,'2026-11-25 11:09:49','2026-11-25 11:09:49'),
(194,25,4,86,'2026-11-25 11:09:49',0,'2026-11-25 11:09:49','2026-11-25 11:09:49'),
(195,25,5,86,'2026-11-25 11:09:50',0,'2026-11-25 11:09:50','2026-11-25 11:09:50'),
(196,25,6,86,'2026-11-25 11:09:50',0,'2026-11-25 11:09:50','2026-11-25 11:09:50'),
(197,25,7,86,'2026-11-25 11:09:50',0,'2026-11-25 11:09:50','2026-11-25 11:09:50'),
(198,25,8,86,'2026-11-25 11:09:50',0,'2026-11-25 11:09:50','2026-11-25 11:09:50'),
(199,25,9,86,'2026-11-25 11:09:50',0,'2026-11-25 11:09:50','2026-11-25 11:09:50'),
(200,25,10,86,'2026-11-25 11:09:50',0,'2026-11-25 11:09:50','2026-11-25 11:09:50'),
(201,25,11,86,'2026-11-25 11:09:50',0,'2026-11-25 11:09:50','2026-11-25 11:09:50'),
(202,25,12,86,'2026-11-25 11:09:51',0,'2026-11-25 11:09:51','2026-11-25 11:09:51'),
(203,25,13,86,'2026-11-25 11:09:51',0,'2026-11-25 11:09:51','2026-11-25 11:09:51'),
(204,25,14,86,'2026-11-25 11:09:51',0,'2026-11-25 11:09:51','2026-11-25 11:09:51'),
(205,25,15,86,'2026-11-25 11:09:51',0,'2026-11-25 11:09:51','2026-11-25 11:09:51'),
(206,25,16,86,'2026-11-25 11:09:51',0,'2026-11-25 11:09:51','2026-11-25 11:09:51'),
(207,25,17,86,'2026-11-25 11:09:51',0,'2026-11-25 11:09:51','2026-11-25 11:09:51'),
(208,25,18,86,'2026-11-25 11:09:51',0,'2026-11-25 11:09:51','2026-11-25 11:09:51'),
(209,25,19,86,'2026-11-25 11:09:51',0,'2026-11-25 11:09:51','2026-11-25 11:09:51'),
(210,25,20,86,'2026-11-25 11:09:52',0,'2026-11-25 11:09:52','2026-11-25 11:09:52'),
(211,26,1,88,'2026-11-25 11:10:42',0,'2026-11-25 11:10:42','2026-11-25 11:10:42'),
(212,26,2,88,'2026-11-25 11:10:42',0,'2026-11-25 11:10:42','2026-11-25 11:10:42'),
(213,26,3,88,'2026-11-25 11:10:43',0,'2026-11-25 11:10:43','2026-11-25 11:10:43'),
(214,26,4,88,'2026-11-25 11:10:43',0,'2026-11-25 11:10:43','2026-11-25 11:10:43'),
(215,26,5,88,'2026-11-25 11:10:43',0,'2026-11-25 11:10:43','2026-11-25 11:10:43'),
(216,26,6,88,'2026-11-25 11:10:43',0,'2026-11-25 11:10:43','2026-11-25 11:10:43'),
(217,26,7,88,'2026-11-25 11:10:43',0,'2026-11-25 11:10:43','2026-11-25 11:10:43'),
(218,26,8,88,'2026-11-25 11:10:43',0,'2026-11-25 11:10:43','2026-11-25 11:10:43'),
(219,26,9,88,'2026-11-25 11:10:43',0,'2026-11-25 11:10:43','2026-11-25 11:10:43'),
(220,26,10,88,'2026-11-25 11:10:44',0,'2026-11-25 11:10:44','2026-11-25 11:10:44'),
(221,26,11,88,'2026-11-25 11:10:44',0,'2026-11-25 11:10:44','2026-11-25 11:10:44'),
(222,26,12,88,'2026-11-25 11:10:44',0,'2026-11-25 11:10:44','2026-11-25 11:10:44'),
(223,26,13,88,'2026-11-25 11:10:44',0,'2026-11-25 11:10:44','2026-11-25 11:10:44'),
(224,26,14,88,'2026-11-25 11:10:44',0,'2026-11-25 11:10:44','2026-11-25 11:10:44'),
(225,26,15,88,'2026-11-25 11:10:44',0,'2026-11-25 11:10:44','2026-11-25 11:10:44'),
(226,26,16,88,'2026-11-25 11:10:44',0,'2026-11-25 11:10:44','2026-11-25 11:10:44'),
(227,26,17,88,'2026-11-25 11:10:44',0,'2026-11-25 11:10:44','2026-11-25 11:10:44'),
(228,26,18,88,'2026-11-25 11:10:45',0,'2026-11-25 11:10:45','2026-11-25 11:10:45'),
(229,26,19,88,'2026-11-25 11:10:45',0,'2026-11-25 11:10:45','2026-11-25 11:10:45'),
(230,26,20,88,'2026-11-25 11:10:45',0,'2026-11-25 11:10:45','2026-11-25 11:10:45'),
(231,29,1,112,'2026-11-25 12:09:46',0,'2026-11-25 12:09:46','2026-11-25 12:09:46'),
(232,29,2,112,'2026-11-25 12:09:46',0,'2026-11-25 12:09:46','2026-11-25 12:09:46'),
(233,29,3,112,'2026-11-25 12:09:47',0,'2026-11-25 12:09:47','2026-11-25 12:09:47'),
(234,29,4,112,'2026-11-25 12:09:47',0,'2026-11-25 12:09:47','2026-11-25 12:09:47'),
(235,29,5,112,'2026-11-25 12:09:47',0,'2026-11-25 12:09:47','2026-11-25 12:09:47'),
(236,29,6,112,'2026-11-25 12:09:47',0,'2026-11-25 12:09:47','2026-11-25 12:09:47'),
(237,29,7,112,'2026-11-25 12:09:47',0,'2026-11-25 12:09:47','2026-11-25 12:09:47'),
(238,29,8,112,'2026-11-25 12:09:47',0,'2026-11-25 12:09:47','2026-11-25 12:09:47'),
(239,29,9,112,'2026-11-25 12:09:48',0,'2026-11-25 12:09:48','2026-11-25 12:09:48'),
(240,29,10,112,'2026-11-25 12:09:48',0,'2026-11-25 12:09:48','2026-11-25 12:09:48'),
(241,29,11,112,'2026-11-25 12:09:48',0,'2026-11-25 12:09:48','2026-11-25 12:09:48'),
(242,29,12,112,'2026-11-25 12:09:48',0,'2026-11-25 12:09:48','2026-11-25 12:09:48'),
(243,29,13,112,'2026-11-25 12:09:48',0,'2026-11-25 12:09:48','2026-11-25 12:09:48'),
(244,29,14,112,'2026-11-25 12:09:48',0,'2026-11-25 12:09:48','2026-11-25 12:09:48'),
(245,29,15,112,'2026-11-25 12:09:49',0,'2026-11-25 12:09:49','2026-11-25 12:09:49'),
(246,29,16,112,'2026-11-25 12:09:49',0,'2026-11-25 12:09:49','2026-11-25 12:09:49'),
(247,29,17,112,'2026-11-25 12:09:49',0,'2026-11-25 12:09:49','2026-11-25 12:09:49'),
(248,29,18,112,'2026-11-25 12:09:49',0,'2026-11-25 12:09:49','2026-11-25 12:09:49'),
(249,29,19,112,'2026-11-25 12:09:49',0,'2026-11-25 12:09:49','2026-11-25 12:09:49'),
(250,29,20,112,'2026-11-25 12:09:49',0,'2026-11-25 12:09:49','2026-11-25 12:09:49'),
(251,32,1,136,'2026-11-25 12:45:36',0,'2026-11-25 12:45:36','2026-11-25 12:45:36'),
(252,32,2,136,'2026-11-25 12:45:36',0,'2026-11-25 12:45:36','2026-11-25 12:45:36'),
(253,32,3,136,'2026-11-25 12:45:36',0,'2026-11-25 12:45:36','2026-11-25 12:45:36'),
(254,32,4,136,'2026-11-25 12:45:36',0,'2026-11-25 12:45:36','2026-11-25 12:45:36'),
(255,32,5,136,'2026-11-25 12:45:36',0,'2026-11-25 12:45:36','2026-11-25 12:45:36'),
(256,32,6,136,'2026-11-25 12:45:36',0,'2026-11-25 12:45:36','2026-11-25 12:45:36'),
(257,32,7,136,'2026-11-25 12:45:37',0,'2026-11-25 12:45:37','2026-11-25 12:45:37'),
(258,32,8,136,'2026-11-25 12:45:37',0,'2026-11-25 12:45:37','2026-11-25 12:45:37'),
(259,32,9,136,'2026-11-25 12:45:37',0,'2026-11-25 12:45:37','2026-11-25 12:45:37'),
(260,32,10,136,'2026-11-25 12:45:37',0,'2026-11-25 12:45:37','2026-11-25 12:45:37'),
(261,32,11,136,'2026-11-25 12:45:37',0,'2026-11-25 12:45:37','2026-11-25 12:45:37'),
(262,32,12,136,'2026-11-25 12:45:37',0,'2026-11-25 12:45:37','2026-11-25 12:45:37'),
(263,32,13,136,'2026-11-25 12:45:37',0,'2026-11-25 12:45:37','2026-11-25 12:45:37'),
(264,32,14,136,'2026-11-25 12:45:38',0,'2026-11-25 12:45:38','2026-11-25 12:45:38'),
(265,32,15,136,'2026-11-25 12:45:38',0,'2026-11-25 12:45:38','2026-11-25 12:45:38'),
(266,32,16,136,'2026-11-25 12:45:38',0,'2026-11-25 12:45:38','2026-11-25 12:45:38'),
(267,32,17,136,'2026-11-25 12:45:38',0,'2026-11-25 12:45:38','2026-11-25 12:45:38'),
(268,32,18,136,'2026-11-25 12:45:38',0,'2026-11-25 12:45:38','2026-11-25 12:45:38'),
(269,32,19,136,'2026-11-25 12:45:38',0,'2026-11-25 12:45:38','2026-11-25 12:45:38'),
(270,32,20,136,'2026-11-25 12:45:38',0,'2026-11-25 12:45:38','2026-11-25 12:45:38'),
(271,35,1,160,'2026-11-25 12:49:04',0,'2026-11-25 12:49:04','2026-11-25 12:49:04'),
(272,35,2,160,'2026-11-25 12:49:05',0,'2026-11-25 12:49:05','2026-11-25 12:49:05'),
(273,35,3,160,'2026-11-25 12:49:05',0,'2026-11-25 12:49:05','2026-11-25 12:49:05'),
(274,35,4,160,'2026-11-25 12:49:05',0,'2026-11-25 12:49:05','2026-11-25 12:49:05'),
(275,35,5,160,'2026-11-25 12:49:05',0,'2026-11-25 12:49:05','2026-11-25 12:49:05'),
(276,35,6,160,'2026-11-25 12:49:05',0,'2026-11-25 12:49:05','2026-11-25 12:49:05'),
(277,35,7,160,'2026-11-25 12:49:05',0,'2026-11-25 12:49:05','2026-11-25 12:49:05'),
(278,35,8,160,'2026-11-25 12:49:06',0,'2026-11-25 12:49:06','2026-11-25 12:49:06'),
(279,35,9,160,'2026-11-25 12:49:06',0,'2026-11-25 12:49:06','2026-11-25 12:49:06'),
(280,35,10,160,'2026-11-25 12:49:06',0,'2026-11-25 12:49:06','2026-11-25 12:49:06'),
(281,35,11,160,'2026-11-25 12:49:06',0,'2026-11-25 12:49:06','2026-11-25 12:49:06'),
(282,35,12,160,'2026-11-25 12:49:06',0,'2026-11-25 12:49:06','2026-11-25 12:49:06'),
(283,35,13,160,'2026-11-25 12:49:06',0,'2026-11-25 12:49:06','2026-11-25 12:49:06'),
(284,35,14,160,'2026-11-25 12:49:07',0,'2026-11-25 12:49:07','2026-11-25 12:49:07'),
(285,35,15,160,'2026-11-25 12:49:07',0,'2026-11-25 12:49:07','2026-11-25 12:49:07'),
(286,35,16,160,'2026-11-25 12:49:07',0,'2026-11-25 12:49:07','2026-11-25 12:49:07'),
(287,35,17,160,'2026-11-25 12:49:07',0,'2026-11-25 12:49:07','2026-11-25 12:49:07'),
(288,35,18,160,'2026-11-25 12:49:07',0,'2026-11-25 12:49:07','2026-11-25 12:49:07'),
(289,35,19,160,'2026-11-25 12:49:07',0,'2026-11-25 12:49:07','2026-11-25 12:49:07'),
(290,35,20,160,'2026-11-25 12:49:07',0,'2026-11-25 12:49:07','2026-11-25 12:49:07'),
(291,38,1,184,'2026-11-25 13:07:39',0,'2026-11-25 13:07:39','2026-11-25 13:07:39'),
(292,38,2,184,'2026-11-25 13:07:39',0,'2026-11-25 13:07:39','2026-11-25 13:07:39'),
(293,38,3,184,'2026-11-25 13:07:39',0,'2026-11-25 13:07:39','2026-11-25 13:07:39'),
(294,38,4,184,'2026-11-25 13:07:39',0,'2026-11-25 13:07:39','2026-11-25 13:07:39'),
(295,38,5,184,'2026-11-25 13:07:40',0,'2026-11-25 13:07:40','2026-11-25 13:07:40'),
(296,38,6,184,'2026-11-25 13:07:40',0,'2026-11-25 13:07:40','2026-11-25 13:07:40'),
(297,38,7,184,'2026-11-25 13:07:40',0,'2026-11-25 13:07:40','2026-11-25 13:07:40'),
(298,38,8,184,'2026-11-25 13:07:40',0,'2026-11-25 13:07:40','2026-11-25 13:07:40'),
(299,38,9,184,'2026-11-25 13:07:40',0,'2026-11-25 13:07:40','2026-11-25 13:07:40'),
(300,38,10,184,'2026-11-25 13:07:40',0,'2026-11-25 13:07:40','2026-11-25 13:07:40'),
(301,38,11,184,'2026-11-25 13:07:40',0,'2026-11-25 13:07:40','2026-11-25 13:07:40'),
(302,38,12,184,'2026-11-25 13:07:41',0,'2026-11-25 13:07:41','2026-11-25 13:07:41'),
(303,38,13,184,'2026-11-25 13:07:41',0,'2026-11-25 13:07:41','2026-11-25 13:07:41'),
(304,38,14,184,'2026-11-25 13:07:41',0,'2026-11-25 13:07:41','2026-11-25 13:07:41'),
(305,38,15,184,'2026-11-25 13:07:41',0,'2026-11-25 13:07:41','2026-11-25 13:07:41'),
(306,38,16,184,'2026-11-25 13:07:41',0,'2026-11-25 13:07:41','2026-11-25 13:07:41'),
(307,38,17,184,'2026-11-25 13:07:41',0,'2026-11-25 13:07:41','2026-11-25 13:07:41'),
(308,38,18,184,'2026-11-25 13:07:41',0,'2026-11-25 13:07:41','2026-11-25 13:07:41'),
(309,38,19,184,'2026-11-25 13:07:41',0,'2026-11-25 13:07:41','2026-11-25 13:07:41'),
(310,38,20,184,'2026-11-25 13:07:42',0,'2026-11-25 13:07:42','2026-11-25 13:07:42');
/*!40000 ALTER TABLE `lesson_progress` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lessons`
--

DROP TABLE IF EXISTS `lessons`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `lessons` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `course_id` int(10) unsigned NOT NULL,
  `module_id` int(10) unsigned NOT NULL,
  `title` varchar(200) NOT NULL,
  `slug` varchar(220) NOT NULL,
  `description` text DEFAULT NULL,
  `content` longtext DEFAULT NULL,
  `video_url` varchar(500) DEFAULT NULL,
  `video_file` varchar(255) DEFAULT NULL,
  `duration_minutes` int(10) unsigned NOT NULL DEFAULT 0,
  `sort_order` int(10) unsigned NOT NULL DEFAULT 0,
  `is_preview` tinyint(1) NOT NULL DEFAULT 0,
  `available_from` datetime DEFAULT NULL,
  `status` enum('draft','published') NOT NULL DEFAULT 'published',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `fk_lessons_module` (`module_id`),
  KEY `idx_lessons_course_order` (`course_id`,`module_id`,`sort_order`),
  CONSTRAINT `fk_lessons_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_lessons_module` FOREIGN KEY (`module_id`) REFERENCES `course_modules` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=94 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lessons`
--

LOCK TABLES `lessons` WRITE;
/*!40000 ALTER TABLE `lessons` DISABLE KEYS */;
INSERT INTO `lessons` VALUES
(1,1,1,'Understanding yourself','understanding-yourself','Identify your strengths, values and the habits that hold you back.',NULL,NULL,NULL,40,1,1,NULL,'published','2026-11-25 10:14:57','2026-11-25 15:13:53'),
(2,1,1,'Setting goals that stick','setting-goals-that-stick','Turn ambition into goals you can actually work towards.',NULL,NULL,NULL,40,2,0,NULL,'published','2026-11-25 10:14:57','2026-11-25 15:13:53'),
(3,1,1,'Leading yourself and others','leading-yourself-and-others','Self-discipline, decision-making and leading with integrity.',NULL,NULL,NULL,40,3,0,NULL,'published','2026-11-25 10:14:57','2026-11-25 15:13:53'),
(4,1,2,'AI basics for study and work','ai-basics-for-study-and-work','What AI tools can and cannot do, and how to use them well.',NULL,NULL,NULL,40,1,0,NULL,'published','2026-11-25 10:14:57','2026-11-25 15:13:53'),
(5,1,2,'Practical computer skills','practical-computer-skills','Documents, spreadsheets and confident online collaboration.',NULL,NULL,NULL,40,2,0,NULL,'published','2026-11-25 10:14:57','2026-11-25 15:13:53'),
(6,1,2,'Using AI responsibly','using-ai-responsibly','Privacy, accuracy and ethical use of AI tools.',NULL,NULL,NULL,40,3,0,NULL,'published','2026-11-25 10:14:57','2026-11-25 15:13:53'),
(7,1,3,'Budgeting and saving','budgeting-and-saving','Track what comes in, control what goes out and build a buffer.',NULL,NULL,NULL,40,1,0,NULL,'published','2026-11-25 10:14:57','2026-11-25 15:13:53'),
(8,1,3,'Understanding credit and mobile money','understanding-credit-and-mobile-money','Loans, interest, mobile money and avoiding debt traps.',NULL,NULL,NULL,40,2,0,NULL,'published','2026-11-25 10:14:57','2026-11-25 15:13:53'),
(9,1,3,'From idea to enterprise','from-idea-to-enterprise','Test a business idea, cost it and take the first step.',NULL,NULL,NULL,40,3,0,NULL,'published','2026-11-25 10:14:57','2026-11-25 15:13:53'),
(10,1,4,'Speaking clearly and confidently','speaking-clearly-and-confidently','Prepare, structure and deliver a short talk.',NULL,NULL,NULL,40,1,0,NULL,'published','2026-11-25 10:14:57','2026-11-25 15:13:53'),
(11,1,4,'Presenting to an audience','presenting-to-an-audience','Handle nerves, questions and difficult audiences.',NULL,NULL,NULL,40,2,0,NULL,'published','2026-11-25 10:14:57','2026-11-25 15:13:53'),
(12,1,4,'Writing that gets read','writing-that-gets-read','Clear emails, applications and reports.',NULL,NULL,NULL,40,3,0,NULL,'published','2026-11-25 10:14:57','2026-11-25 15:13:53'),
(13,1,5,'Knowing your career options','knowing-your-career-options','Map your interests and strengths to real pathways.',NULL,NULL,NULL,40,1,0,NULL,'published','2026-11-25 10:14:57','2026-11-25 15:13:53'),
(14,1,5,'University, courses and scholarships','university-courses-and-scholarships','Compare institutions and courses, and build a strong application.',NULL,NULL,NULL,40,2,0,NULL,'published','2026-11-25 10:14:57','2026-11-25 15:13:53'),
(15,1,5,'CVs, interviews and workplace readiness','cvs-interviews-and-workplace-readiness','Present yourself well and start work confidently.',NULL,NULL,NULL,40,3,0,NULL,'published','2026-11-25 10:14:57','2026-11-25 15:13:53'),
(16,1,6,'Your digital footprint','your-digital-footprint','Understand what you leave online and who can see it.',NULL,NULL,NULL,40,1,0,NULL,'published','2026-11-25 10:14:57','2026-11-25 15:13:53'),
(17,1,6,'Scams, privacy and passwords','scams-privacy-and-passwords','Recognise fraud and protect your accounts and money.',NULL,NULL,NULL,40,2,0,NULL,'published','2026-11-25 10:14:57','2026-11-25 15:13:53'),
(18,1,6,'Misinformation and respectful conduct','misinformation-and-respectful-conduct','Check what you share and behave well online.',NULL,NULL,NULL,40,3,0,NULL,'published','2026-11-25 10:14:57','2026-11-25 15:13:53'),
(19,1,7,'Rights, duties and the law','rights-duties-and-the-law','What you are entitled to and what you owe others.',NULL,NULL,NULL,40,1,0,NULL,'published','2026-11-25 10:14:57','2026-11-25 15:13:53'),
(20,1,7,'How communities and government work','how-communities-and-government-work','Local structures, participation and accountability.',NULL,NULL,NULL,40,2,0,NULL,'published','2026-11-25 10:14:57','2026-11-25 15:13:53'),
(21,1,7,'Volunteering and community service','volunteering-and-community-service','Turn responsibility into practical service.',NULL,NULL,NULL,40,3,0,NULL,'published','2026-11-25 10:14:57','2026-11-25 15:13:53'),
(22,1,8,'Climate change and your community','climate-change-and-your-community','What is changing locally and why it matters.',NULL,NULL,NULL,40,1,0,NULL,'published','2026-11-25 10:14:57','2026-11-25 15:13:53'),
(23,1,8,'Green skills and sustainable livelihoods','green-skills-and-sustainable-livelihoods','Skills and practices that cut waste and cost.',NULL,NULL,NULL,40,2,0,NULL,'published','2026-11-25 10:14:57','2026-11-25 15:13:53'),
(24,1,8,'Building a green enterprise','building-a-green-enterprise','Plan a venture that creates jobs and respects the environment.',NULL,NULL,NULL,40,3,0,NULL,'published','2026-11-25 10:14:57','2026-11-25 15:13:53'),
(25,2,9,'Understanding yourself','understanding-yourself-area','Identify your strengths, values and the habits that hold you back.',NULL,NULL,NULL,40,1,1,NULL,'published','2026-11-25 16:55:30','2026-11-25 16:55:30'),
(26,2,9,'Setting goals that stick','setting-goals-that-stick-area','Turn ambition into goals you can actually work towards.',NULL,NULL,NULL,40,2,0,NULL,'published','2026-11-25 16:55:30','2026-11-25 16:55:30'),
(27,2,9,'Leading yourself and others','leading-yourself-and-others-area','Self-discipline, decision-making and leading with integrity.',NULL,NULL,NULL,40,3,0,NULL,'published','2026-11-25 16:55:30','2026-11-25 16:55:30'),
(31,3,10,'AI basics for study and work','ai-basics-for-study-and-work-area','What AI tools can and cannot do, and how to use them well.',NULL,NULL,NULL,40,1,0,NULL,'published','2026-11-25 16:55:30','2026-11-25 16:55:30'),
(32,3,10,'Practical computer skills','practical-computer-skills-area','Documents, spreadsheets and confident online collaboration.',NULL,NULL,NULL,40,2,0,NULL,'published','2026-11-25 16:55:30','2026-11-25 16:55:30'),
(33,3,10,'Using AI responsibly','using-ai-responsibly-area','Privacy, accuracy and ethical use of AI tools.',NULL,NULL,NULL,40,3,0,NULL,'published','2026-11-25 16:55:30','2026-11-25 16:55:30'),
(37,4,11,'Budgeting and saving','budgeting-and-saving-area','Track what comes in, control what goes out and build a buffer.',NULL,NULL,NULL,40,1,0,NULL,'published','2026-11-25 16:55:30','2026-11-25 16:55:30'),
(38,4,11,'Understanding credit and mobile money','understanding-credit-and-mobile-money-area','Loans, interest, mobile money and avoiding debt traps.',NULL,NULL,NULL,40,2,0,NULL,'published','2026-11-25 16:55:30','2026-11-25 16:55:30'),
(39,4,11,'From idea to enterprise','from-idea-to-enterprise-area','Test a business idea, cost it and take the first step.',NULL,NULL,NULL,40,3,0,NULL,'published','2026-11-25 16:55:30','2026-11-25 16:55:30'),
(43,5,12,'Speaking clearly and confidently','speaking-clearly-and-confidently-area','Prepare, structure and deliver a short talk.',NULL,NULL,NULL,40,1,0,NULL,'published','2026-11-25 16:55:30','2026-11-25 16:55:30'),
(44,5,12,'Presenting to an audience','presenting-to-an-audience-area','Handle nerves, questions and difficult audiences.',NULL,NULL,NULL,40,2,0,NULL,'published','2026-11-25 16:55:30','2026-11-25 16:55:30'),
(45,5,12,'Writing that gets read','writing-that-gets-read-area','Clear emails, applications and reports.',NULL,NULL,NULL,40,3,0,NULL,'published','2026-11-25 16:55:30','2026-11-25 16:55:30'),
(49,6,13,'Knowing your career options','knowing-your-career-options-area','Map your interests and strengths to real pathways.',NULL,NULL,NULL,40,1,0,NULL,'published','2026-11-25 16:55:30','2026-11-25 16:55:30'),
(50,6,13,'University, courses and scholarships','university-courses-and-scholarships-area','Compare institutions and courses, and build a strong application.',NULL,NULL,NULL,40,2,0,NULL,'published','2026-11-25 16:55:30','2026-11-25 16:55:30'),
(51,6,13,'CVs, interviews and workplace readiness','cvs-interviews-and-workplace-readiness-area','Present yourself well and start work confidently.',NULL,NULL,NULL,40,3,0,NULL,'published','2026-11-25 16:55:30','2026-11-25 16:55:30'),
(55,7,14,'Your digital footprint','your-digital-footprint-area','Understand what you leave online and who can see it.',NULL,NULL,NULL,40,1,0,NULL,'published','2026-11-25 16:55:30','2026-11-25 16:55:30'),
(56,7,14,'Scams, privacy and passwords','scams-privacy-and-passwords-area','Recognise fraud and protect your accounts and money.',NULL,NULL,NULL,40,2,0,NULL,'published','2026-11-25 16:55:30','2026-11-25 16:55:30'),
(57,7,14,'Misinformation and respectful conduct','misinformation-and-respectful-conduct-area','Check what you share and behave well online.',NULL,NULL,NULL,40,3,0,NULL,'published','2026-11-25 16:55:30','2026-11-25 16:55:30'),
(61,8,15,'Rights, duties and the law','rights-duties-and-the-law-area','What you are entitled to and what you owe others.',NULL,NULL,NULL,40,1,0,NULL,'published','2026-11-25 16:55:30','2026-11-25 16:55:30'),
(62,8,15,'How communities and government work','how-communities-and-government-work-area','Local structures, participation and accountability.',NULL,NULL,NULL,40,2,0,NULL,'published','2026-11-25 16:55:30','2026-11-25 16:55:30'),
(63,8,15,'Volunteering and community service','volunteering-and-community-service-area','Turn responsibility into practical service.',NULL,NULL,NULL,40,3,0,NULL,'published','2026-11-25 16:55:30','2026-11-25 16:55:30'),
(67,9,16,'Climate change and your community','climate-change-and-your-community-area','What is changing locally and why it matters.',NULL,NULL,NULL,40,1,0,NULL,'published','2026-11-25 16:55:30','2026-11-25 16:55:30'),
(68,9,16,'Green skills and sustainable livelihoods','green-skills-and-sustainable-livelihoods-area','Skills and practices that cut waste and cost.',NULL,NULL,NULL,40,2,0,NULL,'published','2026-11-25 16:55:30','2026-11-25 16:55:30'),
(69,9,16,'Building a green enterprise','building-a-green-enterprise-area','Plan a venture that creates jobs and respects the environment.',NULL,NULL,NULL,40,3,0,NULL,'published','2026-11-25 16:55:30','2026-11-25 16:55:30'),
(70,1,17,'Building your personal brand','building-your-personal-brand','Identify your strengths and shape the story you tell about your work.',NULL,NULL,NULL,40,1,0,NULL,'published','2026-11-28 15:38:01','2026-11-28 15:38:01'),
(71,1,17,'A professional presence online','a-professional-presence-online','Create a clear profile and share your work with confidence.',NULL,NULL,NULL,40,2,0,NULL,'published','2026-11-28 15:38:01','2026-11-28 15:38:01'),
(72,1,17,'Networking that works','networking-that-works','Start and grow relationships that support your goals.',NULL,NULL,NULL,40,3,0,NULL,'published','2026-11-28 15:38:01','2026-11-28 15:38:01'),
(73,10,18,'Building your personal brand','building-your-personal-brand-area','Identify your strengths and shape the story you tell about your work.',NULL,NULL,NULL,40,1,0,NULL,'published','2026-11-28 15:38:01','2026-11-28 15:38:01'),
(74,10,18,'A professional presence online','a-professional-presence-online-area','Create a clear profile and share your work with confidence.',NULL,NULL,NULL,40,2,0,NULL,'published','2026-11-28 15:38:01','2026-11-28 15:38:01'),
(75,10,18,'Networking that works','networking-that-works-area','Start and grow relationships that support your goals.',NULL,NULL,NULL,40,3,0,NULL,'published','2026-11-28 15:38:01','2026-11-28 15:38:01'),
(82,11,20,'What is HTML?','intro-html-what-is-html','Understand what HTML is, what a browser does with it, and what a web page is made of.','HTML stands for Hyper Text Markup Language. It is not a programming language: it is a markup language that describes the structure of a web page.\n\nA browser reads an HTML file and turns the marked-up text into the page you see. The tags are not displayed; they tell the browser what each piece of content means.\n\nKey ideas from the W3Schools introduction:\n- HTML describes the structure of a web page.\n- A page is made of elements; elements tell the browser how to display content.\n- Elements label pieces of content, for example: this is a heading, this is a paragraph, this is a link.\n\nExample of a very small page:\n<!DOCTYPE html>\n<html>\n<head>\n  <title>My first page</title>\n</head>\n<body>\n  <h1>Hello, world</h1>\n  <p>This is my first paragraph.</p>\n</body>\n</html>\n\nBefore you continue: open the W3Schools Try it editor linked in the materials and change the heading text. Notice how the browser updates when you edit the HTML.\n\nSource for this topic: W3Schools HTML Introduction (https://www.w3schools.com/html/html_intro.asp).',NULL,NULL,30,1,1,NULL,'published','2026-11-28 15:38:01','2026-11-28 15:38:01'),
(83,11,20,'Your First HTML Page','intro-html-first-page','Create a valid HTML5 document with a doctype, head, title and body.','Every page starts with a document skeleton. The pieces you will use most often are:\n\n<!DOCTYPE html>  tells the browser this is an HTML5 document.\n<html>           the root element that wraps the whole page.\n<head>           information about the page, not shown as page content.\n<title>          the name in the browser tab and in search results.\n<body>           the visible area: headings, text, images, links and more.\n\nBuild this file in a text editor and save it as index.html:\n<!DOCTYPE html>\n<html lang=\"en\">\n<head>\n  <meta charset=\"UTF-8\">\n  <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">\n  <title>Introduction to HTML</title>\n</head>\n<body>\n  <h1>My first HTML page</h1>\n  <p>I am learning HTML with the W3Schools tutorial.</p>\n</body>\n</html>\n\nOpen the file in a browser. Then change the title and the paragraph and refresh. This simple loop - edit, save, refresh - is how you will learn the rest of the course.\n\nGood habits from the start: use lowercase tag names, indent nested tags, and close every element that needs a closing tag.\n\nSource for this topic: W3Schools HTML Basic (https://www.w3schools.com/html/html_basic.asp).',NULL,NULL,40,2,0,NULL,'published','2026-11-28 15:38:01','2026-11-28 15:38:01'),
(84,11,20,'Elements, Tags and Nesting','intro-html-elements-tags','Recognise start tags, end tags, empty elements and nested elements.','An HTML element is everything from its start tag to its end tag:\n\n<h1>A heading</h1>\nStart tag: <h1>   Content: A heading   End tag: </h1>\n\nA paragraph works the same way: <p>A paragraph.</p>\n\nEmpty elements have no content and no end tag. The line break <br> is one example; the image <img> is another.\n\nElements can be nested: they can contain other elements. A typical page has <html> on the outside, <body> inside it, and headings and paragraphs inside <body>. Keep the nesting tidy - close the innermost element first.\n\nThe W3Schools guide recommends lowercase tags. HTML is forgiving, but lowercase and properly closed tags make your code predictable and easier to maintain.\n\nQuick practice:\n1. Write a <p> element with a sentence inside it.\n2. Put a <br> in the middle of the sentence.\n3. Wrap the sentence in a <div> element and check that the page still looks right.\n\nSource for this topic: W3Schools HTML Elements (https://www.w3schools.com/html/html_elements.asp).',NULL,NULL,35,3,0,NULL,'published','2026-11-28 15:38:01','2026-11-28 15:38:01'),
(85,11,20,'Attributes and Page Metadata','intro-html-attributes-metadata','Use attributes to add information to elements, and understand what belongs in head.','Attributes give extra information about an element. They are written inside the start tag as name and value pairs:\n\n<a href=\"https://www.w3schools.com\">W3Schools</a>\n<img src=\"logo.png\" alt=\"Academy logo\">\n\nCommon attributes you will meet early:\n- href: the destination of a link\n- src: the source file of an image or media element\n- alt: alternative text for an image\n- title: extra information, often shown as a tooltip\n- class and id: hooks for CSS styling and JavaScript\n- lang: the language of the document or part of it\n\nThe <head> element holds metadata: information about the page that is not displayed on the page itself. Useful head elements are <title>, <meta charset=\"UTF-8\"> and <meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">. The viewport tag helps your page work on phones.\n\nRule of thumb: content goes in <body>; information about the page goes in <head>.\n\nSource for this topic: W3Schools HTML Attributes (https://www.w3schools.com/html/html_attributes.asp) and W3Schools HTML Head (https://www.w3schools.com/html/html_head.asp).',NULL,NULL,40,4,0,NULL,'published','2026-11-28 15:38:01','2026-11-28 15:38:01'),
(86,11,21,'Headings and Paragraphs','intro-html-headings-paragraphs','Use the heading hierarchy and paragraphs to give text structure and meaning.','Headings are titles and subtitles. HTML gives you six levels: <h1> to <h6>. <h1> is the most important and <h6> the least.\n\nUse them in order: one main <h1> for the page, then <h2> for major sections, then <h3> for smaller sections. Do not pick a heading because of its size - pick it because of its meaning. You can change the size later with CSS.\n\nParagraphs use the <p> element. Browsers add space around paragraphs automatically, so you do not need to press Enter repeatedly.\n\n<h1>Introduction to HTML</h1>\n<p>HTML describes the structure of a web page.</p>\n<h2>Why learn HTML?</h2>\n<p>Every web page is built from it.</p>\n\nTwo useful small elements:\n- <br> inserts a single line break.\n- <hr> draws a thematic break, such as a separator between sections.\n\nSource for this topic: W3Schools HTML Headings (https://www.w3schools.com/html/html_headings.asp) and W3Schools HTML Paragraphs (https://www.w3schools.com/html/html_paragraphs.asp).',NULL,NULL,30,1,0,NULL,'published','2026-11-28 15:38:01','2026-11-28 15:38:01'),
(87,11,21,'Links and Navigation','intro-html-links','Connect pages with the anchor element, and choose the right path and target.','The <a> element creates a hyperlink. Its href attribute holds the destination, and the text between the tags is the link text people see.\n\n<a href=\"https://www.w3schools.com/html/\">HTML tutorial</a>\n\nTwo kinds of path:\n- Absolute URL: a full address such as https://www.w3schools.com/html/. Use it for other websites.\n- Relative URL: a path such as about.html or pages/contact.html. Use it for pages inside your own site.\n\nThe target attribute controls where the page opens. The default _self reuses the current tab; _blank opens a new tab. If you use _blank, add rel=\"noopener\" for safer behaviour.\n\nA link does not have to be text - an <img> inside an <a> becomes a clickable image. The mailto: scheme opens the visitor\'s email app: <a href=\"mailto:info@ycbn.org\">Email us</a>.\n\nWrite link text that describes the destination. \"Read the HTML guide\" is more useful than \"click here\".\n\nSource for this topic: W3Schools HTML Links (https://www.w3schools.com/html/html_links.asp).',NULL,NULL,40,2,0,NULL,'published','2026-11-28 15:38:01','2026-11-28 15:38:01'),
(88,11,21,'Images and Alt Text','intro-html-images','Add images with src and alt, and use sensible sizes and formats.','The <img> element displays an image. It is an empty element: no closing tag.\n\n<img src=\"images/logo.png\" alt=\"Academy logo\" width=\"200\">\n\nThe src attribute tells the browser where to find the image. Use a relative path for images in your own project and a full URL for images hosted elsewhere.\n\nThe alt attribute describes the image. It is shown when the image cannot load, and screen readers use it to describe the picture to people who cannot see it. Write what the image means in this context, not just \"image\".\n\nFor size, W3Schools recommends CSS because it works better with styling:\n<img src=\"logo.png\" alt=\"Academy logo\" style=\"width:200px;\">\nThe width and height attributes also work and help the browser reserve space while the image loads.\n\nCommon formats: JPEG for photos, PNG for images that need transparency, SVG for sharp scalable graphics, GIF for simple animation. Large image files slow down a page, so keep them as small as you reasonably can and respect copyright when using images from the web.\n\nSource for this topic: W3Schools HTML Images (https://www.w3schools.com/html/html_images.asp).',NULL,NULL,35,3,0,NULL,'published','2026-11-28 15:38:01','2026-11-28 15:38:01'),
(89,11,21,'Lists and Tables','intro-html-lists-tables','Organise related items with lists and tabular data with tables.','Use a list when items belong together.\n\nUnordered list (bullets): <ul> with <li> items.\nOrdered list (numbers): <ol> with <li> items.\nDescription list (terms and definitions): <dl> with <dt> for the term and <dd> for its description.\n\n<ul>\n  <li>HTML</li>\n  <li>CSS</li>\n  <li>JavaScript</li>\n</ul>\n\nUse a table when information naturally fits rows and columns, such as a timetable or a price comparison.\n\n<table>\n  <tr><th>Topic</th><th>Hours</th></tr>\n  <tr><td>HTML basics</td><td>8</td></tr>\n</table>\n\n<table> is the container, <tr> is a row, <th> is a header cell and <td> is a normal data cell. <caption> can add a title to the table; <thead>, <tbody> and <tfoot> group its parts. Keep the number of cells consistent in each row.\n\nDo not use tables for page layout - use CSS for that. Tables are for data.\n\nSource for this topic: W3Schools HTML Lists (https://www.w3schools.com/html/html_lists.asp) and W3Schools HTML Tables (https://www.w3schools.com/html/html_tables.asp).',NULL,NULL,45,4,0,NULL,'published','2026-11-28 15:38:01','2026-11-28 15:38:01'),
(90,11,22,'Forms for User Input','intro-html-forms','Collect information with form elements, labels and common input types.','A form collects user input. The <form> element wraps the controls, and its action attribute says where the data should be sent when the user submits.\n\n<form action=\"/signup\" method=\"post\">\n  <label for=\"name\">Full name</label>\n  <input id=\"name\" name=\"fullname\" type=\"text\">\n  <input type=\"submit\" value=\"Send\">\n</form>\n\nImportant details:\n- The name attribute is the key sent with the value to the server.\n- The id attribute connects a <label> to its control through the label\'s for attribute. This helps accessibility and makes the label clickable.\n- Common input types from the W3Schools guide: text, radio, checkbox, submit and button. HTML also provides email, password, number, date and others.\n- Radio buttons let the visitor choose one option from a group; checkboxes allow zero or more.\n\nAlways label your inputs. A field with no label is hard to use, especially for people using assistive technology.\n\nSource for this topic: W3Schools HTML Forms (https://www.w3schools.com/html/html_forms.asp) and HTML Input Types (https://www.w3schools.com/html/html_form_input_types.asp).',NULL,NULL,45,1,0,NULL,'published','2026-11-28 15:38:01','2026-11-28 15:38:01'),
(91,11,22,'Semantic HTML','intro-html-semantic','Use meaningful section tags so people and machines can understand your page.','A semantic element describes its meaning, not just how it looks. Compare <div class=\"header\"> with <header>: the second one tells browsers, screen readers and search engines what the content is.\n\nCommon semantic elements from the W3Schools guide:\n- <header>: introductory content for a page or section\n- <nav>: a block of navigation links\n- <main>: the main content of the document\n- <article>: independent, self-contained content\n- <section>: a section within a document\n- <aside>: content alongside the main content\n- <footer>: closing content for a page or section\n- <figure> with <figcaption>: an illustration and its caption\n- <details> with <summary>: content the visitor can open and close\n\nA simple page outline:\n<body>\n  <header>...</header>\n  <nav>...</nav>\n  <main>\n    <article>...</article>\n  </main>\n  <aside>...</aside>\n  <footer>...</footer>\n</body>\n\nWhy it matters: assistive tools can navigate the page more easily, search engines understand the structure better, and your code is easier for your future self to maintain.\n\nSource for this topic: W3Schools HTML Semantic Elements (https://www.w3schools.com/html/html5_semantic_elements.asp).',NULL,NULL,40,2,0,NULL,'published','2026-11-28 15:38:01','2026-11-28 15:38:01'),
(92,11,22,'Build a Small Web Page','intro-html-practice-page','Put the course together in one complete practice page.','Now build a single page called index.html that uses what you have learned. Aim for a simple personal introduction or a short \"about my skills\" page.\n\nChecklist:\n1. Start with <!DOCTYPE html> and <html lang=\"en\">.\n2. In <head>, add charset, viewport and a meaningful <title>.\n3. In <body>, use <header> and <nav> for the top of the page.\n4. Add one <h1> and at least two <h2> sections with paragraphs.\n5. Include one link to another website and one relative link to a second page you create.\n6. Add an image with useful alt text.\n7. Add either an unordered or ordered list.\n8. Add a small table of two or three rows.\n9. Add a short form with a label, a text input and a submit button.\n10. Wrap the main area in <main> and finish with <footer>.\n\nSave the file and open it in your browser. Check that every link works, every image loads, and every input has a label. Then ask a friend to read the page and tell you what it is about - that is a good test of structure.\n\nOptional: continue with the W3Schools HTML project page linked in the materials.\n\nBuilt from the topics in the W3Schools HTML Tutorial (https://www.w3schools.com/html/default.asp).',NULL,NULL,50,3,0,NULL,'published','2026-11-28 15:38:01','2026-11-28 15:38:01'),
(93,11,22,'Check Your Understanding','intro-html-check-understanding','Review the course, take the knowledge check and plan your next step.','You have covered the foundations of HTML. Review these before taking the course quiz:\n\n- HTML describes the structure of a page; browsers render it, people read it.\n- A document begins with <!DOCTYPE html>, then <html>, <head> and <body>.\n- An element is start tag + content + end tag; empty elements such as <br> and <img> have no end tag.\n- Attributes add details: href for links, src and alt for images, name and id for form controls.\n- Headings run from <h1> (most important) to <h6> (least important).\n- Lists group related items; tables show data in rows and columns.\n- Forms collect input; labels make them usable.\n- Semantic tags such as <header>, <nav>, <main> and <footer> describe the page structure.\n\nTake the \"Introduction to HTML - Knowledge Check\" quiz from your course page. You need 3 out of 5 questions correct to pass.\n\nWhere to go next:\n1. Practise the W3Schools HTML exercises and quiz linked in the materials.\n2. Learn CSS to control how your page looks.\n3. Then explore JavaScript to make pages interactive.\n\nAll lesson notes in this course are original summaries built from the W3Schools HTML Tutorial. The full tutorial, Try it editor and reference belong to W3Schools: https://www.w3schools.com/html/',NULL,NULL,25,4,0,NULL,'published','2026-11-28 15:38:01','2026-11-28 15:38:01');
/*!40000 ALTER TABLE `lessons` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `login_attempts`
--

DROP TABLE IF EXISTS `login_attempts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `login_attempts` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `email` varchar(150) NOT NULL,
  `ip_address` varchar(45) NOT NULL,
  `attempts` tinyint(3) unsigned NOT NULL DEFAULT 1,
  `locked_until` datetime DEFAULT NULL,
  `last_attempt` datetime NOT NULL DEFAULT current_timestamp(),
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_login_email_ip` (`email`,`ip_address`)
) ENGINE=InnoDB AUTO_INCREMENT=113 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `login_attempts`
--

LOCK TABLES `login_attempts` WRITE;
/*!40000 ALTER TABLE `login_attempts` DISABLE KEYS */;
/*!40000 ALTER TABLE `login_attempts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `messages`
--

DROP TABLE IF EXISTS `messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `messages` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `sender_id` int(10) unsigned NOT NULL,
  `receiver_id` int(10) unsigned NOT NULL,
  `course_id` int(10) unsigned DEFAULT NULL,
  `subject` varchar(200) NOT NULL,
  `body` text NOT NULL,
  `attachment` varchar(255) DEFAULT NULL,
  `attachment_name` varchar(255) DEFAULT NULL,
  `attachment_size` int(10) unsigned DEFAULT NULL,
  `attachment_mime` varchar(100) DEFAULT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `read_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `fk_msg_sender` (`sender_id`),
  KEY `fk_msg_course` (`course_id`),
  KEY `idx_msg_receiver_read` (`receiver_id`,`is_read`),
  CONSTRAINT `fk_msg_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_msg_receiver` FOREIGN KEY (`receiver_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_msg_sender` FOREIGN KEY (`sender_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=37 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `messages`
--

LOCK TABLES `messages` WRITE;
/*!40000 ALTER TABLE `messages` DISABLE KEYS */;
INSERT INTO `messages` VALUES
(1,3,6,1,'Welcome to the Academy','Welcome Brian! Please start with the strengths lesson and let me know if you need anything.',NULL,NULL,NULL,NULL,1,'2026-11-05 10:14:57','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(2,6,3,1,'Question about university applications','Hello Sarah, could you clarify how to plan financially for university?',NULL,NULL,NULL,NULL,1,'2026-11-13 10:14:57','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(3,3,6,1,'Re: Question about university applications','I have posted a budgeting template in the lesson materials. Work through it before our next live session.',NULL,NULL,NULL,NULL,1,'2026-11-13 10:14:57','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(4,4,6,1,'Spreadsheet practice','Your spreadsheet submission was excellent. Keep practising.',NULL,NULL,NULL,NULL,1,'2026-11-25 10:15:07','2026-11-25 10:14:57','2026-11-25 10:15:07'),
(5,7,2,NULL,'Payment follow-up','Hello, I sent my Airtel Money confirmation yesterday. Could you confirm receipt?',NULL,NULL,NULL,NULL,0,NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(6,3,24,NULL,'Attachment smoke test','Please find the attached note.','message-attachments/smoke-note-f95543e9.txt','smoke-note.txt',30,'text/plain',1,'2026-11-25 10:15:01','2026-11-25 10:15:01','2026-11-25 10:15:01'),
(7,24,3,NULL,'Student attachment reply','Here is the file you asked for.','message-attachments/student-reply-3441ae00.txt','student-reply.txt',25,'text/plain',1,'2026-11-25 10:15:02','2026-11-25 10:15:02','2026-11-25 10:15:02'),
(8,3,48,NULL,'Attachment smoke test','Please find the attached note.','message-attachments/smoke-note-8657f86c.txt','smoke-note.txt',30,'text/plain',1,'2026-11-25 10:23:23','2026-11-25 10:23:23','2026-11-25 10:23:23'),
(9,48,3,NULL,'Student attachment reply','Here is the file you asked for.','message-attachments/student-reply-ff620226.txt','student-reply.txt',25,'text/plain',1,'2026-11-25 10:23:24','2026-11-25 10:23:24','2026-11-25 10:23:24'),
(10,3,50,NULL,'Attachment smoke test','Please find the attached note.','message-attachments/smoke-note-9f2e6deb.txt','smoke-note.txt',30,'text/plain',1,'2026-11-25 10:30:48','2026-11-25 10:30:48','2026-11-25 10:30:48'),
(11,50,3,NULL,'Student attachment reply','Here is the file you asked for.','message-attachments/student-reply-602a552e.txt','student-reply.txt',25,'text/plain',1,'2026-11-25 10:30:49','2026-11-25 10:30:49','2026-11-25 10:30:49'),
(12,3,52,NULL,'Attachment smoke test','Please find the attached note.','message-attachments/smoke-note-e050535a.txt','smoke-note.txt',30,'text/plain',1,'2026-11-25 10:46:15','2026-11-25 10:46:14','2026-11-25 10:46:15'),
(13,52,3,NULL,'Student attachment reply','Here is the file you asked for.','message-attachments/student-reply-f364f664.txt','student-reply.txt',25,'text/plain',1,'2026-11-25 10:46:15','2026-11-25 10:46:15','2026-11-25 10:46:15'),
(14,3,54,NULL,'Attachment smoke test','Please find the attached note.','message-attachments/smoke-note-07e20a09.txt','smoke-note.txt',30,'text/plain',1,'2026-11-25 10:51:47','2026-11-25 10:51:47','2026-11-25 10:51:47'),
(15,54,3,NULL,'Student attachment reply','Here is the file you asked for.','message-attachments/student-reply-e3893542.txt','student-reply.txt',25,'text/plain',1,'2026-11-25 10:51:47','2026-11-25 10:51:47','2026-11-25 10:51:47'),
(16,3,56,NULL,'Attachment smoke test','Please find the attached note.','message-attachments/smoke-note-b789fa9c.txt','smoke-note.txt',30,'text/plain',1,'2026-11-25 11:02:29','2026-11-25 11:02:29','2026-11-25 11:02:29'),
(17,56,3,NULL,'Student attachment reply','Here is the file you asked for.','message-attachments/student-reply-efefd8a9.txt','student-reply.txt',25,'text/plain',1,'2026-11-25 11:02:30','2026-11-25 11:02:30','2026-11-25 11:02:30'),
(18,3,80,NULL,'Attachment smoke test','Please find the attached note.','message-attachments/smoke-note-dc842889.txt','smoke-note.txt',30,'text/plain',1,'2026-11-25 11:04:46','2026-11-25 11:04:46','2026-11-25 11:04:46'),
(19,80,3,NULL,'Student attachment reply','Here is the file you asked for.','message-attachments/student-reply-d39a5aa5.txt','student-reply.txt',25,'text/plain',1,'2026-11-25 11:04:46','2026-11-25 11:04:46','2026-11-25 11:04:46'),
(20,3,82,NULL,'Attachment smoke test','Please find the attached note.','message-attachments/smoke-note-69f7b1db.txt','smoke-note.txt',30,'text/plain',1,'2026-11-25 11:07:47','2026-11-25 11:07:47','2026-11-25 11:07:47'),
(21,82,3,NULL,'Student attachment reply','Here is the file you asked for.','message-attachments/student-reply-a56e9df6.txt','student-reply.txt',25,'text/plain',1,'2026-11-25 11:07:48','2026-11-25 11:07:48','2026-11-25 11:07:48'),
(22,3,84,NULL,'Attachment smoke test','Please find the attached note.','message-attachments/smoke-note-9bd2673a.txt','smoke-note.txt',30,'text/plain',1,'2026-11-25 11:08:33','2026-11-25 11:08:33','2026-11-25 11:08:33'),
(23,84,3,NULL,'Student attachment reply','Here is the file you asked for.','message-attachments/student-reply-3bb879e6.txt','student-reply.txt',25,'text/plain',1,'2026-11-25 11:08:34','2026-11-25 11:08:34','2026-11-25 11:08:34'),
(24,3,86,NULL,'Attachment smoke test','Please find the attached note.','message-attachments/smoke-note-74aac313.txt','smoke-note.txt',30,'text/plain',1,'2026-11-25 11:09:48','2026-11-25 11:09:48','2026-11-25 11:09:48'),
(25,86,3,NULL,'Student attachment reply','Here is the file you asked for.','message-attachments/student-reply-71a92512.txt','student-reply.txt',25,'text/plain',1,'2026-11-25 11:09:49','2026-11-25 11:09:49','2026-11-25 11:09:49'),
(26,3,88,NULL,'Attachment smoke test','Please find the attached note.','message-attachments/smoke-note-4238d2aa.txt','smoke-note.txt',30,'text/plain',1,'2026-11-25 11:10:42','2026-11-25 11:10:41','2026-11-25 11:10:42'),
(27,88,3,NULL,'Student attachment reply','Here is the file you asked for.','message-attachments/student-reply-4c99a6de.txt','student-reply.txt',25,'text/plain',1,'2026-11-25 11:10:42','2026-11-25 11:10:42','2026-11-25 11:10:42'),
(28,3,112,NULL,'Attachment smoke test','Please find the attached note.','message-attachments/smoke-note-efac7d53.txt','smoke-note.txt',30,'text/plain',1,'2026-11-25 12:09:45','2026-11-25 12:09:45','2026-11-25 12:09:45'),
(29,112,3,NULL,'Student attachment reply','Here is the file you asked for.','message-attachments/student-reply-e77db4c6.txt','student-reply.txt',25,'text/plain',1,'2026-11-25 12:09:46','2026-11-25 12:09:46','2026-11-25 12:09:46'),
(30,3,136,NULL,'Attachment smoke test','Please find the attached note.','message-attachments/smoke-note-812178e5.txt','smoke-note.txt',30,'text/plain',1,'2026-11-25 12:45:35','2026-11-25 12:45:35','2026-11-25 12:45:35'),
(31,136,3,NULL,'Student attachment reply','Here is the file you asked for.','message-attachments/student-reply-a078ce4e.txt','student-reply.txt',25,'text/plain',1,'2026-11-25 12:45:35','2026-11-25 12:45:35','2026-11-25 12:45:35'),
(32,3,160,NULL,'Attachment smoke test','Please find the attached note.','message-attachments/smoke-note-63429062.txt','smoke-note.txt',30,'text/plain',1,'2026-11-25 12:49:04','2026-11-25 12:49:03','2026-11-25 12:49:04'),
(33,160,3,NULL,'Student attachment reply','Here is the file you asked for.','message-attachments/student-reply-5e9eab0c.txt','student-reply.txt',25,'text/plain',1,'2026-11-25 12:49:04','2026-11-25 12:49:04','2026-11-25 12:49:04'),
(34,3,184,NULL,'Attachment smoke test','Please find the attached note.','message-attachments/smoke-note-ed4173dd.txt','smoke-note.txt',30,'text/plain',1,'2026-11-25 13:07:38','2026-11-25 13:07:38','2026-11-25 13:07:38'),
(35,184,3,NULL,'Student attachment reply','Here is the file you asked for.','message-attachments/student-reply-f697dcdf.txt','student-reply.txt',25,'text/plain',1,'2026-11-25 13:07:39','2026-11-25 13:07:39','2026-11-25 13:07:39'),
(36,3,114,NULL,'View my verified achievement from Cisco!','View my verified achievement from Cisco!',NULL,NULL,NULL,NULL,0,NULL,'2026-11-25 13:08:19','2026-11-25 13:08:19');
/*!40000 ALTER TABLE `messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `notifications` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL,
  `title` varchar(200) NOT NULL,
  `body` text DEFAULT NULL,
  `type` varchar(40) NOT NULL DEFAULT 'info',
  `link` varchar(255) DEFAULT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `read_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_notif_user_read` (`user_id`,`is_read`),
  CONSTRAINT `fk_notif_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=303 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notifications`
--

LOCK TABLES `notifications` WRITE;
/*!40000 ALTER TABLE `notifications` DISABLE KEYS */;
INSERT INTO `notifications` VALUES
(1,6,'New Academy announcement','A new Academy announcement has been published.','announcement','student/announcements',0,NULL,'2026-11-25 10:14:57'),
(2,6,'Assignment graded','Your career reflection submission has been graded.','grade','student/assignments',0,NULL,'2026-11-25 10:14:57'),
(3,7,'Payment pending','Your payment confirmation is awaiting verification.','payment','student/payments',1,NULL,'2026-11-25 10:14:57'),
(4,6,'Certificate available','Your Academy certificate is ready.','certificate','student/certificates',1,NULL,'2026-11-25 10:14:57'),
(5,3,'New student message','Brian Okello sent you a message.','message','instructor/messages',1,'2026-11-25 10:59:51','2026-11-25 10:14:57'),
(6,24,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 10:14:59'),
(7,24,'Enrollment submitted','Your enrollment for YCBN Career & Leadership Academy has been recorded.','enrollment','student/courses',0,NULL,'2026-11-25 10:15:01'),
(8,24,'Admission letter ready','Your admission letter for YCBN Career & Leadership Academy has been generated.','admission','student/admission-letters',0,NULL,'2026-11-25 10:15:01'),
(9,2,'Payment awaiting verification','Reference SMOKE-BDD427E5 was submitted by Test','payment','admin/entity&entity=payments',0,NULL,'2026-11-25 10:15:01'),
(10,24,'Payment verified','Your payment SMOKE-BDD427E5 has been verified. Course access is active.','payment','student/payments',0,NULL,'2026-11-25 10:15:01'),
(11,24,'Examination submitted','Your submission for Academy Readiness Check has been recorded.','exam','student/results',0,NULL,'2026-11-25 10:15:04'),
(12,24,'Certificate issued','Your certificate for YCBN Career & Leadership Academy is ready to download.','certificate','student/certificates',0,NULL,'2026-11-25 10:15:04'),
(13,24,'Exam answer graded','Your essay answer for Academy Readiness Check has been graded.','grade','student/results',0,NULL,'2026-11-25 10:15:04'),
(14,26,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 10:15:11'),
(15,26,'Enrollment submitted','Your enrollment for YCBN Career & Leadership Academy has been recorded.','enrollment','student/courses',0,NULL,'2026-11-25 10:15:12'),
(16,26,'Admission letter ready','Your admission letter for YCBN Career & Leadership Academy has been generated.','admission','student/admission-letters',0,NULL,'2026-11-25 10:15:12'),
(17,27,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 10:15:14'),
(18,28,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 10:15:19'),
(19,29,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 10:15:20'),
(20,30,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 10:15:20'),
(21,31,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 10:15:20'),
(22,32,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 10:15:20'),
(23,33,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 10:15:20'),
(24,34,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 10:15:20'),
(25,35,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 10:15:20'),
(26,36,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 10:15:20'),
(27,37,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 10:15:20'),
(28,38,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 10:15:21'),
(29,39,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 10:15:21'),
(30,40,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 10:15:21'),
(31,41,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 10:15:21'),
(32,42,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 10:15:21'),
(33,43,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 10:15:21'),
(34,44,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 10:15:21'),
(35,45,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 10:15:21'),
(36,46,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 10:15:21'),
(37,47,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 10:15:22'),
(38,6,'Certificate issued','Your certificate for Preparing for University is ready to download.','certificate','student/certificates',0,NULL,'2026-11-25 10:15:29'),
(39,48,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 10:23:20'),
(40,48,'Enrollment submitted','Your enrollment for YCBN Career & Leadership Academy has been recorded.','enrollment','student/courses',0,NULL,'2026-11-25 10:23:23'),
(41,48,'Admission letter ready','Your admission letter for YCBN Career & Leadership Academy has been generated.','admission','student/admission-letters',0,NULL,'2026-11-25 10:23:23'),
(42,2,'Payment awaiting verification','Reference SMOKE-607BC8E6 was submitted by Test','payment','admin/entity&entity=payments',0,NULL,'2026-11-25 10:23:23'),
(43,48,'Payment verified','Your payment SMOKE-607BC8E6 has been verified. Course access is active.','payment','student/payments',0,NULL,'2026-11-25 10:23:23'),
(44,48,'Examination submitted','Your submission for Academy Readiness Check has been recorded.','exam','student/results',0,NULL,'2026-11-25 10:23:26'),
(45,48,'Certificate issued','Your certificate for YCBN Career & Leadership Academy is ready to download.','certificate','student/certificates',0,NULL,'2026-11-25 10:23:26'),
(46,48,'Exam answer graded','Your essay answer for Academy Readiness Check has been graded.','grade','student/results',0,NULL,'2026-11-25 10:23:26'),
(47,50,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 10:30:45'),
(48,50,'Enrollment submitted','Your enrollment for YCBN Career & Leadership Academy has been recorded.','enrollment','student/courses',0,NULL,'2026-11-25 10:30:47'),
(49,50,'Admission letter ready','Your admission letter for YCBN Career & Leadership Academy has been generated.','admission','student/admission-letters',0,NULL,'2026-11-25 10:30:47'),
(50,2,'Payment awaiting verification','Reference SMOKE-C99D0E9C was submitted by Test','payment','admin/entity&entity=payments',0,NULL,'2026-11-25 10:30:48'),
(51,50,'Payment verified','Your payment SMOKE-C99D0E9C has been verified. Course access is active.','payment','student/payments',0,NULL,'2026-11-25 10:30:48'),
(52,50,'Examination submitted','Your submission for Academy Readiness Check has been recorded.','exam','student/results',0,NULL,'2026-11-25 10:30:51'),
(53,50,'Certificate issued','Your certificate for YCBN Career & Leadership Academy is ready to download.','certificate','student/certificates',0,NULL,'2026-11-25 10:30:51'),
(54,50,'Exam answer graded','Your essay answer for Academy Readiness Check has been graded.','grade','student/results',0,NULL,'2026-11-25 10:30:51'),
(55,52,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 10:46:12'),
(56,52,'Enrollment submitted','Your enrollment for YCBN Career & Leadership Academy has been recorded.','enrollment','student/courses',0,NULL,'2026-11-25 10:46:14'),
(57,52,'Admission letter ready','Your admission letter for YCBN Career & Leadership Academy has been generated.','admission','student/admission-letters',0,NULL,'2026-11-25 10:46:14'),
(58,2,'Payment awaiting verification','Reference SMOKE-AF4A5F4B was submitted by Test','payment','admin/entity&entity=payments',0,NULL,'2026-11-25 10:46:14'),
(59,52,'Payment verified','Your payment SMOKE-AF4A5F4B has been verified. Course access is active.','payment','student/payments',0,NULL,'2026-11-25 10:46:14'),
(60,52,'Examination submitted','Your submission for Academy Readiness Check has been recorded.','exam','student/results',0,NULL,'2026-11-25 10:46:18'),
(61,52,'Certificate issued','Your certificate for YCBN Career & Leadership Academy is ready to download.','certificate','student/certificates',0,NULL,'2026-11-25 10:46:18'),
(62,52,'Exam answer graded','Your essay answer for Academy Readiness Check has been graded.','grade','student/results',0,NULL,'2026-11-25 10:46:18'),
(63,54,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 10:51:44'),
(64,54,'Enrollment submitted','Your enrollment for YCBN Career & Leadership Academy has been recorded.','enrollment','student/courses',0,NULL,'2026-11-25 10:51:46'),
(65,54,'Admission letter ready','Your admission letter for YCBN Career & Leadership Academy has been generated.','admission','student/admission-letters',0,NULL,'2026-11-25 10:51:46'),
(66,2,'Payment awaiting verification','Reference SMOKE-B6C8AFCD was submitted by Test','payment','admin/entity&entity=payments',0,NULL,'2026-11-25 10:51:46'),
(67,54,'Payment verified','Your payment SMOKE-B6C8AFCD has been verified. Course access is active.','payment','student/payments',0,NULL,'2026-11-25 10:51:46'),
(68,54,'Examination submitted','Your submission for Academy Readiness Check has been recorded.','exam','student/results',0,NULL,'2026-11-25 10:51:50'),
(69,54,'Certificate issued','Your certificate for YCBN Career & Leadership Academy is ready to download.','certificate','student/certificates',0,NULL,'2026-11-25 10:51:50'),
(70,54,'Exam answer graded','Your essay answer for Academy Readiness Check has been graded.','grade','student/results',0,NULL,'2026-11-25 10:51:50'),
(71,56,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 11:02:26'),
(72,56,'Enrollment submitted','Your enrollment for YCBN Career & Leadership Academy has been recorded.','enrollment','student/courses',0,NULL,'2026-11-25 11:02:28'),
(73,56,'Admission letter ready','Your admission letter for YCBN Career & Leadership Academy has been generated.','admission','student/admission-letters',0,NULL,'2026-11-25 11:02:28'),
(74,2,'Payment awaiting verification','Reference SMOKE-E3C3A3C4 was submitted by Test','payment','admin/entity&entity=payments',0,NULL,'2026-11-25 11:02:28'),
(75,56,'Payment verified','Your payment SMOKE-E3C3A3C4 has been verified. Course access is active.','payment','student/payments',0,NULL,'2026-11-25 11:02:29'),
(76,56,'Examination submitted','Your submission for Academy Readiness Check has been recorded.','exam','student/results',0,NULL,'2026-11-25 11:02:33'),
(77,56,'Certificate issued','Your certificate for YCBN Career & Leadership Academy is ready to download.','certificate','student/certificates',0,NULL,'2026-11-25 11:02:33'),
(78,56,'Exam answer graded','Your essay answer for Academy Readiness Check has been graded.','grade','student/results',0,NULL,'2026-11-25 11:02:33'),
(79,58,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 11:02:42'),
(80,58,'Enrollment submitted','Your enrollment for YCBN Career & Leadership Academy has been recorded.','enrollment','student/courses',0,NULL,'2026-11-25 11:02:42'),
(81,58,'Admission letter ready','Your admission letter for YCBN Career & Leadership Academy has been generated.','admission','student/admission-letters',0,NULL,'2026-11-25 11:02:43'),
(82,59,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 11:02:45'),
(83,60,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 11:02:51'),
(84,61,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 11:02:51'),
(85,62,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 11:02:51'),
(86,63,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 11:02:51'),
(87,64,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 11:02:51'),
(88,65,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 11:02:51'),
(89,66,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 11:02:52'),
(90,67,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 11:02:52'),
(91,68,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 11:02:52'),
(92,69,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 11:02:52'),
(93,70,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 11:02:52'),
(94,71,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 11:02:52'),
(95,72,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 11:02:52'),
(96,73,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 11:02:52'),
(97,74,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 11:02:52'),
(98,75,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 11:02:53'),
(99,76,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 11:02:53'),
(100,77,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 11:02:53'),
(101,78,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 11:02:53'),
(102,79,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 11:02:53'),
(103,6,'Certificate issued','Your certificate for Preparing for University is ready to download.','certificate','student/certificates',0,NULL,'2026-11-25 11:03:00'),
(104,80,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 11:04:42'),
(105,80,'Enrollment submitted','Your enrollment for YCBN Career & Leadership Academy has been recorded.','enrollment','student/courses',0,NULL,'2026-11-25 11:04:45'),
(106,80,'Admission letter ready','Your admission letter for YCBN Career & Leadership Academy has been generated.','admission','student/admission-letters',0,NULL,'2026-11-25 11:04:45'),
(107,2,'Payment awaiting verification','Reference SMOKE-9916E23E was submitted by Test','payment','admin/entity&entity=payments',0,NULL,'2026-11-25 11:04:45'),
(108,80,'Payment verified','Your payment SMOKE-9916E23E has been verified. Course access is active.','payment','student/payments',0,NULL,'2026-11-25 11:04:45'),
(109,80,'Examination submitted','Your submission for Academy Readiness Check has been recorded.','exam','student/results',0,NULL,'2026-11-25 11:04:49'),
(110,80,'Certificate issued','Your certificate for YCBN Career & Leadership Academy is ready to download.','certificate','student/certificates',0,NULL,'2026-11-25 11:04:49'),
(111,80,'Exam answer graded','Your essay answer for Academy Readiness Check has been graded.','grade','student/results',0,NULL,'2026-11-25 11:04:49'),
(112,82,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 11:07:44'),
(113,82,'Enrollment submitted','Your enrollment for YCBN Career & Leadership Academy has been recorded.','enrollment','student/courses',0,NULL,'2026-11-25 11:07:46'),
(114,82,'Admission letter ready','Your admission letter for YCBN Career & Leadership Academy has been generated.','admission','student/admission-letters',0,NULL,'2026-11-25 11:07:46'),
(115,2,'Payment awaiting verification','Reference SMOKE-4DA4A65A was submitted by Test','payment','admin/entity&entity=payments',0,NULL,'2026-11-25 11:07:47'),
(116,82,'Payment verified','Your payment SMOKE-4DA4A65A has been verified. Course access is active.','payment','student/payments',0,NULL,'2026-11-25 11:07:47'),
(117,82,'Examination submitted','Your submission for Academy Readiness Check has been recorded.','exam','student/results',0,NULL,'2026-11-25 11:07:51'),
(118,82,'Certificate issued','Your certificate for YCBN Career & Leadership Academy is ready to download.','certificate','student/certificates',0,NULL,'2026-11-25 11:07:51'),
(119,82,'Exam answer graded','Your essay answer for Academy Readiness Check has been graded.','grade','student/results',0,NULL,'2026-11-25 11:07:51'),
(120,84,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 11:08:30'),
(121,84,'Enrollment submitted','Your enrollment for YCBN Career & Leadership Academy has been recorded.','enrollment','student/courses',0,NULL,'2026-11-25 11:08:32'),
(122,84,'Admission letter ready','Your admission letter for YCBN Career & Leadership Academy has been generated.','admission','student/admission-letters',0,NULL,'2026-11-25 11:08:33'),
(123,2,'Payment awaiting verification','Reference SMOKE-0C8C216F was submitted by Test','payment','admin/entity&entity=payments',0,NULL,'2026-11-25 11:08:33'),
(124,84,'Payment verified','Your payment SMOKE-0C8C216F has been verified. Course access is active.','payment','student/payments',0,NULL,'2026-11-25 11:08:33'),
(125,84,'Examination submitted','Your submission for Academy Readiness Check has been recorded.','exam','student/results',0,NULL,'2026-11-25 11:08:37'),
(126,84,'Certificate issued','Your certificate for YCBN Career & Leadership Academy is ready to download.','certificate','student/certificates',0,NULL,'2026-11-25 11:08:37'),
(127,84,'Exam answer graded','Your essay answer for Academy Readiness Check has been graded.','grade','student/results',0,NULL,'2026-11-25 11:08:37'),
(128,86,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 11:09:45'),
(129,86,'Enrollment submitted','Your enrollment for YCBN Career & Leadership Academy has been recorded.','enrollment','student/courses',0,NULL,'2026-11-25 11:09:47'),
(130,86,'Admission letter ready','Your admission letter for YCBN Career & Leadership Academy has been generated.','admission','student/admission-letters',0,NULL,'2026-11-25 11:09:47'),
(131,2,'Payment awaiting verification','Reference SMOKE-D42A9B41 was submitted by Test','payment','admin/entity&entity=payments',0,NULL,'2026-11-25 11:09:48'),
(132,86,'Payment verified','Your payment SMOKE-D42A9B41 has been verified. Course access is active.','payment','student/payments',0,NULL,'2026-11-25 11:09:48'),
(133,86,'Examination submitted','Your submission for Academy Readiness Check has been recorded.','exam','student/results',0,NULL,'2026-11-25 11:09:52'),
(134,86,'Certificate issued','Your certificate for YCBN Career & Leadership Academy is ready to download.','certificate','student/certificates',0,NULL,'2026-11-25 11:09:52'),
(135,86,'Exam answer graded','Your essay answer for Academy Readiness Check has been graded.','grade','student/results',0,NULL,'2026-11-25 11:09:52'),
(136,88,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 11:10:38'),
(137,88,'Enrollment submitted','Your enrollment for YCBN Career & Leadership Academy has been recorded.','enrollment','student/courses',0,NULL,'2026-11-25 11:10:41'),
(138,88,'Admission letter ready','Your admission letter for YCBN Career & Leadership Academy has been generated.','admission','student/admission-letters',0,NULL,'2026-11-25 11:10:41'),
(139,2,'Payment awaiting verification','Reference SMOKE-ADC11167 was submitted by Test','payment','admin/entity&entity=payments',0,NULL,'2026-11-25 11:10:41'),
(140,88,'Payment verified','Your payment SMOKE-ADC11167 has been verified. Course access is active.','payment','student/payments',0,NULL,'2026-11-25 11:10:41'),
(141,88,'Examination submitted','Your submission for Academy Readiness Check has been recorded.','exam','student/results',0,NULL,'2026-11-25 11:10:45'),
(142,88,'Certificate issued','Your certificate for YCBN Career & Leadership Academy is ready to download.','certificate','student/certificates',0,NULL,'2026-11-25 11:10:45'),
(143,88,'Exam answer graded','Your essay answer for Academy Readiness Check has been graded.','grade','student/results',0,NULL,'2026-11-25 11:10:45'),
(144,90,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 11:10:54'),
(145,90,'Enrollment submitted','Your enrollment for YCBN Career & Leadership Academy has been recorded.','enrollment','student/courses',0,NULL,'2026-11-25 11:10:55'),
(146,90,'Admission letter ready','Your admission letter for YCBN Career & Leadership Academy has been generated.','admission','student/admission-letters',0,NULL,'2026-11-25 11:10:55'),
(147,91,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 11:10:57'),
(148,92,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 11:11:03'),
(149,93,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 11:11:03'),
(150,94,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 11:11:03'),
(151,95,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 11:11:03'),
(152,96,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 11:11:03'),
(153,97,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 11:11:04'),
(154,98,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 11:11:04'),
(155,99,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 11:11:04'),
(156,100,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 11:11:04'),
(157,101,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 11:11:04'),
(158,102,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 11:11:04'),
(159,103,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 11:11:04'),
(160,104,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 11:11:04'),
(161,105,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 11:11:04'),
(162,106,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 11:11:05'),
(163,107,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 11:11:05'),
(164,108,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 11:11:05'),
(165,109,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 11:11:05'),
(166,110,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 11:11:05'),
(167,111,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 11:11:05'),
(168,6,'Certificate issued','Your certificate for Preparing for University is ready to download.','certificate','student/certificates',0,NULL,'2026-11-25 11:11:12'),
(169,112,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:09:42'),
(170,112,'Enrollment submitted','Your enrollment for YCBN Career & Leadership Academy has been recorded.','enrollment','student/courses',0,NULL,'2026-11-25 12:09:44'),
(171,112,'Admission letter ready','Your admission letter for YCBN Career & Leadership Academy has been generated.','admission','student/admission-letters',0,NULL,'2026-11-25 12:09:44'),
(172,2,'Payment awaiting verification','Reference SMOKE-AB4426E0 was submitted by Test','payment','admin/entity&entity=payments',0,NULL,'2026-11-25 12:09:45'),
(173,112,'Payment verified','Your payment SMOKE-AB4426E0 has been verified. Course access is active.','payment','student/payments',0,NULL,'2026-11-25 12:09:45'),
(174,112,'Examination submitted','Your submission for Academy Readiness Check has been recorded.','exam','student/results',0,NULL,'2026-11-25 12:09:50'),
(175,112,'Certificate issued','Your certificate for YCBN Career & Leadership Academy is ready to download.','certificate','student/certificates',0,NULL,'2026-11-25 12:09:50'),
(176,112,'Exam answer graded','Your essay answer for Academy Readiness Check has been graded.','grade','student/results',0,NULL,'2026-11-25 12:09:50'),
(177,114,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:09:59'),
(178,114,'Enrollment submitted','Your enrollment for YCBN Career & Leadership Academy has been recorded.','enrollment','student/courses',0,NULL,'2026-11-25 12:10:00'),
(179,114,'Admission letter ready','Your admission letter for YCBN Career & Leadership Academy has been generated.','admission','student/admission-letters',0,NULL,'2026-11-25 12:10:00'),
(180,115,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:10:02'),
(181,116,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:10:09'),
(182,117,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:10:09'),
(183,118,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:10:09'),
(184,119,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:10:09'),
(185,120,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:10:09'),
(186,121,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:10:09'),
(187,122,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:10:09'),
(188,123,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:10:09'),
(189,124,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:10:09'),
(190,125,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:10:10'),
(191,126,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:10:10'),
(192,127,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:10:10'),
(193,128,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:10:10'),
(194,129,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:10:10'),
(195,130,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:10:10'),
(196,131,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:10:10'),
(197,132,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:10:10'),
(198,133,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:10:10'),
(199,134,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:10:10'),
(200,135,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:10:11'),
(201,6,'Certificate issued','Your certificate for Preparing for University is ready to download.','certificate','student/certificates',0,NULL,'2026-11-25 12:10:17'),
(202,136,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:45:31'),
(203,136,'Enrollment submitted','Your enrollment for YCBN Career & Leadership Academy has been recorded.','enrollment','student/courses',0,NULL,'2026-11-25 12:45:34'),
(204,136,'Admission letter ready','Your admission letter for YCBN Career & Leadership Academy has been generated.','admission','student/admission-letters',0,NULL,'2026-11-25 12:45:34'),
(205,2,'Payment awaiting verification','Reference SMOKE-37ED7AC9 was submitted by Test','payment','admin/entity&entity=payments',0,NULL,'2026-11-25 12:45:34'),
(206,136,'Payment verified','Your payment SMOKE-37ED7AC9 has been verified. Course access is active.','payment','student/payments',0,NULL,'2026-11-25 12:45:34'),
(207,136,'Examination submitted','Your submission for Academy Readiness Check has been recorded.','exam','student/results',0,NULL,'2026-11-25 12:45:39'),
(208,136,'Certificate issued','Your certificate for YCBN Career & Leadership Academy is ready to download.','certificate','student/certificates',0,NULL,'2026-11-25 12:45:39'),
(209,136,'Exam answer graded','Your essay answer for Academy Readiness Check has been graded.','grade','student/results',0,NULL,'2026-11-25 12:45:39'),
(210,138,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:45:48'),
(211,138,'Enrollment submitted','Your enrollment for YCBN Career & Leadership Academy has been recorded.','enrollment','student/courses',0,NULL,'2026-11-25 12:45:49'),
(212,138,'Admission letter ready','Your admission letter for YCBN Career & Leadership Academy has been generated.','admission','student/admission-letters',0,NULL,'2026-11-25 12:45:49'),
(213,139,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:45:51'),
(214,140,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:45:57'),
(215,141,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:45:58'),
(216,142,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:45:58'),
(217,143,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:45:58'),
(218,144,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:45:58'),
(219,145,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:45:58'),
(220,146,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:45:58'),
(221,147,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:45:58'),
(222,148,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:45:58'),
(223,149,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:45:58'),
(224,150,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:45:58'),
(225,151,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:45:59'),
(226,152,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:45:59'),
(227,153,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:45:59'),
(228,154,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:45:59'),
(229,155,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:45:59'),
(230,156,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:45:59'),
(231,157,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:45:59'),
(232,158,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:45:59'),
(233,159,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:45:59'),
(234,6,'Certificate issued','Your certificate for Preparing for University is ready to download.','certificate','student/certificates',0,NULL,'2026-11-25 12:46:06'),
(235,160,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:49:00'),
(236,160,'Enrollment submitted','Your enrollment for YCBN Career & Leadership Academy has been recorded.','enrollment','student/courses',0,NULL,'2026-11-25 12:49:03'),
(237,160,'Admission letter ready','Your admission letter for YCBN Career & Leadership Academy has been generated.','admission','student/admission-letters',0,NULL,'2026-11-25 12:49:03'),
(238,2,'Payment awaiting verification','Reference SMOKE-F11C6280 was submitted by Test','payment','admin/entity&entity=payments',0,NULL,'2026-11-25 12:49:03'),
(239,160,'Payment verified','Your payment SMOKE-F11C6280 has been verified. Course access is active.','payment','student/payments',0,NULL,'2026-11-25 12:49:03'),
(240,160,'Examination submitted','Your submission for Academy Readiness Check has been recorded.','exam','student/results',0,NULL,'2026-11-25 12:49:08'),
(241,160,'Certificate issued','Your certificate for YCBN Career & Leadership Academy is ready to download.','certificate','student/certificates',0,NULL,'2026-11-25 12:49:08'),
(242,160,'Exam answer graded','Your essay answer for Academy Readiness Check has been graded.','grade','student/results',0,NULL,'2026-11-25 12:49:08'),
(243,162,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:49:17'),
(244,162,'Enrollment submitted','Your enrollment for YCBN Career & Leadership Academy has been recorded.','enrollment','student/courses',0,NULL,'2026-11-25 12:49:18'),
(245,162,'Admission letter ready','Your admission letter for YCBN Career & Leadership Academy has been generated.','admission','student/admission-letters',0,NULL,'2026-11-25 12:49:18'),
(246,163,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:49:20'),
(247,164,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:49:26'),
(248,165,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:49:26'),
(249,166,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:49:27'),
(250,167,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:49:27'),
(251,168,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:49:27'),
(252,169,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:49:27'),
(253,170,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:49:27'),
(254,171,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:49:27'),
(255,172,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:49:27'),
(256,173,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:49:27'),
(257,174,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:49:27'),
(258,175,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:49:27'),
(259,176,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:49:28'),
(260,177,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:49:28'),
(261,178,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:49:28'),
(262,179,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:49:28'),
(263,180,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:49:28'),
(264,181,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:49:28'),
(265,182,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:49:28'),
(266,183,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 12:49:28'),
(267,6,'Certificate issued','Your certificate for Preparing for University is ready to download.','certificate','student/certificates',0,NULL,'2026-11-25 12:49:35'),
(268,184,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 13:07:35'),
(269,184,'Enrollment submitted','Your enrollment for YCBN Career & Leadership Academy has been recorded.','enrollment','student/courses',0,NULL,'2026-11-25 13:07:38'),
(270,184,'Admission letter ready','Your admission letter for YCBN Career & Leadership Academy has been generated.','admission','student/admission-letters',0,NULL,'2026-11-25 13:07:38'),
(271,2,'Payment awaiting verification','Reference SMOKE-BA0342B0 was submitted by Test','payment','admin/entity&entity=payments',0,NULL,'2026-11-25 13:07:38'),
(272,184,'Payment verified','Your payment SMOKE-BA0342B0 has been verified. Course access is active.','payment','student/payments',0,NULL,'2026-11-25 13:07:38'),
(273,184,'Examination submitted','Your submission for Academy Readiness Check has been recorded.','exam','student/results',0,NULL,'2026-11-25 13:07:42'),
(274,184,'Certificate issued','Your certificate for YCBN Career & Leadership Academy is ready to download.','certificate','student/certificates',0,NULL,'2026-11-25 13:07:42'),
(275,184,'Exam answer graded','Your essay answer for Academy Readiness Check has been graded.','grade','student/results',0,NULL,'2026-11-25 13:07:42'),
(276,186,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 13:07:51'),
(277,186,'Enrollment submitted','Your enrollment for YCBN Career & Leadership Academy has been recorded.','enrollment','student/courses',0,NULL,'2026-11-25 13:07:51'),
(278,186,'Admission letter ready','Your admission letter for YCBN Career & Leadership Academy has been generated.','admission','student/admission-letters',0,NULL,'2026-11-25 13:07:51'),
(279,187,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 13:07:54'),
(280,188,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 13:08:00'),
(281,189,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 13:08:00'),
(282,190,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 13:08:00'),
(283,191,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 13:08:00'),
(284,192,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 13:08:00'),
(285,193,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 13:08:00'),
(286,194,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 13:08:00'),
(287,195,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 13:08:00'),
(288,196,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 13:08:01'),
(289,197,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 13:08:01'),
(290,198,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 13:08:01'),
(291,199,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 13:08:01'),
(292,200,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 13:08:01'),
(293,201,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 13:08:01'),
(294,202,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 13:08:01'),
(295,203,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 13:08:01'),
(296,204,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 13:08:01'),
(297,205,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 13:08:01'),
(298,206,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 13:08:01'),
(299,207,'Welcome to YCBN Career & Leadership Academy','Your student account is ready. Browse the Academy programme and register today.','welcome','student/courses',0,NULL,'2026-11-25 13:08:02'),
(300,6,'Certificate issued','Your certificate for Preparing for University is ready to download.','certificate','student/certificates',0,NULL,'2026-11-25 13:08:08'),
(301,6,'Enrollment submitted','Your enrollment for Introduction to HTML has been recorded.','enrollment','student/courses',0,NULL,'2026-11-28 15:49:53'),
(302,6,'Admission letter ready','Your admission letter for Introduction to HTML has been generated.','admission','student/admission-letters',0,NULL,'2026-11-28 15:49:53');
/*!40000 ALTER TABLE `notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `parent_links`
--

DROP TABLE IF EXISTS `parent_links`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `parent_links` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `student_id` int(10) unsigned NOT NULL,
  `parent_id` int(10) unsigned NOT NULL,
  `relationship` varchar(60) NOT NULL DEFAULT 'Parent',
  `status` enum('pending','active','revoked') NOT NULL DEFAULT 'active',
  `created_by` int(10) unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_parent_link` (`student_id`,`parent_id`),
  KEY `fk_parent_user` (`parent_id`),
  CONSTRAINT `fk_parent_student` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_parent_user` FOREIGN KEY (`parent_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `parent_links`
--

LOCK TABLES `parent_links` WRITE;
/*!40000 ALTER TABLE `parent_links` DISABLE KEYS */;
/*!40000 ALTER TABLE `parent_links` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_resets`
--

DROP TABLE IF EXISTS `password_resets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_resets` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL,
  `token_hash` varchar(64) NOT NULL,
  `requested_by` int(10) unsigned DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `expires_at` datetime NOT NULL,
  `used_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `token_hash` (`token_hash`),
  KEY `fk_password_resets_user` (`user_id`),
  KEY `idx_password_resets_token` (`token_hash`),
  KEY `idx_password_resets_expiry` (`expires_at`),
  CONSTRAINT `fk_password_resets_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_resets`
--

LOCK TABLES `password_resets` WRITE;
/*!40000 ALTER TABLE `password_resets` DISABLE KEYS */;
INSERT INTO `password_resets` VALUES
(1,27,'763728cb04aec865a9ee7ebb5e8cbf1cc81b1892ec12f5e5ad8777f42d99d2d4',NULL,'127.0.0.1','2026-11-25 10:45:15','2026-11-25 10:15:15','2026-11-25 10:15:15'),
(2,27,'b91310b79e2f80dbb5acb47b1184bc5f6d0ab31f2992f67362c97431429a63ca',1,'127.0.0.1','2026-11-25 10:45:16','2026-11-25 10:15:16','2026-11-25 10:15:16'),
(3,59,'71dd6b9cde4228d99aa709dddc90100a8231b8fea0eb2ea735cea60da2bf3376',NULL,'127.0.0.1','2026-11-25 11:32:46','2026-11-25 11:02:46','2026-11-25 11:02:46'),
(4,59,'ad5128e4e24bca8876639e2eda90d13873c872927b7de4b1d135db6e24ec4a24',1,'127.0.0.1','2026-11-25 11:32:47','2026-11-25 11:02:48','2026-11-25 11:02:47'),
(5,91,'d79ebfef8bbae796a23a69bedf09927943ac85093d2078b8f6ab66354ea8d213',NULL,'127.0.0.1','2026-11-25 11:40:58','2026-11-25 11:10:58','2026-11-25 11:10:58'),
(6,91,'c14897b61273d14d37eb94202602d77afa703f8693d8775a21b1013b7c8db365',1,'127.0.0.1','2026-11-25 11:41:00','2026-11-25 11:11:00','2026-11-25 11:11:00'),
(7,115,'d7861441581435a0f9980e0513c39973c10701fcab3faebdb44ac0411da81959',NULL,'127.0.0.1','2026-11-25 12:40:03','2026-11-25 12:10:03','2026-11-25 12:10:03'),
(8,115,'c99d9885d894ec137a56f242fff4cec509b2da4263226ff8caee62da2aa08988',1,'127.0.0.1','2026-11-25 12:40:05','2026-11-25 12:10:05','2026-11-25 12:10:05'),
(9,139,'4fae62fcabc75822c13f1fc2b114ac35d96a9ab98fe26be98116a37b601cb9b2',NULL,'127.0.0.1','2026-11-25 13:15:52','2026-11-25 12:45:52','2026-11-25 12:45:52'),
(10,139,'5e5163d4a52d2dbdfdef752c4af886d4a7e9118b65394967704a383c8c7c416c',1,'127.0.0.1','2026-11-25 13:15:54','2026-11-25 12:45:54','2026-11-25 12:45:54'),
(11,163,'d663a271b9ef666aa350b55b0601854bf02f24d8a1293a7781a530ab78d412ab',NULL,'127.0.0.1','2026-11-25 13:19:21','2026-11-25 12:49:21','2026-11-25 12:49:21'),
(12,163,'81c99e740edb6f1ec1a23953ae7adce5dafd7c7ad2265c311c53e576eb2905e7',1,'127.0.0.1','2026-11-25 13:19:23','2026-11-25 12:49:23','2026-11-25 12:49:23'),
(13,187,'8e76537fdd971db750fbd08864c6e3a7c895122c1d4a6301fd7101d38281f8e5',NULL,'127.0.0.1','2026-11-25 13:37:54','2026-11-25 13:07:55','2026-11-25 13:07:54'),
(14,187,'9958eec29a10b0ef279cc1f209cb4fa71794c6c6302899c038e27bdc9d1c5ae7',1,'127.0.0.1','2026-11-25 13:37:56','2026-11-25 13:07:56','2026-11-25 13:07:56');
/*!40000 ALTER TABLE `password_resets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment_installments`
--

DROP TABLE IF EXISTS `payment_installments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment_installments` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `payment_id` int(10) unsigned NOT NULL,
  `sequence` tinyint(3) unsigned NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `due_date` date DEFAULT NULL,
  `status` enum('pending','paid','refunded') NOT NULL DEFAULT 'pending',
  `reference_number` varchar(100) DEFAULT NULL,
  `paid_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_installment` (`payment_id`,`sequence`),
  CONSTRAINT `fk_installment_pay` FOREIGN KEY (`payment_id`) REFERENCES `payments` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment_installments`
--

LOCK TABLES `payment_installments` WRITE;
/*!40000 ALTER TABLE `payment_installments` DISABLE KEYS */;
/*!40000 ALTER TABLE `payment_installments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment_transactions`
--

DROP TABLE IF EXISTS `payment_transactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment_transactions` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `payment_id` int(10) unsigned NOT NULL,
  `gateway` varchar(60) NOT NULL DEFAULT 'manual',
  `gateway_reference` varchar(150) DEFAULT NULL,
  `event_type` varchar(60) DEFAULT NULL,
  `payload` text DEFAULT NULL,
  `status` varchar(40) DEFAULT NULL,
  `amount` decimal(10,2) DEFAULT NULL,
  `processed_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_pt_payment` (`payment_id`),
  CONSTRAINT `fk_pt_payment` FOREIGN KEY (`payment_id`) REFERENCES `payments` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment_transactions`
--

LOCK TABLES `payment_transactions` WRITE;
/*!40000 ALTER TABLE `payment_transactions` DISABLE KEYS */;
INSERT INTO `payment_transactions` VALUES
(1,12,'manual','SMOKE-BDD427E5','reference_submitted',NULL,'pending',50000.00,'2026-11-25 10:15:01','2026-11-25 10:15:01','2026-11-25 10:15:01'),
(2,12,'manual',NULL,'verified',NULL,'verified',NULL,'2026-11-25 10:15:01','2026-11-25 10:15:01','2026-11-25 10:15:01'),
(3,13,'manual','SMOKE-607BC8E6','reference_submitted',NULL,'pending',50000.00,'2026-11-25 10:23:23','2026-11-25 10:23:23','2026-11-25 10:23:23'),
(4,13,'manual',NULL,'verified',NULL,'verified',NULL,'2026-11-25 10:23:23','2026-11-25 10:23:23','2026-11-25 10:23:23'),
(5,14,'manual','SMOKE-C99D0E9C','reference_submitted',NULL,'pending',50000.00,'2026-11-25 10:30:48','2026-11-25 10:30:48','2026-11-25 10:30:48'),
(6,14,'manual',NULL,'verified',NULL,'verified',NULL,'2026-11-25 10:30:48','2026-11-25 10:30:48','2026-11-25 10:30:48'),
(7,15,'manual','SMOKE-AF4A5F4B','reference_submitted',NULL,'pending',50000.00,'2026-11-25 10:46:14','2026-11-25 10:46:14','2026-11-25 10:46:14'),
(8,15,'manual',NULL,'verified',NULL,'verified',NULL,'2026-11-25 10:46:14','2026-11-25 10:46:14','2026-11-25 10:46:14'),
(9,16,'manual','SMOKE-B6C8AFCD','reference_submitted',NULL,'pending',50000.00,'2026-11-25 10:51:46','2026-11-25 10:51:46','2026-11-25 10:51:46'),
(10,16,'manual',NULL,'verified',NULL,'verified',NULL,'2026-11-25 10:51:46','2026-11-25 10:51:46','2026-11-25 10:51:46'),
(11,17,'manual','SMOKE-E3C3A3C4','reference_submitted',NULL,'pending',50000.00,'2026-11-25 11:02:28','2026-11-25 11:02:28','2026-11-25 11:02:28'),
(12,17,'manual',NULL,'verified',NULL,'verified',NULL,'2026-11-25 11:02:29','2026-11-25 11:02:29','2026-11-25 11:02:29'),
(13,18,'manual','SMOKE-9916E23E','reference_submitted',NULL,'pending',50000.00,'2026-11-25 11:04:45','2026-11-25 11:04:45','2026-11-25 11:04:45'),
(14,18,'manual',NULL,'verified',NULL,'verified',NULL,'2026-11-25 11:04:45','2026-11-25 11:04:45','2026-11-25 11:04:45'),
(15,19,'manual','SMOKE-4DA4A65A','reference_submitted',NULL,'pending',50000.00,'2026-11-25 11:07:47','2026-11-25 11:07:47','2026-11-25 11:07:47'),
(16,19,'manual',NULL,'verified',NULL,'verified',NULL,'2026-11-25 11:07:47','2026-11-25 11:07:47','2026-11-25 11:07:47'),
(17,20,'manual','SMOKE-0C8C216F','reference_submitted',NULL,'pending',50000.00,'2026-11-25 11:08:33','2026-11-25 11:08:33','2026-11-25 11:08:33'),
(18,20,'manual',NULL,'verified',NULL,'verified',NULL,'2026-11-25 11:08:33','2026-11-25 11:08:33','2026-11-25 11:08:33'),
(19,21,'manual','SMOKE-D42A9B41','reference_submitted',NULL,'pending',50000.00,'2026-11-25 11:09:48','2026-11-25 11:09:48','2026-11-25 11:09:48'),
(20,21,'manual',NULL,'verified',NULL,'verified',NULL,'2026-11-25 11:09:48','2026-11-25 11:09:48','2026-11-25 11:09:48'),
(21,22,'manual','SMOKE-ADC11167','reference_submitted',NULL,'pending',50000.00,'2026-11-25 11:10:41','2026-11-25 11:10:41','2026-11-25 11:10:41'),
(22,22,'manual',NULL,'verified',NULL,'verified',NULL,'2026-11-25 11:10:41','2026-11-25 11:10:41','2026-11-25 11:10:41'),
(23,23,'manual','SMOKE-AB4426E0','reference_submitted',NULL,'pending',50000.00,'2026-11-25 12:09:45','2026-11-25 12:09:45','2026-11-25 12:09:45'),
(24,23,'manual',NULL,'verified',NULL,'verified',NULL,'2026-11-25 12:09:45','2026-11-25 12:09:45','2026-11-25 12:09:45'),
(25,24,'manual','SMOKE-37ED7AC9','reference_submitted',NULL,'pending',50000.00,'2026-11-25 12:45:34','2026-11-25 12:45:34','2026-11-25 12:45:34'),
(26,24,'manual',NULL,'verified',NULL,'verified',NULL,'2026-11-25 12:45:34','2026-11-25 12:45:34','2026-11-25 12:45:34'),
(27,25,'manual','SMOKE-F11C6280','reference_submitted',NULL,'pending',50000.00,'2026-11-25 12:49:03','2026-11-25 12:49:03','2026-11-25 12:49:03'),
(28,25,'manual',NULL,'verified',NULL,'verified',NULL,'2026-11-25 12:49:03','2026-11-25 12:49:03','2026-11-25 12:49:03'),
(29,26,'manual','SMOKE-BA0342B0','reference_submitted',NULL,'pending',50000.00,'2026-11-25 13:07:38','2026-11-25 13:07:38','2026-11-25 13:07:38'),
(30,26,'manual',NULL,'verified',NULL,'verified',NULL,'2026-11-25 13:07:38','2026-11-25 13:07:38','2026-11-25 13:07:38');
/*!40000 ALTER TABLE `payment_transactions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `student_id` int(10) unsigned NOT NULL,
  `enrollment_id` int(10) unsigned DEFAULT NULL,
  `course_id` int(10) unsigned DEFAULT NULL,
  `reference_number` varchar(100) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `currency` varchar(10) NOT NULL DEFAULT 'UGX',
  `coupon_code` varchar(40) DEFAULT NULL,
  `discount_amount` decimal(10,2) NOT NULL DEFAULT 0.00,
  `method` enum('bank_transfer','mobile_money','cash','card','other') NOT NULL DEFAULT 'bank_transfer',
  `gateway` varchar(40) NOT NULL DEFAULT 'manual',
  `gateway_order_id` varchar(120) DEFAULT NULL,
  `payer_name` varchar(150) DEFAULT NULL,
  `payer_phone` varchar(30) DEFAULT NULL,
  `transaction_date` datetime DEFAULT NULL,
  `proof_file` varchar(255) DEFAULT NULL,
  `status` enum('pending','verified','rejected','refunded') NOT NULL DEFAULT 'pending',
  `verified_by` int(10) unsigned DEFAULT NULL,
  `verified_at` datetime DEFAULT NULL,
  `paid_at` datetime DEFAULT NULL,
  `rejection_reason` text DEFAULT NULL,
  `receipt_number` varchar(100) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `reference_number` (`reference_number`),
  UNIQUE KEY `receipt_number` (`receipt_number`),
  KEY `fk_pay_enrollment` (`enrollment_id`),
  KEY `fk_pay_course` (`course_id`),
  KEY `fk_pay_verifier` (`verified_by`),
  KEY `idx_pay_status` (`status`),
  KEY `idx_pay_student` (`student_id`),
  CONSTRAINT `fk_pay_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_pay_enrollment` FOREIGN KEY (`enrollment_id`) REFERENCES `enrollments` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_pay_student` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_pay_verifier` FOREIGN KEY (`verified_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments`
--

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
INSERT INTO `payments` VALUES
(1,6,1,1,'PAY-2026-000001',50000.00,'UGX',NULL,0.00,'mobile_money','manual',NULL,'Brian Okello','+256700300006','2026-08-27 10:14:57',NULL,'verified',2,'2026-08-28 10:14:57',NULL,NULL,'RCP-2026-0001','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(2,6,2,2,'PAY-2026-000002',50000.00,'UGX',NULL,0.00,'mobile_money','manual',NULL,'Brian Okello','+256700300006','2026-10-31 10:14:57',NULL,'verified',2,'2026-11-01 10:14:57',NULL,NULL,'RCP-2026-0002','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(3,6,3,6,'PAY-2026-000003',50000.00,'UGX',NULL,0.00,'bank_transfer','manual',NULL,'Brian Okello','+256700300006','2026-11-15 10:14:57',NULL,'verified',2,'2026-11-16 10:14:57',NULL,NULL,'RCP-2026-0003','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(4,7,4,1,'PAY-2026-000004',50000.00,'UGX',NULL,0.00,'mobile_money','manual',NULL,'Ruth Achieng','+256700300007','2026-11-20 10:14:57',NULL,'pending',NULL,NULL,NULL,NULL,NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(5,7,5,3,'PAY-2026-000005',50000.00,'UGX',NULL,0.00,'mobile_money','manual',NULL,'Ruth Achieng','+256700300007','2026-11-05 10:14:57',NULL,'verified',2,'2026-11-06 10:14:57',NULL,NULL,'RCP-2026-0005','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(6,8,6,1,'PAY-2026-000006',50000.00,'UGX',NULL,0.00,'cash','manual',NULL,'Emmanuel Tumusiime','+256700300008','2026-11-10 10:14:57',NULL,'verified',2,'2026-11-11 10:14:57',NULL,NULL,'RCP-2026-0006','2026-11-25 10:14:57','2026-11-25 15:14:21'),
(7,9,7,1,'PAY-2026-000007',50000.00,'UGX',NULL,0.00,'mobile_money','manual',NULL,'Faith Nakimuli','+256700300009','2026-11-23 10:14:57',NULL,'pending',NULL,NULL,NULL,NULL,NULL,'2026-11-25 10:14:57','2026-11-25 15:14:21'),
(8,10,8,1,'PAY-2026-000008',50000.00,'UGX',NULL,0.00,'bank_transfer','manual',NULL,'David Ssempa','+256700300010','2026-09-06 10:14:57',NULL,'verified',2,'2026-09-07 10:14:57',NULL,NULL,'RCP-2026-0008','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(9,11,9,1,'PAY-2026-000009',50000.00,'UGX',NULL,0.00,'mobile_money','manual',NULL,'Joyce Alupo','+256700300011','2026-11-14 10:14:57',NULL,'verified',2,'2026-11-14 10:14:57',NULL,NULL,'RCP-2026-0009','2026-11-25 10:14:57','2026-11-25 15:14:21'),
(10,12,10,1,'PAY-2026-000010',50000.00,'UGX',NULL,0.00,'bank_transfer','manual',NULL,'Patrick Mwesigwa','+256700300012','2026-11-08 10:14:57',NULL,'verified',2,'2026-11-08 10:14:57',NULL,NULL,'RCP-2026-0010','2026-11-25 10:14:57','2026-11-25 15:14:21'),
(11,13,11,1,'PAY-2026-000011',50000.00,'UGX',NULL,0.00,'mobile_money','manual',NULL,'Lydia Kabuye','+256700300013','2026-11-24 10:14:57',NULL,'pending',NULL,NULL,NULL,NULL,NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(12,24,12,1,'SMOKE-BDD427E5',50000.00,'UGX',NULL,0.00,'bank_transfer','manual',NULL,'Test Learner-1ad88f','+256700999999','2026-11-17 00:00:00',NULL,'verified',1,'2026-11-25 10:15:01',NULL,NULL,'RCP-2026-00012','2026-11-25 10:15:01','2026-11-25 10:15:01'),
(13,48,15,1,'SMOKE-607BC8E6',50000.00,'UGX',NULL,0.00,'bank_transfer','manual',NULL,'Test Learner-582f0e','+256700999999','2026-11-17 00:00:00',NULL,'verified',1,'2026-11-25 10:23:23',NULL,NULL,'RCP-2026-00013','2026-11-25 10:23:23','2026-11-25 10:23:23'),
(14,50,16,1,'SMOKE-C99D0E9C',50000.00,'UGX',NULL,0.00,'bank_transfer','manual',NULL,'Test Learner-ac2753','+256700999999','2026-11-17 00:00:00',NULL,'verified',1,'2026-11-25 10:30:48',NULL,NULL,'RCP-2026-00014','2026-11-25 10:30:48','2026-11-25 10:30:48'),
(15,52,17,1,'SMOKE-AF4A5F4B',50000.00,'UGX',NULL,0.00,'bank_transfer','manual',NULL,'Test Learner-d27489','+256700999999','2026-11-17 00:00:00',NULL,'verified',1,'2026-11-25 10:46:14',NULL,NULL,'RCP-2026-00015','2026-11-25 10:46:14','2026-11-25 10:46:14'),
(16,54,18,1,'SMOKE-B6C8AFCD',50000.00,'UGX',NULL,0.00,'bank_transfer','manual',NULL,'Test Learner-ffaed6','+256700999999','2026-11-17 00:00:00',NULL,'verified',1,'2026-11-25 10:51:46',NULL,NULL,'RCP-2026-00016','2026-11-25 10:51:46','2026-11-25 10:51:46'),
(17,56,19,1,'SMOKE-E3C3A3C4',50000.00,'UGX',NULL,0.00,'bank_transfer','manual',NULL,'Test Learner-e574b0','+256700999999','2026-11-17 00:00:00',NULL,'verified',1,'2026-11-25 11:02:28',NULL,NULL,'RCP-2026-00017','2026-11-25 11:02:28','2026-11-25 11:02:28'),
(18,80,22,1,'SMOKE-9916E23E',50000.00,'UGX',NULL,0.00,'bank_transfer','manual',NULL,'Test Learner-32297e','+256700999999','2026-11-17 00:00:00',NULL,'verified',1,'2026-11-25 11:04:45',NULL,NULL,'RCP-2026-00018','2026-11-25 11:04:45','2026-11-25 11:04:45'),
(19,82,23,1,'SMOKE-4DA4A65A',50000.00,'UGX',NULL,0.00,'bank_transfer','manual',NULL,'Test Learner-5b2162','+256700999999','2026-11-17 00:00:00',NULL,'verified',1,'2026-11-25 11:07:47',NULL,NULL,'RCP-2026-00019','2026-11-25 11:07:47','2026-11-25 11:07:47'),
(20,84,24,1,'SMOKE-0C8C216F',50000.00,'UGX',NULL,0.00,'bank_transfer','manual',NULL,'Test Learner-48b31a','+256700999999','2026-11-17 00:00:00',NULL,'verified',1,'2026-11-25 11:08:33',NULL,NULL,'RCP-2026-00020','2026-11-25 11:08:33','2026-11-25 11:08:33'),
(21,86,25,1,'SMOKE-D42A9B41',50000.00,'UGX',NULL,0.00,'bank_transfer','manual',NULL,'Test Learner-60e5b0','+256700999999','2026-11-17 00:00:00',NULL,'verified',1,'2026-11-25 11:09:48',NULL,NULL,'RCP-2026-00021','2026-11-25 11:09:48','2026-11-25 11:09:48'),
(22,88,26,1,'SMOKE-ADC11167',50000.00,'UGX',NULL,0.00,'bank_transfer','manual',NULL,'Test Learner-b63c01','+256700999999','2026-11-17 00:00:00',NULL,'verified',1,'2026-11-25 11:10:41',NULL,NULL,'RCP-2026-00022','2026-11-25 11:10:41','2026-11-25 11:10:41'),
(23,112,29,1,'SMOKE-AB4426E0',50000.00,'UGX',NULL,0.00,'bank_transfer','manual',NULL,'Test Learner-53e384','+256700999999','2026-11-17 00:00:00',NULL,'verified',1,'2026-11-25 12:09:45',NULL,NULL,'RCP-2026-00023','2026-11-25 12:09:45','2026-11-25 12:09:45'),
(24,136,32,1,'SMOKE-37ED7AC9',50000.00,'UGX',NULL,0.00,'bank_transfer','manual',NULL,'Test Learner-159ede','+256700999999','2026-11-17 00:00:00',NULL,'verified',1,'2026-11-25 12:45:34',NULL,NULL,'RCP-2026-00024','2026-11-25 12:45:34','2026-11-25 12:45:34'),
(25,160,35,1,'SMOKE-F11C6280',50000.00,'UGX',NULL,0.00,'bank_transfer','manual',NULL,'Test Learner-3df359','+256700999999','2026-11-17 00:00:00',NULL,'verified',1,'2026-11-25 12:49:03',NULL,NULL,'RCP-2026-00025','2026-11-25 12:49:03','2026-11-25 12:49:03'),
(26,184,38,1,'SMOKE-BA0342B0',50000.00,'UGX',NULL,0.00,'bank_transfer','manual',NULL,'Test Learner-edef0e','+256700999999','2026-11-17 00:00:00',NULL,'verified',1,'2026-11-25 13:07:38',NULL,NULL,'RCP-2026-00026','2026-11-25 13:07:38','2026-11-25 13:07:38');
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `permissions`
--

DROP TABLE IF EXISTS `permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `permissions` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `slug` varchar(100) NOT NULL,
  `module` varchar(60) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`),
  KEY `idx_permissions_module` (`module`)
) ENGINE=InnoDB AUTO_INCREMENT=55 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `permissions`
--

LOCK TABLES `permissions` WRITE;
/*!40000 ALTER TABLE `permissions` DISABLE KEYS */;
INSERT INTO `permissions` VALUES
(1,'View users','users.view','users',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(2,'Create users','users.create','users',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(3,'Edit users','users.edit','users',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(4,'Delete users','users.delete','users',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(5,'View courses','courses.view','courses',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(6,'Create courses','courses.create','courses',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(7,'Edit courses','courses.edit','courses',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(8,'Delete courses','courses.delete','courses',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(9,'Manage lessons','lessons.manage','lessons',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(10,'Manage assignments','assignments.manage','assignments',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(11,'Manage examinations','exams.manage','exams',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(12,'Manage enrollments','enrollments.manage','enrollments',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(13,'View payments','payments.view','payments',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(14,'Verify payments','payments.verify','payments',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(15,'Issue certificates','certificates.issue','certificates',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(16,'Revoke certificates','certificates.revoke','certificates',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(17,'Manage announcements','announcements.manage','communication',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(18,'View messages','messages.view','communication',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(19,'View reports','reports.view','reports',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(20,'Export reports','reports.export','reports',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(21,'Manage settings','settings.manage','system',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(22,'View activity logs','logs.view','system',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(23,'Manage categories','categories.manage','courses',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(24,'Grade submissions','submissions.grade','assignments',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(25,'Manage materials','materials.manage','lessons',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(26,'View student progress','progress.view','students',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(27,'Manage website content','content.manage','system',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(28,'Manage permissions','permissions.manage','system',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(29,'Manage intakes','intakes.manage','academic',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(30,'Manage cohorts','cohorts.manage','academic',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(31,'Manage prerequisites','prerequisites.manage','academic',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(32,'Manage calendar','calendar.manage','academic',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(33,'Manage quizzes','quizzes.manage','assessment',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(34,'Grade quizzes','quizzes.grade','assessment',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(35,'Manage question bank','question_bank.manage','assessment',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(36,'Manage rubrics','rubrics.manage','assessment',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(37,'View proctoring','proctoring.view','assessment',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(38,'Moderate reviews','reviews.moderate','community',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(39,'Moderate forum','forum.moderate','community',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(40,'Manage gateway','gateway.manage','payments',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(41,'Issue refunds','refunds.issue','payments',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(42,'Manage coupons','coupons.manage','payments',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(43,'View gradebook','gradebook.view','students',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(44,'Manage gradebook','gradebook.manage','students',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(45,'Manage email queue','email.manage','system',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(46,'Manage API tokens','api.manage','system',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(47,'Manage backups','backups.manage','system',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(48,'Manage translations','translations.manage','system',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(49,'Handle data requests','gdpr.manage','system',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(50,'Manage renewals','renewals.manage','certificates',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(51,'Manage alumni','alumni.manage','students',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(52,'Manage parental links','parents.manage','students',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(53,'Manage bulk data','bulk.manage','system',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(54,'Manage scheduled reports','reports.schedule','reports',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57');
/*!40000 ALTER TABLE `permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `proctoring_events`
--

DROP TABLE IF EXISTS `proctoring_events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `proctoring_events` (
  `id` bigint(20) unsigned NOT NULL AUTO_INCREMENT,
  `exam_attempt_id` int(10) unsigned NOT NULL,
  `quiz_attempt_id` int(10) unsigned DEFAULT NULL,
  `event_type` enum('tab_blur','tab_focus','fullscreen_exit','paste','copy','disconnect') NOT NULL,
  `detail` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_proc_attempt` (`exam_attempt_id`,`created_at`),
  CONSTRAINT `fk_proc_exam` FOREIGN KEY (`exam_attempt_id`) REFERENCES `exam_attempts` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `proctoring_events`
--

LOCK TABLES `proctoring_events` WRITE;
/*!40000 ALTER TABLE `proctoring_events` DISABLE KEYS */;
/*!40000 ALTER TABLE `proctoring_events` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `question_bank`
--

DROP TABLE IF EXISTS `question_bank`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `question_bank` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `course_id` int(10) unsigned DEFAULT NULL,
  `instructor_id` int(10) unsigned DEFAULT NULL,
  `type` enum('multiple_choice','true_false','short_answer','essay','matching') NOT NULL DEFAULT 'multiple_choice',
  `question` text NOT NULL,
  `options_json` text DEFAULT NULL,
  `answer_json` text DEFAULT NULL,
  `points` decimal(6,2) NOT NULL DEFAULT 1.00,
  `explanation` text DEFAULT NULL,
  `status` enum('draft','published') NOT NULL DEFAULT 'published',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `fk_bank_course` (`course_id`),
  KEY `fk_bank_instructor` (`instructor_id`),
  CONSTRAINT `fk_bank_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_bank_instructor` FOREIGN KEY (`instructor_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `question_bank`
--

LOCK TABLES `question_bank` WRITE;
/*!40000 ALTER TABLE `question_bank` DISABLE KEYS */;
/*!40000 ALTER TABLE `question_bank` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `quiz_answers`
--

DROP TABLE IF EXISTS `quiz_answers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `quiz_answers` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `attempt_id` int(10) unsigned NOT NULL,
  `question_id` int(10) unsigned NOT NULL,
  `selected_option_id` int(10) unsigned DEFAULT NULL,
  `answer_text` text DEFAULT NULL,
  `is_correct` tinyint(1) DEFAULT NULL,
  `points_earned` decimal(6,2) NOT NULL DEFAULT 0.00,
  `graded_by` int(10) unsigned DEFAULT NULL,
  `graded_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_quiz_answer` (`attempt_id`,`question_id`),
  KEY `fk_qans_question` (`question_id`),
  KEY `fk_qans_option` (`selected_option_id`),
  KEY `fk_qans_grader` (`graded_by`),
  CONSTRAINT `fk_qans_attempt` FOREIGN KEY (`attempt_id`) REFERENCES `quiz_attempts` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_qans_grader` FOREIGN KEY (`graded_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_qans_option` FOREIGN KEY (`selected_option_id`) REFERENCES `quiz_options` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_qans_question` FOREIGN KEY (`question_id`) REFERENCES `quiz_questions` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `quiz_answers`
--

LOCK TABLES `quiz_answers` WRITE;
/*!40000 ALTER TABLE `quiz_answers` DISABLE KEYS */;
/*!40000 ALTER TABLE `quiz_answers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `quiz_attempts`
--

DROP TABLE IF EXISTS `quiz_attempts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `quiz_attempts` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `quiz_id` int(10) unsigned NOT NULL,
  `student_id` int(10) unsigned NOT NULL,
  `enrollment_id` int(10) unsigned DEFAULT NULL,
  `attempt_number` tinyint(3) unsigned NOT NULL DEFAULT 1,
  `started_at` datetime NOT NULL DEFAULT current_timestamp(),
  `deadline_at` datetime DEFAULT NULL,
  `submitted_at` datetime DEFAULT NULL,
  `score` decimal(8,2) DEFAULT NULL,
  `max_score` decimal(8,2) NOT NULL DEFAULT 0.00,
  `status` enum('in_progress','submitted','graded') NOT NULL DEFAULT 'in_progress',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `fk_qa_quiz` (`quiz_id`),
  KEY `fk_qa_enroll` (`enrollment_id`),
  KEY `idx_qa_student_quiz` (`student_id`,`quiz_id`),
  CONSTRAINT `fk_qa_enroll` FOREIGN KEY (`enrollment_id`) REFERENCES `enrollments` (`id`) ON DELETE SET NULL,
  CONSTRAINT `fk_qa_quiz` FOREIGN KEY (`quiz_id`) REFERENCES `quizzes` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_qa_student` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `quiz_attempts`
--

LOCK TABLES `quiz_attempts` WRITE;
/*!40000 ALTER TABLE `quiz_attempts` DISABLE KEYS */;
/*!40000 ALTER TABLE `quiz_attempts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `quiz_options`
--

DROP TABLE IF EXISTS `quiz_options`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `quiz_options` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `question_id` int(10) unsigned NOT NULL,
  `option_text` varchar(500) NOT NULL,
  `is_correct` tinyint(1) NOT NULL DEFAULT 0,
  `match_value` varchar(100) DEFAULT NULL,
  `sort_order` int(10) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `idx_qo_question` (`question_id`),
  CONSTRAINT `fk_qo_question` FOREIGN KEY (`question_id`) REFERENCES `quiz_questions` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `quiz_options`
--

LOCK TABLES `quiz_options` WRITE;
/*!40000 ALTER TABLE `quiz_options` DISABLE KEYS */;
INSERT INTO `quiz_options` VALUES
(21,6,'<html>',1,NULL,1),
(22,6,'<body>',0,NULL,2),
(23,6,'<head>',0,NULL,3),
(24,6,'<document>',0,NULL,4),
(25,7,'src',0,NULL,1),
(26,7,'href',1,NULL,2),
(27,7,'alt',0,NULL,3),
(28,7,'target',0,NULL,4),
(29,8,'title',0,NULL,1),
(30,8,'alt',1,NULL,2),
(31,8,'label',0,NULL,3),
(32,8,'caption',0,NULL,4),
(33,9,'<h6>',0,NULL,1),
(34,9,'<h1>',1,NULL,2),
(35,9,'<head>',0,NULL,3),
(36,9,'<title>',0,NULL,4),
(37,10,'<main>',1,NULL,1),
(38,10,'<div>',0,NULL,2),
(39,10,'<span>',0,NULL,3),
(40,10,'<br>',0,NULL,4);
/*!40000 ALTER TABLE `quiz_options` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `quiz_questions`
--

DROP TABLE IF EXISTS `quiz_questions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `quiz_questions` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `quiz_id` int(10) unsigned NOT NULL,
  `type` enum('multiple_choice','true_false','short_answer','essay','matching') NOT NULL DEFAULT 'multiple_choice',
  `question` text NOT NULL,
  `points` decimal(6,2) NOT NULL DEFAULT 1.00,
  `sort_order` int(10) unsigned NOT NULL DEFAULT 0,
  `bank_item_id` int(10) unsigned DEFAULT NULL,
  `explanation` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `fk_qq_quiz` (`quiz_id`),
  CONSTRAINT `fk_qq_quiz` FOREIGN KEY (`quiz_id`) REFERENCES `quizzes` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `quiz_questions`
--

LOCK TABLES `quiz_questions` WRITE;
/*!40000 ALTER TABLE `quiz_questions` DISABLE KEYS */;
INSERT INTO `quiz_questions` VALUES
(6,2,'multiple_choice','Which element is the root of an HTML document?',1.00,1,NULL,'The <html> element wraps the whole page; <head> and <body> live inside it.','2026-11-28 15:38:01','2026-11-28 15:38:01'),
(7,2,'multiple_choice','Which attribute gives a link its destination?',1.00,2,NULL,'The <a> element uses href for the address. target only controls where it opens.','2026-11-28 15:38:01','2026-11-28 15:38:01'),
(8,2,'multiple_choice','Which attribute provides alternative text for an image?',1.00,3,NULL,'alt belongs on <img> and is shown when the image cannot load or a screen reader describes it.','2026-11-28 15:38:01','2026-11-28 15:38:01'),
(9,2,'multiple_choice','Which heading level is the most important?',1.00,4,NULL,'Headings run from <h1>, the most important, down to <h6>.','2026-11-28 15:38:01','2026-11-28 15:38:01'),
(10,2,'multiple_choice','Which element is meant for the main content of a page?',1.00,5,NULL,'<main> is the semantic element for a document\'s main content.','2026-11-28 15:38:01','2026-11-28 15:38:01');
/*!40000 ALTER TABLE `quiz_questions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `quizzes`
--

DROP TABLE IF EXISTS `quizzes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `quizzes` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `course_id` int(10) unsigned NOT NULL,
  `instructor_id` int(10) unsigned DEFAULT NULL,
  `title` varchar(200) NOT NULL,
  `description` text DEFAULT NULL,
  `time_limit_minutes` int(10) unsigned NOT NULL DEFAULT 30,
  `pass_score` decimal(6,2) NOT NULL DEFAULT 50.00,
  `max_attempts` tinyint(3) unsigned NOT NULL DEFAULT 2,
  `randomize_questions` tinyint(1) NOT NULL DEFAULT 0,
  `randomize_options` tinyint(1) NOT NULL DEFAULT 0,
  `show_results` tinyint(1) NOT NULL DEFAULT 1,
  `status` enum('draft','published','closed') NOT NULL DEFAULT 'published',
  `due_date` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `fk_quiz_course` (`course_id`),
  KEY `fk_quiz_instructor` (`instructor_id`),
  CONSTRAINT `fk_quiz_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_quiz_instructor` FOREIGN KEY (`instructor_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `quizzes`
--

LOCK TABLES `quizzes` WRITE;
/*!40000 ALTER TABLE `quizzes` DISABLE KEYS */;
INSERT INTO `quizzes` VALUES
(2,11,208,'Introduction to HTML - Knowledge Check','Five short questions on the foundations of HTML.',15,3.00,3,0,0,1,'published',NULL,'2026-11-28 15:38:01','2026-11-28 15:38:01');
/*!40000 ALTER TABLE `quizzes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reviews`
--

DROP TABLE IF EXISTS `reviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `reviews` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `course_id` int(10) unsigned NOT NULL,
  `student_id` int(10) unsigned NOT NULL,
  `rating` tinyint(3) unsigned NOT NULL,
  `title` varchar(150) DEFAULT NULL,
  `body` text DEFAULT NULL,
  `status` enum('pending','approved','rejected') NOT NULL DEFAULT 'pending',
  `moderated_by` int(10) unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_review` (`course_id`,`student_id`),
  KEY `fk_review_student` (`student_id`),
  KEY `idx_review_status` (`status`,`course_id`),
  CONSTRAINT `fk_review_course` FOREIGN KEY (`course_id`) REFERENCES `courses` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_review_student` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reviews`
--

LOCK TABLES `reviews` WRITE;
/*!40000 ALTER TABLE `reviews` DISABLE KEYS */;
/*!40000 ALTER TABLE `reviews` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `role_permissions`
--

DROP TABLE IF EXISTS `role_permissions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `role_permissions` (
  `role_id` int(10) unsigned NOT NULL,
  `permission_id` int(10) unsigned NOT NULL,
  PRIMARY KEY (`role_id`,`permission_id`),
  KEY `fk_rp_permission` (`permission_id`),
  CONSTRAINT `fk_rp_permission` FOREIGN KEY (`permission_id`) REFERENCES `permissions` (`id`) ON DELETE CASCADE,
  CONSTRAINT `fk_rp_role` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `role_permissions`
--

LOCK TABLES `role_permissions` WRITE;
/*!40000 ALTER TABLE `role_permissions` DISABLE KEYS */;
INSERT INTO `role_permissions` VALUES
(1,1),
(2,1),
(1,2),
(2,2),
(1,3),
(2,3),
(1,4),
(1,5),
(2,5),
(3,5),
(1,6),
(2,6),
(1,7),
(2,7),
(1,8),
(2,8),
(1,9),
(2,9),
(3,9),
(1,10),
(2,10),
(3,10),
(1,11),
(2,11),
(3,11),
(1,12),
(2,12),
(1,13),
(2,13),
(1,14),
(2,14),
(1,15),
(2,15),
(1,16),
(1,17),
(2,17),
(3,17),
(1,18),
(2,18),
(3,18),
(4,18),
(1,19),
(2,19),
(1,20),
(2,20),
(1,21),
(2,21),
(3,21),
(1,22),
(2,22),
(1,23),
(2,23),
(1,24),
(2,24),
(3,24),
(1,25),
(2,25),
(3,25),
(1,26),
(2,26),
(3,26),
(1,27),
(2,27),
(1,28),
(1,29),
(2,29),
(3,29),
(1,30),
(2,30),
(3,30),
(1,31),
(2,31),
(1,32),
(2,32),
(3,32),
(1,33),
(2,33),
(3,33),
(1,34),
(2,34),
(3,34),
(1,35),
(2,35),
(3,35),
(1,36),
(2,36),
(3,36),
(1,37),
(2,37),
(3,37),
(1,38),
(2,38),
(4,38),
(1,39),
(2,39),
(4,39),
(1,40),
(2,40),
(1,41),
(2,41),
(1,42),
(2,42),
(1,43),
(2,43),
(3,43),
(1,44),
(2,44),
(3,44),
(1,45),
(2,45),
(1,46),
(2,46),
(1,47),
(2,47),
(1,48),
(2,48),
(1,49),
(2,49),
(1,50),
(2,50),
(1,51),
(2,51),
(1,52),
(2,52),
(1,53),
(2,53),
(1,54),
(2,54);
/*!40000 ALTER TABLE `role_permissions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(60) NOT NULL,
  `slug` varchar(60) NOT NULL,
  `description` varchar(255) DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `slug` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES
(1,'Super Administrator','super_admin','Complete control of the platform','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(2,'Administrator','admin','Day-to-day Academy management','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(3,'Instructor','instructor','Teaching, assessment and learner support','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(4,'Student','student','Learner access to enrolled programmes','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(5,'Parent','parent','Parent or guardian of an enrolled student','2026-11-25 10:14:57','2026-11-25 10:14:57');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `scheduled_reports`
--

DROP TABLE IF EXISTS `scheduled_reports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `scheduled_reports` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(150) NOT NULL,
  `report_type` varchar(40) NOT NULL,
  `frequency` enum('daily','weekly','monthly') NOT NULL DEFAULT 'weekly',
  `recipient` varchar(150) NOT NULL,
  `course_id` int(10) unsigned DEFAULT NULL,
  `status` enum('active','paused') NOT NULL DEFAULT 'active',
  `next_run_at` datetime DEFAULT NULL,
  `last_run_at` datetime DEFAULT NULL,
  `created_by` int(10) unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  KEY `idx_sched_next` (`status`,`next_run_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `scheduled_reports`
--

LOCK TABLES `scheduled_reports` WRITE;
/*!40000 ALTER TABLE `scheduled_reports` DISABLE KEYS */;
/*!40000 ALTER TABLE `scheduled_reports` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `student_profiles`
--

DROP TABLE IF EXISTS `student_profiles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `student_profiles` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int(10) unsigned NOT NULL,
  `student_id` varchar(40) NOT NULL,
  `date_of_birth` date DEFAULT NULL,
  `gender` enum('male','female','other') DEFAULT NULL,
  `address` varchar(255) DEFAULT NULL,
  `city` varchar(100) DEFAULT NULL,
  `country` varchar(100) DEFAULT 'Uganda',
  `nationality` varchar(100) DEFAULT NULL,
  `guardian_name` varchar(120) DEFAULT NULL,
  `guardian_phone` varchar(30) DEFAULT NULL,
  `education_level` varchar(100) DEFAULT NULL,
  `bio` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_id` (`user_id`),
  UNIQUE KEY `student_id` (`student_id`),
  CONSTRAINT `fk_student_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=188 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `student_profiles`
--

LOCK TABLES `student_profiles` WRITE;
/*!40000 ALTER TABLE `student_profiles` DISABLE KEYS */;
INSERT INTO `student_profiles` VALUES
(1,6,'YCBN-ST-2026-006',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'School leaver',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(2,7,'YCBN-ST-2026-007',NULL,NULL,NULL,'Nairobi','Kenya',NULL,NULL,NULL,'Graduate',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(3,8,'YCBN-ST-2026-008',NULL,NULL,NULL,'Kigali','Rwanda',NULL,NULL,NULL,'Working professional',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(4,9,'YCBN-ST-2026-009',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'High school',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(5,10,'YCBN-ST-2026-010',NULL,NULL,NULL,'Mbarara','Uganda',NULL,NULL,NULL,'Graduate',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(6,11,'YCBN-ST-2026-011',NULL,NULL,NULL,'Jinja','Uganda',NULL,NULL,NULL,'Certificate',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(7,12,'YCBN-ST-2026-012',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Bachelor Degree',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(8,13,'YCBN-ST-2026-013',NULL,NULL,NULL,'Dar es Salaam','Tanzania',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(9,14,'YCBN-ST-2026-014',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Graduate',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(10,15,'YCBN-ST-2026-015',NULL,NULL,NULL,'Gulu','Uganda',NULL,NULL,NULL,'High school',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(11,16,'YCBN-ST-2026-016',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Working professional',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(12,17,'YCBN-ST-2026-017',NULL,NULL,NULL,'Mbarara','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(13,18,'YCBN-ST-2026-018',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Graduate',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(14,19,'YCBN-ST-2026-019',NULL,NULL,NULL,'Jinja','Uganda',NULL,NULL,NULL,'School leaver',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(15,20,'YCBN-ST-2026-020',NULL,NULL,NULL,'Kigali','Rwanda',NULL,NULL,NULL,'Bachelor Degree',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(16,21,'YCBN-ST-2026-021',NULL,NULL,NULL,'Lira','Uganda',NULL,NULL,NULL,'Certificate',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(17,22,'YCBN-ST-2026-022',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Working professional',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(18,23,'YCBN-ST-2026-023',NULL,NULL,NULL,'Nairobi','Kenya',NULL,NULL,NULL,'Graduate',NULL,'2026-11-25 10:14:57','2026-11-25 10:14:57'),
(19,24,'YCBN-ST-2026-00024',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 10:14:59','2026-11-25 10:14:59'),
(20,26,'YCBN-ST-2026-00026',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 10:15:11','2026-11-25 10:15:11'),
(21,27,'YCBN-ST-2026-00027',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 10:15:14','2026-11-25 10:15:14'),
(22,28,'YCBN-ST-2026-00028',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 10:15:19','2026-11-25 10:15:19'),
(23,29,'YCBN-ST-2026-00029',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 10:15:20','2026-11-25 10:15:20'),
(24,30,'YCBN-ST-2026-00030',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 10:15:20','2026-11-25 10:15:20'),
(25,31,'YCBN-ST-2026-00031',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 10:15:20','2026-11-25 10:15:20'),
(26,32,'YCBN-ST-2026-00032',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 10:15:20','2026-11-25 10:15:20'),
(27,33,'YCBN-ST-2026-00033',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 10:15:20','2026-11-25 10:15:20'),
(28,34,'YCBN-ST-2026-00034',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 10:15:20','2026-11-25 10:15:20'),
(29,35,'YCBN-ST-2026-00035',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 10:15:20','2026-11-25 10:15:20'),
(30,36,'YCBN-ST-2026-00036',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 10:15:20','2026-11-25 10:15:20'),
(31,37,'YCBN-ST-2026-00037',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 10:15:20','2026-11-25 10:15:20'),
(32,38,'YCBN-ST-2026-00038',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 10:15:21','2026-11-25 10:15:21'),
(33,39,'YCBN-ST-2026-00039',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 10:15:21','2026-11-25 10:15:21'),
(34,40,'YCBN-ST-2026-00040',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 10:15:21','2026-11-25 10:15:21'),
(35,41,'YCBN-ST-2026-00041',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 10:15:21','2026-11-25 10:15:21'),
(36,42,'YCBN-ST-2026-00042',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 10:15:21','2026-11-25 10:15:21'),
(37,43,'YCBN-ST-2026-00043',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 10:15:21','2026-11-25 10:15:21'),
(38,44,'YCBN-ST-2026-00044',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 10:15:21','2026-11-25 10:15:21'),
(39,45,'YCBN-ST-2026-00045',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 10:15:21','2026-11-25 10:15:21'),
(40,46,'YCBN-ST-2026-00046',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 10:15:21','2026-11-25 10:15:21'),
(41,47,'YCBN-ST-2026-00047',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 10:15:22','2026-11-25 10:15:22'),
(42,48,'YCBN-ST-2026-00048',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 10:23:20','2026-11-25 10:23:20'),
(43,50,'YCBN-ST-2026-00050',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 10:30:45','2026-11-25 10:30:45'),
(44,52,'YCBN-ST-2026-00052',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 10:46:12','2026-11-25 10:46:12'),
(45,54,'YCBN-ST-2026-00054',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 10:51:44','2026-11-25 10:51:44'),
(46,56,'YCBN-ST-2026-00056',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 11:02:26','2026-11-25 11:02:26'),
(47,58,'YCBN-ST-2026-00058',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 11:02:42','2026-11-25 11:02:42'),
(48,59,'YCBN-ST-2026-00059',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 11:02:45','2026-11-25 11:02:45'),
(49,60,'YCBN-ST-2026-00060',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 11:02:51','2026-11-25 11:02:51'),
(50,61,'YCBN-ST-2026-00061',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 11:02:51','2026-11-25 11:02:51'),
(51,62,'YCBN-ST-2026-00062',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 11:02:51','2026-11-25 11:02:51'),
(52,63,'YCBN-ST-2026-00063',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 11:02:51','2026-11-25 11:02:51'),
(53,64,'YCBN-ST-2026-00064',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 11:02:51','2026-11-25 11:02:51'),
(54,65,'YCBN-ST-2026-00065',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 11:02:51','2026-11-25 11:02:51'),
(55,66,'YCBN-ST-2026-00066',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 11:02:52','2026-11-25 11:02:52'),
(56,67,'YCBN-ST-2026-00067',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 11:02:52','2026-11-25 11:02:52'),
(57,68,'YCBN-ST-2026-00068',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 11:02:52','2026-11-25 11:02:52'),
(58,69,'YCBN-ST-2026-00069',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 11:02:52','2026-11-25 11:02:52'),
(59,70,'YCBN-ST-2026-00070',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 11:02:52','2026-11-25 11:02:52'),
(60,71,'YCBN-ST-2026-00071',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 11:02:52','2026-11-25 11:02:52'),
(61,72,'YCBN-ST-2026-00072',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 11:02:52','2026-11-25 11:02:52'),
(62,73,'YCBN-ST-2026-00073',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 11:02:52','2026-11-25 11:02:52'),
(63,74,'YCBN-ST-2026-00074',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 11:02:52','2026-11-25 11:02:52'),
(64,75,'YCBN-ST-2026-00075',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 11:02:53','2026-11-25 11:02:53'),
(65,76,'YCBN-ST-2026-00076',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 11:02:53','2026-11-25 11:02:53'),
(66,77,'YCBN-ST-2026-00077',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 11:02:53','2026-11-25 11:02:53'),
(67,78,'YCBN-ST-2026-00078',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 11:02:53','2026-11-25 11:02:53'),
(68,79,'YCBN-ST-2026-00079',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 11:02:53','2026-11-25 11:02:53'),
(69,80,'YCBN-ST-2026-00080',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 11:04:42','2026-11-25 11:04:42'),
(70,82,'YCBN-ST-2026-00082',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 11:07:44','2026-11-25 11:07:44'),
(71,84,'YCBN-ST-2026-00084',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 11:08:30','2026-11-25 11:08:30'),
(72,86,'YCBN-ST-2026-00086',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 11:09:45','2026-11-25 11:09:45'),
(73,88,'YCBN-ST-2026-00088',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 11:10:38','2026-11-25 11:10:38'),
(74,90,'YCBN-ST-2026-00090',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 11:10:54','2026-11-25 11:10:54'),
(75,91,'YCBN-ST-2026-00091',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 11:10:57','2026-11-25 11:10:57'),
(76,92,'YCBN-ST-2026-00092',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 11:11:03','2026-11-25 11:11:03'),
(77,93,'YCBN-ST-2026-00093',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 11:11:03','2026-11-25 11:11:03'),
(78,94,'YCBN-ST-2026-00094',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 11:11:03','2026-11-25 11:11:03'),
(79,95,'YCBN-ST-2026-00095',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 11:11:03','2026-11-25 11:11:03'),
(80,96,'YCBN-ST-2026-00096',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 11:11:03','2026-11-25 11:11:03'),
(81,97,'YCBN-ST-2026-00097',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 11:11:04','2026-11-25 11:11:04'),
(82,98,'YCBN-ST-2026-00098',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 11:11:04','2026-11-25 11:11:04'),
(83,99,'YCBN-ST-2026-00099',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 11:11:04','2026-11-25 11:11:04'),
(84,100,'YCBN-ST-2026-00100',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 11:11:04','2026-11-25 11:11:04'),
(85,101,'YCBN-ST-2026-00101',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 11:11:04','2026-11-25 11:11:04'),
(86,102,'YCBN-ST-2026-00102',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 11:11:04','2026-11-25 11:11:04'),
(87,103,'YCBN-ST-2026-00103',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 11:11:04','2026-11-25 11:11:04'),
(88,104,'YCBN-ST-2026-00104',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 11:11:04','2026-11-25 11:11:04'),
(89,105,'YCBN-ST-2026-00105',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 11:11:04','2026-11-25 11:11:04'),
(90,106,'YCBN-ST-2026-00106',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 11:11:05','2026-11-25 11:11:05'),
(91,107,'YCBN-ST-2026-00107',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 11:11:05','2026-11-25 11:11:05'),
(92,108,'YCBN-ST-2026-00108',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 11:11:05','2026-11-25 11:11:05'),
(93,109,'YCBN-ST-2026-00109',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 11:11:05','2026-11-25 11:11:05'),
(94,110,'YCBN-ST-2026-00110',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 11:11:05','2026-11-25 11:11:05'),
(95,111,'YCBN-ST-2026-00111',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 11:11:05','2026-11-25 11:11:05'),
(96,112,'YCBN-ST-2026-00112',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:09:42','2026-11-25 12:09:42'),
(97,114,'YCBN-ST-2026-00114',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:09:59','2026-11-25 12:09:59'),
(98,115,'YCBN-ST-2026-00115',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:10:02','2026-11-25 12:10:02'),
(99,116,'YCBN-ST-2026-00116',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:10:09','2026-11-25 12:10:09'),
(100,117,'YCBN-ST-2026-00117',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:10:09','2026-11-25 12:10:09'),
(101,118,'YCBN-ST-2026-00118',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:10:09','2026-11-25 12:10:09'),
(102,119,'YCBN-ST-2026-00119',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:10:09','2026-11-25 12:10:09'),
(103,120,'YCBN-ST-2026-00120',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:10:09','2026-11-25 12:10:09'),
(104,121,'YCBN-ST-2026-00121',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:10:09','2026-11-25 12:10:09'),
(105,122,'YCBN-ST-2026-00122',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:10:09','2026-11-25 12:10:09'),
(106,123,'YCBN-ST-2026-00123',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:10:09','2026-11-25 12:10:09'),
(107,124,'YCBN-ST-2026-00124',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:10:09','2026-11-25 12:10:09'),
(108,125,'YCBN-ST-2026-00125',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:10:10','2026-11-25 12:10:10'),
(109,126,'YCBN-ST-2026-00126',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:10:10','2026-11-25 12:10:10'),
(110,127,'YCBN-ST-2026-00127',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:10:10','2026-11-25 12:10:10'),
(111,128,'YCBN-ST-2026-00128',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:10:10','2026-11-25 12:10:10'),
(112,129,'YCBN-ST-2026-00129',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:10:10','2026-11-25 12:10:10'),
(113,130,'YCBN-ST-2026-00130',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:10:10','2026-11-25 12:10:10'),
(114,131,'YCBN-ST-2026-00131',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:10:10','2026-11-25 12:10:10'),
(115,132,'YCBN-ST-2026-00132',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:10:10','2026-11-25 12:10:10'),
(116,133,'YCBN-ST-2026-00133',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:10:10','2026-11-25 12:10:10'),
(117,134,'YCBN-ST-2026-00134',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:10:10','2026-11-25 12:10:10'),
(118,135,'YCBN-ST-2026-00135',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:10:11','2026-11-25 12:10:11'),
(119,136,'YCBN-ST-2026-00136',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:45:31','2026-11-25 12:45:31'),
(120,138,'YCBN-ST-2026-00138',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:45:48','2026-11-25 12:45:48'),
(121,139,'YCBN-ST-2026-00139',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:45:51','2026-11-25 12:45:51'),
(122,140,'YCBN-ST-2026-00140',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:45:57','2026-11-25 12:45:57'),
(123,141,'YCBN-ST-2026-00141',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:45:58','2026-11-25 12:45:58'),
(124,142,'YCBN-ST-2026-00142',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:45:58','2026-11-25 12:45:58'),
(125,143,'YCBN-ST-2026-00143',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:45:58','2026-11-25 12:45:58'),
(126,144,'YCBN-ST-2026-00144',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:45:58','2026-11-25 12:45:58'),
(127,145,'YCBN-ST-2026-00145',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:45:58','2026-11-25 12:45:58'),
(128,146,'YCBN-ST-2026-00146',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:45:58','2026-11-25 12:45:58'),
(129,147,'YCBN-ST-2026-00147',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:45:58','2026-11-25 12:45:58'),
(130,148,'YCBN-ST-2026-00148',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:45:58','2026-11-25 12:45:58'),
(131,149,'YCBN-ST-2026-00149',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:45:58','2026-11-25 12:45:58'),
(132,150,'YCBN-ST-2026-00150',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:45:58','2026-11-25 12:45:58'),
(133,151,'YCBN-ST-2026-00151',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:45:59','2026-11-25 12:45:59'),
(134,152,'YCBN-ST-2026-00152',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:45:59','2026-11-25 12:45:59'),
(135,153,'YCBN-ST-2026-00153',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:45:59','2026-11-25 12:45:59'),
(136,154,'YCBN-ST-2026-00154',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:45:59','2026-11-25 12:45:59'),
(137,155,'YCBN-ST-2026-00155',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:45:59','2026-11-25 12:45:59'),
(138,156,'YCBN-ST-2026-00156',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:45:59','2026-11-25 12:45:59'),
(139,157,'YCBN-ST-2026-00157',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:45:59','2026-11-25 12:45:59'),
(140,158,'YCBN-ST-2026-00158',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:45:59','2026-11-25 12:45:59'),
(141,159,'YCBN-ST-2026-00159',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:45:59','2026-11-25 12:45:59'),
(142,160,'YCBN-ST-2026-00160',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:49:00','2026-11-25 12:49:00'),
(143,162,'YCBN-ST-2026-00162',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:49:17','2026-11-25 12:49:17'),
(144,163,'YCBN-ST-2026-00163',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:49:20','2026-11-25 12:49:20'),
(145,164,'YCBN-ST-2026-00164',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:49:26','2026-11-25 12:49:26'),
(146,165,'YCBN-ST-2026-00165',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:49:26','2026-11-25 12:49:26'),
(147,166,'YCBN-ST-2026-00166',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:49:27','2026-11-25 12:49:27'),
(148,167,'YCBN-ST-2026-00167',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:49:27','2026-11-25 12:49:27'),
(149,168,'YCBN-ST-2026-00168',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:49:27','2026-11-25 12:49:27'),
(150,169,'YCBN-ST-2026-00169',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:49:27','2026-11-25 12:49:27'),
(151,170,'YCBN-ST-2026-00170',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:49:27','2026-11-25 12:49:27'),
(152,171,'YCBN-ST-2026-00171',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:49:27','2026-11-25 12:49:27'),
(153,172,'YCBN-ST-2026-00172',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:49:27','2026-11-25 12:49:27'),
(154,173,'YCBN-ST-2026-00173',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:49:27','2026-11-25 12:49:27'),
(155,174,'YCBN-ST-2026-00174',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:49:27','2026-11-25 12:49:27'),
(156,175,'YCBN-ST-2026-00175',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:49:27','2026-11-25 12:49:27'),
(157,176,'YCBN-ST-2026-00176',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:49:28','2026-11-25 12:49:28'),
(158,177,'YCBN-ST-2026-00177',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:49:28','2026-11-25 12:49:28'),
(159,178,'YCBN-ST-2026-00178',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:49:28','2026-11-25 12:49:28'),
(160,179,'YCBN-ST-2026-00179',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:49:28','2026-11-25 12:49:28'),
(161,180,'YCBN-ST-2026-00180',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:49:28','2026-11-25 12:49:28'),
(162,181,'YCBN-ST-2026-00181',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:49:28','2026-11-25 12:49:28'),
(163,182,'YCBN-ST-2026-00182',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:49:28','2026-11-25 12:49:28'),
(164,183,'YCBN-ST-2026-00183',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 12:49:28','2026-11-25 12:49:28'),
(165,184,'YCBN-ST-2026-00184',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 13:07:35','2026-11-25 13:07:35'),
(166,186,'YCBN-ST-2026-00186',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 13:07:51','2026-11-25 13:07:51'),
(167,187,'YCBN-ST-2026-00187',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 13:07:54','2026-11-25 13:07:54'),
(168,188,'YCBN-ST-2026-00188',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 13:08:00','2026-11-25 13:08:00'),
(169,189,'YCBN-ST-2026-00189',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 13:08:00','2026-11-25 13:08:00'),
(170,190,'YCBN-ST-2026-00190',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 13:08:00','2026-11-25 13:08:00'),
(171,191,'YCBN-ST-2026-00191',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 13:08:00','2026-11-25 13:08:00'),
(172,192,'YCBN-ST-2026-00192',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 13:08:00','2026-11-25 13:08:00'),
(173,193,'YCBN-ST-2026-00193',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 13:08:00','2026-11-25 13:08:00'),
(174,194,'YCBN-ST-2026-00194',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 13:08:00','2026-11-25 13:08:00'),
(175,195,'YCBN-ST-2026-00195',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 13:08:00','2026-11-25 13:08:00'),
(176,196,'YCBN-ST-2026-00196',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 13:08:01','2026-11-25 13:08:01'),
(177,197,'YCBN-ST-2026-00197',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 13:08:01','2026-11-25 13:08:01'),
(178,198,'YCBN-ST-2026-00198',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 13:08:01','2026-11-25 13:08:01'),
(179,199,'YCBN-ST-2026-00199',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 13:08:01','2026-11-25 13:08:01'),
(180,200,'YCBN-ST-2026-00200',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 13:08:01','2026-11-25 13:08:01'),
(181,201,'YCBN-ST-2026-00201',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 13:08:01','2026-11-25 13:08:01'),
(182,202,'YCBN-ST-2026-00202',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 13:08:01','2026-11-25 13:08:01'),
(183,203,'YCBN-ST-2026-00203',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 13:08:01','2026-11-25 13:08:01'),
(184,204,'YCBN-ST-2026-00204',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 13:08:01','2026-11-25 13:08:01'),
(185,205,'YCBN-ST-2026-00205',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 13:08:01','2026-11-25 13:08:01'),
(186,206,'YCBN-ST-2026-00206',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 13:08:01','2026-11-25 13:08:01'),
(187,207,'YCBN-ST-2026-00207',NULL,NULL,NULL,'Kampala','Uganda',NULL,NULL,NULL,'Diploma',NULL,'2026-11-25 13:08:02','2026-11-25 13:08:02');
/*!40000 ALTER TABLE `student_profiles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `translations`
--

DROP TABLE IF EXISTS `translations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `translations` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `locale` varchar(20) NOT NULL,
  `key` varchar(150) NOT NULL,
  `value` text NOT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_translation` (`locale`,`key`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `translations`
--

LOCK TABLES `translations` WRITE;
/*!40000 ALTER TABLE `translations` DISABLE KEYS */;
INSERT INTO `translations` VALUES
(1,'en','nav.dashboard','Dashboard','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(2,'en','nav.messages','Messages','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(3,'en','nav.notifications','Notifications','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(4,'en','nav.profile','My profile','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(5,'en','nav.signout','Sign out','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(6,'en','common.save','Save','2026-11-25 10:14:57','2026-11-25 10:14:57');
/*!40000 ALTER TABLE `translations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int(10) unsigned NOT NULL AUTO_INCREMENT,
  `role_id` int(10) unsigned NOT NULL,
  `first_name` varchar(80) NOT NULL,
  `last_name` varchar(80) NOT NULL,
  `email` varchar(150) NOT NULL,
  `phone` varchar(30) DEFAULT NULL,
  `password_hash` varchar(255) NOT NULL,
  `avatar` varchar(255) DEFAULT NULL,
  `status` enum('active','suspended','pending') NOT NULL DEFAULT 'active',
  `language` varchar(20) NOT NULL DEFAULT 'en',
  `last_login_at` datetime DEFAULT NULL,
  `email_verified_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`),
  KEY `idx_users_role_status` (`role_id`,`status`),
  KEY `idx_users_name` (`last_name`,`first_name`),
  CONSTRAINT `fk_users_role` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=209 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES
(1,1,'Grace','Nakato','admin@ycbn.org','+256756173796','$2y$10$jsHHgjdGhusNGEosrBd97uQ1mUEiu11WNGIcvET/BPdVsXFek/I0W',NULL,'active','en','2026-11-25 10:14:57','2026-11-25 10:14:57','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(2,2,'Daniel','Kizza','operations@ycbn.org','+256760315494','$2y$10$jsHHgjdGhusNGEosrBd97uQ1mUEiu11WNGIcvET/BPdVsXFek/I0W',NULL,'active','en','2026-11-25 10:14:57','2026-11-25 10:14:57','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(3,3,'Sarah','Wanjiku','sarah.wanjiku@ycbn.org','+256756173796','$2y$10$0npaUz8WttCjhCr2/bs/.uyYuC5B1pgl3vBe4i22SxNoJOkshOByu','uploads/avatars/profile-c82f1076.png','active','en','2026-11-25 10:14:57','2026-11-25 10:14:57','2026-11-25 10:14:57','2026-11-25 13:07:37'),
(4,3,'Peter','Mugisha','peter.mugisha@ycbn.org','+256700200004','$2y$10$0npaUz8WttCjhCr2/bs/.uyYuC5B1pgl3vBe4i22SxNoJOkshOByu',NULL,'active','en','2026-11-25 10:14:57','2026-11-25 10:14:57','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(5,3,'Aisha','Ninsiima','aisha.ninsiima@ycbn.org','+256700200005','$2y$10$0npaUz8WttCjhCr2/bs/.uyYuC5B1pgl3vBe4i22SxNoJOkshOByu',NULL,'active','en','2026-11-25 10:14:57','2026-11-25 10:14:57','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(6,4,'Brian','Okello','brian.okello@ycbn.org','+256700300006','$2y$10$o.vCBy.4MZjBLcQLTpKYFurGWZes1r/qrHvtSA2GlKkk37yfLB2Qa',NULL,'active','en','2026-11-25 10:14:57','2026-11-25 10:14:57','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(7,4,'Ruth','Achieng','ruth.achieng@ycbn.org','+256700300007','$2y$10$o.vCBy.4MZjBLcQLTpKYFurGWZes1r/qrHvtSA2GlKkk37yfLB2Qa',NULL,'active','en','2026-11-25 10:14:57','2026-11-25 10:14:57','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(8,4,'Emmanuel','Tumusiime','emmanuel.t@ycbn.org','+256700300008','$2y$10$o.vCBy.4MZjBLcQLTpKYFurGWZes1r/qrHvtSA2GlKkk37yfLB2Qa',NULL,'active','en','2026-11-25 10:14:57','2026-11-25 10:14:57','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(9,4,'Faith','Nakimuli','faith.nakimuli@ycbn.org','+256700300009','$2y$10$o.vCBy.4MZjBLcQLTpKYFurGWZes1r/qrHvtSA2GlKkk37yfLB2Qa',NULL,'active','en','2026-11-25 10:14:57','2026-11-25 10:14:57','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(10,4,'David','Ssempa','david.ssempa@ycbn.org','+256700300010','$2y$10$o.vCBy.4MZjBLcQLTpKYFurGWZes1r/qrHvtSA2GlKkk37yfLB2Qa',NULL,'active','en','2026-11-25 10:14:57','2026-11-25 10:14:57','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(11,4,'Joyce','Alupo','joyce.alupo@ycbn.org','+256700300011','$2y$10$o.vCBy.4MZjBLcQLTpKYFurGWZes1r/qrHvtSA2GlKkk37yfLB2Qa',NULL,'active','en','2026-11-25 10:14:57','2026-11-25 10:14:57','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(12,4,'Patrick','Mwesigwa','patrick.m@ycbn.org','+256700300012','$2y$10$o.vCBy.4MZjBLcQLTpKYFurGWZes1r/qrHvtSA2GlKkk37yfLB2Qa',NULL,'active','en','2026-11-25 10:14:57','2026-11-25 10:14:57','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(13,4,'Lydia','Kabuye','lydia.kabuye@ycbn.org','+256700300013','$2y$10$o.vCBy.4MZjBLcQLTpKYFurGWZes1r/qrHvtSA2GlKkk37yfLB2Qa',NULL,'active','en','2026-11-25 10:14:57','2026-11-25 10:14:57','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(14,4,'Moses','Byaruhanga','moses.byaruhanga@ycbn.org','+256700300014','$2y$10$o.vCBy.4MZjBLcQLTpKYFurGWZes1r/qrHvtSA2GlKkk37yfLB2Qa',NULL,'active','en','2026-11-25 10:14:57','2026-11-25 10:14:57','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(15,4,'Rebecca','Aanyu','rebecca.aanyu@ycbn.org','+256700300015','$2y$10$o.vCBy.4MZjBLcQLTpKYFurGWZes1r/qrHvtSA2GlKkk37yfLB2Qa',NULL,'active','en','2026-11-25 10:14:57','2026-11-25 10:14:57','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(16,4,'Isaac','Mutebi','isaac.mutebi@ycbn.org','+256700300016','$2y$10$o.vCBy.4MZjBLcQLTpKYFurGWZes1r/qrHvtSA2GlKkk37yfLB2Qa',NULL,'active','en','2026-11-25 10:14:57','2026-11-25 10:14:57','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(17,4,'Judith','Kemigisa','judith.kemigisa@ycbn.org','+256700300017','$2y$10$o.vCBy.4MZjBLcQLTpKYFurGWZes1r/qrHvtSA2GlKkk37yfLB2Qa',NULL,'active','en','2026-11-25 10:14:57','2026-11-25 10:14:57','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(18,4,'Brian','Mugisha','brian.mugisha@ycbn.org','+256700300018','$2y$10$o.vCBy.4MZjBLcQLTpKYFurGWZes1r/qrHvtSA2GlKkk37yfLB2Qa',NULL,'active','en','2026-11-25 10:14:57','2026-11-25 10:14:57','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(19,4,'Doreen','Nakato','doreen.nakato@ycbn.org','+256700300019','$2y$10$o.vCBy.4MZjBLcQLTpKYFurGWZes1r/qrHvtSA2GlKkk37yfLB2Qa',NULL,'active','en','2026-11-25 10:14:57','2026-11-25 10:14:57','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(20,4,'Samuel','Okwir','samuel.okwir@ycbn.org','+256700300020','$2y$10$o.vCBy.4MZjBLcQLTpKYFurGWZes1r/qrHvtSA2GlKkk37yfLB2Qa',NULL,'active','en','2026-11-25 10:14:57','2026-11-25 10:14:57','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(21,4,'Alice','Atim','alice.atim@ycbn.org','+256700300021','$2y$10$o.vCBy.4MZjBLcQLTpKYFurGWZes1r/qrHvtSA2GlKkk37yfLB2Qa',NULL,'active','en','2026-11-25 10:14:57','2026-11-25 10:14:57','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(22,4,'Robert','Ssekitoleko','robert.ssekitoleko@ycbn.org','+256700300022','$2y$10$o.vCBy.4MZjBLcQLTpKYFurGWZes1r/qrHvtSA2GlKkk37yfLB2Qa',NULL,'active','en','2026-11-25 10:14:57','2026-11-25 10:14:57','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(23,4,'Sarah','Nabirye','sarah.nabirye@ycbn.org','+256700300023','$2y$10$o.vCBy.4MZjBLcQLTpKYFurGWZes1r/qrHvtSA2GlKkk37yfLB2Qa',NULL,'active','en','2026-11-25 10:14:57','2026-11-25 10:14:57','2026-11-25 10:14:57','2026-11-25 10:14:57'),
(24,4,'Test','Learner-1ad88f','test.student.1ad88f@example.com','+256700999999','$2y$10$AkXDFbdFG9.UKruj6PvYwuVTCptpONcgBrecBlCRmC.24VJc4u3qW',NULL,'active','en',NULL,'2026-11-25 10:14:59','2026-11-25 10:14:59','2026-11-25 10:14:59'),
(26,4,'Admission','Tester','admission.test.1795590911@example.com','+256700999999','$2y$10$PqtmlpFlxaiGhtHrl.DxX.EXFv1rnDf8GeVU9qoBTXosIHxWs5B6a',NULL,'active','en',NULL,'2026-11-25 10:15:11','2026-11-25 10:15:11','2026-11-25 10:15:11'),
(27,4,'Access','Tester-65103e24','access.test.65103e24@example.com','+256700444555','$2y$10$ys33cAj.1m4.l3o8z0X9huajFE5isu2XAP2pneoNQ0UEwKoABHxZK',NULL,'active','en',NULL,'2026-11-25 10:15:14','2026-11-25 10:15:14','2026-11-25 10:15:16'),
(28,4,'Concurrent','Student','concurrent.student.9d0c3cb2.2@example.com','+256700000999','$2y$10$dc9HoSLvkvD1HJCXqMUY6OLYESNR9hBFEdj/y3MWF1cWPeiQ2ud8S',NULL,'active','en',NULL,'2026-11-25 10:15:19','2026-11-25 10:15:19','2026-11-25 10:15:19'),
(29,4,'Concurrent','Student','concurrent.student.9d0c3cb2.10@example.com','+256700000999','$2y$10$E/ERc0W9ywGOMmhe32eEFeQa2cRDkyiC/idHygnULFYH1n062bmp6',NULL,'active','en',NULL,'2026-11-25 10:15:20','2026-11-25 10:15:20','2026-11-25 10:15:20'),
(30,4,'Concurrent','Student','concurrent.student.9d0c3cb2.4@example.com','+256700000999','$2y$10$8UMexL6IanEVyLKDCCW2POSrVi0iU/sbESiAqLcx66p1IXSY1PbMK',NULL,'active','en',NULL,'2026-11-25 10:15:20','2026-11-25 10:15:20','2026-11-25 10:15:20'),
(31,4,'Concurrent','Student','concurrent.student.9d0c3cb2.17@example.com','+256700000999','$2y$10$18XxrkigZ/sFrztfMNSN.OZ6yEyLaEBR.sIzAojRnAxgKObrPSUfu',NULL,'active','en',NULL,'2026-11-25 10:15:20','2026-11-25 10:15:20','2026-11-25 10:15:20'),
(32,4,'Concurrent','Student','concurrent.student.9d0c3cb2.0@example.com','+256700000999','$2y$10$nQSgOdLlEpIZHNy/CPSJVu8whuZ1f4.yfFl1icc3AhU.cVTZM4rji',NULL,'active','en',NULL,'2026-11-25 10:15:20','2026-11-25 10:15:20','2026-11-25 10:15:20'),
(33,4,'Concurrent','Student','concurrent.student.9d0c3cb2.3@example.com','+256700000999','$2y$10$mPfyiWhsmYi7yt4lISGef.l4FUhAtRr2J3Vy1Qbo3owRnhoduFvcS',NULL,'active','en',NULL,'2026-11-25 10:15:20','2026-11-25 10:15:20','2026-11-25 10:15:20'),
(34,4,'Concurrent','Student','concurrent.student.9d0c3cb2.11@example.com','+256700000999','$2y$10$tVfecnja5xJb8f6SoHWH6.G8hff.Su7nuUJw24SNQOd20kJbCtrpy',NULL,'active','en',NULL,'2026-11-25 10:15:20','2026-11-25 10:15:20','2026-11-25 10:15:20'),
(35,4,'Concurrent','Student','concurrent.student.9d0c3cb2.7@example.com','+256700000999','$2y$10$X05WCjeFDM.nslHD0cESbuVx71cPcQO2.BWCo/RDXnw1abaPeodmK',NULL,'active','en',NULL,'2026-11-25 10:15:20','2026-11-25 10:15:20','2026-11-25 10:15:20'),
(36,4,'Concurrent','Student','concurrent.student.9d0c3cb2.14@example.com','+256700000999','$2y$10$jSaSM.5v2vmWqQrt37jd0edI/1zrZF3BbUiMaCbXxBRma4DRp8D36',NULL,'active','en',NULL,'2026-11-25 10:15:20','2026-11-25 10:15:20','2026-11-25 10:15:20'),
(37,4,'Concurrent','Student','concurrent.student.9d0c3cb2.5@example.com','+256700000999','$2y$10$v5skuJlKfhuCtwNtngPfc.y5YHVmBA4vlo/1c/6nSvNUJlYwN9eA6',NULL,'active','en',NULL,'2026-11-25 10:15:20','2026-11-25 10:15:20','2026-11-25 10:15:20'),
(38,4,'Concurrent','Student','concurrent.student.9d0c3cb2.12@example.com','+256700000999','$2y$10$z7JKWe2MkpHVAbv6bgiMQ.Gd1/WOkDrbShBSMz2QoVaNeM2BSu8LS',NULL,'active','en',NULL,'2026-11-25 10:15:21','2026-11-25 10:15:21','2026-11-25 10:15:21'),
(39,4,'Concurrent','Student','concurrent.student.9d0c3cb2.1@example.com','+256700000999','$2y$10$YfgV5r9qnMMP.Z0HzA/XpuBz1CArZxlROuebZjRWHU.K/6dhQHsaG',NULL,'active','en',NULL,'2026-11-25 10:15:21','2026-11-25 10:15:21','2026-11-25 10:15:21'),
(40,4,'Concurrent','Student','concurrent.student.9d0c3cb2.9@example.com','+256700000999','$2y$10$2TSBw4r8BCLPTY0dMzXjb.1dDWPLQT61kPrCdy0CrSHW7rFSpEmgq',NULL,'active','en',NULL,'2026-11-25 10:15:21','2026-11-25 10:15:21','2026-11-25 10:15:21'),
(41,4,'Concurrent','Student','concurrent.student.9d0c3cb2.6@example.com','+256700000999','$2y$10$UQYr0RosHRILsHW7.E7INeQzNs0TO6ZnaK5oUvgo2qo9euqZri2By',NULL,'active','en',NULL,'2026-11-25 10:15:21','2026-11-25 10:15:21','2026-11-25 10:15:21'),
(42,4,'Concurrent','Student','concurrent.student.9d0c3cb2.16@example.com','+256700000999','$2y$10$x9E7eNHvCPnD9Zsz17wLBOC3eNJn6YEigehRU6SHHo5Es7pFHPxQ6',NULL,'active','en',NULL,'2026-11-25 10:15:21','2026-11-25 10:15:21','2026-11-25 10:15:21'),
(43,4,'Concurrent','Student','concurrent.student.9d0c3cb2.13@example.com','+256700000999','$2y$10$.G2EFBXazRNju34fcKhWHOgvhK6BsDnhnnDAVcl9Qid/Cpdi1ttqm',NULL,'active','en',NULL,'2026-11-25 10:15:21','2026-11-25 10:15:21','2026-11-25 10:15:21'),
(44,4,'Concurrent','Student','concurrent.student.9d0c3cb2.15@example.com','+256700000999','$2y$10$doidPrU21oeptTtdGczyb.DwK/JClwnQc5T.mUMBaLdxUTFqxN48C',NULL,'active','en',NULL,'2026-11-25 10:15:21','2026-11-25 10:15:21','2026-11-25 10:15:21'),
(45,4,'Concurrent','Student','concurrent.student.9d0c3cb2.8@example.com','+256700000999','$2y$10$oC4dy7.otI8gqZmlLd/mIOq1lQA7Y68dwwIrle59I.Y6erGBZP25y',NULL,'active','en',NULL,'2026-11-25 10:15:21','2026-11-25 10:15:21','2026-11-25 10:15:21'),
(46,4,'Concurrent','Student','concurrent.student.9d0c3cb2.18@example.com','+256700000999','$2y$10$2emOnfxdYsLN7bZziU8ie.6QdLwZkblBGw6teyyGFalexFc1ZvXYC',NULL,'active','en',NULL,'2026-11-25 10:15:21','2026-11-25 10:15:21','2026-11-25 10:15:21'),
(47,4,'Concurrent','Student','concurrent.student.9d0c3cb2.19@example.com','+256700000999','$2y$10$TyLtE5.M2w/V7B/Zfx6En.F7GLho03RvcfuIPfgoYq2JRhhR4JC/q',NULL,'active','en',NULL,'2026-11-25 10:15:22','2026-11-25 10:15:22','2026-11-25 10:15:22'),
(48,4,'Test','Learner-582f0e','test.student.582f0e@example.com','+256700999999','$2y$10$gHF0TATjDn1hdUZmoB.hzuVXKz19y0q6oLMo0/d5wibw1yhLwKgDe',NULL,'active','en',NULL,'2026-11-25 10:23:20','2026-11-25 10:23:20','2026-11-25 10:23:20'),
(50,4,'Test','Learner-ac2753','test.student.ac2753@example.com','+256700999999','$2y$10$X/JCdLCzfQj1glycyc/T7eT/b0SVJhapRoolRWFsppGgpLoCq660q',NULL,'active','en',NULL,'2026-11-25 10:30:45','2026-11-25 10:30:45','2026-11-25 10:30:45'),
(52,4,'Test','Learner-d27489','test.student.d27489@example.com','+256700999999','$2y$10$Ra/Is.iN5/Y1TVD/.qXopuu01lvM//uxREugGhP7GGGi4fv4qllVu',NULL,'active','en',NULL,'2026-11-25 10:46:12','2026-11-25 10:46:12','2026-11-25 10:46:12'),
(54,4,'Test','Learner-ffaed6','test.student.ffaed6@example.com','+256700999999','$2y$10$n6qRoR.MIFf0f1dZ9SUN7.c32Fh6xE18uuCsfybMoZJZDnLPqKPqO',NULL,'active','en',NULL,'2026-11-25 10:51:44','2026-11-25 10:51:44','2026-11-25 10:51:44'),
(56,4,'Test','Learner-e574b0','test.student.e574b0@example.com','+256700999999','$2y$10$VVWT7m3.SVUr8EHqBjZpCOhfz9TleaWGq.jwnVGsbFkaTd.fhOGDa',NULL,'active','en',NULL,'2026-11-25 11:02:26','2026-11-25 11:02:26','2026-11-25 11:02:26'),
(58,4,'Admission','Tester','admission.test.1795593762@example.com','+256700999999','$2y$10$mgx0ArPaS/hO4O/W.hWbYOfKj5VSbMdg1KXcq77k99iworSE6fmi2',NULL,'active','en',NULL,'2026-11-25 11:02:42','2026-11-25 11:02:42','2026-11-25 11:02:42'),
(59,4,'Access','Tester-5284d4aa','access.test.5284d4aa@example.com','+256700444555','$2y$10$ZgT9dFsdMnlGtKVrAP0hNe3EenWVX1VqDdkOWUSI8Dwa.CPg/jhC6',NULL,'active','en',NULL,'2026-11-25 11:02:45','2026-11-25 11:02:45','2026-11-25 11:02:48'),
(60,4,'Concurrent','Student','concurrent.student.214cef61.6@example.com','+256700000999','$2y$10$IBpnP7Kge9B4/ovOLMsgoOwllsFCuh0pJaG4Ll8v/oeylt1DWoQku',NULL,'active','en',NULL,'2026-11-25 11:02:51','2026-11-25 11:02:51','2026-11-25 11:02:51'),
(61,4,'Concurrent','Student','concurrent.student.214cef61.4@example.com','+256700000999','$2y$10$30YbCajfOj39F7Ef3IhOde4Kt02LoVT7jqqV0gNsr60gt5wxFpWCm',NULL,'active','en',NULL,'2026-11-25 11:02:51','2026-11-25 11:02:51','2026-11-25 11:02:51'),
(62,4,'Concurrent','Student','concurrent.student.214cef61.11@example.com','+256700000999','$2y$10$EkAEwTd6joJo4fzNKaHmtu7r61EY0R73qLjWeEzm4ukq1FC.fOjai',NULL,'active','en',NULL,'2026-11-25 11:02:51','2026-11-25 11:02:51','2026-11-25 11:02:51'),
(63,4,'Concurrent','Student','concurrent.student.214cef61.9@example.com','+256700000999','$2y$10$iOt.YgXtgMunKzpWYmes0O6LYOytNvAiQLA2lCA.KIVTFe8GpgkDe',NULL,'active','en',NULL,'2026-11-25 11:02:51','2026-11-25 11:02:51','2026-11-25 11:02:51'),
(64,4,'Concurrent','Student','concurrent.student.214cef61.10@example.com','+256700000999','$2y$10$r.obAVgdA5FDzCwOvMy3PO3dcj8qp/dL838XBnn7PPkkvNyuV9DCO',NULL,'active','en',NULL,'2026-11-25 11:02:51','2026-11-25 11:02:51','2026-11-25 11:02:51'),
(65,4,'Concurrent','Student','concurrent.student.214cef61.7@example.com','+256700000999','$2y$10$HhifclGVhJ3ZBkQ4X1muMujkbPFXm9zv/sDQvTbw0DBaFG28tBiD.',NULL,'active','en',NULL,'2026-11-25 11:02:51','2026-11-25 11:02:51','2026-11-25 11:02:51'),
(66,4,'Concurrent','Student','concurrent.student.214cef61.0@example.com','+256700000999','$2y$10$MdWNfZVaKaAqQgZXn0x2B.GejYt7s/rAdSshG6BLTwviNRLG2oeBm',NULL,'active','en',NULL,'2026-11-25 11:02:52','2026-11-25 11:02:52','2026-11-25 11:02:52'),
(67,4,'Concurrent','Student','concurrent.student.214cef61.12@example.com','+256700000999','$2y$10$DmUWBPFoo8WE.Vne3vGLR.Ysqof2qQxTL3GP1vXMm5lka8YZEXOBu',NULL,'active','en',NULL,'2026-11-25 11:02:52','2026-11-25 11:02:52','2026-11-25 11:02:52'),
(68,4,'Concurrent','Student','concurrent.student.214cef61.3@example.com','+256700000999','$2y$10$n787Fa86kn9DLjZI4y03uuI9J1w6Sk9qRZmJud6JQVD74JSx6m3Zm',NULL,'active','en',NULL,'2026-11-25 11:02:52','2026-11-25 11:02:52','2026-11-25 11:02:52'),
(69,4,'Concurrent','Student','concurrent.student.214cef61.1@example.com','+256700000999','$2y$10$o415DfSEPfyVbCvE7b1udOpQcVKNg06esbLwICj7owXPEmog0c1tq',NULL,'active','en',NULL,'2026-11-25 11:02:52','2026-11-25 11:02:52','2026-11-25 11:02:52'),
(70,4,'Concurrent','Student','concurrent.student.214cef61.8@example.com','+256700000999','$2y$10$G8Hz9voT0KR0azePJOEijuqaywAen7J8EM23La9LkEtxEmwVeScTW',NULL,'active','en',NULL,'2026-11-25 11:02:52','2026-11-25 11:02:52','2026-11-25 11:02:52'),
(71,4,'Concurrent','Student','concurrent.student.214cef61.2@example.com','+256700000999','$2y$10$X1Y3qKcFyRLM6YlvMl7H9ugn.scUULxbjwKp1bckViHsaM9w2YnHu',NULL,'active','en',NULL,'2026-11-25 11:02:52','2026-11-25 11:02:52','2026-11-25 11:02:52'),
(72,4,'Concurrent','Student','concurrent.student.214cef61.5@example.com','+256700000999','$2y$10$h5QYjtHIOrNGjKLtOobs5./j3iIv8IwBTUk4G9qSvp7OKVvFAwOHq',NULL,'active','en',NULL,'2026-11-25 11:02:52','2026-11-25 11:02:52','2026-11-25 11:02:52'),
(73,4,'Concurrent','Student','concurrent.student.214cef61.14@example.com','+256700000999','$2y$10$DdhrhF9nFv8q2ZAM.TjWlOkgWGp5trYjAooT0ce5dHglsnxTw5fzK',NULL,'active','en',NULL,'2026-11-25 11:02:52','2026-11-25 11:02:52','2026-11-25 11:02:52'),
(74,4,'Concurrent','Student','concurrent.student.214cef61.13@example.com','+256700000999','$2y$10$wEiCZEe9TM0zJvEfZ1fRD.BahpjHocE9DnS4x5vxSg2psgl25BU0S',NULL,'active','en',NULL,'2026-11-25 11:02:52','2026-11-25 11:02:52','2026-11-25 11:02:52'),
(75,4,'Concurrent','Student','concurrent.student.214cef61.16@example.com','+256700000999','$2y$10$UL0oZL7l1N/fOaprPVXylO62QzwT/uvU7o5sxkOVuivuyTJdhvAIq',NULL,'active','en',NULL,'2026-11-25 11:02:53','2026-11-25 11:02:53','2026-11-25 11:02:53'),
(76,4,'Concurrent','Student','concurrent.student.214cef61.17@example.com','+256700000999','$2y$10$5DrrLnhX.FlEDivzYcwQf.wTeh9B7kDq5GHUo8O6zkEP3agtc8P0K',NULL,'active','en',NULL,'2026-11-25 11:02:53','2026-11-25 11:02:53','2026-11-25 11:02:53'),
(77,4,'Concurrent','Student','concurrent.student.214cef61.15@example.com','+256700000999','$2y$10$DgjCg/GyEV6QSahLccYJ/umGE/dB5.HfHg6BW/Lpu3XBQ6S2KX7VG',NULL,'active','en',NULL,'2026-11-25 11:02:53','2026-11-25 11:02:53','2026-11-25 11:02:53'),
(78,4,'Concurrent','Student','concurrent.student.214cef61.18@example.com','+256700000999','$2y$10$87kRlujz15KTF.g.Z58hSuoToqV1rgTNqt.2JuKpz9xUZQeAL4p/u',NULL,'active','en',NULL,'2026-11-25 11:02:53','2026-11-25 11:02:53','2026-11-25 11:02:53'),
(79,4,'Concurrent','Student','concurrent.student.214cef61.19@example.com','+256700000999','$2y$10$HeUpU2nYXtnRq8ZGvLflkO1RNv/UlsSuyTYya7u/tWUDvGWelMpw2',NULL,'active','en',NULL,'2026-11-25 11:02:53','2026-11-25 11:02:53','2026-11-25 11:02:53'),
(80,4,'Test','Learner-32297e','test.student.32297e@example.com','+256700999999','$2y$10$UZ0aaI8MIKgvrrAcFpMsh.JAgWU6Bt9y0KzRy.uqjwgTorfBy72bC',NULL,'active','en',NULL,'2026-11-25 11:04:42','2026-11-25 11:04:42','2026-11-25 11:04:42'),
(82,4,'Test','Learner-5b2162','test.student.5b2162@example.com','+256700999999','$2y$10$qtXE9XEtd3Von54DzMYe6.Ot5OINrApIDwJxLKx1E4DWgGgoaCrOm',NULL,'active','en',NULL,'2026-11-25 11:07:44','2026-11-25 11:07:44','2026-11-25 11:07:44'),
(84,4,'Test','Learner-48b31a','test.student.48b31a@example.com','+256700999999','$2y$10$APPDRoo6rkGJ3Ai/iyRr7.hFem.cKxXRAaHtYC2ciT9rPgZ7aYzfK',NULL,'active','en',NULL,'2026-11-25 11:08:30','2026-11-25 11:08:30','2026-11-25 11:08:30'),
(86,4,'Test','Learner-60e5b0','test.student.60e5b0@example.com','+256700999999','$2y$10$oNkYp6eNd9pLlZ1qAAIWte20kLgzPnKMxkskIST4briKCAjm6nfMC',NULL,'active','en',NULL,'2026-11-25 11:09:45','2026-11-25 11:09:45','2026-11-25 11:09:45'),
(88,4,'Test','Learner-b63c01','test.student.b63c01@example.com','+256700999999','$2y$10$nLFc4QlkAsWzvQ0a2TdmWOSdqXRsQtHRD1m.PWANb.07UIPHKFoCS',NULL,'active','en',NULL,'2026-11-25 11:10:38','2026-11-25 11:10:38','2026-11-25 11:10:38'),
(90,4,'Admission','Tester','admission.test.1795594254@example.com','+256700999999','$2y$10$02FpYHUaRlE1/WDhwnL0Ku0fTRBlFq5NRPMr9dgoEGIeUb1f0wZM6',NULL,'active','en',NULL,'2026-11-25 11:10:54','2026-11-25 11:10:54','2026-11-25 11:10:54'),
(91,4,'Access','Tester-17f3d1c5','access.test.17f3d1c5@example.com','+256700444555','$2y$10$24Bov8z7KZwZTvL64qbw7.VRGPodrWSP0Npbub8bzkj4DU24WrDKC',NULL,'active','en',NULL,'2026-11-25 11:10:57','2026-11-25 11:10:57','2026-11-25 11:11:00'),
(92,4,'Concurrent','Student','concurrent.student.ddb7eedc.9@example.com','+256700000999','$2y$10$dxeFQEEesQdlveh4zgJxQO4icTOFx9Xr17wW9kJwcaGnNpIHxDIWm',NULL,'active','en',NULL,'2026-11-25 11:11:03','2026-11-25 11:11:03','2026-11-25 11:11:03'),
(93,4,'Concurrent','Student','concurrent.student.ddb7eedc.3@example.com','+256700000999','$2y$10$9MUkqenLrdZG39RXd3rnLeyxyqJn604TWq8nU4hKlmdabcx0ddvNi',NULL,'active','en',NULL,'2026-11-25 11:11:03','2026-11-25 11:11:03','2026-11-25 11:11:03'),
(94,4,'Concurrent','Student','concurrent.student.ddb7eedc.14@example.com','+256700000999','$2y$10$mQBNXT/sIkJPIDeSMdjXd.4WceGrsbrB8Mbls2y8hyLVHrsIa1QZG',NULL,'active','en',NULL,'2026-11-25 11:11:03','2026-11-25 11:11:03','2026-11-25 11:11:03'),
(95,4,'Concurrent','Student','concurrent.student.ddb7eedc.19@example.com','+256700000999','$2y$10$tCY3sPp21YmXTtOjaZq5.uHkV/XrqtkkQsSXjuXsTgk65Tpy9eq32',NULL,'active','en',NULL,'2026-11-25 11:11:03','2026-11-25 11:11:03','2026-11-25 11:11:03'),
(96,4,'Concurrent','Student','concurrent.student.ddb7eedc.6@example.com','+256700000999','$2y$10$Y3FsDM9YqNZjQAa1MbgM0e6YWRkCWgotZOcklZf1t8JIex7IJUfoa',NULL,'active','en',NULL,'2026-11-25 11:11:03','2026-11-25 11:11:03','2026-11-25 11:11:03'),
(97,4,'Concurrent','Student','concurrent.student.ddb7eedc.15@example.com','+256700000999','$2y$10$dznzSC/CxNhJzuCCkVeCD.KHSQlBU/EfYH.Aind7B1w3aouYzXeEi',NULL,'active','en',NULL,'2026-11-25 11:11:04','2026-11-25 11:11:04','2026-11-25 11:11:04'),
(98,4,'Concurrent','Student','concurrent.student.ddb7eedc.2@example.com','+256700000999','$2y$10$A/j9BsTf8XZi9/VxSU5MkugqPRPXqkPgnX3HZ5k0/3ctl9rGewDwy',NULL,'active','en',NULL,'2026-11-25 11:11:04','2026-11-25 11:11:04','2026-11-25 11:11:04'),
(99,4,'Concurrent','Student','concurrent.student.ddb7eedc.1@example.com','+256700000999','$2y$10$MA.pCU5HxFPHHJYBK7CuPu057ywKOxBJNSBPq8SIkisLCaz.N.1sq',NULL,'active','en',NULL,'2026-11-25 11:11:04','2026-11-25 11:11:04','2026-11-25 11:11:04'),
(100,4,'Concurrent','Student','concurrent.student.ddb7eedc.8@example.com','+256700000999','$2y$10$SCn1IDynaIf8tPcDVXYuf.2yLUy2raVwHDMovK0yyEdvh7FZJBaKO',NULL,'active','en',NULL,'2026-11-25 11:11:04','2026-11-25 11:11:04','2026-11-25 11:11:04'),
(101,4,'Concurrent','Student','concurrent.student.ddb7eedc.17@example.com','+256700000999','$2y$10$Pd3tAcHWMoM3q2vai0zSZeg50ZEWEfTMzlvi/B.MBVdAPYaCPDpDa',NULL,'active','en',NULL,'2026-11-25 11:11:04','2026-11-25 11:11:04','2026-11-25 11:11:04'),
(102,4,'Concurrent','Student','concurrent.student.ddb7eedc.7@example.com','+256700000999','$2y$10$Vn5iwJxsmdMGMdTVFi0QuOFt32mrHvyA6DydKJ2PM/2phdaBx1EhG',NULL,'active','en',NULL,'2026-11-25 11:11:04','2026-11-25 11:11:04','2026-11-25 11:11:04'),
(103,4,'Concurrent','Student','concurrent.student.ddb7eedc.11@example.com','+256700000999','$2y$10$0GJ/2PAOXcgusoS0xYKX0Ol1vmWkDOQ8pTIt6a0EqQDp.fmgUXppi',NULL,'active','en',NULL,'2026-11-25 11:11:04','2026-11-25 11:11:04','2026-11-25 11:11:04'),
(104,4,'Concurrent','Student','concurrent.student.ddb7eedc.13@example.com','+256700000999','$2y$10$8zjuL8NEv/We3YDJwXi3f.au3qygmn2yzhBKIbMaXhJtH6/3QRU0m',NULL,'active','en',NULL,'2026-11-25 11:11:04','2026-11-25 11:11:04','2026-11-25 11:11:04'),
(105,4,'Concurrent','Student','concurrent.student.ddb7eedc.16@example.com','+256700000999','$2y$10$F.Gl8jmcHPHDdrd07ZDvpORXDBceYx2Ss2ZmTXSfZHXvLoUxsRXNm',NULL,'active','en',NULL,'2026-11-25 11:11:04','2026-11-25 11:11:04','2026-11-25 11:11:04'),
(106,4,'Concurrent','Student','concurrent.student.ddb7eedc.4@example.com','+256700000999','$2y$10$Dp1m38jjiyKFXGttuAeh3.slqyI/9zQp1LMGLxhx2LyTGxPVQAEjm',NULL,'active','en',NULL,'2026-11-25 11:11:05','2026-11-25 11:11:05','2026-11-25 11:11:05'),
(107,4,'Concurrent','Student','concurrent.student.ddb7eedc.18@example.com','+256700000999','$2y$10$McVCoxLX3NGlINts7IOiqOfTXUZtZlauD3tIYUbYgdo9RH31lS5r2',NULL,'active','en',NULL,'2026-11-25 11:11:05','2026-11-25 11:11:05','2026-11-25 11:11:05'),
(108,4,'Concurrent','Student','concurrent.student.ddb7eedc.5@example.com','+256700000999','$2y$10$qa/wL/Exo/LR7X.7Yw9kQOAFN3B7R4w31mUkG8LltD5esdKH3xXEa',NULL,'active','en',NULL,'2026-11-25 11:11:05','2026-11-25 11:11:05','2026-11-25 11:11:05'),
(109,4,'Concurrent','Student','concurrent.student.ddb7eedc.0@example.com','+256700000999','$2y$10$TuFqU4UPe.VEeD2uwuXn/OPZTIhJR8MO/S6eGbQ06a.DeNzZPWaD.',NULL,'active','en',NULL,'2026-11-25 11:11:05','2026-11-25 11:11:05','2026-11-25 11:11:05'),
(110,4,'Concurrent','Student','concurrent.student.ddb7eedc.12@example.com','+256700000999','$2y$10$KKXiy8bQxSPzB8sSaZRI2uQYFlBsNEULwV8SqQTJCqHXDGQ.jN1ei',NULL,'active','en',NULL,'2026-11-25 11:11:05','2026-11-25 11:11:05','2026-11-25 11:11:05'),
(111,4,'Concurrent','Student','concurrent.student.ddb7eedc.10@example.com','+256700000999','$2y$10$4VrWZfkPQbz12HUWRlPybOvH/WBxyClQF0er28MKxUTFSj85/h976',NULL,'active','en',NULL,'2026-11-25 11:11:05','2026-11-25 11:11:05','2026-11-25 11:11:05'),
(112,4,'Test','Learner-53e384','test.student.53e384@example.com','+256700999999','$2y$10$4Vg8lhVME0TGN9phP06T4ONzNGi5cJOCnowsZJOkXmddm/XjlrTGe',NULL,'active','en',NULL,'2026-11-25 12:09:42','2026-11-25 12:09:42','2026-11-25 12:09:42'),
(114,4,'Admission','Tester','admission.test.1795597799@example.com','+256700999999','$2y$10$jlpjxRXZVHTC4EjyF41Ehuj8UzjCM.PBXwqJ2s5m8h1tKDVaTN0d6',NULL,'active','en',NULL,'2026-11-25 12:09:59','2026-11-25 12:09:59','2026-11-25 12:09:59'),
(115,4,'Access','Tester-b54fefe1','access.test.b54fefe1@example.com','+256700444555','$2y$10$wIMT22g4CSgJEg1mkUDWs.URT53JqIfns0/50v0x15IKd2uUaQnvG',NULL,'active','en',NULL,'2026-11-25 12:10:02','2026-11-25 12:10:02','2026-11-25 12:10:05'),
(116,4,'Concurrent','Student','concurrent.student.d77c9cca.11@example.com','+256700000999','$2y$10$hnycWw/5gbo05sjoFvBzM.en8iW4JFaHOORZshGk8eL1Y8E9JTYkW',NULL,'active','en',NULL,'2026-11-25 12:10:09','2026-11-25 12:10:09','2026-11-25 12:10:09'),
(117,4,'Concurrent','Student','concurrent.student.d77c9cca.6@example.com','+256700000999','$2y$10$R3cZu01PmhRQUIvq2fxn/eV6tfFi49fXtcFm6oso8/LN7hQQcFdAm',NULL,'active','en',NULL,'2026-11-25 12:10:09','2026-11-25 12:10:09','2026-11-25 12:10:09'),
(118,4,'Concurrent','Student','concurrent.student.d77c9cca.7@example.com','+256700000999','$2y$10$SaWlrs6bhBtn2SRPqDLTfeRb78rkjyw1YUsuT83HQJ31xnRjJcwta',NULL,'active','en',NULL,'2026-11-25 12:10:09','2026-11-25 12:10:09','2026-11-25 12:10:09'),
(119,4,'Concurrent','Student','concurrent.student.d77c9cca.13@example.com','+256700000999','$2y$10$0iQ8YV9DUrS6W8clfapcCeOCyxfYYILIUQ9C9tgtpTX9etndzJTye',NULL,'active','en',NULL,'2026-11-25 12:10:09','2026-11-25 12:10:09','2026-11-25 12:10:09'),
(120,4,'Concurrent','Student','concurrent.student.d77c9cca.5@example.com','+256700000999','$2y$10$b85deRSDRUIeOT1A.mhxiO5wrdG1G8Or./bJLF.3RAVL.WipKy9oG',NULL,'active','en',NULL,'2026-11-25 12:10:09','2026-11-25 12:10:09','2026-11-25 12:10:09'),
(121,4,'Concurrent','Student','concurrent.student.d77c9cca.8@example.com','+256700000999','$2y$10$2Qvp8KOklZ2/Gan/Lk5oaum3GyL0WLrRM7VbTlUDefnaUQH785eVG',NULL,'active','en',NULL,'2026-11-25 12:10:09','2026-11-25 12:10:09','2026-11-25 12:10:09'),
(122,4,'Concurrent','Student','concurrent.student.d77c9cca.10@example.com','+256700000999','$2y$10$fHCDt0so9F7EhQpfmbFbhu4SC5bWs9NvnwMXO/ykEgqoCeiitEPj.',NULL,'active','en',NULL,'2026-11-25 12:10:09','2026-11-25 12:10:09','2026-11-25 12:10:09'),
(123,4,'Concurrent','Student','concurrent.student.d77c9cca.4@example.com','+256700000999','$2y$10$OfgAiNuWgRq89jbVCFdnEOr1kOtSFxoy0Ota.FFhJ.JLyDQOoY2Cy',NULL,'active','en',NULL,'2026-11-25 12:10:09','2026-11-25 12:10:09','2026-11-25 12:10:09'),
(124,4,'Concurrent','Student','concurrent.student.d77c9cca.15@example.com','+256700000999','$2y$10$4.Fgdv9b1TNkAl3P.jkPHOuVCTVqUmC0GJqXWRbNIYNiEx1jAg.bK',NULL,'active','en',NULL,'2026-11-25 12:10:09','2026-11-25 12:10:09','2026-11-25 12:10:09'),
(125,4,'Concurrent','Student','concurrent.student.d77c9cca.0@example.com','+256700000999','$2y$10$PpRY5gacf/yYNafyKA1XIuHTu0VM38EuYzmlaOEv.k2l5HVwuUy.K',NULL,'active','en',NULL,'2026-11-25 12:10:10','2026-11-25 12:10:10','2026-11-25 12:10:10'),
(126,4,'Concurrent','Student','concurrent.student.d77c9cca.2@example.com','+256700000999','$2y$10$9ZuM0/mh7XBKqIyNiA/UquHu8Dn.fjGmaBmWoYM9AUuT56twIqwOe',NULL,'active','en',NULL,'2026-11-25 12:10:10','2026-11-25 12:10:10','2026-11-25 12:10:10'),
(127,4,'Concurrent','Student','concurrent.student.d77c9cca.1@example.com','+256700000999','$2y$10$USeFt53xIpYxt0Ct6fIot.4vFE1CfEgj.yoP9qFMnKkAuAR7ZbWum',NULL,'active','en',NULL,'2026-11-25 12:10:10','2026-11-25 12:10:10','2026-11-25 12:10:10'),
(128,4,'Concurrent','Student','concurrent.student.d77c9cca.12@example.com','+256700000999','$2y$10$Dw7EzTErTcGGf9fhB2oTbuF0CUsmeRjUnuEIQhxnHh.u5dKhqxsua',NULL,'active','en',NULL,'2026-11-25 12:10:10','2026-11-25 12:10:10','2026-11-25 12:10:10'),
(129,4,'Concurrent','Student','concurrent.student.d77c9cca.3@example.com','+256700000999','$2y$10$bzU2moXCUEX3lmdBnuGVPOMwS7UREivnfHFQXH2U9FEDloNGVVAh6',NULL,'active','en',NULL,'2026-11-25 12:10:10','2026-11-25 12:10:10','2026-11-25 12:10:10'),
(130,4,'Concurrent','Student','concurrent.student.d77c9cca.9@example.com','+256700000999','$2y$10$BLfapr/MCifRPF/G5v12b.2sGPme0a3YpHLASbqsH7n/mYq8.nzB.',NULL,'active','en',NULL,'2026-11-25 12:10:10','2026-11-25 12:10:10','2026-11-25 12:10:10'),
(131,4,'Concurrent','Student','concurrent.student.d77c9cca.16@example.com','+256700000999','$2y$10$yO9vZc9OblSCSLo2FqWdouFeugwLu6qofnbRS2JerurlzT8lqjqXS',NULL,'active','en',NULL,'2026-11-25 12:10:10','2026-11-25 12:10:10','2026-11-25 12:10:10'),
(132,4,'Concurrent','Student','concurrent.student.d77c9cca.18@example.com','+256700000999','$2y$10$2SzwMiV0mk9AZethLw0jbu8WjJaeZA8ai.p1o3ibqKBMojOMmkKo.',NULL,'active','en',NULL,'2026-11-25 12:10:10','2026-11-25 12:10:10','2026-11-25 12:10:10'),
(133,4,'Concurrent','Student','concurrent.student.d77c9cca.14@example.com','+256700000999','$2y$10$wzfYmGNDW7FkLDousCtVH.WPYpIS.2jDDiqoZD7icoguv3xVovpvK',NULL,'active','en',NULL,'2026-11-25 12:10:10','2026-11-25 12:10:10','2026-11-25 12:10:10'),
(134,4,'Concurrent','Student','concurrent.student.d77c9cca.19@example.com','+256700000999','$2y$10$s.nc6k.3ImvHbYVeqEyNZONxusGRWXVrDHEncwqddzcC0N9SHJocC',NULL,'active','en',NULL,'2026-11-25 12:10:10','2026-11-25 12:10:10','2026-11-25 12:10:10'),
(135,4,'Concurrent','Student','concurrent.student.d77c9cca.17@example.com','+256700000999','$2y$10$q1q7kR4YjoNUgjxWAR7nueGYJzCeQga3oooDbl51F0gly5mFnOrey',NULL,'active','en',NULL,'2026-11-25 12:10:11','2026-11-25 12:10:11','2026-11-25 12:10:11'),
(136,4,'Test','Learner-159ede','test.student.159ede@example.com','+256700999999','$2y$10$.Z8QqvJ4RQlt0XwqxSKDTetrRHx9YBs27P3Ju5VY06jvQpDX60P8G',NULL,'active','en',NULL,'2026-11-25 12:45:31','2026-11-25 12:45:31','2026-11-25 12:45:31'),
(138,4,'Admission','Tester','admission.test.1795599948@example.com','+256700999999','$2y$10$XycMBBGTHqIi4OhS3P9tjuwbl26uvUgGi8bXeJpQLtJrlMPSgAFGe',NULL,'active','en',NULL,'2026-11-25 12:45:48','2026-11-25 12:45:48','2026-11-25 12:45:48'),
(139,4,'Access','Tester-5e9b8fc9','access.test.5e9b8fc9@example.com','+256700444555','$2y$10$GlYoqyH/7GAoDr5eAo0myOS8Aswq.RISH0501ntYoxMaNywOcRH8O',NULL,'active','en',NULL,'2026-11-25 12:45:51','2026-11-25 12:45:51','2026-11-25 12:45:54'),
(140,4,'Concurrent','Student','concurrent.student.7eaff197.4@example.com','+256700000999','$2y$10$KZTjUqoV8bU5F4Od4MapZeMwD5DE.qd/BIPFjU8MeIvNsdgswLBo6',NULL,'active','en',NULL,'2026-11-25 12:45:57','2026-11-25 12:45:57','2026-11-25 12:45:57'),
(141,4,'Concurrent','Student','concurrent.student.7eaff197.12@example.com','+256700000999','$2y$10$ZV49SFt1ZzdNdH.vQp9eZe7uxL1t.oQCmEBicnStC5ApFAWrYSseO',NULL,'active','en',NULL,'2026-11-25 12:45:58','2026-11-25 12:45:58','2026-11-25 12:45:58'),
(142,4,'Concurrent','Student','concurrent.student.7eaff197.11@example.com','+256700000999','$2y$10$/vdNNk9RQtzvsFPCuu1xn.cQBpYx.iXEkW9.R70LPGNFEBJzc0mMC',NULL,'active','en',NULL,'2026-11-25 12:45:58','2026-11-25 12:45:58','2026-11-25 12:45:58'),
(143,4,'Concurrent','Student','concurrent.student.7eaff197.1@example.com','+256700000999','$2y$10$Wru9w0MCxuIGO7H8NmYO8OQ4M7PQw.pLhEmiAFbULaQJuj5gNEXYC',NULL,'active','en',NULL,'2026-11-25 12:45:58','2026-11-25 12:45:58','2026-11-25 12:45:58'),
(144,4,'Concurrent','Student','concurrent.student.7eaff197.15@example.com','+256700000999','$2y$10$TOIs6RuXGwZIP6L7x8yC4eXIQ.jpjT1mP.K10JN9J73Uv62dKqlM.',NULL,'active','en',NULL,'2026-11-25 12:45:58','2026-11-25 12:45:58','2026-11-25 12:45:58'),
(145,4,'Concurrent','Student','concurrent.student.7eaff197.2@example.com','+256700000999','$2y$10$T4ZSC2Hj0ClCs38t7kMLYeHLOMWFJsEEVzZt3G.xSoLp23eK/Gfua',NULL,'active','en',NULL,'2026-11-25 12:45:58','2026-11-25 12:45:58','2026-11-25 12:45:58'),
(146,4,'Concurrent','Student','concurrent.student.7eaff197.6@example.com','+256700000999','$2y$10$VWDMyH0DsSpUFTovxskxPuylaq67lC.xqpymEnW0nE4/sjSy4Ajg6',NULL,'active','en',NULL,'2026-11-25 12:45:58','2026-11-25 12:45:58','2026-11-25 12:45:58'),
(147,4,'Concurrent','Student','concurrent.student.7eaff197.3@example.com','+256700000999','$2y$10$sy/2R7TVtcEExOvtQ4BcZOGLBljdl9swYvJj26w3TK2h8n.zkinO.',NULL,'active','en',NULL,'2026-11-25 12:45:58','2026-11-25 12:45:58','2026-11-25 12:45:58'),
(148,4,'Concurrent','Student','concurrent.student.7eaff197.0@example.com','+256700000999','$2y$10$asuuG8CPpWz/16Pc0JNSBey1p5y/1ej9x3zjw4.c7ZxKDANWODhK.',NULL,'active','en',NULL,'2026-11-25 12:45:58','2026-11-25 12:45:58','2026-11-25 12:45:58'),
(149,4,'Concurrent','Student','concurrent.student.7eaff197.7@example.com','+256700000999','$2y$10$HFj7ZxuZ/AAoQkqdS/oWu.q./1AZDY0yuu0TXE/mTf0lv4MynV6Mi',NULL,'active','en',NULL,'2026-11-25 12:45:58','2026-11-25 12:45:58','2026-11-25 12:45:58'),
(150,4,'Concurrent','Student','concurrent.student.7eaff197.5@example.com','+256700000999','$2y$10$4sUbRS7nflV5.jP91Yhvbeq0jrs/1Hr.24.kUTKH25ijR3KNnAgYG',NULL,'active','en',NULL,'2026-11-25 12:45:58','2026-11-25 12:45:58','2026-11-25 12:45:58'),
(151,4,'Concurrent','Student','concurrent.student.7eaff197.10@example.com','+256700000999','$2y$10$vjYtVHsAr4e4daqnR7PXjeSe6O06ayArTBGpSarl3Ip2i3nxp4A56',NULL,'active','en',NULL,'2026-11-25 12:45:59','2026-11-25 12:45:59','2026-11-25 12:45:59'),
(152,4,'Concurrent','Student','concurrent.student.7eaff197.14@example.com','+256700000999','$2y$10$IkXipPKApZI0zR/TE2syD.mBVoofCzH9yIPY5PT/wFTlzVUn2QX3W',NULL,'active','en',NULL,'2026-11-25 12:45:59','2026-11-25 12:45:59','2026-11-25 12:45:59'),
(153,4,'Concurrent','Student','concurrent.student.7eaff197.13@example.com','+256700000999','$2y$10$HBcADfZTEoSeNlpADsl1rexlSXygp7GNju3vcQADFB7AWFI9LNilu',NULL,'active','en',NULL,'2026-11-25 12:45:59','2026-11-25 12:45:59','2026-11-25 12:45:59'),
(154,4,'Concurrent','Student','concurrent.student.7eaff197.9@example.com','+256700000999','$2y$10$KzeaHC51h9GOaX9MawQkOezYt2k05cE11kTvzhOE19uAs7lsskVtq',NULL,'active','en',NULL,'2026-11-25 12:45:59','2026-11-25 12:45:59','2026-11-25 12:45:59'),
(155,4,'Concurrent','Student','concurrent.student.7eaff197.8@example.com','+256700000999','$2y$10$vTfNTg9mu9YmuiZOA5.GJ.pF4j19wmh1xcD3epnGO39u77s63IUrO',NULL,'active','en',NULL,'2026-11-25 12:45:59','2026-11-25 12:45:59','2026-11-25 12:45:59'),
(156,4,'Concurrent','Student','concurrent.student.7eaff197.17@example.com','+256700000999','$2y$10$c6a4JxJCH9qFnN2HeUpYou4ptXnDM1g4VJXQTV7t8EV3dEejxSmtK',NULL,'active','en',NULL,'2026-11-25 12:45:59','2026-11-25 12:45:59','2026-11-25 12:45:59'),
(157,4,'Concurrent','Student','concurrent.student.7eaff197.16@example.com','+256700000999','$2y$10$m1oxQSF6n2HX1Xj3xKzHTOAVapmru7Js7HYe6k2ev3aBhTAN7Z7MC',NULL,'active','en',NULL,'2026-11-25 12:45:59','2026-11-25 12:45:59','2026-11-25 12:45:59'),
(158,4,'Concurrent','Student','concurrent.student.7eaff197.18@example.com','+256700000999','$2y$10$sFVSrGCjOoiF20o9HaitUOxRcmaHmw3hjw2yI5ql33vsRpitbHR3K',NULL,'active','en',NULL,'2026-11-25 12:45:59','2026-11-25 12:45:59','2026-11-25 12:45:59'),
(159,4,'Concurrent','Student','concurrent.student.7eaff197.19@example.com','+256700000999','$2y$10$r/5NzfcoMqmzDth/XQ0KjON3aDsFz06syO8H405uG5l5DShBLxEhi',NULL,'active','en',NULL,'2026-11-25 12:45:59','2026-11-25 12:45:59','2026-11-25 12:45:59'),
(160,4,'Test','Learner-3df359','test.student.3df359@example.com','+256700999999','$2y$10$qVwOlVraeVVOF3s9tEZRgee0clLuQ64ZtISy4XTenurBb5g6jGmOu',NULL,'active','en',NULL,'2026-11-25 12:49:00','2026-11-25 12:49:00','2026-11-25 12:49:00'),
(162,4,'Admission','Tester','admission.test.1795600157@example.com','+256700999999','$2y$10$cBsqFaHY5dKMcPDrRXWS5O.TMEPS1LDWU7x5rtu5zN/zumn2jq6P.',NULL,'active','en',NULL,'2026-11-25 12:49:17','2026-11-25 12:49:17','2026-11-25 12:49:17'),
(163,4,'Access','Tester-566da9b0','access.test.566da9b0@example.com','+256700444555','$2y$10$.1SoC7c33KRIQdA5oDicD.dwariDMUMw5ue3eBo4DtKQ9yS81KUdW',NULL,'active','en',NULL,'2026-11-25 12:49:20','2026-11-25 12:49:20','2026-11-25 12:49:23'),
(164,4,'Concurrent','Student','concurrent.student.2ece39ea.10@example.com','+256700000999','$2y$10$i0GW0lMMLfk7nJJshpTyoODZ./QgNcPaQ.m6l7Gh.zRTvQqiCOYHO',NULL,'active','en',NULL,'2026-11-25 12:49:26','2026-11-25 12:49:26','2026-11-25 12:49:26'),
(165,4,'Concurrent','Student','concurrent.student.2ece39ea.4@example.com','+256700000999','$2y$10$YpdEvhjzxy8yI.C99sMmjeo41XmgspMN4vjUvG978NVcgQSyfZDsy',NULL,'active','en',NULL,'2026-11-25 12:49:26','2026-11-25 12:49:26','2026-11-25 12:49:26'),
(166,4,'Concurrent','Student','concurrent.student.2ece39ea.3@example.com','+256700000999','$2y$10$bVP4MzAk5qAqXY/jZ4Tx6eYl3ClyNUFTvqgWqEwFwmYeqQEVcGSWW',NULL,'active','en',NULL,'2026-11-25 12:49:27','2026-11-25 12:49:27','2026-11-25 12:49:27'),
(167,4,'Concurrent','Student','concurrent.student.2ece39ea.5@example.com','+256700000999','$2y$10$RsN48OVwYelOdmOuP.4vZ.xWpSlG5lMoCF9d8r0ESSzsN5DAV.Qk2',NULL,'active','en',NULL,'2026-11-25 12:49:27','2026-11-25 12:49:27','2026-11-25 12:49:27'),
(168,4,'Concurrent','Student','concurrent.student.2ece39ea.17@example.com','+256700000999','$2y$10$H4mPyfrSdkC89f8iqhpr5uwFSxtG6Zw4S5URWP990JO9T0tOlcd8y',NULL,'active','en',NULL,'2026-11-25 12:49:27','2026-11-25 12:49:27','2026-11-25 12:49:27'),
(169,4,'Concurrent','Student','concurrent.student.2ece39ea.16@example.com','+256700000999','$2y$10$icCtdSUk5hXR9LfPUOLEyezWDF97hQm1E9zPzXseiishK0iKbw9y.',NULL,'active','en',NULL,'2026-11-25 12:49:27','2026-11-25 12:49:27','2026-11-25 12:49:27'),
(170,4,'Concurrent','Student','concurrent.student.2ece39ea.19@example.com','+256700000999','$2y$10$FqL1aLACQf3kiyxxZRAW6Ot3D2crK.eq/V668vVDteLdvAKDCKlEa',NULL,'active','en',NULL,'2026-11-25 12:49:27','2026-11-25 12:49:27','2026-11-25 12:49:27'),
(171,4,'Concurrent','Student','concurrent.student.2ece39ea.14@example.com','+256700000999','$2y$10$1h07ErD8UjqFVLJBOQ15zefNb30kSmOpijle6TZpE1hQV1fLcG/RO',NULL,'active','en',NULL,'2026-11-25 12:49:27','2026-11-25 12:49:27','2026-11-25 12:49:27'),
(172,4,'Concurrent','Student','concurrent.student.2ece39ea.13@example.com','+256700000999','$2y$10$qEUBcJToau0FzBTTz7cIdOGdM1ekDZ703ScDWgZYZvCtY2QD4EcmG',NULL,'active','en',NULL,'2026-11-25 12:49:27','2026-11-25 12:49:27','2026-11-25 12:49:27'),
(173,4,'Concurrent','Student','concurrent.student.2ece39ea.7@example.com','+256700000999','$2y$10$8dUbnIRbvj/O38fEgFFG0ON11OGRuTn/lg7wDzKhmZNAjw1A7H1Ve',NULL,'active','en',NULL,'2026-11-25 12:49:27','2026-11-25 12:49:27','2026-11-25 12:49:27'),
(174,4,'Concurrent','Student','concurrent.student.2ece39ea.11@example.com','+256700000999','$2y$10$UFKJIDEBnUsHHiqz4JyWmOTOB8k5jANkbqYmh9tuxXG2XIBTyvoGq',NULL,'active','en',NULL,'2026-11-25 12:49:27','2026-11-25 12:49:27','2026-11-25 12:49:27'),
(175,4,'Concurrent','Student','concurrent.student.2ece39ea.6@example.com','+256700000999','$2y$10$YPHaQDPEcxlnJozbWq39o.bNpI34ua9SjMDydk0vaZ1SFcZfeGduS',NULL,'active','en',NULL,'2026-11-25 12:49:27','2026-11-25 12:49:27','2026-11-25 12:49:27'),
(176,4,'Concurrent','Student','concurrent.student.2ece39ea.12@example.com','+256700000999','$2y$10$KljqMrbwXUzbPOGm6KWjwehBdprcVXh4vpM.xkzLXEW7hMDxcsjX6',NULL,'active','en',NULL,'2026-11-25 12:49:28','2026-11-25 12:49:28','2026-11-25 12:49:28'),
(177,4,'Concurrent','Student','concurrent.student.2ece39ea.1@example.com','+256700000999','$2y$10$VKaLlzq/g2lnxyLxDsn7COzRqRe/Y0I06zHjO.mV/EGemJcMit8Eq',NULL,'active','en',NULL,'2026-11-25 12:49:28','2026-11-25 12:49:28','2026-11-25 12:49:28'),
(178,4,'Concurrent','Student','concurrent.student.2ece39ea.18@example.com','+256700000999','$2y$10$wU74bBHKcgFRVTjdx0cRn.akiOwVCdBcQK6yNTXncJK03rI5onbye',NULL,'active','en',NULL,'2026-11-25 12:49:28','2026-11-25 12:49:28','2026-11-25 12:49:28'),
(179,4,'Concurrent','Student','concurrent.student.2ece39ea.9@example.com','+256700000999','$2y$10$Itf491kWYsrzoy3NFtu0jemODrGGDWkjxPD5DOffYYwac5jqMzOP6',NULL,'active','en',NULL,'2026-11-25 12:49:28','2026-11-25 12:49:28','2026-11-25 12:49:28'),
(180,4,'Concurrent','Student','concurrent.student.2ece39ea.15@example.com','+256700000999','$2y$10$ikPiG7fM9/C5y//Vd4j3h.LEwyf1Dt.OkWa2v8C.Dw7JFfnbICKYe',NULL,'active','en',NULL,'2026-11-25 12:49:28','2026-11-25 12:49:28','2026-11-25 12:49:28'),
(181,4,'Concurrent','Student','concurrent.student.2ece39ea.2@example.com','+256700000999','$2y$10$Ydgsr.4JGRdJiLFtGdovz.RIG4BM86w8bDrvtZvvHXF85i228pDGm',NULL,'active','en',NULL,'2026-11-25 12:49:28','2026-11-25 12:49:28','2026-11-25 12:49:28'),
(182,4,'Concurrent','Student','concurrent.student.2ece39ea.0@example.com','+256700000999','$2y$10$yoK8LpjFzBB0JbzKHp6sbeOB3TXaB8f0Y3r0Wuwq.ISj0cdGlJcVC',NULL,'active','en',NULL,'2026-11-25 12:49:28','2026-11-25 12:49:28','2026-11-25 12:49:28'),
(183,4,'Concurrent','Student','concurrent.student.2ece39ea.8@example.com','+256700000999','$2y$10$6myWL0DD48kOGKa28.BsKOOI3etUY3H2bXH3Bn9YCKyMn9a5MHXRC',NULL,'active','en',NULL,'2026-11-25 12:49:28','2026-11-25 12:49:28','2026-11-25 12:49:28'),
(184,4,'Test','Learner-edef0e','test.student.edef0e@example.com','+256700999999','$2y$10$CaqMM0WFmkmgu5MzdU.9LucveiJJipeiQTq6bo0xxOnKJtBRaecRK',NULL,'active','en',NULL,'2026-11-25 13:07:35','2026-11-25 13:07:35','2026-11-25 13:07:35'),
(186,4,'Admission','Tester','admission.test.1795601271@example.com','+256700999999','$2y$10$Ee0qxMgKRPE2iVYaA1YGmeUrUcrMutop.TWzIodAqhnirMlTVuyJq',NULL,'active','en',NULL,'2026-11-25 13:07:51','2026-11-25 13:07:51','2026-11-25 13:07:51'),
(187,4,'Access','Tester-ab7feca0','access.test.ab7feca0@example.com','+256700444555','$2y$10$vBNP0z9KnaE8c8xgX0daju62A1eQYgb/sv6sTiWGlSVyrXY19.zma',NULL,'active','en',NULL,'2026-11-25 13:07:54','2026-11-25 13:07:54','2026-11-25 13:07:57'),
(188,4,'Concurrent','Student','concurrent.student.dfee2f01.9@example.com','+256700000999','$2y$10$1QYpzQOlFVAd40mDfy3leOLMq37PvlgTchMAQ8UsejO2ajgw.4VjW',NULL,'active','en',NULL,'2026-11-25 13:08:00','2026-11-25 13:08:00','2026-11-25 13:08:00'),
(189,4,'Concurrent','Student','concurrent.student.dfee2f01.5@example.com','+256700000999','$2y$10$xT8.0b49F2S6qcCEnxW.y.DL9LS4Uov15ViUDVSJFJshfdaysDgLS',NULL,'active','en',NULL,'2026-11-25 13:08:00','2026-11-25 13:08:00','2026-11-25 13:08:00'),
(190,4,'Concurrent','Student','concurrent.student.dfee2f01.14@example.com','+256700000999','$2y$10$ceLHz4qJKG8RiurYRcpNX.Lhfsgsf71hCpONERKVY2dyMg7.QuruO',NULL,'active','en',NULL,'2026-11-25 13:08:00','2026-11-25 13:08:00','2026-11-25 13:08:00'),
(191,4,'Concurrent','Student','concurrent.student.dfee2f01.11@example.com','+256700000999','$2y$10$DT3fKZpFCVz/nDeTzNeSsutLKvOwnea08QAKcu0XK7AEgnEcd3BYO',NULL,'active','en',NULL,'2026-11-25 13:08:00','2026-11-25 13:08:00','2026-11-25 13:08:00'),
(192,4,'Concurrent','Student','concurrent.student.dfee2f01.0@example.com','+256700000999','$2y$10$.QEvgbkxIHND6iOT3ODGRuIf1C3i5OD.Uw6ojapn8DpJHr/RWAMAi',NULL,'active','en',NULL,'2026-11-25 13:08:00','2026-11-25 13:08:00','2026-11-25 13:08:00'),
(193,4,'Concurrent','Student','concurrent.student.dfee2f01.4@example.com','+256700000999','$2y$10$tIvCrgHesbcqf9xkrNX8G.Te2dZ1MqL9k.qQXAHTwkA.LK/r9kdWa',NULL,'active','en',NULL,'2026-11-25 13:08:00','2026-11-25 13:08:00','2026-11-25 13:08:00'),
(194,4,'Concurrent','Student','concurrent.student.dfee2f01.2@example.com','+256700000999','$2y$10$E9pSZAOL.Qll7mGFU6D6r./82bgkXxu8.jmrA1adSxMXzCkHfd4nO',NULL,'active','en',NULL,'2026-11-25 13:08:00','2026-11-25 13:08:00','2026-11-25 13:08:00'),
(195,4,'Concurrent','Student','concurrent.student.dfee2f01.12@example.com','+256700000999','$2y$10$GPZeq6lnZMP0MTq1y7NWfu6EWrxGbIPk0hUJem2tu12vRNNl/.CwW',NULL,'active','en',NULL,'2026-11-25 13:08:00','2026-11-25 13:08:00','2026-11-25 13:08:00'),
(196,4,'Concurrent','Student','concurrent.student.dfee2f01.6@example.com','+256700000999','$2y$10$l99upq3tRJk.MULIkRuajeF0q.Nj6XskVhr9qjovCi3vVq0JwywiS',NULL,'active','en',NULL,'2026-11-25 13:08:01','2026-11-25 13:08:01','2026-11-25 13:08:01'),
(197,4,'Concurrent','Student','concurrent.student.dfee2f01.16@example.com','+256700000999','$2y$10$XA4L/c3QO0Vx50Wd9QR8/ug3FFwY7oqT6C3yOvr88OBmWb9k4Iozu',NULL,'active','en',NULL,'2026-11-25 13:08:01','2026-11-25 13:08:01','2026-11-25 13:08:01'),
(198,4,'Concurrent','Student','concurrent.student.dfee2f01.3@example.com','+256700000999','$2y$10$sYt0jvtEa.iG4RB3/w.x/OsDD0tmx9oXFCX6KOuae1tKrQXThwjua',NULL,'active','en',NULL,'2026-11-25 13:08:01','2026-11-25 13:08:01','2026-11-25 13:08:01'),
(199,4,'Concurrent','Student','concurrent.student.dfee2f01.10@example.com','+256700000999','$2y$10$/SHwcESk77Alal..kVF07ewsaB5bWkICWgVXt1Jxfq4tQTyC.Aj6S',NULL,'active','en',NULL,'2026-11-25 13:08:01','2026-11-25 13:08:01','2026-11-25 13:08:01'),
(200,4,'Concurrent','Student','concurrent.student.dfee2f01.7@example.com','+256700000999','$2y$10$/zU4nmsp7BJmFlb3fPK.Peo5LCl422VMBaZEOBeXNFkgHJLPXJE5i',NULL,'active','en',NULL,'2026-11-25 13:08:01','2026-11-25 13:08:01','2026-11-25 13:08:01'),
(201,4,'Concurrent','Student','concurrent.student.dfee2f01.15@example.com','+256700000999','$2y$10$GGjms5lYn2txFmcECBA29e6Knm/qNf0Y.2YoAHWh/10uo1v9PsfF2',NULL,'active','en',NULL,'2026-11-25 13:08:01','2026-11-25 13:08:01','2026-11-25 13:08:01'),
(202,4,'Concurrent','Student','concurrent.student.dfee2f01.1@example.com','+256700000999','$2y$10$fBrmmMBAQdge4B8iP0dDk.SMNTJyG.tZMAtIPCUrIqBHeF8yWC2iu',NULL,'active','en',NULL,'2026-11-25 13:08:01','2026-11-25 13:08:01','2026-11-25 13:08:01'),
(203,4,'Concurrent','Student','concurrent.student.dfee2f01.17@example.com','+256700000999','$2y$10$.UIHfxsm2kV1jhBq4ceKEOI0EpK17Ev5jAD.U/W1VDDBkB/lbvCd.',NULL,'active','en',NULL,'2026-11-25 13:08:01','2026-11-25 13:08:01','2026-11-25 13:08:01'),
(204,4,'Concurrent','Student','concurrent.student.dfee2f01.13@example.com','+256700000999','$2y$10$zzBxXmeo4WXdZUantigRdeFhXd3cDS6AeZhbr1hgezggTkhjkALni',NULL,'active','en',NULL,'2026-11-25 13:08:01','2026-11-25 13:08:01','2026-11-25 13:08:01'),
(205,4,'Concurrent','Student','concurrent.student.dfee2f01.8@example.com','+256700000999','$2y$10$wJjGJJ7GSFSZfsPaFNhVo.qBPeB9ONBeeYA.wRKbK69oQEnCzZoG.',NULL,'active','en',NULL,'2026-11-25 13:08:01','2026-11-25 13:08:01','2026-11-25 13:08:01'),
(206,4,'Concurrent','Student','concurrent.student.dfee2f01.18@example.com','+256700000999','$2y$10$zA9g3jJolr7MC0dc1O8cDeF0v918IdDeBkjyFMheLgJHUkVEnlCV2',NULL,'active','en',NULL,'2026-11-25 13:08:01','2026-11-25 13:08:01','2026-11-25 13:08:01'),
(207,4,'Concurrent','Student','concurrent.student.dfee2f01.19@example.com','+256700000999','$2y$10$jlZ8bJziEMZ/izzmvumxFe8pG8OnDDt3OLp2nimh4rgrgygUvuxHm',NULL,'active','en',NULL,'2026-11-25 13:08:02','2026-11-25 13:08:02','2026-11-25 13:08:02'),
(208,3,'Niringiyimaana','Emmanuel','emmanuelniringiyimaana@gmail.com','0706131928','$2y$10$.fFjWuDSLTjaB3jKhvZiP.jmC9JpmbSrY3yGRLbzSM.WdwEhxgXE2','uploads/avatars/emmanuel-1-914b37c5.webp','active','en',NULL,NULL,'2026-11-28 14:41:13','2026-11-28 14:42:49');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2026-11-28 15:55:15
