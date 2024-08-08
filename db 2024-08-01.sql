CREATE DATABASE  IF NOT EXISTS `lottery_new` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `lottery_new`;
-- MySQL dump 10.13  Distrib 8.0.34, for Win64 (x86_64)
--
-- Host: localhost    Database: lottery_new
-- ------------------------------------------------------
-- Server version	8.2.0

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
-- Table structure for table `day_codes`
--

DROP TABLE IF EXISTS `day_codes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `day_codes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `int_game_code` varchar(10) DEFAULT NULL,
  `day` varchar(10) DEFAULT NULL,
  `day_sinhala` varchar(20) DEFAULT NULL,
  `day_code` varchar(10) DEFAULT NULL,
  `day_index` varchar(10) DEFAULT NULL,
  `next_day` varchar(10) DEFAULT NULL,
  `next_day_sinhala` varchar(20) DEFAULT NULL,
  `day_color` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `day_codes`
--

LOCK TABLES `day_codes` WRITE;
/*!40000 ALTER TABLE `day_codes` DISABLE KEYS */;
INSERT INTO `day_codes` VALUES (1,'LW','Tuesday','à¶…à¶Ÿà·„à¶»à·”à·€à·à¶¯à·','LWT','40','Wednesday','à¶¶à¶¯à·à¶¯à·','Red'),(2,'LW','Wednesday','à¶¶à¶¯à·à¶¯à·','LWW','41','Thursday','à¶¶à·Šâ€à¶»à·„à·ƒà·Šà¶´à¶­à·’à¶±à·Šà¶¯à·','Green'),(3,'LW','Thursday','à¶¶à·Šâ€à¶»à·„à·ƒà·Šà¶´à¶­à·’à¶±à·Šà¶¯à·','LTH','42','Friday','à·ƒà·’à¶šà·”à¶»à·à¶¯à·','Brown'),(4,'LW','Friday','à·ƒà·’à¶šà·”à¶»à·à¶¯à·','LWF','50','Saturday','à·ƒà·™à¶±à·ƒà·”à¶»à·à¶¯à·','Dark Blue'),(5,'LW','Saturday','à·ƒà·™à¶±à·ƒà·”à¶»à·à¶¯à·','LSA','44','Sunday','à¶‰à¶»à·’à¶¯à·','Light Blue'),(6,'LW','Sunday','à¶‰à¶»à·’à¶¯à·','LWS','04','Monday','à·ƒà¶³à·”à¶¯à·','Purple'),(7,'LW','Monday','à·ƒà¶³à·”à¶¯à·','LMO','43','Tuesday','à¶…à¶Ÿà·„à¶»à·”à·€à·à¶¯à·','Yellow'),(8,'KP','Sunday','à¶‰à¶»à·’à¶¯à·','KPS','06','Monday','à·ƒà¶³à·”à¶¯à·','Yellow'),(9,'KP','Monday','à·ƒà¶³à·”à¶¯à·','KPM','46','Tuesday','à¶…à¶Ÿà·„à¶»à·”à·€à·à¶¯à·','Green'),(10,'KP','Tuesday','à¶…à¶Ÿà·„à¶»à·”à·€à·à¶¯à·','KPT','08','Wednesday','à¶¶à¶¯à·à¶¯à·','Light Pink'),(11,'KP','Wednesday','à¶¶à¶¯à·à¶¯à·','KPW','47','Thursday','à¶¶à·Šâ€à¶»à·„à·ƒà·Šà¶´à¶­à·’à¶±à·Šà¶¯à·','Light Blue'),(12,'KP','Thursday','à¶¶à·Šâ€à¶»à·„à·ƒà·Šà¶´à¶­à·’à¶±à·Šà¶¯à·','KTH','48','Friday','à·ƒà·’à¶šà·”à¶»à·à¶¯à·','Orange'),(13,'KP','Friday','à·ƒà·’à¶šà·”à¶»à·à¶¯à·','KPF','09','Saturday','à·ƒà·™à¶±à·ƒà·”à¶»à·à¶¯à·','Light Brown'),(14,'KP','Saturday','à·ƒà·™à¶±à·ƒà·”à¶»à·à¶¯à·','KSA','49','Sunday','à¶‰à¶»à·’à¶¯à·','Red');
/*!40000 ALTER TABLE `day_codes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `districts`
--

DROP TABLE IF EXISTS `districts`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `districts` (
  `id` int NOT NULL AUTO_INCREMENT,
  `dist_code` varchar(2) DEFAULT NULL,
  `district` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `districts`
--

LOCK TABLES `districts` WRITE;
/*!40000 ALTER TABLE `districts` DISABLE KEYS */;
INSERT INTO `districts` VALUES (1,'01','COLOMBO'),(2,'02','KALUTARA'),(3,'03','KANDY'),(4,'04','MATALE'),(5,'05','NUWARA ELIYA'),(6,'06','GALLE'),(7,'07','MATARA'),(8,'08','HAMBANTOTA'),(9,'09','JAFFNA'),(10,'10','MANNAR'),(11,'11','VAVUNIA'),(12,'12','BATTICALOA'),(13,'13','AMPARA'),(14,'14','TRINCOMALEE'),(15,'15','KURUNEGALA'),(16,'16','PUTTALAM'),(17,'17','ANURADHAPURA'),(18,'18','POLONNARUWA'),(19,'19','BADULLA'),(20,'20','MONARAGALA'),(21,'21','RATNAPURA'),(22,'22','KEGALLE'),(23,'23','GAMPAHA'),(24,'24','KILINOCHCHI');
/*!40000 ALTER TABLE `districts` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `draw_prizes`
--

DROP TABLE IF EXISTS `draw_prizes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `draw_prizes` (
  `id` int NOT NULL AUTO_INCREMENT,
  `int_game_code` varchar(10) DEFAULT NULL,
  `draw_no` varchar(45) DEFAULT NULL,
  `draw_date` date DEFAULT NULL,
  `prize_code` varchar(10) DEFAULT NULL,
  `prize_value` double DEFAULT NULL,
  `prize_description` varchar(50) DEFAULT NULL,
  `winner_count` int DEFAULT NULL,
  `print_count` int DEFAULT NULL,
  `e_count` int DEFAULT NULL,
  `main_count` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2016 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `draw_prizes`
--

LOCK TABLES `draw_prizes` WRITE;
/*!40000 ALTER TABLE `draw_prizes` DISABLE KEYS */;
/*!40000 ALTER TABLE `draw_prizes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `draws`
--

DROP TABLE IF EXISTS `draws`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `draws` (
  `id` int NOT NULL AUTO_INCREMENT,
  `int_game_code` varchar(10) DEFAULT NULL,
  `draw_no` varchar(10) DEFAULT NULL,
  `draw_date` date DEFAULT NULL,
  `draw_day` varchar(45) DEFAULT NULL,
  `draw_type` varchar(10) DEFAULT NULL,
  `no1` varchar(3) DEFAULT NULL,
  `no2` varchar(3) DEFAULT NULL,
  `no3` varchar(3) DEFAULT NULL,
  `no4` varchar(3) DEFAULT NULL,
  `no5` varchar(3) DEFAULT NULL,
  `no6` varchar(3) DEFAULT NULL,
  `super_no` varchar(45) DEFAULT NULL,
  `special_no` varchar(45) DEFAULT NULL,
  `special_winner_count` int DEFAULT NULL,
  `today_super` double DEFAULT NULL,
  `next_super` double DEFAULT NULL,
  `sold_book_range` varchar(45) DEFAULT NULL,
  `sold_books` int DEFAULT NULL,
  `sold_e_tickets` int DEFAULT NULL,
  `sold_price` double DEFAULT NULL,
  `total_sold_tickets` int DEFAULT NULL,
  `total_winners` int DEFAULT NULL,
  `total_prize` double DEFAULT NULL,
  `total_price` double DEFAULT NULL,
  `main_payout` double DEFAULT NULL,
  `special_payout` double DEFAULT NULL,
  `status` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=211 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `draws`
--

LOCK TABLES `draws` WRITE;
/*!40000 ALTER TABLE `draws` DISABLE KEYS */;
INSERT INTO `draws` VALUES (62,'KP','1701',NULL,NULL,'actual',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,536301297.8,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),(142,'LW','4237',NULL,NULL,'actual',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,4687919.6,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL);
/*!40000 ALTER TABLE `draws` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `file_category`
--

DROP TABLE IF EXISTS `file_category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `file_category` (
  `id` int NOT NULL AUTO_INCREMENT,
  `int_game_code` varchar(10) DEFAULT NULL,
  `type` varchar(45) DEFAULT NULL,
  `description` varchar(45) DEFAULT NULL,
  `keyword` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `file_category`
--

LOCK TABLES `file_category` WRITE;
/*!40000 ALTER TABLE `file_category` DISABLE KEYS */;
INSERT INTO `file_category` VALUES (1,'LW','ResultSheet','ResultSheet','RESULT_SHEET'),(2,'LW','PrintedTicketWinnerFile','Winner file for Printed Tickets','DLB_PRINTED_WINNER'),(3,'LW','ETicketWinnerFile','Winner File For E-Tickets','DLB_WINNER'),(4,'LW','CgiXmlFile','Data for TV Telecast','XML'),(5,'LW','PrizePayoutDistributionImageFile','Price Distribution image file For Web','PRIZE'),(6,'LW','SpecialDrawWinningImageFile','Special Draw image file For Web','SPECIAL_DRAW'),(7,'KP','ResultSheet','ResultSheet','RESULT_SHEET'),(8,'KP','PrintedTicketWinnerFile','Winner file for Printed Tickets','DLB_PRINTED_WINNER'),(9,'KP','ETicketWinnerFile','Winner File For E-Tickets','DLB_WINNER'),(10,'KP','CgiXmlFile','Data for TV Telecast','XML'),(11,'KP','PrizePayoutDistributionImageFile','Price Distribution image file For Web','PRIZE');
/*!40000 ALTER TABLE `file_category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `games`
--

DROP TABLE IF EXISTS `games`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `games` (
  `id` int unsigned NOT NULL AUTO_INCREMENT,
  `known_name` varchar(50) DEFAULT NULL,
  `known_name_sinhala` varchar(50) DEFAULT NULL,
  `int_short_code` varchar(5) DEFAULT NULL,
  `org_short_code` varchar(10) DEFAULT NULL,
  `org_index_code` varchar(10) DEFAULT NULL,
  `retail_price` decimal(4,2) DEFAULT NULL,
  `sc_status` int DEFAULT NULL,
  `sc_start` int DEFAULT NULL,
  `sc_end` int DEFAULT NULL,
  `percentage` double DEFAULT NULL,
  `base_super` double DEFAULT NULL,
  `ball_count` int DEFAULT NULL,
  `tickets_per_book` int DEFAULT NULL,
  `active_status` int DEFAULT NULL,
  `special_prize` double DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `games`
--

LOCK TABLES `games` WRITE;
/*!40000 ALTER TABLE `games` DISABLE KEYS */;
INSERT INTO `games` VALUES (1,'Lagna Wasanawa','à¶½à¶œà·Šà¶± à·€à·à·ƒà¶±à·à·€','LW','LW','0325',40.00,1,100001,231250,1,3000000,62,10,1,50000),(2,'Kapruka','à¶šà¶´à·Šà¶»à·”à¶š','KP','KP','234',40.00,1,NULL,NULL,1,150000000,75,10,1,0);
/*!40000 ALTER TABLE `games` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prizing_tiers`
--

DROP TABLE IF EXISTS `prizing_tiers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prizing_tiers` (
  `id` int NOT NULL AUTO_INCREMENT,
  `int_game_code` varchar(10) DEFAULT NULL,
  `org_prize_code` varchar(10) DEFAULT NULL,
  `org_prize_index` varchar(10) DEFAULT NULL,
  `prize_type` varchar(45) DEFAULT NULL,
  `prize_description` varchar(45) DEFAULT NULL,
  `description` varchar(45) DEFAULT NULL,
  `prize_value` double DEFAULT NULL,
  `num_count` int DEFAULT NULL,
  `letter_count` int DEFAULT NULL,
  `symbol_count` int DEFAULT NULL,
  `special_count` int DEFAULT NULL,
  `is_view` int DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=39 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prizing_tiers`
--

LOCK TABLES `prizing_tiers` WRITE;
/*!40000 ALTER TABLE `prizing_tiers` DISABLE KEYS */;
INSERT INTO `prizing_tiers` VALUES (1,'LW','1',NULL,'Cash','Jackpot','4 NOS, ZODIAC SIGN',4687919.6,4,0,1,0,1),(2,'LW','2',NULL,'Cash','Rs. 1000000.00','4 NOS',1000000,4,0,0,0,1),(3,'LW','3',NULL,'Cash','Rs. 20000.00','3 NOS, ZODIAC SIGN',20000,3,0,1,0,1),(4,'LW','4',NULL,'Cash','Rs. 2000.00','3 NOS',2000,3,0,0,0,1),(5,'LW','5',NULL,'Cash','Rs. 400.00','2 NOS, ZODIAC SIGN',400,2,0,1,0,1),(6,'LW','6',NULL,'Cash','Rs. 200.00','2 NOS',200,2,0,0,0,1),(7,'LW','7',NULL,'Cash','Rs. 120.00','1 NO, ZODIAC SIGN',120,1,0,1,0,1),(8,'LW','8',NULL,'Cash','Rs. 40.00','1 NO',40,1,0,0,0,1),(9,'LW','9',NULL,'Cash','Rs. 40.00','ZODIAC SIGN',40,0,0,1,0,1),(10,'LW','10',NULL,'Cash','Rs. 50000.00','SECOND CHANCE',50000,0,0,0,1,0),(11,'LW','11',NULL,'Cash','Rs. 50040.00','ZODIAC SIGN, SECOND CHANCE',50040,0,0,1,1,0),(12,'LW','12',NULL,'Cash','Rs. 50040.00','1 NO, SECOND CHANCE',50040,1,0,0,1,0),(13,'LW','13',NULL,'Cash','Rs. 50120.00','1 NO, ZODIAC SIGN, SECOND CHANCE',50120,1,0,1,1,0),(14,'LW','14',NULL,'Cash','Rs. 50200.00','2 NOS, SECOND CHANCE',50200,2,0,0,1,0),(15,'LW','15',NULL,'Cash','Rs. 50400.00','2 NOS, ZODIAC SIGN, SECOND CHANCE',50400,2,0,1,1,0),(16,'LW','16',NULL,'Cash','Rs. 52000.00','3 NOS, SECOND CHANCE',52000,3,0,0,1,0),(17,'LW','17',NULL,'Cash','Rs. 70000.00','3 NOS, ZODIAC SIGN, SECOND CHANCE',70000,3,0,1,1,0),(18,'LW','18',NULL,'Cash','Rs. 1050000.00','4 NOS, SECOND CHANCE',1050000,4,0,0,1,0),(19,'LW','19',NULL,'Cash','Jackpot + Second Chance','4 NOS, ZODIAC SIGN, SECOND CHANCE',3332012,4,0,1,1,0),(20,'KP','1',NULL,'Cash','Jackpot','4 NOS, ENGLISH LETTER, SUPER NO',536301297.8,4,1,0,1,1),(21,'KP','2',NULL,'Cash','Rs. 10000000.00','4 NOS, ENGLISH LETTER',10000000,4,1,0,0,1),(22,'KP','3',NULL,'Cash','Rs. 10000000.00','4 NOS, SUPER NO',10000000,4,0,0,1,1),(23,'KP','4',NULL,'Cash','Rs. 2000000.00','4 NOS',2000000,4,0,0,0,1),(24,'KP','5',NULL,'Cash','Rs. 200000.00','3 NOS, ENGLISH LETTER',200000,3,1,0,0,1),(25,'KP','6',NULL,'Cash','Rs. 4000.00','3 NOS',4000,3,0,0,0,1),(26,'KP','7',NULL,'Cash','Rs. 2000.00','2 NOS, ENGLISH LETTER',2000,2,1,0,0,1),(27,'KP','8',NULL,'Cash','Rs. 200.00','2 NOS',200,2,0,0,0,1),(28,'KP','9',NULL,'Cash','Rs. 200.00','1 NO, ENGLISH LETTER',200,1,1,0,0,1),(29,'KP','10',NULL,'Cash','Rs. 40.00','1 NO',40,1,0,0,0,1),(30,'KP','11',NULL,'Cash','Rs. 40.00','ENGLISH LETTER',40,0,1,0,0,1),(31,'KP','12',NULL,'Cash','Rs. 40.00','SUPER NO',40,0,0,0,1,1),(32,'KP','13',NULL,'Cash','Rs. 80.00','ENGLISH LETTER, SUPER NO',80,0,1,0,1,0),(33,'KP','14',NULL,'Cash','Rs. 80.00','1 NO, SUPER NO',80,1,0,0,1,0),(34,'KP','15',NULL,'Cash','Rs. 240.00','1 NO, ENGLISH LETTER, SUPER NO',240,1,1,0,1,0),(35,'KP','16',NULL,'Cash','Rs. 240.00','2 NOS, SUPER NO',240,2,0,0,1,0),(36,'KP','17',NULL,'Cash','Rs. 2040.00','2 NOS, ENGLISH LETTER, SUPER NO',2040,2,1,0,1,0),(37,'KP','18',NULL,'Cash','Rs. 4040.00','3 NOS, SUPER NO',4040,3,0,0,1,0),(38,'KP','19',NULL,'Cash','Rs. 200040.00','3 NOS, ENGLISH LETTER, SUPER NO',200040,3,1,0,1,0);
/*!40000 ALTER TABLE `prizing_tiers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user` varchar(45) DEFAULT NULL,
  `pass` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'SysUser','admin');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `winners`
--

DROP TABLE IF EXISTS `winners`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `winners` (
  `id` int NOT NULL AUTO_INCREMENT,
  `int_game_code` varchar(10) DEFAULT NULL,
  `draw_date` date DEFAULT NULL,
  `draw_no` varchar(10) DEFAULT NULL,
  `book_no` varchar(45) DEFAULT NULL,
  `ticket_no` varchar(45) DEFAULT NULL,
  `prize_tier` varchar(10) DEFAULT NULL,
  `prize_value` double DEFAULT NULL,
  `agent_code` varchar(10) DEFAULT NULL,
  `agent_name_en` varchar(255) DEFAULT NULL,
  `agent_adrs_en` varchar(255) DEFAULT NULL,
  `agent_name_sin` varchar(255) DEFAULT NULL,
  `agent_adrs_sin` varchar(255) DEFAULT NULL,
  `agent_name_sin_ttf` varchar(255) DEFAULT NULL,
  `agent_adrs_sin_ttf` varchar(255) DEFAULT NULL,
  `agent_name_tm` varchar(255) DEFAULT NULL,
  `agent_adrs_tm` varchar(255) DEFAULT NULL,
  `ticket_type` varchar(3) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7293 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `winners`
--

LOCK TABLES `winners` WRITE;
/*!40000 ALTER TABLE `winners` DISABLE KEYS */;
/*!40000 ALTER TABLE `winners` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `winning_numbers`
--

DROP TABLE IF EXISTS `winning_numbers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `winning_numbers` (
  `id` int NOT NULL AUTO_INCREMENT,
  `int_game_code` varchar(10) DEFAULT NULL,
  `type` varchar(45) DEFAULT NULL,
  `no` varchar(5) DEFAULT NULL,
  `code` varchar(45) DEFAULT NULL,
  `description` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `winning_numbers`
--

LOCK TABLES `winning_numbers` WRITE;
/*!40000 ALTER TABLE `winning_numbers` DISABLE KEYS */;
INSERT INTO `winning_numbers` VALUES (1,'LW','FirstDrawWinningNo','1','WinningNo1',NULL),(2,'LW','FirstDrawWinningNo','2','WinningNo2',NULL),(3,'LW','FirstDrawWinningNo','3','WinningNo3',NULL),(4,'LW','FirstDrawWinningNo','4','WinningNo4',NULL),(5,'LW','FirstDrawWinningNo','L','Lagna',NULL),(6,'LW','SpecialDrawWinningNo','S','S1','Special 50000'),(7,'KP','FirstDrawWinningNo','1','WinningNo1',NULL),(8,'KP','FirstDrawWinningNo','2','WinningNo2',NULL),(9,'KP','FirstDrawWinningNo','3','WinningNo3',NULL),(10,'KP','FirstDrawWinningNo','4','WinningNo4',NULL),(11,'KP','FirstDrawWinningNo','L','EnglishLetter',NULL),(12,'KP','FirstDrawWinningNo','S','SuperNumber',NULL);
/*!40000 ALTER TABLE `winning_numbers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `zodiacs`
--

DROP TABLE IF EXISTS `zodiacs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `zodiacs` (
  `id` int NOT NULL AUTO_INCREMENT,
  `int_game_code` varchar(10) DEFAULT NULL,
  `int_zodiac_code` varchar(10) DEFAULT NULL,
  `english` varchar(45) DEFAULT NULL,
  `sinhala` varchar(45) DEFAULT NULL,
  `tamil` varchar(45) DEFAULT NULL,
  `symbol` blob,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `zodiacs`
--

LOCK TABLES `zodiacs` WRITE;
/*!40000 ALTER TABLE `zodiacs` DISABLE KEYS */;
INSERT INTO `zodiacs` VALUES (1,'LW','A','ARIES','à¶¸à·šà·‚',NULL,_binary '‰PNG\r\n\Z\n\0\0\0\rIHDR\0\0\0L\0\0\0`\0\0\0·ù”f\0\0\0sRGB\0®\Î\é\0\0\0gAMA\0\0±üa\0\0\0	pHYs\0\0\Ã\0\0\Ã\Ço¨d\0\0ŠIDATx^\íš;R\äJE\Ù û`³VÀğñ\Çô¼CÌ‰H’’º\ë\'5İˆıª¤\ÊS™YR\Ã\Í\éP•`•:€U\ê\0V©X¥`•\Ú\Ø\ë\ë\ë\'ûš\n\ìıııôôôtúõ\ë\×\é\æ\æ¦h\\£\Í\Û\ÛÛ¿^×­)Àˆûûû\" 5£Ïµƒ\nŒˆZu{{ûq\í\á\á\á\ÃÖ€q×ªaÀŸŸ? DÇ\Ây@.‰ˆP\î{wwwzyyù\×\êz4\Ø\ã\ã\ã\'g9n)\ê¿ÿştŒh\\¾µºEXDI\ï\êWJk\îû\çÏŸ-öU°‹\Õ.G\Ç8J»¼RrLô²%‘¥\ß{Qh†£\Ñù(@\å4=g´/	¨¹-©»—š9ûl£Ju£ˆ!\\Ç¹\ÍR:—¢I\Ú#Úš€=8]J;Rr\Í1A\ä(-‰\Õ4\ŞÛº¶U#\İJƒ°Ø¿¤ø\Ç{-Õ²¬\ÒK1Ç¹~\ÎR50 1È˜Š\ÖR-*©t¯K•SŸ{lm\ÕÀ„c\áiRY\Ğkû)¢-\×B¢m¦ª90Ä€=\ÆùZ\Ù÷’t$z˜œR\ê1y\ÖBŒıY_	MÀŒkIKJE\ØkõP1Šx\ÖR½r1\ÒZ&ñœš€¬|\ì\Ò\ÚA?œt„°¤¸(h”„µˆ~¬©\0^›ZU\Ãa`9›8¾&[zùŒ¶&R\0X\ãyQõH50\å@Ö¢+§`\"L›‘6*Gû½/»MÀ˜uQ©”\Ób©`o¡¸’·\ÔÛ¨&`€\Êb”ƒóõcoQ÷„vÉª¼¤&`®¥[\ÌÙ,¶#$°I\ì–x\È\Ú+ı–\ÄX\Ö3¶&`®zQ¦)°z\ëh\È2Ñ»\È4#€Š³\×Sf\Ê\Z\ÖıMÀPüôpE$%[”?cˆ\Ğ\Ñ\Òqe\ï¹w30\Å\ÃHm‘§¯‹DœuÏµ¼l2Šº_L¦µU\Û|•Œ²6h3ğ(gr¿eñ\Ë\0xk\n(¾÷­\Ù.5,Š—\Ş\è/5ú–jJ	\0‘¢…%\ã:\ÑI3>¶@\ï©]ªX”Ñ³æŒ¶**FÚš­´eMCe™–ZŒ\Ä\Z‘®qˆ \0™ú[j*°,l†\ì\Ç=öÔ·¶uDe\íŒ”ªÕV»´I`{k\Ó¸\êÕ¾iÿX`:]ûqş#ñ„\Ãñ£ıRıH`z\æ]¬V?o\ß:ŒóµŠıg¿ÉŸ\Ó&À|\Ã\çm½U[û\ßBÓ\Å\è\èq¶\'¥Gj:0£«¥\ØGõ¼ô\ÔT`±X÷~z¯^ğ½š\n\Ìß´F9)üü“ö–š,şt\İ]\Ê/…=\ë\Ø4`D\Îõ¬ŒYş!cÏ´œ,ş/\Ã\èôñ‡\Ä\Ú\ï\ÑQš\Ì\èšá˜«\å\ÈÈ­Ñ´”ô½	ı*\à}÷x‰]F+\æ(G|9´j*0Ä›¾«›N¶|OFúzh\Ñt`*ÿ\å§7\âöŠ²Í€©¸‚b¤,\çj£\Î\âmù^¶90DJ)FœF\ä±H\0(\Z\í9_\êƒmõ/V»\0‹\ÂQ`”ş5\àœQYX¶ülw`Y\Ô:\"\nD”\Æ1\ç©{½‹F®Øµ«\Z\áO}‰³OJm™{ª\ZiAı\0ûÀ£÷~;\Ü\Ûr\å«ù\Ş]FA\Îõ\"¾„b®jl2¶±ß¹š\Ãs\0\ÎµÖ°\Ù\â\Ùøq)´\"0n’—oœA]œ!\Ü\â,Àp\ìƒ\Ã~\ZaK\àx–/±ôağ@§\Ï:7¡Q\Å\é¨+P¼û\\·?\Z\ÇM)\Îa¤/\Û\Ò/<ƒöŠ\çq\Ìpk\Ó`\Î,N\"öˆx­Ñ„\ÓGPÙŒ\Ò(\'$*—&Æ¾ŒÁ¨uŒˆ\ë¥û—D_…_ \çô˜0[f›zM@ô<vK4\0!}c$)\ÚF\Ç\Ñ\Z°Ø{\Æó\îŸcTúeÂ§5-‹´H\ãsfØ\í¬oÀ\æ\ØkYôµş!S\ZL\æ¾Ñ†\âùsŠ\ãp¼ˆ\ç\å\É\Ëú\âQ\Ó\ç˜\×h\Ç\0\Ù\æ\ë<\Ô\ã\Zm\Ü/‰k±\èë€-C´q,ñüš¼/b\ß\çÑŸg­\é\ë”ÿ\'\ãF\Ì<Æ¾\ä\ÙrŒ“Üœ-\Ç:\ì@?®cÀÄ€X\ç¹\î€1\Æ`\äq\Ì$\á[÷ci ¯ç—Œvˆ>cŸ1³\Ï3—&U!\î\àó\Ì\Çk2\nGxpl\ã`—4\'\nxôQL’÷\Êf\éˆcZ2\'½t\r\ãùK“ª*\ë\0V©iÀHS\Â<§3!ŸS3µ\Ç\ÖÄ¥t4u\\eK©<CÓ€Y°(-N\Óa!°/hÚ±°\ØV£&b´\åYœ\ÇÖªš,:\Â6~	U>÷¨’\ì\ïO?£s†¦\0ó\ÕpD¢J\Æ>ç¸†2°R„)Òö<§´b\Ö`8\è;”ğ¬Q‹FûX\Ã8…m´(RĞ´Æ¾UJ–€`¤g¼.H|ÿ‰\×K€£c\à\Ó–†\ß\ÙÂ‹#š³C\ç\0\ÓöR`Fo¬a>k–†ß™Á\ZMŠtB†t\ÜsqXgózLE\í\Û}S¤ôyYj\Ãu!°,¢\Ç\ÙbÿØ¦ôì‘š»ÿSÀ*u\0«\Ô¬R°JÀ*u\0«\Ô¬R°JÀªt:ı”\Æ;ô±\0\0\0\0IEND®B`‚'),(2,'LW','B','TAURUS','à·€à·˜à·‚à¶·',NULL,_binary '‰PNG\r\n\Z\n\0\0\0\rIHDR\0\0\0I\0\0\0Y\0\0\0r¥	G\0\0\0sRGB\0®\Î\é\0\0\0gAMA\0\0±üa\0\0\0	pHYs\0\0\Ã\0\0\Ã\Ço¨d\0\0yIDATx^\í™=R\ì:…\Ù û¸‹`	¬€\r““’’±ƒ¹õQ|\Ô)a{d[\ÒÌ»Ï§ªË£·ºº[2Üœœ\ÅAR’*pT\î$}~~^^^N§ûûû/y||ü\ê¯\Å\Ó\Ó\ÓÏ»\í\×\×\×\ï\Ñş\èJ\Î\Ü\Ü\Ü|\É\í\í\íWûııı{t=x\èR\çóóó÷h?t!\é\ã\ã\ã\Ç„Hj	¢ğ\î\î\îG?Q\Ú\ÍI\"\r4¾A‰?şü¬C\ZöBS’\Ê\êi8µ!MIÊ\íit\"\×cƒz I\å®\"{Št-\Ê5{lL3’(¥ÁCNb\Í)ŞŒ$L²H¿ğŠ‘W\r¤5šh¤`k \Ñ\Ãn\Ú\îU—2½Y?\ëak4\ÑH\í\Ñ@H\Ê6\Òúvœ‘czIR\â\İ<’¼Ø•)€3{\n9È¼m#|\Ş8f_‹e³\ØL\ã!\rUö)Ü”¶©\ï7úR§Ë«\íŒ\ÎLï···\ï\Şv\ØEN\êPl“¨rl« =Iºóó\ÄhUZaI\ìV\Z7\'8E40¿L¿µ\Âz ”\Ñ5\'kÿ\â0…\Õ$µˆ\n…\èH\Ç!’TDX\ÇşLå­‚Î­¨&‰E\ÒX~\ã\áOh-\ìÚ’CÖ£-uƒô%*—\"ı\ÌÁœ\ã¿%ªIb1Ï…\ÈYBm-B>ÁÆ”f\r,ÁÜ´\Ì56Í’\ÄN”\ÊÙ™Ú‚h\r\ÊB\ÛbT\Í$°y*kSp1’²8µÀhv·A‚H`Zg3ığ­‹$aD\î@A¦\0õ\rÛ°s.¢ˆ¤$h)=§PU¸\Ë\Z\Ã\"ôABjaDZ›–-öYo´+³Y\"sU$œ.œH	™²£”5%#QM’ ¼Y\"¦AF¥š`§\ìPˆ¬µÑ“XMR	4µ\Ìûsu«5’$‘v\í\Ån’’T†5;\Ù\ê¤cX\'õM‘\ÔMµZ@)	\ØR4Y3Z­Iåº­Ğ”¤¼€&Y¿¶:B\ä¨\ÉTB\'}Dl4O	Iƒ!LG-0•‘<rcZÕ \ÍIJ£ËÅ‰­\éf-B¿ğ\Æ]\×\Z\ÍI#Qk®ÿkatõ¾—u!	$Q{ö<$ ¨µ\î\İH:-!\Åò”\ëı\rº’¸¡[7Z¤º¼ôDw’@ó=;Ÿ)\\\n=1„$\à`\ëG& ‡Á†‘\äI´õ¨\ÎOQi&†‘¤ƒ{\î3\ê™j`Iy\Êí‰‚\Ô\Óû\ØOt\'‰#[\ÇZ\\úz§M¡;Iş\×ñdƒ8\nxMTq2æ§ˆ\'e\ÂkÑ$6\"2m\æ\"‚tÊb\Ó+x¯\Ú\İIòó\éhö\'’H\Èù\'“†¤¹‹¤i\Ès\n¤$Qˆd‘ö“\äŸJ7\à§\Ï=»ŸQ9\â›M!)S¡)µ \Z³>\ÍE_/!	@”¥:8	DX\n}Yô•=÷¬­F’(^#£o\Ú\â\êI\Ê4\ÛS\Ïö`8I™B:i¦¢\Çùk\êXK\')o\à\çşl\Â\Ñ_;·\'†“”#su†h\ÊBŸ\Ñ5\Z\ÃIMdø-\ÇXş\r¹d‹²\Ö,	5\ìÒ¸I€”Q£pª¼U/\á¢$%¦N¶kÁÕtÍ˜%‰Sˆ]\Í/ğ\àD\á¦Q¯z¦\ÚZŸ&I*‹j\ï\â‰\Ñ\Ô&j”)Ç‰6w=Ø‹µõ\îIş‡L~#8\à‡%\Êùm\íÀA\Ú8ˆÌùzK`4\ë8‡\ß\0¢x·5\Ô_‹\ÉH\Ê‡1»òdœ\'ÀÁœŸcüvŒ>\È÷)\Ğ\É\İr …qß‡ \ïH\çv\ÇKB\Ù$S+\ßg\Ísú³$\ê`dH˜b{Š$úœ£@À\Ú\î&ú%\ãy—\'‚	\å%\ä\\¡\îC¯©¬M\çğke˜\×)\ĞacI‘H7J\ì\Ãæ ƒ§¿¿\Ñ	˜G¿º\Ñ\Åz\Ò9\ŞYB\Î\è\Õ\Ç\ìôÕ¤Ş¯•QX\Z„#8r8À	\Ó\ÆX\ÔHTã¼«Qô›\Î\'üÑ§6)\ëAO|;‡_+\ë„\Ê\ÙY\"D\å8d”\à˜OC˜9\Ì7\"ió›÷$Ïšƒ\ŞgmÚŒKœd¢{¦„9<y\'ûµ\'\Ç\èC²\ï&·G\ç\0(\Ì~\Ú\Ì\Å)ûpØ…SDğ›~A?mF¬N».p“¦„÷!xj=Kc5X\á	° (pÇ§07†v\Ù\î²Qp\rXMRk@õ\Â\è\â	a5µb.N\Ò›H¢˜—ùMŸ \n\Ê+S\'Û¾Oš!¦´µ$‘m\ÆYñ\ØD’8\Å#–t¡E\Ç\é\ã)l;–Bm\Âi\ÇD\êa<û{`WºALy7Á`N(Œvw\Ó9a»fL\ä\\\"ŠuµÍº\Ö\ZMIbwq‚\'˜\Z\éœ(‰ğ4\ãI»6’¢¶A )I8ˆ\Ñ8\á\ît:\'l;F\êt¢\Ô\Ã<ˆ5\İj¿\ÅÖ¢)I8ˆ±)ôüs´“$Fd\ÇJ\ÒhCH’\Â;iKK4#É‚`\Ìn­b\ç\é‡$õ\Øf\ïZƒø\r œy¦)ó®2’p\ÈZ€\Ñe]ÀQ„3F‡)cp¤«\Ëq\Ş+\ç±&$!\å\Ú-±‹¤ÿ’*pTƒ¤\n$U\à ©I8H:‹\Ó\é/#\í\Æ,+šG\0\0\0\0IEND®B`‚'),(3,'LW','C','GEMINI','à¶¸à·’à¶®à·”à¶±',NULL,_binary '‰PNG\r\n\Z\n\0\0\0\rIHDR\0\0\0J\0\0\0Y\0\0\0™’²D\0\0\0sRGB\0®\Î\é\0\0\0gAMA\0\0±üa\0\0\0	pHYs\0\0\Ã\0\0\Ã\Ço¨d\0\0ŸIDATx^\í˜=²;…\Ù û`,°rrbRRBB2v0¯>\ê~U\çùµm¹\æ\Î}5§JÕ¶lKÇ’\ìw·\'JxUÄ“¨\"Dñ$ªˆCDışıûö\ë×¯%y«X&\nr>ş|{÷\î\İnyÿşı\íÓ§O·\ïß¿\ßşüùó2ócc‰(œ\ÂI\ÆYHûò\å\Ë\ßö\Öï”?ş‹0\å\ë×¯/+<.–ˆ\"p‡\âÇÉ“,\æ$ZKD}ûö\í¯S>|øO\Êğ\Û:´’N\è¥<5¥\ŞH “¨©Â´<#Z¯À®bNYˆ6%‹}\ÕñÜ„‚\ï…e¢\0\Å\Z‡Fi¡:‘@úD\ã£aQP‰\È\Âñ•($ôşüùò\æ1°L”»^u\Ü \ZU\êó|$,\å‘\ÎU4\Ú[\Ú_D9’÷²\Şa‚>µñªK\ìQ\Ğ\Z\Çeg0RC[\è\Ü\èF2zD¬\ns™¾KDY\Äqf\åd2\nGc\ÒIOS#\n‡+÷3tØ¨Œr6\ï,\ånk0¤3=H\Ô(¢ˆLtpò°)\Ú[½¢ŒP&\Ê\Ï¢\n@V¦\É(ZZ¢˜r[xÿZ\Ø\Ú;\ß”‰2œ3üiWŠ\'\ãˆHri\' \Ç>‚gsW YGÒ°D”M«H\ç!‡y$,#\Ë\Í\àÎµ:{\áÜ£ô¡DT¥ÆŒ Ã¹£\Ô4\Ş17p3²FY·ˆÛ»>pş½Q5%\n\ãÒ¡Ux;o£¢\×o¯¤µ9ò\ßQœ±‚)QF\Ó\Ş\â\n![‘D¹\Û8QD[[›\Ğ7]yN\Ù$œ\Í[Å(Œeb„ˆ\ĞiÛ³XBrH)£©•¶&b‡¬n>\ì¦\å%3Ç¥\Ñ\í¼¤–‚l¨\Û:f`¾\Õ1¢T\Ì‹`\àŞ…Z´D9gõKtIV5B\îB¸Š¨­K,\ÏY\ÔÒRÁİˆÒ¹³‰JBh\Ó\×ó¬u•;Ş›$\Ê;Ò‘\ã^x9\áˆı¯B”)VM™<	gW†7G”÷ˆ\"¢ 5³\ËünD\í¹‡$ §½;‘>{!QÔ Ô»\ä•¨™AU‚Î‰\ì…\ÌP%t¯’z	O¢#E\nWˆR\ïr¢tj$ÔŸC<\Ş\Ù\í=Ğ¦\Êõ@/\'\nxs\Æ1…š\Ã3\ëNû/@Fi\Å\Ñ-°.\ã+\É\Úv¢f0Bª\Æ{ŸÚ“\ÎFS5mµk\Ï\İ\ít¢€Ÿ:D\ØFD5Fp5BÔ§V\å®\'³M½„( Q³;’D­Ù¦le3dX\ĞS˜cFöeDy¹›EŠŸ)Q®¤w‚s=¤œ¶/\Ï\Ó\áWjO\Z¾%\ìx\Î\ã\Ü{j\rDIò\Êÿ\ç—µR¤%„(D\ßtD$)#G‘U$I«§\ìeD\él%•$%uióyª{¢I’\Ú9+¸Œ(Ÿ\Ïuó?¨Q~PW\"5a\Í\\)ş‰Kˆ¢ÀbT¥PJ’ğ};‡D­\Ô`4%Á¬Á<•4¼„(\ëS%=fDµ•ú8\éõƒh]1CDaW¶•T¼„(ŒÁ€\Ù\nXsÚ”\èˆ\nL9\ì\æµR­u§5J;v~%\Z$\éEN¯¦°	8i*\"Œ!O=3ı\Ä\éD\á0†¸SÓ†ú–ôˆ\ZE	0RfzÀ‚I•hOœJ”\Î!´5LÁ@\"€ˆ¢d\ìQ\èsŸ‚\Ş#Fú#\ä\é:\Ó\İÂ©Da¸„hm[\İA‰\"õ 7\çl\å\È\éZ\ÅiD¥!®~\è&\ÚhtN#’È²Æ™\æ#<Q™ÿG\"ò²1DlE¤:•\ã‡ Šü\Ç!vûˆ™¾ZsRŸö*N!Šhª„ÿ™jU\ÂW7RYk§E\Ô$I+i\ë˜*¼JTŠ‹Sˆ:‚¼e¯\Ö6\ÇUÿ¼ËµVñ0D\íI¯#y\×\Z!z¥®%^¨# u|ö—30õzŸE#¼i¢\0…_²h÷\ê\å‘C¢OvÁ\Ï\Òcõ†}\äa€1¼ƒy«ß“\â`H”w#DhóNH \ï÷\ìR\æ\áD\Â\Ñ\Õ\ra}o\ê[‚\İ[\éI\â\ÛS¢\ÚsGp\ã\Ìı¼K±8§Q)Ñ£kó\ê$å†¬€±\Ì\ãš\Èh±	?f…£8\ÏbL\ÆBt˜gK&\ïp:\ßA&‚n/R“1\î‘Ğµ‡u’ô2ty‡C’aÔ .¿\é\ç\éxÚ€¶»a/xŸD&Q\Ìgš#F.\ï“\Ü\ÔC‡¹x\æX\×ulS„.Q8cLŠ0™…S<Û»ˆ:.,1¦}¶‹\à=ú®	’(ú\ÙE\'y\0\Ş\Óf\Ã\æf\çM{\é\Ë6d9¾‡Q,‚%,Î³$¨OQv·ù\Í|ôùùÀ\ï$J#1˜q\ÎÏšØ‘¢®\ã }\Ä9±…±®\ç| %\Ê6s÷\Ğ%\Ê\Ô#\İXcp\Âô°O`0\ï\ì“$\Ó\Õ]f\Ğ#\Ê6c\0:Ì>c\ë¥BŸ„¸†s;O@\ßQ\Ùn\Ñ%\nh°I-\n‹@(0\â~3V’ŒEh‰ŒF}\è3QÎ¥O\ÖE8\àdªO]\Ú=‰8Æ„”È¾\ÜE€ƒôI\ÄU‚6ı­¤¾Àqúx\æÎ¨Î§¶‰lk[Jk_‹)Q=@J\n»‘D\çUˆ.¢\Ã\ß[xv\Õ\îr…\ÑD*d1¿\éq/r»‰º\'H	RÊ´z\r¼	¢§\å\éF\r\áIºŞµb‘¦Mq¤\ï¼´ºYşN½+p\ZQ’DıÀX~§\á´u\\:\0\Ò\Ì\ßô¡G›§º)\ìK½+p\ZQ	9‰4šş$\Êk\0\ÎszA2\Ç6D{²õˆ\Êhµ/õ®À©Di<Î¶\Ç7ı­\0‰ò\Ò\ç“şQ\Î\Ó\è{³D¥S¾\ë9A¿„’RF–c“\0\çD\ã\ìK½+p\ZQ\Şw¼İ’Z:zNHT\Ö&\à\Ø$ ‰r~ûR\ï\nœF°¶(§\áù^\Ñyˆ\è3 D\È#õ®À©Dv\Zc-\ÖBgR\0‘¤.O\Ûô©k[\ä\ï¶\ïLœN\ÔÿO¢ŠxUÄ“¨\"D•p»ı\Èu°ÎŒ¸\0\0\0\0IEND®B`‚'),(4,'LW','D','CANCER','à¶šà¶§à¶š',NULL,_binary '‰PNG\r\n\Z\n\0\0\0\rIHDR\0\0\0]\0\0\0Y\0\0\0\\\à(\Õ\0\0\0sRGB\0®\Î\é\0\0\0gAMA\0\0±üa\0\0\0	pHYs\0\0\Ã\0\0\Ã\Ço¨d\0\0	CIDATx^\í™A’\Ô8Eû‚ÜƒCpNÀØ³gÍ–-K–\ì¸AM¼ó#‘m©Ú²MOıˆŒ¶eI–^¦Rrõ\Ó\í¡\Ãõ€~‚\ĞO\Ğú	ú« ÿşıöõ\ë\×\Û\çÏŸoß¾}ûUú¯>|øğl<¿º.ıÇ·?\ŞŞ¼ys{zzz¶·o\ß>ƒO\áŸ¿{÷\î¹\İUui\è\ïß¿ÿ\rüZ$ó,\ë_5\ê/hM€8 \ê\çÏŸ¿®ş)&\Û]ü%¡Wà¤—*\ÒG\Ëˆô“\í[\Î9S—ƒ^S\ÄR„“jj^W™ß±–\Ó\Î\Ô\å \×(\çÄ’(À1´\Åu?¸R´_z‚\Ê(Z\ækŒ¬\ÒI\Í\İ8+ûª\Î;S—†NÔ“B\ê\æXÓ…9¼\Â\Ïh@_QM\ÕZù¹\æpŒ~\ÒY8\Ğ\Õ1*¶´Ü£KA¯)!ş\åË—_5ÿTİ€—¬¦¡\á<÷=4ú\È$™˜pˆh ·>ù—D½z\\¬\Æ;F6U\ê\Úö‡µ4:‘\Û![§–q†§=\Æu:\ã]½úô\é\Ó\ïvDüš\n\É\æ	dI9±Q(=j\åü\Ş\ßf\Òa=s\é\Ñ4\è‚\Ü\Zh._ltù÷ªn\Ğ=\Å1\Ù\æòĞ­’³mz#pT­4³¥\Z—†Ë™‰®‰\rÓº³€«\n¾g\ßÈù\Ò\Ğ3zôš\\ök\ÇÁ=e\Ê\Ø\Z—Ê¹\ìuVŸ€t¦õ€p\ï\ÇK¯ˆlOI½Q\ë\\X!{\í5\Órº“\ÛZ\Âõ\\\İODY\ëœiK«\'¤-\èô“©h\Ï\Ô7\r:\0zœ««{€Î£¼µj€N¹i\n«\ç\é\Ü74œ°¤úu»÷v\Zôø\ÖGEşF‚ùûŠÀ±H\ËU\ã\nk·ÿ–*pl\ÍA÷h\Zt7,m+&`¢º¦ƒe} \×U„­¯c\Æör4\r:\Ê\È\ëù„Nğ\Õh¿\ä¸\Ü µ<¶j¤¼5eŠ\Âf\0GS¡g^\ÇzN\'Y¿e8\0«q\ËX9k?V1®\ê¤YÀ\ÑT\è(O\0[‘\Ö:a\0«,\ÖZ)´]R=¡h=«ò%š<™›ZğI\Övğé§•(w\ã$qŸ0[i©:£\Ì~fj:tU\'|—<IH{M\Ü’N\Ä­±µ\n÷\Ôt–#ƒc“Âˆ¬‘\ÓIZ-_Ë½£\Ê=…1¶\Ò	÷­óÿLuC¯Ëºe[ƒ¯\çñ4&?ci/9\Ãgh(\Òdkği[‘J´Uø³\'_Á¯?\Ğ]9°¼.UŒ²ˆL\Ú6Gl^‚g|{‰q³ºIcğ ô¤ª]6R^^OL¨^“u€n~\ÏMõ^\ÑW+\àplv®<-¤-\Å![uö”\Ğ\ãˆò¨\êµ\ãNq\æ®\Ğ\ë\Ñs’,;\àR\å\Æ|D~M\'·Ä¸\Òù=û—6z\â\Ú:bğu\ãj­\0m\å\Ş+\ßI\Ô˜@¨{×­Ô¡QŸTJ£°\Õ\î\Ğ‘\ÅÀÖ€cG¤eŠÙ²:fœ@pôl’=š=µş\è£[ki8ØŒñ‘vXL*#\î\ÈôD\ŞI\äº5\ÆvT\0½*Áß›G\å\æMN>S§AÏ£\Ù_¤\Ê÷ÒªNƒ\ÌõG¤SË‘\élI‡C\'\ÊH-y¬|@Ÿ¨\Ö?0Î¾3\Å&n>\ÇòxFª9zı`ª6csh\Â^²£öµ;t&\êqŒ	»5q¢\r\ĞD¹e½?õˆt’_–\ìŒ#\Ë\Òx7m<B2‡Y«`:ñó™Ih”±Œ—&•Fd\å„\Ğ©†#h¾ˆ©V,ÙŒU0}\äG j[Ÿ\Ğùƒ\à‡G…3u qhKô\Í|¬\ËJX\n\æ\Ç\İ=\ãJuC\çe­i˜tı£Ë´õ—ı–L\rCO/\ÇGıµŸ,Ò˜_Ï¸Z\ZN/N\ÎôB´\ìùEÉŠ ßºñòŞ­QOg=\í%c\"P\ì›÷®­ğ{Ş³ûFº·\Ö&\Ü2œ°½…£[YQ\êò\Ğ\ÑT\'‹U\Çs !\0óN\íUFúk\Ôú	z@?A‡@\'öÿš\n&?8\Øø^ƒ^ºi\ß\r½Fn½8 9¾y®\Æõ÷•\Únôøu´óz\ÉwÀ0t ½|½\å\×B\ã\ã	ğ)\à\ç€ó(\ÏÀô_\Û^I‡Gº\ìG\à(óğ*SÔ§\\\Ğ\È«‚¾t$_†¯Q\ÃĞ4£*+€\Â=u„\É3®•N ¾u\ìØ¬qŸ\íª\ì\'\ÍUF#_¥~ò§¹\Z\é“{E 0N‚\ç\ŞT8\nš¨\Ä\0\' Ÿµ 9)C;\Ì~˜÷YoI¼G\çÒkE_km«¨K?4\î5\\S¦x\à1\Æj½\rC8^frˆ{ƒxN¹«põ1\'C=&\ÇD(3º°–ˆBû§}r-\0\Ë{\Ä{\à\íW\'V\è\\ûŒ\0YQjº0˜p\âÀ¢(8AG(\'@D\Ùñ—û„N\Û8ú2F\ê2yW‰\å=¢\rmi“\Ğ)g<kĞû¨\î‚nd0\0\Ê\0…Lg4ò\\@\ÔK0<\ÏteŸ–\áœ*ªhc=Ú¸)ß’{‡¢û¦=ı¬A\Ç)=\ï©\Z†.Løü¤ù*\áe}  &L;\Êufÿk“\ÑÁ:–!Ì³5«uùkjóZ\è¶q¼^3\ŞQ\rCG\Æü©\×\×D\ëW\é„\ìs©nŠ>ó\İyM{Ÿ¯™®\â:Çm\Ò\î\Õ]\Ğz™¦B\'Z\Ü4\èª\Ze\ÊhMµ\Ê¹•wÔ¥¾ñe\éùlMƒ^ó9–ù^™\×\ë¦I]\ÊÙˆ•e‚ù\Õş1s1²~5ò12/Wso˜¥)\Ğ\İFD	\'#©nÊ©f›\n½ö\É_\î…j}\Ê3M§=Ÿñµ}\Î\Ğ\èN&\ÕJ\r\Ô#2=ù\äsñ\Ü\ÈK\è€\ã:W¢œw¡ê¤ª\Ö8]¡t½µDC=&‰¸n¥Wƒ{\×\0Á¸¦lIÖ¯f¡óW\ãş¯L/=\Ï \0š*”À0ˆxœB\Ù(t\Úq­\Ñ	™”\â7G]934ºy1E\ÄRn>u­\æ†*0d*Ñ€\æJ©x‡eö!\ä*¡+¿T/Mn€ktD ‘¿±\í<\×xî†š\ĞQ†¨‹t®«Å½¡B÷y\Zª\Ğq$cpœ³4:Ê“	\ÆD(C\Âr\ÃSÀ¢(:¢Ÿ+Ái\Ü+ûhªĞ‘mf¦™i\ĞUF–\â\Ş4S\Å3œ\Õv­2D_­>­ß²|^•ufh:ô‡ş\Ôú	z@?A\è\'\èı= Ÿ ô\Ãu»ıô\ÂÁŠ\0”\0\0\0\0IEND®B`‚'),(5,'LW','E','LEO','à·ƒà·’à¶‚à·„',NULL,_binary '‰PNG\r\n\Z\n\0\0\0\rIHDR\0\0\0G\0\0\0Z\0\0\0\êøKZ\0\0\0sRGB\0®\Î\é\0\0\0gAMA\0\0±üa\0\0\0	pHYs\0\0\Ã\0\0\Ã\Ço¨d\0\0*IDATx^\í˜;rIDyAİƒ‡\àx]@>}\Ùr\åÒ”IO7À\Æ\ã\êm¤šı\Ì\0X	Q1¿şUVVu§;š¸“\ÓÁœ\î\ätp9ooo§\ç\ç\çÿ\ì\å\å\åı\İ9øñ\ãÇ¯»\Ë\àP\å|ÿşıôğğğ›=>>¾~ıú«Å¿\àm?ş<}ûö\íô\åË—\Ó\Ó\Ó\Ó{_®—\Ä.ä¼¾¾¾;¬\áQ\ÆPMIö\éÓ§÷¶ôõ}>şü[[¶—\Än\ä\àlÍ¡£\rÕ›®-\ì–V¤AK%i¨…Â©|_ö\åû\Ìxe:\î‰\İkõ#=H‘f¤yo;À7Œ´ö\áJ\í¡}*ôHbÀ\î\ä@†‹Ç²NXO$\à m2=T\"}D\Ö\'£\ïQ)v«98l¤Óˆô^¨¡\Ö$q/œEª-˜wD\Ë4:Ì§‘z\åÜ©\È=°™j€‹‚\0yGDo\æ\Ì\Â\ÍZ2•\ÏÁ29¨ #)·\0H\Ê\Í`b½Dp·\àz\r¥Œ¹\ëm\Å49¹S\\ú¿Š½4E©¤bF\Ä¹µ® 	Úªğ)rœ‚j€¢Q—(Ú³Å‘s\Í\nh\ÓX+ Y¶`HW‡[¨‘“\Æ\â\Ìœ\â¤\Ë“\ÑM\ã\ÄfJ@2kiõ©!\×\Åx«è’ƒ#>Ú•l‡c8\Ïbjg -¦Z\ÖKu¢`«\é\Õ%Ç³N`DYL‚•\Ñ\ÆYH„pÚ§µN\Úö\ã;*ô\ç\ïG‡?\ç§ı\nš\ä¤jf7ıZQ\Ä!·²{Jˆ1kıT\Ôh\Ì\ÜiW\Ô\Ó$gE5 ób„8\ßT\ã\ÊOŒ\æ\ÈFe\å \å\Ê\Ô:¦\Êl¡Íe6xUr2*ƒg\ä˜ıV\ä»\n\ÆvÙ£B*{6\àUr\ÊŠµjI\"s\å%ˆ‹B\Ö9~.\Ôwiµ:¥B\Ë9jp\ŞTÎŒ/ Jƒ¤Í°\íî¥C¤Y•\æ!\ÕP3w\Z`\Êc£´\Ê5¥Í¤V•`Z8‹\ê¡LEÁûR‰,\ØE\ë´ä ¬LX“q\Í1{)œŠAq\Ì\Ç›\É\Í”ºÎ–ğ;–Ä—\äø\rl_¦H{ibªÏ¤`‰]\ÈIÕ´\n$‘\"½tĞ¾$\'û£À\Z1\Â\ã\ÖRB’¸Š]\ÈQ\\W`\í\0ÎµrP£~¶\ÉÀÌ \ëu*¢…Œ^K5- \Z\Ç\Ö\Ñ\Õ3’÷c}Ú•œ\ÜejHbF»F\rI\Îå€™\à8\ÏÅ”“\Äa+\ÇrQ#g•\ä¬)¨¨¶«B\Æj \æ®2{¸9¶s­Ö­r\Û\ÇJB\Î;a\ï\\*Z‰¼}@:Ù›«D=#•p\ÃØ•\àÄ£b›¹_[`‰š*}\îm\ß	õ‚b›™u%†\äX\é=\æ÷`\Ûõ\Ô\ê™\Ï3õ‹3\í{ó¥\"W1\ì¡\"fjAªa¥TZi(¢\Ò\Ît\Z\Õ9ƒ@ûU\Éñü\Í\ÈR©\Ï\ç\ZA3)¥BqxTŸœcDx\rSZ3J=ùŠ”ñL{œc\á\Ì1C~:C¤k_=?)rr7š\ÙI²ı\Ì_`†˜\Ù:#²ı\Ê(¦\Èa`\'™•§\é…Q`·,.±JpŸm_bŠÎ¶uam\ĞX\ä*Iùœ{¦–$sF•5L““µd¥òg\Ğp–£\é\Ç}š\ï¹\Zym¶nlQz\r\Óä€¬%³eôWmUqs\Òy‰\Ğû-5J·Œ(@v\Íf«}Ë£cƒer@Ö’$§F\'é™­•1Ê±k\à{nç¤¾\ãú\Î`9 Ó„…:\\y\æ¾U\Ñ:\×dm\ëhÁ5ILk\ìUl&¤ü\Óz?5H…t\ç ƒ¿õ\Æ(r1\à,r@n™i,ºU/Ò™šõLrWúmÁ\Ù\ä€ü…Mº¹ø‘“÷t”{\Ô\Ø\"˜º¥¡´=‰»T©\á½\í\Z´9F\Ú9¦©\äø<\İ\ÈD<Ì¢Mdg~(–€”\'ÿ\ë\á¥…]É©sGt‰>Ex¤ˆLRTeb\Ù+8œ‘;‘†ó\å¶_¶«‘r)\\ŒA´Ë¢Šó¤d*Œ{v\Âk\â\â\ä“$©®\×&E\\j$\È]\èVpur\0©†bz\ç›k K»\nE;Z\ê·Fh’\ãé•«[\êQ±\İ3óùC²Ú“zôıµ\"š\äp¸re@{\ç\nÚ¸-{?\ãm Å¶\Ì\Ó#ˆ`\ì\0\çA²‡*9Ln‘T5\Ş×0\åvŒñ,\Ü\Ån\È!÷‰$¦£\ŞsD‡Œ€uÚ›~>·\ê	ı$\Öt\áÏ€~<§	¾\å¸e»Tmö\ã\Şs\ÕUrXdà°–\äp1\\!\Â\í\Øs\ß\\œ\×À7ú2i\Ë\âyø&\é´I§¸\Ç}h\çz-9}ñÁ9“À\Z>Cb0&JG¸\\¼F;ISUö)a\\(1gI\Æ;\Ú`Ì“ß€cIW×œ\ãqo\î]c\Èq0®y¸G)N\Æ\â$&k‹\ï\0mk\Ê!‚ôa®)ãª\ÅqÕŠË¹QqI6÷®ø¾…_3\nL\Æ=óÌ½\Òd8•\ßx‡ƒö\'2\Ü×\ïGk\ä0§iÂ˜\Ü\ç·r,TC\Ú\îJ\'!ƒ{\Ş	\È]…I³£ŸN•\à=\ß%X\à\0\ï\è`i¹\Ç\â\Ï\ÜÓ¯Õ—ö9o\r}\êşr\Ü\É\é\àpru\r\Ôe¯¹\ÃI“ZA¿%‡\Éo®%²FiY,\Ë\ïÔˆ’¼£qUr’Œ„›@’Añ§\È^W%‡ù¦±-ú@P\Âò’ê¹©´rk\Î{\Ñ\ë(\ÜdZ\Ñ\ç¯WN‹kıH7\ê\ÍYsJµ´òğ¾ö\Ç\íV\0‚J8\Úú&8\ßü±\çœÿ;\î\ätp\'§ƒ;9\Ü\É\é\àNNwr:¸“\Ó\Ä\éô‡´ˆ\àbª\ÆU\0\0\0\0IEND®B`‚'),(6,'LW','F','VIRGO','à¶šà¶±à·Šâ€à¶ºà·',NULL,_binary '‰PNG\r\n\Z\n\0\0\0\rIHDR\0\0\0M\0\0\0W\0\0\0AD\ÈM\0\0\0sRGB\0®\Î\é\0\0\0gAMA\0\0±üa\0\0\0	pHYs\0\0\Ã\0\0\Ã\Ço¨d\0\0\ãIDATx^\í™;R\ì0E\Ù û`,°rrbRRBB2v0¯Å™jüd[’\Õ¿Ws«ºl\ë\ÓR_÷G¹9]ÑŒ+i¸’ÖC‘öññqz?½¼¼|\Ë\Ó\Ó\Ó\é\á\á\á/y~~ş\î||ü\Õöùùù£)%\r‚0£onn6zöÀEH{}}=\İ\Ş\Şşeô\İ\İ\İ\Ùs=NaŞˆ\à…q.úş[O‹\ÆBÏ\Ğ¼SÌ¿¿¿ÿ¾{{û‘‹]I“0¼\Ï\éA\ÔAx‰‹mYØ4½£7Œ¾¾¾\Î\Äp‚~t#\ÙØ…4\ŞşVÂ˜‹*\æ\ÈyŒ\áe\"´hpk\îz¡¹Ç²n\ÒI3-y\ÈZ¼˜–ñ=H\'\r°¬%¢<\ï!\Ì\É\Ìm©¤™c0¤µê¸’dy[*i¾õ\Öó\ã™Wª’\ÂY¯¤²Ñ‘qI%\rƒ\ØxK¨-„û\Z©\è\É\ÓT\Ò0iŞ¹–K¤\âu’iQ\èIK8ixsÖ1\ìK!\ĞC#\áªG\æ·C‘\Öc DC’©\0â¦•Z\ïu\èİ…´\Úã††g$o/#>\êSI«I\è\"†fb\ÙJ\\*i†E\ri3F\'\í½m«\'§’fªùˆ1Y¤\áÅ£¼¤’¦÷Ô\æñ\0\ãF\Â= ·\Æ\ãkJšD\ÔV-\Æ\"µ…£):®)´Úó\Óg\Ô\Ñ\0 ª<‡\"\Íñû#\à1\æŸñ4\Ê<n\ÉSV\\ƒyFğÂµ¯„),.kß¨­H%\rH@-b¥C ¯k%ø³ä¨š\âp¤+²%¬ Ú³\ÙÈª|HÒ€ó¶zˆ!Zs\ì©\Å\áI\ÛZôÚ¡ù\çšB‹\r·–|\Ò{ eŸK®£Jšÿ¬ı 8…óZò$‘ø\ÍaQ\Ğ3ò—“T\Ò<#µ\æ%«gmH\ÅÂ\àUHÛšKH#\Í\ĞDZ\àWAKH3G™ğ\çFšÆ·ü\nKItk.³Jfü€9E\ni*	³–C©a\ÙS1}I½…£\ÃI3¿@@\ËÁ\Ôy½U\Îü¹†®âHk\Ö;{\Â\Ë#\Ê\Èc\Å†‘+XO\Åò<\Õ^QF`—0„´˜À{zii\æ³-ß©-\ØL\Zm=W•`ˆA@öM°™4\ÏG­Æ–€—ò\Ğ\Å¢\Æs¶\ä\Â^l\"Í\Zù#CˆÖ†©^¾\'ºW3,=\ÎF\ï\Ó=Ğ¶ G ›4\Ãb\Î\Ëô\È\İ\æSõ¨’ôŸ^t“¦\Ó\rKf”^O(\éš\nÁ^\ßE\Z\á\áfõ$®\ÊK\ÒR(bEF ¯D\É\ß\ãF›.\Ò0ÀM\n§„k¬z\Ñ[bû\"aS]Kˆ\ë0okZX\Â0\Ò|.mV¬ù\Ùƒ\ÛòÓ`_\Î5‹¸!¤ùE0Wô‚µ(ùQ½¥p¬Á\ÔS3\ĞE\Zpcx¥Î“\ìg\Î\ÌO[/µÆ»[\ÑMZ\Ì!’2÷U\n\çÌ‹#­õ\ît“¦\Õr\ÎC\Ç,…]K\î«ç»Œ¼¶‰4È˜7GŠ\á¼ô«¬†—›Hx†¤p-—¥ª\è\ïbk¹\ï\ÒBšÀËRHÄ¼¶\äm’ŸUùF`(ik0ü¹¼\É\Å+÷ş®¬Á®¤\áz‰¥ó$\ã³©½Ø•4Ÿ\n$A`©½”/\İI±xL…|v‰°,y}	#M°Q\n$r\İ\âY„1\Ş\Ù\Z\Î|2\n_3ÿilœO\Ş2p¢h}´\Ó\Æ=aÅ˜ø–˜K‹{\Ïx\ÆòÕ™£X«\ì\Ëÿ\Ø\ß\\‘g\Ò À\Ğ0L`«\É\Ã\íSo˜AzxFÔ…\îÙœ\ÏG‚ Œ}.\ái¼%\r“}ˆ‚\0=¥ˆ„\é5Áu\Â=¾œ¥üÁtD‰\Şğû\ëØ†°®ğKÚ¹ú‚¹g\ï\î\ß1K8“†R\Èq²^\Âf$“E\Ø }q! I\Â\Í\ĞO»ólV\"\ç@kºV$˜ı “ıÒ°kğ\Ì‰\è²¡ñ\Ø\ë³\ëHü\ÎVj 1hBDĞ†0†s\"izWÀF\Ø `}s¤I\n‚±ì‹±@»{En§\Í1\ÚÀ<\ÖSDôH¾sµu	g\Òt\Ëh¼\Æ\Å>’\Øo#h\Ãu:G£¦@º˜I“tuC†¢‘®Á³ú\Ë8ö…è²Ÿ{di¾A\çMpe\ã\\Q¦Áô\é=\Ìq¬\à}´\Ó\Æ87\ìœ90N\ÂõÀgôûr Ï—¥^I±]\èd\r<Œ{tu“\Æ\â(G\"qÜ£\\h¸Ä˜5=Ì¡]Œs>÷ô1f	Ì:\ÑÃº@ı\ÅÚ€qŒ\Ïq\r^6ı\èÚŠŸ]‹±\Ş\Ï\áL\Úõ¸’Ö+iB\Z¹dš«L\Ú\æó\Ï\ÜG‰9 ‡üC$Mûm\æLÆšø÷À0Ocó1R•hƒ\0ˆ\áĞ¹\çŠ`<\Ï\Ãxˆ\"\Ñ;\ÆgÁ=m¬G?Ï®µ†‘fµ\âs‰´=X9#ğ\"\æ=\\#˜cu\Ì\Æ0\Ò4†·\í\ÊóV§I\n÷\ÑxS€ó§`)\ÙYF\Z0dM\È%\Ò4’{\É<\ÇÆ³¢\Çq?E\\#CW19š1•H1‰i˜C”/{=Z\Ï\Ìa=0”4ª(!1\çÌ‘$„v\0<C÷\è4\ÑKA6k\Ğ\ÆXúı\"\È\ÆPÒ€!¡Q ^’j8C†zH’T€‡\Òû\ãK\Ê\Æp\ÒFB\ç@ÿÚ˜š´£\âJZ®¤u\àJZ3N§?¦=<™^ \0\0\0\0IEND®B`‚'),(7,'LW','G','LIBRA','à¶­à·”à¶½à·',NULL,_binary '‰PNG\r\n\Z\n\0\0\0\rIHDR\0\0\0P\0\0\0U\0\0\0\Ş\Üc\0\0\0sRGB\0®\Î\é\0\0\0gAMA\0\0±üa\0\0\0	pHYs\0\0\Ã\0\0\Ã\Ço¨d\0\0²IDATx^\í˜9n;EµA\ïÃ‹ğ´oÀ¹s\ÇJ•*T\è\Ì;x\çCG¸ \Èn’=¼º@¡\'‡UE¾÷tù\Ò&}Ü¨/€u5€ß¿ÿ¸»o]\r\àÏŸ?////O÷««\Ş#x\á\Õ\0¾¿¿_.ÿşıxsŸ\Úğ\í\í\íòúú:€¿ÿşxºOMØ·o\ßş‡ ’# )O÷¬i€%¼4¼²Gl$”Çƒ\ïUS\0ÿüùó	?~üø|öİ¿ÿ>J·e;\Ï\Ï\Ïo\îOS\0\Æ5õ\ë×¯OˆÜ¯	Oµü½jj\äNºz\ék^H¾\\j\ë´	`M\éU=^h\Ù\Ù0\æ8D?\ÔÇ¸\ïI{iw€ˆ\İ\Õ2LpI–\ÃF\'\Î(\ëk\ä\à³<z\n +\Í@[\ÊM\Æ	±\ã2©R–£^¯ø%“\í\ãy\\³½µ\Å\ÛCS\0=~\ïj\ç> \åDJ£°J@\ï9RXe\è\Òö\ÊM\îMÌ•n­²1ò\"\Ë\Ğnm\ã]K ıˆ\ÕÎœ9¾‘ƒıŒ¦\0fˆ¶˜›IN\ï$”k!W\ZÀ)W†~¬- )F;\â@\ä\à–~\Ë\êq@h‰\É\áqx\ì\ZPB’şr\ËÍ‚ç¬ƒ©\é\Öó¼\×Za\'\n˜\Ş–¶¨WzQ\Ëj‹S\Ö=RÓ­\ç [Éº\ÜLô ‘İ‘²K@ñòš²ü‘\Ú \Öúw¹5q¼²u´Y@Y„\Â(Y°Qm\èn»¦L€rK»°\ŞY\ÛUk\ÊMª•‡M!K9x«6N\Â\\“›F\æĞš\Ñ&å–¼S/l…qn6#^>¢]\0f®\ëõ E\ë\Å-60\ÊPÄ³,S\ã\Èı\Ú r°-o\èğ’ù­4¾Qğyd©…q¤\ŞšXK\Ğ\æ¸VN\ZE;Ky3­(=kmt[4\r\ĞA%@\î}\ß\ÚgÔ›7\Ëôa”¸[¢£¥]\"ó“=B\ä\ÛV\Ş,w[Ê¦\ê\î©\İ2A{DÈ”ˆ \Ê0\Î<M:\à~o/\Ü 2y3¡£¥\è§\Üi3O\çI¡6\æY™wğ‚k©£¹\ç˜˜¿FÏ†{©c{öò\Â)€\ìŠ=iå¦³\äS{G\Æ@ 9¸%€	z³áˆ²\ïTz\áùùP€\Èİ¯§\ì\Ê1–\Ò\ËcÏŒˆ<\Öu6¬\É1\Ö\ÒG«ó \åË£\ÆQ2T[¹\Î#\ÎV/< 2l\Î:zmğ\Ö\r\î4€Y§\çÃ­Zˆ\\\Ô-Qq\Z@\ä±Æ‰aG…´ÿ\Ä,\íşB\Ş\â…S\0G¤„,uj\0l\r¡–\\¬¥ÊŸw³9Ğ•\ÃZ\0ıs\Ô0©\ßF<xD=\0‘‹\ÊXf´@ÿ³\Ë0]²\Ù÷Ê…[ûG(r%£\Ú\\ò2\ä!šÇ™™Á\È~z<\Üñ\Ï,\ê0@&N\Şr€¥ñ\r¨”\Ë\ã\n\ÉzGe\ì§`:\Ä\è\ÂÌŸei€\Ñ\ËJ\Ú\îˆ\Za~´\ì«7Çº¸£c\Û $\02`V‘çš§ñs1\Ø_¯r‘{¡£©ˆ\è¤w\ÃĞ–\Îd{j`\Öñ\Âi€ª\Ï\Òğ8r\Ì?\ßT\î¬#\ÊÍ\ÅfÜ¤ %mˆ°\ç)V¨\å&r¦\Üz\Ò\Ç\é\0`µ\ÓÄš7\îğ\Ö$Àrò\Âbı7f\Íjc\ê!º\Ù\áQ\Ü÷\æ\ê„\Ê}O=ÀµC}\Z€ğD¼Ï´¾\ß\×rŸz€¹‹–,@50xZz\éZ\ŞK=”\âQL¾ôB\0zF\Õxj†­¶–÷R™\Ñ\Úñªe#Ş‡ r7\î5 \ê¡\"Â±ö“#|ı\ãcVP±y˜ÿÊ„g€\Îh¨»•	\Zw÷&\\R|w\å)g÷ùZ¿RZšõ\Â!€œâ™¼\ç%®€ñ@ˆĞ ƒ\â	²†\ÔL¾\ésT\Û5\rûm¹\í»r¼\ç\Ô\Ï3\ïñHv4\Ì\ã‚^J9 ¶t¾\Ûmv<»P¶k?\n€>S†¶XP®¾\çj;Œ‡v(S;\'.i\Ø^„ğ<A8	\Ş1\Çd™Pù&@®|k‰ºNkJ€´I?N\Øß¸\Êoô…•m\Ù>r,µş\Ö4P\ïR	‚\Ó\ß\0ª\Ç	\çl\'Å¤)\Ëwg=g&\ê\âÑ—°¸*\ŞSn \ÊE\é\Ñ@\Z¦3&C\çt\Æ3`¸2P=ñ{B#s\"§\\Mşµ„œ´›W\Zvˆ«\í*\Ãq`¾\ï\Ñ@\Ä\Ä\écÀ„\r\ê]zi¹ŠBä›“k	 \0\Ò{‘£>W`\Ò?\ßiŠr\Ô3œ—\0\ÒW\Ú\äŠ\Ñ\æ\È	a b0q÷ \ÏNÁ3A)k½%\é9x£}\Ñ&\ÏDô\É}N\ØòŠo~\ÏEs,¥j\n`ŠÁ‡	29\0\Ş°9\É%\á=\Ô\Ñ#ô|— ®­\Í\0pğ^HKÂƒY ³B»U\íğR·\äm5\İ,À{\Ñ)\0ñ¤Lş)Ş»KrŸF\Ş\ÓÍ…iehS\Özg\é\æ\0z,\Â\0\áyQ€~sGæª¨Kş\äıY¡s\0¹G\0\0 P\0•Ş–\0=:e½£u\Ó!ŒYg-„=Às\0\"÷g\è¦C˜ğÅ«P†°\ç\ËS¿\ÓmpŸ\Şy”n6„QzR\Â\0\Ä^\Ç7ÀR¼ßÔ©\0™ÄĞ²\Æ=\ÖÊùF-d\r\éÚ¢\í©S\0\â!L4\Íğ\â\ŞP,\Ë\ä\äV†$(\Ç+U¶q„Nø\Èú¸Q_\07\ê\à&].ÿõ$wlz\â|\0\0\0\0IEND®B`‚'),(8,'LW','H','SCORPIO','à·€à·˜à·à·Šà¶ à·’à¶š',NULL,_binary '‰PNG\r\n\Z\n\0\0\0\rIHDR\0\0\0b\0\0\0^\0\0\0\ØÁ\Ø\0\0\0sRGB\0®\Î\é\0\0\0gAMA\0\0±üa\0\0\0	pHYs\0\0\Ã\0\0\Ã\Ço¨d\0\0	\ZIDATx^\í›;r\Ü:EµA\íC‹\Ğ¼oÀ¹r\ÅN:t¨\Ì;˜WG¥\ãº\Õr4ü`F¼U]\ä\à\Ó\îE7@\Ê~8‡ƒ\àbB‚»\â×¯_§¿ÿ~üºM-\Ä\ë\ë\ë\éÛ·oÿ\ìÇM\Â\âñññôû÷ï’\ÛÃB@(\Ä><<ü\Ï(yyy\'?ñıû÷÷z\ên\Ã	Á•ü===şüùó\Ñóôş›ò\ç\ç\ç›KUC	y¬hR\ÉX’úöööp\Í( \ÎH¢\Í-\áf7kö‹ƒ\ß …B”š\ÂF\Å\Í\n!Le¤£›»\"!\Î\è¸y!H]€|\ËS¤Ÿ?~Ü…›‚½D\Âs\ã™¾\ÜGH[5zFÀ\Í‘)¨\nÁ&Ÿ\Ç`~›\Ê8î„»d\ê\"z€âŒ”¦nBVra¾\Èõ„\0¢<Y™\Îd/¹]¢]Ñ‰s{\ÈşyzRœÀ[ch!’\äJ&¤S\Ï\Æk]+\ï[W_ğLi£`h! cÕº‚½öŒtc\ä°X^?*\Ä(\n‡SGn\Ê\Z¢÷9	Ah¶¡.Å«°­¢\í\á÷!©¤Ÿs«˜”e[­õ™\ãb\ì„	\Ïş—œrr\ïhÁMü¢\Òd\×M÷3\çşü\Ä\á[µ NŸ‡\røI\"\Éqeûp	ğ£¶ˆ.EÀz\ï[c(!|9ƒ|H4\×F¡¤º|§¸\Ö\ï\Ò\ØDˆ\Öf\Ù«3‰Â®M™¢\ÒF¬.„\äš\Z¦@;SJn\Ø\×`\äH›	AŠ˜û,%p_h½}€Õ…\à$\äJœ+\Æ\ZB\àŸ×¦ºµ°\É‘/XsÒ‚B°Š—\Ï\Åç—\ÇHlÎª´\íRp—¤\È-±‰Àc¤\ÖÛ¼)\ÏZ\nFÙ’>—Ä¦£2=r0~\ç\ß\ê\Ë¶T*É½\nQF\Ã.\ËCA46R_\æ4\"HQ–J\'úû^³%v‹S¾\Õt…‘–\\±¤©%\Åğyõ\Û\Ó\Ø=aB6\Ä­M¼Š\Ñ\Û[¦\à\\m´¨s\ç*¨ûQCz›û×µ*‚6\Ò;\Å.B¸qSg\İ;Z†(D¹_“\"˜Ş²l1v‹ˆüş\Ó;å‘“¨0-\åß¢\çZ\İcRŒNQ»¦&7O¬n “\ï\'R |DWšõZko±\Ï\Ù»\n‘1WMòµ¤µ®B5\"\0©\Ë\çOùY»o\ÖSi¦EŸ+°|!l±m‹\Ğú\":ö\Ä\îB\0\Ò„³:!r°^î–¼¹)%…k‰a\Ô\ì‰!„¸¹w´Hí¶-12=\â·\'ş\ÚJ#\èhR²—\æõzR\ã¹GyJwk`(!*Ñ¢0¥õ¼S\à%°úr#÷uI¤-…\áR\ÄW¢\Ò m‰¯jª\ÊÈ}k¹G@iDA\ÜÀ[\ïŸQ¦\ï„\ï6—¦½k1¤‰%\ÉOU-!\ÜG\ê\æ\Ú^ˆ¥\0ñ¹Ê‰:\Ç½HYw)Do5Cn\ì18Oh\ÜB,\0ö’ºÊ…uo\Z\Ê\Ï½HYw\'D\Ä|qC‘e¤8GD\\\Ó\nF\Ú\á;+<Et\áPö[\ân…8g)Ä¹>[\âK\n‘§§šŠ\Ü#ˆ¸„\Îd \Ìÿ\Ô{¿Xw\'D~¦hY%¸\ná§L_[\à\î„\0­{ZıN¥Ÿ\"®õF\ß\Ã]\n! ·¦ªŠŒ\0¿3__WBş9–\ÈÕ\0\ÖaDR\î![\áK\êû„›–\ÒòDµ%¾Œ€H0ıT£œ\ã\ï^˜%¡\Ê ¯\ÙÀ\èO\Z\ĞÖ˜4>\çøe¤+\ÆA\ÌIEr°VÚš¢†t=şm¼«\ÉóEjXòdÂŸNñ‹}f³E˜ŞŸ_á€¹0v\çt	\æ\ÌuR&\Å u$™€«÷€kN?„¨\ÇIN3”S\Ï3h/\\/\Ä\äaŒŸA¬$Ÿ\ë¥/ŸL\nÁ  \r\"ı\ã\n¿!1i\î-§=mÁğ\\©sµ\ÒO\â)7\Úè§Ÿs`rF¦°}\ëª\åwZ‚>Y—\ÄñŒ\ßú›eš¨>¦Ä˜¹\Òt,Á˜‘@{D£\rmıl\0\É\\ñA;D )\Çx\Ï\èg\áô\å9\Ü;F\ê%ƒ:¯\Öû\ä<\0mø®ö\ã^ğ|Ê½‚lƒ/î™«õ-L\n‘g\åH \ãAm ˆ{\ÊMG“\í †v6F	 \Ï\áª\Ø	\ÆB?É¢\r>u˜c¡\r\Ïøójd£R³N_=!\ä‚r®¦\Ôl\ã˜\0<ô0K\íÀ ƒ\Är ô£\Ìş!8W\ë½\ZARO&\Ä|b\'M|Ñ†+ğù\\mñA{ûa<Ÿ~–3G\Çk9cSŒ{—m€õ\0?§bR»jq\ÎDX…”CF9«ˆv†AQ\Îo\Ú1h\î)cP´\ç\Ø¿\\i—õ!‰¹˜ ÷ú—\'B€¬—<©ø\\ùM9~û\æ‰h<“ysŸ¾\ì‹YÖŠr0)`ò<ˆêˆ«\Ç\0ƒ¥Œö\Ôsü¦m•\ÓWÿ\\[\Ñ \è\ï3¹¦1aI£÷\ÙHš÷öMğ›r\ê\ãÒ§cu>pD ¼ZõŸ˜%\Ä-#£\"\áŠw/@\Ó«v4À—R 4\Ä\æB˜\ßÍ³	s.f®M˜\Ëñ‘{Hö\Ãğõü¶¾\é›ß¹\0Û·Æ¸6‚‘§\"N/¤Á¤)\ã$‚qŸD\Ğ\Ö>ú‘@H£®šõ>/>€{OA„_Ë¸2–s‡¥°™¬<&\æ¤ ‰\É2yÊ¨#\êŠr\ês%Si@!2\íğ[‚¹z²o¶s\ÆE»\ì»6™4…\Ø$­ŠTAŸJBJ¾B\à‡\ß\Öq”ô\Íş\ÜK8\íø\íb0R„‹`mlšš ‰Ó‹\áïŠ—\È$+/\Ê!\ßş\Zş\Ğ7\ë1\Ó÷\Ô\ë¯\n¡\ï\Ş\"Y\n›	ÁD˜¬0\n¸zŸ©Ç•\rL\ÑD+\"¸w¯i¥9\ê±$•¶Š\\û¥|ml&„dCH\Ê!†U\ì›.¿3I4mõkzI!€\éD!ñ£¯\n\ÚYÇ•q\è‡k®µ°ij‚<&®\å*g%›²0\î3B\\™\Z\"X_…\0\Ô+\Ô\\!@c¯\ß\Ò\ØT\0YZ\ç\ê ¾U_\Ó\È2ú¥¨‰V\Ï\èõY›q CˆAp1!Á!\Ä 8„‡ƒ\àbB‚Cˆ!p:ıı1¨º¬\Ôö\0\0\0\0IEND®B`‚'),(9,'LW','I','SAGITTARIUS','à¶°à¶±à·”',NULL,_binary '‰PNG\r\n\Z\n\0\0\0\rIHDR\0\0\0Z\0\0\0`\0\0\0Ie\É\0\0\0sRGB\0®\Î\é\0\0\0gAMA\0\0±üa\0\0\0	pHYs\0\0\Ã\0\0\Ã\Ço¨d\0\0\ËIDATx^\íš=’\Õ8F{ƒ\ìƒE°VÀ\ÈÉ‰II		\É\ØAS§k\Î\ÔW\ZÙ–lY\ÏoğWu\ëÉ¶~®®dw¿¼Şš¢ô$İ \'\é=I7\èIºAO\Òt\Ğß¾}{³¿MSAÿşıõ\å\å\åÍM¿~ız\ëÿ—/_^?~üøf=š:\â¯_¿>\èß¿¿şøñã­¿\0}÷\îİ¿ı\Ö\0ß£¿t\Ô\Ò\ÈÛ«‡~Dœ\êÏŸ?» –ö\áÃ‡j\ë\Ó\Ã@c–{\Ä>\0,\Ù(\Ñ ²=\Æ\Äô†54`\éğ\çÏŸÿ3ˆ£<°\n\ÏfE}úô©\ÚÎ’Y…SA¿ÿş­Ã¨„\Í3@––y4\î«j+Œ0)G44f@Š£R9˜%%„$½±²&6\Ã5\Ğ\Ùç½š\ZPtºôF–q\é\İŒ{KñÙ•ø£\Êğ±›‰8ªi ñT:½¶kKà¥œ4€\ïUz1¿ñ²mŒU7B\Ó@;ˆ/d\Ó\Ñk—\Êøœ\Ñ#ò§\çÄ—{\Â\Èğ4\r´ƒ\èY†RJ \Ö\×sücK/N\å\äò|\ïQ®¦i =¿öv\Şre\é\Í$¥·’®\É\çX\Ë\Ê\ë\Ñ4\Ğ W\Æc<,\Õ\nºôâµ³°}\\\ÛGöj\nh¼˜\ìİ¼Põô%\Ğ5/ŞŠ\ç\ä;²Á®i\nh½ri\Én\ÉØ™PX\'œV/N‘d\\NM\İsâ¨©&¸\ÆJå‰¢Å‹u·N\ÈM½w %hWH.óò\\|&´=šZ/Kì‘ •g(J/&v·zñLM\íÆµW\Æh%X\êÕ‹±\ÑG²‘š\ZGvs\Ê\ë½(\áú\ìŠ^œ:´G»Õ«,O\ìM\È/3xó\Ş\Ğ4C§ƒf“JP½r\ã\ã\ãNùYµf¬œ+?´\×\ŞøYzpy¢`\Åpn\Î\ï\"Øˆ¿ÄŒ\Ô\é ñ\ä#·¼†W/y,q:O =°\Î\Ö\é İ¸zß¸€\éic\Éjßª‘“sd­\ÓA¥G‹¥ce˜\àˆW“Ï¯\âÕ§‚\Ì\ZŒR¥¯\ÅuÂ„\çóšg[\ÏU\ÎÖ§‚v#\\Z\â©Ò‹¾%`[¦”\ác\ïig´N\í_óªÒ‹\Ş#½ºœA·Lò\nz	‚J/f\Ó\ÜOZ¶\á&üW„!–*½˜#\Ù^YO‚Î²4É³u\Zh\È@ñ¬T\é\ÅG>g.\Åh\Û`®¢\Ó@sc°nF„…ôb\Â\n hi³½Z\Ø@»@‘A0@@¦	r\ÍFh¾ùfx%oF»=\ZX´\ÇF\ÅLO4\ßı€5²Q::ˆ±.¶Œ|#dü\ÇôfÂ\ß{Dœ¡a1šÁo…Q\0j@\ìQ“9Z\Ã7C€»¬Kñ\İ!ÿŒ¥<e0½¯fi8hUûK\È\ÑS†\'L y\ïjq9u\ZèŒ£\Ø\ÑS\0`\r½sóø•u\Zh$Œø}D\ÆO	şŠ›_©i lR†À*7¿«|4\ÚÒ© \ËS\È(x®\åÁ\Ï\n:O{\áø\Únx°\Î#+\ä:´KŞ°¶\ß2„ú¬Ñ© ıº–¯\Éz\è\ìü2Gø¨\Å\égÒ© `\Êÿ\Ãğ´°Û—¼\Ú8M9\ÒÏ¨\ÓA³!–/-°}g»\nF¼Y>J§ƒÎ°‘J\Ø\å9Ø—&ÁW\îQŸV¥\ÓA¯)aç›› \ÇÃ£/;W\ĞCA£\Zl½X»ò7ŒV=4*a\ç‹\Î3\åjºh$lM\Ğ\Ï›\Õe@£ôl\íÿ6Ğ¥@£ö‘G¸’†ƒ\ÆuD¾bwŒ.”p0^2\0\Ïúğğ£“÷h\r\r€ğ‚Gcx\"€y<¾‘f“ózI\ÔcÉºQC@óš\Ìë±½ bl~ òuZ\Û\n\r”\å\\ı\ì±z\è\ÜÀ„\ÍyÃƒù\Å\ã.ù¸^û¸¤hƒUVƒÏ½\\-´Áµ}B<£>T«\×g#54\ß*\0]vP\Ğx;°\ìdø}om	€b5\0‚_&‡´õ‹v©\ãšg\Â\ç™à­—ú¬ÿ² Š\0(D\ïc:ƒ!H·€\ÆS~Ó›#P!®œD\ÓôG\ĞÖ›õc8\ÆH\r]Ko±ó	\Z\æ_ù)o}”Š\à¬\Ïv\Ï/ùKOö—û\Ök}\\c\Ô9RC@\ã\r”_;\Ë H\Óa\Óü:8\æıôÎš˜.D\ä\ê¡\êC@³[ \ÉG\İ\Èû´3\Z2\Z\Z/=4÷ƒ\àyü\ç~·@Œº¨\ÃID\0ujˆgN¨\âÚ°\È:1\ÃÚ¥A#;2­\0†)\ÒÀn€\È\êÆœ0\ÅsŸaL ib6@šrüª²_gh(\è-¥W§m&<\0‡òi	ˆxe™£ò\Ù\è\ÍnKSA³\äZZzWM€\Úu\Óc\æq\ïÑš\nz¯¶&\"E^ c=\å\ÎV3h:­§Ô–1<K±Î†¸™y,‡ø­\í-\İW\å5²\î¥2\Ùv¦\×\ÙW\Ê\Ö\ÆĞ¢&\ĞxË—e\Èò$Í½Ë“ûµeJ9¥Ys\Ê<šq¶vÀ{)\ë.’\ÏË´\âšûˆ2\\\'ƒ\Ü#¶\ÔšÑ€\â\Úc•¢au)wûô$ê²¾\Ú\0©_ˆ)<Œ¼^Ñ†ƒ\ÏgÖJ»ôeÛµ~d}¤ \ä~Ğª&\Ğz+pñ\ÄrÙ°”x.ˆ<s½Ö¡\Ú\0{Aô\0Êº\Ídó\Ü<\Ùv­\Ùıáš±\Ôl©	4b zlv\0\ÑqÁ¸´T\æe BÄŒy\äIù¼T\r´aºXÊ¤]\ÒÖFÿ\\]\Ùv­\\g[@Neø\\Sh\è\n\ËNqMZ\Øür­\Ñ1\Ãu\ĞqË“§6ÀĞ€\ãeHÛu³\Â\\u¹º²\íZ?¸¶-Çƒs† 5¦\Â¸2¬\Ğ!ü\È\ç\ÙQ@x¯6ÀV\ĞN2õÙ¶°T\ÛA^Ú¼Î´\Şn[z-i\'9†V5\åty\â­z¬ ª®\Ò\ëôÒ‚\ÌÁªV\Ğ9\áJø\ä±nA#û¸Î¾ñËµ²­dÀ½V5Ft\Ö\Î\ç±&‘*\ï\ç9Z¯A°\Ì\ËóÌ“\"/e\ĞR>òp¿V·÷ø­=§ö³yeP–\ÛR3\è[\Çtƒ¤ô$İ \'\é=I7\èIºAO\Ò\rz’nĞ“tƒ¢\×\×?w3>•<›¶\0\0\0\0IEND®B`‚'),(10,'LW','J','CAPRICORN','à¶¸à¶šà¶»',NULL,_binary '‰PNG\r\n\Z\n\0\0\0\rIHDR\0\0\0M\0\0\0W\0\0\0AD\ÈM\0\0\0sRGB\0®\Î\é\0\0\0gAMA\0\0±üa\0\0\0	pHYs\0\0\Ã\0\0\Ã\Ço¨d\0\0\n÷IDATx^\í—=²9„\ß¹‡\àœ€\à\ãc\ã\âbb\âqƒ\Ùı¾\Ü\nI-uk†G\ÄdD\Åt\ë·*•U\êy¹=±Œ\'i\'ğ$\í¤À_O\ÚÏŸ?o_¾|¹}şüù?ûúõ\ë\ï\Şû\à¯&\í\ãÇ·———¦½{÷\îö\ãÇ\ß#÷\âÕ“ö\íÛ·\Ûû÷\ïooŞ¼ùE„*\âY‚Ş¾}{ûô\é\Ó/•%‘´ğıû÷Sª|Õ¤”¤A Ï¤f\nsä²€¤>üo\rW\È{(i8Í¦\r\n3(TD°Š(}\Ã8Æ°~7cŒ\Å\ÃH\Ët\ÂH£–”$\İ)\Â6u]$®ö›Êª\Ï1=Zxi\éx>\ã(„@@+x A¦+\Ï\Ë\Z¼£¼T\'„\01¾3–wŒÛ—v~gqw\Òp\È@u\Zgm«F°¡=\"IAÁš¬\çÀ/\ãX\Ë«µ\Ì1ú5‹»“¦:L\'À©\Z$Á ÆµP\ëD&\\_ƒ q=S‘˜J\ÅÃ”f0g9=EHº\nö€xW­üf-¯RiÀS\ÅqS%\r51FC%«\ßO’¡2M\Õ#¬\Ô2ñ\Ò8In-‚Y±šŠ=˜¢	\Ö-ö„\Ä<•‡µ¾ñfğ\ÒÁù?‘gÌ€L1l50ˆr<kqHªû\È\Î`i8\Ú\ÎCB\ÌA\Ö\Z\Æ\ÒV‰:À\\Ç³¦)\ç§FšÅ¸™µ[¸Lš§š -\Õbğ8A89j¥6Ö™k\ç^\ì\İ;,Aÿj\İ—I3`$$€b¬s<C1 „$ò‚M06Ó}\êa¥±¯\ì\Ñ\Â¥µ<:Eú›ªë”3\İ<\Ó2\èU¹-\Ëñ«\ØR\Ó2=f \ßñª.ÁA@*}(©G\0ªj5u\ØKc=\Éş\ã¤=\"Kè¸©BJ“¾³7a=Ht\Ğ\Ñ\Ül#m½tN#`\çÒ€Pƒ_Ç´*$ÿ¨Dœ\Å\ÃI#X\ÇPŠ£”1µZ\È20\Zg:\Ï*\ÛI#N•’¨\Òúx\ÒW\ÂF*»¶­9Öª–A\Ô ¾\\÷\è?%Æ¸«uk„m¤e\êğ\ì\íd¤\Ì,P+\êL²x¹ñ¬gG\ä^ÁV\r ¤%lBLi\Çc5[\Ğ= \ì(ıı?ƒm¤´\×T´½‚ S¡\ZD±\ÆJ`\ä0S\n2V±´\Ñ5_o3‚’ ù¤\ä\ä\\U.“\éñ~[H£\éˆ\ßX™’”©\Ç8\ê\Î\Ù\ÓPÑ«c5\å\ÓfTY±…4\ÔÁIB–ªJ\ä\çcfkTºkö\È\Ïcnú¢­~şlKOA\0\Ö$³fñœ\ßk+ğ6­Š©Š®\È\à°\Ä\å¯¦\év\ÒRZ¯ÎŒ z+Q¬O\Ğ3µ\Ï\Ë	‚z€L”¿RK·“\Æ\Ég ½:\ÓsQh-Ø~\æ’ğ‚8S·F8M\Z§\Ã	b™vù\é1C˜\ë8ƒ´\Ş\é«a_Ó®I[9¸œ\"\Í:•†º€*¥ ğTi‡\"zj‚œÖ¾\Ìc­$\íÈ—U,“Æ©\á$¡ª>\ë\Ù\èS\"•¥ªF`-\×f<>\Ôz\×\ÚOÒ˜»K¤‘8¡ª’©\á0m5!0&×¬°Ÿõ*\ØÛ¹«õp„i\Ò\ØT ¯u²òL¡J®„A&c	””d-©\é)!(eôi\á\Õ\'RZ_\Øs¦I«\Å:‹ÿT¢Š€ \\O“	ÂT¢¢ZÄ°Ÿk.L“†cdŠòÄR-O\\R¬7¼c\nÏd\r›=\ÈiÕ®<¹\ËÁb¦Ÿ*ª\é!t\ÜñlªJ¶¤±–„­¤”~\Õ\ÃS…š‡vË¤\'\Æ\Éò¬ò\Ò\ìD`§-\Ó\Åú¥µc.k´§y¹/°}´\î*–ISM*CG\Ò1MRT£­~Ç©È„\Äk­\à\í«\Èy­şUœ^\Ò„“\Ì\Ó¶		–4\0AIN®Q%L«©\è>µ½Î›­“=œ&-\ëW%­\ÂO”LE•E»\Ï\ëJ)¯rMq\æ$lwQI¿z!\\\×\ê¿8\"\Í`\\@z-Ò™r^šõ1¬Óš\ã-û\0˜e\ä\n¶\æ7–i™H\Å@–Á×”b\Í\ìY\Â}ò’QÅ 5g[H˜\éUÑªMT	KpšD˜\ŞZ\ÖJUm\nz \ì\rœ\Ó;\Ül#\Ít:ª\ÅR†9©@ÿˆD`šù[k›\ÊJ³û~\ÛH\Ë\â~YwP‡\ê¬\Êq\Úy\ç\0D¦6¿BU\İYl#\r\àv¤”H\×!8U£\"-\ê*\Ç\â¥œJ\È¶’¦J8İ³p\r\È<«	ªJI•£¦,W3l%-O\àWağ¤©2S\Ï\"\ßRJ\Ö7\Æ{y06o\á¼4\Îb+i\0§t0\ë\ÌrFğGÀ¦©\ÙKÃ¬‡-\ÛA\ØN\Z08Œ:Ro\Èµ)•€õ\nµı£\Ú\Åz\Ìw,\ä\ã\Ãh\Î*\îB\ZH\Ç1\'UpÀPa%K£İš–°t‰\Ùq«¸iÀ\â;2”@ZA&5‚4\ÕÁ/¨ÄŸ\Ä]Iœ6Dd\ÊZ¯Z¢§\å\íx/õ¬\àî¤­uš\Êy›BX\ïs\â\Ñ8$úƒRü˜¼Ö€ˆXwò«\è’Æ©rº4Ö»\ÕfÁzÖ¨Y@ò=\ëØ™Ï.icH²†p\Ò\íG«µŠ4‚`~[Šd\\Ş”;»ø†_«i\ß%–$&pk\È\Â^MbAU+v\æt_º¤œ\ê ¥øE%üzÃ© ˆñ&ôÓ€\Óã™¾<I\×\Zİ‚µ~±vK¡ŒK\Ë}z}<\'X»¶¡I\Z‹ŠH’\ØÀwûHaU§\Âx–`\É8\ßjO\Ğo ¬	\Ñ\ì‘\nŒ\Ãş¼dz}´\ÖeMbXQÿ4IB-˜\íª%÷C\äƒO\Ğ>r2\ç°\Ï\à3JuA·\ÌÏ½l¹kÔŸh’¦CœŠaS\"1\Ö66\ä—~•l\ã—9‰œ\ÛCö\'i¬\Éz¼sˆôa<C¿¦±¾Ì’Æº#õ\'š¤!H\æ—wN”w6T‰¦Ï’É´Û–kpª#0\Ç`*i¼³/¿‚õØõmg\rÀû,i9n„.i83,¬¥£œ,m`¿\Äeª0\Ç~Œw\Öq\ÖJ\Ö\Ïg•Dû\Ñ\Î~´Ó¦ZX\Ğ_I£\r«ûù%º¤	\â4Zù\î)1\Æ\r[3··F\îY­Î·¸‡\àYe§OÎ©¶‚C\Òşf °\Ö!^Å4N€M‰\nQ‘\'Xû[*J´Ö¤´C9-dO\Zc´µ\æŒ\Ğ%\\\'\ç5\Ş+¬g•Ôœ§°µ$-k•ı\Â\Ë$\Çf\à\ÖÑ´$·öa\Æ9¼\ç\Åd\Û\Í\ŞZq‚…,²À6\Æ\áx‚v\Ö\0¬SŒ•ú\és|ö³_\î‹\"r,Yı@U\Ïy8r$(Çœ&Iõûª\Ê\Z\Ç91H‰ón`À@@’\" \Õñ\Ù\Ïsª\0¤ô\ÕÀ\æKB>¢’†1÷iNÊ*tª“€wašWR\Ò^2’4~\×B¯Ÿv\Õ\Ïs5a¬¼\ë\ï)\ÒZ$€<a6aõ†qlˆ	út‚şLI¡†\ã²&\ÚRÿ\ãj? ]bx\ÆO\Ê	{¥2S –k\è\Í^œÍ´€°tD’pSM`[Á\0\Ú\Ó)æ²–dd¿$Q™’¦}(Ğ–¾(\0‡w\Ö5«\Ü¡\Ù\ëb8¨t\rÌuJH\" –4\Äñµß½ñ\èS™øc?DHb\îÍ»¤\0\Çc%õx\ÇF\èö² \à\0yš8œNˆlç·’*h¯ó‹ÓµŸ6ö\Çü‘0‘ıXİ—µˆ%¡Ì­ı½øcJŸh\âI\Ú	<I;\'iË¸\İş×’H|W\Ùğ¨\0\0\0\0IEND®B`‚'),(11,'LW','K','AQUARIUS','à¶šà·”à¶¸à·Šà¶·',NULL,_binary '‰PNG\r\n\Z\n\0\0\0\rIHDR\0\0\0F\0\0\0W\0\0\0¹¤3º\0\0\0sRGB\0®\Î\é\0\0\0gAMA\0\0±üa\0\0\0	pHYs\0\0\Ã\0\0\Ã\Ço¨d\0\0\ÎIDATx^\í\Ú;’\É…a6\È>XK`³ttdTT\Ä\Ñ\ØA_ûúò\ß\ë–õ\ê\Î\Êblú˜¹e\Æ\Ûı„»Gdu¿{z\Ã&Şˆ9‡óıû÷§oß¾ı.ııõ\×sıŸ€‡óó\çÏ§w\ï\Ş=\Ëû÷\ïŸ\ëR\İ\ßÿı\\÷\ãÇg²<\ÆCC\éÓ§O\ÏD|şüù¹ì©Œ¨}ö9\n\Ï1Œ\ÎkÀ»ºğõ\ë\×ÿ‘s¤\çü\ÄL\"ò’_¿~ı®yzúò\å\Ës¶£ğPbx\0ƒ?~üø»\æÿ3‰\Ékş5\Ä\äD’®ò‡Ë¡\Üsdy1[^Às&Q\Ği5ó\Ğx1y\Æ46R¦W\ä)+YG\à!\ÄDB§Œ\ãYy\æšú<‚8œ˜B£»J	8\ï‘tKÀ\Èq|\'Fbet§N\ån»%\ä£/t+%¦O¼£r!Ty=•C‰)\év*¿³AD¡\å¶ûHcJ¬¡\Ó\'\"„S}q\Z…Ã‰\éb×©T^!\ßyÒ¬;\Z‡\ë\ßV\Ê<Q\Ê7!\n¡Â¥K^\å›õ—¾#ğ0b\Öo¥>\á_\Õ\á\á\Ãx(œf\è¬ù\èH<4\ÇÌ‹]\'\Ï	k¸‰Ã‰)d±~L\"\åa‡S’„¼g^\è\"\å!#‘B ;L!‘Bx\â\æÏœG\áb¦±	RJ®]â„2B¼b3\ì\Âİ‰Ym¿ø{®\ÄxŸeˆ¬.ƒG\á\î\ÄdX\Ç2£3´#º\\’‡\Ì\Ğ*üf\İ8Œ˜iX\×~\áÁğ¼¡ğ\êÈ¸\ä\Èd|Wb$\ÜiXÆ©\ß\ÊÑ†¨\î5„\'Uö<\â\Ãòn\Ä\Ì\İf\èj\ì5¢!æ¨­\ãş^¸1%U²~\0ò\n\í<G˜M²„›:\í…Û„±³ÿ=\ÉÙ˜n¶‰0x­Æ—«\È$§|´7v\'¦“Å®ó€iŒP.\İIxO\ëDJ&É…•º{`Wb\n!»2	:%úLOXÛ¶¼®ş\Ö\İ»“¢[ù—ğ;½\æ–U\áˆŒsŞ¥]s\íİˆ\ébø-`¸<±E\æ5(t\×$ÿZ\ìFL\áòR_Š¼\Æú{bb\ì:\å\î•/Á\Ú\äRR¿»s¯]»ó\ä\ÚJ\Ğ/\Å.\Ät\Z^£¼\ç\î­0·5\Ö>\ìz-v!¦\ËW‰0Q–÷\È;4\Ã\Ëe‰dßf^^‹]‰¡¼\İdÀJRŠs}»Mf\Ì*\êµ\ë»5AF^©¯º?š˜	²µ\Ë/aƒŒ­<Rû\Ç³\"\Ècò\n\ã§ ³vı/…¢>$1Ó½o)	ÿq\Ä\ØYŠ%ˆ\Úó\èÜ‚ù\×üC½°1¹ò– I2}­\'	\'ó˜o\Óó}\Ï\ÍØ…HA»&¤¦Â‰:\î®#\Ê9[¢\\£ÿ\Ö\\ó*P\İ×‚°1\İ%<ƒ\ß^”O¹·Š\Ó\rYˆ­k=±1—vN(ñÀHıWÉ³¦w\nÅ¼i\Ï0‚İˆvAG\0iÖ»\Ç7Ú®\Ä\Ø\Õv\Ò÷„pj­Z{aWb€K§ğ\Ş\î„j!t¯\rØ(¤\îA\Î$\å!{b`’\ã}8#\åŞ¿ıÜ˜\ä0ä¥¹€—ô\ÙAH\îw%\ìreÔµá¥Ÿşsü½òÖŠ»v|5¨\ã	\èõ…\Ì\ì{\Ó\ç^EŒã™²\É%\è#¼V£Ï‰<\ÊK&^E]\Å\í&”¯ıX\äEF”ñI^s\îO¹¯ñœkõ»HLJ\äa\í(ƒ„\Ä\Ü]\í)aœò^°\îK\Ğ\×ù58»B\Óõ½gddx\íH\è\ßÉˆö\Ş}\0şSp’\Æ3ª#\×S]$ \0ID?$2œx\'\Úôı\Ís\Îsx\ÛL\Ây(Ï›ÿE¥m\æ\ïkˆ\è³\Í\ê×¾[¸H1™g„0P\Ô\ç!\ê\Ê7$rRRŸŒ0¦§vc=g(Ö‡B\ÂFyB\ã&¬³>t5ÿ%œ$Æ¢&2)\Ö=3l“wXL¹SG{’s§Au\Ä8†ôŒPkF\Ìj(Ìº°ELsX+RO\á$13–r&\Ä4…#,C,ª­ö\Æ!	ôW\Ï)»†RÊš\Ó\æ\Ëcò\n\ïõ\Û2tÖ…s\Ä\ÌùN\á$12\Ådm\'0\Û\\\ë=·”Q\'d\Ú\0\Ï<!<\Õ\Õf¾\ÂôQ§=±\Ş\Ú\Ö\Â\ÑóN\ÈI(W1)Ï¨:\Ï	\Æ\Îz\ï[0WJ6W˜m\êW	\Ûj\ßj[u\İ\ÂYbV”S\n¡½WLP>\Ïyn\"(|\Íqw+“‹\Û\0\åkvö^¸™˜{\"·$!\áEÄœR\'I\Îdz\Õ\êekÌ¹U7%\ßúë¸µ,ò\Â-}\Ï\áE¡$\ã¯ñONN+§¨+‰\ÂZnl§\Z0°ùˆõ\æ)D@Ÿ9We\äÈ…\Æ\è;õ¹7CùŸ»¨\ÌS‚|y;GL\Ê3$DL¨\ì©/u[\Ä\Ô?\ïQ\×Iz\rn&¦K\Ã	¬FÀT\ì1y`;¹×s‹\Ç@\è9û\\ƒ›ˆ\Éå¹¤…¼3\è1?G\äYú«\Ï\Ë&1›¡{‰˜\éŞr\æh#¯ÁMÄ¤xŠY,¥(d·#‚\ÚAy\æs4NŸB‰˜)“lsÎµ\ê\æ\êó\ZIf_‹«‰\á	¬\äM¦€÷\È\èD;cY•\Õn\Ü$®ñC‡Ö¥Kóš\ê\Òix	7yeW\Ì:J\ÛF ƒRı´‘\ê<™P×œ\ëz\Ê\Ú\×q…öLş Ÿ:m\ë\\—p1ÿ&¼soÄœÀ1\'ğF\Ì&şGNzZ\Ú0NŒ\0\0\0\0IEND®B`‚'),(12,'LW','L','PISCES','à¶¸à·“à¶±',NULL,_binary '‰PNG\r\n\Z\n\0\0\0\rIHDR\0\0\0[\0\0\0\\\0\0\03\É!\0\0\0sRGB\0®\Î\é\0\0\0gAMA\0\0±üa\0\0\0	pHYs\0\0\Ã\0\0\Ã\Ço¨d\0\0uIDATx^\í™1’\Ô:Egƒ\ìƒE°VÀ\È\'\'&%%$$cM©~]„İ¶[Ò›nÆ·\ê•İ¶,YGWOò\Ì\Ó\åT™NØ…:a\ê„]¨v¡\îö¯_¿.?~üx‰G\×\İ\Â~~~¾<==ı>|x¹÷ó\ç\ÏÿJ>\îö·o\ß^€\n÷Ó§O—ÏŸ?_>~üxy÷\î\İ\àß¿ÿRşQtW°š0\Û:˜\ß_¾|ùc@ˆGpút\Ø\ä\\bKÀğ÷\ï\ß/_¿~ı\ßÉ¤%QwA¸gM‡-Ä­é®«œ\ÒÁ\Ü_S\å÷\îk¨$\âšó„º´\ë\04u\\ƒj”m\íT›EÄšC½¿¦½n\İ\Ó\Ök©6À\Z\ïPnY<\ïE¥°M\'D;Í½>J¬\ÖI»k‹l¥Jaã²„ù\Ùk{\Ä\Ì`\'²%Rùº9¾æ¾¼6¦³Ni\á³mS\×\ÈT¦¤#»{\È\å%°L\'\é°rl:±Ì–c\Ê\áÒ£[¼v‹X­Rg\ãJe:\Ñ\İKefˆ\Ê-b\å—\ça\Ø8‹>ò’º¶Í—ºŒ\ë\Â7\ÕÌ–\ïT	ü0l_r-p\rep(\0\éˆÏ´ùX7“^(gU²ı*\à‡{–PF›\ÊuS‰y|\ÏNc”*\ßd£\Ü\0ˆ¸g\ä€\àZ*sfÀlñ¾¼°6Õ\Ô\Ísö\È\"\Ã Ğ©%\Çò<õ\àjw&[õİ…,\ÉY´¾\Çhu%H°[A\ÇÚo}\í\Ñ^/pœm{Á\Ù\è:3Cİ«QN\Ã6M\Ï\Å K3\È\Ü±O¶½Š´…ºa# ‰\0\îVµ\ĞóCµ\ìQ\Ö5\"5mil\Ä\Ô3ÿ\n¢§¸\Úú\Ò\å\î`Œ%÷‘)¬\âU\Ã`#à¶©\0\×÷@\Ï\r@\Ú°zDQ\Ï\r…­p[»\èõl©ps\Î\Z\"¡÷\î¬{\ÖÂ¨¦ÀV	\Ç÷¨MS\ÈÅ¹×•\ÖÓ³À\ï\ÑT\Øh\ä48¡F¸SP\Ç\ì¿N‡\r:BŒõeJò_`½;\ßq\æ®d:l¤ûz¶„krû–n¿E¾c\ï\î\æšJ`»˜\Í\Ú^	ªg¡tE*™\å\î\Ø\îgm¯F,”\íş½÷\ãlI%°qŠ˜1Ms]\èY\äx7\Îh¿`{T9M{·€kr\×Cô.–8Ú¿j¤©İ*ƒî±P¢t\å8ù1Å±\ç\Ã•ÁFºe–»Qû\ÕˆAK—÷\ÔW\n;§ú,wûb\ä\\\\\Ùûu˜³\æVà¥°‘\Î\ëYÈ¶”\ëCp/t\ëº5‡—\ÃN\ç\Íú[D;ƒ€XË¿\0\ÄÁ\Üó9ò6\ïIp\İo†[\ÌRù‰M\Ìúb(õ\çú\0¼6§·ò½ö\ÄQ³LƒnÀ\é\Ì·N\É-\å€fı^ß‚\Í{9`¸˜ò9;,s\äks\Z\ì\ì\ìV\Ìø²Ì­f\î»Mc€Z’\Ï\\s­é¦­{KS\ÓHû	T\ÜÁ@\èú®VI°´\çû,¹\Ò{{ òşkƒ¶¤\é9›\Î9M\Ş-ni\ĞhKxy\ß÷V+\Ëc”=º‹4\Ò*?pö(¹;Xs˜`s!\ÖñmŞı•[\ÙI—H!¸šúÖ¶bK\ŞM\Ç\'\ÔL{3T\n\á0\İFY`\ÖtÍ…F\ëb·€\Ù~\Ïz\Êa«t9ğqŞ‘ü·W\é\âTº\ØÁ\Ò#°¤Wƒ\èd»w\Å]K\×1{tg\æ\áV®#@\Î]Êµm_^¶:n\Êô\Âù­\Ğu³©\Ã:[1¶™mÿÓ°S\0N·\ã¾[>\éı¨2K\Ê4c¼\Ø\Ê\0\İÜºW.‚\Ğ\×D[–#\ŞlE\Ç[\è\\Û³˜&Ä­Ê²o¶F:• \Ïs}\r¼q±\Ü\åi\ã\Í\ÃVK‹)Áo\á\r`\Î\ŞOou´ü^=\ì\àÊ‚\Ú\Â7öººB\r»\é„ı2ƒpt1­\Ğ?û\Ş56\Î\"w2µY9ğ\Ñ46¹À\äR2ª\ÑÀT\Ú!/\ÓÆ¨´1k\'‚¦Àn)\"ap\îŸW9g ü½W _‰$\Ç^ñ¼\ë\ÑwÙ«)iw°\ã«\rw\Â/8~;\0\\÷œ\à\Ş^Q¶¬—ß»†\ÃÎ©\í÷r\În0¿	\\\É}!g@Šgó\ã…-\Ïp­ı\Û	×¨\'\ë\Êk„\î\Í2(\ï\ÖPØ¼$À\ç\'°×bgøM0B\ä÷Z\Î\äº÷ü\Ò[r4©\ÅOzŞƒú)Cyü\æ\Üÿ\ÜĞ¦¢>‚û¼ûh\r…\rH^·\æ8‚\äh‡G!r\Î.)a\ç¹3—H·R\Â¸\åm*\Î}6M0JSœ+\è \çtN\è: NU]ˆ¸— R\\÷^S\Çóœ›b\0\Ç9Ğ¸‡ö\Âfpx\ï‘\Z\n\ÙY \ĞI\0\ã›@spóµé›€ó	,ay\\£½°\Û6Fh8l —7€¯pL{\à7®‰Šc;\Ô\Í9¡£y®Sùœ¢]~¾\åy®]x{5¶\Â!8V§¤¼\Çq©\\\np–k#E½„\â~\ÂuÆ©¶.#ËŒ\Ò4Ø§ş\Ö	»Pe°™¾\æZ#§7y’P\äNò¦‹k;­¹\ï\'\ï/µC¸ğrŸòÖm\ÎVlò `\è89\æ¢($h.\Îs‘\å\\P.fŞ·\êğy‚\ëÈ²\\\ãY\ÊV/‡M\'p\Â\æ˜p\Ùøœ{õ\Ü)p0Q\î·÷p¶¢¾µ\í\æh•\Ã\Æqœ—\Ùñ„-P‚k¹»Ğk²\Ò } Ú·nÚ®\Êags… EyÀ˜—u:€ø½¦-\ØÀ\Ôc\İ\Ù\îL½š³\ÛO((s,\Â\Ù<\Ë5\Ï\×Í»¶“\Ï+Ú¤\îl{kğFªv\æ\ìT\Â\Æq„Pœú\0æš‹\ç\ç\\C¶Ã pnø,÷\0œÏ¾iØ€\å\Ü1ò>\ç\æ^\ÛiÃºs= ò\Ù\Ù*ƒ\0±&\0gj@º.\Éû­¼‘up\îõJ•\Â~\ë:a\ê„]¨v¡NØ…:a\ê„]¨v™.—ß±_8Ê -,\0\0\0\0IEND®B`‚');
/*!40000 ALTER TABLE `zodiacs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'lottery_new'
--
/*!50003 DROP PROCEDURE IF EXISTS `get_data_for_xml` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `get_data_for_xml`(in in_ticket_code text, in in_draw_no text)
BEGIN
select distinct * from (
	select g.known_name, g.known_name_sinhala, g.org_index_code, dc.day_color, dc.next_day, nd.day_color as next_day_color, z.english, d.*, w.* from lottery_new.games g
	join lottery_new.draws d on g.int_short_code = d.int_game_code
	join lottery_new.day_codes dc on d.draw_day = dc.day and d.int_game_code = dc.int_game_code
	join lottery_new.zodiacs z on d.super_no = z.int_zodiac_code and d.int_game_code = z.int_game_code
	join lottery_new.day_codes nd on dc.next_day = nd.day and d.int_game_code = nd.int_game_code
	join lottery_new.winners w on  d.int_game_code = w.int_game_code and d.draw_no = w.draw_no and d.draw_date = w.draw_date
	where g.int_short_code = in_ticket_code and d.draw_no = in_draw_no
)m;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `get_day_code_by_ticket_day` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `get_day_code_by_ticket_day`(in ticket_code text, in day_name text)
BEGIN
	select * from lottery_new.day_codes
    where int_game_code = ticket_code and upper(day) = upper(day_name);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `get_prize_tier_by_game` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `get_prize_tier_by_game`(in in_game_code text, in num_cnt int, in let_cnt int, in sym_cnt int, in sp_cnt int)
BEGIN
	SELECT * FROM lottery_new.prizing_tiers where
    int_game_code = in_game_code and num_count = num_cnt and letter_count = let_cnt and symbol_count = sym_cnt and special_count = sp_cnt;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `json_get_winning_nos` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `json_get_winning_nos`(in in_ticket_code text, in in_draw_no text)
BEGIN

if in_ticket_code = 'LW'
then
-- LAGNA
select distinct * from (
	select
	wn.id,
	wn.int_game_code, 
	wn.type,
	wn.no,
	wn.description,
	wn.code,
	case
	when wn.code = 'WinningNo1' then d.no1
	when wn.code = 'WinningNo2' then d.no2 
	when wn.code = 'WinningNo3' then d.no3 
	when wn.code = 'WinningNo4' then d.no4 
	when wn.code = 'WinningNo5' then d.no5 
	when wn.code = 'WinningNo6' then d.no6 
	when wn.code = 'Lagna' then z.english 
	when wn.code = 'S1' then d.special_no 
	end as no_value 
	from winning_numbers wn
	join draws d 
	on wn.int_game_code = d.int_game_code and d.draw_no = in_draw_no
	left join zodiacs z
	on d.super_no = z.int_zodiac_code and z.int_game_code = wn.int_game_code 
	where wn.int_game_code = in_ticket_code
	order by wn.id
)m;
    
elseif in_ticket_code = 'KP'
then
-- KAPRUKA
select distinct * from (
	select
	wn.id,
	wn.int_game_code, 
	wn.type,
	wn.no,
	wn.description,
	wn.code,
	case
	when wn.code = 'WinningNo1' then d.no1
	when wn.code = 'WinningNo2' then d.no2 
	when wn.code = 'WinningNo3' then d.no3 
	when wn.code = 'WinningNo4' then d.no4 
	when wn.code = 'WinningNo5' then d.no5 
	when wn.code = 'WinningNo6' then d.no6 
	when wn.code = 'EnglishLetter' then d.super_no
	when wn.code = 'SuperNumber' then d.special_no 
	end as no_value 
	from winning_numbers wn
	join draws d 
	on wn.int_game_code = d.int_game_code and d.draw_no = in_draw_no
	where wn.int_game_code = in_ticket_code
	order by wn.id
)m;

end if;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `rpt_get_all_lot_summary` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `rpt_get_all_lot_summary`(in in_ticket_code text, in in_draw text)
BEGIN

if in_ticket_code = 'LW'
then
-- LAGNA WASANA
select distinct * from (
	select dp.prize_code, dp.prize_value, dp.winner_count, dp.prize_description, dp.prize_value * dp.winner_count as amount, ifnull(dp2.no4_zod_count, 0) as no4_zod_count, ifnull(dp3.no4_count, 0) as no4_count, 
		g.known_name, ifnull(w.special_winner_count, 0) as special_winner_count, g.special_prize, d.draw_no, d.draw_date, d.draw_day, d.no1, d.no2, d.no3, d.no4, d.no5,
		d.no6, d.super_no, d.special_no, d.today_super, d.next_super, d.total_sold_tickets, d.main_payout, d.special_payout, d.main_payout + d.special_payout as total_payout,
		d.status from draw_prizes dp
	join lottery_new.draws d on dp.int_game_code = d.int_game_code and dp.draw_no = d.draw_no
	join lottery_new.games g ON d.int_game_code = g.int_short_code 
    left outer join  ( select int_game_code, draw_no, winner_count as no4_zod_count from lottery_new.draw_prizes where prize_code = '1') dp2 
			on d.int_game_code = dp2.int_game_code and d.draw_no = dp2.draw_no
    left outer join  ( select int_game_code, draw_no, winner_count as no4_count from lottery_new.draw_prizes where prize_code = '2') dp3 
			on d.int_game_code = dp3.int_game_code and d.draw_no = dp3.draw_no
	left outer join ( select int_game_code, draw_no, count(*) as special_winner_count from lottery_new.winners where cast(prize_tier as unsigned) >= 10
			group by int_game_code, draw_no) w on d.int_game_code = w.int_game_code
	WHERE dp.int_game_code = in_ticket_code AND dp.draw_no = in_draw
)m 
order by cast(m.prize_code as unsigned) asc;
    
elseif in_ticket_code = 'KP'
then
-- KAPRUKA
select distinct * from (
	-- select dp.prize_code, dp.prize_value, dp.main_count as winner_count, (dp.prize_value * dp.winner_count) + ((dp.main_count - dp.winner_count) * g.retail_price) as amount, dp.prize_description, ifnull(dp2.no4_let_sup_count, 0) as no4_let_sup_count, ifnull(dp3.no4_let_count, 0) as no4_let_count, 
	select dp.prize_code, dp.prize_value, dp.winner_count, dp.prize_value * dp.winner_count as amount, dp.prize_description, ifnull(dp2.no4_let_sup_count, 0) as no4_let_sup_count, ifnull(dp3.no4_let_count, 0) as no4_let_count, 
		g.known_name, d.draw_no, d.draw_date, d.draw_day, d.no1, d.no2, d.no3, d.no4, d.no5,
		d.no6, d.super_no as letter, d.special_no as bonus_no, d.today_super, d.next_super, d.total_sold_tickets, d.main_payout as total_payout,
		d.status from draw_prizes dp
	join lottery_new.draws d on dp.int_game_code = d.int_game_code and dp.draw_no = d.draw_no
	join lottery_new.games g ON d.int_game_code = g.int_short_code 
    left outer join  ( select int_game_code, draw_no, main_count as no4_let_sup_count from lottery_new.draw_prizes where prize_code = '1') dp2 
			on d.int_game_code = dp2.int_game_code and d.draw_no = dp2.draw_no
    left outer join  ( select int_game_code, draw_no, main_count as no4_let_count from lottery_new.draw_prizes where prize_code = '2') dp3 
			on d.int_game_code = dp3.int_game_code and d.draw_no = dp3.draw_no
	WHERE dp.int_game_code = in_ticket_code AND dp.draw_no = in_draw
)m 
order by cast(m.prize_code as unsigned) asc;
    
end if;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `rpt_get_e_lot_summary` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `rpt_get_e_lot_summary`(in in_ticket_code text, in in_draw text)
BEGIN

if in_ticket_code = 'LW'
then
-- LAGNA WASANA
select distinct * from (
	select dp.prize_code, dp.prize_value, dp.e_count as winner_count, dp.prize_description, dp.prize_value * dp.e_count as amount, ifnull(dp2.no4_zod_count, 0) as no4_zod_count, ifnull(dp3.no4_count, 0) as no4_count, 
		g.known_name, ifnull(w.special_winner_count, 0) as special_winner_count, g.special_prize, d.draw_no, d.draw_date, d.draw_day, d.no1, d.no2, d.no3, d.no4, d.no5,
		d.no6, d.super_no, d.special_no, d.today_super, d.next_super, d.total_sold_tickets, d.main_payout, d.special_payout, d.main_payout + d.special_payout as total_payout,
		d.status from draw_prizes dp
	join lottery_new.draws d on dp.int_game_code = d.int_game_code and dp.draw_no = d.draw_no
	join lottery_new.games g ON d.int_game_code = g.int_short_code 
    left outer join  ( select int_game_code, draw_no, winner_count as no4_zod_count from lottery_new.draw_prizes where prize_code = '1' and e_count > 0) dp2 
			on d.int_game_code = dp2.int_game_code and d.draw_no = dp2.draw_no
    left outer join  ( select int_game_code, draw_no, winner_count as no4_count from lottery_new.draw_prizes where prize_code = '2' and e_count > 0) dp3 
			on d.int_game_code = dp3.int_game_code and d.draw_no = dp3.draw_no
	left outer join ( select int_game_code, draw_no, count(*) as special_winner_count from lottery_new.winners where ticket_type = 'E'
			group by int_game_code, draw_no) w on d.int_game_code = w.int_game_code
	WHERE dp.int_game_code = in_ticket_code AND dp.draw_no = in_draw
)m 
order by cast(m.prize_code as unsigned) asc;
    
elseif in_ticket_code = 'KP'
then
-- KAPRUKA
select distinct * from (
	select dp.prize_code, dp.prize_value, dp.e_count as winner_count, dp.prize_description, dp.prize_value * dp.e_count as amount, ifnull(dp2.no4_let_sup_count, 0) as no4_let_sup_count, ifnull(dp3.no4_let_count, 0) as no4_let_count, 
		g.known_name, d.draw_no, d.draw_date, d.draw_day, d.no1, d.no2, d.no3, d.no4, d.no5,
		d.no6, d.super_no as bonus_no, d.special_no as letter, d.today_super, d.next_super, d.total_sold_tickets, d.main_payout as total_payout,
		d.status from draw_prizes dp
	join lottery_new.draws d on dp.int_game_code = d.int_game_code and dp.draw_no = d.draw_no
	join lottery_new.games g ON d.int_game_code = g.int_short_code 
    left outer join  ( select int_game_code, draw_no, winner_count as no4_let_sup_count from lottery_new.draw_prizes where prize_code = '1' and e_count > 0) dp2 
			on d.int_game_code = dp2.int_game_code and d.draw_no = dp2.draw_no
    left outer join  ( select int_game_code, draw_no, winner_count as no4_let_count from lottery_new.draw_prizes where prize_code = '2' and e_count > 0) dp3 
			on d.int_game_code = dp3.int_game_code and d.draw_no = dp3.draw_no
	WHERE dp.int_game_code = in_ticket_code AND dp.draw_no = in_draw
)m 
order by cast(m.prize_code as unsigned) asc;
    
end if;
    
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `rpt_get_main_draw_summary_by_ticket_draw` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `rpt_get_main_draw_summary_by_ticket_draw`(in in_ticket_code text, in in_draw_no text)
BEGIN
if in_ticket_code = 'LW'
then
-- LAGNA
select distinct * from (
	SELECT g.known_name,
		d.draw_no,
		d.draw_date,
		d.draw_day,
		d.no1,
		d.no2,
		d.no3,
		d.no4,
		d.no5,
		d.no6,
		d.special_no,
		d.super_no,
		d.today_super,
		d.next_super,
		d.total_sold_tickets,
		d.main_payout,
		d.special_payout,
		d.main_payout + d.special_payout as total_payout,
		d.status,
		symbol
	FROM lottery_new.draws d
		join lottery_new.zodiacs z ON 
		 d.super_no = z.int_zodiac_code 
		join lottery_new.games g ON 
		 d.int_game_code = g.int_short_code 
	WHERE 
		 d.int_game_code = in_ticket_code
		 AND d.draw_no = in_draw_no
)m;
         
elseif in_ticket_code = 'KP'
then
-- KAPRUKA
select distinct * from (
	SELECT g.known_name,
		d.draw_no,
		d.draw_date,
		d.draw_day,
		d.no1,
		d.no2,
		d.no3,
		d.no4,
		d.no5,
		d.no6,
		d.special_no as bonus_no,
		d.super_no as letter,
		d.today_super,
		d.next_super,
		d.total_sold_tickets,
		d.main_payout as total_payout,
		d.status
	FROM lottery_new.draws d
		join lottery_new.games g ON 
		 d.int_game_code = g.int_short_code 
	WHERE 
		 d.int_game_code = in_ticket_code
		 AND d.draw_no = in_draw_no
)m;
         
	end if;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `rpt_get_prize` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `rpt_get_prize`(in in_ticket_no text, in in_draw_no text)
BEGIN

if in_ticket_no = 'LW'
then
-- LAGNA WASANA
    Select distinct * from (
		SELECT int_game_code, draw_no, prize_description, prize_code, prize_value, winner_count, winner_count * prize_value as amount FROM lottery_new.draw_prizes dp
        where dp.draw_no = in_draw_no and dp.int_game_code = in_ticket_no
		union
		Select int_game_code, draw_no, concat(g.special_prize,'/= SPECIAL PRIZE') as des, '9999' as prize_code, g.special_prize as special, d.special_winner_count, g.special_prize * d.special_winner_count as amount from lottery_new.draws d
		join games g on d.int_game_code = g.int_short_code
		where d.draw_no = in_draw_no and d.int_game_code = in_ticket_no
	)m
	order by m.prize_code asc;

elseif in_ticket_no = 'KP'
then
-- KAPRUKA
    Select distinct * from (
		SELECT int_game_code, draw_no, prize_description, prize_code, prize_value, winner_count, winner_count * prize_value as amount FROM lottery_new.draw_prizes dp
        where dp.draw_no = in_draw_no and dp.int_game_code = in_ticket_no
	)m
	order by cast(m.prize_code as UNSIGNED) asc;

end if;

END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `rpt_get_p_lot_summary` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `rpt_get_p_lot_summary`(in in_ticket_code text, in in_draw text)
BEGIN
select distinct * from (
	select dp.prize_code, dp.prize_value, dp.winner_count, dp.prize_description, dp.prize_value * dp.print_count as amount, ifnull(dp2.no4_zod_count, 0) as no4_zod_count, ifnull(dp3.no4_count, 0) as no4_count, 
		g.known_name, ifnull(w.special_winner_count, 0) as special_winner_count, g.special_prize, d.draw_no, d.draw_date, d.draw_day, d.no1, d.no2, d.no3, d.no4, d.no5,
		d.no6, d.super_no, d.special_no, d.today_super, d.next_super, d.total_sold_tickets, d.main_payout, d.special_payout, d.main_payout + d.special_payout as total_payout,
		d.status from draw_prizes dp
	join lottery_new.draws d on dp.int_game_code = d.int_game_code and dp.draw_no = d.draw_no
	join lottery_new.games g ON d.int_game_code = g.int_short_code 
    left outer join  ( select int_game_code, draw_no, winner_count as no4_zod_count from lottery_new.draw_prizes where prize_code = '1') dp2 
			on d.int_game_code = dp2.int_game_code and d.draw_no = dp2.draw_no
    left outer join  ( select int_game_code, draw_no, winner_count as no4_count from lottery_new.draw_prizes where prize_code = '2') dp3 
			on d.int_game_code = dp3.int_game_code and d.draw_no = dp3.draw_no
	left outer join ( select int_game_code, draw_no, count(*) as special_winner_count from lottery_new.winners
			group by int_game_code, draw_no) w on d.int_game_code = w.int_game_code
	WHERE dp.int_game_code = in_ticket_code AND dp.draw_no = in_draw
    )m;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `rpt_get_result_sheet_summary` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `rpt_get_result_sheet_summary`(in in_ticket_code text, in in_draw_no text)
BEGIN
	if in_ticket_code = 'LW'
    then
    -- LAGNA WASANA
    select distinct * from (
		select g.known_name, g.known_name_sinhala, dc.day as draw_day, dc.day_sinhala as draw_day_sinhala, dc.next_day, dc.next_day_sinhala, d.no1, d.no2, d.no3,
			d.no4, d.no5, d.no6, d.special_no, d.special_winner_count, d.today_super, d.next_super, d.total_winners, d.total_price, d.total_prize,
			d.status, z.english, z.sinhala, z.symbol, p.*, DATE_ADD(p.draw_date, INTERVAL 1 DAY) AS next_draw_date
		from lottery_new.draws d
			join lottery_new.zodiacs z on d.super_no = z.int_zodiac_code 
			join lottery_new.games g on d.int_game_code = g.int_short_code
			join (
				select int_game_code, draw_no, draw_date,
					sum(case when prize_code = 1 then winner_count else 0 end) as '1',
					sum(case when prize_code = 2 then winner_count else 0 end) as '2',
					sum(case when prize_code = 3 then winner_count else 0 end) as '3',
					sum(case when prize_code = 4 then winner_count else 0 end) as '4',
					sum(case when prize_code = 5 then winner_count else 0 end) as '5',
					sum(case when prize_code = 6 then winner_count else 0 end) as '6',
					sum(case when prize_code = 7 then winner_count else 0 end) as '7',
					sum(case when prize_code = 8 then winner_count else 0 end) as '8',
					sum(case when prize_code = 9 then winner_count else 0 end) as '9',
					sum(case when prize_code = 10 then winner_count else 0 end) as '10',
					sum(case when prize_code = 11 then winner_count else 0 end) as '11',
					sum(case when prize_code = 12 then winner_count else 0 end) as '12',
					sum(case when prize_code = 13 then winner_count else 0 end) as '13',
					sum(case when prize_code = 14 then winner_count else 0 end) as '14',
					sum(case when prize_code = 15 then winner_count else 0 end) as '15'
				from lottery_new.draw_prizes
				group by int_game_code, draw_no, draw_date
			) p on d.int_game_code = p.int_game_code and d.draw_no = p.draw_no and d.draw_date = p.draw_date
			join (select 1 as t_id, int_game_code, day, day_sinhala, next_day, next_day_sinhala from day_codes) dc on d.int_game_code = dc.int_game_code and d.draw_day = dc.day
		where 
			 d.int_game_code = in_ticket_code and d.draw_no = in_draw_no
	)m;
             
             
	elseif in_ticket_code = 'KP'
    then
        -- KAPRUKA
    select distinct * from (
        select g.known_name, g.known_name_sinhala, dc.day as draw_day, dc.day_sinhala as draw_day_sinhala, dc.next_day, dc.next_day_sinhala, d.no1, d.no2, d.no3,
			d.no4, d.no5, d.no6, d.special_no as bonus_no, d.super_no as letter, d.today_super, d.next_super, d.total_winners, d.total_price, d.total_prize,
			d.status, p.*, DATE_ADD(p.draw_date, INTERVAL 1 DAY) AS next_draw_date
		from lottery_new.draws d
			join lottery_new.games g on d.int_game_code = g.int_short_code
			join (
				select int_game_code, draw_no, draw_date,
					sum(case when prize_code = 1 then winner_count else 0 end) as '1',
					sum(case when prize_code = 2 then winner_count else 0 end) as '2',
					sum(case when prize_code = 3 then winner_count else 0 end) as '3',
					sum(case when prize_code = 4 then winner_count else 0 end) as '4',
					sum(case when prize_code = 5 then winner_count else 0 end) as '5',
					sum(case when prize_code = 6 then winner_count else 0 end) as '6',
					sum(case when prize_code = 7 then winner_count else 0 end) as '7',
					sum(case when prize_code = 8 then winner_count else 0 end) as '8',
					sum(case when prize_code = 9 then winner_count else 0 end) as '9',
					sum(case when prize_code = 10 then winner_count else 0 end) as '10',
					sum(case when prize_code = 11 then winner_count else 0 end) as '11',
					sum(case when prize_code = 12 then winner_count else 0 end) as '12',
					sum(case when prize_code = 13 then winner_count else 0 end) as '13',
					sum(case when prize_code = 14 then winner_count else 0 end) as '14',
					sum(case when prize_code = 15 then winner_count else 0 end) as '15'
				from lottery_new.draw_prizes
				group by int_game_code, draw_no, draw_date
			) p on d.int_game_code = p.int_game_code and d.draw_no = p.draw_no and d.draw_date = p.draw_date
			join (select 1 as t_id, int_game_code, day, day_sinhala, next_day, next_day_sinhala from day_codes) dc on d.int_game_code = dc.int_game_code and d.draw_day = dc.day
		where 
			 d.int_game_code = in_ticket_code and d.draw_no = in_draw_no
	)m;
	
    end if;
        
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `rpt_get_winners` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `rpt_get_winners`(in in_ticket_code text, in in_draw text)
BEGIN
if in_ticket_code = 'LW'
then
-- LAGNA WASANA
    select distinct * from (
	select g.known_name, 
    case 
		when p.org_prize_code >= 10 then 10
	else p.org_prize_code end as prize_tier, 
    
    case 
		when p.org_prize_code >= 10 then 'Rs. 50000.00'
	else p.prize_description end as prize_description,  
    
    case 
		when p.org_prize_code >= 10 then 50000
	else p.prize_value end as prize_value,
    
    d.today_super, d.draw_no, d.draw_date, w.agent_code, w.ticket_no, w.agent_name_en, w.agent_name_sin_ttf, w.agent_name_tm, w.agent_adrs_en, w.agent_adrs_sin_ttf, w.agent_adrs_tm
	from lottery_new.games g
	left outer join lottery_new.prizing_tiers p on g.int_short_code = p.int_game_code
	left outer join lottery_new.draws d on g.int_short_code = d.int_game_code
	left outer join lottery_new.winners w on d.int_game_code = w.int_game_code and d.draw_no = w.draw_no and p.org_prize_code = w.prize_tier and d.draw_date = w.draw_date
	where g.int_short_code = in_ticket_code and d.draw_no = in_draw and (p.org_prize_code in ('1', '2') or p.org_prize_code >= 10) and w.agent_code is not null
)m;

elseif in_ticket_code = 'KP'
then
-- KAPRUKA
    select distinct * from (
	select g.known_name, p.org_prize_code as prize_tier, p.prize_description, p.prize_value, d.today_super, d.draw_no, d.draw_date, w.agent_code, w.ticket_no, w.agent_name_en, w.agent_name_sin_ttf, w.agent_name_tm, w.agent_adrs_en, w.agent_adrs_sin_ttf, w.agent_adrs_tm
	from lottery_new.games g
	left outer join lottery_new.prizing_tiers p on g.int_short_code = p.int_game_code
	left outer join lottery_new.draws d on g.int_short_code = d.int_game_code
	left outer join lottery_new.winners w on d.int_game_code = w.int_game_code and d.draw_no = w.draw_no and p.org_prize_code = w.prize_tier and d.draw_date = w.draw_date
	where g.int_short_code = in_ticket_code and d.draw_no = in_draw and p.org_prize_code in ('1', '2', '3', '4', '5')
)m;
end if;
    
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `xml_get_data` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `xml_get_data`(in in_ticket_code text, in in_draw_no text)
BEGIN
	select g.known_name, g.known_name_sinhala, g.org_index_code, dc.day_color, dc.next_day, nd.day_color as next_day_color, z.english, d.*, w.* from lottery_new.games g
	left outer join lottery_new.draws d on g.int_short_code = d.int_game_code
	left outer join lottery_new.day_codes dc on d.draw_day = dc.day and d.int_game_code = dc.int_game_code
	left outer join lottery_new.zodiacs z on d.super_no = z.int_zodiac_code and d.int_game_code = z.int_game_code
	left outer join lottery_new.day_codes nd on dc.next_day = nd.day and d.int_game_code = nd.int_game_code
	left outer join lottery_new.winners w on  d.int_game_code = w.int_game_code and d.draw_no = w.draw_no and d.draw_date = w.draw_date
	where g.int_short_code = in_ticket_code and d.draw_no = in_draw_no;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `xml_get_winners` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `xml_get_winners`(in in_ticket_code text, in in_draw_no text)
BEGIN
    select g.known_name, g.known_name_sinhala, g.org_index_code, dc.day_color, DATE_ADD(d.draw_date, INTERVAL 1 DAY) AS next_draw_date, dc.next_day, nd.day_color as next_day_color, z.english, d.*, w.* from lottery_new.games g
	left outer join lottery_new.draws d on g.int_short_code = d.int_game_code
	left outer join lottery_new.day_codes dc on d.draw_day = dc.day and d.int_game_code = dc.int_game_code
	left outer join lottery_new.zodiacs z on d.super_no = z.int_zodiac_code and d.int_game_code = z.int_game_code
	left outer join lottery_new.day_codes nd on dc.next_day = nd.day and d.int_game_code = nd.int_game_code
	left outer join lottery_new.winners w on  d.int_game_code = w.int_game_code and d.draw_no = w.draw_no and d.draw_date = w.draw_date
	where g.int_short_code = in_ticket_code and d.draw_no = in_draw_no;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-08-01 14:14:20
