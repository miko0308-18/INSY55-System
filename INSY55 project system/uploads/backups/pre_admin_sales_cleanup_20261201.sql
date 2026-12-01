-- MySQL dump 10.13  Distrib 8.4.3, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: come_n_meatshop_db
-- ------------------------------------------------------
-- Server version	8.4.3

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
-- Current Database: `come_n_meatshop_db`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `come_n_meatshop_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `come_n_meatshop_db`;

--
-- Table structure for table `activity_logs`
--

DROP TABLE IF EXISTS `activity_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `activity_logs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` int unsigned DEFAULT NULL,
  `event_type` varchar(80) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `module` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `entity_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `entity_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `old_values_json` json DEFAULT NULL,
  `new_values_json` json DEFAULT NULL,
  `ip_address` varchar(45) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_activity_logs_user_created` (`user_id`,`created_at`),
  KEY `idx_activity_logs_module_event` (`module`,`event_type`),
  KEY `idx_activity_logs_entity` (`entity_type`,`entity_id`),
  CONSTRAINT `fk_activity_logs_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=54 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `activity_logs`
--

LOCK TABLES `activity_logs` WRITE;
/*!40000 ALTER TABLE `activity_logs` DISABLE KEYS */;
INSERT INTO `activity_logs` VALUES (1,1,'user.login','auth','user','1','Demo Admin Owner logged in (placeholder).',NULL,'{\"username\": \"admin\"}','127.0.0.1','Placeholder Browser/1.0','2026-11-24 08:10:00'),(2,2,'user.login','auth','user','2','Demo Staff One logged in (placeholder).',NULL,'{\"username\": \"staff\"}','127.0.0.1','Placeholder Browser/1.0','2026-11-24 08:20:00'),(3,1,'product.create','inventory','product','22','Created product Skinless Longganisa (Sample).',NULL,'{\"name\": \"Skinless Longganisa (Sample)\", \"stock_quantity\": 30}','127.0.0.1','Placeholder Browser/1.0','2026-03-01 08:05:00'),(4,1,'stock.add','inventory','stock_movement','23','Added 10.000 kg stock to Pork Belly Slab (Sample).','{\"stock_quantity\": 40.0}','{\"stock_quantity\": 50.0}','127.0.0.1','Placeholder Browser/1.0','2026-10-10 10:00:00'),(5,2,'sale.create','sales','sale','30','Recorded sale CNM-20261124-0030 (Completed).',NULL,'{\"total_amount\": 1596.0, \"receipt_number\": \"CNM-20261124-0030\"}','127.0.0.1','Placeholder Browser/1.0','2026-11-24 07:30:00'),(6,1,'sale.edit','sales','sale','13','Edited sale CNM-20261011-0013 to correct quantities (placeholder).','{\"status\": \"Completed\"}','{\"status\": \"Edited\"}','127.0.0.1','Placeholder Browser/1.0','2026-10-11 15:05:00'),(7,1,'sale.void','sales','sale','28','Voided sale CNM-20261120-0028 and restored stock (placeholder).','{\"status\": \"Completed\"}','{\"status\": \"Voided\"}','127.0.0.1','Placeholder Browser/1.0','2026-11-20 15:40:00'),(8,1,'sale.delete','sales','sale','25','Deleted sale CNM-20261114-0025 (placeholder).','{\"status\": \"Completed\"}','{\"status\": \"Deleted\"}','127.0.0.1','Placeholder Browser/1.0','2026-11-14 18:00:00'),(9,1,'user.create','users','user','3','Created staff account for Maria Demo Staff.',NULL,'{\"role\": \"Staff\", \"username\": \"staff.maria\"}','127.0.0.1','Placeholder Browser/1.0','2026-02-10 10:15:00'),(10,1,'user.update','users','user','3','Updated staff account/profile for Maria Demo Staff (placeholder).','{\"language_preference\": \"en\"}','{\"language_preference\": \"fil\"}','127.0.0.1','Placeholder Browser/1.0','2026-11-23 17:45:00'),(11,1,'user.archive','users','user','4','Archived staff account Archived Demo Staff (placeholder).','{\"status\": \"Active\"}','{\"status\": \"Archived\"}','127.0.0.1','Placeholder Browser/1.0','2026-09-01 09:00:00'),(12,1,'notification.read','notifications','notification','2','Opened/read out-of-stock notification (placeholder).',NULL,'{\"is_read\": true}','127.0.0.1','Placeholder Browser/1.0','2026-11-23 16:20:00'),(13,1,'backup.create','backup','backup','3','Created full backup backup_full_20261124_010000.sql.',NULL,'{\"status\": \"completed\", \"backup_type\": \"full\"}','127.0.0.1','Placeholder Browser/1.0','2026-11-24 01:00:30'),(14,1,'restore.complete','backup','restore_log','2','Completed selected-table restore (placeholder).',NULL,'{\"status\": \"completed\", \"restore_type\": \"selected\"}','127.0.0.1','Placeholder Browser/1.0','2026-11-10 02:15:00'),(15,1,'report.generate','reports','report','5','Generated sales Excel report for 2026-11-01 to 2026-11-24 (placeholder).',NULL,'{\"report_type\": \"sales\", \"output_format\": \"excel\"}','127.0.0.1','Placeholder Browser/1.0','2026-11-24 07:00:00'),(16,2,'alert.low_stock','inventory','product','9','Low-stock condition detected for Chicken Wings (Sample) (placeholder).',NULL,'{\"stock_quantity\": 4.0, \"min_stock_level\": 10.0}','127.0.0.1','Placeholder Browser/1.0','2026-11-23 17:10:00'),(17,1,'settings.update','settings','setting','11','Confirmed VAT default setting (12%).','{\"vat_rate_percent\": \"12.00\"}','{\"vat_rate_percent\": \"12.00\"}','127.0.0.1','Placeholder Browser/1.0','2026-11-01 09:00:00'),(18,3,'sale.create','sales','sale','29','Recorded sale CNM-20261122-0029 (Completed).',NULL,'{\"total_amount\": 1164.8, \"receipt_number\": \"CNM-20261122-0029\"}','127.0.0.1','Placeholder Browser/1.0','2026-11-22 11:20:00'),(19,2,'login','auth','user','2','User logged in',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.148.0 Chrome/150.0.7871.250 Electron/43.8.10 Safari/537.36','2026-11-30 14:32:27'),(20,1,'sale_create','sales','sale','31','Recorded sale',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-30 14:36:56'),(21,1,'staff_restore','users','user','4','Restored staff',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-30 14:57:52'),(22,1,'staff_archive','users','user','4','Archived staff',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-30 14:57:59'),(23,1,'staff_archive','users','user','3','Archived staff',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-30 14:58:27'),(24,1,'logout','auth','user','1','User logged out',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-30 14:58:30'),(25,2,'login','auth','user','2','User logged in',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-30 14:58:38'),(26,2,'logout','auth','user','2','User logged out',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-30 14:58:44'),(27,1,'login','auth','user','1','User logged in',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-30 14:58:47'),(28,1,'staff_restore','users','user','3','Restored staff',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-30 15:19:24'),(29,1,'restore','backup_restore','backup','3','Full restore executed (75 statements).',NULL,'{\"mode\": \"full\", \"tables\": []}','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-30 15:30:15'),(30,1,'staff_update','users','user','3','Updated staff account',NULL,'{\"email\": \"staff.maria.placeholder@comenmeatshop.com\", \"phone\": \"\", \"status\": \"Active\", \"username\": \"staff.maria\", \"full_name\": \"Maria\", \"language_preference\": \"fil\"}','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-30 15:33:23'),(31,1,'staff_archive','users','user','3','Archived staff',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-30 15:33:36'),(32,1,'logout','auth','user','1','User logged out',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-30 15:33:38'),(33,1,'login','auth','user','1','User logged in',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-30 15:34:08'),(34,1,'staff_restore','users','user','3','Restored staff',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-30 15:41:12'),(35,1,'logout','auth','user','1','User logged out',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-30 15:51:12'),(36,1,'login','auth','user','1','User logged in',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-30 15:51:14'),(37,1,'logout','auth','user','1','User logged out',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-30 16:00:16'),(38,1,'login','auth','user','1','User logged in',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-30 16:00:19'),(39,2,'logout','auth','user','2','User logged out',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.148.0 Chrome/150.0.7871.250 Electron/43.8.10 Safari/537.36','2026-11-30 16:22:09'),(40,1,'login','auth','user','1','User logged in',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.148.0 Chrome/150.0.7871.250 Electron/43.8.10 Safari/537.36','2026-11-30 16:22:15'),(41,1,'logout','auth','user','1','User logged out',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-30 16:37:12'),(42,1,'login','auth','user','1','User logged in',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-30 16:37:19'),(43,1,'logout','auth','user','1','User logged out',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-30 16:39:41'),(44,2,'login','auth','user','2','User logged in',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-30 16:40:22'),(45,2,'logout','auth','user','2','User logged out',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-30 16:41:06'),(46,1,'login','auth','user','1','User logged in',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-30 16:41:09'),(47,1,'logout','auth','user','1','User logged out',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-30 16:44:16'),(48,1,'logout','auth','user','1','User logged out',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.148.0 Chrome/150.0.7871.250 Electron/43.8.10 Safari/537.36','2026-11-30 16:44:29'),(49,1,'login','auth','user','1','User logged in',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-30 18:28:13'),(50,1,'product_create','inventory','product','22','Created product',NULL,'{\"name\": \"testing product\", \"unit\": \"kg\", \"price\": 0, \"status\": \"Active\", \"barcode\": null, \"supplier\": null, \"meat_type\": \"Offal & Specialty\", \"category_id\": 5, \"description\": \"\", \"stock_quantity\": 0, \"min_stock_level\": 10}','::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-30 18:28:36'),(51,1,'product_delete','inventory','product','22','Deleted product',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-11-30 18:42:28'),(52,1,'login','auth','user','1','User logged in',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Code/1.148.0 Chrome/150.0.7871.250 Electron/43.8.10 Safari/537.36','2026-12-01 11:41:22'),(53,1,'login','auth','user','1','User logged in',NULL,NULL,'::1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36','2026-12-01 11:41:40');
/*!40000 ALTER TABLE `activity_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `backups`
--

DROP TABLE IF EXISTS `backups`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `backups` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `backup_type` enum('full','selected') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'full',
  `file_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `file_path` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `file_size_bytes` bigint unsigned DEFAULT NULL,
  `included_tables` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `status` enum('pending','completed','failed') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'completed',
  `notes` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by` int unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `downloaded_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_backups_type_created` (`backup_type`,`created_at`),
  KEY `idx_backups_status` (`status`),
  KEY `fk_backups_created_by` (`created_by`),
  CONSTRAINT `fk_backups_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `backups`
--

LOCK TABLES `backups` WRITE;
/*!40000 ALTER TABLE `backups` DISABLE KEYS */;
INSERT INTO `backups` VALUES (1,'full','backup_full_20261015_010000.sql','uploads/backups/backup_full_20261015_010000.sql',245760,'ALL','completed','Scheduled full backup (placeholder)',1,'2026-10-15 01:00:20','2026-10-15 08:00:00'),(2,'selected','backup_selected_20261110_020000.sql','uploads/backups/backup_selected_20261110_020000.sql',98304,'products,stock_movements,sales,sale_items','completed','Selected-table backup before demo restore (placeholder)',1,'2026-11-10 02:00:15',NULL),(3,'full','backup_full_20261124_010000.sql','uploads/backups/backup_full_20261124_010000.sql',262144,'ALL','completed','Latest full backup (placeholder)',1,'2026-11-24 01:00:30',NULL),(4,'full','backup_20261130_153013_6ca6ee.sql','uploads/backups/backup_20261130_153013_6ca6ee.sql',73865,NULL,'completed','Automatic safety backup before restore (mysqldump)',1,'2026-11-30 15:30:15',NULL);
/*!40000 ALTER TABLE `backups` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notifications` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `notification_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `severity` enum('info','success','warning','danger') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'info',
  `module` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `related_entity_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `related_entity_id` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `target_role` enum('Admin','Staff','All') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `action_url` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by` int unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_notifications_type_created` (`notification_type`,`created_at`),
  KEY `idx_notifications_target_role` (`target_role`),
  KEY `idx_notifications_related` (`related_entity_type`,`related_entity_id`),
  KEY `fk_notifications_created_by` (`created_by`),
  CONSTRAINT `fk_notifications_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notifications`
--

LOCK TABLES `notifications` WRITE;
/*!40000 ALTER TABLE `notifications` DISABLE KEYS */;
INSERT INTO `notifications` VALUES (5,'sale_recorded','New sale recorded','Sale CNM-20261124-0030 was recorded by Demo Staff One.','success','sales','sale','30','All','modules/sales/history.php',2,'2026-11-24 07:30:10'),(6,'sale_edited','Sale edited','Sale CNM-20261011-0013 was edited by Demo Admin Owner.','info','sales','sale','13','Admin','modules/sales/history.php',1,'2026-10-11 15:05:00'),(7,'sale_voided','Sale voided','Sale CNM-20261120-0028 was voided by Demo Admin Owner.','warning','sales','sale','28','Admin','modules/sales/history.php',1,'2026-11-20 15:40:00'),(8,'sale_deleted','Sale deleted','Sale CNM-20261114-0025 was deleted by Demo Admin Owner.','warning','sales','sale','25','Admin','modules/sales/history.php',1,'2026-11-14 18:00:00'),(9,'staff_account_created','Staff account created','Staff account for Maria Demo Staff was created.','success','users','user','3','Admin','modules/users/index.php',1,'2026-02-10 10:15:00'),(10,'staff_account_updated','Staff account updated','Profile/settings for Maria Demo Staff were updated.','info','users','user','3','Admin','modules/users/index.php',1,'2026-11-23 17:45:00'),(11,'staff_account_deleted','Staff account archived/deleted event','Archived Demo Staff account was archived (placeholder lifecycle event).','warning','users','user','4','Admin','modules/users/index.php',1,'2026-09-01 09:00:00'),(12,'backup_completed','Backup completed','Full database backup backup_full_20261124_010000.sql was completed.','success','backup','backup','3','Admin','modules/backup_restore/index.php',1,'2026-11-24 01:00:30'),(13,'restore_completed','Restore completed','Selected-table restore completed using backup_selected_20261110_020000.sql (placeholder).','warning','backup','restore_log','2','Admin','modules/backup_restore/index.php',1,'2026-11-10 02:15:00'),(14,'system_activity','System activity summary','Daily system activity summary generated (placeholder).','info','system','activity',NULL,'All','modules/dashboard/index.php',1,'2026-11-24 06:30:00'),(15,'low_stock','Low stock: Pork Chop (Sample)','Pork Chop (Sample) has only 8.500 left (min 10.000).','warning','inventory','product','5','All','modules/inventory/index.php?q=Pork+Chop+%28Sample%29',1,'2026-11-30 13:39:26'),(16,'low_stock','Low stock: Chicken Wings (Sample)','Chicken Wings (Sample) has only 4.000 left (min 10.000).','warning','inventory','product','9','All','modules/inventory/index.php?q=Chicken+Wings+%28Sample%29',1,'2026-11-30 13:39:26'),(17,'low_stock','Low stock: Beef Liver (Sample)','Beef Liver (Sample) has only 7.000 left (min 10.000).','warning','inventory','product','16','All','modules/inventory/index.php?q=Beef+Liver+%28Sample%29',1,'2026-11-30 13:39:26'),(18,'low_stock','Low stock: Chicken Thigh Fillet (Sample)','Chicken Thigh Fillet (Sample) has only 5.000 left (min 10.000).','warning','inventory','product','21','All','modules/inventory/index.php?q=Chicken+Thigh+Fillet+%28Sample%29',1,'2026-11-30 13:39:26'),(19,'sale_recorded','New sale recorded','A sale was recorded.','success','sales','sale','31','All','modules/sales/receipt.php?id=31',1,'2026-11-30 14:36:56'),(20,'out_of_stock','Out of stock: Pork Chop (Sample)','Pork Chop (Sample) is out of stock.','danger','inventory','product','5','All','modules/inventory/index.php?q=Pork+Chop+%28Sample%29',1,'2026-11-30 14:36:56'),(21,'staff_account_updated','Staff restored','Archived Demo Staff was restored.','success','users','user','4','Admin',NULL,1,'2026-11-30 14:57:51'),(22,'staff_account_updated','Staff archived','Archived Demo Staff was archived.','warning','users','user','4','Admin',NULL,1,'2026-11-30 14:57:59'),(23,'staff_account_updated','Staff archived','Maria Demo Staff was archived.','warning','users','user','3','Admin',NULL,1,'2026-11-30 14:58:27'),(24,'staff_account_updated','Staff restored','Maria Demo Staff was restored.','success','users','user','3','Admin',NULL,1,'2026-11-30 15:19:24'),(25,'restore_completed','Restore completed','Full restore executed (75 statements).','success','backup_restore','restore','3','Admin',NULL,1,'2026-11-30 15:30:15'),(26,'staff_account_updated','Staff updated','Maria was updated.','info','users','user','3','Admin','modules/users/index.php',1,'2026-11-30 15:33:23'),(27,'staff_account_updated','Staff archived','Maria was archived.','warning','users','user','3','Admin',NULL,1,'2026-11-30 15:33:36'),(28,'staff_account_updated','Staff restored','Maria was restored.','success','users','user','3','Admin',NULL,1,'2026-11-30 15:41:12');
/*!40000 ALTER TABLE `notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `sale_id` bigint unsigned NOT NULL,
  `payment_method` enum('Cash','GCash') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount_tendered` decimal(12,2) NOT NULL DEFAULT '0.00',
  `change_amount` decimal(12,2) NOT NULL DEFAULT '0.00',
  `reference_number` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payment_status` enum('Pending','Paid','Failed','Refunded','Voided') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Paid',
  `paid_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_payments_sale` (`sale_id`),
  KEY `idx_payments_method_status` (`payment_method`,`payment_status`),
  CONSTRAINT `fk_payments_sale` FOREIGN KEY (`sale_id`) REFERENCES `sales` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `chk_payments_amounts_nonneg` CHECK (((`amount_tendered` >= 0) and (`change_amount` >= 0)))
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments`
--

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
INSERT INTO `payments` VALUES (1,1,'Cash',900.00,48.80,NULL,'Paid','2026-09-02 09:15:00','2026-09-02 09:15:00','2026-09-02 09:15:00'),(2,2,'GCash',481.60,0.00,'GCASH-SAMPLE-0904','Paid','2026-09-04 11:40:00','2026-09-04 11:40:00','2026-09-04 11:40:00'),(3,3,'Cash',700.00,95.20,NULL,'Paid','2026-09-06 15:05:00','2026-09-06 15:05:00','2026-09-06 15:05:00'),(4,4,'Cash',700.00,11.20,NULL,'Paid','2026-09-10 10:20:00','2026-09-10 10:20:00','2026-09-10 10:20:00'),(5,5,'Cash',1000.00,21.12,NULL,'Paid','2026-09-12 13:50:00','2026-09-12 13:50:00','2026-09-12 13:50:00'),(6,6,'GCash',397.60,0.00,'GCASH-SAMPLE-0918','Paid','2026-09-18 16:10:00','2026-09-18 16:10:00','2026-09-18 16:10:00'),(7,7,'Cash',900.00,26.40,NULL,'Paid','2026-09-22 09:35:00','2026-09-22 09:35:00','2026-09-22 09:35:00'),(8,8,'Cash',550.00,46.00,NULL,'Paid','2026-09-25 14:25:00','2026-09-25 14:25:00','2026-09-25 14:25:00'),(9,9,'Cash',1200.00,12.80,NULL,'Paid','2026-10-01 10:05:00','2026-10-01 10:05:00','2026-10-01 10:05:00'),(10,10,'GCash',582.40,0.00,'GCASH-SAMPLE-1003','Paid','2026-10-03 12:15:00','2026-10-03 12:15:00','2026-10-03 12:15:00'),(11,11,'Cash',800.00,83.20,NULL,'Paid','2026-10-05 17:00:00','2026-10-05 17:00:00','2026-10-05 17:00:00'),(12,12,'Cash',1000.00,20.00,NULL,'Paid','2026-10-08 09:50:00','2026-10-08 09:50:00','2026-10-08 09:50:00'),(13,13,'Cash',800.00,16.00,NULL,'Paid','2026-10-11 14:40:00','2026-10-11 14:40:00','2026-10-11 15:05:00'),(14,14,'GCash',369.60,0.00,'GCASH-SAMPLE-1014','Paid','2026-10-14 11:30:00','2026-10-14 11:30:00','2026-10-14 11:30:00'),(15,15,'Cash',1200.00,91.20,NULL,'Paid','2026-10-18 16:45:00','2026-10-18 16:45:00','2026-10-18 16:45:00'),(16,16,'Cash',650.00,22.80,NULL,'Paid','2026-10-22 10:25:00','2026-10-22 10:25:00','2026-10-22 10:25:00'),(17,17,'GCash',481.60,0.00,'GCASH-SAMPLE-1026','Paid','2026-10-26 13:05:00','2026-10-26 13:05:00','2026-10-26 13:05:00'),(18,18,'Cash',1400.00,39.20,NULL,'Paid','2026-10-29 15:55:00','2026-10-29 15:55:00','2026-10-29 15:55:00'),(19,19,'Cash',900.00,76.80,NULL,'Paid','2026-11-02 09:10:00','2026-11-02 09:10:00','2026-11-02 09:10:00'),(20,20,'GCash',672.00,0.00,'GCASH-SAMPLE-1104','Paid','2026-11-04 12:35:00','2026-11-04 12:35:00','2026-11-04 12:35:00'),(21,21,'Cash',1000.00,59.20,NULL,'Paid','2026-11-06 16:20:00','2026-11-06 16:20:00','2026-11-06 16:20:00'),(22,22,'Cash',600.00,62.40,NULL,'Paid','2026-11-08 10:45:00','2026-11-08 10:45:00','2026-11-08 10:45:00'),(23,23,'Cash',1200.00,57.60,NULL,'Paid','2026-11-10 14:15:00','2026-11-10 14:15:00','2026-11-10 14:15:00'),(24,24,'GCash',744.80,0.00,'GCASH-SAMPLE-1112','Paid','2026-11-12 11:05:00','2026-11-12 11:05:00','2026-11-12 11:05:00'),(25,25,'Cash',500.00,63.20,NULL,'Refunded','2026-11-14 17:25:00','2026-11-14 17:25:00','2026-11-14 18:00:00'),(26,26,'Cash',1100.00,80.80,NULL,'Paid','2026-11-16 09:40:00','2026-11-16 09:40:00','2026-11-16 09:40:00'),(27,27,'Cash',1000.00,36.80,NULL,'Paid','2026-11-18 13:30:00','2026-11-18 13:30:00','2026-11-18 13:30:00'),(28,28,'GCash',694.40,0.00,'GCASH-SAMPLE-1120','Voided','2026-11-20 15:10:00','2026-11-20 15:10:00','2026-11-20 15:40:00'),(29,29,'Cash',1200.00,35.20,NULL,'Paid','2026-11-22 11:20:00','2026-11-22 11:20:00','2026-11-22 11:20:00'),(30,30,'Cash',1600.00,4.00,NULL,'Paid','2026-11-24 07:30:00','2026-11-24 07:30:00','2026-11-24 07:30:00'),(31,31,'Cash',2720.00,0.00,NULL,'Paid','2026-11-30 14:36:56','2026-11-30 14:36:56','2026-11-30 14:36:56');
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product_categories`
--

DROP TABLE IF EXISTS `product_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product_categories` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('Active','Inactive','Archived') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_product_categories_name` (`name`),
  KEY `idx_product_categories_status` (`status`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product_categories`
--

LOCK TABLES `product_categories` WRITE;
/*!40000 ALTER TABLE `product_categories` DISABLE KEYS */;
INSERT INTO `product_categories` VALUES (1,'Beef','Fresh and frozen beef cuts (placeholder)','Active','2026-01-10 08:00:00','2026-01-10 08:00:00'),(2,'Pork','Pork cuts and portions (placeholder)','Active','2026-01-10 08:05:00','2026-01-10 08:05:00'),(3,'Chicken','Chicken cuts and whole items (placeholder)','Active','2026-01-10 08:10:00','2026-01-10 08:10:00'),(4,'Processed Meats','Tocino, longganisa, and similar items (placeholder)','Active','2026-01-10 08:15:00','2026-01-10 08:15:00'),(5,'Offal & Specialty','Special cuts and assorted items (placeholder)','Active','2026-01-10 08:20:00','2026-01-10 08:20:00');
/*!40000 ALTER TABLE `product_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `products`
--

DROP TABLE IF EXISTS `products`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `products` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `category_id` int unsigned DEFAULT NULL,
  `name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `meat_type` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `description` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `price` decimal(12,2) NOT NULL DEFAULT '0.00',
  `unit` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'kg',
  `stock_quantity` decimal(12,3) NOT NULL DEFAULT '0.000',
  `min_stock_level` decimal(12,3) NOT NULL DEFAULT '10.000',
  `image_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `barcode` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `supplier` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('Active','Inactive','Archived','Deleted') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `created_by` int unsigned DEFAULT NULL,
  `updated_by` int unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `archived_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_products_barcode` (`barcode`),
  KEY `idx_products_category_status` (`category_id`,`status`),
  KEY `idx_products_name` (`name`),
  KEY `idx_products_status` (`status`),
  KEY `idx_products_stock` (`stock_quantity`),
  KEY `fk_products_created_by` (`created_by`),
  KEY `fk_products_updated_by` (`updated_by`),
  CONSTRAINT `fk_products_category` FOREIGN KEY (`category_id`) REFERENCES `product_categories` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_products_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_products_updated_by` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `chk_products_min_stock_nonneg` CHECK ((`min_stock_level` >= 0)),
  CONSTRAINT `chk_products_price_nonneg` CHECK ((`price` >= 0)),
  CONSTRAINT `chk_products_stock_nonneg` CHECK ((`stock_quantity` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=23 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,1,'Beef Brisket (Sample)','Beef','Placeholder beef brisket cut for demo.',420.00,'kg',28.500,10.000,'assets/images/products/Beef_Brisket.png','BCN-BEEF-001','Sample Supplier A','Active',1,1,'2026-01-12 09:00:00','2026-11-24 07:30:00',NULL,NULL),(4,2,'Pork Belly Slab (Sample)','Pork','Placeholder pork belly slab.',390.00,'kg',34.000,10.000,'assets/images/products/Pork_BellySlab.png','BCN-PORK-001','Sample Supplier C','Active',1,1,'2026-01-13 08:30:00','2026-11-24 07:40:00',NULL,NULL),(5,2,'Pork Chop (Sample)','Pork','Placeholder pork chop cuts.',320.00,'kg',0.000,10.000,'assets/images/products/Pork_Chop.png','BCN-PORK-002','Sample Supplier C','Active',1,1,'2026-01-13 08:40:00','2026-11-30 14:36:56',NULL,NULL),(6,2,'Pork Kasim (Sample)','Pork','Placeholder pork shoulder cut.',310.00,'kg',18.000,10.000,'assets/images/products/Pork_Kasim.png','BCN-PORK-003','Sample Supplier C','Active',1,1,'2026-01-13 08:50:00','2026-11-22 15:00:00',NULL,NULL),(8,3,'Chicken Breast Fillet (Sample)','Chicken','Placeholder boneless chicken breast.',280.00,'kg',12.000,10.000,'assets/images/products/Chicken_Breast.png','BCN-CHKN-002','Sample Supplier D','Active',1,1,'2026-01-14 09:10:00','2026-11-24 07:50:00',NULL,NULL),(9,3,'Chicken Wings (Sample)','Chicken','Placeholder chicken wings tray.',260.00,'tray',4.000,10.000,'assets/images/products/Chicken_Wings.png','BCN-CHKN-003','Sample Supplier D','Active',1,1,'2026-01-14 09:20:00','2026-11-24 07:50:00',NULL,NULL),(10,4,'Pork Tocino Pack (Sample)','Processed Meat','Placeholder sweet cured pork tocino.',145.00,'pack',40.000,10.000,'assets/images/products/Processed_PorkTocino.png','BCN-PROC-001','Sample Supplier E','Active',1,1,'2026-01-15 10:00:00','2026-11-24 08:00:00',NULL,NULL),(11,4,'Chicken Longganisa Pack (Sample)','Processed Meat','Placeholder chicken longganisa.',135.00,'pack',36.000,10.000,'assets/images/products/Processed_ChickenLongganisa.png','BCN-PROC-002','Sample Supplier E','Active',1,1,'2026-01-15 10:10:00','2026-11-24 08:00:00',NULL,NULL),(12,4,'Beef Tapa Pack (Sample)','Processed Meat','Placeholder marinated beef tapa.',165.00,'pack',22.000,10.000,'assets/images/products/Processed_BeefTapa.png','BCN-PROC-003','Sample Supplier E','Active',1,1,'2026-01-15 10:20:00','2026-11-24 08:00:00',NULL,NULL),(13,1,'Beef Short Ribs (Sample)','Beef','Placeholder beef short ribs.',540.00,'kg',14.000,10.000,'assets/images/products/Beef_ShortRibs.png','BCN-BEEF-004','Sample Supplier A','Active',1,1,'2026-02-01 09:00:00','2026-11-24 08:00:00',NULL,NULL),(16,5,'Beef Liver (Sample)','Offal','Placeholder beef liver item.',210.00,'kg',7.000,10.000,'assets/images/products/Beef_Liver.png','BCN-OFFAL-001','Sample Supplier F','Active',1,1,'2026-02-05 08:00:00','2026-11-24 08:00:00',NULL,NULL),(21,3,'Chicken Thigh Fillet (Sample)','Chicken','Placeholder chicken thigh fillet.',295.00,'kg',5.000,10.000,'assets/images/products/Chicken_Thigh.png','BCN-CHKN-005','Sample Supplier D','Active',1,1,'2026-02-10 09:20:00','2026-11-24 08:00:00',NULL,NULL),(22,5,'testing product','Offal & Specialty',NULL,0.00,'kg',0.000,10.000,'uploads/products/product_1796034516_5f8c9364.jpg',NULL,NULL,'Deleted',1,1,'2026-11-30 18:28:36','2026-11-30 18:42:28',NULL,'2026-11-30 18:42:28');
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reports`
--

DROP TABLE IF EXISTS `reports`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reports` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `report_type` enum('sales','inventory') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `output_format` enum('screen','print','pdf','csv','excel') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'screen',
  `date_from` date DEFAULT NULL,
  `date_to` date DEFAULT NULL,
  `parameters_json` json DEFAULT NULL,
  `file_path` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` enum('generated','failed','archived') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'generated',
  `summary_text` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `generated_by` int unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_reports_type_created` (`report_type`,`created_at`),
  KEY `idx_reports_dates` (`date_from`,`date_to`),
  KEY `fk_reports_generated_by` (`generated_by`),
  CONSTRAINT `fk_reports_generated_by` FOREIGN KEY (`generated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reports`
--

LOCK TABLES `reports` WRITE;
/*!40000 ALTER TABLE `reports` DISABLE KEYS */;
INSERT INTO `reports` VALUES (1,'sales','screen','2026-09-01','2026-09-30','{\"grouping\": \"daily,weekly,monthly\", \"include_chart\": true}',NULL,'generated','September sales report summary (placeholder)',1,'2026-10-01 08:00:00'),(2,'inventory','csv',NULL,NULL,'{\"include_low_stock\": true, \"include_movements\": true}','uploads/reports/inventory_20261015.csv','generated','Inventory snapshot/export (placeholder)',1,'2026-10-15 08:30:00'),(3,'sales','pdf','2026-10-01','2026-10-31','{\"by_staff\": true, \"grouping\": \"daily,weekly,monthly\"}','uploads/reports/sales_20261031.pdf','generated','October sales report PDF/print-ready (placeholder)',1,'2026-11-01 08:00:00'),(4,'inventory','print',NULL,NULL,'{\"include_archived\": true, \"include_categories\": true}',NULL,'generated','Printable inventory report (placeholder)',1,'2026-11-20 09:00:00'),(5,'sales','excel','2026-11-01','2026-11-24','{\"grouping\": \"daily,weekly,monthly\", \"top_products\": true}','uploads/reports/sales_20261124.xlsx','generated','Current period sales export (placeholder)',1,'2026-11-24 07:00:00');
/*!40000 ALTER TABLE `reports` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `restore_logs`
--

DROP TABLE IF EXISTS `restore_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `restore_logs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `backup_id` bigint unsigned DEFAULT NULL,
  `restore_type` enum('full','selected') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'full',
  `source_file_name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `source_file_path` varchar(500) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `selected_tables` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `validation_status` enum('pending','passed','failed') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `validation_message` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `safety_backup_id` bigint unsigned DEFAULT NULL,
  `status` enum('pending','completed','failed','cancelled') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `notes` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `performed_by` int unsigned DEFAULT NULL,
  `started_at` datetime DEFAULT NULL,
  `completed_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_restore_logs_backup` (`backup_id`),
  KEY `idx_restore_logs_status_created` (`status`,`created_at`),
  KEY `fk_restore_logs_safety_backup` (`safety_backup_id`),
  KEY `fk_restore_logs_user` (`performed_by`),
  CONSTRAINT `fk_restore_logs_backup` FOREIGN KEY (`backup_id`) REFERENCES `backups` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_restore_logs_safety_backup` FOREIGN KEY (`safety_backup_id`) REFERENCES `backups` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_restore_logs_user` FOREIGN KEY (`performed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `restore_logs`
--

LOCK TABLES `restore_logs` WRITE;
/*!40000 ALTER TABLE `restore_logs` DISABLE KEYS */;
INSERT INTO `restore_logs` VALUES (1,1,'full','backup_full_20261015_010000.sql','uploads/backups/backup_full_20261015_010000.sql','ALL','passed','Validation passed (placeholder)',2,'completed','Test restore in demo workflow (placeholder)',1,'2026-10-15 02:00:00','2026-10-15 02:03:00','2026-10-15 02:03:00'),(2,2,'selected','backup_selected_20261110_020000.sql','uploads/backups/backup_selected_20261110_020000.sql','products,stock_movements','passed','Selected tables validated (placeholder)',3,'completed','Selected-table restore demo record',1,'2026-11-10 02:10:00','2026-11-10 02:15:00','2026-11-10 02:15:00'),(3,NULL,'full','backup_testing.sql',NULL,NULL,'passed','Backup validation passed.',4,'completed','Full restore executed (75 statements).',1,'2026-11-30 15:30:15','2026-11-30 15:30:15','2026-11-30 15:30:15');
/*!40000 ALTER TABLE `restore_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `roles`
--

DROP TABLE IF EXISTS `roles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `roles` (
  `id` tinyint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_roles_name` (`name`),
  UNIQUE KEY `uk_roles_slug` (`slug`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `roles`
--

LOCK TABLES `roles` WRITE;
/*!40000 ALTER TABLE `roles` DISABLE KEYS */;
INSERT INTO `roles` VALUES (1,'Admin','admin','Admin/Owner role with full system access','2026-01-05 08:00:00','2026-01-05 08:00:00'),(2,'Staff','staff','Staff role with operational access based on RBAC rules','2026-01-05 08:00:00','2026-01-05 08:00:00');
/*!40000 ALTER TABLE `roles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sale_items`
--

DROP TABLE IF EXISTS `sale_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sale_items` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `sale_id` bigint unsigned NOT NULL,
  `product_id` int unsigned DEFAULT NULL,
  `product_name_snapshot` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `meat_type_snapshot` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `unit_snapshot` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `unit_price` decimal(12,2) NOT NULL,
  `quantity` decimal(12,3) NOT NULL,
  `line_subtotal` decimal(12,2) NOT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_sale_items_sale` (`sale_id`),
  KEY `idx_sale_items_product` (`product_id`),
  CONSTRAINT `fk_sale_items_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_sale_items_sale` FOREIGN KEY (`sale_id`) REFERENCES `sales` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `chk_sale_items_amounts_nonneg` CHECK (((`unit_price` >= 0) and (`line_subtotal` >= 0))),
  CONSTRAINT `chk_sale_items_qty_positive` CHECK ((`quantity` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=64 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sale_items`
--

LOCK TABLES `sale_items` WRITE;
/*!40000 ALTER TABLE `sale_items` DISABLE KEYS */;
INSERT INTO `sale_items` VALUES (1,1,4,'Pork Belly Slab (Sample)','Pork','kg',390.00,1.000,390.00,'2026-09-02 09:15:00','2026-09-02 09:15:00'),(2,1,10,'Pork Tocino Pack (Sample)','Processed Meat','pack',145.00,2.000,290.00,'2026-09-02 09:15:00','2026-09-02 09:15:00'),(3,1,NULL,'Pork Blood Cubes (Sample)','Offal','tray',95.00,0.842,80.00,'2026-09-02 09:15:00','2026-09-02 09:15:00'),(4,2,NULL,'Whole Chicken (Sample)','Chicken','piece',220.00,1.000,220.00,'2026-09-04 11:40:00','2026-09-04 11:40:00'),(5,2,11,'Chicken Longganisa Pack (Sample)','Processed Meat','pack',135.00,1.000,135.00,'2026-09-04 11:40:00','2026-09-04 11:40:00'),(6,2,NULL,'Smoked Ham Slices (Sample)','Processed Meat','pack',190.00,0.395,75.00,'2026-09-04 11:40:00','2026-09-04 11:40:00'),(7,3,1,'Beef Brisket (Sample)','Beef','kg',420.00,1.000,420.00,'2026-09-06 15:05:00','2026-09-06 15:05:00'),(8,3,12,'Beef Tapa Pack (Sample)','Processed Meat','pack',165.00,0.727,120.00,'2026-09-06 15:05:00','2026-09-06 15:05:00'),(9,4,NULL,'Pork Liempo Strips (Sample)','Pork','kg',375.00,1.000,375.00,'2026-09-10 10:20:00','2026-09-10 10:20:00'),(10,4,NULL,'Chicken Drumsticks (Sample)','Chicken','kg',240.00,1.000,240.00,'2026-09-10 10:20:00','2026-09-10 10:20:00'),(11,5,13,'Beef Short Ribs (Sample)','Beef','kg',540.00,1.000,540.00,'2026-09-12 13:50:00','2026-09-12 13:50:00'),(12,5,4,'Pork Belly Slab (Sample)','Pork','kg',390.00,0.974,380.00,'2026-09-12 13:50:00','2026-09-12 13:50:00'),(13,6,10,'Pork Tocino Pack (Sample)','Processed Meat','pack',145.00,1.000,145.00,'2026-09-18 16:10:00','2026-09-18 16:10:00'),(14,6,11,'Chicken Longganisa Pack (Sample)','Processed Meat','pack',135.00,1.556,210.00,'2026-09-18 16:10:00','2026-09-18 16:10:00'),(15,7,1,'Beef Brisket (Sample)','Beef','kg',420.00,1.000,420.00,'2026-09-22 09:35:00','2026-09-22 09:35:00'),(16,7,8,'Chicken Breast Fillet (Sample)','Chicken','kg',280.00,1.286,360.00,'2026-09-22 09:35:00','2026-09-22 09:35:00'),(17,8,NULL,'Whole Chicken (Sample)','Chicken','piece',220.00,1.000,220.00,'2026-09-25 14:25:00','2026-09-25 14:25:00'),(18,8,NULL,'Chicken Drumsticks (Sample)','Chicken','kg',240.00,0.958,230.00,'2026-09-25 14:25:00','2026-09-25 14:25:00'),(19,9,NULL,'Beef Ribeye Slice (Sample)','Beef','kg',680.00,1.000,680.00,'2026-10-01 10:05:00','2026-10-01 10:05:00'),(20,9,4,'Pork Belly Slab (Sample)','Pork','kg',390.00,0.974,380.00,'2026-10-01 10:05:00','2026-10-01 10:05:00'),(21,10,NULL,'Pork Liempo Strips (Sample)','Pork','kg',375.00,1.000,375.00,'2026-10-03 12:15:00','2026-10-03 12:15:00'),(22,10,10,'Pork Tocino Pack (Sample)','Processed Meat','pack',145.00,1.000,145.00,'2026-10-03 12:15:00','2026-10-03 12:15:00'),(23,11,5,'Pork Chop (Sample)','Pork','kg',320.00,1.000,320.00,'2026-10-05 17:00:00','2026-10-05 17:00:00'),(24,11,8,'Chicken Breast Fillet (Sample)','Chicken','kg',280.00,1.143,320.00,'2026-10-05 17:00:00','2026-10-05 17:00:00'),(25,12,1,'Beef Brisket (Sample)','Beef','kg',420.00,1.250,525.00,'2026-10-08 09:50:00','2026-10-08 09:50:00'),(26,12,NULL,'Pork Ribs Rack (Sample)','Pork','kg',410.00,0.854,350.00,'2026-10-08 09:50:00','2026-10-08 09:50:00'),(27,13,13,'Beef Short Ribs (Sample)','Beef','kg',540.00,1.000,540.00,'2026-10-11 14:40:00','2026-10-11 15:05:00'),(28,13,12,'Beef Tapa Pack (Sample)','Processed Meat','pack',165.00,0.970,160.00,'2026-10-11 14:40:00','2026-10-11 15:05:00'),(29,14,11,'Chicken Longganisa Pack (Sample)','Processed Meat','pack',135.00,1.000,135.00,'2026-10-14 11:30:00','2026-10-14 11:30:00'),(30,14,NULL,'Skinless Longganisa (Sample)','Processed Meat','pack',150.00,1.300,195.00,'2026-10-14 11:30:00','2026-10-14 11:30:00'),(31,15,4,'Pork Belly Slab (Sample)','Pork','kg',390.00,1.500,585.00,'2026-10-18 16:45:00','2026-10-18 16:45:00'),(32,15,NULL,'Whole Chicken (Sample)','Chicken','piece',220.00,1.841,405.00,'2026-10-18 16:45:00','2026-10-18 16:45:00'),(33,16,NULL,'Chicken Drumsticks (Sample)','Chicken','kg',240.00,1.000,240.00,'2026-10-22 10:25:00','2026-10-22 10:25:00'),(34,16,5,'Pork Chop (Sample)','Pork','kg',320.00,1.000,320.00,'2026-10-22 10:25:00','2026-10-22 10:25:00'),(35,17,10,'Pork Tocino Pack (Sample)','Processed Meat','pack',145.00,1.000,145.00,'2026-10-26 13:05:00','2026-10-26 13:05:00'),(36,17,8,'Chicken Breast Fillet (Sample)','Chicken','kg',280.00,1.018,285.00,'2026-10-26 13:05:00','2026-10-26 13:05:00'),(37,18,NULL,'Beef Ribeye Slice (Sample)','Beef','kg',680.00,1.000,680.00,'2026-10-29 15:55:00','2026-10-29 15:55:00'),(38,18,13,'Beef Short Ribs (Sample)','Beef','kg',540.00,0.991,535.00,'2026-10-29 15:55:00','2026-10-29 15:55:00'),(39,19,4,'Pork Belly Slab (Sample)','Pork','kg',390.00,1.000,390.00,'2026-11-02 09:10:00','2026-11-02 09:10:00'),(40,19,NULL,'Pork Liempo Strips (Sample)','Pork','kg',375.00,0.920,345.00,'2026-11-02 09:10:00','2026-11-02 09:10:00'),(41,20,NULL,'Whole Chicken (Sample)','Chicken','piece',220.00,1.000,220.00,'2026-11-04 12:35:00','2026-11-04 12:35:00'),(42,20,NULL,'Smoked Ham Slices (Sample)','Processed Meat','pack',190.00,2.000,380.00,'2026-11-04 12:35:00','2026-11-04 12:35:00'),(43,21,1,'Beef Brisket (Sample)','Beef','kg',420.00,1.000,420.00,'2026-11-06 16:20:00','2026-11-06 16:20:00'),(44,21,4,'Pork Belly Slab (Sample)','Pork','kg',390.00,1.077,420.00,'2026-11-06 16:20:00','2026-11-06 16:20:00'),(45,22,NULL,'Chicken Drumsticks (Sample)','Chicken','kg',240.00,1.000,240.00,'2026-11-08 10:45:00','2026-11-08 10:45:00'),(46,22,11,'Chicken Longganisa Pack (Sample)','Processed Meat','pack',135.00,1.778,240.00,'2026-11-08 10:45:00','2026-11-08 10:45:00'),(47,23,13,'Beef Short Ribs (Sample)','Beef','kg',540.00,1.000,540.00,'2026-11-10 14:15:00','2026-11-10 14:15:00'),(48,23,4,'Pork Belly Slab (Sample)','Pork','kg',390.00,1.231,480.00,'2026-11-10 14:15:00','2026-11-10 14:15:00'),(49,24,8,'Chicken Breast Fillet (Sample)','Chicken','kg',280.00,1.250,350.00,'2026-11-12 11:05:00','2026-11-12 11:05:00'),(50,24,NULL,'Pork Ribs Rack (Sample)','Pork','kg',410.00,0.768,315.00,'2026-11-12 11:05:00','2026-11-12 11:05:00'),(51,25,4,'Pork Belly Slab (Sample)','Pork','kg',390.00,1.000,390.00,'2026-11-14 17:25:00','2026-11-14 17:25:00'),(52,26,1,'Beef Brisket (Sample)','Beef','kg',420.00,1.000,420.00,'2026-11-16 09:40:00','2026-11-16 09:40:00'),(53,26,10,'Pork Tocino Pack (Sample)','Processed Meat','pack',145.00,2.000,290.00,'2026-11-16 09:40:00','2026-11-16 09:40:00'),(54,26,12,'Beef Tapa Pack (Sample)','Processed Meat','pack',165.00,1.212,200.00,'2026-11-16 09:40:00','2026-11-16 09:40:00'),(55,27,NULL,'Beef Ribeye Slice (Sample)','Beef','kg',680.00,0.500,340.00,'2026-11-18 13:30:00','2026-11-18 13:30:00'),(56,27,NULL,'Pork Liempo Strips (Sample)','Pork','kg',375.00,1.387,520.00,'2026-11-18 13:30:00','2026-11-18 13:30:00'),(57,28,6,'Pork Kasim (Sample)','Pork','kg',310.00,2.000,620.00,'2026-11-20 15:10:00','2026-11-20 15:10:00'),(58,29,4,'Pork Belly Slab (Sample)','Pork','kg',390.00,1.000,390.00,'2026-11-22 11:20:00','2026-11-22 11:20:00'),(59,29,9,'Chicken Wings (Sample)','Chicken','tray',260.00,2.000,520.00,'2026-11-22 11:20:00','2026-11-22 11:20:00'),(60,29,16,'Beef Liver (Sample)','Offal','kg',210.00,0.619,130.00,'2026-11-22 11:20:00','2026-11-22 11:20:00'),(61,30,1,'Beef Brisket (Sample)','Beef','kg',420.00,2.000,840.00,'2026-11-24 07:30:00','2026-11-24 07:30:00'),(62,30,4,'Pork Belly Slab (Sample)','Pork','kg',390.00,1.500,585.00,'2026-11-24 07:30:00','2026-11-24 07:30:00'),(63,31,5,'Pork Chop (Sample)','Pork','kg',320.00,8.500,2720.00,'2026-11-30 14:36:56','2026-11-30 14:36:56');
/*!40000 ALTER TABLE `sale_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sales`
--

DROP TABLE IF EXISTS `sales`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sales` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `receipt_number` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `sale_datetime` datetime NOT NULL,
  `cashier_user_id` int unsigned NOT NULL,
  `customer_name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `subtotal` decimal(12,2) NOT NULL DEFAULT '0.00',
  `discount_percent` decimal(5,2) NOT NULL DEFAULT '0.00',
  `discount_amount` decimal(12,2) NOT NULL DEFAULT '0.00',
  `vat_rate_percent` decimal(5,2) NOT NULL DEFAULT '12.00',
  `vat_amount` decimal(12,2) NOT NULL DEFAULT '0.00',
  `total_amount` decimal(12,2) NOT NULL DEFAULT '0.00',
  `payment_method` enum('Cash','GCash') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount_paid` decimal(12,2) NOT NULL DEFAULT '0.00',
  `change_due` decimal(12,2) NOT NULL DEFAULT '0.00',
  `status` enum('Completed','Edited','Voided','Deleted') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Completed',
  `review_confirmed_at` datetime DEFAULT NULL,
  `remarks` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `void_reason` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_by` int unsigned DEFAULT NULL,
  `updated_by` int unsigned DEFAULT NULL,
  `voided_by` int unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `voided_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_sales_receipt_number` (`receipt_number`),
  KEY `idx_sales_datetime` (`sale_datetime`),
  KEY `idx_sales_cashier_datetime` (`cashier_user_id`,`sale_datetime`),
  KEY `idx_sales_status` (`status`),
  KEY `idx_sales_payment_method` (`payment_method`),
  KEY `fk_sales_created_by` (`created_by`),
  KEY `fk_sales_updated_by` (`updated_by`),
  KEY `fk_sales_voided_by` (`voided_by`),
  CONSTRAINT `fk_sales_cashier` FOREIGN KEY (`cashier_user_id`) REFERENCES `users` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_sales_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_sales_updated_by` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_sales_voided_by` FOREIGN KEY (`voided_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `chk_sales_totals_nonneg` CHECK (((`subtotal` >= 0) and (`discount_amount` >= 0) and (`vat_amount` >= 0) and (`total_amount` >= 0) and (`amount_paid` >= 0) and (`change_due` >= 0)))
) ENGINE=InnoDB AUTO_INCREMENT=32 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales`
--

LOCK TABLES `sales` WRITE;
/*!40000 ALTER TABLE `sales` DISABLE KEYS */;
INSERT INTO `sales` VALUES (1,'CNM-20260902-0001','2026-09-02 09:15:00',2,'Walk-in Sample',760.00,0.00,0.00,12.00,91.20,851.20,'Cash',900.00,48.80,'Completed','2026-09-02 09:14:30','Sample completed sale',NULL,2,2,NULL,'2026-09-02 09:15:00','2026-09-02 09:15:00',NULL),(2,'CNM-20260904-0002','2026-09-04 11:40:00',3,NULL,430.00,0.00,0.00,12.00,51.60,481.60,'GCash',481.60,0.00,'Completed','2026-09-04 11:39:40','Sample GCash sale',NULL,3,3,NULL,'2026-09-04 11:40:00','2026-09-04 11:40:00',NULL),(3,'CNM-20260906-0003','2026-09-06 15:05:00',2,'Walk-in Sample',540.00,0.00,0.00,12.00,64.80,604.80,'Cash',700.00,95.20,'Completed','2026-09-06 15:04:20',NULL,NULL,2,2,NULL,'2026-09-06 15:05:00','2026-09-06 15:05:00',NULL),(4,'CNM-20260910-0004','2026-09-10 10:20:00',3,NULL,615.00,0.00,0.00,12.00,73.80,688.80,'Cash',700.00,11.20,'Completed','2026-09-10 10:19:40',NULL,NULL,3,3,NULL,'2026-09-10 10:20:00','2026-09-10 10:20:00',NULL),(5,'CNM-20260912-0005','2026-09-12 13:50:00',2,'Walk-in Sample',920.00,5.00,46.00,12.00,104.88,978.88,'Cash',1000.00,21.12,'Completed','2026-09-12 13:49:30','Sample discounted sale',NULL,2,2,NULL,'2026-09-12 13:50:00','2026-09-12 13:50:00',NULL),(6,'CNM-20260918-0006','2026-09-18 16:10:00',3,NULL,355.00,0.00,0.00,12.00,42.60,397.60,'GCash',397.60,0.00,'Completed','2026-09-18 16:09:30',NULL,NULL,3,3,NULL,'2026-09-18 16:10:00','2026-09-18 16:10:00',NULL),(7,'CNM-20260922-0007','2026-09-22 09:35:00',2,'Walk-in Sample',780.00,0.00,0.00,12.00,93.60,873.60,'Cash',900.00,26.40,'Completed','2026-09-22 09:34:20',NULL,NULL,2,2,NULL,'2026-09-22 09:35:00','2026-09-22 09:35:00',NULL),(8,'CNM-20260925-0008','2026-09-25 14:25:00',3,NULL,450.00,0.00,0.00,12.00,54.00,504.00,'Cash',550.00,46.00,'Completed','2026-09-25 14:24:45',NULL,NULL,3,3,NULL,'2026-09-25 14:25:00','2026-09-25 14:25:00',NULL),(9,'CNM-20261001-0009','2026-10-01 10:05:00',2,'Walk-in Sample',1060.00,0.00,0.00,12.00,127.20,1187.20,'Cash',1200.00,12.80,'Completed','2026-10-01 10:04:30',NULL,NULL,2,2,NULL,'2026-10-01 10:05:00','2026-10-01 10:05:00',NULL),(10,'CNM-20261003-0010','2026-10-03 12:15:00',3,NULL,520.00,0.00,0.00,12.00,62.40,582.40,'GCash',582.40,0.00,'Completed','2026-10-03 12:14:30',NULL,NULL,3,3,NULL,'2026-10-03 12:15:00','2026-10-03 12:15:00',NULL),(11,'CNM-20261005-0011','2026-10-05 17:00:00',2,'Walk-in Sample',640.00,0.00,0.00,12.00,76.80,716.80,'Cash',800.00,83.20,'Completed','2026-10-05 16:59:30',NULL,NULL,2,2,NULL,'2026-10-05 17:00:00','2026-10-05 17:00:00',NULL),(12,'CNM-20261008-0012','2026-10-08 09:50:00',3,NULL,875.00,0.00,0.00,12.00,105.00,980.00,'Cash',1000.00,20.00,'Completed','2026-10-08 09:49:20',NULL,NULL,3,3,NULL,'2026-10-08 09:50:00','2026-10-08 09:50:00',NULL),(13,'CNM-20261011-0013','2026-10-11 14:40:00',2,'Walk-in Sample',700.00,0.00,0.00,12.00,84.00,784.00,'Cash',800.00,16.00,'Edited','2026-10-11 14:39:20','Corrected quantity before finalization (placeholder edited record)',NULL,2,1,NULL,'2026-10-11 14:40:00','2026-10-11 15:05:00',NULL),(14,'CNM-20261014-0014','2026-10-14 11:30:00',3,NULL,330.00,0.00,0.00,12.00,39.60,369.60,'GCash',369.60,0.00,'Completed','2026-10-14 11:29:40',NULL,NULL,3,3,NULL,'2026-10-14 11:30:00','2026-10-14 11:30:00',NULL),(15,'CNM-20261018-0015','2026-10-18 16:45:00',2,'Walk-in Sample',990.00,0.00,0.00,12.00,118.80,1108.80,'Cash',1200.00,91.20,'Completed','2026-10-18 16:44:30',NULL,NULL,2,2,NULL,'2026-10-18 16:45:00','2026-10-18 16:45:00',NULL),(16,'CNM-20261022-0016','2026-10-22 10:25:00',3,NULL,560.00,0.00,0.00,12.00,67.20,627.20,'Cash',650.00,22.80,'Completed','2026-10-22 10:24:40',NULL,NULL,3,3,NULL,'2026-10-22 10:25:00','2026-10-22 10:25:00',NULL),(17,'CNM-20261026-0017','2026-10-26 13:05:00',2,'Walk-in Sample',430.00,0.00,0.00,12.00,51.60,481.60,'GCash',481.60,0.00,'Completed','2026-10-26 13:04:30',NULL,NULL,2,2,NULL,'2026-10-26 13:05:00','2026-10-26 13:05:00',NULL),(18,'CNM-20261029-0018','2026-10-29 15:55:00',3,NULL,1215.00,0.00,0.00,12.00,145.80,1360.80,'Cash',1400.00,39.20,'Completed','2026-10-29 15:54:20',NULL,NULL,3,3,NULL,'2026-10-29 15:55:00','2026-10-29 15:55:00',NULL),(19,'CNM-20261102-0019','2026-11-02 09:10:00',2,'Walk-in Sample',735.00,0.00,0.00,12.00,88.20,823.20,'Cash',900.00,76.80,'Completed','2026-11-02 09:09:30',NULL,NULL,2,2,NULL,'2026-11-02 09:10:00','2026-11-02 09:10:00',NULL),(20,'CNM-20261104-0020','2026-11-04 12:35:00',3,NULL,600.00,0.00,0.00,12.00,72.00,672.00,'GCash',672.00,0.00,'Completed','2026-11-04 12:34:30',NULL,NULL,3,3,NULL,'2026-11-04 12:35:00','2026-11-04 12:35:00',NULL),(21,'CNM-20261106-0021','2026-11-06 16:20:00',2,'Walk-in Sample',840.00,0.00,0.00,12.00,100.80,940.80,'Cash',1000.00,59.20,'Completed','2026-11-06 16:19:30',NULL,NULL,2,2,NULL,'2026-11-06 16:20:00','2026-11-06 16:20:00',NULL),(22,'CNM-20261108-0022','2026-11-08 10:45:00',3,NULL,480.00,0.00,0.00,12.00,57.60,537.60,'Cash',600.00,62.40,'Completed','2026-11-08 10:44:30',NULL,NULL,3,3,NULL,'2026-11-08 10:45:00','2026-11-08 10:45:00',NULL),(23,'CNM-20261110-0023','2026-11-10 14:15:00',2,'Walk-in Sample',1020.00,0.00,0.00,12.00,122.40,1142.40,'Cash',1200.00,57.60,'Completed','2026-11-10 14:14:30',NULL,NULL,2,2,NULL,'2026-11-10 14:15:00','2026-11-10 14:15:00',NULL),(24,'CNM-20261112-0024','2026-11-12 11:05:00',3,NULL,665.00,0.00,0.00,12.00,79.80,744.80,'GCash',744.80,0.00,'Completed','2026-11-12 11:04:30',NULL,NULL,3,3,NULL,'2026-11-12 11:05:00','2026-11-12 11:05:00',NULL),(25,'CNM-20261114-0025','2026-11-14 17:25:00',2,'Walk-in Sample',390.00,0.00,0.00,12.00,46.80,436.80,'Cash',500.00,63.20,'Deleted','2026-11-14 17:24:30','Deleted demo record (placeholder)','Incorrect test entry removed by admin',2,1,1,'2026-11-14 17:25:00','2026-11-14 18:00:00',NULL),(26,'CNM-20261116-0026','2026-11-16 09:40:00',3,NULL,910.00,0.00,0.00,12.00,109.20,1019.20,'Cash',1100.00,80.80,'Completed','2026-11-16 09:39:30',NULL,NULL,3,3,NULL,'2026-11-16 09:40:00','2026-11-16 09:40:00',NULL),(27,'CNM-20261118-0027','2026-11-18 13:30:00',2,'Walk-in Sample',860.00,0.00,0.00,12.00,103.20,963.20,'Cash',1000.00,36.80,'Completed','2026-11-18 13:29:30',NULL,NULL,2,2,NULL,'2026-11-18 13:30:00','2026-11-18 13:30:00',NULL),(28,'CNM-20261120-0028','2026-11-20 15:10:00',3,NULL,620.00,0.00,0.00,12.00,74.40,694.40,'GCash',694.40,0.00,'Voided','2026-11-20 15:09:30','Voided demo sale (placeholder)','Customer cancellation before pickup',3,1,1,'2026-11-20 15:10:00','2026-11-20 15:40:00','2026-11-20 15:40:00'),(29,'CNM-20261122-0029','2026-11-22 11:20:00',2,'Walk-in Sample',1040.00,0.00,0.00,12.00,124.80,1164.80,'Cash',1200.00,35.20,'Completed','2026-11-22 11:19:30',NULL,NULL,2,2,NULL,'2026-11-22 11:20:00','2026-11-22 11:20:00',NULL),(30,'CNM-20261124-0030','2026-11-24 07:30:00',2,'Walk-in Sample',1425.00,0.00,0.00,12.00,171.00,1596.00,'Cash',1600.00,4.00,'Completed','2026-11-24 07:29:30','Recent sale for dashboard/trends demo',NULL,2,2,NULL,'2026-11-24 07:30:00','2026-11-24 07:30:00',NULL),(31,'CNM-20261130-0001','2026-11-30 14:36:56',1,NULL,2720.00,0.00,0.00,0.00,0.00,2720.00,'Cash',2720.00,0.00,'Completed','2026-11-30 14:36:56',NULL,NULL,1,1,NULL,'2026-11-30 14:36:56','2026-11-30 14:36:56',NULL);
/*!40000 ALTER TABLE `sales` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `settings`
--

DROP TABLE IF EXISTS `settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `settings` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `setting_group` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'general',
  `setting_key` varchar(100) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `setting_value` text CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci,
  `value_type` enum('string','number','boolean','json') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'string',
  `description` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_editable` tinyint(1) NOT NULL DEFAULT '1',
  `updated_by` int unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_settings_key` (`setting_key`),
  KEY `idx_settings_group` (`setting_group`),
  KEY `fk_settings_updated_by` (`updated_by`),
  CONSTRAINT `fk_settings_updated_by` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `settings`
--

LOCK TABLES `settings` WRITE;
/*!40000 ALTER TABLE `settings` DISABLE KEYS */;
INSERT INTO `settings` VALUES (1,'business','business_name','Come N’ Meatshop','string','Business display name (placeholder allowed)',1,1,'2026-01-05 08:10:00','2026-01-05 08:10:00'),(2,'business','business_address','[Business Address Placeholder]','string','Business address placeholder',1,1,'2026-01-05 08:10:00','2026-01-05 08:10:00'),(3,'business','business_contact','[Contact Number Placeholder]','string','Business contact number placeholder',1,1,'2026-01-05 08:10:00','2026-01-05 08:10:00'),(4,'business','business_email','[Business Email Placeholder]','string','Business email placeholder',1,1,'2026-01-05 08:10:00','2026-01-05 08:10:00'),(5,'business','business_logo','assets/images/login/comenmeatslogo.png','string','Official Come N’ Meatshop logo asset path',1,1,'2026-01-05 08:10:00','2026-01-05 08:10:00'),(6,'receipt','receipt_footer','Thank you for shopping at Come N’ Meatshop!','string','Receipt footer text',1,1,'2026-01-05 08:10:00','2026-01-05 08:10:00'),(7,'localization','currency_code','PHP','string','Currency code',1,1,'2026-01-05 08:10:00','2026-01-05 08:10:00'),(8,'localization','currency_symbol','₱','string','Currency symbol (Philippine Peso)',1,1,'2026-01-05 08:10:00','2026-01-05 08:10:00'),(9,'localization','default_language','en','string','Default language (en/fil)',1,1,'2026-01-05 08:10:00','2026-01-05 08:10:00'),(10,'localization','supported_languages','[\"en\",\"fil\"]','json','Supported languages for config-based bilingual approach',1,1,'2026-01-05 08:10:00','2026-01-05 08:10:00'),(11,'sales','vat_rate_percent','12.00','number','Default VAT/tax rate (configurable)',1,1,'2026-01-05 08:10:00','2026-01-05 08:10:00'),(12,'sales','default_discount_percent','0.00','number','Default discount; discounts allowed per sale',1,1,'2026-01-05 08:10:00','2026-01-05 08:10:00'),(13,'inventory','default_min_stock_level','10','number','Default minimum stock level (editable per product)',1,1,'2026-01-05 08:10:00','2026-01-05 08:10:00'),(14,'sales','payment_methods','[\"Cash\",\"GCash\"]','json','Enabled payment methods',1,1,'2026-01-05 08:10:00','2026-01-05 08:10:00'),(15,'notifications','email_notifications_enabled','false','boolean','Optional email notification structure (disabled by default)',1,1,'2026-01-05 08:10:00','2026-01-05 08:10:00');
/*!40000 ALTER TABLE `settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `stock_movements`
--

DROP TABLE IF EXISTS `stock_movements`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `stock_movements` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `product_id` int unsigned NOT NULL,
  `movement_type` enum('stock_in','stock_out','sale_deduction','sale_restore','adjustment','void_restore','edit_adjustment','initial') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `quantity_change` decimal(12,3) NOT NULL,
  `quantity_before` decimal(12,3) DEFAULT NULL,
  `quantity_after` decimal(12,3) DEFAULT NULL,
  `reference_type` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `reference_id` int unsigned DEFAULT NULL,
  `remarks` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `performed_by` int unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `idx_stock_movements_product_created` (`product_id`,`created_at`),
  KEY `idx_stock_movements_type` (`movement_type`),
  KEY `idx_stock_movements_reference` (`reference_type`,`reference_id`),
  KEY `fk_stock_movements_user` (`performed_by`),
  CONSTRAINT `fk_stock_movements_product` FOREIGN KEY (`product_id`) REFERENCES `products` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_stock_movements_user` FOREIGN KEY (`performed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `stock_movements`
--

LOCK TABLES `stock_movements` WRITE;
/*!40000 ALTER TABLE `stock_movements` DISABLE KEYS */;
INSERT INTO `stock_movements` VALUES (1,1,'initial',40.000,0.000,40.000,'setup',NULL,'Initial stock (placeholder)',1,'2026-09-01 08:00:00'),(4,4,'initial',50.000,0.000,50.000,'setup',NULL,'Initial stock (placeholder)',1,'2026-09-01 08:15:00'),(5,5,'initial',20.000,0.000,20.000,'setup',NULL,'Initial stock (placeholder)',1,'2026-09-01 08:20:00'),(6,6,'initial',25.000,0.000,25.000,'setup',NULL,'Initial stock (placeholder)',1,'2026-09-01 08:25:00'),(8,8,'initial',20.000,0.000,20.000,'setup',NULL,'Initial stock (placeholder)',1,'2026-09-01 08:35:00'),(9,9,'initial',18.000,0.000,18.000,'setup',NULL,'Initial stock (placeholder)',1,'2026-09-01 08:40:00'),(10,10,'initial',60.000,0.000,60.000,'setup',NULL,'Initial stock (placeholder)',1,'2026-09-01 08:45:00'),(11,11,'initial',50.000,0.000,50.000,'setup',NULL,'Initial stock (placeholder)',1,'2026-09-01 08:50:00'),(12,12,'initial',35.000,0.000,35.000,'setup',NULL,'Initial stock (placeholder)',1,'2026-09-01 08:55:00'),(13,13,'initial',20.000,0.000,20.000,'setup',NULL,'Initial stock (placeholder)',1,'2026-09-01 09:00:00'),(16,16,'initial',15.000,0.000,15.000,'setup',NULL,'Initial stock (placeholder)',1,'2026-09-01 09:15:00'),(21,21,'initial',12.000,0.000,12.000,'setup',NULL,'Initial stock (placeholder)',1,'2026-09-01 09:40:00'),(23,4,'stock_in',10.000,40.000,50.000,'manual',NULL,'Restock delivery (placeholder)',1,'2026-10-10 10:00:00'),(24,10,'stock_in',20.000,40.000,60.000,'manual',NULL,'Restock delivery (placeholder)',1,'2026-10-10 10:10:00'),(26,1,'sale_deduction',-2.000,30.500,28.500,'sale',30,'Sale deduction (placeholder)',2,'2026-11-24 07:30:00'),(27,4,'sale_deduction',-1.500,35.500,34.000,'sale',30,'Sale deduction (placeholder)',2,'2026-11-24 07:30:00'),(28,6,'sale_restore',2.000,16.000,18.000,'sale_void',28,'Stock restored after void (placeholder)',1,'2026-11-22 15:30:00'),(29,9,'sale_deduction',-2.000,6.000,4.000,'sale',29,'Sale deduction leading to low stock (placeholder)',3,'2026-11-23 17:10:00'),(30,5,'sale_deduction',-8.500,8.500,0.000,'sale',31,'Sale deduction',1,'2026-11-30 14:36:56');
/*!40000 ALTER TABLE `stock_movements` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_notifications`
--

DROP TABLE IF EXISTS `user_notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_notifications` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `notification_id` bigint unsigned NOT NULL,
  `user_id` int unsigned NOT NULL,
  `is_read` tinyint(1) NOT NULL DEFAULT '0',
  `read_at` datetime DEFAULT NULL,
  `is_cleared` tinyint(1) NOT NULL DEFAULT '0',
  `cleared_at` datetime DEFAULT NULL,
  `opened_at` datetime DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_user_notifications` (`notification_id`,`user_id`),
  KEY `idx_user_notifications_user_state` (`user_id`,`is_cleared`,`is_read`,`created_at`),
  CONSTRAINT `fk_user_notifications_notification` FOREIGN KEY (`notification_id`) REFERENCES `notifications` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_user_notifications_user` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=53 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_notifications`
--

LOCK TABLES `user_notifications` WRITE;
/*!40000 ALTER TABLE `user_notifications` DISABLE KEYS */;
INSERT INTO `user_notifications` VALUES (13,5,1,1,'2026-11-24 07:31:00',0,NULL,'2026-11-24 07:31:00','2026-11-24 07:30:10'),(14,5,2,1,'2026-11-24 07:30:20',1,'2026-11-24 07:45:00','2026-11-24 07:30:20','2026-11-24 07:30:10'),(15,5,3,0,NULL,0,NULL,NULL,'2026-11-24 07:30:10'),(16,6,1,1,'2026-10-11 15:10:00',0,NULL,'2026-10-11 15:09:00','2026-10-11 15:05:00'),(17,7,1,1,'2026-11-20 15:45:00',0,NULL,'2026-11-20 15:44:00','2026-11-20 15:40:00'),(18,8,1,1,'2026-11-14 18:05:00',0,NULL,'2026-11-14 18:04:00','2026-11-14 18:00:00'),(19,9,1,1,'2026-02-10 10:20:00',1,'2026-02-10 11:00:00','2026-02-10 10:19:00','2026-02-10 10:15:00'),(20,10,1,0,NULL,0,NULL,NULL,'2026-11-23 17:45:00'),(21,11,1,1,'2026-09-01 09:10:00',1,'2026-09-01 09:30:00','2026-09-01 09:09:00','2026-09-01 09:00:00'),(22,12,1,1,'2026-11-24 01:05:00',0,NULL,'2026-11-24 01:04:00','2026-11-24 01:00:30'),(23,13,1,1,'2026-11-10 02:20:00',0,NULL,'2026-11-10 02:19:00','2026-11-10 02:15:00'),(24,14,1,0,NULL,0,NULL,NULL,'2026-11-24 06:30:00'),(25,14,2,0,NULL,0,NULL,NULL,'2026-11-24 06:30:00'),(26,14,3,1,'2026-11-24 06:45:00',0,NULL,'2026-11-24 06:44:00','2026-11-24 06:30:00'),(27,15,1,0,NULL,0,NULL,NULL,'2026-11-30 13:39:26'),(28,15,2,0,NULL,0,NULL,NULL,'2026-11-30 13:39:26'),(29,15,3,0,NULL,0,NULL,NULL,'2026-11-30 13:39:26'),(30,16,1,0,NULL,0,NULL,NULL,'2026-11-30 13:39:26'),(31,16,2,0,NULL,0,NULL,NULL,'2026-11-30 13:39:26'),(32,16,3,0,NULL,0,NULL,NULL,'2026-11-30 13:39:26'),(33,17,1,0,NULL,0,NULL,NULL,'2026-11-30 13:39:26'),(34,17,2,0,NULL,0,NULL,NULL,'2026-11-30 13:39:26'),(35,17,3,0,NULL,0,NULL,NULL,'2026-11-30 13:39:26'),(36,18,1,0,NULL,0,NULL,NULL,'2026-11-30 13:39:26'),(37,18,2,0,NULL,0,NULL,NULL,'2026-11-30 13:39:26'),(38,18,3,0,NULL,0,NULL,NULL,'2026-11-30 13:39:26'),(39,19,1,0,NULL,0,NULL,NULL,'2026-11-30 14:36:56'),(40,19,2,0,NULL,0,NULL,NULL,'2026-11-30 14:36:56'),(41,19,3,0,NULL,0,NULL,NULL,'2026-11-30 14:36:56'),(42,20,1,0,NULL,0,NULL,NULL,'2026-11-30 14:36:56'),(43,20,2,0,NULL,0,NULL,NULL,'2026-11-30 14:36:56'),(44,20,3,0,NULL,0,NULL,NULL,'2026-11-30 14:36:56'),(45,21,1,0,NULL,0,NULL,NULL,'2026-11-30 14:57:51'),(46,22,1,0,NULL,0,NULL,NULL,'2026-11-30 14:57:59'),(47,23,1,0,NULL,0,NULL,NULL,'2026-11-30 14:58:27'),(48,24,1,0,NULL,0,NULL,NULL,'2026-11-30 15:19:24'),(49,25,1,0,NULL,0,NULL,NULL,'2026-11-30 15:30:15'),(50,26,1,0,NULL,0,NULL,NULL,'2026-11-30 15:33:23'),(51,27,1,0,NULL,0,NULL,NULL,'2026-11-30 15:33:36'),(52,28,1,0,NULL,0,NULL,NULL,'2026-11-30 15:41:12');
/*!40000 ALTER TABLE `user_notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `role_id` tinyint unsigned NOT NULL,
  `username` varchar(50) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `password_hash` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `full_name` varchar(150) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(30) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `avatar_path` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `language_preference` enum('en','fil') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'en',
  `status` enum('Active','Inactive','Archived','Deleted') CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Active',
  `is_owner` tinyint(1) NOT NULL DEFAULT '0',
  `last_login_at` datetime DEFAULT NULL,
  `created_by` int unsigned DEFAULT NULL,
  `updated_by` int unsigned DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `updated_at` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  `archived_at` datetime DEFAULT NULL,
  `deleted_at` datetime DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uk_users_username` (`username`),
  UNIQUE KEY `uk_users_email` (`email`),
  KEY `idx_users_role_status` (`role_id`,`status`),
  KEY `idx_users_status` (`status`),
  KEY `fk_users_created_by` (`created_by`),
  KEY `fk_users_updated_by` (`updated_by`),
  CONSTRAINT `fk_users_created_by` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_users_role` FOREIGN KEY (`role_id`) REFERENCES `roles` (`id`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_users_updated_by` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,1,'admin','admin@comenmeatshop.com','$2y$10$78wbN/XvQiw.1sG4Pv8RYex0nE50ZrYGrPNzGVbwJBOU187cSdXRO','Demo Admin Owner','[Contact Number Placeholder]','assets/images/placeholders/avatar-placeholder.svg','en','Active',1,'2026-12-01 11:41:40',NULL,1,'2026-01-05 08:05:00','2026-12-01 11:41:40',NULL,NULL),(2,2,'staff','staff@comenmeatshop.com','$2y$10$8UyPXZiSiwDmLjr9Uj/p4uuCFh6x2lICZkEF5RVChqpLvePXWucQW','Demo Staff One','[Contact Number Placeholder]','assets/images/placeholders/avatar-placeholder.svg','en','Active',0,'2026-11-30 16:40:22',1,1,'2026-01-06 09:00:00','2026-11-30 16:40:22',NULL,NULL),(3,2,'staff.maria','staff.maria.placeholder@comenmeatshop.com','$2y$10$8UyPXZiSiwDmLjr9Uj/p4uuCFh6x2lICZkEF5RVChqpLvePXWucQW','Maria',NULL,'assets/images/placeholders/avatar-placeholder.svg','fil','Active',0,'2026-11-23 17:45:00',1,1,'2026-02-10 10:15:00','2026-11-30 15:41:12',NULL,NULL),(4,2,'staff.archived','archived.staff.placeholder@comenmeatshop.com','$2y$10$8UyPXZiSiwDmLjr9Uj/p4uuCFh6x2lICZkEF5RVChqpLvePXWucQW','Archived Demo Staff',NULL,'assets/images/placeholders/avatar-placeholder.svg','en','Archived',0,'2026-08-15 14:00:00',1,1,'2026-03-01 08:30:00','2026-11-30 14:57:59','2026-11-30 14:57:59',NULL);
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

-- Dump completed on 2026-12-01 11:53:41
