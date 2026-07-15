-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: legal-case-management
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
-- Table structure for table `_MatterParties`
--

DROP TABLE IF EXISTS `_MatterParties`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `_MatterParties` (
  `A` int(11) NOT NULL,
  `B` int(11) NOT NULL,
  UNIQUE KEY `_MatterParties_AB_unique` (`A`,`B`),
  KEY `_MatterParties_B_index` (`B`),
  CONSTRAINT `_MatterParties_A_fkey` FOREIGN KEY (`A`) REFERENCES `clients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `_MatterParties_B_fkey` FOREIGN KEY (`B`) REFERENCES `matters` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `_MatterParties`
--

LOCK TABLES `_MatterParties` WRITE;
/*!40000 ALTER TABLE `_MatterParties` DISABLE KEYS */;
INSERT INTO `_MatterParties` VALUES (1,2),(1,3),(1,4),(1,5),(3,2),(3,3),(3,4);
/*!40000 ALTER TABLE `_MatterParties` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `_prisma_migrations`
--

DROP TABLE IF EXISTS `_prisma_migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `_prisma_migrations` (
  `id` varchar(36) NOT NULL,
  `checksum` varchar(64) NOT NULL,
  `finished_at` datetime(3) DEFAULT NULL,
  `migration_name` varchar(255) NOT NULL,
  `logs` text DEFAULT NULL,
  `rolled_back_at` datetime(3) DEFAULT NULL,
  `started_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `applied_steps_count` int(10) unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `_prisma_migrations`
--

LOCK TABLES `_prisma_migrations` WRITE;
/*!40000 ALTER TABLE `_prisma_migrations` DISABLE KEYS */;
INSERT INTO `_prisma_migrations` VALUES ('605c9074-1a97-4e95-84b3-f5f2114bc4eb','114ae13a877a6ee0e3d36fa97bb4cd2032350470a45140976088b8de17e4a9ce','2026-07-06 12:18:19.755','20260418114557_add_communication_read_status','',NULL,'2026-07-06 12:18:19.755',0),('e86d63eb-4f47-42e9-842c-80be6189f004','a053af150014b0e4bd3f8847a1380986640fb45eb2ac241b13cd342c4a4c3f20','2026-07-06 12:17:59.028','20260414121909_init','',NULL,'2026-07-06 12:17:59.028',0);
/*!40000 ALTER TABLE `_prisma_migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `activities`
--

DROP TABLE IF EXISTS `activities`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `activities` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `matter_id` int(11) DEFAULT NULL,
  `actor_user_id` int(11) DEFAULT NULL,
  `entity_type` varchar(191) NOT NULL,
  `entity_id` int(11) NOT NULL,
  `action` varchar(191) NOT NULL,
  `description` text DEFAULT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  PRIMARY KEY (`id`),
  KEY `activities_matter_id_fkey` (`matter_id`),
  KEY `activities_actor_user_id_fkey` (`actor_user_id`),
  CONSTRAINT `activities_actor_user_id_fkey` FOREIGN KEY (`actor_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `activities_matter_id_fkey` FOREIGN KEY (`matter_id`) REFERENCES `matters` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=40 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `activities`
--

LOCK TABLES `activities` WRITE;
/*!40000 ALTER TABLE `activities` DISABLE KEYS */;
INSERT INTO `activities` VALUES (6,2,1,'task',5,'created','Task \"Prepare filing: Filing Deadline: scxazcs\" created by Victoria Admin','2026-07-06 09:27:20.421'),(7,2,1,'task',6,'created','Task \"Submit filing: Filing Deadline: scxazcs\" created by Victoria Admin','2026-07-06 09:27:20.523'),(8,2,1,'task',7,'created','Task \"Trial preparation: Trial: scxazcs\" created by Victoria Admin','2026-07-06 09:27:20.707'),(9,2,1,'task',8,'created','Task \"Evidence review: Trial: scxazcs\" created by Victoria Admin','2026-07-06 09:27:20.733'),(10,2,1,'matter',2,'created','Matter MT-00001 created: scxazcs','2026-07-06 09:27:20.748'),(11,NULL,NULL,'lead',1,'created','Lead created for hon doe','2026-07-06 11:21:05.417'),(12,2,1,'document',1,'uploaded','Document uploaded: 1783336897888-hcm_db.sql','2026-07-06 11:21:37.895'),(13,3,1,'task',9,'created','Task \"Prepare filing: Filing Deadline: Accident\" created by Victoria Admin','2026-07-06 11:33:30.899'),(14,3,1,'task',10,'created','Task \"Submit filing: Filing Deadline: Accident\" created by Victoria Admin','2026-07-06 11:33:30.906'),(15,3,1,'task',11,'created','Task \"Trial preparation: Trial: Accident\" created by Victoria Admin','2026-07-06 11:33:30.927'),(16,3,1,'task',12,'created','Task \"Evidence review: Trial: Accident\" created by Victoria Admin','2026-07-06 11:33:30.934'),(17,3,1,'matter',3,'created','Matter MT-00002 created: Accident','2026-07-06 11:33:30.937'),(18,3,1,'matter',3,'status_updated','Matter status changed to active','2026-07-06 11:45:05.867'),(19,3,1,'communication',1,'created','Email log logged by Victoria Admin (admin)','2026-07-06 12:00:09.194'),(20,2,1,'document',2,'uploaded','Document uploaded: 1783339547316-WhatsApp_Image_2026-04-13_at_11.01.36_AM-Photoroom-CIGkVcG_.png','2026-07-06 12:05:47.335'),(21,2,1,'communication',2,'created','Email log logged by Victoria Admin (admin)','2026-07-06 12:05:47.350'),(22,4,1,'matter',4,'created','Matter MT-00003 created: defent','2026-07-09 07:03:13.829'),(23,5,1,'matter',5,'created','Matter MT-00004 created: plain','2026-07-09 07:11:12.227'),(24,4,1,'signature_request',1,'sent','Sent draft \"qwerty\" for signature to fg','2026-07-09 09:50:21.946'),(25,2,1,'document',3,'uploaded','Document uploaded: 1783590840938-draft_14.pdf','2026-07-09 09:54:00.962'),(26,5,1,'document',4,'uploaded','Document uploaded: 1783592292137-draft_5.pdf','2026-07-09 10:18:12.156'),(28,2,1,'invoice',6,'created','Invoice INV-1783601955265 created for $500','2026-07-09 12:59:15.277'),(29,5,1,'task',13,'created','Task \"Prepare appearance: etse\" created by Victoria Admin','2026-07-10 07:15:10.030'),(30,5,1,'task',14,'created','Task \"Review documents: etse\" created by Victoria Admin','2026-07-10 07:15:10.041'),(31,3,1,'task',15,'created','Task \"Prepare appearance: hearing\" created by Victoria Admin','2026-07-10 07:29:41.153'),(32,3,1,'task',16,'created','Task \"Review documents: hearing\" created by Victoria Admin','2026-07-10 07:29:41.166'),(33,4,2,'matter',4,'status_updated','Matter status changed to completed','2026-07-10 08:39:04.129'),(34,5,2,'communication',3,'created','Email log logged by Lawyer John (lawyer)','2026-07-10 09:34:07.815'),(35,3,2,'communication',4,'created','Email log logged by Lawyer John (lawyer)','2026-07-10 09:37:21.595'),(36,3,2,'communication',5,'created','Email log logged by Lawyer John (lawyer)','2026-07-10 09:38:46.737'),(37,3,2,'communication',8,'created','Email log logged by Lawyer John (lawyer)','2026-07-10 09:48:08.525'),(38,5,3,'communication',9,'created','Portal message logged by Sarah mitchell (client)','2026-07-10 09:56:05.307'),(39,NULL,1,'communication',10,'created','Email log logged by Victoria Admin (admin)','2026-07-10 10:50:28.020');
/*!40000 ALTER TABLE `activities` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `calendar_events`
--

DROP TABLE IF EXISTS `calendar_events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `calendar_events` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(191) NOT NULL,
  `event_date` datetime(3) NOT NULL,
  `matter_id` int(11) DEFAULT NULL,
  `type` varchar(191) NOT NULL,
  `description` text DEFAULT NULL,
  `created_by` int(11) NOT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `court_related` tinyint(1) NOT NULL DEFAULT 0,
  `end_date` datetime(3) DEFAULT NULL,
  `event_status` varchar(191) DEFAULT 'scheduled',
  `reminder_date` datetime(3) DEFAULT NULL,
  `reminder_sent` tinyint(1) NOT NULL DEFAULT 0,
  `titan_event_id` varchar(191) DEFAULT NULL,
  `appearance_type` varchar(191) DEFAULT NULL,
  `court_name` varchar(191) DEFAULT NULL,
  `court_room` varchar(191) DEFAULT NULL,
  `is_court_event` tinyint(1) NOT NULL DEFAULT 0,
  `judge_name` varchar(191) DEFAULT NULL,
  `reminder_sent_1d` tinyint(1) NOT NULL DEFAULT 0,
  `reminder_sent_3d` tinyint(1) NOT NULL DEFAULT 0,
  `reminder_sent_7d` tinyint(1) NOT NULL DEFAULT 0,
  `reminder_sent_same_day` tinyint(1) NOT NULL DEFAULT 0,
  `create_task` tinyint(1) NOT NULL DEFAULT 0,
  `activity_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `calendar_events_matter_id_fkey` (`matter_id`),
  KEY `calendar_events_activity_id_fkey` (`activity_id`),
  CONSTRAINT `calendar_events_activity_id_fkey` FOREIGN KEY (`activity_id`) REFERENCES `generic_activities` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `calendar_events_matter_id_fkey` FOREIGN KEY (`matter_id`) REFERENCES `matters` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `calendar_events`
--

LOCK TABLES `calendar_events` WRITE;
/*!40000 ALTER TABLE `calendar_events` DISABLE KEYS */;
INSERT INTO `calendar_events` VALUES (3,'Filing Deadline: scxazcs','2026-07-02 00:00:00.000',2,'filing_deadline','Auto-synced from matter MT-00001',1,'2026-07-06 09:27:20.375',1,NULL,'scheduled',NULL,0,NULL,NULL,NULL,NULL,1,NULL,0,0,0,0,0,NULL),(4,'Trial: scxazcs','2026-07-03 00:00:00.000',2,'trial','Auto-synced from matter MT-00001',1,'2026-07-06 09:27:20.673',1,NULL,'scheduled',NULL,0,NULL,NULL,NULL,NULL,1,NULL,0,0,0,0,0,NULL),(5,'Filing Deadline: Accident','2026-07-06 00:00:00.000',3,'filing_deadline','Auto-synced from matter MT-00002',1,'2026-07-06 11:33:30.892',1,NULL,'scheduled',NULL,0,NULL,NULL,NULL,NULL,1,NULL,0,0,0,0,0,NULL),(6,'Trial: Accident','2026-07-06 00:00:00.000',3,'trial','Auto-synced from matter MT-00002',1,'2026-07-06 11:33:30.920',1,NULL,'scheduled',NULL,0,NULL,NULL,NULL,NULL,1,NULL,0,0,0,0,0,NULL),(7,'Hearing: Accident','2026-07-08 00:00:00.000',3,'hearing','Auto-synced from matter MT-00002',1,'2026-07-06 11:39:16.110',1,NULL,'scheduled',NULL,0,NULL,NULL,NULL,NULL,1,NULL,0,0,0,0,0,NULL),(8,'Hearing: scxazcs','2026-07-16 00:00:00.000',2,'hearing','Auto-synced from matter MT-00001',1,'2026-07-06 11:48:57.168',1,NULL,'scheduled',NULL,0,NULL,NULL,NULL,NULL,1,NULL,0,0,1,0,0,NULL),(9,'Filing Deadline: defent','2026-07-09 00:00:00.000',4,'filing_deadline','Auto-synced from matter MT-00003',1,'2026-07-09 07:03:13.818',1,NULL,'scheduled',NULL,0,NULL,NULL,NULL,NULL,1,NULL,0,0,0,0,0,NULL),(10,'Trial: defent','2026-07-16 00:00:00.000',4,'trial','Auto-synced from matter MT-00003',1,'2026-07-09 07:03:13.826',1,NULL,'scheduled',NULL,0,NULL,NULL,NULL,NULL,1,NULL,0,0,1,0,0,NULL),(11,'Filing Deadline: plain','2026-07-09 00:00:00.000',5,'filing_deadline','Auto-synced from matter MT-00004',1,'2026-07-09 07:11:12.219',1,NULL,'scheduled',NULL,0,NULL,NULL,NULL,NULL,1,NULL,0,0,0,0,0,NULL),(14,'etse','2026-07-10 16:40:00.000',5,'hearing','rdfg',1,'2026-07-10 07:15:10.012',1,NULL,'scheduled','2026-07-10 15:40:00.000',0,NULL,'hearing','abc','202',1,'qwerty',1,0,0,0,0,NULL),(15,'hearing','2026-07-17 04:30:00.000',3,'hearing','kkh',1,'2026-07-10 07:29:41.141',1,NULL,'scheduled','2026-07-17 03:30:00.000',0,NULL,'hearing','abc','1010',1,'qwerty',0,0,1,0,0,NULL);
/*!40000 ALTER TABLE `calendar_events` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `clients`
--

DROP TABLE IF EXISTS `clients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `clients` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) DEFAULT NULL,
  `full_name` varchar(191) NOT NULL,
  `email` varchar(191) NOT NULL,
  `phone` varchar(191) DEFAULT NULL,
  `address_line_1` varchar(191) DEFAULT NULL,
  `address_line_2` varchar(191) DEFAULT NULL,
  `city` varchar(191) DEFAULT NULL,
  `state` varchar(191) DEFAULT NULL,
  `postal_code` varchar(191) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `is_portal_enabled` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL,
  `business_address` varchar(191) DEFAULT NULL,
  `contact_first_name` varchar(191) DEFAULT NULL,
  `contact_last_name` varchar(191) DEFAULT NULL,
  `organization_name` varchar(191) DEFAULT NULL,
  `party_role` varchar(191) NOT NULL DEFAULT 'Client',
  `party_type` varchar(191) NOT NULL DEFAULT 'Individual',
  `home_address` varchar(191) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `clients_user_id_key` (`user_id`),
  CONSTRAINT `clients_user_id_fkey` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `clients`
--

LOCK TABLES `clients` WRITE;
/*!40000 ALTER TABLE `clients` DISABLE KEYS */;
INSERT INTO `clients` VALUES (1,3,'Sarah mitchell','client@vktori.com','147852841',NULL,NULL,NULL,NULL,NULL,'',1,'2026-04-21 12:47:06.360','2026-04-22 10:08:39.201',NULL,NULL,NULL,NULL,'Client','Individual',NULL),(3,4,'johnnn don','don@gmail.com','147/8522522',NULL,NULL,NULL,NULL,NULL,NULL,0,'2026-04-22 10:19:05.628','2026-04-22 10:19:05.628',NULL,NULL,NULL,NULL,'Client','Individual',NULL);
/*!40000 ALTER TABLE `clients` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `communications`
--

DROP TABLE IF EXISTS `communications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `communications` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `matter_id` int(11) DEFAULT NULL,
  `sender_user_id` int(11) NOT NULL,
  `sender_role` enum('admin','lawyer','client') NOT NULL,
  `message_body` text NOT NULL,
  `visibility` enum('internal','client_shared','client_visible') NOT NULL DEFAULT 'internal',
  `communication_type` enum('portal_message','note','email_log','call_log','meeting_log') NOT NULL DEFAULT 'portal_message',
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `read_at` datetime(3) DEFAULT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL,
  `parent_id` int(11) DEFAULT NULL,
  `subject` varchar(191) DEFAULT NULL,
  `bcc` text DEFAULT NULL,
  `cc` text DEFAULT NULL,
  `to` text DEFAULT NULL,
  `activity_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `communications_matter_id_fkey` (`matter_id`),
  KEY `communications_sender_user_id_fkey` (`sender_user_id`),
  KEY `communications_parent_id_fkey` (`parent_id`),
  KEY `communications_activity_id_fkey` (`activity_id`),
  CONSTRAINT `communications_activity_id_fkey` FOREIGN KEY (`activity_id`) REFERENCES `generic_activities` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `communications_matter_id_fkey` FOREIGN KEY (`matter_id`) REFERENCES `matters` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `communications_parent_id_fkey` FOREIGN KEY (`parent_id`) REFERENCES `communications` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `communications_sender_user_id_fkey` FOREIGN KEY (`sender_user_id`) REFERENCES `users` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `communications`
--

LOCK TABLES `communications` WRITE;
/*!40000 ALTER TABLE `communications` DISABLE KEYS */;
INSERT INTO `communications` VALUES (1,3,1,'admin','To: lawyer@vktori.com\nSubject: test\n\ntest','client_shared','email_log',1,'2026-07-09 06:59:12.572','2026-07-06 12:00:09.191','2026-07-09 06:59:12.574',NULL,NULL,NULL,NULL,NULL,NULL),(2,2,1,'admin','To: jin@gmail.com\nSubject: test\n\nqerwqyy\n\nAttachments:\n- WhatsApp Image 2026-04-13 at 11.01.36 AM-Photoroom-CIGkVcG_.png','client_shared','email_log',0,NULL,'2026-07-06 12:05:47.346','2026-07-06 12:05:47.346',NULL,NULL,NULL,NULL,NULL,NULL),(3,5,2,'lawyer','To: client@vktori.com\nCc: client\nBcc: ckient\nSubject: test\n\nhjgjh','client_shared','email_log',1,'2026-07-10 09:55:56.922','2026-07-10 09:34:07.812','2026-07-10 09:55:56.923',NULL,NULL,'ckient','client','client@vktori.com',NULL),(4,3,2,'lawyer','To: client@vktori.com\nCc: CC (Carbon Copy): Use this to provide a courtesy copy of the email to colleagues, supervisors, or stakeholders for their information. Note that everyone in CC and To can see each other\'s email addresses.\nBcc: BCC (Blind Carbon Copy): Use this to send a copy of the email to individuals without anyone else in the email thread knowing they received it. It is essential for protecting recipient privacy and sending bulk messages\nSubject:  Request: Meeting to discuss the Q3 Project on Tuesday\n\nQuotes on Emailing Etiquetteâ€œUse CC when you want to keep others informed of a conversation, such as updating colleagues on a project. Use BCC when emailing a group of recipients who do not know each other, sending a newsletter or sharing a farewell messageâ€Indeedâ€œUse the \"Cc\" field when someone should stay informed about a conversation but is not expected to respond or take action.','client_shared','email_log',1,'2026-07-10 09:52:37.975','2026-07-10 09:37:21.589','2026-07-10 09:52:37.977',NULL,NULL,'BCC (Blind Carbon Copy): Use this to send a copy of the email to individuals without anyone else in the email thread knowing they received it. It is essential for protecting recipient privacy and sending bulk messages','CC (Carbon Copy): Use this to provide a courtesy copy of the email to colleagues, supervisors, or stakeholders for their information. Note that everyone in CC and To can see each other\'s email addresses.','client@vktori.com',NULL),(5,3,2,'lawyer','To: client@vktori.com\nCc: this is the cc \nBcc: i wadjbwkncvksdhg\nSubject: testing the cc and bcc\n\nhey d this side ','client_shared','email_log',1,'2026-07-10 09:52:37.975','2026-07-10 09:38:46.733','2026-07-10 09:52:37.977',NULL,NULL,'i wadjbwkncvksdhg','this is the cc','client@vktori.com',NULL),(6,3,2,'lawyer','gfh','client_shared','email_log',1,'2026-07-10 09:52:37.975','2026-07-10 09:47:26.527','2026-07-10 09:52:37.977',5,NULL,NULL,NULL,NULL,NULL),(7,3,2,'lawyer','hjh','client_shared','email_log',1,'2026-07-10 09:52:37.975','2026-07-10 09:47:39.575','2026-07-10 09:52:37.977',5,NULL,NULL,NULL,NULL,NULL),(8,3,2,'lawyer','Forwarded Message:\n\nTo: client@vktori.com\nCc: this is the cc \nBcc: i wadjbwkncvksdhg\nSubject: testing the cc and bcc\n\nhey d this side \n\nNotes: dfghd','internal','email_log',0,NULL,'2026-07-10 09:48:08.517','2026-07-10 09:48:08.517',NULL,NULL,NULL,NULL,'lawyer@vktori.com',NULL),(9,5,3,'client','kjhjkhkjhkh','client_visible','portal_message',1,'2026-07-10 09:56:42.520','2026-07-10 09:56:05.300','2026-07-10 09:56:42.522',NULL,NULL,NULL,NULL,NULL,NULL),(10,NULL,1,'admin','To: admin@vktori.com\nCc: GFD\nBcc: GFD\nSubject: CXG\n\nGFDGFD','client_shared','email_log',0,NULL,'2026-07-10 10:50:28.017','2026-07-10 10:50:28.017',NULL,NULL,'GFD','GFD','admin@vktori.com',NULL);
/*!40000 ALTER TABLE `communications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `company_profile`
--

DROP TABLE IF EXISTS `company_profile`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `company_profile` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `company_name` varchar(191) DEFAULT NULL,
  `address` varchar(191) DEFAULT NULL,
  `phone` varchar(191) DEFAULT NULL,
  `email` varchar(191) DEFAULT NULL,
  `website` varchar(191) DEFAULT NULL,
  `logo_url` varchar(191) DEFAULT NULL,
  `letterhead_url` varchar(191) DEFAULT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `company_profile`
--

LOCK TABLES `company_profile` WRITE;
/*!40000 ALTER TABLE `company_profile` DISABLE KEYS */;
INSERT INTO `company_profile` VALUES (1,'Victoria Tulsidas ','750 San Vincente Blvd, Suite 800\nWest Hollywood, CA 90069','1234567890','info@victoriatulsidaslaw.com','https://victoriatulsidaslaw.com','/uploads/company/1783336593466-WhatsApp_Image_2026-04-13_at_11.01.36_AM-Photoroom-CIGkVcG_.png',NULL,'2026-06-23 07:55:16.699','2026-07-06 11:24:16.194');
/*!40000 ALTER TABLE `company_profile` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `conflict_checks`
--

DROP TABLE IF EXISTS `conflict_checks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `conflict_checks` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `prospective_client_name` varchar(191) NOT NULL,
  `opposing_party_name` varchar(191) NOT NULL,
  `result` varchar(191) NOT NULL,
  `matches` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`matches`)),
  `created_by_user_id` int(11) NOT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  PRIMARY KEY (`id`),
  KEY `conflict_checks_created_by_user_id_fkey` (`created_by_user_id`),
  CONSTRAINT `conflict_checks_created_by_user_id_fkey` FOREIGN KEY (`created_by_user_id`) REFERENCES `users` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `conflict_checks`
--

LOCK TABLES `conflict_checks` WRITE;
/*!40000 ALTER TABLE `conflict_checks` DISABLE KEYS */;
/*!40000 ALTER TABLE `conflict_checks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `custom_field_definitions`
--

DROP TABLE IF EXISTS `custom_field_definitions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `custom_field_definitions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(191) NOT NULL,
  `type` varchar(191) NOT NULL,
  `options` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`options`)),
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `custom_field_definitions`
--

LOCK TABLES `custom_field_definitions` WRITE;
/*!40000 ALTER TABLE `custom_field_definitions` DISABLE KEYS */;
INSERT INTO `custom_field_definitions` VALUES (1,'Settlement Goal','currency',NULL,1,'2026-06-20 10:37:30.217','2026-06-23 07:45:51.185'),(2,'Statute of Limitations','date',NULL,1,'2026-06-20 10:37:30.221','2026-06-20 10:37:30.221'),(3,'Court Jurisdiction','text',NULL,1,'2026-06-20 10:37:30.225','2026-06-20 10:37:30.225');
/*!40000 ALTER TABLE `custom_field_definitions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `document_categories`
--

DROP TABLE IF EXISTS `document_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `document_categories` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(191) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `document_categories_name_key` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `document_categories`
--

LOCK TABLES `document_categories` WRITE;
/*!40000 ALTER TABLE `document_categories` DISABLE KEYS */;
INSERT INTO `document_categories` VALUES (1,'Pleadings',1,'2026-06-22 05:43:05.419','2026-06-22 05:43:05.419'),(2,'Motions',1,'2026-06-22 05:43:05.447','2026-06-22 05:43:05.447'),(3,'Discovery',1,'2026-06-22 05:43:05.451','2026-06-22 05:43:05.451'),(4,'Medical Records',1,'2026-06-22 05:43:05.455','2026-06-22 05:43:05.455'),(5,'Evidence',1,'2026-06-22 05:43:05.461','2026-06-22 05:43:05.461'),(6,'Contracts',1,'2026-06-22 05:43:05.464','2026-06-22 05:43:05.464'),(7,'Invoices',1,'2026-06-22 05:43:05.467','2026-06-22 05:43:05.467'),(8,'Correspondence',1,'2026-06-22 05:43:05.471','2026-06-22 05:43:05.471'),(9,'Other',1,'2026-06-22 05:43:05.474','2026-06-22 05:43:05.474');
/*!40000 ALTER TABLE `document_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `documents`
--

DROP TABLE IF EXISTS `documents`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `documents` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `matter_id` int(11) NOT NULL,
  `uploaded_by_user_id` int(11) NOT NULL,
  `file_name` varchar(191) NOT NULL,
  `original_name` varchar(191) NOT NULL,
  `mime_type` varchar(191) NOT NULL,
  `file_path` varchar(191) NOT NULL,
  `file_size` int(11) NOT NULL,
  `visibility` enum('internal','client_shared','client_visible') NOT NULL DEFAULT 'internal',
  `category` varchar(191) DEFAULT NULL,
  `is_signature_required` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL,
  `folder_id` int(11) DEFAULT NULL,
  `folder_path` varchar(191) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `documents_matter_id_fkey` (`matter_id`),
  KEY `documents_uploaded_by_user_id_fkey` (`uploaded_by_user_id`),
  KEY `documents_folder_id_fkey` (`folder_id`),
  CONSTRAINT `documents_folder_id_fkey` FOREIGN KEY (`folder_id`) REFERENCES `folders` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `documents_matter_id_fkey` FOREIGN KEY (`matter_id`) REFERENCES `matters` (`id`) ON UPDATE CASCADE,
  CONSTRAINT `documents_uploaded_by_user_id_fkey` FOREIGN KEY (`uploaded_by_user_id`) REFERENCES `users` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `documents`
--

LOCK TABLES `documents` WRITE;
/*!40000 ALTER TABLE `documents` DISABLE KEYS */;
INSERT INTO `documents` VALUES (1,2,1,'1783336897888-hcm_db.sql','hcm_db.sql','application/octet-stream','I:\\legal case sonu\\legel-backend\\uploads\\documents\\1783336897888-hcm_db.sql',67926,'internal','General',0,'2026-07-06 11:21:37.891','2026-07-06 11:21:37.891',NULL,NULL),(2,2,1,'1783339547316-WhatsApp_Image_2026-04-13_at_11.01.36_AM-Photoroom-CIGkVcG_.png','WhatsApp Image 2026-04-13 at 11.01.36 AM-Photoroom-CIGkVcG_.png','image/png','I:\\legal case sonu\\legel-backend\\uploads\\documents\\1783339547316-WhatsApp_Image_2026-04-13_at_11.01.36_AM-Photoroom-CIGkVcG_.png',2521905,'client_shared','Email Attachment',0,'2026-07-06 12:05:47.329','2026-07-06 12:05:47.329',NULL,NULL),(3,2,1,'1783590840938-draft_14.pdf','draft_14.pdf','application/pdf','I:\\legal case sonu\\legel-backend\\uploads\\documents\\1783590840938-draft_14.pdf',3012418,'internal','General',0,'2026-07-09 09:54:00.958','2026-07-09 09:54:00.958',NULL,NULL),(4,5,1,'1783592292137-draft_5.pdf','draft_5.pdf','application/pdf','I:\\legal case sonu\\legel-backend\\uploads\\documents\\1783592292137-draft_5.pdf',3012321,'internal','Court order',0,'2026-07-09 10:18:12.152','2026-07-09 10:18:12.152',NULL,NULL);
/*!40000 ALTER TABLE `documents` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `drafts`
--

DROP TABLE IF EXISTS `drafts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `drafts` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `matter_id` int(11) NOT NULL,
  `title` varchar(191) NOT NULL,
  `category` varchar(191) DEFAULT NULL,
  `content` longtext DEFAULT NULL,
  `status` enum('draft','ready','sent_for_signature','signed') NOT NULL DEFAULT 'draft',
  `created_by_user_id` int(11) NOT NULL,
  `last_updated_by_user_id` int(11) DEFAULT NULL,
  `sent_for_signature_at` datetime(3) DEFAULT NULL,
  `signed_at` datetime(3) DEFAULT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL,
  `signed_document_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `drafts_matter_id_fkey` (`matter_id`),
  KEY `drafts_created_by_user_id_fkey` (`created_by_user_id`),
  KEY `drafts_last_updated_by_user_id_fkey` (`last_updated_by_user_id`),
  CONSTRAINT `drafts_created_by_user_id_fkey` FOREIGN KEY (`created_by_user_id`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  CONSTRAINT `drafts_last_updated_by_user_id_fkey` FOREIGN KEY (`last_updated_by_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `drafts_matter_id_fkey` FOREIGN KEY (`matter_id`) REFERENCES `matters` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `drafts`
--

LOCK TABLES `drafts` WRITE;
/*!40000 ALTER TABLE `drafts` DISABLE KEYS */;
INSERT INTO `drafts` VALUES (1,2,'qwerty','agreement','qwerty\nasvdfg','draft',1,1,NULL,NULL,'2026-07-06 09:38:28.524','2026-07-06 09:38:28.524',NULL),(2,2,'4edrftgyhuygtiyjgtbvtrvdcrtfgvctrfvcrt','court_form','hngbghn','draft',1,1,NULL,NULL,'2026-07-06 09:51:23.685','2026-07-06 09:51:23.685',NULL),(3,2,'court form','court_form','testing','draft',1,1,NULL,NULL,'2026-07-06 10:30:29.814','2026-07-06 10:30:53.742',NULL),(4,2,'CONTRACT ','contract','A contract is an agreement that specifies certain legally enforceable rights and obligations pertaining to two or more parties. A contract typically involves consent to transfer of goods, services, money, or promise to transfer any of those at a future date.\n\n\n\nA contract is an agreement that specifies certain legally enforceable rights and obligations pertaining to two or more parties. A contract typically involves consent to transfer of goods, services, money, or promise to transfer any of those at a future date.','draft',1,1,NULL,NULL,'2026-07-06 11:19:51.146','2026-07-06 11:19:51.146',NULL),(5,3,'CONTRACT ','contract','A contract is an agreement that specifies certain legally enforceable rights and obligations pertaining to two or more parties. A contract typically involves consent to transfer of goods, services, money, or promise to transfer any of those at a future date.\n\n\n\nA contract is an agreement that specifies certain legally enforceable rights and obligations pertaining to two or more parties. A contract typically involves consent to transfer of goods, services, money, or promise to transfer any of those at a future date.','draft',1,1,NULL,NULL,'2026-07-06 11:33:52.498','2026-07-06 11:33:52.498',NULL),(6,5,'CONTRACT ','contract','A contract is an agreement that specifies certain legally enforceable rights and obligations pertaining to two or more parties. A contract typically involves consent to transfer of goods, services, money, or promise to transfer any of those at a future date.\n\n\n\nA contract is an agreement that specifies certain legally enforceable rights and obligations pertaining to two or more parties. A contract typically involves consent to transfer of goods, services, money, or promise to transfer any of those at a future date.','draft',1,1,NULL,NULL,'2026-07-09 07:15:32.464','2026-07-09 07:15:32.464',NULL),(7,5,'test','letter','trt','draft',1,NULL,NULL,NULL,'2026-07-09 07:24:11.475','2026-07-09 07:24:11.475',NULL),(8,5,'testing','agreement','A content template is a standardized blueprint for web pages, articles, or documents. It acts as a paragraph-level guide for writers and designers, detailing required headings, word counts, and formatting. By streamlining content creation, it ensures brand consistency and efficiency across your digital platforms.Why use a content template?Efficiency: Eliminates the guesswork of starting from a blank slate.Consistency: Ensures every published page follows the same structural and stylistic rules.SEO & UX: Provides clear guidelines for meta descriptions, image placement, and content hierarchy.Standard Blog & Article Template StructureWhen drafting a blog post, a standard template organizes information into these core building blocks:Working Title: A placeholder for the main headline.Target Keywords: Specific SEO phrases to include in the copy.Introduction ($50$ - $100$ words): The hook and thesis statement.','draft',1,1,NULL,NULL,'2026-07-09 07:25:13.471','2026-07-09 07:25:13.471',NULL),(9,5,'testing','letter','A content template is a standardized blueprint for web pages, articles, or documents. It acts as a paragraph-level guide for writers and designers, detailing required headings, word counts, and formatting. By streamlining content creation, it ensures brand consistency and efficiency across your digital platforms.Why use a content template?Efficiency: Eliminates the guesswork of starting from a blank slate.Consistency: Ensures every published page follows the same structural and stylistic rules.SEO & UX: Provides clear guidelines for meta descriptions, image placement, and content hierarchy.Standard Blog & Article Template StructureWhen drafting a blog post, a standard template organizes information into these core building blocks:Working Title: A placeholder for the main headline.Target Keywords: Specific SEO phrases to include in the copy.Introduction ($50$ - $100$ words): The hook and thesis statement.','draft',1,NULL,NULL,NULL,'2026-07-09 07:58:10.260','2026-07-09 10:54:45.471',NULL),(10,4,'testing','agreement','A content template is a standardized blueprint for web pages, articles, or documents. It acts as a paragraph-level guide for writers and designers, detailing required headings, word counts, and formatting. By streamlining content creation, it ensures brand consistency and efficiency across your digital platforms.Why use a content template?Efficiency: Eliminates the guesswork of starting from a blank slate.Consistency: Ensures every published page follows the same structural and stylistic rules.SEO & UX: Provides clear guidelines for meta descriptions, image placement, and content hierarchy.Standard Blog & Article Template StructureWhen drafting a blog post, a standard template organizes information into these core building blocks:Working Title: A placeholder for the main headline.Target Keywords: Specific SEO phrases to include in the copy.Introduction ($50$ - $100$ words): The hook and thesis statement.','draft',1,1,NULL,NULL,'2026-07-09 08:36:45.064','2026-07-09 08:36:45.064',NULL),(11,4,'qwerty','agreement','qwerty\nasvdfg','sent_for_signature',1,1,'2026-07-09 09:50:21.941',NULL,'2026-07-09 08:40:46.955','2026-07-09 09:50:21.942',NULL),(12,4,'hj','letter','# Implementation Plan - Reusable Legal Document Templates (Strict Scope)\n\nThis plan details how we will enhance the existing template and draft functionality without introducing new tables, new sidebars, or redesigning the UI.\n\n## Proposed Changes\n\n### [legel-backend]\n\n#### [MODIFY] [schema.prisma](file:///i:/legal%20case%20sonu/legel-backend/prisma/schema.prisma)\n1. Add `description` (`String? @db.Text`) and `is_active` (`Boolean @default(true)`) fields to the existing `Template` model.\n\n#### [MODIFY] [drafts.service.js](file:///i:/legal%20case%20sonu/legel-backend/src/modules/drafts/drafts.service.js)\n1. Add a helper function `resolveTemplateVariables(content, draft, matter, company)` to dynamically replace variables during PDF generation:\n   - `{{FirmName}}` -> `company.company_name`\n   - `{{AttorneyName}}` -> `matter.assigned_lawyer?.full_name`\n   - `{{MatterNumber}}` -> `matter.matter_number`\n   - `{{MatterTitle}}` -> `matter.title`\n   - `{{PartyName}}`, `{{RecipientName}}` -> `matter.client?.full_name`\n   - `{{RecipientAddress}}` -> Full multiline address of client\n   - `{{TodayDate}}` -> Today\'s formatted date\n   - `{{CaseNumber}}` -> `matter.case_number` or `matter.matter_number`\n   - `{{CourtName}}` -> `matter.court_name`\n2. Integrate this helper in both PDF generation template branches (letterhead and burgundy wave) so variables are resolved only when generating the PDF.\n\n#### [MODIFY] [templates.service.js](file:///i:/legal%20case%20sonu/legel-backend/src/modules/templates/templates.service.js)\n1. Update `getAll` to filter out templates where `is_active` is `false` when queried by non-admin users (or retrieve all and filter as appropriate).\n2. Support `description` and `is_active` fields in `create` and `update` methods.\n3. Add `duplicate(id, user)` method to clone a template:\n   - Sets title to `[Original Title] (Copy)`.\n   - Copies description, category, content, practice area, matter type, and status.\n\n#### [MODIFY] [templates.controller.js](file:///i:/legal%20case%20sonu/legel-backend/src/modules/templates/templates.controller.js)\n1. Implement `duplicate` controller.\n\n#### [MODIFY] [templates.routes.js](file:///i:/legal%20case%20sonu/legel-backend/src/modules/templates/templates.routes.js)\n1. Add `POST /templates/:id/duplicate` endpoint.\n\n---\n\n### [frontend]\n\n#### [MODIFY] [api.js](file:///i:/legal%20case%20sonu/frontend/src/services/api.js)\n1. Add template duplicate endpoint:\n   `duplicate: (id) => request(\\`/templates/\\${id}/duplicate\\`, { method: \'POST\', body: {} })`\n\n#### [MODIFY] [App.jsx](file:///i:/legal%20case%20sonu/frontend/src/App.jsx)\n1. **Create Draft Workflow**: Update the \"Create New Draft\" modal to let the user select a template from a dropdown (if starting from a template), copy the content verbatim, and save.\n2. **Template Creation Modal (`add-template`)**: Add inputs for `description` and `is_active` status.\n3. **Template Editing Modal (`edit-template`)**: Implement new modal with same fields for updating existing templates.\n4. **API Submit Hooks**: Support `edit-template` and `duplicate` in modal state machine.\n\n#### [MODIFY] [AdminPages.jsx](file:///i:/legal%20case%20sonu/frontend/src/pages/AdminPages.jsx)\n1. **`TemplateLibrary`**: Enhance the modal lists to:\n   - Display each template\'s `description`.\n   - Provide **Edit**, **Duplicate**, and **Delete** actions next to each template item.\n   - Refilter dynamically on status, search, and category.\n\n---\n\n## Verification Plan\n\n1. Execute prisma schema update: `npx prisma db push`.\n2. Verify creating a blank draft works.\n3. Verify creating a draft from a template copies content with variables (`{{FirmName}}`, etc.) intact in the editor.\n4. Export the draft as PDF and verify placeholders resolve correctly.\n5. Verify template duplicate and search functionality.\n','draft',1,1,NULL,NULL,'2026-07-09 08:51:24.096','2026-07-09 08:51:24.096',NULL),(13,4,'notice','notice','proceed \nor command se work mt krna files me krna taki me reject undo kru to code vaps vesa hi ho jaye\nand do not toouch anything else\n','draft',1,1,NULL,NULL,'2026-07-09 09:03:41.136','2026-07-09 09:03:41.136',NULL),(14,4,'rt','contract','Ye prompt use karo. Ye **strictly sirf Letter Preview ko polish karega**. Kisi aur module ko touch nahi karega.\n\n\n---\n\n# Deliverable\n\nRefine only the **Letter Preview layout** to a polished, professional legal document standard.\n\nThe implementation must remain isolated, minimal, production-safe, ','draft',1,1,NULL,NULL,'2026-07-09 09:44:15.192','2026-07-09 09:44:15.192',NULL);
/*!40000 ALTER TABLE `drafts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `event_attendees`
--

DROP TABLE IF EXISTS `event_attendees`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `event_attendees` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `event_id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `email` varchar(191) DEFAULT NULL,
  `status` varchar(191) NOT NULL DEFAULT 'pending',
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  PRIMARY KEY (`id`),
  KEY `event_attendees_event_id_fkey` (`event_id`),
  KEY `event_attendees_user_id_fkey` (`user_id`),
  CONSTRAINT `event_attendees_event_id_fkey` FOREIGN KEY (`event_id`) REFERENCES `calendar_events` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `event_attendees_user_id_fkey` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `event_attendees`
--

LOCK TABLES `event_attendees` WRITE;
/*!40000 ALTER TABLE `event_attendees` DISABLE KEYS */;
INSERT INTO `event_attendees` VALUES (1,14,3,NULL,'pending','2026-07-10 07:15:10.012'),(2,14,NULL,'client@vktori.com','pending','2026-07-10 07:15:10.012'),(3,15,4,NULL,'pending','2026-07-10 07:29:41.141'),(4,15,3,NULL,'pending','2026-07-10 07:29:41.141'),(5,15,2,NULL,'pending','2026-07-10 07:29:41.141'),(6,15,1,NULL,'pending','2026-07-10 07:29:41.141'),(7,15,NULL,'admin@vktori.com','pending','2026-07-10 07:29:41.141'),(8,15,NULL,'lawyer@vktori.com','pending','2026-07-10 07:29:41.141'),(9,15,NULL,'client@vktori.com','pending','2026-07-10 07:29:41.141');
/*!40000 ALTER TABLE `event_attendees` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `folders`
--

DROP TABLE IF EXISTS `folders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `folders` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(191) NOT NULL,
  `matter_id` int(11) DEFAULT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  PRIMARY KEY (`id`),
  KEY `folders_matter_id_fkey` (`matter_id`),
  CONSTRAINT `folders_matter_id_fkey` FOREIGN KEY (`matter_id`) REFERENCES `matters` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `folders`
--

LOCK TABLES `folders` WRITE;
/*!40000 ALTER TABLE `folders` DISABLE KEYS */;
/*!40000 ALTER TABLE `folders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `generic_activities`
--

DROP TABLE IF EXISTS `generic_activities`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `generic_activities` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(191) NOT NULL,
  `type` varchar(191) NOT NULL,
  `description` text DEFAULT NULL,
  `status` varchar(191) DEFAULT 'Open',
  `created_by` int(11) DEFAULT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `generic_activities`
--

LOCK TABLES `generic_activities` WRITE;
/*!40000 ALTER TABLE `generic_activities` DISABLE KEYS */;
INSERT INTO `generic_activities` VALUES (4,'testing','Follow-up','','Open',1,'2026-07-10 11:08:07.638','2026-07-10 11:08:07.638');
/*!40000 ALTER TABLE `generic_activities` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `invoice_items`
--

DROP TABLE IF EXISTS `invoice_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `invoice_items` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `invoice_id` int(11) NOT NULL,
  `description` varchar(191) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  PRIMARY KEY (`id`),
  KEY `invoice_items_invoice_id_fkey` (`invoice_id`),
  CONSTRAINT `invoice_items_invoice_id_fkey` FOREIGN KEY (`invoice_id`) REFERENCES `invoices` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=81 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `invoice_items`
--

LOCK TABLES `invoice_items` WRITE;
/*!40000 ALTER TABLE `invoice_items` DISABLE KEYS */;
INSERT INTO `invoice_items` VALUES (7,2,'Legal Services: 0.1 hrs',9.80,'2026-07-06 09:29:43.178'),(8,2,'Legal Services: 0.1 hrs',9.80,'2026-07-06 09:33:12.725'),(9,2,'Legal Services: 0.1 hrs',9.80,'2026-07-06 09:33:44.788'),(10,2,'Legal Services: 0.1 hrs',9.80,'2026-07-06 09:38:44.380'),(11,2,'Legal Services: 0.1 hrs',9.80,'2026-07-06 09:56:02.211'),(12,2,'Legal Services: 0.2 hrs',19.60,'2026-07-06 10:08:24.802'),(13,2,'Legal Services: 0.1 hrs',9.80,'2026-07-06 10:09:33.232'),(14,2,'Legal Services: 0.2 hrs',19.60,'2026-07-06 10:19:21.734'),(15,2,'Legal Services: 0.1 hrs',9.80,'2026-07-06 10:23:00.247'),(16,2,'Legal Services: 0.1 hrs',9.80,'2026-07-06 10:23:32.016'),(17,2,'Legal Services: 0.1 hrs',9.80,'2026-07-06 10:23:48.792'),(18,2,'Legal Services: 0.1 hrs',9.80,'2026-07-06 10:24:20.980'),(19,2,'Legal Services: 0.1 hrs',9.80,'2026-07-06 10:24:53.389'),(20,2,'Legal Services: 0.1 hrs',9.80,'2026-07-06 10:26:29.329'),(21,2,'Legal Services: 0.1 hrs',9.80,'2026-07-06 10:27:39.848'),(22,2,'Legal Services: 0.1 hrs',9.80,'2026-07-06 10:28:06.425'),(23,2,'Legal Services: 0.1 hrs',9.80,'2026-07-06 10:29:36.008'),(24,2,'Legal Services: 0.1 hrs',9.80,'2026-07-06 10:29:52.371'),(25,2,'Legal Services: 0.1 hrs',9.80,'2026-07-06 10:33:16.156'),(26,2,'Legal Services: 0.1 hrs',9.80,'2026-07-06 11:07:38.917'),(27,2,'Legal Services: 0.1 hrs',9.80,'2026-07-06 11:12:04.125'),(28,2,'Legal Services: 0.1 hrs',10.00,'2026-07-06 11:20:15.644'),(29,2,'Legal Services: 0.1 hrs',10.00,'2026-07-06 11:23:54.496'),(30,3,'Legal Services: 0.1 hrs',10.00,'2026-07-06 11:38:04.041'),(31,3,'Legal Services: 0.1 hrs',10.00,'2026-07-06 11:38:58.046'),(32,3,'Legal Services: 0.1 hrs',10.00,'2026-07-06 11:39:18.064'),(33,3,'Legal Services: 0.1 hrs',10.00,'2026-07-06 11:39:30.218'),(34,2,'Legal Services: 0.1 hrs',10.00,'2026-07-06 11:40:13.922'),(35,3,'Legal Services: 0.1 hrs',10.00,'2026-07-06 11:43:00.202'),(36,3,'Legal Services: 0.1 hrs',10.00,'2026-07-06 11:44:56.323'),(37,3,'Legal Services: 0.1 hrs',10.00,'2026-07-06 11:45:35.779'),(38,2,'Legal Services: 0.1 hrs',10.00,'2026-07-06 11:49:01.390'),(39,3,'Legal Services: 0.1 hrs',10.00,'2026-07-06 11:53:48.139'),(40,3,'Legal Services: 0.1 hrs',10.00,'2026-07-06 12:02:02.283'),(41,2,'Legal Services: 0.1 hrs',10.00,'2026-07-06 12:06:13.824'),(42,3,'Legal Services: 0.1 hrs',10.00,'2026-07-09 06:54:58.406'),(43,4,'Legal Services: 0.1 hrs',10.00,'2026-07-09 07:03:55.540'),(44,4,'Legal Services: 0.9 hrs',90.00,'2026-07-09 07:55:32.074'),(45,4,'Legal Services: 0.1 hrs',10.00,'2026-07-09 07:56:04.996'),(46,4,'Legal Services: 0.1 hrs',10.00,'2026-07-09 07:57:22.594'),(47,5,'Legal Services: 0.7 hrs',70.00,'2026-07-09 08:35:14.422'),(48,4,'Legal Services: 0.3 hrs',30.00,'2026-07-09 08:49:58.988'),(49,4,'Legal Services: 0.1 hrs',10.00,'2026-07-09 08:50:12.989'),(50,4,'Legal Services: 0.2 hrs',20.00,'2026-07-09 08:57:02.987'),(51,4,'Legal Services: 0.6 hrs',60.00,'2026-07-09 09:28:27.896'),(52,4,'Legal Services: 0.1 hrs',10.00,'2026-07-09 09:28:28.395'),(53,4,'Legal Services: 0.1 hrs',10.00,'2026-07-09 09:28:28.622'),(54,4,'Legal Services: 0.1 hrs',10.00,'2026-07-09 09:28:28.919'),(55,4,'Legal Services: 0.1 hrs',10.00,'2026-07-09 09:28:29.299'),(56,4,'Legal Services: 0.2 hrs',20.00,'2026-07-09 09:35:51.861'),(57,4,'Legal Services: 0.1 hrs',10.00,'2026-07-09 09:35:52.771'),(58,4,'Legal Services: 0.1 hrs',10.00,'2026-07-09 09:35:53.334'),(59,4,'Legal Services: 0.1 hrs',10.00,'2026-07-09 09:35:53.871'),(60,4,'Legal Services: 2.5 hrs',250.00,'2026-07-09 12:04:36.859'),(61,5,'Legal Services: 0.1 hrs',10.00,'2026-07-09 12:38:43.134'),(62,5,'Legal Services: 0.1 hrs',10.00,'2026-07-09 12:40:36.059'),(63,5,'Legal Services: 0.3 hrs',30.00,'2026-07-09 12:58:45.115'),(64,2,'Legal Services: 0.1 hrs',10.00,'2026-07-09 13:02:03.815'),(65,3,'Legal Services: 0.1 hrs',10.00,'2026-07-09 13:06:45.067'),(66,2,'Legal Services: 0.1 hrs',10.00,'2026-07-09 13:11:14.720'),(67,4,'Legal Services: 0.1 hrs',10.00,'2026-07-09 13:20:38.459'),(68,5,'Legal Services: 0.1 hrs',10.00,'2026-07-09 13:20:53.944'),(69,3,'Legal Services: 0.1 hrs',10.00,'2026-07-10 07:43:27.141'),(70,3,'Legal Services: 0.1 hrs',10.00,'2026-07-10 07:44:39.550'),(71,3,'Legal Services: 0.1 hrs',10.00,'2026-07-10 07:44:41.065'),(72,3,'Legal Services: 0.1 hrs',10.00,'2026-07-10 07:44:41.875'),(73,3,'Legal Services: 0.1 hrs',10.00,'2026-07-10 07:44:55.088'),(74,5,'Legal Services: 0.1 hrs',10.00,'2026-07-10 07:46:47.400'),(75,3,'Legal Services: 0.8 hrs',80.00,'2026-07-10 08:38:13.194'),(76,4,'Legal Services: 0.1 hrs',10.00,'2026-07-10 08:39:06.247'),(77,5,'Legal Services: 0.1 hrs',10.00,'2026-07-10 09:11:40.351'),(78,3,'Legal Services: 0.1 hrs',10.00,'2026-07-10 09:50:13.143'),(79,5,'Legal Services: 20.6 hrs',2060.00,'2026-07-10 09:57:16.455'),(80,5,'Legal Services: 0.1 hrs',10.00,'2026-07-10 10:39:31.441');
/*!40000 ALTER TABLE `invoice_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `invoices`
--

DROP TABLE IF EXISTS `invoices`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `invoices` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `matter_id` int(11) NOT NULL,
  `invoice_number` varchar(191) NOT NULL,
  `description` text DEFAULT NULL,
  `amount` decimal(10,2) NOT NULL,
  `due_date` datetime(3) DEFAULT NULL,
  `status` enum('draft','unpaid','due','paid','overdue','void') NOT NULL DEFAULT 'draft',
  `issued_at` datetime(3) DEFAULT NULL,
  `paid_at` datetime(3) DEFAULT NULL,
  `created_by_user_id` int(11) NOT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL,
  `email_error` varchar(191) DEFAULT NULL,
  `email_status` varchar(191) DEFAULT NULL,
  `payment_link` varchar(191) DEFAULT NULL,
  `pdf_document_id` int(11) DEFAULT NULL,
  `sent_at` datetime(3) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `invoices_invoice_number_key` (`invoice_number`),
  KEY `invoices_matter_id_fkey` (`matter_id`),
  KEY `invoices_created_by_user_id_fkey` (`created_by_user_id`),
  CONSTRAINT `invoices_created_by_user_id_fkey` FOREIGN KEY (`created_by_user_id`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  CONSTRAINT `invoices_matter_id_fkey` FOREIGN KEY (`matter_id`) REFERENCES `matters` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `invoices`
--

LOCK TABLES `invoices` WRITE;
/*!40000 ALTER TABLE `invoices` DISABLE KEYS */;
INSERT INTO `invoices` VALUES (2,2,'INV-2026-0001','Consolidated billing for matter 2',295.40,'2026-07-11 09:29:43.161','draft',NULL,NULL,4,'2026-07-06 09:29:43.164','2026-07-09 13:11:14.725',NULL,NULL,NULL,NULL,NULL),(3,3,'INV-2026-0002','Consolidated billing for matter 3',250.00,'2026-07-11 11:38:04.030','draft',NULL,NULL,2,'2026-07-06 11:38:04.032','2026-07-10 09:50:13.148',NULL,NULL,NULL,NULL,NULL),(4,4,'INV-2026-0003','Consolidated billing for matter 4',600.00,'2026-07-14 07:03:55.531','draft',NULL,NULL,2,'2026-07-09 07:03:55.532','2026-07-10 08:39:06.254',NULL,NULL,NULL,NULL,NULL),(5,5,'INV-2026-0004','Consolidated billing for matter 5',2220.00,'2026-07-14 08:35:14.412','draft',NULL,NULL,2,'2026-07-09 08:35:14.414','2026-07-10 10:39:31.455',NULL,NULL,NULL,NULL,NULL),(6,2,'INV-1783601955265','u',500.00,'2026-07-09 00:00:00.000','draft',NULL,NULL,1,'2026-07-09 12:59:15.271','2026-07-09 12:59:15.271',NULL,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `invoices` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lawyers`
--

DROP TABLE IF EXISTS `lawyers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `lawyers` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `display_name` varchar(191) NOT NULL,
  `practice_focus` varchar(191) DEFAULT NULL,
  `phone` varchar(191) DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `lawyers_user_id_key` (`user_id`),
  CONSTRAINT `lawyers_user_id_fkey` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lawyers`
--

LOCK TABLES `lawyers` WRITE;
/*!40000 ALTER TABLE `lawyers` DISABLE KEYS */;
INSERT INTO `lawyers` VALUES (1,2,'John Doe, Esq.','Civil Litigation',NULL,1,'2026-04-21 12:47:06.274','2026-04-21 12:47:06.274'),(2,1,'Victoria Admin',NULL,NULL,1,'2026-06-24 09:30:07.974','2026-06-24 09:30:07.974');
/*!40000 ALTER TABLE `lawyers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `leads`
--

DROP TABLE IF EXISTS `leads`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `leads` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `full_name` varchar(191) NOT NULL,
  `email` varchar(191) NOT NULL,
  `phone` varchar(191) DEFAULT NULL,
  `matter_type` varchar(191) DEFAULT NULL,
  `practice_area` varchar(191) DEFAULT NULL,
  `source` varchar(191) DEFAULT NULL,
  `message` text DEFAULT NULL,
  `status` enum('new','screening','consultation_set','retained','declined','archived') NOT NULL DEFAULT 'new',
  `notes` text DEFAULT NULL,
  `created_by_user_id` int(11) DEFAULT NULL,
  `converted_client_id` int(11) DEFAULT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `leads_created_by_user_id_fkey` (`created_by_user_id`),
  KEY `leads_converted_client_id_fkey` (`converted_client_id`),
  CONSTRAINT `leads_converted_client_id_fkey` FOREIGN KEY (`converted_client_id`) REFERENCES `clients` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `leads_created_by_user_id_fkey` FOREIGN KEY (`created_by_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `leads`
--

LOCK TABLES `leads` WRITE;
/*!40000 ALTER TABLE `leads` DISABLE KEYS */;
INSERT INTO `leads` VALUES (1,'hon doe','hon@gmail.com','852.472587','accident','accident','website','qwerty','new','asdffdsa',1,NULL,'2026-07-06 11:21:05.414','2026-07-06 11:21:05.414');
/*!40000 ALTER TABLE `leads` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `matter_custom_field_values`
--

DROP TABLE IF EXISTS `matter_custom_field_values`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `matter_custom_field_values` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `matter_id` int(11) NOT NULL,
  `field_definition_id` int(11) NOT NULL,
  `value` text DEFAULT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `matter_custom_field_values_matter_id_field_definition_id_key` (`matter_id`,`field_definition_id`),
  KEY `matter_custom_field_values_field_definition_id_fkey` (`field_definition_id`),
  CONSTRAINT `matter_custom_field_values_field_definition_id_fkey` FOREIGN KEY (`field_definition_id`) REFERENCES `custom_field_definitions` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `matter_custom_field_values`
--

LOCK TABLES `matter_custom_field_values` WRITE;
/*!40000 ALTER TABLE `matter_custom_field_values` DISABLE KEYS */;
INSERT INTO `matter_custom_field_values` VALUES (4,2,1,'234','2026-07-06 09:27:20.757','2026-07-06 11:48:57.175'),(5,2,2,'2026-07-15','2026-07-06 09:27:20.765','2026-07-06 11:48:57.177'),(6,2,3,'dhgsdh','2026-07-06 09:27:20.771','2026-07-06 11:48:57.180'),(7,3,1,'','2026-07-06 11:33:30.939','2026-07-06 11:51:44.462'),(8,3,2,'2026-07-06','2026-07-06 11:33:30.941','2026-07-06 11:51:44.465'),(9,3,3,'test','2026-07-06 11:33:30.943','2026-07-06 11:51:44.469'),(10,4,1,'56','2026-07-09 07:03:13.834','2026-07-10 08:39:04.134'),(11,4,2,'2026-07-27','2026-07-09 07:03:13.837','2026-07-10 08:39:04.137'),(12,4,3,'trty','2026-07-09 07:03:13.839','2026-07-10 08:39:04.140'),(13,5,1,'','2026-07-09 07:11:12.229','2026-07-09 07:11:12.229'),(14,5,2,'','2026-07-09 07:11:12.231','2026-07-09 07:11:12.231'),(15,5,3,'','2026-07-09 07:11:12.235','2026-07-09 07:11:12.235');
/*!40000 ALTER TABLE `matter_custom_field_values` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `matter_status_history`
--

DROP TABLE IF EXISTS `matter_status_history`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `matter_status_history` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `matter_id` int(11) NOT NULL,
  `old_status` enum('pending','active','completed') NOT NULL,
  `new_status` enum('pending','active','completed') NOT NULL,
  `changed_by_user_id` int(11) NOT NULL,
  `note` text DEFAULT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  PRIMARY KEY (`id`),
  KEY `matter_status_history_matter_id_fkey` (`matter_id`),
  CONSTRAINT `matter_status_history_matter_id_fkey` FOREIGN KEY (`matter_id`) REFERENCES `matters` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `matter_status_history`
--

LOCK TABLES `matter_status_history` WRITE;
/*!40000 ALTER TABLE `matter_status_history` DISABLE KEYS */;
INSERT INTO `matter_status_history` VALUES (1,3,'pending','active',1,NULL,'2026-07-06 11:45:05.869'),(2,4,'pending','completed',2,NULL,'2026-07-10 08:39:04.131');
/*!40000 ALTER TABLE `matter_status_history` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `matters`
--

DROP TABLE IF EXISTS `matters`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `matters` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `matter_number` varchar(191) NOT NULL,
  `title` varchar(191) NOT NULL,
  `client_id` int(11) NOT NULL,
  `assigned_lawyer_id` int(11) DEFAULT NULL,
  `practice_area` varchar(191) NOT NULL,
  `matter_type` varchar(191) NOT NULL,
  `opposing_party_name` varchar(191) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `status` enum('pending','active','completed') NOT NULL DEFAULT 'pending',
  `opened_at` datetime(3) DEFAULT NULL,
  `closed_at` datetime(3) DEFAULT NULL,
  `created_by_user_id` int(11) NOT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL,
  `next_hearing` datetime(3) DEFAULT NULL,
  `case_number` varchar(191) DEFAULT NULL,
  `court_address` varchar(191) DEFAULT NULL,
  `court_name` varchar(191) DEFAULT NULL,
  `date_of_loss` datetime(3) DEFAULT NULL,
  `initial_filing_date` datetime(3) DEFAULT NULL,
  `judge_name` varchar(191) DEFAULT NULL,
  `priority` varchar(191) NOT NULL DEFAULT 'medium',
  `trial_date` datetime(3) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `matters_matter_number_key` (`matter_number`),
  KEY `matters_client_id_fkey` (`client_id`),
  KEY `matters_assigned_lawyer_id_fkey` (`assigned_lawyer_id`),
  KEY `matters_created_by_user_id_fkey` (`created_by_user_id`),
  CONSTRAINT `matters_assigned_lawyer_id_fkey` FOREIGN KEY (`assigned_lawyer_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `matters_client_id_fkey` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON UPDATE CASCADE,
  CONSTRAINT `matters_created_by_user_id_fkey` FOREIGN KEY (`created_by_user_id`) REFERENCES `users` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `matters`
--

LOCK TABLES `matters` WRITE;
/*!40000 ALTER TABLE `matters` DISABLE KEYS */;
INSERT INTO `matters` VALUES (2,'MT-00001','scxazcs',3,4,'Personal Injury','Personal Injury','hnvbg','dafrasf','pending','2026-07-13 00:00:00.000',NULL,1,'2026-07-06 09:27:20.334','2026-07-06 11:48:57.162','2026-07-16 00:00:00.000','wer23','dgxhbx','asdfs','2026-07-07 00:00:00.000','2026-07-02 00:00:00.000','wwqa','high','2026-07-03 00:00:00.000'),(3,'MT-00002','Accident',3,2,'accident','accident','ytn','qwerty test','active','2026-07-06 00:00:00.000',NULL,1,'2026-07-06 11:33:30.881','2026-07-06 11:51:44.455','2026-07-08 00:00:00.000','0002','asdf','abc','2026-07-06 00:00:00.000','2026-07-06 00:00:00.000','qwerty','high','2026-07-06 00:00:00.000'),(4,'MT-00003','defent',3,2,'Immigration','Immigration','trdrf','rfc','completed','2026-07-09 00:00:00.000',NULL,1,'2026-07-09 07:03:13.804','2026-07-10 08:39:04.121',NULL,'321','yrft','qwe','2026-07-31 00:00:00.000','2026-07-09 00:00:00.000','rtfc','high','2026-07-16 00:00:00.000'),(5,'MT-00004','plain',1,2,'Wrongful Death','Wrongful Death',NULL,NULL,'pending',NULL,NULL,1,'2026-07-09 07:11:12.211','2026-07-09 07:11:12.211',NULL,NULL,NULL,NULL,'2026-07-23 00:00:00.000','2026-07-09 00:00:00.000',NULL,'High',NULL);
/*!40000 ALTER TABLE `matters` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `notifications` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `title` varchar(191) NOT NULL,
  `message` varchar(191) NOT NULL,
  `type` varchar(191) NOT NULL,
  `reference_id` int(11) DEFAULT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT 0,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  PRIMARY KEY (`id`),
  KEY `notifications_user_id_fkey` (`user_id`),
  CONSTRAINT `notifications_user_id_fkey` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=59 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notifications`
--

LOCK TABLES `notifications` WRITE;
/*!40000 ALTER TABLE `notifications` DISABLE KEYS */;
INSERT INTO `notifications` VALUES (1,4,'Task Assigned','You have been assigned a new task: Prepare filing: Filing Deadline: grdfd','system',1,0,'2026-07-06 09:14:44.907'),(2,4,'Task Assigned','You have been assigned a new task: Submit filing: Filing Deadline: grdfd','system',1,0,'2026-07-06 09:14:44.937'),(3,4,'Critical Alert: Filing_deadline','New filing_deadline \"Filing Deadline: grdfd\" set for matter MT-00001.','deadline',1,0,'2026-07-06 09:14:44.965'),(4,4,'Task Assigned','You have been assigned a new task: Trial preparation: Trial: grdfd','system',1,0,'2026-07-06 09:14:45.021'),(5,4,'Task Assigned','You have been assigned a new task: Evidence review: Trial: grdfd','system',1,0,'2026-07-06 09:14:45.044'),(6,4,'Task Assigned','You have been assigned a new task: Prepare filing: Filing Deadline: scxazcs','system',2,0,'2026-07-06 09:27:20.466'),(7,4,'Task Assigned','You have been assigned a new task: Submit filing: Filing Deadline: scxazcs','system',2,0,'2026-07-06 09:27:20.563'),(8,4,'Critical Alert: Filing_deadline','New filing_deadline \"Filing Deadline: scxazcs\" set for matter MT-00001.','deadline',2,0,'2026-07-06 09:27:20.639'),(9,4,'Task Assigned','You have been assigned a new task: Trial preparation: Trial: scxazcs','system',2,0,'2026-07-06 09:27:20.715'),(10,4,'Task Assigned','You have been assigned a new task: Evidence review: Trial: scxazcs','system',2,0,'2026-07-06 09:27:20.740'),(11,4,'New Document Uploaded','A new document \"hcm_db.sql\" has been added to matter MT-00001.','document',2,0,'2026-07-06 11:21:37.900'),(12,2,'Task Assigned','You have been assigned a new task: Prepare filing: Filing Deadline: Accident','system',3,1,'2026-07-06 11:33:30.902'),(13,2,'Task Assigned','You have been assigned a new task: Submit filing: Filing Deadline: Accident','system',3,0,'2026-07-06 11:33:30.911'),(14,2,'Critical Alert: Filing_deadline','New filing_deadline \"Filing Deadline: Accident\" set for matter MT-00002.','deadline',3,0,'2026-07-06 11:33:30.916'),(15,2,'Task Assigned','You have been assigned a new task: Trial preparation: Trial: Accident','system',3,0,'2026-07-06 11:33:30.929'),(16,2,'Task Assigned','You have been assigned a new task: Evidence review: Trial: Accident','system',3,1,'2026-07-06 11:33:30.935'),(17,2,'Critical Alert: Hearing','New hearing \"Hearing: Accident\" set for matter MT-00002.','deadline',3,0,'2026-07-06 11:39:16.115'),(18,4,'Critical Alert: Hearing','New hearing \"Hearing: scxazcs\" set for matter MT-00001.','deadline',2,0,'2026-07-06 11:48:57.172'),(19,4,'New Message Received','Victoria Admin sent you a message regarding matter MT-00002.','system',3,0,'2026-07-06 12:00:09.198'),(20,4,'New Document Uploaded','A new document \"WhatsApp Image 2026-04-13 at 11.01.36 AM-Photoroom-CIGkVcG_.png\" has been added to matter MT-00001.','document',2,0,'2026-07-06 12:05:47.340'),(21,4,'New Message Received','Victoria Admin sent you a message regarding matter MT-00001.','system',2,0,'2026-07-06 12:05:47.353'),(22,2,'Critical Alert: Filing_deadline','New filing_deadline \"Filing Deadline: defent\" set for matter MT-00003.','deadline',4,0,'2026-07-09 07:03:13.823'),(23,2,'Critical Alert: Filing_deadline','New filing_deadline \"Filing Deadline: plain\" set for matter MT-00004.','deadline',5,1,'2026-07-09 07:11:12.224'),(25,4,'Court Alert: Hearing: scxazcs','Court appearance \"Hearing: scxazcs\" is in 7 days for Matter MT-00001','court_appearance',2,0,'2026-07-09 07:30:00.043'),(27,2,'Court Alert: Trial: defent','Court appearance \"Trial: defent\" is in 7 days for Matter MT-00003','court_appearance',4,1,'2026-07-09 07:30:00.052'),(28,3,'New Document Uploaded','A new document \"draft_14.pdf\" has been added to matter MT-00001.','document',2,0,'2026-07-09 09:54:00.968'),(29,4,'New Document Uploaded','A new document \"draft_14.pdf\" has been added to matter MT-00001.','document',2,0,'2026-07-09 09:54:00.971'),(31,3,'New Document Uploaded','A new document \"draft_5.pdf\" has been added to matter MT-00004.','document',5,0,'2026-07-09 10:18:12.161'),(33,2,'Task Assigned','You have been assigned a new task: Prepare appearance: etse','system',5,0,'2026-07-10 07:15:10.034'),(34,2,'Task Assigned','You have been assigned a new task: Review documents: etse','system',5,0,'2026-07-10 07:15:10.045'),(35,2,'Critical Alert: Hearing','New hearing \"etse\" set for matter MT-00004.','deadline',5,0,'2026-07-10 07:15:10.056'),(36,3,'Calendar Invitation: etse','You have been invited to an event scheduled for 7/10/2026.','system',14,0,'2026-07-10 07:15:10.060'),(37,2,'Task Assigned','You have been assigned a new task: Prepare appearance: hearing','system',3,0,'2026-07-10 07:29:41.155'),(38,2,'Task Assigned','You have been assigned a new task: Review documents: hearing','system',3,0,'2026-07-10 07:29:41.169'),(39,2,'Critical Alert: Hearing','New hearing \"hearing\" set for matter MT-00002.','deadline',3,0,'2026-07-10 07:29:41.173'),(40,4,'Calendar Invitation: hearing','You have been invited to an event scheduled for 7/17/2026.','system',15,0,'2026-07-10 07:29:41.178'),(41,3,'Calendar Invitation: hearing','You have been invited to an event scheduled for 7/17/2026.','system',15,0,'2026-07-10 07:29:41.181'),(42,2,'Calendar Invitation: hearing','You have been invited to an event scheduled for 7/17/2026.','system',15,0,'2026-07-10 07:29:41.184'),(43,1,'Court Alert: etse','Court appearance \"etse\" is in 1 day for Matter MT-00004','court_appearance',5,0,'2026-07-10 07:30:00.020'),(44,2,'Court Alert: etse','Court appearance \"etse\" is in 1 day for Matter MT-00004','court_appearance',5,0,'2026-07-10 07:30:00.022'),(45,1,'Court Alert: hearing','Court appearance \"hearing\" is in 7 days for Matter MT-00002','court_appearance',3,0,'2026-07-10 07:30:00.027'),(46,2,'Court Alert: hearing','Court appearance \"hearing\" is in 7 days for Matter MT-00002','court_appearance',3,0,'2026-07-10 07:30:00.029'),(47,3,'New Message Received','Lawyer John sent you a message regarding matter MT-00004.','system',5,0,'2026-07-10 09:34:07.823'),(48,3,'New Message Received','Lawyer John sent you a message regarding matter MT-00002.','system',3,0,'2026-07-10 09:37:21.599'),(49,4,'New Message Received','Lawyer John sent you a message regarding matter MT-00002.','system',3,0,'2026-07-10 09:37:21.601'),(50,3,'New Message Received','Lawyer John sent you a message regarding matter MT-00002.','system',3,0,'2026-07-10 09:38:46.742'),(51,4,'New Message Received','Lawyer John sent you a message regarding matter MT-00002.','system',3,0,'2026-07-10 09:38:46.744'),(52,3,'New Reply Received','Lawyer John replied to a message in matter MT-00002.','system',3,0,'2026-07-10 09:47:26.549'),(53,4,'New Reply Received','Lawyer John replied to a message in matter MT-00002.','system',3,0,'2026-07-10 09:47:26.551'),(54,3,'New Reply Received','Lawyer John replied to a message in matter MT-00002.','system',3,0,'2026-07-10 09:47:39.586'),(55,4,'New Reply Received','Lawyer John replied to a message in matter MT-00002.','system',3,0,'2026-07-10 09:47:39.588'),(56,3,'New Message Received','Lawyer John sent you a message regarding matter MT-00002.','system',3,0,'2026-07-10 09:48:08.535'),(57,4,'New Message Received','Lawyer John sent you a message regarding matter MT-00002.','system',3,0,'2026-07-10 09:48:08.537'),(58,2,'New Message Received','Sarah mitchell sent you a message regarding matter MT-00004.','system',5,0,'2026-07-10 09:56:05.312');
/*!40000 ALTER TABLE `notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `payments` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `invoice_id` int(11) NOT NULL,
  `matter_id` int(11) NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `payment_method` varchar(191) DEFAULT NULL,
  `payment_reference` varchar(191) DEFAULT NULL,
  `paid_on` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `created_by_user_id` int(11) DEFAULT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `payments_invoice_id_fkey` (`invoice_id`),
  KEY `payments_matter_id_fkey` (`matter_id`),
  KEY `payments_created_by_user_id_fkey` (`created_by_user_id`),
  CONSTRAINT `payments_created_by_user_id_fkey` FOREIGN KEY (`created_by_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `payments_invoice_id_fkey` FOREIGN KEY (`invoice_id`) REFERENCES `invoices` (`id`) ON UPDATE CASCADE,
  CONSTRAINT `payments_matter_id_fkey` FOREIGN KEY (`matter_id`) REFERENCES `matters` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments`
--

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `practice_areas`
--

DROP TABLE IF EXISTS `practice_areas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `practice_areas` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `name` varchar(191) NOT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `practice_areas_name_key` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `practice_areas`
--

LOCK TABLES `practice_areas` WRITE;
/*!40000 ALTER TABLE `practice_areas` DISABLE KEYS */;
INSERT INTO `practice_areas` VALUES (9,'Personal Injury',1,'2026-07-06 09:11:38.602','2026-07-06 09:11:38.602'),(10,'Immigration',1,'2026-07-06 09:11:38.619','2026-07-06 09:11:38.619'),(11,'Property Damage',1,'2026-07-06 09:11:38.625','2026-07-06 09:11:38.625'),(12,'Unlawful Detainer',1,'2026-07-06 09:11:38.629','2026-07-06 09:11:38.629'),(13,'Employment',1,'2026-07-06 09:11:38.635','2026-07-06 09:11:38.635'),(14,'Business',1,'2026-07-06 09:11:38.642','2026-07-06 09:11:38.642'),(15,'Wrongful Death',1,'2026-07-06 09:11:38.647','2026-07-06 09:11:38.647'),(16,'Medical Malpractice',1,'2026-07-06 09:11:38.653','2026-07-06 09:11:38.653'),(17,'Contracts',1,'2026-07-06 09:11:38.659','2026-07-06 09:11:38.659'),(18,'Civil Rights',1,'2026-07-06 09:11:38.664','2026-07-06 09:11:38.664');
/*!40000 ALTER TABLE `practice_areas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reports`
--

DROP TABLE IF EXISTS `reports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `reports` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(191) NOT NULL,
  `category` varchar(191) DEFAULT NULL,
  `start_date` datetime(3) NOT NULL,
  `end_date` datetime(3) NOT NULL,
  `data` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`data`)),
  `created_by` int(11) DEFAULT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reports`
--

LOCK TABLES `reports` WRITE;
/*!40000 ALTER TABLE `reports` DISABLE KEYS */;
INSERT INTO `reports` VALUES (1,'test','Financial','2026-04-15 00:00:00.000','2026-04-23 00:00:00.000','{\"revenue\":618.33}',1,'2026-04-23 06:12:57.058'),(2,'test','Operational','2026-04-15 00:00:00.000','2026-04-23 00:00:00.000','{\"leads\":0,\"matters\":2,\"revenue\":0,\"hours\":21.3}',1,'2026-04-23 06:24:58.205'),(3,'tert','Financial','2026-04-15 00:00:00.000','2026-04-23 00:00:00.000','{\"leads\":0,\"matters\":0,\"revenue\":618.33,\"hours\":0}',1,'2026-04-23 06:25:51.506'),(4,'HJ','Operational','2026-07-02 00:00:00.000','2026-07-09 00:00:00.000','{\"leads\":0,\"matters\":2,\"revenue\":0,\"hours\":3.7}',1,'2026-07-09 13:15:05.568');
/*!40000 ALTER TABLE `reports` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `settings`
--

DROP TABLE IF EXISTS `settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `settings` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `key` varchar(191) NOT NULL,
  `value` varchar(191) NOT NULL,
  `updated_at` datetime(3) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `settings_key_key` (`key`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `settings`
--

LOCK TABLES `settings` WRITE;
/*!40000 ALTER TABLE `settings` DISABLE KEYS */;
INSERT INTO `settings` VALUES (1,'firm_name','VkTori Legal','2026-07-06 11:24:16.191'),(2,'specialty','Civil & Corporate Litigation','2026-07-06 11:24:16.196'),(3,'email','info@victoriatulsidaslaw.com','2026-07-06 11:24:16.200'),(4,'phone','147852411','2026-07-06 11:24:16.203'),(5,'billing_rate','100','2026-07-06 11:24:16.205'),(6,'auto_invoice','true','2026-07-06 11:24:16.207'),(7,'notify_new_lead','true','2026-07-06 11:24:16.209'),(8,'notify_direct_message','true','2026-07-06 11:24:16.211'),(9,'notify_matter_deadlines','true','2026-07-06 11:24:16.213'),(10,'notify_task_assignments','true','2026-07-06 11:24:16.216'),(11,'firm_logo_base64','data:image/jpeg;base64,/9j/4AAQSkZJRgABAQAAAQABAAD/2wCEAAkGBxISEhUSEBIVFRUVFRcYFhUWFRUVFhgXFRUWFhUYGBcYHSggGRolGxUVITEhJSkrLi4uFx8zODMtNygtLisBCgoKDg0OGxAQGi0lICUtLSstKy0tLS0tLi0tLS0tLS0tLS0t','2026-07-06 11:24:16.218'),(12,'firm_logo_name','images.jpg','2026-07-06 11:24:16.219');
/*!40000 ALTER TABLE `settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `signature_requests`
--

DROP TABLE IF EXISTS `signature_requests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `signature_requests` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `draft_id` int(11) NOT NULL,
  `token` varchar(191) NOT NULL,
  `recipient_email` varchar(191) NOT NULL,
  `status` varchar(191) NOT NULL DEFAULT 'pending',
  `expires_at` datetime(3) NOT NULL,
  `completed_at` datetime(3) DEFAULT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `signature_requests_token_key` (`token`),
  KEY `signature_requests_draft_id_fkey` (`draft_id`),
  CONSTRAINT `signature_requests_draft_id_fkey` FOREIGN KEY (`draft_id`) REFERENCES `drafts` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `signature_requests`
--

LOCK TABLES `signature_requests` WRITE;
/*!40000 ALTER TABLE `signature_requests` DISABLE KEYS */;
INSERT INTO `signature_requests` VALUES (1,11,'4352affa238b6bd3ae0c877a9d71f70d50a36daa5b0527fce7c709147e8a9232','fg','pending','2026-07-16 09:50:21.936',NULL,'2026-07-09 09:50:21.938','2026-07-09 09:50:21.938');
/*!40000 ALTER TABLE `signature_requests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `signatures`
--

DROP TABLE IF EXISTS `signatures`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `signatures` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `draft_id` int(11) NOT NULL,
  `signed_by_user_id` int(11) NOT NULL,
  `signature_data` longtext DEFAULT NULL,
  `signed_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `ip_address` varchar(191) DEFAULT NULL,
  `device_info` varchar(191) DEFAULT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  PRIMARY KEY (`id`),
  KEY `signatures_draft_id_fkey` (`draft_id`),
  CONSTRAINT `signatures_draft_id_fkey` FOREIGN KEY (`draft_id`) REFERENCES `drafts` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `signatures`
--

LOCK TABLES `signatures` WRITE;
/*!40000 ALTER TABLE `signatures` DISABLE KEYS */;
/*!40000 ALTER TABLE `signatures` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `social_links`
--

DROP TABLE IF EXISTS `social_links`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `social_links` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `platform` enum('LinkedIn','Instagram','Facebook','YouTube') NOT NULL,
  `url` varchar(191) DEFAULT NULL,
  `updated_at` datetime(3) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `social_links_platform_key` (`platform`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `social_links`
--

LOCK TABLES `social_links` WRITE;
/*!40000 ALTER TABLE `social_links` DISABLE KEYS */;
INSERT INTO `social_links` VALUES (1,'LinkedIn','','2026-06-24 10:31:48.025'),(2,'Instagram','','2026-06-24 10:31:48.025'),(3,'Facebook','','2026-06-24 10:31:48.025'),(4,'YouTube','','2026-06-24 10:31:48.025');
/*!40000 ALTER TABLE `social_links` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tasks`
--

DROP TABLE IF EXISTS `tasks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tasks` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(191) NOT NULL,
  `description` text DEFAULT NULL,
  `priority` varchar(191) NOT NULL DEFAULT 'medium',
  `status` varchar(191) NOT NULL DEFAULT 'open',
  `task_type` varchar(191) DEFAULT 'general',
  `assigned_user_id` int(11) DEFAULT NULL,
  `matter_id` int(11) DEFAULT NULL,
  `due_date` datetime(3) DEFAULT NULL,
  `completed_at` datetime(3) DEFAULT NULL,
  `reminder_date` datetime(3) DEFAULT NULL,
  `created_by_user_id` int(11) NOT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL,
  `reminder_sent` tinyint(1) NOT NULL DEFAULT 0,
  `activity_id` int(11) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `tasks_assigned_user_id_fkey` (`assigned_user_id`),
  KEY `tasks_created_by_user_id_fkey` (`created_by_user_id`),
  KEY `tasks_matter_id_fkey` (`matter_id`),
  KEY `tasks_activity_id_fkey` (`activity_id`),
  CONSTRAINT `tasks_activity_id_fkey` FOREIGN KEY (`activity_id`) REFERENCES `generic_activities` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `tasks_assigned_user_id_fkey` FOREIGN KEY (`assigned_user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `tasks_created_by_user_id_fkey` FOREIGN KEY (`created_by_user_id`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  CONSTRAINT `tasks_matter_id_fkey` FOREIGN KEY (`matter_id`) REFERENCES `matters` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tasks`
--

LOCK TABLES `tasks` WRITE;
/*!40000 ALTER TABLE `tasks` DISABLE KEYS */;
INSERT INTO `tasks` VALUES (5,'Prepare filing: Filing Deadline: scxazcs','Auto-generated task from court event: Filing Deadline: scxazcs','high','open','general',4,2,'2026-07-02 00:00:00.000',NULL,NULL,1,'2026-07-06 09:27:20.401','2026-07-06 09:27:20.401',0,NULL),(6,'Submit filing: Filing Deadline: scxazcs','Auto-generated task from court event: Filing Deadline: scxazcs','high','open','general',4,2,'2026-07-02 00:00:00.000',NULL,NULL,1,'2026-07-06 09:27:20.487','2026-07-06 09:27:20.487',0,NULL),(7,'Trial preparation: Trial: scxazcs','Auto-generated task from court event: Trial: scxazcs','high','open','general',4,2,'2026-07-03 00:00:00.000',NULL,NULL,1,'2026-07-06 09:27:20.700','2026-07-06 09:27:20.700',0,NULL),(8,'Evidence review: Trial: scxazcs','Auto-generated task from court event: Trial: scxazcs','high','open','general',4,2,'2026-07-03 00:00:00.000',NULL,NULL,1,'2026-07-06 09:27:20.724','2026-07-06 09:27:20.724',0,NULL),(9,'Prepare filing: Filing Deadline: Accident','Auto-generated task from court event: Filing Deadline: Accident','high','open','general',2,3,'2026-07-06 00:00:00.000',NULL,NULL,1,'2026-07-06 11:33:30.896','2026-07-06 11:33:30.896',0,NULL),(10,'Submit filing: Filing Deadline: Accident','Auto-generated task from court event: Filing Deadline: Accident','high','open','general',2,3,'2026-07-06 00:00:00.000',NULL,NULL,1,'2026-07-06 11:33:30.904','2026-07-06 11:33:30.904',0,NULL),(11,'Trial preparation: Trial: Accident','Auto-generated task from court event: Trial: Accident','high','open','general',2,3,'2026-07-06 00:00:00.000',NULL,NULL,1,'2026-07-06 11:33:30.925','2026-07-06 11:33:30.925',0,NULL),(12,'Evidence review: Trial: Accident','Auto-generated task from court event: Trial: Accident','high','open','general',2,3,'2026-07-06 00:00:00.000',NULL,NULL,1,'2026-07-06 11:33:30.931','2026-07-06 11:33:30.931',0,NULL),(13,'Prepare appearance: etse','Auto-generated task from court event: etse','high','open','general',2,5,'2026-07-10 16:40:00.000',NULL,NULL,1,'2026-07-10 07:15:10.026','2026-07-10 07:15:10.026',0,NULL),(14,'Review documents: etse','Auto-generated task from court event: etse','high','open','general',2,5,'2026-07-10 16:40:00.000',NULL,NULL,1,'2026-07-10 07:15:10.038','2026-07-10 07:15:10.038',0,NULL),(15,'Prepare appearance: hearing','Auto-generated task from court event: hearing','high','open','general',2,3,'2026-07-17 04:30:00.000',NULL,NULL,1,'2026-07-10 07:29:41.151','2026-07-10 07:29:41.151',0,NULL),(16,'Review documents: hearing','Auto-generated task from court event: hearing','high','open','general',2,3,'2026-07-17 04:30:00.000',NULL,NULL,1,'2026-07-10 07:29:41.158','2026-07-10 07:29:41.158',0,NULL);
/*!40000 ALTER TABLE `tasks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `templates`
--

DROP TABLE IF EXISTS `templates`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `templates` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `title` varchar(191) NOT NULL,
  `content` longtext DEFAULT NULL,
  `category` varchar(191) DEFAULT 'court_form',
  `practice_area` varchar(191) DEFAULT NULL,
  `matter_type` varchar(191) DEFAULT NULL,
  `created_by_user_id` int(11) NOT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL,
  `description` text DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id`),
  KEY `templates_created_by_user_id_fkey` (`created_by_user_id`),
  CONSTRAINT `templates_created_by_user_id_fkey` FOREIGN KEY (`created_by_user_id`) REFERENCES `users` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `templates`
--

LOCK TABLES `templates` WRITE;
/*!40000 ALTER TABLE `templates` DISABLE KEYS */;
INSERT INTO `templates` VALUES (1,'qwerty','qwerty\nasvdfg','agreement','Family Law','Family Law',1,'2026-07-06 09:38:21.646','2026-07-06 09:38:21.646',NULL,1),(2,'4edrftgyhuygtiyjgtbvtrvdcrtfgvctrfvcrt','hngbghn','court_form',NULL,NULL,1,'2026-07-06 09:51:17.006','2026-07-06 09:51:17.006',NULL,1),(3,'CONTRACT ','A contract is an agreement that specifies certain legally enforceable rights and obligations pertaining to two or more parties. A contract typically involves consent to transfer of goods, services, money, or promise to transfer any of those at a future date.\n\n\n\nA contract is an agreement that specifies certain legally enforceable rights and obligations pertaining to two or more parties. A contract typically involves consent to transfer of goods, services, money, or promise to transfer any of those at a future date.','contract',NULL,NULL,1,'2026-07-06 11:19:45.247','2026-07-06 11:19:45.247',NULL,1),(4,'testing','A content template is a standardized blueprint for web pages, articles, or documents. It acts as a paragraph-level guide for writers and designers, detailing required headings, word counts, and formatting. By streamlining content creation, it ensures brand consistency and efficiency across your digital platforms.Why use a content template?Efficiency: Eliminates the guesswork of starting from a blank slate.Consistency: Ensures every published page follows the same structural and stylistic rules.SEO & UX: Provides clear guidelines for meta descriptions, image placement, and content hierarchy.Standard Blog & Article Template StructureWhen drafting a blog post, a standard template organizes information into these core building blocks:Working Title: A placeholder for the main headline.Target Keywords: Specific SEO phrases to include in the copy.Introduction ($50$ - $100$ words): The hook and thesis statement.','agreement','Family Law','Family Law',1,'2026-07-09 07:25:06.842','2026-07-09 07:25:06.842',NULL,1),(6,'hj','# Implementation Plan - Reusable Legal Document Templates (Strict Scope)\n\nThis plan details how we will enhance the existing template and draft functionality without introducing new tables, new sidebars, or redesigning the UI.\n\n## Proposed Changes\n\n### [legel-backend]\n\n#### [MODIFY] [schema.prisma](file:///i:/legal%20case%20sonu/legel-backend/prisma/schema.prisma)\n1. Add `description` (`String? @db.Text`) and `is_active` (`Boolean @default(true)`) fields to the existing `Template` model.\n\n#### [MODIFY] [drafts.service.js](file:///i:/legal%20case%20sonu/legel-backend/src/modules/drafts/drafts.service.js)\n1. Add a helper function `resolveTemplateVariables(content, draft, matter, company)` to dynamically replace variables during PDF generation:\n   - `{{FirmName}}` -> `company.company_name`\n   - `{{AttorneyName}}` -> `matter.assigned_lawyer?.full_name`\n   - `{{MatterNumber}}` -> `matter.matter_number`\n   - `{{MatterTitle}}` -> `matter.title`\n   - `{{PartyName}}`, `{{RecipientName}}` -> `matter.client?.full_name`\n   - `{{RecipientAddress}}` -> Full multiline address of client\n   - `{{TodayDate}}` -> Today\'s formatted date\n   - `{{CaseNumber}}` -> `matter.case_number` or `matter.matter_number`\n   - `{{CourtName}}` -> `matter.court_name`\n2. Integrate this helper in both PDF generation template branches (letterhead and burgundy wave) so variables are resolved only when generating the PDF.\n\n#### [MODIFY] [templates.service.js](file:///i:/legal%20case%20sonu/legel-backend/src/modules/templates/templates.service.js)\n1. Update `getAll` to filter out templates where `is_active` is `false` when queried by non-admin users (or retrieve all and filter as appropriate).\n2. Support `description` and `is_active` fields in `create` and `update` methods.\n3. Add `duplicate(id, user)` method to clone a template:\n   - Sets title to `[Original Title] (Copy)`.\n   - Copies description, category, content, practice area, matter type, and status.\n\n#### [MODIFY] [templates.controller.js](file:///i:/legal%20case%20sonu/legel-backend/src/modules/templates/templates.controller.js)\n1. Implement `duplicate` controller.\n\n#### [MODIFY] [templates.routes.js](file:///i:/legal%20case%20sonu/legel-backend/src/modules/templates/templates.routes.js)\n1. Add `POST /templates/:id/duplicate` endpoint.\n\n---\n\n### [frontend]\n\n#### [MODIFY] [api.js](file:///i:/legal%20case%20sonu/frontend/src/services/api.js)\n1. Add template duplicate endpoint:\n   `duplicate: (id) => request(\\`/templates/\\${id}/duplicate\\`, { method: \'POST\', body: {} })`\n\n#### [MODIFY] [App.jsx](file:///i:/legal%20case%20sonu/frontend/src/App.jsx)\n1. **Create Draft Workflow**: Update the \"Create New Draft\" modal to let the user select a template from a dropdown (if starting from a template), copy the content verbatim, and save.\n2. **Template Creation Modal (`add-template`)**: Add inputs for `description` and `is_active` status.\n3. **Template Editing Modal (`edit-template`)**: Implement new modal with same fields for updating existing templates.\n4. **API Submit Hooks**: Support `edit-template` and `duplicate` in modal state machine.\n\n#### [MODIFY] [AdminPages.jsx](file:///i:/legal%20case%20sonu/frontend/src/pages/AdminPages.jsx)\n1. **`TemplateLibrary`**: Enhance the modal lists to:\n   - Display each template\'s `description`.\n   - Provide **Edit**, **Duplicate**, and **Delete** actions next to each template item.\n   - Refilter dynamically on status, search, and category.\n\n---\n\n## Verification Plan\n\n1. Execute prisma schema update: `npx prisma db push`.\n2. Verify creating a blank draft works.\n3. Verify creating a draft from a template copies content with variables (`{{FirmName}}`, etc.) intact in the editor.\n4. Export the draft as PDF and verify placeholders resolve correctly.\n5. Verify template duplicate and search functionality.\n','letter',NULL,NULL,1,'2026-07-09 08:51:17.698','2026-07-09 08:51:17.698','kjh',1),(7,'notice','proceed \nor command se work mt krna files me krna taki me reject undo kru to code vaps vesa hi ho jaye\nand do not toouch anything else\n','notice',NULL,NULL,1,'2026-07-09 09:03:34.619','2026-07-09 09:03:34.619','alp ghj',1),(8,'rt','Ye prompt use karo. Ye **strictly sirf Letter Preview ko polish karega**. Kisi aur module ko touch nahi karega.\n\n\n---\n\n# Deliverable\n\nRefine only the **Letter Preview layout** to a polished, professional legal document standard.\n\nThe implementation must remain isolated, minimal, production-safe, ','contract',NULL,NULL,1,'2026-07-09 09:44:09.310','2026-07-09 09:44:09.310','ytr',1);
/*!40000 ALTER TABLE `templates` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `time_entries`
--

DROP TABLE IF EXISTS `time_entries`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `time_entries` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `matter_id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `start_time` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `end_time` datetime(3) DEFAULT NULL,
  `duration_minutes` int(11) DEFAULT NULL,
  `is_running` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  PRIMARY KEY (`id`),
  KEY `time_entries_matter_id_fkey` (`matter_id`),
  KEY `time_entries_user_id_fkey` (`user_id`),
  CONSTRAINT `time_entries_matter_id_fkey` FOREIGN KEY (`matter_id`) REFERENCES `matters` (`id`) ON UPDATE CASCADE,
  CONSTRAINT `time_entries_user_id_fkey` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=85 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `time_entries`
--

LOCK TABLES `time_entries` WRITE;
/*!40000 ALTER TABLE `time_entries` DISABLE KEYS */;
INSERT INTO `time_entries` VALUES (8,2,1,'2026-07-06 09:27:26.782','2026-07-06 09:29:43.102',6,0,'2026-07-06 09:27:26.784'),(9,2,1,'2026-07-06 09:29:51.351','2026-07-06 09:33:12.660',6,0,'2026-07-06 09:29:51.353'),(10,2,1,'2026-07-06 09:33:38.098','2026-07-06 09:33:44.745',6,0,'2026-07-06 09:33:38.100'),(11,2,1,'2026-07-06 09:37:48.996','2026-07-06 09:38:44.321',6,0,'2026-07-06 09:37:48.998'),(12,2,1,'2026-07-06 09:50:32.203','2026-07-06 09:56:02.097',6,0,'2026-07-06 09:50:32.210'),(13,2,1,'2026-07-06 10:01:52.146','2026-07-06 10:08:24.684',12,0,'2026-07-06 10:01:52.154'),(14,2,1,'2026-07-06 10:08:46.133','2026-07-06 10:09:33.133',6,0,'2026-07-06 10:08:46.138'),(15,2,1,'2026-07-06 10:10:04.170','2026-07-06 10:19:21.559',12,0,'2026-07-06 10:10:04.172'),(16,2,1,'2026-07-06 10:20:10.314','2026-07-06 10:23:00.111',6,0,'2026-07-06 10:20:10.326'),(17,2,1,'2026-07-06 10:23:15.560','2026-07-06 10:23:31.952',6,0,'2026-07-06 10:23:15.566'),(18,2,1,'2026-07-06 10:23:47.240','2026-07-06 10:23:48.766',6,0,'2026-07-06 10:23:47.247'),(19,2,1,'2026-07-06 10:23:59.106','2026-07-06 10:24:20.954',6,0,'2026-07-06 10:23:59.113'),(20,2,1,'2026-07-06 10:24:43.198','2026-07-06 10:24:53.358',6,0,'2026-07-06 10:24:43.200'),(21,2,1,'2026-07-06 10:26:26.849','2026-07-06 10:26:29.299',6,0,'2026-07-06 10:26:26.855'),(22,2,1,'2026-07-06 10:27:15.460','2026-07-06 10:27:39.796',6,0,'2026-07-06 10:27:15.463'),(23,2,1,'2026-07-06 10:27:51.338','2026-07-06 10:28:06.394',6,0,'2026-07-06 10:27:51.340'),(24,2,1,'2026-07-06 10:29:23.621','2026-07-06 10:29:35.981',6,0,'2026-07-06 10:29:23.622'),(25,2,1,'2026-07-06 10:29:36.038','2026-07-06 10:29:52.351',6,0,'2026-07-06 10:29:36.039'),(26,2,1,'2026-07-06 10:30:08.917','2026-07-06 10:33:16.099',6,0,'2026-07-06 10:30:08.919'),(27,2,1,'2026-07-06 11:07:24.507','2026-07-06 11:07:38.906',6,0,'2026-07-06 11:07:24.509'),(28,2,1,'2026-07-06 11:11:32.769','2026-07-06 11:12:04.113',6,0,'2026-07-06 11:11:32.770'),(29,2,1,'2026-07-06 11:18:11.633','2026-07-06 11:20:15.631',6,0,'2026-07-06 11:18:11.634'),(30,2,1,'2026-07-06 11:21:19.083','2026-07-06 11:23:54.485',6,0,'2026-07-06 11:21:19.085'),(31,3,1,'2026-07-06 11:33:35.040','2026-07-06 11:38:04.015',6,0,'2026-07-06 11:33:35.042'),(32,3,1,'2026-07-06 11:38:04.366','2026-07-06 11:38:58.039',6,0,'2026-07-06 11:38:04.368'),(33,3,1,'2026-07-06 11:38:58.436','2026-07-06 11:39:18.056',6,0,'2026-07-06 11:38:58.437'),(34,3,1,'2026-07-06 11:39:21.449','2026-07-06 11:39:30.211',6,0,'2026-07-06 11:39:21.450'),(35,2,1,'2026-07-06 11:39:31.286','2026-07-06 11:40:13.913',6,0,'2026-07-06 11:39:31.287'),(36,3,1,'2026-07-06 11:40:15.952','2026-07-06 11:43:00.191',6,0,'2026-07-06 11:40:15.953'),(37,3,1,'2026-07-06 11:43:00.211','2026-07-06 11:44:56.316',6,0,'2026-07-06 11:43:00.213'),(38,3,1,'2026-07-06 11:44:56.627','2026-07-06 11:45:35.771',6,0,'2026-07-06 11:44:56.627'),(39,2,1,'2026-07-06 11:45:36.830','2026-07-06 11:49:01.380',6,0,'2026-07-06 11:45:36.831'),(40,3,1,'2026-07-06 11:51:00.752','2026-07-06 11:53:48.130',6,0,'2026-07-06 11:51:00.754'),(41,3,1,'2026-07-06 12:01:51.058','2026-07-06 12:02:02.277',6,0,'2026-07-06 12:01:51.059'),(42,2,1,'2026-07-06 12:06:01.301','2026-07-06 12:06:13.813',6,0,'2026-07-06 12:06:01.302'),(43,3,1,'2026-07-09 06:54:49.839','2026-07-09 06:54:58.398',6,0,'2026-07-09 06:54:49.840'),(44,4,1,'2026-07-09 07:03:53.334','2026-07-09 07:03:55.522',6,0,'2026-07-09 07:03:53.335'),(45,4,1,'2026-07-09 07:06:55.432','2026-07-09 07:55:32.027',54,0,'2026-07-09 07:06:55.443'),(46,4,1,'2026-07-09 07:55:32.076','2026-07-09 07:56:04.972',6,0,'2026-07-09 07:55:32.090'),(47,4,1,'2026-07-09 07:56:04.999','2026-07-09 07:57:22.578',6,0,'2026-07-09 07:56:05.012'),(48,5,1,'2026-07-09 07:57:25.868','2026-07-09 08:35:14.402',42,0,'2026-07-09 07:57:25.873'),(49,4,1,'2026-07-09 08:36:26.749','2026-07-09 08:49:58.977',18,0,'2026-07-09 08:36:26.750'),(50,4,1,'2026-07-09 08:49:59.012','2026-07-09 08:50:12.978',6,0,'2026-07-09 08:49:59.013'),(51,4,1,'2026-07-09 08:50:13.008','2026-07-09 08:57:02.978',12,0,'2026-07-09 08:50:13.009'),(52,4,1,'2026-07-09 08:57:02.992','2026-07-09 09:28:27.887',36,0,'2026-07-09 08:57:02.992'),(53,4,1,'2026-07-09 09:28:28.082','2026-07-09 09:28:28.387',6,0,'2026-07-09 09:28:28.083'),(54,4,1,'2026-07-09 09:28:28.554','2026-07-09 09:28:28.614',6,0,'2026-07-09 09:28:28.555'),(55,4,1,'2026-07-09 09:28:28.761','2026-07-09 09:28:28.860',6,0,'2026-07-09 09:28:28.763'),(56,4,1,'2026-07-09 09:28:29.033','2026-07-09 09:28:29.290',6,0,'2026-07-09 09:28:29.035'),(57,4,1,'2026-07-09 09:28:29.467','2026-07-09 09:35:51.853',12,0,'2026-07-09 09:28:29.469'),(58,4,1,'2026-07-09 09:35:52.310','2026-07-09 09:35:52.751',6,0,'2026-07-09 09:35:52.311'),(59,4,1,'2026-07-09 09:35:53.027','2026-07-09 09:35:53.323',6,0,'2026-07-09 09:35:53.028'),(60,4,1,'2026-07-09 09:35:53.672','2026-07-09 09:35:53.863',6,0,'2026-07-09 09:35:53.673'),(61,4,1,'2026-07-09 09:35:54.111','2026-07-09 12:04:36.830',150,0,'2026-07-09 09:35:54.112'),(63,5,1,'2026-07-09 12:37:57.298','2026-07-09 12:38:43.121',6,0,'2026-07-09 12:37:57.299'),(64,5,1,'2026-07-09 12:40:33.901','2026-07-09 12:40:36.050',6,0,'2026-07-09 12:40:33.903'),(65,5,1,'2026-07-09 12:43:09.222','2026-07-09 12:58:45.106',18,0,'2026-07-09 12:43:09.223'),(66,2,1,'2026-07-09 12:58:47.790','2026-07-09 13:02:03.804',6,0,'2026-07-09 12:58:47.791'),(67,3,1,'2026-07-09 13:02:05.756','2026-07-09 13:06:45.056',6,0,'2026-07-09 13:02:05.757'),(68,2,1,'2026-07-09 13:06:46.864','2026-07-09 13:11:14.707',6,0,'2026-07-09 13:06:46.865'),(70,4,2,'2026-07-09 13:20:33.626','2026-07-09 13:20:38.443',6,0,'2026-07-09 13:20:33.631'),(72,5,2,'2026-07-09 13:20:51.795','2026-07-09 13:20:53.929',6,0,'2026-07-09 13:20:51.802'),(73,5,1,'2026-07-09 13:21:35.566','2026-07-10 09:57:16.450',1236,0,'2026-07-09 13:21:35.573'),(74,3,2,'2026-07-10 07:38:42.561','2026-07-10 07:43:27.126',6,0,'2026-07-10 07:38:42.562'),(75,3,2,'2026-07-10 07:43:27.487','2026-07-10 07:44:39.542',6,0,'2026-07-10 07:43:27.488'),(76,3,2,'2026-07-10 07:44:39.762','2026-07-10 07:44:41.055',6,0,'2026-07-10 07:44:39.763'),(77,3,2,'2026-07-10 07:44:41.732','2026-07-10 07:44:41.867',6,0,'2026-07-10 07:44:41.733'),(78,3,2,'2026-07-10 07:44:42.106','2026-07-10 07:44:55.080',6,0,'2026-07-10 07:44:42.107'),(79,5,2,'2026-07-10 07:45:30.050','2026-07-10 07:46:47.391',6,0,'2026-07-10 07:45:30.051'),(80,3,2,'2026-07-10 07:54:17.434','2026-07-10 08:38:13.186',48,0,'2026-07-10 07:54:17.435'),(81,4,2,'2026-07-10 08:38:57.277','2026-07-10 08:39:06.238',6,0,'2026-07-10 08:38:57.278'),(82,5,2,'2026-07-10 09:10:34.853','2026-07-10 09:11:40.343',6,0,'2026-07-10 09:10:34.854'),(83,3,2,'2026-07-10 09:48:23.163','2026-07-10 09:50:13.132',6,0,'2026-07-10 09:48:23.164'),(84,5,1,'2026-07-10 10:33:33.170','2026-07-10 10:39:31.429',6,0,'2026-07-10 10:33:33.171');
/*!40000 ALTER TABLE `time_entries` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `trust_accounts`
--

DROP TABLE IF EXISTS `trust_accounts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `trust_accounts` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `client_id` int(11) NOT NULL,
  `balance` decimal(10,2) NOT NULL DEFAULT 0.00,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `trust_accounts_client_id_key` (`client_id`),
  CONSTRAINT `trust_accounts_client_id_fkey` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `trust_accounts`
--

LOCK TABLES `trust_accounts` WRITE;
/*!40000 ALTER TABLE `trust_accounts` DISABLE KEYS */;
/*!40000 ALTER TABLE `trust_accounts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `trust_transactions`
--

DROP TABLE IF EXISTS `trust_transactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `trust_transactions` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `trust_account_id` int(11) NOT NULL,
  `matter_id` int(11) DEFAULT NULL,
  `client_id` int(11) NOT NULL,
  `transaction_type` enum('deposit','applied_to_invoice','refund','adjustment') NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `reference` varchar(191) DEFAULT NULL,
  `notes` text DEFAULT NULL,
  `created_by_user_id` int(11) NOT NULL,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  PRIMARY KEY (`id`),
  KEY `trust_transactions_trust_account_id_fkey` (`trust_account_id`),
  KEY `trust_transactions_matter_id_fkey` (`matter_id`),
  KEY `trust_transactions_client_id_fkey` (`client_id`),
  KEY `trust_transactions_created_by_user_id_fkey` (`created_by_user_id`),
  CONSTRAINT `trust_transactions_client_id_fkey` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON UPDATE CASCADE,
  CONSTRAINT `trust_transactions_created_by_user_id_fkey` FOREIGN KEY (`created_by_user_id`) REFERENCES `users` (`id`) ON UPDATE CASCADE,
  CONSTRAINT `trust_transactions_matter_id_fkey` FOREIGN KEY (`matter_id`) REFERENCES `matters` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `trust_transactions_trust_account_id_fkey` FOREIGN KEY (`trust_account_id`) REFERENCES `trust_accounts` (`id`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `trust_transactions`
--

LOCK TABLES `trust_transactions` WRITE;
/*!40000 ALTER TABLE `trust_transactions` DISABLE KEYS */;
/*!40000 ALTER TABLE `trust_transactions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_roles`
--

DROP TABLE IF EXISTS `user_roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `user_roles` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `user_id` int(11) NOT NULL,
  `role` varchar(191) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_roles_user_id_role_key` (`user_id`,`role`),
  CONSTRAINT `user_roles_user_id_fkey` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_roles`
--

LOCK TABLES `user_roles` WRITE;
/*!40000 ALTER TABLE `user_roles` DISABLE KEYS */;
INSERT INTO `user_roles` VALUES (19,1,'admin'),(20,1,'lawyer'),(2,2,'lawyer'),(3,3,'client'),(21,4,'client');
/*!40000 ALTER TABLE `user_roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `full_name` varchar(191) NOT NULL,
  `email` varchar(191) NOT NULL,
  `password_hash` varchar(191) NOT NULL,
  `role` enum('admin','lawyer','client') NOT NULL DEFAULT 'client',
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime(3) NOT NULL DEFAULT current_timestamp(3),
  `updated_at` datetime(3) NOT NULL,
  `must_reset_password` tinyint(1) NOT NULL DEFAULT 0,
  `last_login_at` datetime(3) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_key` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Victoria Admin','admin@vktori.com','$2a$12$OZqnoUcoduZ0Clxv3z7WVe6jD0l8UQNcLGMcpwYoq1lYh3pag12k6','admin',1,'2026-04-21 12:47:06.172','2026-07-10 09:56:35.496',0,'2026-07-10 09:56:35.495'),(2,'Lawyer John','lawyer@vktori.com','$2b$10$P8T.GuKWU08youqSEaIF6.tn0iJaua6mrStgDRPvknBtz5ZuTw2kK','lawyer',1,'2026-04-21 12:47:06.267','2026-07-10 07:38:38.436',0,'2026-07-10 07:38:38.434'),(3,'Sarah mitchell','client@vktori.com','$2b$10$pUBwSUgRtNKKJqG1abfAF.cBK9FqTEpuEdybtfera.kqZejf1Pr/i','client',1,'2026-04-21 12:47:06.355','2026-07-10 09:52:29.858',0,'2026-07-10 09:52:29.856'),(4,'johnnn don','don@gmail.com','$2b$10$.NEtAWI.1PEKBU3rEPpqhOCE98m8C3iNLq1Ughy64p47Lg96K6bsK','client',1,'2026-04-22 10:19:05.616','2026-07-09 06:59:06.868',0,'2026-07-09 06:59:06.866');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-07-10 17:52:44
