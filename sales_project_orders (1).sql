-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: sales_project
-- ------------------------------------------------------
-- Server version	8.0.45

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `orders (1)`
--

DROP TABLE IF EXISTS `orders (1)`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `orders (1)` (
  `order_id` int DEFAULT NULL,
  `order_date` text,
  `customer_id` int DEFAULT NULL,
  `product_id` int DEFAULT NULL,
  `quantity` int DEFAULT NULL,
  `discount` double DEFAULT NULL,
  `sales_channel` text,
  `last_updated` text
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orders (1)`
--

LOCK TABLES `orders (1)` WRITE;
/*!40000 ALTER TABLE `orders (1)` DISABLE KEYS */;
INSERT INTO `orders (1)` VALUES (15,'2024-01-03',7,6,3,0,'online','2026-03-30 11:52:48.596933'),(12,'2024-01-23',4,4,2,0.1,'online','2026-03-30 11:52:48.596946'),(6,'2024-01-04',9,10,4,0.1,'online','2026-03-30 11:52:48.596952'),(7,'2024-01-07',4,8,4,0.1,'store','2026-03-30 11:52:48.596957'),(4,'2024-01-15',7,4,5,0,'online','2026-03-30 11:52:48.596979'),(5,'2024-01-09',5,3,1,0,'online','2026-03-30 11:52:48.596991'),(6,'2024-01-01',7,4,1,0.1,'online','2026-03-30 11:52:48.596996'),(8,'2024-01-01',10,4,3,0,'online','2026-03-30 11:52:48.597001'),(14,'2024-01-29',10,10,2,0,'online','2026-03-30 11:52:48.597006'),(15,'2024-01-08',5,8,4,0,'online','2026-03-30 11:52:48.597033'),(13,'2024-01-07',3,2,3,0.1,'online','2026-03-30 11:52:48.597043');
/*!40000 ALTER TABLE `orders (1)` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-04-25 10:59:51
