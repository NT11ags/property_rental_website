-- MySQL dump 10.13  Distrib 9.5.0, for Win64 (x86_64)
--
-- Host: localhost    Database: property_website
-- ------------------------------------------------------
-- Server version	9.5.0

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
SET @MYSQLDUMP_TEMP_LOG_BIN = @@SESSION.SQL_LOG_BIN;
SET @@SESSION.SQL_LOG_BIN= 0;

--
-- GTID state at the beginning of the backup 
--

SET @@GLOBAL.GTID_PURGED=/*!80000 '+'*/ 'efc0ec04-c865-11f0-851d-c8348e4a18ae:1-71';

--
-- Table structure for table `property`
--

DROP TABLE IF EXISTS `property`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `property` (
  `id` int NOT NULL AUTO_INCREMENT,
  `address` text,
  `description` text,
  `bedrooms` int DEFAULT NULL,
  `photos` text,
  `EPC_certificate` text,
  `gas_safety_certificate` text,
  `property_type` char(10) DEFAULT NULL,
  `location` char(15) DEFAULT NULL,
  `rent` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `property`
--

LOCK TABLES `property` WRITE;
/*!40000 ALTER TABLE `property` DISABLE KEYS */;
INSERT INTO `property` VALUES (1,'48 Moor Lane, Lacente','Period terraced house.',4,'property_01.jpeg','example_EPC_certificate.jpg','example_gas_safety_certificate.png','House','Lacente',3000),(2,'The Oaks, 2 Meadow Close, Lacente','Spacious countryside mansion.',8,'property_02.jpeg','example_EPC_certificate.jpg','example_gas_safety_certificate.png','Mansion','Lacente',10000),(3,'8 River View, Lacente','Rustic and charming countryside cottage.',1,'property_03.jpeg','example_EPC_certificate.jpg','example_gas_safety_certificate.png','Cottage','Lacente',1000),(4,'The Field, 22 Oak Street, Rarehaven','Countryside teepee.',1,'property_04.jpeg','example_EPC_certificate.jpg','example_gas_safety_certificate.png','Other','Rarehaven',1500),(5,'10 Elm Road, Rarehaven','Modern suburban home.',6,'property_05.jpeg','example_EPC_certificate.jpg','example_gas_safety_certificate.png','House','Rarehaven',5000),(6,'5 Hill Lane, Fristi','Compact city apartment with on-site gym and concierge.',1,'property_06.jpeg','example_EPC_certificate.jpg','example_gas_safety_certificate.png','Apartment','Fristi',900),(7,'77 King Street, Fristi','Central luxury flat.',2,'property_07.jpeg','example_EPC_certificate.jpg','example_gas_safety_certificate.png','Flat','Fristi',2200),(8,'14 Green Way, Mere','Family-friendly home.',12,'property_08.jpeg','example_EPC_certificate.jpg','example_gas_safety_certificate.png','House','Mere',6500),(9,'The Field, Lake View, Mere','Tiny house with scenic views.',1,'property_09.jpeg','example_EPC_certificate.jpg','example_gas_safety_certificate.png','Other','Mere',1700),(10,'33 Meadow Court, Mere','Modern build in residential area.',3,'property_10.jpeg','example_EPC_certificate.jpg','example_gas_safety_certificate.png','House','Mere',5000);
/*!40000 ALTER TABLE `property` ENABLE KEYS */;
UNLOCK TABLES;
SET @@SESSION.SQL_LOG_BIN = @MYSQLDUMP_TEMP_LOG_BIN;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-05-19 22:32:38
