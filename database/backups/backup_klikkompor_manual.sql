-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: localhost    Database: klikkompor_db
-- ------------------------------------------------------
-- Server version	8.0.41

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
-- Table structure for table `activity_logs`
--

DROP TABLE IF EXISTS `activity_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `activity_logs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `actor_id` bigint unsigned DEFAULT NULL,
  `actor_role` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'system',
  `event_name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `entity_type` varchar(60) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `entity_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `platform` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'api',
  `old_values` json DEFAULT NULL,
  `new_values` json DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'success',
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `activity_logs_actor_id_foreign` (`actor_id`),
  KEY `activity_logs_actor_role_index` (`actor_role`),
  KEY `activity_logs_event_name_index` (`event_name`),
  KEY `activity_logs_entity_type_index` (`entity_type`),
  KEY `activity_logs_entity_id_index` (`entity_id`),
  KEY `activity_logs_created_at_index` (`created_at`),
  CONSTRAINT `activity_logs_actor_id_foreign` FOREIGN KEY (`actor_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=246 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `activity_logs`
--

LOCK TABLES `activity_logs` WRITE;
/*!40000 ALTER TABLE `activity_logs` DISABLE KEYS */;
INSERT INTO `activity_logs` VALUES (1,1,'admin','user.account.created','Inisialisasi akun Super Admin sistem','User',1,'127.0.0.1','Symfony','api',NULL,NULL,'success','2026-10-19 05:24:55'),(2,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-19 05:54:39'),(3,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-19 06:00:43'),(4,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-19 06:02:04'),(5,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-19 06:30:21'),(6,NULL,'system','auth.login.failed','Percobaan login gagal untuk identifier: dewi@example.com',NULL,NULL,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'failed','2026-10-24 07:14:52'),(7,NULL,'system','auth.login.failed','Percobaan login gagal untuk identifier: dewi@example.com',NULL,NULL,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'failed','2026-10-24 07:15:03'),(8,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-24 07:15:19'),(9,2,'technician','auth.login.success','Login berhasil sebagai technician','User',2,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-24 07:49:06'),(10,NULL,'system','auth.login.failed','Percobaan login gagal untuk identifier: dewi@example.com',NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','api',NULL,NULL,'failed','2026-10-26 05:14:25'),(11,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-10-26 05:14:45'),(12,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-10-26 06:34:00'),(13,4,'customer','order.created','Pelanggan membuat pesanan baru: KP-20261026-V6KP7','Order',3,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','api',NULL,'{\"id\": 3, \"status\": \"pending\", \"address\": \"Jl. Raplesia No. 10, Kel. Patriot Kec. Lubuk Baja, Kepulauan Riau\", \"discount\": \"0.00\", \"latitude\": null, \"subtotal\": \"75000.00\", \"longitude\": null, \"created_at\": \"2026-10-26T13:34:26.000000Z\", \"stove_type\": null, \"updated_at\": \"2026-10-26T13:34:26.000000Z\", \"customer_id\": 4, \"stove_brand\": null, \"order_number\": \"KP-20261026-V6KP7\", \"scheduled_at\": \"2026-10-27T20:34:25.000000Z\", \"total_amount\": \"90000.00\", \"customer_name\": \"Dewi Lestari\", \"technician_id\": null, \"transport_fee\": \"15000.00\", \"customer_phone\": \"087812345678\", \"payment_method\": \"qris\", \"payment_status\": \"unpaid\", \"problem_description\": \"Pemantik Api Tidak Berfungsi\"}','success','2026-10-26 06:34:26'),(14,2,'technician','auth.login.success','Login berhasil sebagai technician','User',2,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-10-26 06:35:22'),(15,2,'technician','auth.login.success','Login berhasil sebagai technician','User',2,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-10-26 06:37:45'),(16,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-10-26 06:38:26'),(17,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-10-26 06:42:00'),(18,2,'technician','auth.login.success','Login berhasil sebagai technician','User',2,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-10-26 06:42:14'),(19,2,'technician','auth.login.success','Login berhasil sebagai technician','User',2,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-10-26 06:46:37'),(20,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-10-26 06:47:03'),(21,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-10-26 06:47:54'),(22,2,'technician','auth.login.success','Login berhasil sebagai technician','User',2,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-10-26 06:51:24'),(23,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-10-26 06:51:42'),(24,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-10-26 06:57:00'),(25,NULL,'system','auth.login.failed','Percobaan login gagal untuk identifier: agus.teknisi@klikkompor.com',NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','api',NULL,NULL,'failed','2026-10-26 06:58:45'),(26,2,'technician','auth.login.success','Login berhasil sebagai technician','User',2,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-10-26 06:58:55'),(27,2,'technician','auth.login.success','Login berhasil sebagai technician','User',2,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-10-26 07:03:21'),(28,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-10-26 07:03:42'),(29,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-10-26 07:05:08'),(30,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-10-26 07:09:56'),(31,2,'technician','auth.login.success','Login berhasil sebagai technician','User',2,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-10-26 07:10:37'),(32,2,'technician','order.status_transition','Perubahan status pesanan KP-20261026-V6KP7 dari pending ke on_the_way','Order',3,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','api','{\"status\": \"pending\"}','{\"status\": \"on_the_way\"}','success','2026-10-26 07:10:49'),(33,2,'technician','order.status_transition','Perubahan status pesanan KP-20261026-V6KP7 dari on_the_way ke in_progress','Order',3,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','api','{\"status\": \"on_the_way\"}','{\"status\": \"in_progress\"}','success','2026-10-26 07:11:02'),(34,2,'technician','order.status_transition','Perubahan status pesanan KP-20261026-V6KP7 dari in_progress ke completed','Order',3,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','api','{\"status\": \"in_progress\"}','{\"status\": \"completed\"}','success','2026-10-26 07:12:26'),(35,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-10-26 07:18:33'),(36,4,'customer','order.created','Pelanggan membuat pesanan baru: KP-20261026-GLBEV','Order',4,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','api',NULL,'{\"id\": 4, \"status\": \"pending\", \"address\": \"Jl. Raplesia No. 10, Kel. Patriot Kec. Lubuk Baja, Kepulauan Riau\", \"discount\": \"0.00\", \"latitude\": null, \"subtotal\": \"75000.00\", \"longitude\": null, \"created_at\": \"2026-10-26T14:18:57.000000Z\", \"stove_type\": null, \"updated_at\": \"2026-10-26T14:18:57.000000Z\", \"customer_id\": 4, \"stove_brand\": null, \"order_number\": \"KP-20261026-GLBEV\", \"scheduled_at\": \"2026-10-27T21:18:56.000000Z\", \"total_amount\": \"90000.00\", \"customer_name\": \"Dewi Lestari\", \"technician_id\": null, \"transport_fee\": \"15000.00\", \"customer_phone\": \"087812345678\", \"payment_method\": \"qris\", \"payment_status\": \"unpaid\", \"problem_description\": \"Kebocoran Gas / Bau Gas Menyengat\"}','success','2026-10-26 07:18:57'),(37,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-10-26 07:24:45'),(38,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-10-26 07:25:37'),(39,2,'technician','auth.login.success','Login berhasil sebagai technician','User',2,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-10-26 07:25:58'),(40,2,'technician','order.technician_responded','Teknisi Agus Priyanto menerima pesanan KP-20261026-GLBEV','Order',4,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-10-26 07:26:17'),(41,2,'technician','order.status_transition','Perubahan status pesanan KP-20261026-GLBEV dari pending ke accepted','Order',4,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','api','{\"status\": \"pending\"}','{\"status\": \"accepted\"}','success','2026-10-26 07:26:17'),(42,2,'technician','order.status_transition','Perubahan status pesanan KP-20261026-GLBEV dari accepted ke in_progress','Order',4,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','api','{\"status\": \"accepted\"}','{\"status\": \"in_progress\"}','success','2026-10-26 07:26:36'),(43,2,'technician','order.status_transition','Perubahan status pesanan KP-20261026-GLBEV dari in_progress ke completed','Order',4,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','api','{\"status\": \"in_progress\"}','{\"status\": \"completed\"}','success','2026-10-26 07:26:51'),(44,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-10-26 07:29:27'),(45,2,'technician','auth.login.success','Login berhasil sebagai technician','User',2,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-10-26 07:30:10'),(46,4,'customer','order.created','Pelanggan membuat pesanan baru: KP-20261026-7QVKM','Order',5,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','api',NULL,'{\"id\": 5, \"status\": \"pending\", \"address\": \"Jl. Raplesia No. 10, Kel. Patriot Kec. Lubuk Baja, Kepulauan Riau\", \"discount\": \"0.00\", \"latitude\": null, \"subtotal\": \"75000.00\", \"longitude\": null, \"created_at\": \"2026-10-26T14:30:57.000000Z\", \"stove_type\": null, \"updated_at\": \"2026-10-26T14:30:57.000000Z\", \"customer_id\": 4, \"stove_brand\": null, \"order_number\": \"KP-20261026-7QVKM\", \"scheduled_at\": \"2026-10-27T21:30:56.000000Z\", \"total_amount\": \"90000.00\", \"customer_name\": \"Dewi Lestari\", \"technician_id\": null, \"transport_fee\": \"15000.00\", \"customer_phone\": \"087812345678\", \"payment_method\": \"qris\", \"payment_status\": \"unpaid\", \"problem_description\": \"Pemantik Api Tidak Berfungsi\"}','success','2026-10-26 07:30:57'),(47,2,'technician','order.technician_responded','Teknisi Agus Priyanto menerima pesanan KP-20261026-7QVKM','Order',5,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-10-26 07:31:09'),(48,2,'technician','order.status_transition','Perubahan status pesanan KP-20261026-7QVKM dari pending ke accepted','Order',5,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','api','{\"status\": \"pending\"}','{\"status\": \"accepted\"}','success','2026-10-26 07:31:09'),(49,2,'technician','order.status_transition','Perubahan status pesanan KP-20261026-7QVKM dari accepted ke in_progress','Order',5,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','api','{\"status\": \"accepted\"}','{\"status\": \"in_progress\"}','success','2026-10-26 07:31:40'),(50,2,'technician','order.status_transition','Perubahan status pesanan KP-20261026-7QVKM dari in_progress ke in_progress','Order',5,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','api','{\"status\": \"in_progress\"}','{\"status\": \"in_progress\"}','success','2026-10-26 07:31:53'),(51,2,'technician','auth.login.success','Login berhasil sebagai technician','User',2,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-10-26 07:37:46'),(52,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-10-26 07:37:48'),(53,4,'customer','order.created','Pelanggan membuat pesanan baru: KP-20261026-4QN9C','Order',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','api',NULL,'{\"id\": 6, \"status\": \"pending\", \"address\": \"Jl. Raplesia No. 10, Kel. Patriot Kec. Lubuk Baja, Kepulauan Riau\", \"discount\": \"0.00\", \"latitude\": null, \"subtotal\": \"75000.00\", \"longitude\": null, \"created_at\": \"2026-10-26T14:38:20.000000Z\", \"stove_type\": null, \"updated_at\": \"2026-10-26T14:38:20.000000Z\", \"customer_id\": 4, \"stove_brand\": null, \"order_number\": \"KP-20261026-4QN9C\", \"scheduled_at\": \"2026-10-27T21:38:19.000000Z\", \"total_amount\": \"90000.00\", \"customer_name\": \"Dewi Lestari\", \"technician_id\": null, \"transport_fee\": \"15000.00\", \"customer_phone\": \"087812345678\", \"payment_method\": \"cash\", \"payment_status\": \"unpaid\", \"problem_description\": \"Pemantik Api Tidak Berfungsi\"}','success','2026-10-26 07:38:20'),(54,2,'technician','order.status_transition','Perubahan status pesanan KP-20261026-4QN9C dari pending ke in_progress','Order',6,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','api','{\"status\": \"pending\"}','{\"status\": \"in_progress\"}','success','2026-10-26 07:38:39'),(55,2,'technician','auth.login.success','Login berhasil sebagai technician','User',2,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-26 07:53:59'),(56,2,'technician','order.status_transition','Perubahan status pesanan KP-20261026-4QN9C dari in_progress ke completed','Order',6,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api','{\"status\": \"in_progress\"}','{\"status\": \"completed\"}','success','2026-10-26 07:55:07'),(57,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-26 07:56:01'),(58,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-26 07:56:33'),(59,4,'customer','auth.logout','User logout dari sesi','User',4,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-26 07:57:35'),(60,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Linux; Android 16; Pixel 10) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Mobile Safari/537.36','api',NULL,NULL,'success','2026-10-26 08:01:22'),(61,2,'technician','auth.login.success','Login berhasil sebagai technician','User',2,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-26 09:29:23'),(62,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-26 09:31:19'),(63,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-26 09:37:04'),(64,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-26 09:42:09'),(65,NULL,'system','auth.password.forgot','Permintaan reset kata sandi diajukan','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-10-26 10:13:41'),(66,2,'technician','auth.login.success','Login berhasil sebagai technician','User',2,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-26 10:14:53'),(67,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-10-26 10:16:07'),(68,2,'technician','auth.login.success','Login berhasil sebagai technician','User',2,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-26 10:21:20'),(69,2,'technician','auth.login.success','Login berhasil sebagai technician','User',2,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-26 10:35:27'),(70,2,'technician','auth.login.success','Login berhasil sebagai technician','User',2,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-10-26 10:37:46'),(71,2,'technician','auth.login.success','Login berhasil sebagai technician','User',2,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-26 10:42:12'),(72,2,'technician','auth.login.success','Login berhasil sebagai technician','User',2,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-26 10:45:46'),(73,2,'technician','auth.login.success','Login berhasil sebagai technician','User',2,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-26 10:52:18'),(74,2,'technician','auth.login.success','Login berhasil sebagai technician','User',2,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-26 10:56:20'),(75,2,'technician','auth.login.success','Login berhasil sebagai technician','User',2,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-26 11:00:55'),(76,2,'technician','auth.logout','User logout dari sesi','User',2,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-26 11:01:09'),(77,2,'technician','auth.login.success','Login berhasil sebagai technician','User',2,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-26 11:05:41'),(78,2,'technician','auth.login.success','Login berhasil sebagai technician','User',2,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-26 11:09:39'),(79,2,'technician','auth.login.success','Login berhasil sebagai technician','User',2,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-26 11:12:12'),(80,2,'technician','auth.login.success','Login berhasil sebagai technician','User',2,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-26 11:15:40'),(81,2,'technician','auth.logout','User logout dari sesi','User',2,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-26 11:15:53'),(82,2,'technician','auth.login.success','Login berhasil sebagai technician','User',2,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-26 11:19:06'),(83,2,'technician','auth.logout','User logout dari sesi','User',2,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-26 11:19:53'),(84,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-26 11:20:11'),(85,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-26 11:24:45'),(86,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-26 11:28:30'),(87,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-26 11:29:00'),(88,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-26 11:30:58'),(89,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-26 11:33:36'),(90,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-26 11:34:14'),(91,2,'technician','auth.login.success','Login berhasil sebagai technician','User',2,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-26 11:56:13'),(92,2,'technician','auth.logout','User logout dari sesi','User',2,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-26 11:56:39'),(93,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-26 11:56:51'),(94,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-10-26 12:01:22'),(95,2,'technician','auth.login.success','Login berhasil sebagai technician','User',2,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-26 12:05:28'),(96,2,'technician','auth.logout','User logout dari sesi','User',2,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-26 12:05:36'),(97,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-26 12:05:47'),(98,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-26 12:09:15'),(99,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-26 12:18:08'),(100,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-10-26 12:24:15'),(101,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-26 12:27:33'),(102,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Linux; Android 16; Pixel 10) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Mobile Safari/537.36','api',NULL,NULL,'success','2026-10-26 12:30:40'),(103,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Linux; Android 16; Pixel 10) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Mobile Safari/537.36','api',NULL,NULL,'success','2026-10-26 12:32:48'),(104,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Linux; Android 16; Pixel 10) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Mobile Safari/537.36','api',NULL,NULL,'success','2026-10-26 12:34:48'),(105,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-26 12:36:38'),(106,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-26 12:39:27'),(107,4,'customer','order.created','Pelanggan membuat pesanan baru: KP-20261026-U3A6H','Order',7,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,'{\"id\": 7, \"status\": \"pending\", \"address\": \"Ruko Batam Centre Blok A No. 8, Kel. Teluk Tering, Kec. Batam Kota, Kota Batam, Kepulauan Riau\", \"discount\": \"0.00\", \"latitude\": null, \"subtotal\": \"95000.00\", \"longitude\": null, \"created_at\": \"2026-10-26T19:39:57.000000Z\", \"stove_type\": null, \"updated_at\": \"2026-10-26T19:39:57.000000Z\", \"customer_id\": 4, \"stove_brand\": null, \"order_number\": \"KP-20261026-U3A6H\", \"scheduled_at\": \"2026-10-29T08:00:00.000000Z\", \"total_amount\": \"110000.00\", \"customer_name\": \"Dewi Lestari\", \"technician_id\": null, \"transport_fee\": \"15000.00\", \"customer_phone\": \"087812345678\", \"payment_method\": \"cash\", \"payment_status\": \"unpaid\", \"problem_description\": \"Pemantik tidak berfungsi: dll\"}','success','2026-10-26 12:39:57'),(108,2,'technician','auth.login.success','Login berhasil sebagai technician','User',2,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-26 12:40:59'),(109,2,'technician','order.technician_responded','Teknisi Agus Priyanto menerima pesanan KP-20261026-U3A6H','Order',7,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-26 12:41:14'),(110,2,'technician','order.status_transition','Perubahan status pesanan KP-20261026-U3A6H dari pending ke accepted','Order',7,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api','{\"status\": \"pending\"}','{\"status\": \"accepted\"}','success','2026-10-26 12:41:14'),(111,2,'technician','order.status_transition','Perubahan status pesanan KP-20261026-U3A6H dari accepted ke in_progress','Order',7,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api','{\"status\": \"accepted\"}','{\"status\": \"in_progress\"}','success','2026-10-26 12:41:46'),(112,2,'technician','order.status_transition','Perubahan status pesanan KP-20261026-U3A6H dari in_progress ke completed','Order',7,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api','{\"status\": \"in_progress\"}','{\"status\": \"completed\"}','success','2026-10-26 12:42:04'),(113,2,'technician','auth.login.success','Login berhasil sebagai technician','User',2,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-26 12:44:46'),(114,1,'admin','auth.login.success','Admin login web berhasil','User',1,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/155.0.0.0 Safari/537.36','web_admin',NULL,NULL,'success','2026-10-28 03:07:39'),(115,1,'admin','auth.login.success','Admin login web berhasil','User',1,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36','web_admin',NULL,NULL,'success','2026-10-28 06:20:28'),(116,2,'technician','auth.login.success','Login berhasil sebagai technician','User',2,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-10-28 06:42:09'),(117,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-10-28 06:47:43'),(118,2,'technician','auth.login.success','Login berhasil sebagai technician','User',2,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-28 12:00:02'),(119,2,'technician','auth.logout','User logout dari sesi','User',2,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-28 12:01:03'),(120,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-28 12:01:20'),(121,2,'technician','auth.login','User berhasil login ke sistem','User',2,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64)','api',NULL,NULL,'success','2026-10-28 21:33:13'),(122,NULL,'guest','auth.failed','Percobaan login gagal: email guest@test.com (password disanitasi)','User',NULL,'192.168.1.15','Mozilla/5.0 (Windows NT 10.0; Win64; x64)','api',NULL,'{\"email\": \"guest@test.com\", \"password\": \"[REDACTED]\"}','failed','2026-10-28 21:38:13'),(123,1,'admin','user.role_changed','Administrator mengubah peran akun pengguna','User',3,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64)','api','{\"role\": \"customer\"}','{\"role\": \"technician\"}','success','2026-10-28 21:48:13'),(124,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-28 19:51:16'),(125,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-28 19:56:23'),(126,1,'admin','auth.login.success','Admin login web berhasil','User',1,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/156.0.0.0 Safari/537.36','web_admin',NULL,NULL,'success','2026-10-28 20:01:47'),(127,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-28 20:03:04'),(128,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-28 20:08:25'),(129,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-28 20:19:33'),(130,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-28 20:38:27'),(131,4,'customer','order.created','Pelanggan membuat pesanan baru: KP-20261029-CV6VR','Order',1000,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,'{\"id\": 1000, \"status\": \"pending\", \"address\": \"[REDACTED]\", \"discount\": \"0.00\", \"latitude\": \"[REDACTED]\", \"subtotal\": \"95000.00\", \"longitude\": \"[REDACTED]\", \"created_at\": \"2026-10-29T03:39:43.000000Z\", \"stove_type\": null, \"updated_at\": \"2026-10-29T03:39:43.000000Z\", \"customer_id\": 4, \"stove_brand\": null, \"order_number\": \"KP-20261029-CV6VR\", \"scheduled_at\": \"2026-10-30T08:00:00.000000Z\", \"total_amount\": \"110000.00\", \"customer_name\": \"[REDACTED]\", \"technician_id\": null, \"transport_fee\": \"15000.00\", \"customer_phone\": \"[REDACTED]\", \"payment_method\": \"cash\", \"payment_status\": \"unpaid\", \"problem_description\": \"Perbaikan Kebocoran Gas & Pipa Tanam: kompor saya meledak\"}','success','2026-10-28 20:39:43'),(132,4,'customer','auth.logout','User logout dari sesi','User',4,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-28 20:41:05'),(133,2,'technician','auth.login.success','Login berhasil sebagai technician','User',2,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-28 20:41:23'),(134,2,'technician','order.technician_responded','Teknisi Agus Priyanto menerima pesanan KP-20261029-CV6VR','Order',1000,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-10-28 20:41:51'),(135,2,'technician','order.status_transition','Perubahan status pesanan KP-20261029-CV6VR dari pending ke accepted','Order',1000,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api','{\"status\": \"pending\"}','{\"status\": \"accepted\"}','success','2026-10-28 20:41:51'),(136,2,'technician','order.status_transition','Perubahan status pesanan KP-20261019-0001 dari accepted ke completed','Order',1,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api','{\"status\": \"accepted\"}','{\"status\": \"completed\"}','success','2026-10-28 22:03:49'),(137,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-11-02 21:41:15'),(138,NULL,'system','auth.login.failed','Percobaan login gagal untuk identifier: [REDACTED]',NULL,NULL,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'failed','2026-11-05 10:11:31'),(139,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-11-05 10:11:40'),(140,2,'technician','auth.login.success','Login berhasil sebagai technician','User',2,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-11-05 10:12:25'),(141,2,'technician','auth.logout','User logout dari sesi','User',2,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-11-05 10:13:34'),(142,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-11-05 10:13:46'),(143,2,'technician','auth.login.success','Login berhasil sebagai technician','User',2,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-11-05 10:16:23'),(144,4,'customer','order.created','Pelanggan membuat pesanan baru: KP-20261105-UVVEM','Order',1001,'127.0.0.1','Symfony','api',NULL,'{\"id\": 1001, \"status\": \"pending\", \"address\": \"[REDACTED]\", \"discount\": \"0.00\", \"latitude\": \"[REDACTED]\", \"subtotal\": \"95000.00\", \"longitude\": \"[REDACTED]\", \"created_at\": \"2026-11-05T17:28:46.000000Z\", \"stove_type\": null, \"updated_at\": \"2026-11-05T17:28:46.000000Z\", \"customer_id\": 4, \"stove_brand\": null, \"order_number\": \"KP-20261105-UVVEM\", \"scheduled_at\": \"2026-11-06T17:28:45.000000Z\", \"total_amount\": \"110000.00\", \"customer_name\": \"[REDACTED]\", \"technician_id\": null, \"transport_fee\": \"15000.00\", \"customer_phone\": \"[REDACTED]\", \"payment_method\": \"cash\", \"payment_status\": \"unpaid\", \"problem_description\": \"Kompor mati total\"}','success','2026-11-05 10:28:46'),(145,4,'customer','payment.processed','Pembayaran lunas sebesar Rp 110.000 untuk pesanan KP-20261029-CV6VR','Payment',2,'127.0.0.1','Symfony','api',NULL,'{\"id\": 2, \"amount\": \"110000.00\", \"paid_at\": \"2026-11-05T17:29:11.000000Z\", \"order_id\": 1000, \"proof_url\": \"[REDACTED]\", \"created_at\": \"2026-11-05T17:29:11.000000Z\", \"updated_at\": \"2026-11-05T17:29:11.000000Z\", \"customer_id\": 4, \"payment_method\": \"cash\", \"payment_number\": \"PAY-20261105-EIWXA\", \"payment_status\": \"paid\", \"transaction_reference\": \"[REDACTED]\"}','success','2026-11-05 10:29:11'),(146,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-11-05 10:34:19'),(147,4,'customer','order.created','Pelanggan membuat pesanan baru: KP-20261105-MXX4X','Order',1002,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,'{\"id\": 1002, \"status\": \"pending\", \"address\": \"[REDACTED]\", \"discount\": \"0.00\", \"latitude\": \"[REDACTED]\", \"subtotal\": \"95000.00\", \"longitude\": \"[REDACTED]\", \"created_at\": \"2026-11-05T17:34:54.000000Z\", \"stove_type\": null, \"updated_at\": \"2026-11-05T17:34:54.000000Z\", \"customer_id\": 4, \"stove_brand\": null, \"order_number\": \"KP-20261105-MXX4X\", \"scheduled_at\": \"2026-11-06T01:00:00.000000Z\", \"total_amount\": \"110000.00\", \"customer_name\": \"[REDACTED]\", \"technician_id\": null, \"transport_fee\": \"15000.00\", \"customer_phone\": \"[REDACTED]\", \"payment_method\": \"cash\", \"payment_status\": \"unpaid\", \"problem_description\": \"Perbaikan Kebocoran Gas & Pipa Tanam\"}','success','2026-11-05 10:34:54'),(148,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-11-05 10:42:53'),(149,4,'customer','order.created','Pelanggan membuat pesanan baru: KP-20261105-KI9GD','Order',1003,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,'{\"id\": 1003, \"status\": \"pending\", \"address\": \"[REDACTED]\", \"discount\": \"0.00\", \"latitude\": \"[REDACTED]\", \"subtotal\": \"95000.00\", \"longitude\": \"[REDACTED]\", \"created_at\": \"2026-11-05T17:43:25.000000Z\", \"stove_type\": null, \"updated_at\": \"2026-11-05T17:43:25.000000Z\", \"customer_id\": 4, \"stove_brand\": null, \"order_number\": \"KP-20261105-KI9GD\", \"scheduled_at\": \"2026-11-06T01:00:00.000000Z\", \"total_amount\": \"110000.00\", \"customer_name\": \"[REDACTED]\", \"technician_id\": null, \"transport_fee\": \"15000.00\", \"customer_phone\": \"[REDACTED]\", \"payment_method\": \"qris\", \"payment_status\": \"unpaid\", \"problem_description\": \"Servis Kompor Tanam (Api Merah / Mati): banyak masalah\"}','success','2026-11-05 10:43:25'),(150,NULL,'system','auth.login.failed','Percobaan login gagal untuk identifier: [REDACTED]',NULL,NULL,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'failed','2026-11-10 08:55:14'),(151,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-11-10 08:55:32'),(152,4,'customer','order.created','Pelanggan membuat pesanan baru: KP-20261110-SD4NL','Order',1004,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,'{\"id\": 1004, \"status\": \"pending\", \"address\": \"[REDACTED]\", \"discount\": \"0.00\", \"latitude\": \"[REDACTED]\", \"subtotal\": \"95000.00\", \"longitude\": \"[REDACTED]\", \"created_at\": \"2026-11-10T15:56:37.000000Z\", \"stove_type\": null, \"updated_at\": \"2026-11-10T15:56:37.000000Z\", \"customer_id\": 4, \"stove_brand\": null, \"order_number\": \"KP-20261110-SD4NL\", \"scheduled_at\": \"2026-11-10T23:00:00.000000Z\", \"total_amount\": \"110000.00\", \"customer_name\": \"[REDACTED]\", \"technician_id\": null, \"transport_fee\": \"15000.00\", \"customer_phone\": \"[REDACTED]\", \"payment_method\": \"transfer\", \"payment_status\": \"unpaid\", \"problem_description\": \"Perbaikan Kebocoran Gas & Pipa Tanam: apapun\"}','success','2026-11-10 08:56:37'),(153,4,'customer','order.cancelled','Pesanan KP-20261029-CV6VR dibatalkan oleh Dewi Lestari (customer)','Order',1000,'127.0.0.1','Symfony','api','{\"status\": \"accepted\"}','{\"reason\": \"Ada keperluan mendadak\", \"status\": \"cancelled\"}','success','2026-11-10 09:02:31'),(154,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-11-10 09:22:33'),(155,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-11-10 09:32:16'),(156,4,'customer','order.created','Pelanggan membuat pesanan baru: KP-20261110-GEZUX','Order',1005,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,'{\"id\": 1005, \"status\": \"pending\", \"address\": \"[REDACTED]\", \"discount\": \"0.00\", \"latitude\": \"[REDACTED]\", \"subtotal\": \"95000.00\", \"longitude\": \"[REDACTED]\", \"created_at\": \"2026-11-10T16:33:45.000000Z\", \"stove_type\": null, \"updated_at\": \"2026-11-10T16:33:45.000000Z\", \"customer_id\": 4, \"stove_brand\": null, \"order_number\": \"KP-20261110-GEZUX\", \"scheduled_at\": \"2026-11-11T00:00:00.000000Z\", \"total_amount\": \"110000.00\", \"customer_name\": \"[REDACTED]\", \"technician_id\": null, \"transport_fee\": \"15000.00\", \"customer_phone\": \"[REDACTED]\", \"payment_method\": \"qris\", \"payment_status\": \"unpaid\", \"problem_description\": \"Perbaikan Kebocoran Gas & Pipa Tanam\"}','success','2026-11-10 09:33:45'),(157,4,'customer','order.cancelled','Pesanan KP-20261110-GEZUX dibatalkan oleh Dewi Lestari (customer)','Order',1005,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api','{\"status\": \"pending\"}','{\"reason\": \"Dibatalkan oleh pelanggan melalui aplikasi.\", \"status\": \"cancelled\"}','success','2026-11-10 09:33:59'),(158,4,'customer','auth.logout','User logout dari sesi','User',4,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-11-10 09:36:46'),(159,2,'technician','auth.login.success','Login berhasil sebagai technician','User',2,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-11-10 09:37:57'),(160,NULL,'system','auth.login.failed','Percobaan login gagal untuk identifier: [REDACTED]',NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.8655','api',NULL,NULL,'failed','2026-11-10 10:11:32'),(161,NULL,'system','auth.login.failed','Percobaan login gagal untuk identifier: [REDACTED]',NULL,NULL,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.8655','api',NULL,NULL,'failed','2026-11-10 10:11:43'),(162,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.8655','api',NULL,NULL,'success','2026-11-10 10:12:16'),(163,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.8655','api',NULL,NULL,'success','2026-11-10 10:13:34'),(164,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.8655','api',NULL,NULL,'success','2026-11-10 10:14:02'),(165,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1',NULL,'api',NULL,NULL,'success','2026-11-10 10:14:49'),(166,2,'technician','auth.login.success','Login berhasil sebagai technician','User',2,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-11-10 10:22:06'),(167,2,'technician','auth.login.success','Login berhasil sebagai technician','User',2,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-11-10 10:24:49'),(168,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-11-10 18:54:03'),(169,1,'admin','auth.login.success','Admin login web berhasil','User',1,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','web_admin',NULL,NULL,'success','2026-11-10 19:01:50'),(170,1,'admin','auth.logout','Admin logout dari sesi web','User',1,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','web_admin',NULL,NULL,'success','2026-11-10 19:02:07'),(171,4,'customer','auth.logout','User logout dari sesi','User',4,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-11-10 19:10:53'),(172,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-11-10 19:14:10'),(173,4,'customer','order.created','Pelanggan membuat pesanan baru: KP-20261111-EMGHW','Order',1006,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,'{\"id\": 1006, \"status\": \"pending\", \"address\": \"[REDACTED]\", \"discount\": \"0.00\", \"latitude\": \"[REDACTED]\", \"subtotal\": \"95000.00\", \"longitude\": \"[REDACTED]\", \"created_at\": \"2026-11-11T02:16:42.000000Z\", \"stove_type\": null, \"updated_at\": \"2026-11-11T02:16:42.000000Z\", \"customer_id\": 4, \"stove_brand\": null, \"order_number\": \"KP-20261111-EMGHW\", \"scheduled_at\": \"2026-11-12T08:00:00.000000Z\", \"total_amount\": \"110000.00\", \"customer_name\": \"[REDACTED]\", \"technician_id\": null, \"transport_fee\": \"15000.00\", \"customer_phone\": \"[REDACTED]\", \"payment_method\": \"transfer\", \"payment_status\": \"unpaid\", \"problem_description\": \"Servis Kompor Tanam (Api Merah / Mati): kompor rusak\"}','success','2026-11-10 19:16:42'),(174,4,'customer','order.cancelled','Pesanan KP-20261111-EMGHW dibatalkan oleh Dewi Lestari (customer)','Order',1006,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api','{\"status\": \"pending\"}','{\"reason\": \"Dibatalkan oleh pelanggan melalui aplikasi.\", \"status\": \"cancelled\"}','success','2026-11-10 19:17:08'),(175,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-11-20 12:14:14'),(176,4,'customer','order.created','Pelanggan membuat pesanan baru: KP-20261120-SEUFF','Order',1007,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,'{\"id\": 1007, \"status\": \"pending\", \"address\": \"[REDACTED]\", \"discount\": 0, \"latitude\": \"[REDACTED]\", \"subtotal\": 95000, \"longitude\": \"[REDACTED]\", \"created_at\": \"2026-11-20T12:14:57.000000Z\", \"stove_type\": null, \"updated_at\": \"2026-11-20T12:14:57.000000Z\", \"customer_id\": 4, \"stove_brand\": null, \"order_number\": \"KP-20261120-SEUFF\", \"scheduled_at\": \"2026-11-20T13:00:00.000000Z\", \"total_amount\": 110000, \"customer_name\": \"[REDACTED]\", \"technician_id\": null, \"transport_fee\": 15000, \"customer_phone\": \"[REDACTED]\", \"payment_method\": \"qris\", \"payment_status\": \"unpaid\", \"problem_description\": \"Servis Kompor Tanam (Api Merah / Mati): apa aja\"}','success','2026-11-20 12:14:57'),(177,1,'admin','auth.login.success','Admin login web berhasil','User',1,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','web_admin',NULL,NULL,'success','2026-11-20 12:15:43'),(178,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-11-20 12:36:13'),(179,4,'customer','order.created','Pelanggan membuat pesanan baru: KP-20261120-M6CIN','Order',1008,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','api',NULL,'{\"id\": 1008, \"status\": \"pending\", \"address\": \"[REDACTED]\", \"discount\": 0, \"latitude\": \"[REDACTED]\", \"subtotal\": 95000, \"longitude\": \"[REDACTED]\", \"created_at\": \"2026-11-20T12:36:46.000000Z\", \"stove_type\": null, \"updated_at\": \"2026-11-20T12:36:46.000000Z\", \"customer_id\": 4, \"stove_brand\": null, \"order_number\": \"KP-20261120-M6CIN\", \"scheduled_at\": \"2026-11-20T13:00:00.000000Z\", \"total_amount\": 110000, \"customer_name\": \"[REDACTED]\", \"technician_id\": null, \"transport_fee\": 15000, \"customer_phone\": \"[REDACTED]\", \"payment_method\": \"qris\", \"payment_status\": \"unpaid\", \"problem_description\": \"Servis Kompor Tanam (Api Merah / Mati)\"}','success','2026-11-20 12:36:46'),(180,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-11-20 12:47:52'),(181,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-11-20 15:50:58'),(182,4,'customer','order.created','Pelanggan membuat pesanan baru: KP-20261120-7SNJC','Order',1009,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','api',NULL,'{\"id\": 1009, \"status\": \"pending\", \"address\": \"[REDACTED]\", \"discount\": 0, \"latitude\": \"[REDACTED]\", \"subtotal\": 95000, \"longitude\": \"[REDACTED]\", \"created_at\": \"2026-11-20T15:51:44.000000Z\", \"stove_type\": null, \"updated_at\": \"2026-11-20T15:51:44.000000Z\", \"customer_id\": 4, \"stove_brand\": null, \"order_number\": \"KP-20261120-7SNJC\", \"scheduled_at\": \"2026-11-20T16:00:00.000000Z\", \"total_amount\": 110000, \"customer_name\": \"[REDACTED]\", \"technician_id\": null, \"transport_fee\": 15000, \"customer_phone\": \"[REDACTED]\", \"payment_method\": \"qris\", \"payment_status\": \"unpaid\", \"problem_description\": \"Perbaikan Kebocoran Gas & Pipa Tanam\"}','success','2026-11-20 15:51:44'),(183,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-11-20 17:35:59'),(184,4,'customer','order.created','Pelanggan membuat pesanan baru: KP-20261121-74RMI','Order',1010,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','api',NULL,'{\"id\": 1010, \"status\": \"pending\", \"address\": \"[REDACTED]\", \"discount\": 0, \"latitude\": \"[REDACTED]\", \"subtotal\": 95000, \"longitude\": \"[REDACTED]\", \"created_at\": \"2026-11-20T17:36:30.000000Z\", \"stove_type\": null, \"updated_at\": \"2026-11-20T17:36:30.000000Z\", \"customer_id\": 4, \"stove_brand\": null, \"order_number\": \"KP-20261121-74RMI\", \"scheduled_at\": \"2026-11-20T18:00:00.000000Z\", \"total_amount\": 110000, \"customer_name\": \"[REDACTED]\", \"technician_id\": null, \"transport_fee\": 15000, \"customer_phone\": \"[REDACTED]\", \"payment_method\": \"qris\", \"payment_status\": \"unpaid\", \"problem_description\": \"Servis Total Tungku & Oven Gas\"}','success','2026-11-20 17:36:30'),(185,1,'admin','auth.login.success','Admin login web berhasil','User',1,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','web_admin',NULL,NULL,'success','2026-11-20 17:37:18'),(186,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-11-20 18:11:08'),(187,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-11-20 18:16:11'),(188,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-11-20 18:28:00'),(189,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-11-20 18:32:04'),(190,4,'customer','order.created','Pelanggan membuat pesanan baru: KP-20261121-GTHAY','Order',1011,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','api',NULL,'{\"id\": 1011, \"status\": \"pending\", \"address\": \"[REDACTED]\", \"discount\": 0, \"latitude\": \"[REDACTED]\", \"subtotal\": 95000, \"longitude\": \"[REDACTED]\", \"created_at\": \"2026-11-20T18:32:33.000000Z\", \"stove_type\": null, \"updated_at\": \"2026-11-20T18:32:33.000000Z\", \"customer_id\": 4, \"stove_brand\": null, \"order_number\": \"KP-20261121-GTHAY\", \"scheduled_at\": \"2026-11-20T19:00:00.000000Z\", \"total_amount\": 110000, \"customer_name\": \"[REDACTED]\", \"technician_id\": null, \"transport_fee\": 15000, \"customer_phone\": \"[REDACTED]\", \"payment_method\": \"qris\", \"payment_status\": \"unpaid\", \"travel_fee_source\": \"unavailable\", \"travel_distance_km\": null, \"problem_description\": \"Perbaikan Kebocoran Gas & Pipa Tanam\", \"technician_latitude\": null, \"technician_longitude\": null, \"travel_duration_minutes\": null}','success','2026-11-20 18:32:33'),(191,4,'customer','order.created','Pelanggan membuat pesanan baru: KP-20261121-VM6QC','Order',1012,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','api',NULL,'{\"id\": 1012, \"status\": \"pending\", \"address\": \"[REDACTED]\", \"discount\": 0, \"latitude\": \"[REDACTED]\", \"subtotal\": 95000, \"longitude\": \"[REDACTED]\", \"created_at\": \"2026-11-20T18:32:52.000000Z\", \"stove_type\": null, \"updated_at\": \"2026-11-20T18:32:52.000000Z\", \"customer_id\": 4, \"stove_brand\": null, \"order_number\": \"KP-20261121-VM6QC\", \"scheduled_at\": \"2026-11-20T19:00:00.000000Z\", \"total_amount\": 110000, \"customer_name\": \"[REDACTED]\", \"technician_id\": null, \"transport_fee\": 15000, \"customer_phone\": \"[REDACTED]\", \"payment_method\": \"cash\", \"payment_status\": \"unpaid\", \"travel_fee_source\": \"unavailable\", \"travel_distance_km\": null, \"problem_description\": \"Perbaikan Kebocoran Gas & Pipa Tanam\", \"technician_latitude\": null, \"technician_longitude\": null, \"travel_duration_minutes\": null}','success','2026-11-20 18:32:52'),(192,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.8655','api',NULL,NULL,'success','2026-11-20 18:35:35'),(193,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.8655','api',NULL,NULL,'success','2026-11-20 18:36:02'),(194,4,'customer','order.created','Pelanggan membuat pesanan baru: KP-20261121-BUJVD','Order',1013,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.8655','api',NULL,'{\"id\": 1013, \"status\": \"pending\", \"address\": \"[REDACTED]\", \"discount\": 0, \"latitude\": \"[REDACTED]\", \"subtotal\": 95000, \"longitude\": \"[REDACTED]\", \"created_at\": \"2026-11-20T18:36:02.000000Z\", \"stove_type\": null, \"updated_at\": \"2026-11-20T18:36:02.000000Z\", \"customer_id\": 4, \"stove_brand\": null, \"order_number\": \"KP-20261121-BUJVD\", \"scheduled_at\": \"2026-11-22T11:36:02.000000Z\", \"total_amount\": 110000, \"customer_name\": \"[REDACTED]\", \"technician_id\": null, \"transport_fee\": 15000, \"customer_phone\": \"[REDACTED]\", \"payment_method\": \"cash\", \"payment_status\": \"unpaid\", \"travel_fee_source\": \"unavailable\", \"travel_distance_km\": null, \"problem_description\": \"Test integrasi pembayaran tunai\", \"technician_latitude\": null, \"technician_longitude\": null, \"travel_duration_minutes\": null}','success','2026-11-20 18:36:02'),(195,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.8655','api',NULL,NULL,'success','2026-11-20 18:36:14'),(196,4,'customer','order.created','Pelanggan membuat pesanan baru: KP-20261121-GSH4I','Order',1014,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.8655','api',NULL,'{\"id\": 1014, \"status\": \"pending\", \"address\": \"[REDACTED]\", \"discount\": 0, \"latitude\": \"[REDACTED]\", \"subtotal\": 95000, \"longitude\": \"[REDACTED]\", \"created_at\": \"2026-11-20T18:36:15.000000Z\", \"stove_type\": null, \"updated_at\": \"2026-11-20T18:36:15.000000Z\", \"customer_id\": 4, \"stove_brand\": null, \"order_number\": \"KP-20261121-GSH4I\", \"scheduled_at\": \"2026-11-22T11:36:14.000000Z\", \"total_amount\": 110000, \"customer_name\": \"[REDACTED]\", \"technician_id\": null, \"transport_fee\": 15000, \"customer_phone\": \"[REDACTED]\", \"payment_method\": \"cash\", \"payment_status\": \"unpaid\", \"travel_fee_source\": \"unavailable\", \"travel_distance_km\": null, \"problem_description\": \"Debug pembayaran tunai\", \"technician_latitude\": null, \"technician_longitude\": null, \"travel_duration_minutes\": null}','success','2026-11-20 18:36:15'),(197,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.8655','api',NULL,NULL,'success','2026-11-20 18:37:18'),(198,4,'customer','order.created','Pelanggan membuat pesanan baru: KP-20261121-0VNQI','Order',1015,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.8655','api',NULL,'{\"id\": 1015, \"status\": \"pending\", \"address\": \"[REDACTED]\", \"discount\": 0, \"latitude\": \"[REDACTED]\", \"subtotal\": 95000, \"longitude\": \"[REDACTED]\", \"created_at\": \"2026-11-20T18:37:19.000000Z\", \"stove_type\": null, \"updated_at\": \"2026-11-20T18:37:19.000000Z\", \"customer_id\": 4, \"stove_brand\": null, \"order_number\": \"KP-20261121-0VNQI\", \"scheduled_at\": \"2026-11-22T11:37:18.000000Z\", \"total_amount\": 110000, \"customer_name\": \"[REDACTED]\", \"technician_id\": null, \"transport_fee\": 15000, \"customer_phone\": \"[REDACTED]\", \"payment_method\": \"cash\", \"payment_status\": \"unpaid\", \"travel_fee_source\": \"unavailable\", \"travel_distance_km\": null, \"problem_description\": \"Tes pembayaran tunai\", \"technician_latitude\": null, \"technician_longitude\": null, \"travel_duration_minutes\": null}','success','2026-11-20 18:37:19'),(199,4,'customer','payment.created','Pembayaran #PAY-20261121-334D1D41 dibuat untuk pesanan #KP-20261121-0VNQI (cash)','Payment',19,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.8655','api',NULL,NULL,'success','2026-11-20 18:37:19'),(200,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.8655','api',NULL,NULL,'success','2026-11-20 18:43:06'),(201,4,'customer','order.created','Pelanggan membuat pesanan baru: KP-20261121-SPH6V','Order',1016,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.8655','api',NULL,'{\"id\": 1016, \"status\": \"pending\", \"address\": \"[REDACTED]\", \"discount\": 0, \"latitude\": \"[REDACTED]\", \"subtotal\": 95000, \"longitude\": \"[REDACTED]\", \"created_at\": \"2026-11-20T18:43:07.000000Z\", \"stove_type\": null, \"updated_at\": \"2026-11-20T18:43:07.000000Z\", \"customer_id\": 4, \"stove_brand\": null, \"order_number\": \"KP-20261121-SPH6V\", \"scheduled_at\": \"2026-11-22T11:43:06.000000Z\", \"total_amount\": 110000, \"customer_name\": \"[REDACTED]\", \"technician_id\": 2, \"transport_fee\": 15000, \"customer_phone\": \"[REDACTED]\", \"payment_method\": \"qris\", \"payment_status\": \"unpaid\", \"travel_fee_source\": \"haversine_fallback\", \"travel_distance_km\": 2.58, \"problem_description\": \"Pengujian QRIS Sandbox nyata\", \"technician_latitude\": 1.1086695, \"technician_longitude\": 104.05781, \"travel_duration_minutes\": null}','success','2026-11-20 18:43:07'),(202,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.8655','api',NULL,NULL,'success','2026-11-20 18:43:19'),(203,4,'customer','order.created','Pelanggan membuat pesanan baru: KP-20261121-OZCEN','Order',1017,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.8655','api',NULL,'{\"id\": 1017, \"status\": \"pending\", \"address\": \"[REDACTED]\", \"discount\": 0, \"latitude\": \"[REDACTED]\", \"subtotal\": 95000, \"longitude\": \"[REDACTED]\", \"created_at\": \"2026-11-20T18:43:20.000000Z\", \"stove_type\": null, \"updated_at\": \"2026-11-20T18:43:20.000000Z\", \"customer_id\": 4, \"stove_brand\": null, \"order_number\": \"KP-20261121-OZCEN\", \"scheduled_at\": \"2026-11-22T11:43:19.000000Z\", \"total_amount\": 110000, \"customer_name\": \"[REDACTED]\", \"technician_id\": 2, \"transport_fee\": 15000, \"customer_phone\": \"[REDACTED]\", \"payment_method\": \"qris\", \"payment_status\": \"unpaid\", \"travel_fee_source\": \"haversine_fallback\", \"travel_distance_km\": 2.58, \"problem_description\": \"Pengujian QRIS Sandbox nyata\", \"technician_latitude\": 1.1086695, \"technician_longitude\": 104.05781, \"travel_duration_minutes\": null}','success','2026-11-20 18:43:20'),(204,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.8655','api',NULL,NULL,'success','2026-11-20 18:43:46'),(205,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.8655','api',NULL,NULL,'success','2026-11-20 18:43:59'),(206,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.8655','api',NULL,NULL,'success','2026-11-20 18:44:16'),(207,4,'customer','order.created','Pelanggan membuat pesanan baru: KP-20261121-EBTUL','Order',1018,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.8655','api',NULL,'{\"id\": 1018, \"status\": \"pending\", \"address\": \"[REDACTED]\", \"discount\": 0, \"latitude\": \"[REDACTED]\", \"subtotal\": 95000, \"longitude\": \"[REDACTED]\", \"created_at\": \"2026-11-20T18:44:17.000000Z\", \"stove_type\": null, \"updated_at\": \"2026-11-20T18:44:17.000000Z\", \"customer_id\": 4, \"stove_brand\": null, \"order_number\": \"KP-20261121-EBTUL\", \"scheduled_at\": \"2026-11-22T11:44:16.000000Z\", \"total_amount\": 110000, \"customer_name\": \"[REDACTED]\", \"technician_id\": 2, \"transport_fee\": 15000, \"customer_phone\": \"[REDACTED]\", \"payment_method\": \"qris\", \"payment_status\": \"unpaid\", \"travel_fee_source\": \"haversine_fallback\", \"travel_distance_km\": 2.58, \"problem_description\": \"Pengujian QRIS Sandbox nyata\", \"technician_latitude\": 1.1086695, \"technician_longitude\": 104.05781, \"travel_duration_minutes\": null}','success','2026-11-20 18:44:17'),(208,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.8655','api',NULL,NULL,'success','2026-11-20 18:44:50'),(209,4,'customer','order.created','Pelanggan membuat pesanan baru: KP-20261121-W16ZM','Order',1019,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.8655','api',NULL,'{\"id\": 1019, \"status\": \"pending\", \"address\": \"[REDACTED]\", \"discount\": 0, \"latitude\": \"[REDACTED]\", \"subtotal\": 95000, \"longitude\": \"[REDACTED]\", \"created_at\": \"2026-11-20T18:44:51.000000Z\", \"stove_type\": null, \"updated_at\": \"2026-11-20T18:44:51.000000Z\", \"customer_id\": 4, \"stove_brand\": null, \"order_number\": \"KP-20261121-W16ZM\", \"scheduled_at\": \"2026-11-22T11:44:50.000000Z\", \"total_amount\": 110000, \"customer_name\": \"[REDACTED]\", \"technician_id\": 2, \"transport_fee\": 15000, \"customer_phone\": \"[REDACTED]\", \"payment_method\": \"qris\", \"payment_status\": \"unpaid\", \"travel_fee_source\": \"routing\", \"travel_distance_km\": 4.406, \"problem_description\": \"Pengujian QRIS Sandbox nyata\", \"technician_latitude\": 1.1086695, \"technician_longitude\": 104.05781, \"travel_duration_minutes\": 6}','success','2026-11-20 18:44:51'),(210,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-11-20 18:51:16'),(211,4,'customer','order.created','Pelanggan membuat pesanan baru: KP-20261121-PL2ZK','Order',1020,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','api',NULL,'{\"id\": 1020, \"status\": \"pending\", \"address\": \"[REDACTED]\", \"discount\": 0, \"latitude\": \"[REDACTED]\", \"subtotal\": 95000, \"longitude\": \"[REDACTED]\", \"created_at\": \"2026-11-20T18:51:36.000000Z\", \"stove_type\": null, \"updated_at\": \"2026-11-20T18:51:36.000000Z\", \"customer_id\": 4, \"stove_brand\": null, \"order_number\": \"KP-20261121-PL2ZK\", \"scheduled_at\": \"2026-11-20T19:00:00.000000Z\", \"total_amount\": 110000, \"customer_name\": \"[REDACTED]\", \"technician_id\": null, \"transport_fee\": 15000, \"customer_phone\": \"[REDACTED]\", \"payment_method\": \"qris\", \"payment_status\": \"unpaid\", \"travel_fee_source\": \"unavailable\", \"travel_distance_km\": null, \"problem_description\": \"Perbaikan Kebocoran Gas & Pipa Tanam\", \"technician_latitude\": null, \"technician_longitude\": null, \"travel_duration_minutes\": null}','success','2026-11-20 18:51:36'),(212,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.8655','api',NULL,NULL,'success','2026-11-20 18:54:51'),(213,4,'customer','order.created','Pelanggan membuat pesanan baru: KP-20261121-YHRI3','Order',1021,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.8655','api',NULL,'{\"id\": 1021, \"status\": \"pending\", \"address\": \"[REDACTED]\", \"discount\": 0, \"latitude\": \"[REDACTED]\", \"subtotal\": 95000, \"longitude\": \"[REDACTED]\", \"created_at\": \"2026-11-20T18:54:53.000000Z\", \"stove_type\": null, \"updated_at\": \"2026-11-20T18:54:53.000000Z\", \"customer_id\": 4, \"stove_brand\": null, \"order_number\": \"KP-20261121-YHRI3\", \"scheduled_at\": \"2026-11-22T11:54:51.000000Z\", \"total_amount\": 110000, \"customer_name\": \"[REDACTED]\", \"technician_id\": 2, \"transport_fee\": 15000, \"customer_phone\": \"[REDACTED]\", \"payment_method\": \"qris\", \"payment_status\": \"unpaid\", \"travel_fee_source\": \"routing\", \"travel_distance_km\": 4.406, \"problem_description\": \"Pengujian QRIS Sandbox key baru\", \"technician_latitude\": 1.1086695, \"technician_longitude\": 104.05781, \"travel_duration_minutes\": 6}','success','2026-11-20 18:54:53'),(214,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.8655','api',NULL,NULL,'success','2026-11-20 19:08:45'),(215,4,'customer','order.created','Pelanggan membuat pesanan baru: KP-20261121-REGBC','Order',1022,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.8655','api',NULL,'{\"id\": 1022, \"status\": \"pending\", \"address\": \"[REDACTED]\", \"discount\": 0, \"latitude\": \"[REDACTED]\", \"subtotal\": 95000, \"longitude\": \"[REDACTED]\", \"created_at\": \"2026-11-20T19:08:47.000000Z\", \"stove_type\": null, \"updated_at\": \"2026-11-20T19:08:47.000000Z\", \"customer_id\": 4, \"stove_brand\": null, \"order_number\": \"KP-20261121-REGBC\", \"scheduled_at\": \"2026-11-22T12:08:46.000000Z\", \"total_amount\": 110000, \"customer_name\": \"[REDACTED]\", \"technician_id\": 2, \"transport_fee\": 15000, \"customer_phone\": \"[REDACTED]\", \"payment_method\": \"qris\", \"payment_status\": \"unpaid\", \"travel_fee_source\": \"routing\", \"travel_distance_km\": 4.406, \"problem_description\": \"Pengujian QRIS Sandbox baru\", \"technician_latitude\": 1.1086695, \"technician_longitude\": 104.05781, \"travel_duration_minutes\": 6}','success','2026-11-20 19:08:47'),(216,4,'customer','payment.created','Pembayaran #PAY-20261121-300B40A0 dibuat untuk pesanan #KP-20261121-REGBC (qris)','Payment',20,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.8655','api',NULL,NULL,'success','2026-11-20 19:08:48'),(217,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.8655','api',NULL,NULL,'success','2026-11-20 19:09:03'),(218,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.8655','api',NULL,NULL,'success','2026-11-20 19:09:25'),(219,4,'customer','order.created','Pelanggan membuat pesanan baru: KP-20261121-SCZ2O','Order',1023,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.8655','api',NULL,'{\"id\": 1023, \"status\": \"pending\", \"address\": \"[REDACTED]\", \"discount\": 0, \"latitude\": \"[REDACTED]\", \"subtotal\": 95000, \"longitude\": \"[REDACTED]\", \"created_at\": \"2026-11-20T19:09:26.000000Z\", \"stove_type\": null, \"updated_at\": \"2026-11-20T19:09:26.000000Z\", \"customer_id\": 4, \"stove_brand\": null, \"order_number\": \"KP-20261121-SCZ2O\", \"scheduled_at\": \"2026-11-22T19:09:25.000000Z\", \"total_amount\": 110000, \"customer_name\": \"[REDACTED]\", \"technician_id\": 2, \"transport_fee\": 15000, \"customer_phone\": \"[REDACTED]\", \"payment_method\": \"qris\", \"payment_status\": \"unpaid\", \"travel_fee_source\": \"routing\", \"travel_distance_km\": 4.406, \"problem_description\": \"Pengujian QRIS key baru\", \"technician_latitude\": 1.1086695, \"technician_longitude\": 104.05781, \"travel_duration_minutes\": 6}','success','2026-11-20 19:09:26'),(220,4,'customer','payment.created','Pembayaran #PAY-20261121-033DC3C9 dibuat untuk pesanan #KP-20261121-SCZ2O (qris)','Payment',21,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.8655','api',NULL,NULL,'success','2026-11-20 19:09:28'),(221,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-11-20 19:10:38'),(222,4,'customer','order.created','Pelanggan membuat pesanan baru: KP-20261121-CH4ZU','Order',1024,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','api',NULL,'{\"id\": 1024, \"status\": \"pending\", \"address\": \"[REDACTED]\", \"discount\": 0, \"latitude\": \"[REDACTED]\", \"subtotal\": 95000, \"longitude\": \"[REDACTED]\", \"created_at\": \"2026-11-20T19:11:02.000000Z\", \"stove_type\": null, \"updated_at\": \"2026-11-20T19:11:02.000000Z\", \"customer_id\": 4, \"stove_brand\": null, \"order_number\": \"KP-20261121-CH4ZU\", \"scheduled_at\": \"2026-11-20T20:00:00.000000Z\", \"total_amount\": 110000, \"customer_name\": \"[REDACTED]\", \"technician_id\": null, \"transport_fee\": 15000, \"customer_phone\": \"[REDACTED]\", \"payment_method\": \"qris\", \"payment_status\": \"unpaid\", \"travel_fee_source\": \"unavailable\", \"travel_distance_km\": null, \"problem_description\": \"Servis Total Tungku & Oven Gas\", \"technician_latitude\": null, \"technician_longitude\": null, \"travel_duration_minutes\": null}','success','2026-11-20 19:11:02'),(223,4,'customer','payment.created','Pembayaran #PAY-20261121-BB53D41D dibuat untuk pesanan #KP-20261121-CH4ZU (qris)','Payment',22,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-11-20 19:11:03'),(224,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.8655','api',NULL,NULL,'success','2026-11-20 19:24:52'),(225,4,'customer','order.created','Pelanggan membuat pesanan baru: KP-20261121-JTRRE','Order',1025,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.8655','api',NULL,'{\"id\": 1025, \"status\": \"pending\", \"address\": \"[REDACTED]\", \"discount\": 0, \"latitude\": \"[REDACTED]\", \"subtotal\": 95000, \"longitude\": \"[REDACTED]\", \"created_at\": \"2026-11-20T19:24:54.000000Z\", \"stove_type\": null, \"updated_at\": \"2026-11-20T19:24:54.000000Z\", \"customer_id\": 4, \"stove_brand\": null, \"order_number\": \"KP-20261121-JTRRE\", \"scheduled_at\": \"2026-11-22T19:24:52.000000Z\", \"total_amount\": 110000, \"customer_name\": \"[REDACTED]\", \"technician_id\": 2, \"transport_fee\": 15000, \"customer_phone\": \"[REDACTED]\", \"payment_method\": \"qris\", \"payment_status\": \"unpaid\", \"travel_fee_source\": \"routing\", \"travel_distance_km\": 4.406, \"problem_description\": \"Tes metode QRIS dan cash\", \"technician_latitude\": 1.1086695, \"technician_longitude\": 104.05781, \"travel_duration_minutes\": 6}','success','2026-11-20 19:24:54'),(226,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.8655','api',NULL,NULL,'success','2026-11-20 19:25:10'),(227,4,'customer','order.created','Pelanggan membuat pesanan baru: KP-20261121-AZACO','Order',1026,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.8655','api',NULL,'{\"id\": 1026, \"status\": \"pending\", \"address\": \"[REDACTED]\", \"discount\": 0, \"latitude\": \"[REDACTED]\", \"subtotal\": 95000, \"longitude\": \"[REDACTED]\", \"created_at\": \"2026-11-20T19:25:11.000000Z\", \"stove_type\": null, \"updated_at\": \"2026-11-20T19:25:11.000000Z\", \"customer_id\": 4, \"stove_brand\": null, \"order_number\": \"KP-20261121-AZACO\", \"scheduled_at\": \"2026-11-22T19:25:10.000000Z\", \"total_amount\": 110000, \"customer_name\": \"[REDACTED]\", \"technician_id\": 2, \"transport_fee\": 15000, \"customer_phone\": \"[REDACTED]\", \"payment_method\": \"qris\", \"payment_status\": \"unpaid\", \"travel_fee_source\": \"routing\", \"travel_distance_km\": 4.406, \"problem_description\": \"Tes metode QRIS dan cash\", \"technician_latitude\": 1.1086695, \"technician_longitude\": 104.05781, \"travel_duration_minutes\": 6}','success','2026-11-20 19:25:12'),(228,4,'customer','payment.created','Pembayaran #PAY-20261121-D7774380 dibuat untuk pesanan #KP-20261121-AZACO (qris)','Payment',23,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.8655','api',NULL,NULL,'success','2026-11-20 19:25:13'),(229,4,'customer','order.created','Pelanggan membuat pesanan baru: KP-20261121-DFPYV','Order',1027,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.8655','api',NULL,'{\"id\": 1027, \"status\": \"pending\", \"address\": \"[REDACTED]\", \"discount\": 0, \"latitude\": \"[REDACTED]\", \"subtotal\": 95000, \"longitude\": \"[REDACTED]\", \"created_at\": \"2026-11-20T19:25:15.000000Z\", \"stove_type\": null, \"updated_at\": \"2026-11-20T19:25:15.000000Z\", \"customer_id\": 4, \"stove_brand\": null, \"order_number\": \"KP-20261121-DFPYV\", \"scheduled_at\": \"2026-11-22T19:25:13.000000Z\", \"total_amount\": 110000, \"customer_name\": \"[REDACTED]\", \"technician_id\": 2, \"transport_fee\": 15000, \"customer_phone\": \"[REDACTED]\", \"payment_method\": \"cash\", \"payment_status\": \"unpaid\", \"travel_fee_source\": \"routing\", \"travel_distance_km\": 4.406, \"problem_description\": \"Tes cash settlement\", \"technician_latitude\": 1.1086695, \"technician_longitude\": 104.05781, \"travel_duration_minutes\": 6}','success','2026-11-20 19:25:15'),(230,4,'customer','payment.created','Pembayaran #PAY-20261121-7202229A dibuat untuk pesanan #KP-20261121-DFPYV (cash)','Payment',24,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.8655','api',NULL,NULL,'success','2026-11-20 19:25:15'),(231,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-11-20 19:27:05'),(232,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-11-20 19:28:06'),(233,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.8655','api',NULL,NULL,'success','2026-11-20 19:37:31'),(234,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-11-20 19:45:01'),(235,4,'customer','auth.login.success','Login berhasil sebagai customer','User',4,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-11-20 19:58:09'),(236,2,'technician','auth.login.success','Login berhasil sebagai technician','User',2,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-11-20 20:10:41'),(237,2,'technician','auth.login.success','Login berhasil sebagai technician','User',2,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-11-20 20:11:37'),(238,2,'technician','auth.login.success','Login berhasil sebagai technician','User',2,'127.0.0.1','Mozilla/5.0 (Windows NT; Windows NT 10.0; en-US) WindowsPowerShell/5.1.26100.8655','api',NULL,NULL,'success','2026-11-20 20:15:44'),(239,2,'technician','auth.login.success','Login berhasil sebagai technician','User',2,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-11-20 20:23:11'),(240,2,'technician','auth.login.success','Login berhasil sebagai technician','User',2,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-11-20 20:26:58'),(241,2,'technician','auth.login.success','Login berhasil sebagai technician','User',2,'127.0.0.1','Mozilla/5.0 (iPhone; CPU iPhone OS 18_5 like Mac OS X) AppleWebKit/605.1.15 (KHTML, like Gecko) Version/18.5 Mobile/15E148 Safari/604.1','api',NULL,NULL,'success','2026-11-20 20:28:10'),(242,2,'technician','auth.login.success','Login berhasil sebagai technician','User',2,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-11-20 20:30:31'),(243,2,'technician','auth.login.success','Login berhasil sebagai technician','User',2,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-11-20 20:43:17'),(244,2,'technician','auth.login.success','Login berhasil sebagai technician','User',2,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-11-20 20:46:17'),(245,2,'technician','auth.login.success','Login berhasil sebagai technician','User',2,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','api',NULL,NULL,'success','2026-11-20 20:49:23');
/*!40000 ALTER TABLE `activity_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `additional_costs`
--

DROP TABLE IF EXISTS `additional_costs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `additional_costs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint unsigned NOT NULL,
  `technician_id` bigint unsigned DEFAULT NULL,
  `item_name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `quantity` int unsigned NOT NULL DEFAULT '1',
  `unit_price` decimal(12,2) NOT NULL,
  `subtotal` decimal(12,2) NOT NULL,
  `photo_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `additional_costs_order_id_foreign` (`order_id`),
  KEY `additional_costs_technician_id_foreign` (`technician_id`),
  KEY `additional_costs_status_index` (`status`),
  CONSTRAINT `additional_costs_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  CONSTRAINT `additional_costs_technician_id_foreign` FOREIGN KEY (`technician_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `additional_costs`
--

LOCK TABLES `additional_costs` WRITE;
/*!40000 ALTER TABLE `additional_costs` DISABLE KEYS */;
/*!40000 ALTER TABLE `additional_costs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `addresses`
--

DROP TABLE IF EXISTS `addresses`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `addresses` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `label` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Rumah',
  `recipient_name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL,
  `full_address` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `is_default` tinyint(1) NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `addresses_user_id_foreign` (`user_id`),
  KEY `addresses_is_default_index` (`is_default`),
  CONSTRAINT `addresses_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `addresses`
--

LOCK TABLES `addresses` WRITE;
/*!40000 ALTER TABLE `addresses` DISABLE KEYS */;
INSERT INTO `addresses` VALUES (2,4,'Rumah','dewi','081122334455','Perum baloi permai',-6.2088000,106.8456000,'belakang pagar hitam',0,'2026-10-28 20:39:18','2026-11-10 10:14:50'),(3,4,'Rumah','Test User','081234567890','Jl. Test No. 1, Batam',1.1284000,104.0456000,NULL,1,'2026-11-10 10:14:50','2026-11-10 10:14:50');
/*!40000 ALTER TABLE `addresses` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `banners`
--

DROP TABLE IF EXISTS `banners`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `banners` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `title` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `image_url` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `link_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `badge_text` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sort_order` int NOT NULL DEFAULT '0',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `start_date` datetime DEFAULT NULL,
  `end_date` datetime DEFAULT NULL,
  `created_by` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `banners_created_by_foreign` (`created_by`),
  CONSTRAINT `banners_created_by_foreign` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `banners`
--

LOCK TABLES `banners` WRITE;
/*!40000 ALTER TABLE `banners` DISABLE KEYS */;
/*!40000 ALTER TABLE `banners` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache`
--

DROP TABLE IF EXISTS `cache`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` mediumtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache`
--

LOCK TABLES `cache` WRITE;
/*!40000 ALTER TABLE `cache` DISABLE KEYS */;
INSERT INTO `cache` VALUES ('laravel-cache-5c785c036466adea360111aa28563bfd556b5fba','i:1;',1795207823),('laravel-cache-5c785c036466adea360111aa28563bfd556b5fba:timer','i:1795207823;',1795207823);
/*!40000 ALTER TABLE `cache` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cache_locks`
--

DROP TABLE IF EXISTS `cache_locks`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cache_locks` (
  `key` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `owner` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `expiration` bigint NOT NULL,
  PRIMARY KEY (`key`),
  KEY `cache_locks_expiration_index` (`expiration`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cache_locks`
--

LOCK TABLES `cache_locks` WRITE;
/*!40000 ALTER TABLE `cache_locks` DISABLE KEYS */;
/*!40000 ALTER TABLE `cache_locks` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chat_messages`
--

DROP TABLE IF EXISTS `chat_messages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chat_messages` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `chat_id` bigint unsigned NOT NULL,
  `sender_id` bigint unsigned NOT NULL,
  `message` text COLLATE utf8mb4_unicode_ci,
  `message_type` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'text',
  `attachment_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `chat_messages_chat_id_foreign` (`chat_id`),
  KEY `chat_messages_sender_id_foreign` (`sender_id`),
  CONSTRAINT `chat_messages_chat_id_foreign` FOREIGN KEY (`chat_id`) REFERENCES `chats` (`id`) ON DELETE CASCADE,
  CONSTRAINT `chat_messages_sender_id_foreign` FOREIGN KEY (`sender_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chat_messages`
--

LOCK TABLES `chat_messages` WRITE;
/*!40000 ALTER TABLE `chat_messages` DISABLE KEYS */;
INSERT INTO `chat_messages` VALUES (2,2,2,'halo','text',NULL,'2026-10-26 10:16:21','2026-10-26 10:15:14','2026-10-26 10:16:21'),(3,2,4,'halo','text',NULL,'2026-10-26 10:16:39','2026-10-26 10:16:27','2026-10-26 10:16:39'),(4,5,4,'halo','text',NULL,'2026-10-28 20:41:59','2026-10-28 20:22:34','2026-10-28 20:41:59'),(5,5,2,'halo juga','text',NULL,NULL,'2026-10-28 20:42:02','2026-10-28 20:42:02'),(6,6,4,'haloo','text',NULL,'2026-11-05 10:16:27','2026-11-05 10:15:32','2026-11-05 10:16:27'),(7,6,2,'haloo juga','text',NULL,NULL,'2026-11-05 10:16:35','2026-11-05 10:16:35');
/*!40000 ALTER TABLE `chat_messages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `chats`
--

DROP TABLE IF EXISTS `chats`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `chats` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint unsigned NOT NULL,
  `customer_id` bigint unsigned NOT NULL,
  `technician_id` bigint unsigned NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `chats_order_id_unique` (`order_id`),
  KEY `chats_customer_id_foreign` (`customer_id`),
  KEY `chats_technician_id_foreign` (`technician_id`),
  CONSTRAINT `chats_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `chats_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  CONSTRAINT `chats_technician_id_foreign` FOREIGN KEY (`technician_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chats`
--

LOCK TABLES `chats` WRITE;
/*!40000 ALTER TABLE `chats` DISABLE KEYS */;
INSERT INTO `chats` VALUES (1,3,4,2,'2026-10-26 07:10:48','2026-10-26 07:10:48'),(2,4,4,2,'2026-10-26 07:26:17','2026-10-26 07:26:17'),(5,7,4,2,'2026-10-26 12:41:14','2026-10-26 12:41:14'),(6,1000,4,2,'2026-10-28 20:41:51','2026-10-28 20:41:51'),(7,1016,4,2,'2026-11-20 18:43:07','2026-11-20 18:43:07'),(8,1017,4,2,'2026-11-20 18:43:20','2026-11-20 18:43:20'),(9,1018,4,2,'2026-11-20 18:44:17','2026-11-20 18:44:17'),(10,1019,4,2,'2026-11-20 18:44:51','2026-11-20 18:44:51'),(11,1021,4,2,'2026-11-20 18:54:53','2026-11-20 18:54:53'),(12,1022,4,2,'2026-11-20 19:08:47','2026-11-20 19:08:47'),(13,1023,4,2,'2026-11-20 19:09:26','2026-11-20 19:09:26'),(14,1025,4,2,'2026-11-20 19:24:54','2026-11-20 19:24:54'),(15,1026,4,2,'2026-11-20 19:25:11','2026-11-20 19:25:11'),(16,1027,4,2,'2026-11-20 19:25:15','2026-11-20 19:25:15');
/*!40000 ALTER TABLE `chats` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `commission_records`
--

DROP TABLE IF EXISTS `commission_records`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `commission_records` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint unsigned NOT NULL,
  `technician_id` bigint unsigned NOT NULL,
  `payment_id` bigint unsigned DEFAULT NULL,
  `service_subtotal` bigint unsigned NOT NULL,
  `transport_fee` bigint unsigned NOT NULL,
  `discount_amount` bigint unsigned NOT NULL DEFAULT '0',
  `final_order_amount` bigint unsigned NOT NULL,
  `commission_percentage` decimal(5,2) NOT NULL,
  `commission_amount` bigint unsigned NOT NULL,
  `platform_subsidy` bigint unsigned NOT NULL DEFAULT '0',
  `technician_net_income` bigint unsigned NOT NULL,
  `payment_method` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `settlement_direction` enum('technician_pays_platform','platform_pays_technician','none') COLLATE utf8mb4_unicode_ci NOT NULL,
  `settlement_amount` bigint unsigned NOT NULL DEFAULT '0',
  `settlement_status` enum('settled','unsettled','waived') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'settled',
  `rounding_mode_snapshot` varchar(10) COLLATE utf8mb4_unicode_ci NOT NULL,
  `rounding_unit_snapshot` int unsigned NOT NULL,
  `settled_at` datetime DEFAULT NULL,
  `settled_by` bigint unsigned DEFAULT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `commission_records_order_id_unique` (`order_id`),
  KEY `commission_records_payment_id_foreign` (`payment_id`),
  KEY `commission_records_settled_by_foreign` (`settled_by`),
  KEY `commission_records_technician_id_settlement_status_index` (`technician_id`,`settlement_status`),
  CONSTRAINT `commission_records_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  CONSTRAINT `commission_records_payment_id_foreign` FOREIGN KEY (`payment_id`) REFERENCES `payments` (`id`) ON DELETE SET NULL,
  CONSTRAINT `commission_records_settled_by_foreign` FOREIGN KEY (`settled_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `commission_records_technician_id_foreign` FOREIGN KEY (`technician_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `commission_records`
--

LOCK TABLES `commission_records` WRITE;
/*!40000 ALTER TABLE `commission_records` DISABLE KEYS */;
INSERT INTO `commission_records` VALUES (1,1022,2,20,95000,15000,0,110000,5.00,4750,0,105250,'qris','technician_pays_platform',4750,'unsettled','round',1,NULL,NULL,NULL,'2026-11-20 19:08:48','2026-11-20 19:08:48'),(2,1023,2,21,95000,15000,0,110000,5.00,4750,0,105250,'qris','technician_pays_platform',4750,'unsettled','round',1,NULL,NULL,NULL,'2026-11-20 19:09:28','2026-11-20 19:09:28'),(3,1026,2,23,95000,15000,0,110000,5.00,4750,0,105250,'qris','technician_pays_platform',4750,'unsettled','round',1,NULL,NULL,NULL,'2026-11-20 19:25:13','2026-11-20 19:25:13'),(4,1027,2,24,95000,15000,0,110000,5.00,4750,0,105250,'cash','technician_pays_platform',4750,'unsettled','round',1,NULL,NULL,NULL,'2026-11-20 19:25:15','2026-11-20 19:25:15');
/*!40000 ALTER TABLE `commission_records` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `failed_jobs`
--

DROP TABLE IF EXISTS `failed_jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `failed_jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `uuid` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `connection` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `exception` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`),
  KEY `failed_jobs_connection_queue_failed_at_index` (`connection`,`queue`,`failed_at`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `failed_jobs`
--

LOCK TABLES `failed_jobs` WRITE;
/*!40000 ALTER TABLE `failed_jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `failed_jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `job_batches`
--

DROP TABLE IF EXISTS `job_batches`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `job_batches` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `total_jobs` int NOT NULL,
  `pending_jobs` int NOT NULL,
  `failed_jobs` int NOT NULL,
  `failed_job_ids` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `options` mediumtext COLLATE utf8mb4_unicode_ci,
  `cancelled_at` int DEFAULT NULL,
  `created_at` int NOT NULL,
  `finished_at` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `job_batches`
--

LOCK TABLES `job_batches` WRITE;
/*!40000 ALTER TABLE `job_batches` DISABLE KEYS */;
/*!40000 ALTER TABLE `job_batches` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `jobs`
--

DROP TABLE IF EXISTS `jobs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `jobs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `queue` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `attempts` smallint unsigned NOT NULL,
  `reserved_at` int unsigned DEFAULT NULL,
  `available_at` int unsigned NOT NULL,
  `created_at` int unsigned NOT NULL,
  PRIMARY KEY (`id`),
  KEY `jobs_queue_index` (`queue`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jobs`
--

LOCK TABLES `jobs` WRITE;
/*!40000 ALTER TABLE `jobs` DISABLE KEYS */;
/*!40000 ALTER TABLE `jobs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `migrations`
--

DROP TABLE IF EXISTS `migrations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `migrations` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `migration` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `batch` int NOT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=26 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `migrations`
--

LOCK TABLES `migrations` WRITE;
/*!40000 ALTER TABLE `migrations` DISABLE KEYS */;
INSERT INTO `migrations` VALUES (1,'0001_01_01_000000_create_users_table',1),(2,'0001_01_01_000001_create_cache_table',1),(3,'0001_01_01_000002_create_jobs_table',1),(4,'2026_09_24_114810_create_personal_access_tokens_table',1),(5,'2026_09_24_115019_add_klikkompor_fields_to_users_table',1),(6,'2026_09_24_115020_create_technician_profiles_table',1),(7,'2026_09_24_115021_create_service_categories_and_items_table',1),(8,'2026_09_24_115022_create_orders_and_order_items_table',1),(9,'2026_09_24_115023_create_order_status_logs_table',1),(10,'2026_09_24_115024_create_payments_table',1),(11,'2026_09_24_115025_create_reviews_table',1),(12,'2026_09_24_115026_create_activity_logs_table',1),(13,'2026_10_01_161811_create_additional_costs_table',1),(14,'2026_10_01_161811_create_addresses_table',1),(15,'2026_10_01_161829_create_chats_table',1),(16,'2026_10_01_161838_create_chat_messages_table',1),(17,'2026_10_01_161936_create_notifications_table',1),(18,'2026_10_28_170000_encrypt_technician_ktp_number',2),(19,'2026_10_28_170001_create_security_views',2),(20,'2026_11_20_100000_update_schema_to_final_payment_specification',3),(21,'2026_11_20_110000_ensure_payments_table_comprehensive_specification',4),(22,'2026_11_20_120000_update_schema_for_f014_and_f017',5),(23,'2026_11_20_130000_create_banners_and_update_technicians',6),(24,'2026_11_21_010000_add_documents_to_technician_profiles_table',7),(25,'2026_11_21_020000_add_travel_pricing_snapshots',8);
/*!40000 ALTER TABLE `migrations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `notifications`
--

DROP TABLE IF EXISTS `notifications`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `notifications` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `type` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `title` varchar(200) COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `data` json DEFAULT NULL,
  `read_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `notifications_user_id_foreign` (`user_id`),
  KEY `notifications_type_index` (`type`),
  CONSTRAINT `notifications_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `notifications`
--

LOCK TABLES `notifications` WRITE;
/*!40000 ALTER TABLE `notifications` DISABLE KEYS */;
INSERT INTO `notifications` VALUES (1,4,'order_update','Teknisi Menuju Lokasi','Teknisi sedang dalam perjalanan menuju lokasi Anda untuk pesanan #KP-20261026-V6KP7.','{\"order_id\": 3}','2026-10-28 20:23:03','2026-10-26 07:10:48','2026-10-28 20:23:03'),(2,4,'order_update','Servis Sedang Dikerjakan','Teknisi mulai melakukan servis kompor gas untuk pesanan #KP-20261026-V6KP7.','{\"order_id\": 3}','2026-10-28 20:23:03','2026-10-26 07:11:02','2026-10-28 20:23:03'),(3,4,'order_update','Servis Telah Selesai','Servis untuk pesanan #KP-20261026-V6KP7 telah selesai. Silakan lakukan pembayaran dan berikan ulasan Anda.','{\"order_id\": 3}','2026-10-28 20:23:03','2026-10-26 07:12:26','2026-10-28 20:23:03'),(4,4,'order_update','Teknisi Menerima Pesanan','Teknisi Agus Priyanto telah menerima pesanan #KP-20261026-GLBEV.','{\"order_id\": 4}','2026-10-28 20:23:03','2026-10-26 07:26:17','2026-10-28 20:23:03'),(5,4,'order_update','Servis Sedang Dikerjakan','Teknisi mulai melakukan servis kompor gas untuk pesanan #KP-20261026-GLBEV.','{\"order_id\": 4}','2026-10-28 20:23:03','2026-10-26 07:26:36','2026-10-28 20:23:03'),(6,4,'order_update','Servis Telah Selesai','Servis untuk pesanan #KP-20261026-GLBEV telah selesai. Silakan lakukan pembayaran dan berikan ulasan Anda.','{\"order_id\": 4}','2026-10-28 20:23:03','2026-10-26 07:26:51','2026-10-28 20:23:03'),(7,4,'order_update','Teknisi Menerima Pesanan','Teknisi Agus Priyanto telah menerima pesanan #KP-20261026-7QVKM.','{\"order_id\": 5}','2026-10-28 20:23:03','2026-10-26 07:31:09','2026-10-28 20:23:03'),(8,4,'order_update','Servis Sedang Dikerjakan','Teknisi mulai melakukan servis kompor gas untuk pesanan #KP-20261026-7QVKM.','{\"order_id\": 5}','2026-10-28 20:23:03','2026-10-26 07:31:40','2026-10-28 20:23:03'),(9,4,'order_update','Servis Sedang Dikerjakan','Teknisi mulai melakukan servis kompor gas untuk pesanan #KP-20261026-7QVKM.','{\"order_id\": 5}','2026-10-28 20:23:03','2026-10-26 07:31:53','2026-10-28 20:23:03'),(10,4,'order_update','Servis Sedang Dikerjakan','Teknisi mulai melakukan servis kompor gas untuk pesanan #KP-20261026-4QN9C.','{\"order_id\": 6}','2026-10-28 20:22:59','2026-10-26 07:38:39','2026-10-28 20:22:59'),(11,4,'order_update','Servis Telah Selesai','Servis untuk pesanan #KP-20261026-4QN9C telah selesai. Silakan lakukan pembayaran dan berikan ulasan Anda.','{\"order_id\": 6}','2026-10-28 20:22:57','2026-10-26 07:55:07','2026-10-28 20:22:57'),(12,2,'chat','Pesan dari Dewi Lestari','halo','{\"chat_id\": 3, \"order_id\": 5, \"message_id\": 1}',NULL,'2026-10-26 07:57:02','2026-10-26 07:57:02'),(13,4,'chat','Pesan dari Agus Priyanto','halo','{\"chat_id\": 2, \"order_id\": 4, \"message_id\": 2}','2026-10-26 12:41:29','2026-10-26 10:15:14','2026-10-26 12:41:29'),(14,2,'chat','Pesan dari Dewi Lestari','halo','{\"chat_id\": 2, \"order_id\": 4, \"message_id\": 3}',NULL,'2026-10-26 10:16:27','2026-10-26 10:16:27'),(15,4,'order_update','Teknisi Menerima Pesanan','Teknisi Agus Priyanto telah menerima pesanan #KP-20261026-U3A6H.','{\"order_id\": 7}','2026-10-26 12:41:25','2026-10-26 12:41:14','2026-10-26 12:41:25'),(16,4,'order_update','Servis Sedang Dikerjakan','Teknisi mulai melakukan servis kompor gas untuk pesanan #KP-20261026-U3A6H.','{\"order_id\": 7}','2026-10-28 20:22:55','2026-10-26 12:41:46','2026-10-28 20:22:55'),(17,4,'order_update','Servis Telah Selesai','Servis untuk pesanan #KP-20261026-U3A6H telah selesai. Silakan lakukan pembayaran dan berikan ulasan Anda.','{\"order_id\": 7}','2026-10-28 20:22:52','2026-10-26 12:42:04','2026-10-28 20:22:52'),(18,2,'chat','Pesan dari Dewi Lestari','halo','{\"chat_id\": 5, \"order_id\": 7, \"message_id\": 4}',NULL,'2026-10-28 20:22:34','2026-10-28 20:22:34'),(19,4,'order_update','Teknisi Menerima Pesanan','Teknisi Agus Priyanto telah menerima pesanan #KP-20261029-CV6VR.','{\"order_id\": 1000}',NULL,'2026-10-28 20:41:51','2026-10-28 20:41:51'),(20,4,'chat','Pesan dari Agus Priyanto','halo juga','{\"chat_id\": 5, \"order_id\": 7, \"message_id\": 5}',NULL,'2026-10-28 20:42:02','2026-10-28 20:42:02'),(21,4,'order_update','Servis Telah Selesai','Servis untuk pesanan #KP-20261019-0001 telah selesai. Silakan lakukan pembayaran dan berikan ulasan Anda.','{\"order_id\": 1}','2026-11-10 09:35:10','2026-10-28 22:03:49','2026-11-10 09:35:10'),(22,2,'chat','Pesan dari Dewi Lestari','haloo','{\"chat_id\": 6, \"order_id\": 1000, \"message_id\": 6}',NULL,'2026-11-05 10:15:32','2026-11-05 10:15:32'),(23,4,'chat','Pesan dari Agus Priyanto','haloo juga','{\"chat_id\": 6, \"order_id\": 1000, \"message_id\": 7}','2026-11-10 09:35:09','2026-11-05 10:16:35','2026-11-10 09:35:09'),(24,2,'payment','Pembayaran Diterima','Pembayaran pesanan #KP-20261029-CV6VR sebesar Rp 110.000 telah dikonfirmasi.','{\"order_id\": 1000, \"payment_id\": 2}',NULL,'2026-11-05 10:29:11','2026-11-05 10:29:11'),(25,2,'order_update','Pesanan Dibatalkan','Pesanan #KP-20261029-CV6VR telah dibatalkan. Alasan: Ada keperluan mendadak','{\"order_id\": 1000}',NULL,'2026-11-10 09:02:31','2026-11-10 09:02:31'),(26,2,'order_update','Pesanan Baru Masuk','Anda menerima pesanan baru #KP-20261121-SPH6V dari Dewi Lestari.','{\"order_id\": 1016}',NULL,'2026-11-20 18:43:07','2026-11-20 18:43:07'),(27,2,'order_update','Pesanan Baru Masuk','Anda menerima pesanan baru #KP-20261121-OZCEN dari Dewi Lestari.','{\"order_id\": 1017}',NULL,'2026-11-20 18:43:20','2026-11-20 18:43:20'),(28,2,'order_update','Pesanan Baru Masuk','Anda menerima pesanan baru #KP-20261121-EBTUL dari Dewi Lestari.','{\"order_id\": 1018}',NULL,'2026-11-20 18:44:17','2026-11-20 18:44:17'),(29,2,'order_update','Pesanan Baru Masuk','Anda menerima pesanan baru #KP-20261121-W16ZM dari Dewi Lestari.','{\"order_id\": 1019}',NULL,'2026-11-20 18:44:51','2026-11-20 18:44:51'),(30,2,'order_update','Pesanan Baru Masuk','Anda menerima pesanan baru #KP-20261121-YHRI3 dari Dewi Lestari.','{\"order_id\": 1021}',NULL,'2026-11-20 18:54:53','2026-11-20 18:54:53'),(31,2,'order_update','Pesanan Baru Masuk','Anda menerima pesanan baru #KP-20261121-REGBC dari Dewi Lestari.','{\"order_id\": 1022}',NULL,'2026-11-20 19:08:47','2026-11-20 19:08:47'),(32,2,'order_update','Pesanan Baru Masuk','Anda menerima pesanan baru #KP-20261121-SCZ2O dari Dewi Lestari.','{\"order_id\": 1023}',NULL,'2026-11-20 19:09:26','2026-11-20 19:09:26'),(33,2,'order_update','Pesanan Baru Masuk','Anda menerima pesanan baru #KP-20261121-JTRRE dari Dewi Lestari.','{\"order_id\": 1025}',NULL,'2026-11-20 19:24:54','2026-11-20 19:24:54'),(34,2,'order_update','Pesanan Baru Masuk','Anda menerima pesanan baru #KP-20261121-AZACO dari Dewi Lestari.','{\"order_id\": 1026}',NULL,'2026-11-20 19:25:11','2026-11-20 19:25:11'),(35,2,'order_update','Pesanan Baru Masuk','Anda menerima pesanan baru #KP-20261121-DFPYV dari Dewi Lestari.','{\"order_id\": 1027}',NULL,'2026-11-20 19:25:15','2026-11-20 19:25:15');
/*!40000 ALTER TABLE `notifications` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_items`
--

DROP TABLE IF EXISTS `order_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_items` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint unsigned NOT NULL,
  `service_item_id` bigint unsigned DEFAULT NULL,
  `service_name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `unit_price` decimal(12,2) NOT NULL DEFAULT '0.00',
  `quantity` int unsigned NOT NULL DEFAULT '1',
  `total_price` decimal(12,2) NOT NULL DEFAULT '0.00',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `order_items_order_id_foreign` (`order_id`),
  KEY `order_items_service_item_id_foreign` (`service_item_id`),
  CONSTRAINT `order_items_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  CONSTRAINT `order_items_service_item_id_foreign` FOREIGN KEY (`service_item_id`) REFERENCES `service_items` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=36 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
INSERT INTO `order_items` VALUES (1,1,3,'Servis Kompor Tanam (Api Merah / Mati)',135000.00,1,135000.00,'2026-10-19 05:24:56','2026-10-19 05:24:56'),(3,3,NULL,'Servis Ringan & Pembersihan Spuyer',75000.00,1,75000.00,'2026-10-26 06:34:26','2026-10-26 06:34:26'),(4,4,NULL,'Servis Ringan & Pembersihan Spuyer',75000.00,1,75000.00,'2026-10-26 07:18:57','2026-10-26 07:18:57'),(7,7,2,'Ganti Pemantik Elektrik / Mekanik',95000.00,1,95000.00,'2026-10-26 12:39:57','2026-10-26 12:39:57'),(8,1000,2,'Ganti Pemantik Elektrik / Mekanik',95000.00,1,95000.00,'2026-10-28 20:39:43','2026-10-28 20:39:43'),(10,1002,2,'Ganti Pemantik Elektrik / Mekanik',95000.00,1,95000.00,'2026-11-05 10:34:54','2026-11-05 10:34:54'),(11,1003,2,'Ganti Pemantik Elektrik / Mekanik',95000.00,1,95000.00,'2026-11-05 10:43:25','2026-11-05 10:43:25'),(12,1004,2,'Ganti Pemantik Elektrik / Mekanik',95000.00,1,95000.00,'2026-11-10 08:56:37','2026-11-10 08:56:37'),(13,1005,2,'Ganti Pemantik Elektrik / Mekanik',95000.00,1,95000.00,'2026-11-10 09:33:45','2026-11-10 09:33:45'),(14,1006,2,'Ganti Pemantik Elektrik / Mekanik',95000.00,1,95000.00,'2026-11-10 19:16:42','2026-11-10 19:16:42'),(15,1007,2,'Ganti Pemantik Elektrik / Mekanik',95000.00,1,95000.00,'2026-11-20 12:14:57','2026-11-20 12:14:57'),(16,1008,2,'Ganti Pemantik Elektrik / Mekanik',95000.00,1,95000.00,'2026-11-20 12:36:46','2026-11-20 12:36:46'),(17,1009,2,'Ganti Pemantik Elektrik / Mekanik',95000.00,1,95000.00,'2026-11-20 15:51:44','2026-11-20 15:51:44'),(18,1010,2,'Ganti Pemantik Elektrik / Mekanik',95000.00,1,95000.00,'2026-11-20 17:36:30','2026-11-20 17:36:30'),(19,1011,2,'Ganti Pemantik Elektrik / Mekanik',95000.00,1,95000.00,'2026-11-20 18:32:33','2026-11-20 18:32:33'),(20,1012,2,'Ganti Pemantik Elektrik / Mekanik',95000.00,1,95000.00,'2026-11-20 18:32:52','2026-11-20 18:32:52'),(21,1013,2,'Ganti Pemantik Elektrik / Mekanik',95000.00,1,95000.00,'2026-11-20 18:36:02','2026-11-20 18:36:02'),(22,1014,2,'Ganti Pemantik Elektrik / Mekanik',95000.00,1,95000.00,'2026-11-20 18:36:15','2026-11-20 18:36:15'),(23,1015,2,'Ganti Pemantik Elektrik / Mekanik',95000.00,1,95000.00,'2026-11-20 18:37:19','2026-11-20 18:37:19'),(24,1016,2,'Ganti Pemantik Elektrik / Mekanik',95000.00,1,95000.00,'2026-11-20 18:43:07','2026-11-20 18:43:07'),(25,1017,2,'Ganti Pemantik Elektrik / Mekanik',95000.00,1,95000.00,'2026-11-20 18:43:20','2026-11-20 18:43:20'),(26,1018,2,'Ganti Pemantik Elektrik / Mekanik',95000.00,1,95000.00,'2026-11-20 18:44:17','2026-11-20 18:44:17'),(27,1019,2,'Ganti Pemantik Elektrik / Mekanik',95000.00,1,95000.00,'2026-11-20 18:44:51','2026-11-20 18:44:51'),(28,1020,2,'Ganti Pemantik Elektrik / Mekanik',95000.00,1,95000.00,'2026-11-20 18:51:36','2026-11-20 18:51:36'),(29,1021,2,'Ganti Pemantik Elektrik / Mekanik',95000.00,1,95000.00,'2026-11-20 18:54:53','2026-11-20 18:54:53'),(30,1022,2,'Ganti Pemantik Elektrik / Mekanik',95000.00,1,95000.00,'2026-11-20 19:08:47','2026-11-20 19:08:47'),(31,1023,2,'Ganti Pemantik Elektrik / Mekanik',95000.00,1,95000.00,'2026-11-20 19:09:26','2026-11-20 19:09:26'),(32,1024,2,'Ganti Pemantik Elektrik / Mekanik',95000.00,1,95000.00,'2026-11-20 19:11:02','2026-11-20 19:11:02'),(33,1025,2,'Ganti Pemantik Elektrik / Mekanik',95000.00,1,95000.00,'2026-11-20 19:24:54','2026-11-20 19:24:54'),(34,1026,2,'Ganti Pemantik Elektrik / Mekanik',95000.00,1,95000.00,'2026-11-20 19:25:11','2026-11-20 19:25:11'),(35,1027,2,'Ganti Pemantik Elektrik / Mekanik',95000.00,1,95000.00,'2026-11-20 19:25:15','2026-11-20 19:25:15');
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `order_status_logs`
--

DROP TABLE IF EXISTS `order_status_logs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `order_status_logs` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint unsigned NOT NULL,
  `actor_id` bigint unsigned DEFAULT NULL,
  `actor_role` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'technician',
  `status_from` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `status_to` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `note` text COLLATE utf8mb4_unicode_ci,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `order_status_logs_order_id_foreign` (`order_id`),
  KEY `order_status_logs_actor_id_foreign` (`actor_id`),
  CONSTRAINT `order_status_logs_actor_id_foreign` FOREIGN KEY (`actor_id`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `order_status_logs_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=53 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `order_status_logs`
--

LOCK TABLES `order_status_logs` WRITE;
/*!40000 ALTER TABLE `order_status_logs` DISABLE KEYS */;
INSERT INTO `order_status_logs` VALUES (1,3,4,'customer',NULL,'pending','Pesanan berhasil dibuat oleh pelanggan.',NULL,NULL,'2026-10-26 06:34:26','2026-10-26 06:34:26'),(2,3,2,'technician','pending','on_the_way',NULL,NULL,NULL,'2026-10-26 07:10:49','2026-10-26 07:10:49'),(3,3,2,'technician','on_the_way','in_progress',NULL,NULL,NULL,'2026-10-26 07:11:02','2026-10-26 07:11:02'),(4,3,2,'technician','in_progress','completed',NULL,NULL,NULL,'2026-10-26 07:12:26','2026-10-26 07:12:26'),(5,4,4,'customer',NULL,'pending','Pesanan berhasil dibuat oleh pelanggan.',NULL,NULL,'2026-10-26 07:18:57','2026-10-26 07:18:57'),(6,4,2,'technician','pending','accepted',NULL,NULL,NULL,'2026-10-26 07:26:17','2026-10-26 07:26:17'),(7,4,2,'technician','accepted','in_progress',NULL,NULL,NULL,'2026-10-26 07:26:36','2026-10-26 07:26:36'),(8,4,2,'technician','in_progress','completed',NULL,NULL,NULL,'2026-10-26 07:26:51','2026-10-26 07:26:51'),(16,7,4,'customer',NULL,'pending','Pesanan berhasil dibuat oleh pelanggan.',NULL,NULL,'2026-10-26 12:39:57','2026-10-26 12:39:57'),(17,7,2,'technician','pending','accepted',NULL,NULL,NULL,'2026-10-26 12:41:14','2026-10-26 12:41:14'),(18,7,2,'technician','accepted','in_progress',NULL,NULL,NULL,'2026-10-26 12:41:46','2026-10-26 12:41:46'),(19,7,2,'technician','in_progress','completed',NULL,NULL,NULL,'2026-10-26 12:42:04','2026-10-26 12:42:04'),(20,1000,4,'customer',NULL,'pending','Pesanan berhasil dibuat oleh pelanggan.',NULL,NULL,'2026-10-28 20:39:43','2026-10-28 20:39:43'),(21,1000,2,'technician','pending','accepted',NULL,NULL,NULL,'2026-10-28 20:41:51','2026-10-28 20:41:51'),(22,1,2,'technician','accepted','completed',NULL,NULL,NULL,'2026-10-28 22:03:49','2026-10-28 22:03:49'),(24,1002,4,'customer',NULL,'pending','Pesanan berhasil dibuat oleh pelanggan.',NULL,NULL,'2026-11-05 10:34:54','2026-11-05 10:34:54'),(25,1003,4,'customer',NULL,'pending','Pesanan berhasil dibuat oleh pelanggan.',NULL,NULL,'2026-11-05 10:43:25','2026-11-05 10:43:25'),(26,1004,4,'customer',NULL,'pending','Pesanan berhasil dibuat oleh pelanggan.',NULL,NULL,'2026-11-10 08:56:37','2026-11-10 08:56:37'),(27,1000,4,'customer','accepted','cancelled','Ada keperluan mendadak',NULL,NULL,'2026-11-10 09:02:31','2026-11-10 09:02:31'),(28,1005,4,'customer',NULL,'pending','Pesanan berhasil dibuat oleh pelanggan.',NULL,NULL,'2026-11-10 09:33:45','2026-11-10 09:33:45'),(29,1005,4,'customer','pending','cancelled','Dibatalkan oleh pelanggan melalui aplikasi.',NULL,NULL,'2026-11-10 09:33:59','2026-11-10 09:33:59'),(30,1006,4,'customer',NULL,'pending','Pesanan berhasil dibuat oleh pelanggan.',NULL,NULL,'2026-11-10 19:16:42','2026-11-10 19:16:42'),(31,1006,4,'customer','pending','cancelled','Dibatalkan oleh pelanggan melalui aplikasi.',NULL,NULL,'2026-11-10 19:17:08','2026-11-10 19:17:08'),(32,1007,4,'customer',NULL,'pending','Pesanan berhasil dibuat oleh pelanggan.',NULL,NULL,'2026-11-20 12:14:57','2026-11-20 12:14:57'),(33,1008,4,'customer',NULL,'pending','Pesanan berhasil dibuat oleh pelanggan.',NULL,NULL,'2026-11-20 12:36:46','2026-11-20 12:36:46'),(34,1009,4,'customer',NULL,'pending','Pesanan berhasil dibuat oleh pelanggan.',NULL,NULL,'2026-11-20 15:51:44','2026-11-20 15:51:44'),(35,1010,4,'customer',NULL,'pending','Pesanan berhasil dibuat oleh pelanggan.',NULL,NULL,'2026-11-20 17:36:30','2026-11-20 17:36:30'),(36,1011,4,'customer',NULL,'pending','Pesanan berhasil dibuat oleh pelanggan.',NULL,NULL,'2026-11-20 18:32:33','2026-11-20 18:32:33'),(37,1012,4,'customer',NULL,'pending','Pesanan berhasil dibuat oleh pelanggan.',NULL,NULL,'2026-11-20 18:32:52','2026-11-20 18:32:52'),(38,1013,4,'customer',NULL,'pending','Pesanan berhasil dibuat oleh pelanggan.',NULL,NULL,'2026-11-20 18:36:02','2026-11-20 18:36:02'),(39,1014,4,'customer',NULL,'pending','Pesanan berhasil dibuat oleh pelanggan.',NULL,NULL,'2026-11-20 18:36:15','2026-11-20 18:36:15'),(40,1015,4,'customer',NULL,'pending','Pesanan berhasil dibuat oleh pelanggan.',NULL,NULL,'2026-11-20 18:37:19','2026-11-20 18:37:19'),(41,1016,4,'customer',NULL,'pending','Pesanan berhasil dibuat oleh pelanggan.',NULL,NULL,'2026-11-20 18:43:07','2026-11-20 18:43:07'),(42,1017,4,'customer',NULL,'pending','Pesanan berhasil dibuat oleh pelanggan.',NULL,NULL,'2026-11-20 18:43:20','2026-11-20 18:43:20'),(43,1018,4,'customer',NULL,'pending','Pesanan berhasil dibuat oleh pelanggan.',NULL,NULL,'2026-11-20 18:44:17','2026-11-20 18:44:17'),(44,1019,4,'customer',NULL,'pending','Pesanan berhasil dibuat oleh pelanggan.',NULL,NULL,'2026-11-20 18:44:51','2026-11-20 18:44:51'),(45,1020,4,'customer',NULL,'pending','Pesanan berhasil dibuat oleh pelanggan.',NULL,NULL,'2026-11-20 18:51:36','2026-11-20 18:51:36'),(46,1021,4,'customer',NULL,'pending','Pesanan berhasil dibuat oleh pelanggan.',NULL,NULL,'2026-11-20 18:54:53','2026-11-20 18:54:53'),(47,1022,4,'customer',NULL,'pending','Pesanan berhasil dibuat oleh pelanggan.',NULL,NULL,'2026-11-20 19:08:47','2026-11-20 19:08:47'),(48,1023,4,'customer',NULL,'pending','Pesanan berhasil dibuat oleh pelanggan.',NULL,NULL,'2026-11-20 19:09:26','2026-11-20 19:09:26'),(49,1024,4,'customer',NULL,'pending','Pesanan berhasil dibuat oleh pelanggan.',NULL,NULL,'2026-11-20 19:11:02','2026-11-20 19:11:02'),(50,1025,4,'customer',NULL,'pending','Pesanan berhasil dibuat oleh pelanggan.',NULL,NULL,'2026-11-20 19:24:54','2026-11-20 19:24:54'),(51,1026,4,'customer',NULL,'pending','Pesanan berhasil dibuat oleh pelanggan.',NULL,NULL,'2026-11-20 19:25:11','2026-11-20 19:25:11'),(52,1027,4,'customer',NULL,'pending','Pesanan berhasil dibuat oleh pelanggan.',NULL,NULL,'2026-11-20 19:25:15','2026-11-20 19:25:15');
/*!40000 ALTER TABLE `order_status_logs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orders`
--

DROP TABLE IF EXISTS `orders`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `order_number` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `customer_id` bigint unsigned NOT NULL,
  `technician_id` bigint unsigned DEFAULT NULL,
  `status` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `scheduled_at` datetime NOT NULL,
  `arrived_at` timestamp NULL DEFAULT NULL,
  `started_at` timestamp NULL DEFAULT NULL,
  `customer_name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `customer_phone` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `address` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `latitude` decimal(10,7) DEFAULT NULL,
  `longitude` decimal(10,7) DEFAULT NULL,
  `technician_latitude` decimal(10,7) DEFAULT NULL,
  `technician_longitude` decimal(10,7) DEFAULT NULL,
  `stove_brand` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `stove_type` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `problem_description` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `subtotal` decimal(12,2) NOT NULL DEFAULT '0.00',
  `transport_fee` decimal(12,2) NOT NULL DEFAULT '0.00',
  `travel_distance_km` decimal(10,3) DEFAULT NULL,
  `travel_duration_minutes` int unsigned DEFAULT NULL,
  `travel_fee_source` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `discount` decimal(12,2) NOT NULL DEFAULT '0.00',
  `total_amount` decimal(12,2) NOT NULL DEFAULT '0.00',
  `payment_method` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'cash',
  `payment_status` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'unpaid',
  `cancellation_reason` text COLLATE utf8mb4_unicode_ci,
  `cancelled_by` bigint unsigned DEFAULT NULL,
  `completed_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `orders_order_number_unique` (`order_number`),
  KEY `orders_customer_id_foreign` (`customer_id`),
  KEY `orders_technician_id_foreign` (`technician_id`),
  KEY `orders_cancelled_by_foreign` (`cancelled_by`),
  KEY `orders_status_index` (`status`),
  KEY `orders_payment_status_index` (`payment_status`),
  CONSTRAINT `orders_cancelled_by_foreign` FOREIGN KEY (`cancelled_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `orders_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `orders_technician_id_foreign` FOREIGN KEY (`technician_id`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=1028 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,'KP-20261019-0001',4,2,'completed','2026-10-18 10:00:00',NULL,NULL,'Dewi Lestari','087812345678','Apartemen Kalibata City Tower Kemuning Lt. 8, Jakarta Selatan',-6.2570000,106.8540000,NULL,NULL,'Modena','Kompor Tanam 2 Tungku BH-1725','Api sebelah kanan menyala merah dan pemantiknya mati.',135000.00,20000.00,NULL,NULL,NULL,0.00,155000.00,'qris','paid',NULL,NULL,'2026-10-28 22:03:49','2026-10-19 05:24:56','2026-10-28 22:03:49'),(3,'KP-20261026-V6KP7',4,2,'completed','2026-10-27 20:34:25',NULL,NULL,'Dewi Lestari','087812345678','Jl. Raplesia No. 10, Kel. Patriot Kec. Lubuk Baja, Kepulauan Riau',NULL,NULL,NULL,NULL,NULL,NULL,'Pemantik Api Tidak Berfungsi',75000.00,15000.00,NULL,NULL,NULL,0.00,90000.00,'qris','unpaid',NULL,NULL,'2026-10-26 07:12:26','2026-10-26 06:34:26','2026-10-26 07:12:26'),(4,'KP-20261026-GLBEV',4,2,'completed','2026-10-27 21:18:56',NULL,NULL,'Dewi Lestari','087812345678','Jl. Raplesia No. 10, Kel. Patriot Kec. Lubuk Baja, Kepulauan Riau',NULL,NULL,NULL,NULL,NULL,NULL,'Kebocoran Gas / Bau Gas Menyengat',75000.00,15000.00,NULL,NULL,NULL,0.00,90000.00,'qris','unpaid',NULL,NULL,'2026-10-26 07:26:51','2026-10-26 07:18:57','2026-10-26 07:26:51'),(7,'KP-20261026-U3A6H',4,2,'completed','2026-10-29 08:00:00',NULL,NULL,'Dewi Lestari','087812345678','Ruko Batam Centre Blok A No. 8, Kel. Teluk Tering, Kec. Batam Kota, Kota Batam, Kepulauan Riau',NULL,NULL,NULL,NULL,NULL,NULL,'Pemantik tidak berfungsi: dll',95000.00,15000.00,NULL,NULL,NULL,0.00,110000.00,'cash','unpaid',NULL,NULL,'2026-10-26 12:42:04','2026-10-26 12:39:57','2026-10-26 12:42:04'),(1000,'KP-20261029-CV6VR',4,2,'pending','2026-10-30 08:00:00',NULL,NULL,'Dewi Lestari','087812345678','Perum baloi permai',-6.2088000,106.8456000,NULL,NULL,NULL,NULL,'Perbaikan Kebocoran Gas & Pipa Tanam: kompor saya meledak',95000.00,15000.00,NULL,NULL,NULL,0.00,110000.00,'cash','unpaid',NULL,NULL,NULL,'2026-10-28 20:39:43','2026-11-10 09:02:58'),(1002,'KP-20261105-MXX4X',4,NULL,'pending','2026-11-06 01:00:00',NULL,NULL,'Dewi Lestari','087812345678','Perum baloi permai',-6.2088000,106.8456000,NULL,NULL,NULL,NULL,'Perbaikan Kebocoran Gas & Pipa Tanam',95000.00,15000.00,NULL,NULL,NULL,0.00,110000.00,'cash','unpaid',NULL,NULL,NULL,'2026-11-05 10:34:54','2026-11-05 10:34:54'),(1003,'KP-20261105-KI9GD',4,NULL,'pending','2026-11-06 01:00:00',NULL,NULL,'Dewi Lestari','087812345678','Perum baloi permai',-6.2088000,106.8456000,NULL,NULL,NULL,NULL,'Servis Kompor Tanam (Api Merah / Mati): banyak masalah',95000.00,15000.00,NULL,NULL,NULL,0.00,110000.00,'qris','unpaid',NULL,NULL,NULL,'2026-11-05 10:43:25','2026-11-05 10:43:25'),(1004,'KP-20261110-SD4NL',4,NULL,'pending','2026-11-10 23:00:00',NULL,NULL,'Dewi Lestari','087812345678','Perum baloi permai',-6.2088000,106.8456000,NULL,NULL,NULL,NULL,'Perbaikan Kebocoran Gas & Pipa Tanam: apapun',95000.00,15000.00,NULL,NULL,NULL,0.00,110000.00,'transfer','unpaid',NULL,NULL,NULL,'2026-11-10 08:56:37','2026-11-10 08:56:37'),(1005,'KP-20261110-GEZUX',4,NULL,'cancelled','2026-11-11 00:00:00',NULL,NULL,'Dewi Lestari','087812345678','Perum baloi permai',-6.2088000,106.8456000,NULL,NULL,NULL,NULL,'Perbaikan Kebocoran Gas & Pipa Tanam',95000.00,15000.00,NULL,NULL,NULL,0.00,110000.00,'qris','unpaid','Dibatalkan oleh pelanggan melalui aplikasi.',4,NULL,'2026-11-10 09:33:45','2026-11-10 09:33:59'),(1006,'KP-20261111-EMGHW',4,NULL,'cancelled','2026-11-12 08:00:00',NULL,NULL,'Dewi Lestari','087812345678','Jl. Test No. 1, Batam',1.1284000,104.0456000,NULL,NULL,NULL,NULL,'Servis Kompor Tanam (Api Merah / Mati): kompor rusak',95000.00,15000.00,NULL,NULL,NULL,0.00,110000.00,'transfer','unpaid','Dibatalkan oleh pelanggan melalui aplikasi.',4,NULL,'2026-11-10 19:16:42','2026-11-10 19:17:08'),(1007,'KP-20261120-SEUFF',4,NULL,'pending','2026-11-20 20:00:00',NULL,NULL,'Dewi Lestari','087812345678','Jl. Test No. 1, Batam',1.1284000,104.0456000,NULL,NULL,NULL,NULL,'Servis Kompor Tanam (Api Merah / Mati): apa aja',95000.00,15000.00,NULL,NULL,NULL,0.00,110000.00,'qris','unpaid',NULL,NULL,NULL,'2026-11-20 12:14:57','2026-11-20 12:14:57'),(1008,'KP-20261120-M6CIN',4,NULL,'pending','2026-11-20 20:00:00',NULL,NULL,'Dewi Lestari','087812345678','Jl. Test No. 1, Batam',1.1284000,104.0456000,NULL,NULL,NULL,NULL,'Servis Kompor Tanam (Api Merah / Mati)',95000.00,15000.00,NULL,NULL,NULL,0.00,110000.00,'qris','unpaid',NULL,NULL,NULL,'2026-11-20 12:36:46','2026-11-20 12:36:46'),(1009,'KP-20261120-7SNJC',4,NULL,'pending','2026-11-20 23:00:00',NULL,NULL,'Dewi Lestari','087812345678','Jl. Test No. 1, Batam',1.1284000,104.0456000,NULL,NULL,NULL,NULL,'Perbaikan Kebocoran Gas & Pipa Tanam',95000.00,15000.00,NULL,NULL,NULL,0.00,110000.00,'qris','unpaid',NULL,NULL,NULL,'2026-11-20 15:51:44','2026-11-20 15:51:44'),(1010,'KP-20261121-74RMI',4,NULL,'pending','2026-11-21 01:00:00',NULL,NULL,'Dewi Lestari','087812345678','Jl. Test No. 1, Batam',1.1284000,104.0456000,NULL,NULL,NULL,NULL,'Servis Total Tungku & Oven Gas',95000.00,15000.00,NULL,NULL,NULL,0.00,110000.00,'qris','unpaid',NULL,NULL,NULL,'2026-11-20 17:36:30','2026-11-20 17:36:30'),(1011,'KP-20261121-GTHAY',4,NULL,'pending','2026-11-21 02:00:00',NULL,NULL,'Dewi Lestari','087812345678','Perum baloi permai',-6.2088000,106.8456000,NULL,NULL,NULL,NULL,'Perbaikan Kebocoran Gas & Pipa Tanam',95000.00,15000.00,NULL,NULL,'unavailable',0.00,110000.00,'qris','unpaid',NULL,NULL,NULL,'2026-11-20 18:32:33','2026-11-20 18:32:33'),(1012,'KP-20261121-VM6QC',4,NULL,'pending','2026-11-21 02:00:00',NULL,NULL,'Dewi Lestari','087812345678','Perum baloi permai',-6.2088000,106.8456000,NULL,NULL,NULL,NULL,'Perbaikan Kebocoran Gas & Pipa Tanam',95000.00,15000.00,NULL,NULL,'unavailable',0.00,110000.00,'cash','unpaid',NULL,NULL,NULL,'2026-11-20 18:32:52','2026-11-20 18:32:52'),(1013,'KP-20261121-BUJVD',4,NULL,'pending','2026-11-22 18:36:02',NULL,NULL,'Dewi Lestari','087812345678','Jl. Test Payment No. 1',1.1284000,104.0456000,NULL,NULL,NULL,NULL,'Test integrasi pembayaran tunai',95000.00,15000.00,NULL,NULL,'unavailable',0.00,110000.00,'cash','unpaid',NULL,NULL,NULL,'2026-11-20 18:36:02','2026-11-20 18:36:02'),(1014,'KP-20261121-GSH4I',4,NULL,'pending','2026-11-22 18:36:14',NULL,NULL,'Dewi Lestari','087812345678','Jl. Debug Payment',1.1284000,104.0456000,NULL,NULL,NULL,NULL,'Debug pembayaran tunai',95000.00,15000.00,NULL,NULL,'unavailable',0.00,110000.00,'cash','unpaid',NULL,NULL,NULL,'2026-11-20 18:36:15','2026-11-20 18:36:15'),(1015,'KP-20261121-0VNQI',4,NULL,'pending','2026-11-22 18:37:18',NULL,NULL,'Dewi Lestari','087812345678','Jl. Integrasi Pembayaran Tunai',1.1284000,104.0456000,NULL,NULL,NULL,NULL,'Tes pembayaran tunai',95000.00,15000.00,NULL,NULL,'unavailable',0.00,110000.00,'cash','unpaid',NULL,NULL,NULL,'2026-11-20 18:37:19','2026-11-20 18:37:19'),(1016,'KP-20261121-SPH6V',4,2,'pending','2026-11-22 18:43:06',NULL,NULL,'Dewi Lestari','087812345678','Jl. Sandbox QRIS Test',1.1284000,104.0456000,1.1086695,104.0578100,NULL,NULL,'Pengujian QRIS Sandbox nyata',95000.00,15000.00,2.580,NULL,'haversine_fallback',0.00,110000.00,'qris','unpaid',NULL,NULL,NULL,'2026-11-20 18:43:07','2026-11-20 18:43:07'),(1017,'KP-20261121-OZCEN',4,2,'pending','2026-11-22 18:43:19',NULL,NULL,'Dewi Lestari','087812345678','Jl. Sandbox QRIS Test',1.1284000,104.0456000,1.1086695,104.0578100,NULL,NULL,'Pengujian QRIS Sandbox nyata',95000.00,15000.00,2.580,NULL,'haversine_fallback',0.00,110000.00,'qris','unpaid',NULL,NULL,NULL,'2026-11-20 18:43:20','2026-11-20 18:43:20'),(1018,'KP-20261121-EBTUL',4,2,'pending','2026-11-22 18:44:16',NULL,NULL,'Dewi Lestari','087812345678','Jl. Sandbox QRIS Test',1.1284000,104.0456000,1.1086695,104.0578100,NULL,NULL,'Pengujian QRIS Sandbox nyata',95000.00,15000.00,2.580,NULL,'haversine_fallback',0.00,110000.00,'qris','unpaid',NULL,NULL,NULL,'2026-11-20 18:44:17','2026-11-20 18:44:17'),(1019,'KP-20261121-W16ZM',4,2,'pending','2026-11-22 18:44:50',NULL,NULL,'Dewi Lestari','087812345678','Jl. Sandbox QRIS Test 2',1.1284000,104.0456000,1.1086695,104.0578100,NULL,NULL,'Pengujian QRIS Sandbox nyata',95000.00,15000.00,4.406,6,'routing',0.00,110000.00,'qris','unpaid',NULL,NULL,NULL,'2026-11-20 18:44:51','2026-11-20 18:44:51'),(1020,'KP-20261121-PL2ZK',4,NULL,'pending','2026-11-21 02:00:00',NULL,NULL,'Dewi Lestari','087812345678','Jl. Test No. 1, Batam',1.1284000,104.0456000,NULL,NULL,NULL,NULL,'Perbaikan Kebocoran Gas & Pipa Tanam',95000.00,15000.00,NULL,NULL,'unavailable',0.00,110000.00,'qris','unpaid',NULL,NULL,NULL,'2026-11-20 18:51:36','2026-11-20 18:51:36'),(1021,'KP-20261121-YHRI3',4,2,'pending','2026-11-22 18:54:51',NULL,NULL,'Dewi Lestari','087812345678','Jl. Sandbox QRIS Real',1.1284000,104.0456000,1.1086695,104.0578100,NULL,NULL,'Pengujian QRIS Sandbox key baru',95000.00,15000.00,4.406,6,'routing',0.00,110000.00,'qris','unpaid',NULL,NULL,NULL,'2026-11-20 18:54:53','2026-11-20 18:54:53'),(1022,'KP-20261121-REGBC',4,2,'pending','2026-11-22 19:08:46',NULL,NULL,'Dewi Lestari','087812345678','Jl. Sandbox QRIS Final',1.1284000,104.0456000,1.1086695,104.0578100,NULL,NULL,'Pengujian QRIS Sandbox baru',95000.00,15000.00,4.406,6,'routing',0.00,110000.00,'qris','unpaid',NULL,NULL,NULL,'2026-11-20 19:08:47','2026-11-20 19:08:47'),(1023,'KP-20261121-SCZ2O',4,2,'pending','2026-11-23 02:09:25',NULL,NULL,'Dewi Lestari','087812345678','Jl. QRIS Sandbox Aktif',1.1284000,104.0456000,1.1086695,104.0578100,NULL,NULL,'Pengujian QRIS key baru',95000.00,15000.00,4.406,6,'routing',0.00,110000.00,'qris','unpaid',NULL,NULL,NULL,'2026-11-20 19:09:26','2026-11-20 19:09:26'),(1024,'KP-20261121-CH4ZU',4,NULL,'pending','2026-11-21 03:00:00',NULL,NULL,'Dewi Lestari','087812345678','Perum baloi permai',-6.2088000,106.8456000,NULL,NULL,NULL,NULL,'Servis Total Tungku & Oven Gas',95000.00,15000.00,NULL,NULL,'unavailable',0.00,110000.00,'qris','unpaid',NULL,NULL,NULL,'2026-11-20 19:11:02','2026-11-20 19:11:02'),(1025,'KP-20261121-JTRRE',4,2,'pending','2026-11-23 02:24:52',NULL,NULL,'Dewi Lestari','087812345678','Jl. Live Payment Final',1.1284000,104.0456000,1.1086695,104.0578100,NULL,NULL,'Tes metode QRIS dan cash',95000.00,15000.00,4.406,6,'routing',0.00,110000.00,'qris','unpaid',NULL,NULL,NULL,'2026-11-20 19:24:54','2026-11-20 19:24:54'),(1026,'KP-20261121-AZACO',4,2,'pending','2026-11-23 02:25:10',NULL,NULL,'Dewi Lestari','087812345678','Jl. Live Payment Final',1.1284000,104.0456000,1.1086695,104.0578100,NULL,NULL,'Tes metode QRIS dan cash',95000.00,15000.00,4.406,6,'routing',0.00,110000.00,'qris','unpaid',NULL,NULL,NULL,'2026-11-20 19:25:11','2026-11-20 19:25:11'),(1027,'KP-20261121-DFPYV',4,2,'pending','2026-11-23 02:25:13',NULL,NULL,'Dewi Lestari','087812345678','Jl. Live Cash Final',1.1284000,104.0456000,1.1086695,104.0578100,NULL,NULL,'Tes cash settlement',95000.00,15000.00,4.406,6,'routing',0.00,110000.00,'cash','unpaid',NULL,NULL,NULL,'2026-11-20 19:25:15','2026-11-20 19:25:15');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `password_reset_tokens`
--

DROP TABLE IF EXISTS `password_reset_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `password_reset_tokens`
--

LOCK TABLES `password_reset_tokens` WRITE;
/*!40000 ALTER TABLE `password_reset_tokens` DISABLE KEYS */;
INSERT INTO `password_reset_tokens` VALUES ('dewi@example.com','$2y$12$fTtmJeZ.WiO9sC3F7bw.wObuHMUy20h0V6K4r6IO41QQLSbPreGjm','2026-10-26 10:13:41');
/*!40000 ALTER TABLE `password_reset_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payments`
--

DROP TABLE IF EXISTS `payments`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payments` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint unsigned NOT NULL,
  `customer_id` bigint unsigned NOT NULL,
  `payment_number` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payment_reference` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `idempotency_key` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payment_method` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'cash',
  `amount` decimal(12,2) NOT NULL,
  `payment_status` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `gateway_provider` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payment_gateway` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gateway_order_id` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `gateway_transaction_id` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `transaction_id` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `qris_qr_string` text COLLATE utf8mb4_unicode_ci,
  `qris_qr_url` text COLLATE utf8mb4_unicode_ci,
  `sender_bank_name` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bank_name` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `va_number` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `biller_code` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bill_key` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `sender_account_name` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `paid_at` timestamp NULL DEFAULT NULL,
  `proof_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `proof_uploaded_at` datetime DEFAULT NULL,
  `expires_at` datetime DEFAULT NULL,
  `expired_at` timestamp NULL DEFAULT NULL,
  `transaction_reference` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `payload` json DEFAULT NULL,
  `gateway_response` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `verified_by` bigint unsigned DEFAULT NULL,
  `verified_at` datetime DEFAULT NULL,
  `rejection_reason` text COLLATE utf8mb4_unicode_ci,
  `active_order_attempt` bigint unsigned GENERATED ALWAYS AS ((case when (`payment_status` in (_utf8mb4'pending',_utf8mb4'awaiting_verification',_utf8mb4'paid')) then `order_id` else NULL end)) VIRTUAL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `payments_payment_number_unique` (`payment_number`),
  UNIQUE KEY `payments_idempotency_key_unique` (`idempotency_key`),
  UNIQUE KEY `payments_gateway_order_id_unique` (`gateway_order_id`),
  UNIQUE KEY `uq_active_order_attempt` (`active_order_attempt`),
  KEY `payments_order_id_foreign` (`order_id`),
  KEY `payments_customer_id_foreign` (`customer_id`),
  KEY `payments_payment_status_index` (`payment_status`),
  KEY `payments_verified_by_foreign` (`verified_by`),
  CONSTRAINT `payments_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `payments_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  CONSTRAINT `payments_verified_by_foreign` FOREIGN KEY (`verified_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payments`
--

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
INSERT INTO `payments` (`id`, `order_id`, `customer_id`, `payment_number`, `payment_reference`, `idempotency_key`, `payment_method`, `amount`, `payment_status`, `gateway_provider`, `payment_gateway`, `gateway_order_id`, `gateway_transaction_id`, `transaction_id`, `qris_qr_string`, `qris_qr_url`, `sender_bank_name`, `bank_name`, `va_number`, `biller_code`, `bill_key`, `sender_account_name`, `paid_at`, `proof_url`, `proof_uploaded_at`, `expires_at`, `expired_at`, `transaction_reference`, `payload`, `gateway_response`, `created_at`, `updated_at`, `verified_by`, `verified_at`, `rejection_reason`) VALUES (1,1,4,'PAY-20261019-0001',NULL,NULL,'qris',155000.00,'paid','qris',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-10-18 04:35:00',NULL,NULL,'2026-10-18 11:35:00',NULL,'QRIS-MgR3LAi3iIMm',NULL,NULL,'2026-10-19 05:24:56','2026-10-19 05:24:56',NULL,NULL,NULL),(3,3,4,'PAY-20261120-0011',NULL,NULL,'transfer',90000.00,'awaiting_verification',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'BCA',NULL,NULL,NULL,NULL,'Dewi Lestari',NULL,'payment_proofs/sample_transfer_proof.png','2026-11-20 19:14:22','2026-11-21 18:44:22',NULL,NULL,NULL,NULL,'2026-11-20 11:59:22','2026-11-20 12:44:22',NULL,NULL,NULL),(4,4,4,'PAY-20261120-0012',NULL,NULL,'qris',90000.00,'pending','midtrans',NULL,'KP-4-20261120194422','mid-demo-hlMjrshM',NULL,'00020101021226670016ID.CO.MIDTRANS.WWW01189360091800000000005204581253033605802ID5909KLIKKOMPOR6007JAKARTA61051234062070703A016304DEMO',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-20 19:56:22',NULL,NULL,NULL,NULL,'2026-11-20 12:41:22','2026-11-20 12:44:22',NULL,NULL,NULL),(5,7,4,'PAY-20261120-0013',NULL,NULL,'cash',110000.00,'paid',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-20 08:44:22',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-20 07:44:22','2026-11-20 12:44:22',NULL,NULL,NULL),(6,1000,4,'PAY-20261120-0014',NULL,NULL,'transfer',110000.00,'paid',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Mandiri',NULL,NULL,NULL,NULL,'Dewi Lestari','2026-11-19 12:59:55','payment_proofs/sample_transfer_proof.png','2026-11-19 19:44:55',NULL,NULL,NULL,NULL,NULL,'2026-11-19 12:54:55','2026-11-20 12:44:55',1,'2026-11-19 19:59:55',NULL),(7,1002,4,'PAY-20261120-0015',NULL,NULL,'transfer',110000.00,'paid',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Mandiri',NULL,NULL,NULL,NULL,'Dewi Lestari','2026-11-19 12:59:55','payment_proofs/sample_transfer_proof.png','2026-11-19 19:44:55',NULL,NULL,NULL,NULL,NULL,'2026-11-19 12:54:55','2026-11-20 12:44:55',1,'2026-11-19 19:59:55',NULL),(8,1003,4,'PAY-20261120-0016',NULL,NULL,'transfer',110000.00,'paid',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Mandiri',NULL,NULL,NULL,NULL,'Dewi Lestari','2026-11-19 12:59:55','payment_proofs/sample_transfer_proof.png','2026-11-19 19:44:55',NULL,NULL,NULL,NULL,NULL,'2026-11-19 12:54:55','2026-11-20 12:44:55',1,'2026-11-19 19:59:55',NULL),(9,1004,4,'PAY-20261120-0017',NULL,NULL,'transfer',110000.00,'paid',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Mandiri',NULL,NULL,NULL,NULL,'Dewi Lestari','2026-11-19 12:59:55','payment_proofs/sample_transfer_proof.png','2026-11-19 19:44:55',NULL,NULL,NULL,NULL,NULL,'2026-11-19 12:54:55','2026-11-20 12:44:55',1,'2026-11-19 19:59:55',NULL),(10,1005,4,'PAY-20261120-0018',NULL,NULL,'transfer',110000.00,'paid',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Mandiri',NULL,NULL,NULL,NULL,'Dewi Lestari','2026-11-19 12:59:55','payment_proofs/sample_transfer_proof.png','2026-11-19 19:44:55',NULL,NULL,NULL,NULL,NULL,'2026-11-19 12:54:55','2026-11-20 12:44:55',1,'2026-11-19 19:59:55',NULL),(11,1006,4,'PAY-20261120-0019',NULL,NULL,'transfer',110000.00,'paid',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Mandiri',NULL,NULL,NULL,NULL,'Dewi Lestari','2026-11-19 12:59:55','payment_proofs/sample_transfer_proof.png','2026-11-19 19:44:55',NULL,NULL,NULL,NULL,NULL,'2026-11-19 12:54:55','2026-11-20 12:44:55',1,'2026-11-19 19:59:55',NULL),(12,1007,4,'PAY-20261120-0020',NULL,NULL,'transfer',110000.00,'paid',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Mandiri',NULL,NULL,NULL,NULL,'Dewi Lestari','2026-11-19 12:59:55','payment_proofs/sample_transfer_proof.png','2026-11-19 19:44:55',NULL,NULL,NULL,NULL,NULL,'2026-11-19 12:54:55','2026-11-20 12:44:55',1,'2026-11-19 19:59:55',NULL),(13,1008,4,'PAY-20261120-0021',NULL,NULL,'transfer',110000.00,'paid',NULL,NULL,NULL,NULL,NULL,NULL,NULL,'Mandiri',NULL,NULL,NULL,NULL,'Dewi Lestari','2026-11-19 12:59:55','payment_proofs/sample_transfer_proof.png','2026-11-19 19:44:55',NULL,NULL,NULL,NULL,NULL,'2026-11-19 12:54:55','2026-11-20 12:44:55',1,'2026-11-19 19:59:55',NULL),(19,1015,4,'PAY-20261121-334D1D41','PAY-20261121-334D1D41',NULL,'cash',110000.00,'pending','cash','cash',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-28 01:37:19','2026-11-27 18:37:19',NULL,NULL,NULL,'2026-11-20 18:37:19','2026-11-20 18:37:19',NULL,NULL,NULL),(20,1022,4,'PAY-20261121-300B40A0','PAY-20261121-300B40A0',NULL,'qris',110000.00,'pending','midtrans','midtrans','KP-1022-20261121020848-QPDB','12d97f49-d2ee-42f1-93c0-31b01f870884','12d97f49-d2ee-42f1-93c0-31b01f870884','00020101021226620014COM.GO-JEK.WWW011993600914361480595660210M6148059560303UKE51440014ID.CO.QRIS.WWW0215AID0472823966060303UKE52045300530336054061100005802ID5910klikkompor6006BITUNG61059555662395028A120261120190846HCNfiuLNlIID0703A016304E64B','https://api.sandbox.midtrans.com/v2/qris/12d97f49-d2ee-42f1-93c0-31b01f870884/qr-code',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-21 02:23:48','2026-11-20 19:23:48',NULL,'{\"actions\": [{\"url\": \"https://api.sandbox.midtrans.com/v2/qris/12d97f49-d2ee-42f1-93c0-31b01f870884/qr-code\", \"name\": \"generate-qr-code\", \"method\": \"GET\"}, {\"url\": \"https://merchants-app.sbx.midtrans.com/v4/qris/gopay/A120261120190846HCNfiuLNlIID/qr-code\", \"name\": \"generate-qr-code-v2\", \"method\": \"GET\"}], \"acquirer\": \"gopay\", \"currency\": \"IDR\", \"order_id\": \"KP-1022-20261121020848-QPDB\", \"qr_string\": \"00020101021226620014COM.GO-JEK.WWW011993600914361480595660210M6148059560303UKE51440014ID.CO.QRIS.WWW0215AID0472823966060303UKE52045300530336054061100005802ID5910klikkompor6006BITUNG61059555662395028A120261120190846HCNfiuLNlIID0703A016304E64B\", \"expiry_time\": \"2026-11-21 02:23:46\", \"merchant_id\": \"M614805956\", \"status_code\": \"201\", \"fraud_status\": \"accept\", \"gross_amount\": \"110000.00\", \"payment_type\": \"qris\", \"status_message\": \"Qris transaction is created\", \"transaction_id\": \"12d97f49-d2ee-42f1-93c0-31b01f870884\", \"extracted_qr_url\": \"https://api.sandbox.midtrans.com/v2/qris/12d97f49-d2ee-42f1-93c0-31b01f870884/qr-code\", \"transaction_time\": \"2026-11-21 02:08:46\", \"transaction_status\": \"pending\", \"extracted_qr_string\": \"00020101021226620014COM.GO-JEK.WWW011993600914361480595660210M6148059560303UKE51440014ID.CO.QRIS.WWW0215AID0472823966060303UKE52045300530336054061100005802ID5910klikkompor6006BITUNG61059555662395028A120261120190846HCNfiuLNlIID0703A016304E64B\"}','{\"actions\": [{\"url\": \"https://api.sandbox.midtrans.com/v2/qris/12d97f49-d2ee-42f1-93c0-31b01f870884/qr-code\", \"name\": \"generate-qr-code\", \"method\": \"GET\"}, {\"url\": \"https://merchants-app.sbx.midtrans.com/v4/qris/gopay/A120261120190846HCNfiuLNlIID/qr-code\", \"name\": \"generate-qr-code-v2\", \"method\": \"GET\"}], \"acquirer\": \"gopay\", \"currency\": \"IDR\", \"order_id\": \"KP-1022-20261121020848-QPDB\", \"qr_string\": \"00020101021226620014COM.GO-JEK.WWW011993600914361480595660210M6148059560303UKE51440014ID.CO.QRIS.WWW0215AID0472823966060303UKE52045300530336054061100005802ID5910klikkompor6006BITUNG61059555662395028A120261120190846HCNfiuLNlIID0703A016304E64B\", \"expiry_time\": \"2026-11-21 02:23:46\", \"merchant_id\": \"M614805956\", \"status_code\": \"201\", \"fraud_status\": \"accept\", \"gross_amount\": \"110000.00\", \"payment_type\": \"qris\", \"status_message\": \"Qris transaction is created\", \"transaction_id\": \"12d97f49-d2ee-42f1-93c0-31b01f870884\", \"extracted_qr_url\": \"https://api.sandbox.midtrans.com/v2/qris/12d97f49-d2ee-42f1-93c0-31b01f870884/qr-code\", \"transaction_time\": \"2026-11-21 02:08:46\", \"transaction_status\": \"pending\", \"extracted_qr_string\": \"00020101021226620014COM.GO-JEK.WWW011993600914361480595660210M6148059560303UKE51440014ID.CO.QRIS.WWW0215AID0472823966060303UKE52045300530336054061100005802ID5910klikkompor6006BITUNG61059555662395028A120261120190846HCNfiuLNlIID0703A016304E64B\"}','2026-11-20 19:08:48','2026-11-20 19:08:48',NULL,NULL,NULL),(21,1023,4,'PAY-20261121-033DC3C9','PAY-20261121-033DC3C9',NULL,'qris',110000.00,'pending','midtrans','midtrans','KP-1023-20261121020927-MLMW','dbe53ee2-c1ac-415c-9c76-e869486a5810','dbe53ee2-c1ac-415c-9c76-e869486a5810','00020101021226620014COM.GO-JEK.WWW011993600914361480595660210M6148059560303UKE51440014ID.CO.QRIS.WWW0215AID0472823966060303UKE52045300530336054061100005802ID5910klikkompor6006BITUNG61059555662395028A120261120190925b79F74HqjhID0703A0163042F51','https://api.sandbox.midtrans.com/v2/qris/dbe53ee2-c1ac-415c-9c76-e869486a5810/qr-code',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-21 02:24:27','2026-11-20 19:24:27',NULL,'{\"actions\": [{\"url\": \"https://api.sandbox.midtrans.com/v2/qris/dbe53ee2-c1ac-415c-9c76-e869486a5810/qr-code\", \"name\": \"generate-qr-code\", \"method\": \"GET\"}, {\"url\": \"https://merchants-app.sbx.midtrans.com/v4/qris/gopay/A120261120190925b79F74HqjhID/qr-code\", \"name\": \"generate-qr-code-v2\", \"method\": \"GET\"}], \"acquirer\": \"gopay\", \"currency\": \"IDR\", \"order_id\": \"KP-1023-20261121020927-MLMW\", \"qr_string\": \"00020101021226620014COM.GO-JEK.WWW011993600914361480595660210M6148059560303UKE51440014ID.CO.QRIS.WWW0215AID0472823966060303UKE52045300530336054061100005802ID5910klikkompor6006BITUNG61059555662395028A120261120190925b79F74HqjhID0703A0163042F51\", \"expiry_time\": \"2026-11-21 02:24:25\", \"merchant_id\": \"M614805956\", \"status_code\": \"201\", \"fraud_status\": \"accept\", \"gross_amount\": \"110000.00\", \"payment_type\": \"qris\", \"status_message\": \"Qris transaction is created\", \"transaction_id\": \"dbe53ee2-c1ac-415c-9c76-e869486a5810\", \"extracted_qr_url\": \"https://api.sandbox.midtrans.com/v2/qris/dbe53ee2-c1ac-415c-9c76-e869486a5810/qr-code\", \"transaction_time\": \"2026-11-21 02:09:25\", \"transaction_status\": \"pending\", \"extracted_qr_string\": \"00020101021226620014COM.GO-JEK.WWW011993600914361480595660210M6148059560303UKE51440014ID.CO.QRIS.WWW0215AID0472823966060303UKE52045300530336054061100005802ID5910klikkompor6006BITUNG61059555662395028A120261120190925b79F74HqjhID0703A0163042F51\"}','{\"actions\": [{\"url\": \"https://api.sandbox.midtrans.com/v2/qris/dbe53ee2-c1ac-415c-9c76-e869486a5810/qr-code\", \"name\": \"generate-qr-code\", \"method\": \"GET\"}, {\"url\": \"https://merchants-app.sbx.midtrans.com/v4/qris/gopay/A120261120190925b79F74HqjhID/qr-code\", \"name\": \"generate-qr-code-v2\", \"method\": \"GET\"}], \"acquirer\": \"gopay\", \"currency\": \"IDR\", \"order_id\": \"KP-1023-20261121020927-MLMW\", \"qr_string\": \"00020101021226620014COM.GO-JEK.WWW011993600914361480595660210M6148059560303UKE51440014ID.CO.QRIS.WWW0215AID0472823966060303UKE52045300530336054061100005802ID5910klikkompor6006BITUNG61059555662395028A120261120190925b79F74HqjhID0703A0163042F51\", \"expiry_time\": \"2026-11-21 02:24:25\", \"merchant_id\": \"M614805956\", \"status_code\": \"201\", \"fraud_status\": \"accept\", \"gross_amount\": \"110000.00\", \"payment_type\": \"qris\", \"status_message\": \"Qris transaction is created\", \"transaction_id\": \"dbe53ee2-c1ac-415c-9c76-e869486a5810\", \"extracted_qr_url\": \"https://api.sandbox.midtrans.com/v2/qris/dbe53ee2-c1ac-415c-9c76-e869486a5810/qr-code\", \"transaction_time\": \"2026-11-21 02:09:25\", \"transaction_status\": \"pending\", \"extracted_qr_string\": \"00020101021226620014COM.GO-JEK.WWW011993600914361480595660210M6148059560303UKE51440014ID.CO.QRIS.WWW0215AID0472823966060303UKE52045300530336054061100005802ID5910klikkompor6006BITUNG61059555662395028A120261120190925b79F74HqjhID0703A0163042F51\"}','2026-11-20 19:09:28','2026-11-20 19:09:28',NULL,NULL,NULL),(22,1024,4,'PAY-20261121-BB53D41D','PAY-20261121-BB53D41D',NULL,'qris',110000.00,'pending','midtrans','midtrans','KP-1024-20261121021103-WOQ4','d5d3c0a5-ce9d-4ba6-846c-6de56db5f7ec','d5d3c0a5-ce9d-4ba6-846c-6de56db5f7ec','00020101021226620014COM.GO-JEK.WWW011993600914361480595660210M6148059560303UKE51440014ID.CO.QRIS.WWW0215AID0472823966060303UKE52045300530336054061100005802ID5910klikkompor6006BITUNG61059555662395028A120261120191101AJmwExihfpID0703A0163049D39','https://api.sandbox.midtrans.com/v2/qris/d5d3c0a5-ce9d-4ba6-846c-6de56db5f7ec/qr-code',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-21 02:26:03','2026-11-20 19:26:03',NULL,'{\"actions\": [{\"url\": \"https://api.sandbox.midtrans.com/v2/qris/d5d3c0a5-ce9d-4ba6-846c-6de56db5f7ec/qr-code\", \"name\": \"generate-qr-code\", \"method\": \"GET\"}, {\"url\": \"https://merchants-app.sbx.midtrans.com/v4/qris/gopay/A120261120191101AJmwExihfpID/qr-code\", \"name\": \"generate-qr-code-v2\", \"method\": \"GET\"}], \"acquirer\": \"gopay\", \"currency\": \"IDR\", \"order_id\": \"KP-1024-20261121021103-WOQ4\", \"qr_string\": \"00020101021226620014COM.GO-JEK.WWW011993600914361480595660210M6148059560303UKE51440014ID.CO.QRIS.WWW0215AID0472823966060303UKE52045300530336054061100005802ID5910klikkompor6006BITUNG61059555662395028A120261120191101AJmwExihfpID0703A0163049D39\", \"expiry_time\": \"2026-11-21 02:26:01\", \"merchant_id\": \"M614805956\", \"status_code\": \"201\", \"fraud_status\": \"accept\", \"gross_amount\": \"110000.00\", \"payment_type\": \"qris\", \"status_message\": \"Qris transaction is created\", \"transaction_id\": \"d5d3c0a5-ce9d-4ba6-846c-6de56db5f7ec\", \"extracted_qr_url\": \"https://api.sandbox.midtrans.com/v2/qris/d5d3c0a5-ce9d-4ba6-846c-6de56db5f7ec/qr-code\", \"transaction_time\": \"2026-11-21 02:11:01\", \"transaction_status\": \"pending\", \"extracted_qr_string\": \"00020101021226620014COM.GO-JEK.WWW011993600914361480595660210M6148059560303UKE51440014ID.CO.QRIS.WWW0215AID0472823966060303UKE52045300530336054061100005802ID5910klikkompor6006BITUNG61059555662395028A120261120191101AJmwExihfpID0703A0163049D39\"}','{\"actions\": [{\"url\": \"https://api.sandbox.midtrans.com/v2/qris/d5d3c0a5-ce9d-4ba6-846c-6de56db5f7ec/qr-code\", \"name\": \"generate-qr-code\", \"method\": \"GET\"}, {\"url\": \"https://merchants-app.sbx.midtrans.com/v4/qris/gopay/A120261120191101AJmwExihfpID/qr-code\", \"name\": \"generate-qr-code-v2\", \"method\": \"GET\"}], \"acquirer\": \"gopay\", \"currency\": \"IDR\", \"order_id\": \"KP-1024-20261121021103-WOQ4\", \"qr_string\": \"00020101021226620014COM.GO-JEK.WWW011993600914361480595660210M6148059560303UKE51440014ID.CO.QRIS.WWW0215AID0472823966060303UKE52045300530336054061100005802ID5910klikkompor6006BITUNG61059555662395028A120261120191101AJmwExihfpID0703A0163049D39\", \"expiry_time\": \"2026-11-21 02:26:01\", \"merchant_id\": \"M614805956\", \"status_code\": \"201\", \"fraud_status\": \"accept\", \"gross_amount\": \"110000.00\", \"payment_type\": \"qris\", \"status_message\": \"Qris transaction is created\", \"transaction_id\": \"d5d3c0a5-ce9d-4ba6-846c-6de56db5f7ec\", \"extracted_qr_url\": \"https://api.sandbox.midtrans.com/v2/qris/d5d3c0a5-ce9d-4ba6-846c-6de56db5f7ec/qr-code\", \"transaction_time\": \"2026-11-21 02:11:01\", \"transaction_status\": \"pending\", \"extracted_qr_string\": \"00020101021226620014COM.GO-JEK.WWW011993600914361480595660210M6148059560303UKE51440014ID.CO.QRIS.WWW0215AID0472823966060303UKE52045300530336054061100005802ID5910klikkompor6006BITUNG61059555662395028A120261120191101AJmwExihfpID0703A0163049D39\"}','2026-11-20 19:11:03','2026-11-20 19:11:03',NULL,NULL,NULL),(23,1026,4,'PAY-20261121-D7774380','PAY-20261121-D7774380',NULL,'qris',110000.00,'pending','midtrans','midtrans','KP-1026-20261121022512-J864','b970d440-5485-4cb4-a7ed-ac411ab75004','b970d440-5485-4cb4-a7ed-ac411ab75004','00020101021226620014COM.GO-JEK.WWW011993600914361480595660210M6148059560303UKE51440014ID.CO.QRIS.WWW0215AID0472823966060303UKE52045300530336054061100005802ID5910klikkompor6006BITUNG61059555662395028A120261120192511B4t9KpeHGVID0703A01630472B1','https://api.sandbox.midtrans.com/v2/qris/b970d440-5485-4cb4-a7ed-ac411ab75004/qr-code',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-21 02:40:12','2026-11-20 19:40:12',NULL,'{\"actions\": [{\"url\": \"https://api.sandbox.midtrans.com/v2/qris/b970d440-5485-4cb4-a7ed-ac411ab75004/qr-code\", \"name\": \"generate-qr-code\", \"method\": \"GET\"}, {\"url\": \"https://merchants-app.sbx.midtrans.com/v4/qris/gopay/A120261120192511B4t9KpeHGVID/qr-code\", \"name\": \"generate-qr-code-v2\", \"method\": \"GET\"}], \"acquirer\": \"gopay\", \"currency\": \"IDR\", \"order_id\": \"KP-1026-20261121022512-J864\", \"qr_string\": \"00020101021226620014COM.GO-JEK.WWW011993600914361480595660210M6148059560303UKE51440014ID.CO.QRIS.WWW0215AID0472823966060303UKE52045300530336054061100005802ID5910klikkompor6006BITUNG61059555662395028A120261120192511B4t9KpeHGVID0703A01630472B1\", \"expiry_time\": \"2026-11-21 02:40:11\", \"merchant_id\": \"M614805956\", \"status_code\": \"201\", \"fraud_status\": \"accept\", \"gross_amount\": \"110000.00\", \"payment_type\": \"qris\", \"status_message\": \"Qris transaction is created\", \"transaction_id\": \"b970d440-5485-4cb4-a7ed-ac411ab75004\", \"extracted_qr_url\": \"https://api.sandbox.midtrans.com/v2/qris/b970d440-5485-4cb4-a7ed-ac411ab75004/qr-code\", \"transaction_time\": \"2026-11-21 02:25:11\", \"transaction_status\": \"pending\", \"extracted_qr_string\": \"00020101021226620014COM.GO-JEK.WWW011993600914361480595660210M6148059560303UKE51440014ID.CO.QRIS.WWW0215AID0472823966060303UKE52045300530336054061100005802ID5910klikkompor6006BITUNG61059555662395028A120261120192511B4t9KpeHGVID0703A01630472B1\"}','{\"actions\": [{\"url\": \"https://api.sandbox.midtrans.com/v2/qris/b970d440-5485-4cb4-a7ed-ac411ab75004/qr-code\", \"name\": \"generate-qr-code\", \"method\": \"GET\"}, {\"url\": \"https://merchants-app.sbx.midtrans.com/v4/qris/gopay/A120261120192511B4t9KpeHGVID/qr-code\", \"name\": \"generate-qr-code-v2\", \"method\": \"GET\"}], \"acquirer\": \"gopay\", \"currency\": \"IDR\", \"order_id\": \"KP-1026-20261121022512-J864\", \"qr_string\": \"00020101021226620014COM.GO-JEK.WWW011993600914361480595660210M6148059560303UKE51440014ID.CO.QRIS.WWW0215AID0472823966060303UKE52045300530336054061100005802ID5910klikkompor6006BITUNG61059555662395028A120261120192511B4t9KpeHGVID0703A01630472B1\", \"expiry_time\": \"2026-11-21 02:40:11\", \"merchant_id\": \"M614805956\", \"status_code\": \"201\", \"fraud_status\": \"accept\", \"gross_amount\": \"110000.00\", \"payment_type\": \"qris\", \"status_message\": \"Qris transaction is created\", \"transaction_id\": \"b970d440-5485-4cb4-a7ed-ac411ab75004\", \"extracted_qr_url\": \"https://api.sandbox.midtrans.com/v2/qris/b970d440-5485-4cb4-a7ed-ac411ab75004/qr-code\", \"transaction_time\": \"2026-11-21 02:25:11\", \"transaction_status\": \"pending\", \"extracted_qr_string\": \"00020101021226620014COM.GO-JEK.WWW011993600914361480595660210M6148059560303UKE51440014ID.CO.QRIS.WWW0215AID0472823966060303UKE52045300530336054061100005802ID5910klikkompor6006BITUNG61059555662395028A120261120192511B4t9KpeHGVID0703A01630472B1\"}','2026-11-20 19:25:13','2026-11-20 19:25:13',NULL,NULL,NULL),(24,1027,4,'PAY-20261121-7202229A','PAY-20261121-7202229A',NULL,'cash',110000.00,'pending','cash','cash',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,'2026-11-28 02:25:15','2026-11-27 19:25:15',NULL,NULL,NULL,'2026-11-20 19:25:15','2026-11-20 19:25:15',NULL,NULL,NULL);
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payout_requests`
--

DROP TABLE IF EXISTS `payout_requests`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payout_requests` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `technician_id` bigint unsigned NOT NULL,
  `payout_number` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` bigint unsigned NOT NULL,
  `bank_name` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `account_number` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `account_holder` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` enum('pending','approved','rejected') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `transfer_proof_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `processed_by` bigint unsigned DEFAULT NULL,
  `processed_at` datetime DEFAULT NULL,
  `admin_notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `payout_requests_payout_number_unique` (`payout_number`),
  KEY `payout_requests_processed_by_foreign` (`processed_by`),
  KEY `payout_requests_technician_id_status_index` (`technician_id`,`status`),
  CONSTRAINT `payout_requests_processed_by_foreign` FOREIGN KEY (`processed_by`) REFERENCES `users` (`id`) ON DELETE SET NULL,
  CONSTRAINT `payout_requests_technician_id_foreign` FOREIGN KEY (`technician_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payout_requests`
--

LOCK TABLES `payout_requests` WRITE;
/*!40000 ALTER TABLE `payout_requests` DISABLE KEYS */;
/*!40000 ALTER TABLE `payout_requests` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `personal_access_tokens`
--

DROP TABLE IF EXISTS `personal_access_tokens`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `personal_access_tokens` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `tokenable_type` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `tokenable_id` bigint unsigned NOT NULL,
  `name` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `token` varchar(64) COLLATE utf8mb4_unicode_ci NOT NULL,
  `abilities` text COLLATE utf8mb4_unicode_ci,
  `last_used_at` timestamp NULL DEFAULT NULL,
  `expires_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `personal_access_tokens_token_unique` (`token`),
  KEY `personal_access_tokens_tokenable_type_tokenable_id_index` (`tokenable_type`,`tokenable_id`),
  KEY `personal_access_tokens_expires_at_index` (`expires_at`)
) ENGINE=InnoDB AUTO_INCREMENT=152 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personal_access_tokens`
--

LOCK TABLES `personal_access_tokens` WRITE;
/*!40000 ALTER TABLE `personal_access_tokens` DISABLE KEYS */;
INSERT INTO `personal_access_tokens` VALUES (1,'App\\Models\\User',4,'auth_token','97f8a3ae113e08ee38c75bdf96b925fbbe753e42de40b7f0d4a1602cd67a1533','[\"*\"]',NULL,NULL,'2026-10-19 05:54:39','2026-10-19 05:54:39'),(2,'App\\Models\\User',4,'auth_token','8d4c09750ad027623253655136d9ac6b8342fec163a72b3a1b31f9a6c877c54f','[\"*\"]',NULL,NULL,'2026-10-19 06:00:43','2026-10-19 06:00:43'),(3,'App\\Models\\User',4,'auth_token','97c5c6476954e280c14fc9d7ee4726c9955c9baaaa7cfee4986c6e6f2b6c7956','[\"*\"]',NULL,NULL,'2026-10-19 06:02:04','2026-10-19 06:02:04'),(4,'App\\Models\\User',4,'auth_token','1580568d990ba7f708204feba349b51ed35420befa6dcfe2a0a97fe31337480a','[\"*\"]',NULL,NULL,'2026-10-19 06:30:21','2026-10-19 06:30:21'),(5,'App\\Models\\User',4,'auth_token','f05dec586958b800b57af53ce6b51e23fb1cca34e3a3f0229f4fda9b6d8d7205','[\"*\"]',NULL,NULL,'2026-10-24 07:15:19','2026-10-24 07:15:19'),(6,'App\\Models\\User',2,'auth_token','080690d85b04dcd965d77ac3f912b3edc233da96bd0132f5146f2a485c5b4e98','[\"*\"]','2026-10-24 07:50:43',NULL,'2026-10-24 07:49:06','2026-10-24 07:50:43'),(7,'App\\Models\\User',4,'auth_token','903a2b2605b8e6f21867c60af78505170ffef265eb1e21490b682dba47302837','[\"*\"]',NULL,NULL,'2026-10-26 05:14:45','2026-10-26 05:14:45'),(8,'App\\Models\\User',4,'auth_token','8aa4ea4d21ea8afd33c2c2cf0bfa70849afdfc8d484961a724e03b8e628a2ad5','[\"*\"]','2026-10-26 06:34:26',NULL,'2026-10-26 06:34:00','2026-10-26 06:34:26'),(9,'App\\Models\\User',2,'auth_token','556155d184971f2b560cf535dd9e69fc74d20f4cf7a9ad5de0e5cf10018333ca','[\"*\"]','2026-10-26 06:35:33',NULL,'2026-10-26 06:35:22','2026-10-26 06:35:33'),(10,'App\\Models\\User',2,'auth_token','cd03c1d404f4e008a337c09a4f3ce39c7da03283dd957255ab4e6239ae494bb0','[\"*\"]','2026-10-26 06:37:55',NULL,'2026-10-26 06:37:45','2026-10-26 06:37:55'),(11,'App\\Models\\User',4,'auth_token','dcdc314244119091ce035098ae075c1d4a0699e0e1bb0e31b7ef681429c4bd61','[\"*\"]','2026-10-26 06:38:50',NULL,'2026-10-26 06:38:26','2026-10-26 06:38:50'),(12,'App\\Models\\User',4,'auth_token','19ebfb6ce01ffffe2a7de9a3c367e410e38981b7378f4e5e3b6e5ee437ae57f2','[\"*\"]','2026-10-26 06:42:19',NULL,'2026-10-26 06:42:00','2026-10-26 06:42:19'),(13,'App\\Models\\User',2,'auth_token','139479109e39cd7313896f6670dafd5fe5fea0f2df1999686f7707755ba4c79d','[\"*\"]','2026-10-26 06:42:23',NULL,'2026-10-26 06:42:14','2026-10-26 06:42:23'),(14,'App\\Models\\User',2,'auth_token','e141a381617c2992cdcbb37e40b32377115b4937af74fdced68803024ee25580','[\"*\"]','2026-10-26 06:47:20',NULL,'2026-10-26 06:46:37','2026-10-26 06:47:20'),(15,'App\\Models\\User',4,'auth_token','7ca7a4dae30526b76ad2fc5565165e1c4ce4dec1bb841e1a2e9b28711d2366fe','[\"*\"]','2026-10-26 06:47:09',NULL,'2026-10-26 06:47:03','2026-10-26 06:47:09'),(16,'App\\Models\\User',4,'auth_token','fa8c9c40b6e8724d13c56482b243d5cfe89155671213b2ff881daaa270090138','[\"*\"]','2026-10-26 06:47:57',NULL,'2026-10-26 06:47:54','2026-10-26 06:47:57'),(17,'App\\Models\\User',2,'auth_token','6106e9071410be2c35653c711e4d67f8c354b409389d38942f6dc206e0701874','[\"*\"]','2026-10-26 06:52:28',NULL,'2026-10-26 06:51:24','2026-10-26 06:52:28'),(18,'App\\Models\\User',4,'auth_token','df09f6c34ae5da67cb7ba96a08e6b854bb6fabc623f9a47a54e5d4dd0cb5781c','[\"*\"]','2026-10-26 06:56:27',NULL,'2026-10-26 06:51:42','2026-10-26 06:56:27'),(19,'App\\Models\\User',4,'auth_token','e906a7ee09c357e05bbe4b2c716d43b73269c175682552136f60f0ddd0bb2ba2','[\"*\"]','2026-10-26 07:02:56',NULL,'2026-10-26 06:57:00','2026-10-26 07:02:56'),(20,'App\\Models\\User',2,'auth_token','eb9ab5e3984ece5505c839899a987cce812636b267aebe646ccbf96e91e348a6','[\"*\"]','2026-10-26 06:59:28',NULL,'2026-10-26 06:58:55','2026-10-26 06:59:28'),(21,'App\\Models\\User',2,'auth_token','883faf6972a060430520dbf2a56987d11cf5183ff91cb26915949d662b5b88c8','[\"*\"]','2026-10-26 07:04:39',NULL,'2026-10-26 07:03:21','2026-10-26 07:04:39'),(22,'App\\Models\\User',4,'auth_token','cb88c55c1bd8badee4d5c5f0a8941ff5146ddd4b6c1433e74824346223d90b89','[\"*\"]','2026-10-26 07:04:29',NULL,'2026-10-26 07:03:42','2026-10-26 07:04:29'),(23,'App\\Models\\User',4,'auth_token','5afbdd26ecabad4f0b937d5e3ef81bc31a3a7e5b27343935b3ee590e33c2dd9d','[\"*\"]','2026-10-26 07:09:28',NULL,'2026-10-26 07:05:08','2026-10-26 07:09:28'),(24,'App\\Models\\User',4,'auth_token','6e45bf0052ae967eb198d0b4971bb39e26bdce6250f88b73c7ce7b1ebfd5e738','[\"*\"]','2026-10-26 07:18:01',NULL,'2026-10-26 07:09:56','2026-10-26 07:18:01'),(25,'App\\Models\\User',2,'auth_token','6da553b61218a3abffff1e793876ba25e9baf73e649288a40dbd505070a7ff6d','[\"*\"]','2026-10-26 07:12:26',NULL,'2026-10-26 07:10:37','2026-10-26 07:12:26'),(26,'App\\Models\\User',4,'auth_token','2330a8163f741ca301a6a76260619bfcbab60808fcb9b0a807d41c73b1bbc0fa','[\"*\"]','2026-10-26 07:24:18',NULL,'2026-10-26 07:18:33','2026-10-26 07:24:18'),(27,'App\\Models\\User',4,'auth_token','85ac9fc4167aadacba1661495200a2d21ff3e00508fa1a1ba559f1e7a9023375','[\"*\"]','2026-10-26 07:24:52',NULL,'2026-10-26 07:24:45','2026-10-26 07:24:52'),(28,'App\\Models\\User',4,'auth_token','d3f5ee095835d1cc85c70b5f58765c035a0e9e0c697d8b30a1bd4da5738bd44b','[\"*\"]','2026-10-26 07:28:52',NULL,'2026-10-26 07:25:37','2026-10-26 07:28:52'),(29,'App\\Models\\User',2,'auth_token','0e325e0d9f7bfbdfcd6dea031d934678dab7f0453af91173e78a1c8b4c702518','[\"*\"]','2026-10-26 07:27:00',NULL,'2026-10-26 07:25:58','2026-10-26 07:27:00'),(30,'App\\Models\\User',4,'auth_token','0284912903a6f1103195d06773305128e19af2a32b920d6dba56e1a9d7f8cc21','[\"*\"]','2026-10-26 07:36:49',NULL,'2026-10-26 07:29:27','2026-10-26 07:36:49'),(31,'App\\Models\\User',2,'auth_token','bd061972fb43fed3f4a84f505bf3c1278ca1e0d4c9cc3a96f189d2ade584ee7d','[\"*\"]','2026-10-26 07:31:53',NULL,'2026-10-26 07:30:10','2026-10-26 07:31:53'),(32,'App\\Models\\User',2,'auth_token','50d1f8477bde37293970485a614461be36b9c9e90515bc029360b4e709b0a87c','[\"*\"]','2026-10-26 07:38:39',NULL,'2026-10-26 07:37:46','2026-10-26 07:38:39'),(33,'App\\Models\\User',4,'auth_token','3f8d24c85aa8c935f242dfdbf50651c59adac282791998fdf624bc9ba904e810','[\"*\"]','2026-10-26 07:38:44',NULL,'2026-10-26 07:37:48','2026-10-26 07:38:44'),(34,'App\\Models\\User',2,'auth_token','a442dbf2d3582130e0af252f2f8ab7065002e648dffdf2168fd05db01135a49a','[\"*\"]','2026-10-26 08:02:21',NULL,'2026-10-26 07:53:59','2026-10-26 08:02:21'),(35,'App\\Models\\User',4,'auth_token','dc584eed73f8fd796fd34d77950348d4787be6bd5ba30d9270c78c2cfb950c30','[\"*\"]','2026-10-26 07:56:18',NULL,'2026-10-26 07:56:01','2026-10-26 07:56:18'),(37,'App\\Models\\User',4,'auth_token','4b5d2415784ca5ae2eebcbd2bdbe372883e0e8751222c4374897c66e8cd7b8e8','[\"*\"]','2026-10-26 08:01:49',NULL,'2026-10-26 08:01:22','2026-10-26 08:01:49'),(38,'App\\Models\\User',2,'auth_token','e44d3197757c4bc463ac31b046ce7478862ab407e109b233eddb167ec84e02b7','[\"*\"]','2026-10-26 09:40:53',NULL,'2026-10-26 09:29:23','2026-10-26 09:40:53'),(39,'App\\Models\\User',4,'auth_token','66a27c841bb1b068dd028bc58752fc51016ec0d5ef9f236628f3876f4596ec1a','[\"*\"]',NULL,NULL,'2026-10-26 09:31:19','2026-10-26 09:31:19'),(40,'App\\Models\\User',4,'auth_token','2211fe4d183b121e80d29cbe810ab94ddaf4722beb1fe08283d246912ff65cd6','[\"*\"]',NULL,NULL,'2026-10-26 09:37:04','2026-10-26 09:37:04'),(41,'App\\Models\\User',4,'auth_token','55dceb4a28a26101843851a3e1c7494a2efe64b4dc6e1e3402517e3a1c1514a7','[\"*\"]','2026-10-26 09:42:13',NULL,'2026-10-26 09:42:09','2026-10-26 09:42:13'),(42,'App\\Models\\User',2,'auth_token','19c76af3617bed95e5f37095d21f15afdbe839d5289689b11fb445efec8b4382','[\"*\"]','2026-10-26 10:16:42',NULL,'2026-10-26 10:14:53','2026-10-26 10:16:42'),(43,'App\\Models\\User',4,'auth_token','7eb0d2c8aec4b66d38fe21b9594a1a8e3b6ea9e1bc3eeec27db229dc0ee4aa00','[\"*\"]','2026-10-26 10:16:27',NULL,'2026-10-26 10:16:06','2026-10-26 10:16:27'),(44,'App\\Models\\User',2,'auth_token','c744da51673adb2548dfa2118c2ba6a9e1d6d852b25290725d636bb9bfd3688a','[\"*\"]','2026-10-26 10:23:07',NULL,'2026-10-26 10:21:20','2026-10-26 10:23:07'),(45,'App\\Models\\User',2,'auth_token','84fd32febfbf0983392e8e4324c78d2a26a4f1b94907c70d069f10400ac15dd0','[\"*\"]','2026-10-26 10:35:28',NULL,'2026-10-26 10:35:27','2026-10-26 10:35:28'),(46,'App\\Models\\User',2,'auth_token','c872bd1d17ab5cc577e8a80e8a132e27abd9a1e25a1f8e34c4c2999f411ab143','[\"*\"]','2026-10-26 10:37:47',NULL,'2026-10-26 10:37:46','2026-10-26 10:37:47'),(47,'App\\Models\\User',2,'auth_token','45e0f8635792359c536e5e4cf338556792aa97f84bb29c9e523dcacf457922c7','[\"*\"]','2026-10-26 10:42:14',NULL,'2026-10-26 10:42:12','2026-10-26 10:42:14'),(48,'App\\Models\\User',2,'auth_token','a6147d04bb2bef533f54aef967701f6c896b15232e2bcf8cc9287ed75519e155','[\"*\"]','2026-10-26 10:45:47',NULL,'2026-10-26 10:45:46','2026-10-26 10:45:47'),(49,'App\\Models\\User',2,'auth_token','332499c00fc55131a9c3b891040ae7d0f800c8cf187d0a6cbf296c695e1287f7','[\"*\"]','2026-10-26 10:52:56',NULL,'2026-10-26 10:52:18','2026-10-26 10:52:56'),(50,'App\\Models\\User',2,'auth_token','6f3ff0472199958d72c8aebe1a93e377746e6613569d31392768d00a412f2f4b','[\"*\"]','2026-10-26 10:57:13',NULL,'2026-10-26 10:56:20','2026-10-26 10:57:13'),(52,'App\\Models\\User',2,'auth_token','e82dd434197cf85fadcf6c627a856f04d85424688fbd469fab8e01651959b08b','[\"*\"]','2026-10-26 11:06:23',NULL,'2026-10-26 11:05:41','2026-10-26 11:06:23'),(53,'App\\Models\\User',2,'auth_token','89fe1f1817874371ac2ef8828d220a63e613b9fd87fdf5173a0da430d1f77641','[\"*\"]','2026-10-26 11:09:41',NULL,'2026-10-26 11:09:39','2026-10-26 11:09:41'),(54,'App\\Models\\User',2,'auth_token','7150e96275f7b3d8fcc6bf53ac61a7e191a707ca8e5e2272ecd9eae708fff07a','[\"*\"]','2026-10-26 11:12:20',NULL,'2026-10-26 11:12:11','2026-10-26 11:12:20'),(57,'App\\Models\\User',4,'auth_token','02493e4df05b957ea6a30d02b3240516e1e136ec0949693c50e67437f79a0c39','[\"*\"]','2026-10-26 11:20:25',NULL,'2026-10-26 11:20:11','2026-10-26 11:20:25'),(58,'App\\Models\\User',4,'auth_token','701096eea37f8606d4569c2235c635d961e3270b8bf1f919b3175fc5b6106490','[\"*\"]',NULL,NULL,'2026-10-26 11:24:45','2026-10-26 11:24:45'),(59,'App\\Models\\User',4,'auth_token','f6d4144c40845b86bf8a80cff89d910446217e9e8717becce564408149f12e0c','[\"*\"]',NULL,NULL,'2026-10-26 11:28:30','2026-10-26 11:28:30'),(60,'App\\Models\\User',4,'auth_token','532a7fa72c1ce8950665dd4e1ce4bed1cb62ff35bc938a76f826366fdc58b574','[\"*\"]',NULL,NULL,'2026-10-26 11:29:00','2026-10-26 11:29:00'),(61,'App\\Models\\User',4,'auth_token','2ba6b79912b285b5cc80aed2a1134d4774ac3c4b00820d3171411df8299d49f7','[\"*\"]',NULL,NULL,'2026-10-26 11:30:58','2026-10-26 11:30:58'),(62,'App\\Models\\User',4,'auth_token','e6a2a1c8293bcfe7d42ecffc09f02f3c2ab78e631ae231dabebf7ec400722e62','[\"*\"]',NULL,NULL,'2026-10-26 11:33:36','2026-10-26 11:33:36'),(63,'App\\Models\\User',4,'auth_token','83dfafb9a025f749f0314dd7bdd481a9aaca2c2b7c33b55dcd4a5b43a845ba9f','[\"*\"]',NULL,NULL,'2026-10-26 11:34:14','2026-10-26 11:34:14'),(65,'App\\Models\\User',4,'auth_token','45354b0e04132acfbcb77a068c2620dd2c8f6d7a558475228554442ba21da63f','[\"*\"]',NULL,NULL,'2026-10-26 11:56:51','2026-10-26 11:56:51'),(66,'App\\Models\\User',4,'auth_token','d925a14b5d8eb23e263dba40f55acb51474caccf09c461f5b9210e7596cfb73d','[\"*\"]',NULL,NULL,'2026-10-26 12:01:22','2026-10-26 12:01:22'),(68,'App\\Models\\User',4,'auth_token','db35688cf73da9adb16af2496f1be5ef9aae4beda83d202e6a2cf543e76ef5d3','[\"*\"]',NULL,NULL,'2026-10-26 12:05:47','2026-10-26 12:05:47'),(69,'App\\Models\\User',4,'auth_token','fd5b2b243ebe996ae06d73e36ca936327642e094aa1068f8656c09142f9541f3','[\"*\"]','2026-10-26 12:09:19',NULL,'2026-10-26 12:09:15','2026-10-26 12:09:19'),(70,'App\\Models\\User',4,'auth_token','a84e25b79225c48161298d5ce3d5f3f541bc24e04e119449e97e93ed09050973','[\"*\"]',NULL,NULL,'2026-10-26 12:18:08','2026-10-26 12:18:08'),(71,'App\\Models\\User',4,'auth_token','dc64d6464da135f77f5445e087a30f2128a0fb77480dffb6c4769b341d0b9f0d','[\"*\"]',NULL,NULL,'2026-10-26 12:24:15','2026-10-26 12:24:15'),(72,'App\\Models\\User',4,'auth_token','208bbe71871e5e751814799cb281d979ca47b5cde76147507196cec62e003438','[\"*\"]','2026-10-26 12:28:40',NULL,'2026-10-26 12:27:33','2026-10-26 12:28:40'),(73,'App\\Models\\User',4,'auth_token','1241b6586b035bbe62b508232b229f1efa0542c0b33621ddf82b771601409c7f','[\"*\"]',NULL,NULL,'2026-10-26 12:30:40','2026-10-26 12:30:40'),(74,'App\\Models\\User',4,'auth_token','a1289bc523ed18b0188490ba2f3e2a91e41df191888852a3fff8ea4bbd3ce153','[\"*\"]',NULL,NULL,'2026-10-26 12:32:48','2026-10-26 12:32:48'),(75,'App\\Models\\User',4,'auth_token','61de0050c50a975b2d3feee1f13890d783eb8a228108e380be5add0ab455b85e','[\"*\"]',NULL,NULL,'2026-10-26 12:34:48','2026-10-26 12:34:48'),(76,'App\\Models\\User',4,'auth_token','1695a78c23d0abce05e1c0373831855eb6ad77c661efc2b556313c5d30a6b2e7','[\"*\"]','2026-10-26 12:37:31',NULL,'2026-10-26 12:36:38','2026-10-26 12:37:31'),(77,'App\\Models\\User',4,'auth_token','0af608f8db891166b8a8a6b3fbb6e76ee4e828f1e3b4c216c8496a60bb52504a','[\"*\"]','2026-10-26 12:42:25',NULL,'2026-10-26 12:39:27','2026-10-26 12:42:25'),(78,'App\\Models\\User',2,'auth_token','23385e4d152aec3dc20eb3e0649a8eda9ecfd657577f02fdfb648d47073dab71','[\"*\"]','2026-10-26 12:43:03',NULL,'2026-10-26 12:40:59','2026-10-26 12:43:03'),(79,'App\\Models\\User',2,'auth_token','c0258548e7dbfdfbe7c7a3d8d6a7841343f5aec27057f1e3db090a7f0f70980c','[\"*\"]','2026-10-26 12:44:55',NULL,'2026-10-26 12:44:46','2026-10-26 12:44:55'),(80,'App\\Models\\User',2,'auth_token','b2d6a1f0f8b6e0945b68cdef008b95549e17892da8964e0933712c89c1484b96','[\"*\"]','2026-10-28 06:45:50',NULL,'2026-10-28 06:42:09','2026-10-28 06:45:50'),(81,'App\\Models\\User',4,'auth_token','8139636f0ed48e8712859068f66ed5d0aaa0336f430b82c4a60524e68c8ddd6b','[\"*\"]','2026-10-28 06:49:49',NULL,'2026-10-28 06:47:43','2026-10-28 06:49:49'),(83,'App\\Models\\User',4,'auth_token','cf8728a17fd196b418e57ff83c3545e893dee17b4f268f605477a85a67c14d36','[\"*\"]','2026-10-28 12:01:35',NULL,'2026-10-28 12:01:20','2026-10-28 12:01:35'),(84,'App\\Models\\User',4,'auth_token','6b76541839eeda4944f4243ad7b485617fc7f045229958f96cd29fc0fc52640f','[\"*\"]','2026-10-28 19:53:06',NULL,'2026-10-28 19:51:16','2026-10-28 19:53:06'),(85,'App\\Models\\User',4,'auth_token','9913e1e886fcea99c580f2902c5189f8430c66b6b24c12e012692cd1e556e932','[\"*\"]','2026-10-28 19:57:39',NULL,'2026-10-28 19:56:23','2026-10-28 19:57:39'),(86,'App\\Models\\User',4,'auth_token','7f6fb6d854fff2ab276b185ac0c8172cc3615b80d361407c348ec653c401845f','[\"*\"]','2026-10-28 20:03:58',NULL,'2026-10-28 20:03:04','2026-10-28 20:03:58'),(87,'App\\Models\\User',4,'auth_token','3a8f3e2f785f8b2e69917a2887fc95d650d77bee856c47bd31eb37670354d900','[\"*\"]','2026-10-28 20:16:57',NULL,'2026-10-28 20:08:25','2026-10-28 20:16:57'),(88,'App\\Models\\User',4,'auth_token','928143e270b2eb8835110c690954eab778719061e255153c050d495d0b329f6d','[\"*\"]','2026-10-28 20:23:03',NULL,'2026-10-28 20:19:33','2026-10-28 20:23:03'),(90,'App\\Models\\User',2,'auth_token','5a4244812dbdc4919838f0297456c0c8a56f0ec2e7f67f7ed7943f9177de2112','[\"*\"]','2026-10-28 22:04:50',NULL,'2026-10-28 20:41:23','2026-10-28 22:04:50'),(91,'App\\Models\\User',4,'auth_token','dafd71e0d064a580b6439e4c49272313df55718b060ebfd45ea8b6f4021e0783','[\"*\"]','2026-11-02 21:42:17',NULL,'2026-11-02 21:41:15','2026-11-02 21:42:17'),(92,'App\\Models\\User',4,'auth_token','ceb1eef35e04e5197fbd097de5542e5db76044660e1944d0621e26f865ac18b0','[\"*\"]','2026-11-05 10:11:42',NULL,'2026-11-05 10:11:40','2026-11-05 10:11:42'),(94,'App\\Models\\User',4,'auth_token','f29571684d20f8b5590611fd21c3a4602244fce20029fefa83f7de4ea07aa65c','[\"*\"]','2026-11-05 10:17:13',NULL,'2026-11-05 10:13:46','2026-11-05 10:17:13'),(95,'App\\Models\\User',2,'auth_token','23419b3ac68fed8417cf55e48db6300e9af0dd34c262c82f9510e9bfd9389b31','[\"*\"]','2026-11-05 10:20:18',NULL,'2026-11-05 10:16:23','2026-11-05 10:20:18'),(96,'App\\Models\\User',4,'auth_token','d192f1c67c9aac684fa09d49ffbd37ae5dab62429eed784fd7267bf3e988e0cf','[\"*\"]','2026-11-05 10:34:55',NULL,'2026-11-05 10:34:19','2026-11-05 10:34:55'),(97,'App\\Models\\User',4,'auth_token','9e06a4307d5edb9d2c97a1acb92d9935daaaa4329d48d0d271b4535b02dc96d2','[\"*\"]','2026-11-05 10:50:45',NULL,'2026-11-05 10:42:53','2026-11-05 10:50:45'),(98,'App\\Models\\User',4,'auth_token','9193876c2af81692a65ab88e274d253438346574356d62c9faeea0c7a148c346','[\"*\"]','2026-11-10 09:20:06',NULL,'2026-11-10 08:55:32','2026-11-10 09:20:06'),(99,'App\\Models\\User',4,'auth_token','ec976fd2f68a6e0ca39a4d2dbbd8cfeedc5da8c81b225f654e93cfffa5cfa818','[\"*\"]','2026-11-10 09:22:51',NULL,'2026-11-10 09:22:33','2026-11-10 09:22:51'),(101,'App\\Models\\User',2,'auth_token','815bc8b94d6120c2fbe9bb42abb7993b7fe63d4a8cda8c5406c892d502985b0e','[\"*\"]','2026-11-10 09:38:55',NULL,'2026-11-10 09:37:57','2026-11-10 09:38:55'),(102,'App\\Models\\User',4,'auth_token','c3ebebb7ddcd0a42de9f80bdd00b3dc85858d36aa5ae625e92a252fa3f1fc9cb','[\"*\"]',NULL,NULL,'2026-11-10 10:12:16','2026-11-10 10:12:16'),(103,'App\\Models\\User',4,'auth_token','b5b8b5da08e8b14e43aae48b27838fcb1b4753cf46e9f334b22a356547f97e86','[\"*\"]',NULL,NULL,'2026-11-10 10:13:34','2026-11-10 10:13:34'),(104,'App\\Models\\User',4,'auth_token','652c20231105b4b92ba66530c4d80161b83b13350f1a5d4afd4183255a3d0ce7','[\"*\"]',NULL,NULL,'2026-11-10 10:14:02','2026-11-10 10:14:02'),(105,'App\\Models\\User',4,'auth_token','a2ee8518d1b1e2806d6cd1eaa59ba94486a14371b18018844fef0227e73650e8','[\"*\"]','2026-11-10 10:14:50',NULL,'2026-11-10 10:14:49','2026-11-10 10:14:50'),(106,'App\\Models\\User',2,'auth_token','e59ee297e8896f0a2cc52a3e9ff38967cd54b22f072529c0d8586105617b544c','[\"*\"]','2026-11-10 10:22:27',NULL,'2026-11-10 10:22:06','2026-11-10 10:22:27'),(107,'App\\Models\\User',2,'auth_token','0d341f71aae3a35533a41231ce4d823406b344e165ca12b70269ac3693c00743','[\"*\"]','2026-11-10 10:24:58',NULL,'2026-11-10 10:24:49','2026-11-10 10:24:58'),(109,'App\\Models\\User',4,'auth_token','a26cf9a9c75bde1f33c433c4552027924cc9c3e87400d9bbf5d65a97cf2533d5','[\"*\"]','2026-11-10 19:17:44',NULL,'2026-11-10 19:14:10','2026-11-10 19:17:44'),(110,'App\\Models\\User',4,'auth_token','6dcf0aea39d893e6f2e2246d3c63215610241769ed98f1568c21982233d2b6c1','[\"*\"]','2026-11-20 12:16:10',NULL,'2026-11-20 12:14:14','2026-11-20 12:16:10'),(111,'App\\Models\\User',4,'auth_token','20d2db0231fcb03fdc591fb343a31f89d39e11a8777bab6546eb802e50ed513b','[\"*\"]','2026-11-20 12:47:28',NULL,'2026-11-20 12:36:13','2026-11-20 12:47:28'),(112,'App\\Models\\User',4,'auth_token','654e9628343abb331fb3b144816648d33a62bdf8a98b4eeed4bf9d2e98af01a6','[\"*\"]','2026-11-20 12:47:58',NULL,'2026-11-20 12:47:52','2026-11-20 12:47:58'),(113,'App\\Models\\User',4,'auth_token','f1a26d90b2801b6271981d9119dc6c979289d43425c1c9522cc2295f6b8ef3e8','[\"*\"]','2026-11-20 17:14:25',NULL,'2026-11-20 15:50:58','2026-11-20 17:14:25'),(114,'App\\Models\\User',4,'auth_token','c5d608ae475688606302d0e3e979c80b0fdc8aaa0c4ab192944671e507772714','[\"*\"]','2026-11-20 17:36:31',NULL,'2026-11-20 17:35:59','2026-11-20 17:36:31'),(115,'App\\Models\\User',4,'auth_token','abfacf7a09482b0bfb407ab04ff08229e300f64b9d6ac502f19c6dbe6e99d268','[\"*\"]','2026-11-20 18:11:34',NULL,'2026-11-20 18:11:08','2026-11-20 18:11:34'),(116,'App\\Models\\User',4,'auth_token','86f4e01a379fa685066329e051be17bc92af8350ece5a3cbfe4c28d25f3d6947','[\"*\"]','2026-11-20 18:16:14',NULL,'2026-11-20 18:16:11','2026-11-20 18:16:14'),(117,'App\\Models\\User',4,'auth_token','89c670db4a05a2cd31481c77ebbea533bbc1236ccb6192a11f74aa41f52f3d86','[\"*\"]','2026-11-20 18:28:02',NULL,'2026-11-20 18:28:00','2026-11-20 18:28:02'),(118,'App\\Models\\User',4,'auth_token','47b3ba587dd70183a4b7639bc511f3e440a12bcd63be99aaace6e0d27324148a','[\"*\"]','2026-11-20 18:32:52',NULL,'2026-11-20 18:32:04','2026-11-20 18:32:52'),(119,'App\\Models\\User',4,'auth_token','fc90893553d5d062e9286135c3e5520553fd0419f05d4ab88f2f252c203fd799','[\"*\"]',NULL,NULL,'2026-11-20 18:35:35','2026-11-20 18:35:35'),(120,'App\\Models\\User',4,'auth_token','6073a6eb38a524984748881b539331e1d1f1c531387fc1c8dadedd214917b2a5','[\"*\"]','2026-11-20 18:36:02',NULL,'2026-11-20 18:36:02','2026-11-20 18:36:02'),(121,'App\\Models\\User',4,'auth_token','5008e19247455041de42855a5a637111f794ee08c0ea182d58367ef437241595','[\"*\"]','2026-11-20 18:36:15',NULL,'2026-11-20 18:36:14','2026-11-20 18:36:15'),(122,'App\\Models\\User',4,'auth_token','3b866dbab40f01d3a2f4755bf6eafe3674bfa9e8d87cad84093b3588c493f28d','[\"*\"]','2026-11-20 18:37:19',NULL,'2026-11-20 18:37:18','2026-11-20 18:37:19'),(123,'App\\Models\\User',4,'auth_token','6cf0adfe40bc7b44644f5a2a8d802d70cf74c118538b6ba545ec1ad74c0eda23','[\"*\"]','2026-11-20 18:43:07',NULL,'2026-11-20 18:43:06','2026-11-20 18:43:07'),(124,'App\\Models\\User',4,'auth_token','77841389057c06372f9ef678ecb7edb222e330ce97ae5483579db262e2423c37','[\"*\"]','2026-11-20 18:43:21',NULL,'2026-11-20 18:43:19','2026-11-20 18:43:21'),(125,'App\\Models\\User',4,'auth_token','8cfd9b540567c2a80a3dec69ae5e0863aebfa5f237ccfe52ae15bd0015041cb9','[\"*\"]','2026-11-20 18:43:47',NULL,'2026-11-20 18:43:46','2026-11-20 18:43:47'),(126,'App\\Models\\User',4,'auth_token','8d5752dc2c732d2e4261af5e5343c8352115f88e4d9a0958bbac7aa6e34dbf32','[\"*\"]','2026-11-20 18:44:00',NULL,'2026-11-20 18:43:59','2026-11-20 18:44:00'),(127,'App\\Models\\User',4,'auth_token','fc28c58d5a515dad0bbea4300a0f1c793eeb85b1060515dc67fd302036ae19bb','[\"*\"]','2026-11-20 18:44:18',NULL,'2026-11-20 18:44:16','2026-11-20 18:44:18'),(128,'App\\Models\\User',4,'auth_token','6bc59e879d757de002d8fb82e569ab00f84046b1aa2cab6ad52f51f80cd50e04','[\"*\"]','2026-11-20 18:44:52',NULL,'2026-11-20 18:44:50','2026-11-20 18:44:52'),(129,'App\\Models\\User',4,'auth_token','3117084b0f085cba33d441382e73e08bd29e4b69bc5cc5008ac8efaa58e6f32c','[\"*\"]','2026-11-20 18:51:36',NULL,'2026-11-20 18:51:16','2026-11-20 18:51:36'),(130,'App\\Models\\User',4,'auth_token','19598a59e9b62c40bea0cc21c5d73dece6c9efdcbd3edb5598237776e68b1655','[\"*\"]','2026-11-20 18:54:53',NULL,'2026-11-20 18:54:51','2026-11-20 18:54:53'),(131,'App\\Models\\User',4,'auth_token','198b675b626787b1833c9162c5344c3d1a3708b75f10e193141407901134b761','[\"*\"]','2026-11-20 19:08:47',NULL,'2026-11-20 19:08:45','2026-11-20 19:08:47'),(132,'App\\Models\\User',4,'auth_token','a1f13df3f5f4ab6d09ba1fed4f3c401abefa876fb5f12599bc074108dc600025','[\"*\"]',NULL,NULL,'2026-11-20 19:09:03','2026-11-20 19:09:03'),(133,'App\\Models\\User',4,'auth_token','6a9aa968192f60f01df00ec0392ea8d8b6acd0a2cf574d30470d4af3d2122a20','[\"*\"]','2026-11-20 19:09:27',NULL,'2026-11-20 19:09:25','2026-11-20 19:09:27'),(134,'App\\Models\\User',4,'auth_token','6a5cbcc8cf5f376075eedbca6ca18140885168aae7e2b6d2319f98a86ae1fd45','[\"*\"]','2026-11-20 19:12:37',NULL,'2026-11-20 19:10:38','2026-11-20 19:12:37'),(135,'App\\Models\\User',4,'auth_token','c86541d89839d679d53197551423fbcb70f3c2b4eefc161139da5a42aacab4f6','[\"*\"]','2026-11-20 19:24:53',NULL,'2026-11-20 19:24:52','2026-11-20 19:24:53'),(136,'App\\Models\\User',4,'auth_token','cb79e043ca74d6c94537ce06ff0878e23b690ae66ca63157575e128c4e25e622','[\"*\"]','2026-11-20 19:25:15',NULL,'2026-11-20 19:25:10','2026-11-20 19:25:15'),(137,'App\\Models\\User',4,'auth_token','95493c31c1d0b065d57f5305d475023e627b3564ffa0306f449f4e72db8965a0','[\"*\"]','2026-11-20 19:27:09',NULL,'2026-11-20 19:27:05','2026-11-20 19:27:09'),(138,'App\\Models\\User',4,'auth_token','3edc38e2afd489c33eacb8d0de833bd56384408b7d6fd9cc8d70b4db9f54add9','[\"*\"]','2026-11-20 19:28:20',NULL,'2026-11-20 19:28:06','2026-11-20 19:28:20'),(139,'App\\Models\\User',4,'auth_token','60a3770a3db88d9621fbc53c7a30f4a44b9c799aab29b3ed84687317ff9e8f4d','[\"*\"]','2026-11-20 19:37:32',NULL,'2026-11-20 19:37:31','2026-11-20 19:37:32'),(140,'App\\Models\\User',4,'auth_token','c4aa539bf73293e9e7ff099515b142806a854a44853a3e20dc2adc1142955bdb','[\"*\"]','2026-11-20 19:45:08',NULL,'2026-11-20 19:45:01','2026-11-20 19:45:08'),(141,'App\\Models\\User',4,'auth_token','d8fd821b31c76232cd41f3c267b436c4b9c7c660c654009d1209f7715fb6a3c7','[\"*\"]','2026-11-20 20:00:03',NULL,'2026-11-20 19:58:09','2026-11-20 20:00:03'),(142,'App\\Models\\User',2,'auth_token','3280fbf4b5f6b1fe8685e1557a35b901dfc9126dfd889e4a628e40b5f6c35518','[\"*\"]','2026-11-20 20:11:08',NULL,'2026-11-20 20:10:41','2026-11-20 20:11:08'),(143,'App\\Models\\User',2,'auth_token','3b31da59145d6e870cf375f5359cfa773e57d46b710bfb802beef83c220cd3e0','[\"*\"]','2026-11-20 20:12:15',NULL,'2026-11-20 20:11:37','2026-11-20 20:12:15'),(144,'App\\Models\\User',2,'auth_token','0be746dffd15350dfba3adbd60ac9c728a4c8b8568297f7e2f47c55a5d83be69','[\"*\"]','2026-11-20 20:15:45',NULL,'2026-11-20 20:15:44','2026-11-20 20:15:45'),(145,'App\\Models\\User',2,'auth_token','a5071d797051b21e09c0bb83d011273fe8d2e4fc267cc8476412540ac08d8565','[\"*\"]','2026-11-20 20:23:25',NULL,'2026-11-20 20:23:11','2026-11-20 20:23:25'),(146,'App\\Models\\User',2,'auth_token','0a01a53e098239a5cfad2b2f5c8edc48eac5ad5fff93e2b7604ecbd223fd7691','[\"*\"]','2026-11-20 20:27:07',NULL,'2026-11-20 20:26:58','2026-11-20 20:27:07'),(147,'App\\Models\\User',2,'auth_token','06f1d88deb1411b653a020b91ced1e3e987f02086c54cde38efd4765a1f91309','[\"*\"]','2026-11-20 20:28:27',NULL,'2026-11-20 20:28:10','2026-11-20 20:28:27'),(148,'App\\Models\\User',2,'auth_token','42ed964a131cf905b760c4f2c454a64cfe73445b9757973a74aa03e46a320678','[\"*\"]','2026-11-20 20:35:24',NULL,'2026-11-20 20:30:31','2026-11-20 20:35:24'),(149,'App\\Models\\User',2,'auth_token','a85b7d46cf7537de6f0f67c4a96c70104641e60e8a5b3bca81e025e37a98fbfc','[\"*\"]','2026-11-20 20:43:28',NULL,'2026-11-20 20:43:17','2026-11-20 20:43:28'),(150,'App\\Models\\User',2,'auth_token','7bafead9c883b1f0483f3ad074d3cf4ca910b90b8ff58bdabb49890a08511d70','[\"*\"]','2026-11-20 20:46:27',NULL,'2026-11-20 20:46:17','2026-11-20 20:46:27'),(151,'App\\Models\\User',2,'auth_token','13827568f1f45de9a23b9e4672f2045a4d6a5a1a4c82069f8476099cba0eb111','[\"*\"]','2026-11-20 20:49:38',NULL,'2026-11-20 20:49:23','2026-11-20 20:49:38');
/*!40000 ALTER TABLE `personal_access_tokens` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `platform_settings`
--

DROP TABLE IF EXISTS `platform_settings`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `platform_settings` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `key` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `value` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `updated_by` bigint unsigned DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `platform_settings_key_unique` (`key`),
  KEY `platform_settings_updated_by_foreign` (`updated_by`),
  CONSTRAINT `platform_settings_updated_by_foreign` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `platform_settings`
--

LOCK TABLES `platform_settings` WRITE;
/*!40000 ALTER TABLE `platform_settings` DISABLE KEYS */;
INSERT INTO `platform_settings` VALUES (1,'platform_commission_percent','5.00','Persentase komisi platform dari subtotal jasa setelah diskon',NULL,'2026-11-20 04:15:36','2026-11-20 04:15:36'),(2,'rounding_mode','round','Mode pembulatan komisi (round, floor, ceil)',NULL,'2026-11-20 04:15:36','2026-11-20 04:15:36'),(3,'rounding_unit','1','Satuan pembulatan rupiah terdekat (1 atau 100)',NULL,'2026-11-20 04:15:36','2026-11-20 04:15:36'),(4,'qris_expiry_minutes','15','Durasi kedaluwarsa QRIS Midtrans dalam menit',NULL,'2026-11-20 04:15:36','2026-11-20 04:15:36'),(5,'manual_transfer_expiry_hours','24','Batas waktu pelanggan mengunggah bukti transfer manual dalam jam',NULL,'2026-11-20 04:15:36','2026-11-20 04:15:36'),(6,'min_payout_amount','50000','Batas minimum pengajuan penarikan saldo dompet teknisi',NULL,'2026-11-20 04:15:36','2026-11-20 04:15:36'),(7,'max_cash_debt_limit','200000','Batas toleransi utang komisi cash sebelum teknisi disuspend',NULL,'2026-11-20 04:15:36','2026-11-20 04:15:36'),(8,'travel_base_fee','15000','Biaya dasar kunjungan',NULL,'2026-11-20 18:25:27','2026-11-20 18:25:27'),(9,'travel_free_km','2','Jarak perjalanan gratis dalam kilometer',NULL,'2026-11-20 18:25:27','2026-11-20 18:25:27'),(10,'travel_rate_per_km','0','Tarif per kilometer setelah jarak gratis',NULL,'2026-11-20 18:25:27','2026-11-20 18:25:27'),(11,'travel_rounding_mode','ceil','Aturan pembulatan jarak (ceil, round, floor)',NULL,'2026-11-20 18:25:27','2026-11-20 18:25:27'),(12,'travel_rounding_unit_km','1','Satuan pembulatan jarak dalam kilometer',NULL,'2026-11-20 18:25:27','2026-11-20 18:25:27');
/*!40000 ALTER TABLE `platform_settings` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `promo_usages`
--

DROP TABLE IF EXISTS `promo_usages`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `promo_usages` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `promo_id` bigint unsigned NOT NULL,
  `user_id` bigint unsigned NOT NULL,
  `order_id` bigint unsigned NOT NULL,
  `discount_applied` bigint unsigned NOT NULL,
  `status` enum('reserved','used','released') COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'reserved',
  `reserved_at` datetime NOT NULL,
  `used_at` datetime DEFAULT NULL,
  `released_at` datetime DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `promo_usages_order_id_unique` (`order_id`),
  KEY `promo_usages_user_id_foreign` (`user_id`),
  KEY `promo_usages_promo_id_user_id_status_index` (`promo_id`,`user_id`,`status`),
  CONSTRAINT `promo_usages_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  CONSTRAINT `promo_usages_promo_id_foreign` FOREIGN KEY (`promo_id`) REFERENCES `promos` (`id`) ON DELETE RESTRICT,
  CONSTRAINT `promo_usages_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `promo_usages`
--

LOCK TABLES `promo_usages` WRITE;
/*!40000 ALTER TABLE `promo_usages` DISABLE KEYS */;
/*!40000 ALTER TABLE `promo_usages` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `promos`
--

DROP TABLE IF EXISTS `promos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `promos` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `code` varchar(30) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `type` enum('percentage','fixed') COLLATE utf8mb4_unicode_ci NOT NULL,
  `discount_amount` bigint unsigned NOT NULL,
  `max_discount` bigint unsigned DEFAULT NULL,
  `min_order_amount` bigint unsigned NOT NULL DEFAULT '0',
  `start_date` datetime NOT NULL,
  `end_date` datetime NOT NULL,
  `total_quota` int unsigned NOT NULL DEFAULT '0',
  `quota_per_user` int unsigned NOT NULL DEFAULT '1',
  `applicable_payment_methods` json DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `promos_code_unique` (`code`),
  KEY `promos_code_is_active_index` (`code`,`is_active`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `promos`
--

LOCK TABLES `promos` WRITE;
/*!40000 ALTER TABLE `promos` DISABLE KEYS */;
INSERT INTO `promos` VALUES (1,'HEMAT20','Diskon 20% Servis Kompor','Potongan 20% maksimal Rp 30.000 untuk semua layanan servis kompor.','percentage',20,30000,50000,'2026-11-18 19:44:22','2026-12-20 19:44:22',100,2,NULL,1,'2026-11-20 12:44:22','2026-11-20 12:44:22'),(2,'BERSIH30','Voucher Kompor Bersih 30K','Potongan langsung Rp 30.000 minimal order Rp 75.000.','fixed',30000,NULL,75000,'2026-11-15 19:44:22','2027-01-19 19:44:22',50,1,NULL,1,'2026-11-20 12:44:22','2026-11-20 12:44:22');
/*!40000 ALTER TABLE `promos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `reviews`
--

DROP TABLE IF EXISTS `reviews`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `reviews` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `order_id` bigint unsigned NOT NULL,
  `customer_id` bigint unsigned NOT NULL,
  `technician_id` bigint unsigned NOT NULL,
  `rating` tinyint unsigned NOT NULL,
  `comment` text COLLATE utf8mb4_unicode_ci,
  `photos` json DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `reviews_order_id_unique` (`order_id`),
  KEY `reviews_customer_id_foreign` (`customer_id`),
  KEY `reviews_technician_id_foreign` (`technician_id`),
  CONSTRAINT `reviews_customer_id_foreign` FOREIGN KEY (`customer_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `reviews_order_id_foreign` FOREIGN KEY (`order_id`) REFERENCES `orders` (`id`) ON DELETE CASCADE,
  CONSTRAINT `reviews_technician_id_foreign` FOREIGN KEY (`technician_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `reviews`
--

LOCK TABLES `reviews` WRITE;
/*!40000 ALTER TABLE `reviews` DISABLE KEYS */;
INSERT INTO `reviews` VALUES (1,1,4,2,5,'Pelayanan Pak Agus sangat memuaskan! Kompor tanam Modena saya yang tadinya apinya merah sekarang biru bersih kembali. Datang tepat waktu dan sopan.',NULL,'2026-10-19 05:24:56','2026-10-19 05:24:56');
/*!40000 ALTER TABLE `reviews` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `service_categories`
--

DROP TABLE IF EXISTS `service_categories`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `service_categories` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `icon` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `sort_order` int unsigned NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `service_categories_slug_unique` (`slug`),
  KEY `service_categories_is_active_index` (`is_active`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `service_categories`
--

LOCK TABLES `service_categories` WRITE;
/*!40000 ALTER TABLE `service_categories` DISABLE KEYS */;
INSERT INTO `service_categories` VALUES (1,'Uji Gagal T09','kompor-gas-standar','Perbaikan dan perawatan kompor gas portabel atau meja (Rinnai, Quantum, Miyako, dll)','flame',1,1,'2026-10-19 05:24:55','2026-10-19 05:24:55'),(2,'Kompor Tanam (Built-in Hob)','kompor-tanam-builtin-hob','Servis kompor gas tanam premium (Modena, Electrolux, Ariston, Bosch, Teka)','layout-grid',1,2,'2026-10-19 05:24:55','2026-10-19 05:24:55'),(3,'Freestanding Cooker (Kompor + Oven Gas)','freestanding-cooker','Perawatan kompor berdiri dengan oven terintegrasi untuk dapur rumah & resto.','server',1,3,'2026-10-19 05:24:55','2026-10-19 05:24:55');
/*!40000 ALTER TABLE `service_categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `service_items`
--

DROP TABLE IF EXISTS `service_items`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `service_items` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `service_category_id` bigint unsigned NOT NULL,
  `name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `slug` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `image_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `estimated_minutes` int unsigned NOT NULL DEFAULT '60',
  `base_price` decimal(12,2) NOT NULL DEFAULT '0.00',
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `deleted_at` timestamp NULL DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `service_items_slug_unique` (`slug`),
  KEY `service_items_service_category_id_foreign` (`service_category_id`),
  KEY `service_items_is_active_index` (`is_active`),
  CONSTRAINT `service_items_service_category_id_foreign` FOREIGN KEY (`service_category_id`) REFERENCES `service_categories` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `service_items`
--

LOCK TABLES `service_items` WRITE;
/*!40000 ALTER TABLE `service_items` DISABLE KEYS */;
INSERT INTO `service_items` VALUES (2,1,'Ganti Pemantik Elektrik / Mekanik','ganti-pemantik-mekanik','Penggantian modul pemantik atau knob mekanik yang patah/macet.',NULL,60,95000.00,1,NULL,'2026-10-19 05:24:55','2026-10-19 05:24:55'),(3,2,'Servis Kompor Tanam (Api Merah / Mati)','servis-kompor-tanam-api-merah','Pembersihan saluran udara, kalibrasi thermocouple pengaman gas, perbaikan burner api.',NULL,75,135000.00,1,NULL,'2026-10-19 05:24:55','2026-10-19 05:24:55'),(4,2,'Perbaikan Kebocoran Gas & Pipa Tanam','perbaikan-kebocoran-gas-kompor-tanam','Pemeriksaan kebocoran dengan gas detector, penggantian seal gasket tahan panas, pengencangan clamp.',NULL,90,175000.00,1,NULL,'2026-10-19 05:24:55','2026-10-19 05:24:55'),(5,3,'Servis Total Tungku & Oven Gas','servis-total-tungku-oven-gas','Servis api oven atas-bawah, pembersihan burner 4-5 tungku, cek sirkulasi pengapian.',NULL,120,250000.00,1,NULL,'2026-10-19 05:24:55','2026-10-19 05:24:55');
/*!40000 ALTER TABLE `service_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sessions`
--

DROP TABLE IF EXISTS `sessions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sessions` (
  `id` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `user_id` bigint unsigned DEFAULT NULL,
  `ip_address` varchar(45) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `user_agent` text COLLATE utf8mb4_unicode_ci,
  `payload` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `last_activity` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `sessions_user_id_index` (`user_id`),
  KEY `sessions_last_activity_index` (`last_activity`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sessions`
--

LOCK TABLES `sessions` WRITE;
/*!40000 ALTER TABLE `sessions` DISABLE KEYS */;
INSERT INTO `sessions` VALUES ('mG0XSzoLtVRz4oh62faf5GSlYUUitaf2HBNNmAjS',1,'127.0.0.1','Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/157.0.0.0 Safari/537.36','eyJfdG9rZW4iOiJPZGFyVXhvY05WN2loZ2RsSUwwbE13Q0VPVFJDMHBQdUZMelp0NHhUIiwiX3ByZXZpb3VzIjp7InVybCI6Imh0dHA6XC9cLzEyNy4wLjAuMTo4MDAwXC9hZG1pblwvc2VydmljZXMiLCJyb3V0ZSI6ImFkbWluLnNlcnZpY2VzIn0sIl9mbGFzaCI6eyJvbGQiOltdLCJuZXciOltdfSwibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiOjEsInBhc3N3b3JkX2hhc2hfd2ViIjoiZmM4OTY2YzQ5ZTYwYjAwZjAwZmJkNDJlZTA4NDhjZTIyODM5MTU1OWViNjU4ZjY1MGJkZjdjNzg5MTY0MWI2OSJ9',1795203370);
/*!40000 ALTER TABLE `sessions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `technician_profiles`
--

DROP TABLE IF EXISTS `technician_profiles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `technician_profiles` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `user_id` bigint unsigned NOT NULL,
  `bio` text COLLATE utf8mb4_unicode_ci,
  `years_of_experience` int unsigned NOT NULL DEFAULT '0',
  `skills` json DEFAULT NULL,
  `ktp_number` text COLLATE utf8mb4_unicode_ci,
  `ktp_photo_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `certificate_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `application_letter_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `supporting_document_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_verified` tinyint(1) NOT NULL DEFAULT '0',
  `status` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'pending',
  `rejection_reason` text COLLATE utf8mb4_unicode_ci,
  `verified_at` timestamp NULL DEFAULT NULL,
  `verified_by` bigint unsigned DEFAULT NULL,
  `is_available` tinyint(1) NOT NULL DEFAULT '1',
  `current_latitude` decimal(10,7) DEFAULT NULL,
  `current_longitude` decimal(10,7) DEFAULT NULL,
  `last_location_updated_at` timestamp NULL DEFAULT NULL,
  `rating_avg` decimal(3,2) NOT NULL DEFAULT '0.00',
  `reviews_count` int unsigned NOT NULL DEFAULT '0',
  `jobs_completed_count` int unsigned NOT NULL DEFAULT '0',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `technician_profiles_user_id_unique` (`user_id`),
  KEY `technician_profiles_verified_by_foreign` (`verified_by`),
  KEY `technician_profiles_is_verified_index` (`is_verified`),
  KEY `technician_profiles_is_available_index` (`is_available`),
  CONSTRAINT `technician_profiles_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE,
  CONSTRAINT `technician_profiles_verified_by_foreign` FOREIGN KEY (`verified_by`) REFERENCES `users` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `technician_profiles`
--

LOCK TABLES `technician_profiles` WRITE;
/*!40000 ALTER TABLE `technician_profiles` DISABLE KEYS */;
INSERT INTO `technician_profiles` VALUES (1,2,'Spesialis kompor gas tanam Modena, Rinnai, dan Electrolux. Berpengalaman lebih dari 8 tahun.',8,'[\"Kompor Gas Tanam\", \"Freestanding Cooker\", \"Ganti Pemantik\", \"Uji Kebocoran Gas\"]','eyJpdiI6IlQrY3hZMjlsdlh2Q0E4NGJmU1Nib3c9PSIsInZhbHVlIjoiMVBOQ0tKMk9tRGIwemluSnFVZ0V6YlRSVTYvRVR0djZ5bWd6VnFWb3hVST0iLCJtYWMiOiI4NzFhNzVlNTg0Mjc1YzBmYzY0ZDRkYTM5YmRiNTgzYzFjMzVmNTk4Yjg5N2FlOWViODQ1NmMwYmJjZmI1ZTU1IiwidGFnIjoiIn0=',NULL,NULL,NULL,NULL,1,'approved',NULL,'2026-10-19 05:24:55',1,1,1.1083144,104.0580939,'2026-11-20 20:49:38',4.90,48,57,'2026-10-19 05:24:55','2026-11-20 20:49:38'),(2,3,'Teknisi handal untuk segala merk kompor gas standar dan freestanding cooker. Cepat dan bergaransi.',5,'[\"Kompor Gas Standar\", \"Pembersihan Spuyer\", \"Freestanding Cooker\"]','eyJpdiI6IlVuL1JVQkxSVDBEV0Q0aXpxNVMzVXc9PSIsInZhbHVlIjoiN1FQdDVHZitJUEltMkt0ajlBRW1ONC93a1JHVGJqRHJxcms4NVI5ajVhND0iLCJtYWMiOiJkN2IzZTcxNzFkYjUzZGZmZmIyZmM2Njc0ZDczM2E5NjhiNDU5NzI3ZTUwNDQ2OWY0NWVjY2U5ZDIwOTA3NjY1IiwidGFnIjoiIn0=',NULL,NULL,NULL,NULL,1,'approved',NULL,'2026-10-19 05:24:56',1,1,-6.2905000,106.7972000,'2026-10-19 05:24:56',4.80,32,35,'2026-10-19 05:24:56','2026-10-19 05:24:56');
/*!40000 ALTER TABLE `technician_profiles` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `technician_services`
--

DROP TABLE IF EXISTS `technician_services`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `technician_services` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `technician_profile_id` bigint unsigned NOT NULL,
  `service_item_id` bigint unsigned NOT NULL,
  `custom_price` decimal(12,2) DEFAULT NULL,
  `is_offered` tinyint(1) NOT NULL DEFAULT '1',
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `technician_services_technician_profile_id_service_item_id_unique` (`technician_profile_id`,`service_item_id`),
  KEY `technician_services_service_item_id_foreign` (`service_item_id`),
  CONSTRAINT `technician_services_service_item_id_foreign` FOREIGN KEY (`service_item_id`) REFERENCES `service_items` (`id`) ON DELETE CASCADE,
  CONSTRAINT `technician_services_technician_profile_id_foreign` FOREIGN KEY (`technician_profile_id`) REFERENCES `technician_profiles` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `technician_services`
--

LOCK TABLES `technician_services` WRITE;
/*!40000 ALTER TABLE `technician_services` DISABLE KEYS */;
INSERT INTO `technician_services` VALUES (2,1,3,135000.00,1,'2026-10-19 05:24:55','2026-10-19 05:24:55'),(3,1,4,175000.00,1,'2026-10-19 05:24:55','2026-10-19 05:24:55'),(5,2,5,240000.00,1,'2026-10-19 05:24:56','2026-10-19 05:24:56');
/*!40000 ALTER TABLE `technician_services` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `technician_wallets`
--

DROP TABLE IF EXISTS `technician_wallets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `technician_wallets` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `technician_id` bigint unsigned NOT NULL,
  `balance` bigint NOT NULL DEFAULT '0',
  `pending_balance` bigint unsigned NOT NULL DEFAULT '0',
  `bank_name` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bank_account_number` varchar(50) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `bank_account_holder` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `technician_wallets_technician_id_unique` (`technician_id`),
  CONSTRAINT `technician_wallets_technician_id_foreign` FOREIGN KEY (`technician_id`) REFERENCES `users` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `technician_wallets`
--

LOCK TABLES `technician_wallets` WRITE;
/*!40000 ALTER TABLE `technician_wallets` DISABLE KEYS */;
INSERT INTO `technician_wallets` VALUES (1,2,250000,85000,'BCA','804035951248','Agus Priyanto','2026-11-20 12:44:22','2026-11-20 12:44:22'),(2,3,250000,85000,'BCA','804080706206','Bambang Sugiarto','2026-11-20 12:44:22','2026-11-20 12:44:22');
/*!40000 ALTER TABLE `technician_wallets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `uji_x`
--

DROP TABLE IF EXISTS `uji_x`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `uji_x` (
  `id` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `uji_x`
--

LOCK TABLES `uji_x` WRITE;
/*!40000 ALTER TABLE `uji_x` DISABLE KEYS */;
/*!40000 ALTER TABLE `uji_x` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role` varchar(20) COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'customer',
  `avatar_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `address` text COLLATE utf8mb4_unicode_ci,
  `is_active` tinyint(1) NOT NULL DEFAULT '1',
  `is_suspended_from_orders` tinyint(1) NOT NULL DEFAULT '0',
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `remember_token` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `users_email_unique` (`email`),
  UNIQUE KEY `users_phone_unique` (`phone`),
  KEY `users_role_index` (`role`),
  KEY `users_is_suspended_from_orders_index` (`is_suspended_from_orders`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Admin KlikKompor','rafiifsecond@gmail.com','081100000001','admin',NULL,NULL,1,0,NULL,'$2y$12$djBnQai//qM43L6UJDnNFuQtgnrL6oKigTSErdpWbLtyKFD0uf3wu',NULL,'2026-10-19 05:24:55','2026-10-26 04:12:13'),(2,'Agus Priyanto','agus.teknisi@klikkompor.com','081234567890','technician',NULL,'Jl. Tebet Timur Dalam No. 14, Jakarta Selatan',1,0,NULL,'$2y$12$2hzZAnIEIQ71fjnN9ojYBOM6v2ZiFNemekGibHAYX2eQwb8IoOm9G',NULL,'2026-10-19 05:24:55','2026-10-19 05:24:55'),(3,'Bambang Sugiarto','bambang.teknisi@klikkompor.com','081398765432','technician',NULL,'Jl. Fatmawati Raya No. 45, Jakarta Selatan',1,0,NULL,'$2y$12$AiK7OJgZg2pEmHeijYExj.hMoVCrGcQSfKKPBHf14AKUl0lsQDGw.',NULL,'2026-10-19 05:24:56','2026-10-19 05:24:56'),(4,'Dewi Lestari','dewi@example.com','087812345678','customer',NULL,'Apartemen Kalibata City Tower Kemuning Lt. 8, Jakarta Selatan',1,0,NULL,'$2y$12$eqpUoexB8FtfI0Az2wiy6O1l4Y2/JS7dbpvCyqcgBi9VFjcjsqaDy',NULL,'2026-10-19 05:24:56','2026-10-19 05:24:56'),(5,'Rian Hidayat','rian@example.com','085799887766','customer',NULL,'Jl. Kemang Timur No. 21, Jakarta Selatan',1,0,NULL,'$2y$12$inyhyR32YmxxC6BxwEII6uA0KD/oyeUZu5I7eJXoBxa3/KpULi77C',NULL,'2026-10-19 05:24:56','2026-10-19 05:24:56');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `v_audit_event_summary`
--

DROP TABLE IF EXISTS `v_audit_event_summary`;
/*!50001 DROP VIEW IF EXISTS `v_audit_event_summary`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_audit_event_summary` AS SELECT 
 1 AS `id`,
 1 AS `actor_id`,
 1 AS `actor_role`,
 1 AS `event_name`,
 1 AS `entity_type`,
 1 AS `entity_id`,
 1 AS `platform`,
 1 AS `status`,
 1 AS `created_at`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_payment_operational`
--

DROP TABLE IF EXISTS `v_payment_operational`;
/*!50001 DROP VIEW IF EXISTS `v_payment_operational`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_payment_operational` AS SELECT 
 1 AS `id`,
 1 AS `order_id`,
 1 AS `customer_id`,
 1 AS `payment_number`,
 1 AS `payment_method`,
 1 AS `amount`,
 1 AS `payment_status`,
 1 AS `paid_at`,
 1 AS `created_at`,
 1 AS `updated_at`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_service_catalog_public`
--

DROP TABLE IF EXISTS `v_service_catalog_public`;
/*!50001 DROP VIEW IF EXISTS `v_service_catalog_public`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_service_catalog_public` AS SELECT 
 1 AS `id`,
 1 AS `service_category_id`,
 1 AS `name`,
 1 AS `slug`,
 1 AS `description`,
 1 AS `estimated_minutes`,
 1 AS `base_price`,
 1 AS `is_active`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `v_technician_public`
--

DROP TABLE IF EXISTS `v_technician_public`;
/*!50001 DROP VIEW IF EXISTS `v_technician_public`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_technician_public` AS SELECT 
 1 AS `id`,
 1 AS `name`,
 1 AS `avatar_url`,
 1 AS `bio`,
 1 AS `years_of_experience`,
 1 AS `is_verified`,
 1 AS `is_available`,
 1 AS `rating_avg`,
 1 AS `reviews_count`,
 1 AS `jobs_completed_count`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `wallet_transactions`
--

DROP TABLE IF EXISTS `wallet_transactions`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `wallet_transactions` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `wallet_id` bigint unsigned NOT NULL,
  `transaction_number` varchar(60) COLLATE utf8mb4_unicode_ci NOT NULL,
  `type` enum('credit','debit') COLLATE utf8mb4_unicode_ci NOT NULL,
  `amount` bigint unsigned NOT NULL,
  `balance_before` bigint NOT NULL,
  `balance_after` bigint NOT NULL,
  `reference_type` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `reference_id` bigint unsigned DEFAULT NULL,
  `description` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `wallet_transactions_transaction_number_unique` (`transaction_number`),
  KEY `wallet_transactions_wallet_id_created_at_index` (`wallet_id`,`created_at`),
  CONSTRAINT `wallet_transactions_wallet_id_foreign` FOREIGN KEY (`wallet_id`) REFERENCES `technician_wallets` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wallet_transactions`
--

LOCK TABLES `wallet_transactions` WRITE;
/*!40000 ALTER TABLE `wallet_transactions` DISABLE KEYS */;
INSERT INTO `wallet_transactions` VALUES (1,1,'WTX-20261120-1FF6438C','credit',250000,0,250000,'order_settlement',1,'Pendapatan jasa servis kompor sebelumnya','2026-11-18 12:44:22'),(2,2,'WTX-20261120-4FB0DC8B','credit',250000,0,250000,'order_settlement',1,'Pendapatan jasa servis kompor sebelumnya','2026-11-18 12:44:22');
/*!40000 ALTER TABLE `wallet_transactions` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `webhook_events`
--

DROP TABLE IF EXISTS `webhook_events`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `webhook_events` (
  `id` bigint unsigned NOT NULL AUTO_INCREMENT,
  `payment_id` bigint unsigned DEFAULT NULL,
  `gateway_order_id` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `gateway_transaction_id` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `transaction_status` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `payload` json NOT NULL,
  `processed_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uq_webhook_tx_status` (`gateway_transaction_id`,`transaction_status`),
  KEY `webhook_events_payment_id_foreign` (`payment_id`),
  CONSTRAINT `webhook_events_payment_id_foreign` FOREIGN KEY (`payment_id`) REFERENCES `payments` (`id`) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `webhook_events`
--

LOCK TABLES `webhook_events` WRITE;
/*!40000 ALTER TABLE `webhook_events` DISABLE KEYS */;
/*!40000 ALTER TABLE `webhook_events` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'klikkompor_db'
--

--
-- Dumping routines for database 'klikkompor_db'
--

--
-- Final view structure for view `v_audit_event_summary`
--

/*!50001 DROP VIEW IF EXISTS `v_audit_event_summary`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_unicode_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_audit_event_summary` AS select `activity_logs`.`id` AS `id`,`activity_logs`.`actor_id` AS `actor_id`,`activity_logs`.`actor_role` AS `actor_role`,`activity_logs`.`event_name` AS `event_name`,`activity_logs`.`entity_type` AS `entity_type`,`activity_logs`.`entity_id` AS `entity_id`,`activity_logs`.`platform` AS `platform`,`activity_logs`.`status` AS `status`,`activity_logs`.`created_at` AS `created_at` from `activity_logs` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_payment_operational`
--

/*!50001 DROP VIEW IF EXISTS `v_payment_operational`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_unicode_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_payment_operational` AS select `p`.`id` AS `id`,`p`.`order_id` AS `order_id`,`p`.`customer_id` AS `customer_id`,`p`.`payment_number` AS `payment_number`,`p`.`payment_method` AS `payment_method`,`p`.`amount` AS `amount`,`p`.`payment_status` AS `payment_status`,`p`.`paid_at` AS `paid_at`,`p`.`created_at` AS `created_at`,`p`.`updated_at` AS `updated_at` from `payments` `p` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_service_catalog_public`
--

/*!50001 DROP VIEW IF EXISTS `v_service_catalog_public`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_unicode_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_service_catalog_public` AS select `si`.`id` AS `id`,`si`.`service_category_id` AS `service_category_id`,`si`.`name` AS `name`,`si`.`slug` AS `slug`,`si`.`description` AS `description`,`si`.`estimated_minutes` AS `estimated_minutes`,`si`.`base_price` AS `base_price`,`si`.`is_active` AS `is_active` from `service_items` `si` where (`si`.`is_active` = 1) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `v_technician_public`
--

/*!50001 DROP VIEW IF EXISTS `v_technician_public`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_unicode_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_technician_public` AS select `u`.`id` AS `id`,`u`.`name` AS `name`,`u`.`avatar_url` AS `avatar_url`,`tp`.`bio` AS `bio`,`tp`.`years_of_experience` AS `years_of_experience`,`tp`.`is_verified` AS `is_verified`,`tp`.`is_available` AS `is_available`,`tp`.`rating_avg` AS `rating_avg`,`tp`.`reviews_count` AS `reviews_count`,`tp`.`jobs_completed_count` AS `jobs_completed_count` from (`users` `u` join `technician_profiles` `tp` on((`tp`.`user_id` = `u`.`id`))) where ((`u`.`role` = 'technician') and (`u`.`is_active` = 1)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-26 18:21:43
