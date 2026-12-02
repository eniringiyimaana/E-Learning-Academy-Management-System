-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: pacemaker_academy
-- ------------------------------------------------------
-- Server version	11.4.10-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `academy_settings`
--

DROP TABLE IF EXISTS `academy_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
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
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `academy_settings`
--

LOCK TABLES `academy_settings` WRITE;
/*!40000 ALTER TABLE `academy_settings` DISABLE KEYS */;
INSERT INTO `academy_settings` VALUES (1,'site_name','Pacemaker Business Institute','general','text','Academy name','2026-11-17 08:59:09','2026-11-17 13:31:30'),(2,'site_tagline','Your Pathway to Global Opportunities','general','text','Tagline','2026-11-17 08:59:09','2026-11-17 08:59:09'),(3,'site_email','info@pacemakeracademy.local','general','email','Contact email','2026-11-17 08:59:09','2026-11-17 08:59:09'),(4,'site_phone','+256 700 000 000','general','text','Contact phone','2026-11-17 08:59:09','2026-11-17 08:59:09'),(5,'site_address','Kampala, Uganda','general','text','Physical address','2026-11-17 08:59:09','2026-11-17 08:59:09'),(6,'about_text','We help students, professionals and organisations gain internationally relevant knowledge, qualifications and practical skills for academic, career and global opportunities.','general','textarea','About text','2026-11-17 08:59:09','2026-11-17 08:59:09'),(7,'currency','UGX','finance','text','Currency code','2026-11-17 08:59:09','2026-11-17 08:59:09'),(8,'payment_instructions','Make a bank transfer or mobile money payment to 256700000000 and enter the exact reference number in your dashboard. Our team verifies payments within one business day.','finance','textarea','Payment instructions','2026-11-17 08:59:09','2026-11-17 08:59:09'),(9,'certificate_signatory','Dr. Grace Nakato','certificates','text','Authorised signatory','2026-11-17 08:59:09','2026-11-17 08:59:09'),(10,'certificate_second_signatory','Mr. Daniel Kizza','certificates','text','Second signatory','2026-11-17 08:59:09','2026-11-17 08:59:09'),(11,'facebook_url','#','social','text','Facebook URL','2026-11-17 08:59:09','2026-11-17 08:59:09'),(12,'twitter_url','#','social','text','Twitter URL','2026-11-17 08:59:09','2026-11-17 08:59:09'),(13,'linkedin_url','#','social','text','LinkedIn URL','2026-11-17 08:59:09','2026-11-17 08:59:09');
/*!40000 ALTER TABLE `academy_settings` ENABLE KEYS */;
UNLOCK TABLES;
