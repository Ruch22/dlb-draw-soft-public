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
INSERT INTO `day_codes` VALUES (1,'LW','Tuesday','‡∂Ö‡∂ü‡∑Ñ‡∂ª‡∑î‡∑Ä‡∑è‡∂Ø‡∑è','LWT','40','Wednesday','‡∂∂‡∂Ø‡∑è‡∂Ø‡∑è','Red'),(2,'LW','Wednesday','‡∂∂‡∂Ø‡∑è‡∂Ø‡∑è','LWW','41','Thursday','‡∂∂‡∑ä‚Äç‡∂ª‡∑Ñ‡∑É‡∑ä‡∂¥‡∂≠‡∑í‡∂±‡∑ä‡∂Ø‡∑è','Green'),(3,'LW','Thursday','‡∂∂‡∑ä‚Äç‡∂ª‡∑Ñ‡∑É‡∑ä‡∂¥‡∂≠‡∑í‡∂±‡∑ä‡∂Ø‡∑è','LTH','42','Friday','‡∑É‡∑í‡∂ö‡∑î‡∂ª‡∑è‡∂Ø‡∑è','Brown'),(4,'LW','Friday','‡∑É‡∑í‡∂ö‡∑î‡∂ª‡∑è‡∂Ø‡∑è','LWF','50','Saturday','‡∑É‡∑ô‡∂±‡∑É‡∑î‡∂ª‡∑è‡∂Ø‡∑è','Dark Blue'),(5,'LW','Saturday','‡∑É‡∑ô‡∂±‡∑É‡∑î‡∂ª‡∑è‡∂Ø‡∑è','LSA','44','Sunday','‡∂â‡∂ª‡∑í‡∂Ø‡∑è','Light Blue'),(6,'LW','Sunday','‡∂â‡∂ª‡∑í‡∂Ø‡∑è','LWS','04','Monday','‡∑É‡∂≥‡∑î‡∂Ø‡∑è','Purple'),(7,'LW','Monday','‡∑É‡∂≥‡∑î‡∂Ø‡∑è','LMO','43','Tuesday','‡∂Ö‡∂ü‡∑Ñ‡∂ª‡∑î‡∑Ä‡∑è‡∂Ø‡∑è','Yellow'),(8,'KP','Sunday','‡∂â‡∂ª‡∑í‡∂Ø‡∑è','KPS','06','Monday','‡∑É‡∂≥‡∑î‡∂Ø‡∑è','Yellow'),(9,'KP','Monday','‡∑É‡∂≥‡∑î‡∂Ø‡∑è','KPM','46','Tuesday','‡∂Ö‡∂ü‡∑Ñ‡∂ª‡∑î‡∑Ä‡∑è‡∂Ø‡∑è','Green'),(10,'KP','Tuesday','‡∂Ö‡∂ü‡∑Ñ‡∂ª‡∑î‡∑Ä‡∑è‡∂Ø‡∑è','KPT','08','Wednesday','‡∂∂‡∂Ø‡∑è‡∂Ø‡∑è','Light Pink'),(11,'KP','Wednesday','‡∂∂‡∂Ø‡∑è‡∂Ø‡∑è','KPW','47','Thursday','‡∂∂‡∑ä‚Äç‡∂ª‡∑Ñ‡∑É‡∑ä‡∂¥‡∂≠‡∑í‡∂±‡∑ä‡∂Ø‡∑è','Light Blue'),(12,'KP','Thursday','‡∂∂‡∑ä‚Äç‡∂ª‡∑Ñ‡∑É‡∑ä‡∂¥‡∂≠‡∑í‡∂±‡∑ä‡∂Ø‡∑è','KTH','48','Friday','‡∑É‡∑í‡∂ö‡∑î‡∂ª‡∑è‡∂Ø‡∑è','Orange'),(13,'KP','Friday','‡∑É‡∑í‡∂ö‡∑î‡∂ª‡∑è‡∂Ø‡∑è','KPF','09','Saturday','‡∑É‡∑ô‡∂±‡∑É‡∑î‡∂ª‡∑è‡∂Ø‡∑è','Light Brown'),(14,'KP','Saturday','‡∑É‡∑ô‡∂±‡∑É‡∑î‡∂ª‡∑è‡∂Ø‡∑è','KSA','49','Sunday','‡∂â‡∂ª‡∑í‡∂Ø‡∑è','Red');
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
) ENGINE=InnoDB AUTO_INCREMENT=3156 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `draw_prizes`
--

LOCK TABLES `draw_prizes` WRITE;
/*!40000 ALTER TABLE `draw_prizes` DISABLE KEYS */;
INSERT INTO `draw_prizes` VALUES (2064,'LW','4238','2024-08-01','1',4687919.6,'4 NOS, ZODIAC SIGN',0,0,0,0),(2065,'LW','4238','2024-08-01','2',1000000,'4 NOS',1,1,0,0),(2066,'LW','4238','2024-08-01','3',20000,'3 NOS, ZODIAC SIGN',21,21,0,0),(2067,'LW','4238','2024-08-01','4',2000,'3 NOS',216,215,1,0),(2068,'LW','4238','2024-08-01','5',400,'2 NOS, ZODIAC SIGN',813,813,0,0),(2069,'LW','4238','2024-08-01','6',200,'2 NOS',9090,9077,13,0),(2070,'LW','4238','2024-08-01','7',120,'1 NO, ZODIAC SIGN',10310,10291,19,0),(2071,'LW','4238','2024-08-01','8',40,'1 NO',112997,112817,178,0),(2072,'LW','4238','2024-08-01','9',40,'ZODIAC SIGN',35283,35233,50,0),(2073,'KP','1702','2024-08-01','1',536301297.8,'4 NOS, ENGLISH LETTER, SUPER NO',0,0,0,0),(2074,'KP','1702','2024-08-01','2',10000000,'4 NOS, ENGLISH LETTER',0,0,0,0),(2075,'KP','1702','2024-08-01','3',10000000,'4 NOS, SUPER NO',0,0,0,0),(2076,'KP','1702','2024-08-01','4',2000000,'4 NOS',1,1,0,1),(2077,'KP','1702','2024-08-01','5',200000,'3 NOS, ENGLISH LETTER',4,4,0,4),(2078,'KP','1702','2024-08-01','6',4000,'3 NOS',107,107,0,114),(2079,'KP','1702','2024-08-01','7',2000,'2 NOS, ENGLISH LETTER',262,262,0,262),(2080,'KP','1702','2024-08-01','8',200,'2 NOS',6092,6086,6,6305),(2081,'KP','1702','2024-08-01','9',200,'1 NO, ENGLISH LETTER',3617,3607,10,3617),(2082,'KP','1702','2024-08-01','10',40,'1 NO',93054,92818,236,95637),(2083,'KP','1702','2024-08-01','11',40,'ENGLISH LETTER',15726,15698,28,15726),(2084,'KP','1702','2024-08-01','12',40,'SUPER NO',12657,9832,29,12657),(2124,'LW','4239','2024-08-02','1',4910899.2,'4 NOS, ZODIAC SIGN',0,0,0,0),(2125,'LW','4239','2024-08-02','2',1000000,'4 NOS',1,1,0,0),(2126,'LW','4239','2024-08-02','3',20000,'3 NOS, ZODIAC SIGN',15,15,0,0),(2127,'LW','4239','2024-08-02','4',2000,'3 NOS',211,211,0,0),(2128,'LW','4239','2024-08-02','5',400,'2 NOS, ZODIAC SIGN',825,825,0,0),(2129,'LW','4239','2024-08-02','6',200,'2 NOS',8989,8977,12,0),(2130,'LW','4239','2024-08-02','7',120,'1 NO, ZODIAC SIGN',10157,10148,9,0),(2131,'LW','4239','2024-08-02','8',40,'1 NO',111544,111427,116,0),(2132,'LW','4239','2024-08-02','9',40,'ZODIAC SIGN',34871,34837,34,0),(2133,'KP','1703','2024-08-02','1',536506545.8,'4 NOS, ENGLISH LETTER, SUPER NO',0,0,0,0),(2134,'KP','1703','2024-08-02','2',10000000,'4 NOS, ENGLISH LETTER',0,0,0,0),(2135,'KP','1703','2024-08-02','3',10000000,'4 NOS, SUPER NO',0,0,0,0),(2136,'KP','1703','2024-08-02','4',2000000,'4 NOS',0,0,0,0),(2137,'KP','1703','2024-08-02','5',200000,'3 NOS, ENGLISH LETTER',5,5,0,5),(2138,'KP','1703','2024-08-02','6',4000,'3 NOS',108,108,0,109),(2139,'KP','1703','2024-08-02','7',2000,'2 NOS, ENGLISH LETTER',236,235,1,244),(2140,'KP','1703','2024-08-02','8',200,'2 NOS',6064,6052,12,6171),(2141,'KP','1703','2024-08-02','9',200,'1 NO, ENGLISH LETTER',3584,3573,11,3779),(2142,'KP','1703','2024-08-02','10',40,'1 NO',90646,90451,195,92770),(2143,'KP','1703','2024-08-02','11',40,'ENGLISH LETTER',15609,15582,27,15609),(2144,'KP','1703','2024-08-02','12',40,'SUPER NO',12647,9381,16,12647),(2175,'LW','4240','2024-08-03','1',5131000.4,'4 NOS, ZODIAC SIGN',0,0,0,0),(2176,'LW','4240','2024-08-03','2',1000000,'4 NOS',1,1,0,0),(2177,'LW','4240','2024-08-03','3',20000,'3 NOS, ZODIAC SIGN',17,17,0,0),(2178,'LW','4240','2024-08-03','4',2000,'3 NOS',202,202,0,0),(2179,'LW','4240','2024-08-03','5',400,'2 NOS, ZODIAC SIGN',778,777,1,0),(2180,'LW','4240','2024-08-03','6',200,'2 NOS',8552,8536,16,0),(2181,'LW','4240','2024-08-03','7',120,'1 NO, ZODIAC SIGN',9682,9671,10,0),(2182,'LW','4240','2024-08-03','8',40,'1 NO',106580,106461,118,0),(2183,'LW','4240','2024-08-03','9',40,'ZODIAC SIGN',33265,33212,53,0),(2184,'KP','1704','2024-08-03','1',536707643,'4 NOS, ENGLISH LETTER, SUPER NO',0,0,0,0),(2185,'KP','1704','2024-08-03','2',10000000,'4 NOS, ENGLISH LETTER',0,0,0,0),(2186,'KP','1704','2024-08-03','3',10000000,'4 NOS, SUPER NO',0,0,0,0),(2187,'KP','1704','2024-08-03','4',2000000,'4 NOS',0,0,0,0),(2188,'KP','1704','2024-08-03','5',200000,'3 NOS, ENGLISH LETTER',4,4,0,5),(2189,'KP','1704','2024-08-03','6',4000,'3 NOS',94,94,0,97),(2190,'KP','1704','2024-08-03','7',2000,'2 NOS, ENGLISH LETTER',277,275,2,291),(2191,'KP','1704','2024-08-03','8',200,'2 NOS',5625,5614,11,5737),(2192,'KP','1704','2024-08-03','9',200,'1 NO, ENGLISH LETTER',3462,3454,8,3617),(2193,'KP','1704','2024-08-03','10',40,'1 NO',86979,86772,207,88821),(2194,'KP','1704','2024-08-03','11',40,'ENGLISH LETTER',14826,14780,46,14826),(2195,'KP','1704','2024-08-03','12',40,'SUPER NO',12038,9110,34,12038),(2229,'LW','4241','2024-08-04','1',5341053.6,'4 NOS, ZODIAC SIGN',1,1,0,0),(2230,'LW','4241','2024-08-04','2',1000000,'4 NOS',0,0,0,0),(2231,'LW','4241','2024-08-04','3',20000,'3 NOS, ZODIAC SIGN',14,14,0,0),(2232,'LW','4241','2024-08-04','4',2000,'3 NOS',163,163,0,0),(2233,'LW','4241','2024-08-04','5',400,'2 NOS, ZODIAC SIGN',667,666,1,0),(2234,'LW','4241','2024-08-04','6',200,'2 NOS',6954,6944,10,0),(2235,'LW','4241','2024-08-04','7',120,'1 NO, ZODIAC SIGN',7992,7975,17,0),(2236,'LW','4241','2024-08-04','8',40,'1 NO',87396,87249,146,0),(2237,'LW','4241','2024-08-04','9',40,'ZODIAC SIGN',27256,27202,53,0),(2238,'KP','1705','2024-08-04','1',536899785.8,'4 NOS, ENGLISH LETTER, SUPER NO',0,0,0,0),(2239,'KP','1705','2024-08-04','2',10000000,'4 NOS, ENGLISH LETTER',0,0,0,0),(2240,'KP','1705','2024-08-04','3',10000000,'4 NOS, SUPER NO',0,0,0,0),(2241,'KP','1705','2024-08-04','4',2000000,'4 NOS',0,0,0,0),(2242,'KP','1705','2024-08-04','5',200000,'3 NOS, ENGLISH LETTER',2,2,0,2),(2243,'KP','1705','2024-08-04','6',4000,'3 NOS',101,101,0,102),(2244,'KP','1705','2024-08-04','7',2000,'2 NOS, ENGLISH LETTER',161,161,0,161),(2245,'KP','1705','2024-08-04','8',200,'2 NOS',4625,4605,20,4760),(2246,'KP','1705','2024-08-04','9',200,'1 NO, ENGLISH LETTER',2787,2776,11,2787),(2247,'KP','1705','2024-08-04','10',40,'1 NO',70687,70474,213,72634),(2248,'KP','1705','2024-08-04','11',40,'ENGLISH LETTER',12180,12141,39,12180),(2249,'KP','1705','2024-08-04','12',40,'SUPER NO',9707,7607,20,9707),(2499,'KP','1706','2024-08-07','1',537056166.6,'4 NOS, ENGLISH LETTER, SUPER NO',0,0,0,0),(2500,'KP','1706','2024-08-07','2',10000000,'4 NOS, ENGLISH LETTER',0,0,0,0),(2501,'KP','1706','2024-08-07','3',10000000,'4 NOS, SUPER NO',0,0,0,0),(2502,'KP','1706','2024-08-07','4',2000000,'4 NOS',0,0,0,0),(2503,'KP','1706','2024-08-07','5',200000,'3 NOS, ENGLISH LETTER',4,4,0,4),(2504,'KP','1706','2024-08-07','6',4000,'3 NOS',82,81,1,84),(2505,'KP','1706','2024-08-07','7',2000,'2 NOS, ENGLISH LETTER',182,181,1,189),(2506,'KP','1706','2024-08-07','8',200,'2 NOS',4601,4586,15,4706),(2507,'KP','1706','2024-08-07','9',200,'1 NO, ENGLISH LETTER',2857,2845,12,3000),(2508,'KP','1706','2024-08-07','10',40,'1 NO',70617,70413,204,72284),(2509,'KP','1706','2024-08-07','11',40,'ENGLISH LETTER',11985,11943,42,11985),(2510,'KP','1706','2024-08-07','12',40,'SUPER NO',9793,7291,32,9793),(2511,'LW','4242','2024-08-07','1',3000000,'4 NOS, ZODIAC SIGN',0,0,0,0),(2512,'LW','4242','2024-08-07','2',1000000,'4 NOS',1,1,0,0),(2513,'LW','4242','2024-08-07','3',20000,'3 NOS, ZODIAC SIGN',12,12,0,0),(2514,'LW','4242','2024-08-07','4',2000,'3 NOS',162,162,0,0),(2515,'LW','4242','2024-08-07','5',400,'2 NOS, ZODIAC SIGN',653,651,2,0),(2516,'LW','4242','2024-08-07','6',200,'2 NOS',6982,6968,14,0),(2517,'LW','4242','2024-08-07','7',120,'1 NO, ZODIAC SIGN',7944,7931,13,0),(2518,'LW','4242','2024-08-07','8',40,'1 NO',87362,87223,139,0),(2519,'LW','4242','2024-08-07','9',40,'ZODIAC SIGN',27321,27265,56,0),(2715,'KP','1707','2024-08-08','1',537212547.4,'4 NOS, ENGLISH LETTER, SUPER NO',0,0,0,0),(2716,'KP','1707','2024-08-08','2',10000000,'4 NOS, ENGLISH LETTER',0,0,0,0),(2717,'KP','1707','2024-08-08','3',10000000,'4 NOS, SUPER NO',0,0,0,0),(2718,'KP','1707','2024-08-08','4',2000000,'4 NOS',0,0,0,0),(2719,'KP','1707','2024-08-08','5',200000,'3 NOS, ENGLISH LETTER',3,3,0,3),(2720,'KP','1707','2024-08-08','6',4000,'3 NOS',79,79,0,82),(2721,'KP','1707','2024-08-08','7',2000,'2 NOS, ENGLISH LETTER',162,161,1,171),(2722,'KP','1707','2024-08-08','8',200,'2 NOS',4626,4616,10,4712),(2723,'KP','1707','2024-08-08','9',200,'1 NO, ENGLISH LETTER',2794,2782,12,2936),(2724,'KP','1707','2024-08-08','10',40,'1 NO',70380,70148,232,71997),(2725,'KP','1707','2024-08-08','11',40,'ENGLISH LETTER',12070,12037,33,12070),(2726,'KP','1707','2024-08-08','12',40,'SUPER NO',9761,7234,41,9761);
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
  `act_no1` varchar(3) DEFAULT NULL,
  `act_no2` varchar(3) DEFAULT NULL,
  `act_no3` varchar(3) DEFAULT NULL,
  `act_no4` varchar(3) DEFAULT NULL,
  `draw_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=326 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `draws`
--

LOCK TABLES `draws` WRITE;
/*!40000 ALTER TABLE `draws` DISABLE KEYS */;
INSERT INTO `draws` VALUES (62,'KP','1701',NULL,NULL,'actual',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,536301297.8,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),(142,'LW','4237',NULL,NULL,'actual',NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,4687919.6,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL,NULL),(216,'LW','4238','2024-08-01','Thursday','actual','14','19','24','26','','','B','210998',4,4687919.6,4910899.199999999,'421800001 - 421857600',55654,909,40,557449,168735,5710719.6,11363600,50.065566536131556,0.8969430387353822,1,NULL,NULL,NULL,NULL,NULL),(217,'KP','1702','2024-08-01','Thursday','actual','29','31','63','72','','','E','16',1,536301297.8,536506545.8,'481650001 - 481703100',51197,1150,40,513120,131520,558507817.8,10551280,51.407468038665414,0,1,NULL,NULL,NULL,NULL,NULL),(222,'LW','4239','2024-08-02','Friday','actual','23','01','34','32','','','H','201337',3,4910899.199999999,5131000.399999999,'509000001 - 509057391',54966,593,40,550253,166616,5933699.2,11075240,49.63734863780843,0.6815046896609378,1,NULL,NULL,NULL,NULL,NULL),(223,'KP','1703','2024-08-02','Friday','actual','34','25','07','53','','','K','36',1,536506545.8,536707643,'091650001 - 091702500',50175,993,40,502743,128899,558713065.8,8589680,42.714070608640995,0,1,NULL,NULL,NULL,NULL,NULL),(227,'LW','4240','2024-08-03','Saturday','actual','31','38','46','62','','','B','179445',4,5131000.399999999,5341053.6,'445700001 - 445755734',52450,633,40,525133,159081,6153800.4,10721240,50.08845378218471,0.9521397436458955,1,'46','38','31','62',NULL),(228,'KP','1704','2024-08-03','Saturday','actual','14','45','57','67','','','Y','29',1,536707643,536899785.8,'491050001 - 491100997',47911,1247,40,480357,123305,558914163,8101120,42.16197536415624,0,1,'57','45','14','67',NULL),(232,'LW','4241','2024-08-04','Sunday','actual','05','17','43','49','','','C','179522',3,5341053.6,3000000,'045400001 - 045446800',43006,719,40,430779,130446,6363853.6,13299773.6,76.3139196664647,0.8705159722270585,1,'05','49','17','43','2024-08-04 18:00:00'),(233,'KP','1705','2024-08-04','Sunday','actual','02','14','32','59','','','J','38',1,536899785.8,537056166.5999999,'061200001 - 061242591',38977,1182,40,390952,100250,559106305.8,6311360,40.358918741942745,0,1,'14','59','02','32','2024-08-04 18:30:00'),(260,'KP','1706','2024-08-07','Wednesday','actual','15','25','35','36','','','D','25',1,537056166.5999999,537212547.3999999,'061200001 - 061242591',38977,1182,40,390952,100121,559262686.6,6679400,42.71240459186805,0,1,'15','25','35','36','2024-08-07 15:56:33'),(261,'LW','4242','2024-08-07','Wednesday','actual','15','25','35','45','','','C','124655',3,3000000,3172311.6,'045400001 - 045446800',43006,719,40,430779,130440,4022800,8912200,50.850900345652875,0.8705159722270585,1,'15','25','35','45','2024-08-07 16:03:23'),(282,'KP','1707','2024-08-08','Thursday','actual','12','32','45','61','','','E','12',1,537212547.3999999,537368928.1999998,'061200001 - 061242591',38977,1182,40,390952,99875,559419067.4,6412440,41.00528965192658,0,1,'12','45','32','61','2024-08-08 13:27:16');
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
-- Table structure for table `file_paths`
--

DROP TABLE IF EXISTS `file_paths`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `file_paths` (
  `id` int NOT NULL AUTO_INCREMENT,
  `type` varchar(45) DEFAULT NULL,
  `ip` varchar(45) DEFAULT NULL,
  `path` varchar(255) DEFAULT NULL,
  `username` varchar(45) DEFAULT NULL,
  `password` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `file_paths`
--

LOCK TABLES `file_paths` WRITE;
/*!40000 ALTER TABLE `file_paths` DISABLE KEYS */;
INSERT INTO `file_paths` VALUES (1,'PACKAGE','192.168.101.146','\\\\192.168.101.146\\Users\\Public\\Documents\\Package Files','dlbadmin','dlb@123'),(2,'XML','192.168.101.146','\\\\192.168.101.146\\Users\\Public\\Documents\\XML Files','dlbadmin','dlb@123');
/*!40000 ALTER TABLE `file_paths` ENABLE KEYS */;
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
INSERT INTO `games` VALUES (1,'Lagna Wasanawa','‡∂Ω‡∂ú‡∑ä‡∂± ‡∑Ä‡∑è‡∑É‡∂±‡∑è‡∑Ä','LW','LW','0325',40.00,1,100001,231250,1,3000000,62,10,1,50000),(2,'Kapruka','‡∂ö‡∂¥‡∑ä‡∂ª‡∑î‡∂ö','KP','KP','234',40.00,1,NULL,NULL,1,150000000,75,10,1,0);
/*!40000 ALTER TABLE `games` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `live`
--

DROP TABLE IF EXISTS `live`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `live` (
  `id` int NOT NULL AUTO_INCREMENT,
  `date` date DEFAULT NULL,
  `is_live` varchar(1) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `live`
--

LOCK TABLES `live` WRITE;
/*!40000 ALTER TABLE `live` DISABLE KEYS */;
/*!40000 ALTER TABLE `live` ENABLE KEYS */;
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
INSERT INTO `prizing_tiers` VALUES (1,'LW','1',NULL,'Cash','Jackpot','4 NOS, ZODIAC SIGN',3344623.2,4,0,1,0,1),(2,'LW','2',NULL,'Cash','Rs. 1000000.00','4 NOS',1000000,4,0,0,0,1),(3,'LW','3',NULL,'Cash','Rs. 20000.00','3 NOS, ZODIAC SIGN',20000,3,0,1,0,1),(4,'LW','4',NULL,'Cash','Rs. 2000.00','3 NOS',2000,3,0,0,0,1),(5,'LW','5',NULL,'Cash','Rs. 400.00','2 NOS, ZODIAC SIGN',400,2,0,1,0,1),(6,'LW','6',NULL,'Cash','Rs. 200.00','2 NOS',200,2,0,0,0,1),(7,'LW','7',NULL,'Cash','Rs. 120.00','1 NO, ZODIAC SIGN',120,1,0,1,0,1),(8,'LW','8',NULL,'Cash','Rs. 40.00','1 NO',40,1,0,0,0,1),(9,'LW','9',NULL,'Cash','Rs. 40.00','ZODIAC SIGN',40,0,0,1,0,1),(10,'LW','10',NULL,'Cash','Rs. 50000.00','SECOND CHANCE',50000,0,0,0,1,0),(11,'LW','11',NULL,'Cash','Rs. 50040.00','ZODIAC SIGN, SECOND CHANCE',50040,0,0,1,1,0),(12,'LW','12',NULL,'Cash','Rs. 50040.00','1 NO, SECOND CHANCE',50040,1,0,0,1,0),(13,'LW','13',NULL,'Cash','Rs. 50120.00','1 NO, ZODIAC SIGN, SECOND CHANCE',50120,1,0,1,1,0),(14,'LW','14',NULL,'Cash','Rs. 50200.00','2 NOS, SECOND CHANCE',50200,2,0,0,1,0),(15,'LW','15',NULL,'Cash','Rs. 50400.00','2 NOS, ZODIAC SIGN, SECOND CHANCE',50400,2,0,1,1,0),(16,'LW','16',NULL,'Cash','Rs. 52000.00','3 NOS, SECOND CHANCE',52000,3,0,0,1,0),(17,'LW','17',NULL,'Cash','Rs. 70000.00','3 NOS, ZODIAC SIGN, SECOND CHANCE',70000,3,0,1,1,0),(18,'LW','18',NULL,'Cash','Rs. 1050000.00','4 NOS, SECOND CHANCE',1050000,4,0,0,1,0),(19,'LW','19',NULL,'Cash','Jackpot + Second Chance','4 NOS, ZODIAC SIGN, SECOND CHANCE',3332012,4,0,1,1,0),(20,'KP','1',NULL,'Cash','Jackpot','4 NOS, ENGLISH LETTER, SUPER NO',537525308.9999998,4,1,0,1,1),(21,'KP','2',NULL,'Cash','Rs. 10000000.00','4 NOS, ENGLISH LETTER',10000000,4,1,0,0,1),(22,'KP','3',NULL,'Cash','Rs. 10000000.00','4 NOS, SUPER NO',10000000,4,0,0,1,1),(23,'KP','4',NULL,'Cash','Rs. 2000000.00','4 NOS',2000000,4,0,0,0,1),(24,'KP','5',NULL,'Cash','Rs. 200000.00','3 NOS, ENGLISH LETTER',200000,3,1,0,0,1),(25,'KP','6',NULL,'Cash','Rs. 4000.00','3 NOS',4000,3,0,0,0,1),(26,'KP','7',NULL,'Cash','Rs. 2000.00','2 NOS, ENGLISH LETTER',2000,2,1,0,0,1),(27,'KP','8',NULL,'Cash','Rs. 200.00','2 NOS',200,2,0,0,0,1),(28,'KP','9',NULL,'Cash','Rs. 200.00','1 NO, ENGLISH LETTER',200,1,1,0,0,1),(29,'KP','10',NULL,'Cash','Rs. 40.00','1 NO',40,1,0,0,0,1),(30,'KP','11',NULL,'Cash','Rs. 40.00','ENGLISH LETTER',40,0,1,0,0,1),(31,'KP','12',NULL,'Cash','Rs. 40.00','SUPER NO',40,0,0,0,1,1),(32,'KP','13',NULL,'Cash','Rs. 80.00','ENGLISH LETTER, SUPER NO',80,0,1,0,1,0),(33,'KP','14',NULL,'Cash','Rs. 80.00','1 NO, SUPER NO',80,1,0,0,1,0),(34,'KP','15',NULL,'Cash','Rs. 240.00','1 NO, ENGLISH LETTER, SUPER NO',240,1,1,0,1,0),(35,'KP','16',NULL,'Cash','Rs. 240.00','2 NOS, SUPER NO',240,2,0,0,1,0),(36,'KP','17',NULL,'Cash','Rs. 2040.00','2 NOS, ENGLISH LETTER, SUPER NO',2040,2,1,0,1,0),(37,'KP','18',NULL,'Cash','Rs. 4040.00','3 NOS, SUPER NO',4040,3,0,0,1,0),(38,'KP','19',NULL,'Cash','Rs. 200040.00','3 NOS, ENGLISH LETTER, SUPER NO',200040,3,1,0,1,0);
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
) ENGINE=InnoDB AUTO_INCREMENT=7800 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `winners`
--

LOCK TABLES `winners` WRITE;
/*!40000 ALTER TABLE `winners` DISABLE KEYS */;
INSERT INTO `winners` VALUES (7317,'LW','2024-08-01','4238','421810296','4238-421810296-6-06','12',50040,'030637','K.V. RUPASINGHA','317/14, SARASAVIGAMA PARA\nMAHAKANDA, HINDAGALA\nHINDAGALA JUNCTION','‡∂ö‡∑ö.‡∑Ä‡∑ì. ‡∂ª‡∑ñ‡∂¥‡∑É‡∑í‡∂Ç‡∑Ñ ‡∂∏‡∑Ñ‡∂≠‡∑è','‡∂±‡∑ú. 317/14, ‡∑É‡∂ª‡∑É‡∑Ä‡∑í‡∂ú‡∂∏ ‡∂¥‡∑è‡∂ª, ‡∂∏‡∑Ñ‡∂ö‡∂±‡∑ä‡∂Ø, ‡∑Ñ‡∑í‡∂≥‡∂ú‡∂Ω.\n‡∑Ñ‡∑í‡∂≥‡∂ú‡∂Ω ‡∑Ñ‡∂±‡∑ä‡∂Ø‡∑í‡∂∫.','fla\'√π\' rEmisxy uy;d','ys|., yka√àh\'','jpU.Nf.tp.&grpq;`f','`pe;jfy re;jp','P'),(7318,'LW','2024-08-01','4238','421823421','4238-421823421-0-06','10',50000,'070847','W.WIJESIRI','KABALLAGAHAWATTA\nKADAPOLA, PASGODA\nKEBALLAGAHAWATTA, PASGODA, KADAWALA','‡∂©‡∂∂‡∑ä. ‡∑Ä‡∑í‡∂¢‡∑ö‡∑É‡∑í‡∂ª‡∑í ‡∂∏‡∑Ñ‡∂≠‡∑è','‡∂ö‡∑ê‡∂∂‡∑ê‡∂Ω‡∑ä‡∂Ω‡∂ú‡∑Ñ ‡∑Ä‡∂≠‡∑ä‡∂≠, ‡∂ö‡∂©‡∂¥‡∂Ω, ‡∂¥‡∑É‡∑ä‡∂ú‡∑ú‡∂©.\n‡∂ö‡∂©‡∂¥‡∂Ω‡∂±, ‡∂¥‡∑É‡∑ä‡∂ú‡∑ú‡∂©.','v√≠\' √∫f√äis√ü uy;d','lvm,k\" miaf.dv\'','jpU.lg;.tpN[rpup','g];nfhl','P'),(7319,'LW','2024-08-01','4238','421836546','4238-421836546-2-06','12',50040,'232493','W.A.N.N.A JAYATHILAKA','NO 90/1 KALUKODHAYAWA\nMALWANE\nBandarawattha Junction, Biyagama','‡∂©‡∂∂‡∑ä.‡∂í.‡∂ë‡∂±‡∑ä. ‡∂±‡∑í‡∂Ω‡∑ä‡∂∏‡∑í‡∂´‡∑ì ‡∂¢‡∂∫‡∂≠‡∑í‡∂Ω‡∂ö ‡∂∏‡∑í‡∂∫','‡∂±‡∑ú. 90/1, ‡∂ö‡∑Ö‡∑î‡∂ö‡∑ú‡∂≥‡∂∫‡∑è‡∑Ä, ‡∂∏‡∂Ω‡∑ä‡∑Ä‡∑è‡∂±.\n‡∂∂‡∑í‡∂∫‡∂ú‡∂∏ ‡∂∏‡∂Ç‡∑É‡∂±‡∑ä‡∂∞‡∑í‡∂∫.','v√≠\'ta\'tka\' ks,a√±KS ch;s,l √±h','√¨h.u','jpUkjp.vd;.V.[ajpyf','gpafk','P'),(7320,'LW','2024-08-01','4238','421849671','4238-421849671-5-06','10',50000,'017005','T.A.D. THILAKARATHNE','NO 158/3, KOTAGEDARA ROAD\nPALLIYAWATHTHA, MADAPATHA, PILIYANDALA\nPILIYANDALA','‡∂ß‡∑ì.‡∂í.‡∂©‡∑ì. ‡∂≠‡∑í‡∂Ω‡∂ö‡∂ª‡∂≠‡∑ä‡∂± ‡∂∏‡∑Ñ‡∂≠‡∑è','‡∂Ö‡∂Ç‡∂ö 158/3,¬†‡∂ö‡∑ú‡∂ß‡∂ú‡∑ô‡∂Ø‡∂ª ‡∂¥‡∑è‡∂ª, ‡∂¥‡∂Ω‡∑ä‡∂Ω‡∑í‡∂∫‡∑Ä‡∂≠‡∑ä‡∂≠, ‡∂∏‡∂©‡∂¥‡∑è‡∂≠, ‡∂¥‡∑í‡∑Ö‡∑í‡∂∫‡∂±‡∑ä‡∂Ø‡∂Ω\n‡∂¥‡∑í‡∑Ö‡∑í‡∂∫‡∂±‡∑ä‡∂Ø‡∂Ω','√†\'ta\'√£\' ;s,lr;ak uy;d','ms<shkao,','jpU?.up.V.B.jpyfuj;d','gpypae;jy','P'),(7321,'LW','2024-08-01','4238','421851376','4238-421851376-3-09','2',1000000,'017367','K.U .KANTHI SHIRANI','23/23 D- WALLS LANE, MODARA\nCOLOMBO15.\nMALWATTA ROAD, COLOMBO 11','‡∂ö‡∑ö.‡∂∫‡∑ñ ‡∂ö‡∑è‡∂±‡∑ä‡∂≠‡∑í ‡∑Å‡∑í‡∂ª‡∑è‡∂´‡∑í ‡∂∏‡∑Ñ‡∂≠‡∑ä‡∂∏‡∑í‡∂∫','‡∂±‡∑ú.23/23 ‡∂©‡∑ì, ‡∑Ä‡∑ù‡∂Ω‡∑ä‡∑É‡∑ä ‡∑Ä‡∑ì‡∂Ø‡∑í‡∂∫,, ‡∂∏‡∑ù‡∂Ø‡∂ª, ‡∂ö‡∑ú‡∑Ö‡∂π 15.\n‡∂∏‡∂Ω‡∑ä‡∑Ä‡∂≠‡∑ä‡∂≠ ‡∂¥‡∑è‡∂ª, ‡∂ö‡∑ú‡∑Ö‡∂π 11.','fla\'hQ\' ldka;s YsrdKs √±h','u,aj;a; mdr\" fld<U 11\'','jpUkjp.Nf.a+.fhe;jp rpuhzp','ky;tj;ij tPjp nfhOk;G - 11','P'),(7322,'KP','2024-08-01','1702','481653438','1702-481653438-4-02','5',200000,'030520','W.H.G. PEIRIS','83/B,\nPAHALA TENNEKUMBURA,, KANDY.\nInfront of Old Laksala - KANDY.','‡∂©‡∂∂‡∑ä.‡∂ë‡∂†‡∑ä.‡∂¢‡∑ì.‡∂¥‡∑ì‡∂ª‡∑í‡∑É‡∑ä ‡∂∏‡∑í‡∂∫','‡∂±‡∑ú. 83/‡∂∂‡∑ì,, ‡∂¥‡∑Ñ‡∑Ö ‡∂≠‡∑ê‡∂±‡∑ä‡∂±‡∑ö‡∂ö‡∑î‡∂π‡∑î‡∂ª,, ‡∂∏‡∑Ñ‡∂±‡∑î‡∑Ä‡∂ª.\n‡∂∏‡∑Ñ‡∂±‡∑î‡∑Ä‡∂ª.','v√≠\'t√â\'√î\'mS√üia √±h','uykqjr\'','jpUkjp.lgps;A+.vr;.[P.gPup];','fz;b.','P'),(7323,'KP','2024-08-01','1702','481660192','1702-481660192-8-01','5',200000,'030688','R. A. AJITH RANASINGHA','21/12, METHSIRIPAYA,KURUNEGALA ROAD\nKATUGASTOTA\nMETHSIRIPAYA,KATUGASTOTA','‡∂Ü‡∂ª‡∑ä.‡∂í.‡∂Ö‡∂¢‡∑í‡∂≠‡∑ä ‡∂ª‡∂´‡∑É‡∑í‡∂Ç‡∑Ñ ‡∂∏‡∑Ñ‡∂≠‡∑è','21/12,‡∂∏‡∑ô‡∂≠‡∑ä‡∑É‡∑í‡∂ª‡∑í‡∂¥‡∑è‡∂∫, ‡∂ö‡∑î‡∂ª‡∑î‡∂´‡∑ë‡∂ú‡∂Ω ‡∂¥‡∑è‡∂ª, ‡∂ö‡∂ß‡∑î‡∂ú‡∑É‡∑ä‡∂≠‡∑ú‡∂ß\n‡∂∏‡∑ô‡∂≠‡∑ä‡∑É‡∑í‡∂ª‡∑í‡∂¥‡∑è‡∂∫,‡∂ö‡∂ß‡∑î‡∂ú‡∑É‡∑ä‡∂≠‡∑ú‡∂ß','wd¬æ\'ta\'w√∞;a rKisxy uy;d','lgq.iaf;dg','jpU.Mu;.V.m[pj; uzrpq;`','fLf];Njhl;il','P'),(7324,'KP','2024-08-01','1702','481674386','1702-481674386-5-08','4',2000000,'242415','S . GNANACHANDIRAN','462/3 ,\nNAGATHAMPIRAN VEETHY,, ANANTHAPURAM,KILINOCHCHI.\nAmpalkulam General Market, Kilinochchi','‡∂ë‡∑É‡∑ä. ‡∂•‡∑è‡∂´‡∂†‡∂±‡∑ä‡∂Ø‡∑í‡∂ª‡∂±‡∑ä ‡∂∏‡∑Ñ‡∂≠‡∑è','‡∂Ü‡∂±‡∂±‡∑ä‡∂Ø‡∂¥‡∑î‡∂ª‡∂∏‡∑ä,  ‡∂∂‡∂ß‡∑Ñ‡∑í‡∂ª ‡∂ö‡∑í‡∂Ω‡∑í‡∂±‡∑ú‡∂†‡∑ä‡∂†‡∑í‡∂∫.\n‡∂Ö‡∂∏‡∑ä‡∂∂‡∑è‡∂Ω‡∑ä‡∂ö‡∑î‡∂Ω‡∂∏‡∑ä ‡∂∏‡∑è‡∂ª‡∑ä‡∂ö‡∂ß‡∑ä ‡∂â‡∂Ø‡∑í‡∂ª‡∑í‡∂¥‡∑í‡∂ß.','tia\'√ókpkaosrka uy;d','w√Øn,al=,√Ø\" ls,sfkd√â√ëh','jpU.v];.Qhdr;re;jpud;','mk;ghs;Fsk;> fpspnehr;rp','P'),(7325,'KP','2024-08-01','1702','481680125','1702-481680125-0-05','5',200000,'151616','L.P. CHANDRAPALA','NO 63 KURUNEGALA ROAD\nPANNALA\nPannala','‡∂ë‡∂Ω‡∑ä.‡∂¥‡∑ì. ‡∂†‡∂±‡∑ä‡∂Ø‡∑ä‚Äç‡∂ª‡∂¥‡∑è‡∂Ω ‡∂∏‡∑Ñ‡∂≠‡∑è','‡∂±‡∑ú. 63, ‡∂ö‡∑î‡∂ª‡∑î‡∂´‡∑ë‡∂ú‡∂Ω ‡∂¥‡∑è‡∂ª, ‡∂¥‡∂±‡∑ä‡∂±‡∂Ω.\n‡∂¥‡∂±‡∑ä‡∂±‡∂Ω','t,a\'mS\' pka√∏%md, uy;d','mkak,','jpU.vy;.gP.re;jpughy','gd;dy','P'),(7326,'KP','2024-08-01','1702','481691327','1702-481691327-4-03','5',200000,'232921','K K PRIYANTHI MANEL','NO. 214\nKEPPITIWALANA, BANDURAGODA\nBANDURAGODA','‡∂ö‡∑ö.‡∂ö‡∑ö. ‡∂¥‚Äç‡∑ä‚Äç‡∂ª‡∑í‡∂∫‡∂±‡∑ä‡∂≠‡∑í ‡∂∏‡∑è‡∂±‡∑ô‡∂Ω‡∑ä ‡∂∏‡∑í‡∂∫','‡∂±‡∑ú.214,  ‡∂ö‡∑ê‡∂¥‡∑ä‡∂¥‡∑ô‡∂ß‡∑í‡∑Ä‡∂Ω‡∑è‡∂±, ‡∂∂‡∑è‡∂≥‡∑î‡∂ª‡∑è‡∂ú‡∑ú‡∂©.\n‡∂∂‡∑è‡∂≥‡∑î‡∂ª‡∑è‡∂ú‡∑ú‡∂©','fla\'fla\' ms%hka;s udfk,a √±h','nd√∑rdf.dv','jpUkjp.Nf.Nf.gpupae;jp khndy;','ghe;Juhnfhl','P'),(7355,'LW','2024-08-02','4239','509018420','4239-509018420-4-07','12',50040,'171861','T.S.THENNAKOON','EDAGALA\nEPAWALLA\nAdagala','‡∂ß‡∑ì.‡∂ë‡∑É‡∑ä. ‡∂≠‡∑ô‡∂±‡∑ä‡∂±‡∂ö‡∑ù‡∂±‡∑ä ‡∂∏‡∑í‡∂∫','‡∂á‡∂≥‡∂ú‡∂Ω, ‡∂ë‡∂¥‡∑ä‡∂¥‡∑è‡∑Ä‡∂Ω.\n‡∂á‡∂≥‡∂ú‡∂Ω','√†\'tia\' f;kakfldaka √±h','we|.,\"tmamdj,\'','jpUkjp.B.v];.njd;dNfhd;','vg;ghtiy','P'),(7356,'LW','2024-08-02','4239','509031545','4239-509031545-7-07','10',50000,'152056','W. M. A. K. RUPASENA','NO 268, DIGANDENIGEDARA\nKADAHAPOLA, HOROMBAWA\nNEAR THE FILLING STATION, KADAHAPOLA, NARAMMALA','‡∂©‡∂∂‡∑ä.‡∂ë‡∂∏‡∑ä.‡∂í.‡∂ö‡∑ö.‡∂ª‡∑ñ‡∂¥‡∑É‡∑ö‡∂±','263, ‡∂Ø‡∑í‡∂ú‡∂±‡∑ä‡∂Ø‡∑ô‡∂±‡∑í‡∂ú‡∑ô‡∂Ø‡∂ª,¬†‡∂ö‡∂©‡∑Ñ‡∂¥‡∑ú‡∂Ω, ‡∂±‡∑è‡∂ª‡∂∏‡∑ä‡∂∏‡∂Ω\n‡∂â‡∂±‡∑ä‡∂∞‡∂± ‡∂¥‡∑í‡∂ª‡∑Ä‡∑î‡∂∏‡∑ä‡∑Ñ‡∂Ω ‡∂Ö‡∑É‡∂Ω ‡∂ö‡∂©‡∑Ñ‡∂¥‡∑ú‡∂Ω ‡∂±‡∑è‡∂ª‡∂∏‡∑ä‡∂∏‡∂Ω','v√≠\'t√Ø\'ta\'fla\' rEmfiak uy;d','lvyfmd,\" kdr√Øu,','jpU.lg;.vk;.V.Nf.&gNrd','ehuk;kiy','P'),(7357,'LW','2024-08-02','4239','509032175','4239-509032175-5-05','2',1000000,'020509','D A D M ROSHAN','PAHALAWELA\nPAREGAMA\nGALATHARA KADAMANDIYA (KALUTHARA)','‡∂©‡∑ì.‡∂í.‡∂©‡∑ì.‡∂ë‡∂∏‡∑ä. ‡∂ª‡∑ù‡∑Ç‡∑è‡∂±‡∑ä ‡∂∏‡∑Ñ‡∂≠‡∑è','‡∂¥‡∑Ñ‡∑Ö‡∑Ä‡∑ô‡∂Ω, ‡∂¥‡∂ª‡∑ô‡∂∫‡∑í‡∂ú‡∂∏.\n‡∂ú‡∂Ω‡∂≠‡∂ª ‡∂ö‡∂©‡∂∏‡∂Ç‡∂©‡∑í‡∂∫ (‡∂ö‡∑Ö‡∑î‡∂≠‡∂ª )','√£\'ta\'√£\'t√Ø\' frdaIdka uy;d','.,;r b;a;Emdk','jpU.b.V.b.vk;.nuh\\hd;','fSj;Jiw','P'),(7358,'LW','2024-08-02','4239','509044670','4239-509044670-0-07','10',50000,'020576','D.P.KUMARA','15/23E, ALBERT PEIRIS MAWATHA\nHORANA\nSOMANANDA MAWATHA,NEAR THE SAMPATH BANK,HORANA','‡∂©‡∑ì.‡∂¥‡∑ì.‡∂ö‡∑î‡∂∏‡∑è‡∂ª ‡∂∏‡∑Ñ‡∂≠‡∑è','15/23‡∂ä, ‡∂á‡∂Ω‡∑ä‡∂∂‡∂ª‡∑ä‡∂ß‡∑ä ‡∂¥‡∑í‡∂ª‡∑ì‡∑É‡∑ä ‡∂∏‡∑è‡∑Ä‡∂≠, ‡∑Ñ‡∑ú‡∂ª‡∂´\n‡∑É‡∑ù‡∂∏‡∑è‡∂±‡∂±‡∑ä‡∂Ø ‡∂∏‡∑è‡∑Ä‡∂≠,‡∑É‡∂∏‡∑ä‡∂¥‡∂≠‡∑ä ‡∂∂‡∑ê‡∂Ç‡∂ö‡∑î‡∑Ä ‡∂Ö‡∑É‡∂Ω,‡∑Ñ‡∑ú‡∂ª‡∂´','√£\'mS\'l=udr uy;d','fydrK','jpU.b.gP Fkhu','n`huz','P'),(7359,'KP','2024-08-02','1703','091660781','1703-091660781-2-03','5',200000,'050622','G.O.G.KIRIBANDA','115, RUWANPURA,\nHAPUGASTHALAWA\nNEAR THE HAPUGASTHALAWA BUS STAND','‡∂¢‡∑ì.‡∂ï.‡∂¢‡∑ì. ‡∂ö‡∑í‡∂ª‡∑í‡∂∂‡∂´‡∑ä‡∂©‡∑è ‡∂∏‡∑Ñ‡∂≠‡∑è','‡∂±‡∑ú. 115, ‡∂ª‡∑î‡∑Ä‡∂±‡∑ä‡∂¥‡∑î‡∂ª,, ‡∑Ñ‡∂¥‡∑î‡∂ú‡∑É‡∑ä‡∂≠‡∂Ω‡∑è‡∑Ä.\n‡∑Ñ‡∂¥‡∑î‡∂ú‡∑É‡∑ä‡∂≠‡∂Ω‡∑è‡∑Ä ‡∂∂‡∑É‡∑ä ‡∂±‡∑ê‡∑Ä‡∂≠‡∑î‡∂∏‡∑ä‡∂¥‡∑Ö ‡∂Ö‡∑É‡∑Ö','√î\'¬¥\'√î\' ls√ünKavd uy;d','ymq.ia;,dj','jpU.[P.X.[P.fpupgz;lh','`Gf];jyhit','P'),(7360,'KP','2024-08-02','1703','091665182','1703-091665182-5-06','5',200000,'060842','M.D.U. DE SILVA','MARAGASDUWA\nYAKKALAMULLA.\nYakkalamulla','‡∂ë‡∂∏‡∑ä.‡∂©‡∑ì.‡∂∫‡∑ñ. ‡∂Ø ‡∑É‡∑í‡∂Ω‡∑ä‡∑Ä‡∑è ‡∂∏‡∑Ñ‡∂≠‡∑è','‡∂∏‡∑è‡∂ª‡∂ú‡∑É‡∑ä‡∂Ø‡∑î‡∑Ä, ‡∂∫‡∂ö‡∑ä‡∂ö‡∂Ω‡∂∏‡∑î‡∂Ω‡∑ä‡∂Ω.\n‡∂∫‡∂ö‡∑ä‡∂ö‡∂Ω‡∂∏‡∑î‡∂Ω‡∑ä‡∂Ω.','t√Ø\'√£\'hQ\' o is,ajd uy;d','hlal,uq,a,\'','jpU.vk;.b.A.j rpy;th','af;fyKy;y','P'),(7361,'KP','2024-08-02','1703','091666235','1703-091666235-7-08','5',200000,'050582','A.S.BALAGE','NO 48/2, MAHINDA MAWATHA,\nHAWAELIYA, NUWARAELIYA.\n\"Sunanda\" Music Centre, Bus Stand, N/Eliya','‡∂Ö‡∂≠‡∑î‡∑Ö ‡∑É‡∑î‡∂±‡∂±‡∑ä‡∂Ø ‡∂∂‡∑è‡∂Ω‡∂ú‡∑ö ‡∂∏‡∑Ñ‡∂≠‡∑è','‡∂±‡∑ú. 48/2, ‡∂∏‡∑Ñ‡∑í‡∂±‡∑ä‡∂Ø ‡∂∏‡∑è‡∑Ä‡∂≠, ‡∑Ñ‡∑è‡∑Ä‡∑è‡∂ë‡∑Ö‡∑í‡∂∫, ‡∂±‡∑î‡∑Ä‡∂ª‡∂ë‡∑Ö‡∑í‡∂∫.\n‡∂¢‡∂∫‡∂±‡∑ä‡∂≠ ‡∂ß‡∑ô‚Äç‡∑ä‚Äç‡∂ª‡∑ä‡∂©‡∑ä ‡∑É‡∑ô‡∂±‡∑ä‡∂ß‡∂ª‡∑ä.','w;=< iqkkao nd,f.a uy;d','kqjr t<sh','jpU.V.Rde;j ghyNf','Etnuypah','P'),(7362,'KP','2024-08-02','1703','091678370','1703-091678370-8-06','5',200000,'232976','GD SARATH KUMARA','36/B, MAILAWALANA\nKIRINDIWELA\nRADAWANA JUNCTION','‡∂¢‡∑í.‡∂©‡∑ì.‡∑É‡∂ª‡∂≠‡∑ä ‡∂ö‡∑î‡∂∏‡∑è‡∂ª ‡∂∏‡∑Ñ‡∂≠‡∑è','‡∂Ö‡∂Ç‡∂ö 36/‡∂∂‡∑í, ‡∂∏‡∂∫‡∑í‡∂Ω‡∑Ä‡∂Ω‡∑è‡∂±, ‡∂ö‡∑í‡∂ª‡∑í‡∂Ø‡∑í‡∑Ä‡∑ê‡∂Ω\n‡∂ª‡∂Ø‡∑è‡∑Ä‡∑è‡∂±','√∞\'√£\'ir;a l=udr uy;d','rodjdk\"ls√ü√àje,','jpU.[p.b.ruj; Fkhu','ue;jhthd re;jp','P'),(7363,'KP','2024-08-02','1703','091701414','1703-091701414-3-05','5',200000,'141425','A.H. BANDULA','NO: 490, KANDY ROAD,\nABHAYAPURA,, TRINCOMALEE\nABHAYAPURA','‡∂í.‡∂ë‡∂†‡∑ä.‡∂∂‡∂±‡∑ä‡∂Ø‡∑î‡∂Ω ‡∂∏‡∑Ñ‡∂≠‡∑è','‡∂±‡∑ú. 490, ‡∂±‡∑î‡∑Ä‡∂ª ‡∂¥‡∑è‡∂ª,  ‡∂Ö‡∂∑‡∂∫‡∂¥‡∑î‡∂ª., ‡∂≠‡∑ä‚Äç‡∂ª‡∑í‡∂ö‡∑î‡∂´‡∑è‡∂∏‡∂Ω‡∂∫\n‡∂Ö‡∂∑‡∂∫‡∂¥‡∑î‡∂ª.','ta\'t√â\'nka√ø, uy;d','wNhmqr\'','jpU.V.vr; ge;Js','mgaGu','P'),(7380,'LW','2024-08-03','4240','445711116','4240-445711116-2-02','10',50000,'080874','W K H W R  KUMARA','SAMPATH NIWASA\nPANAMURA ROAD, MEDDENIYA.\nINFRONT OF MIDDENIYA Bus Stand','‡∂©‡∂∂‡∑ä.‡∂ö‡∑ö.‡∂ë‡∂†‡∑ä.‡∂©‡∂∂‡∑ä. ‡∂ª‡∂≠‡∑ä‡∂±‡∂ö‡∑î‡∂∏‡∑è‡∂ª ‡∂∏‡∑Ñ‡∂≠‡∑è','‡∑É‡∂∏‡∑ä‡∂¥‡∂≠‡∑ä ‡∂±‡∑í‡∑Ä‡∑É, ‡∂¥‡∂±‡∑è‡∂∏‡∑î‡∂ª ‡∂¥‡∑è‡∂ª, ‡∂∏‡∑í‡∂Ø‡∑ä‡∂Ø‡∑ô‡∂´‡∑í‡∂∫.\n‡∂∏‡∑í‡∂Ø‡∑ä‡∂Ø‡∑ô‡∂´‡∑í‡∂∫ ‡∂∂‡∑É‡∑ä ‡∂±‡∑ê‡∑Ä‡∂≠‡∑î‡∂∏‡∑ä‡∂¥‡∂Ω ‡∂â‡∂Ø‡∑í‡∂ª‡∑í‡∂¥‡∑í‡∂ß.','v√≠\'fla\'t√â\'v√≠\'wd¬æ\'l=udr uy;d','√±oafoKsh nia kej;=√Øm, b√à√ümsg\'','jpU.lg;.Nf.vr;.lg;.Mu;. Fkhu','kpj;njdpa','P'),(7381,'LW','2024-08-03','4240','445724241','4240-445724241-5-02','10',50000,'202075','P P ALAWATTA','73/9  POTHUVIL ROAD\nMONARAGALA\nMONARAGALA NEW BUS STAND','‡∂¥‡∑ì.‡∂¥‡∑ì.‡∂ö‡∑ö. ‡∂Ö‡∂Ω‡∑Ä‡∂≠‡∑ä‡∂≠ ‡∂∏‡∑Ñ‡∂≠‡∑è','73/9, ‡∂¥‡∑ú‡∂≠‡∑î‡∑Ä‡∑í‡∂Ω‡∑ä ‡∂¥‡∑è‡∂ª, ‡∂∏‡∑ú‡∂´‡∂ª‡∑è‡∂ú‡∂Ω.\n‡∑É‡∂∏‡∑ä‡∂¥‡∂≠‡∑ä ‡∑Ñ‡∑è‡∂©‡∑ä‡∑Ä‡∑ô‡∂∫‡∑è‡∂ª‡∑ä ‡∂Ö‡∑É‡∑Ö, ‡∂∏‡∑ú‡∂´‡∂ª‡∑è‡∂ú‡∂Ω.','mS\'mS\'fla\' w,j;a; uy;d','fudKrd.,','jpU.gP.gP.mytj;j','nkhduhfiy','P'),(7382,'LW','2024-08-03','4240','445727014','4240-445727014-4-00','2',1000000,'161681','R M C Kumari','\"THILAKASIRI\"\nNATTANDIYA ROAD, MARAVILA\nPOTHUWATAWANA','‡∂Ü‡∂ª‡∑ä.‡∂ë‡∂∏‡∑ä.‡∑É‡∑ì.  ‡∂ö‡∑î‡∂∏‡∑è‡∂ª‡∑í ‡∂¥‡∑ì‡∂ª‡∑í‡∑É‡∑ä ‡∂∏‡∑Ñ‡∂≠‡∑ä‡∂∏‡∑í‡∂∫','\'‡∂≠‡∑í‡∂Ω‡∂ö‡∑É‡∑í‡∂ª‡∑í\' ‡∂±‡∑è‡∂≠‡∑ä‡∂≠‡∂±‡∑ä‡∂©‡∑í‡∂∫ ‡∂¥‡∑è‡∂ª, ‡∂∏‡∑è‡∂ª‡∑Ä‡∑í‡∂Ω.\n‡∂∏‡∑è‡∂ª‡∑Ä‡∑í‡∂Ω.','wd¬æ\'t√Ø\'iS\' l=ud√ü mS√üia uy;a√±h','udr√∫,','jpUkjp.Mu;.vk;.rP.Fkhup','khutpy','P'),(7383,'LW','2024-08-03','4240','445737366','4240-445737366-7-02','12',50040,'151875','A S PREMARATHNA','KULIYAPITIYA ROAD\nHETTIPOLA\nHETTIPOLA TOWN','‡∂í.‡∂ë‡∑É‡∑ä. ‡∂¥‡∑ä‚Äç‡∂ª‡∑ö‡∂∏‡∂ª‡∂≠‡∑ä‡∂± ‡∂∏‡∑Ñ‡∂≠‡∑è','‡∂ö‡∑î‡∂Ω‡∑í‡∂∫‡∑è‡∂¥‡∑í‡∂ß‡∑í‡∂∫ ‡∂¥‡∑è‡∂ª, ‡∑Ñ‡∑ô‡∂ß‡∑ä‡∂ß‡∑í‡∂¥‡∑ú‡∂Ω.\n‡∑Ñ‡∑ô‡∂ß‡∑ä‡∂ß‡∑í‡∂¥‡∑ú‡∂Ω ‡∂±‡∂ú‡∂ª‡∂∫','ta\'tia\' fma%ur;ak uy;d','fy√ú√°fmd, k.rh','jpU.V.v];.gpNukuj;d','n`l;bnghy','P'),(7384,'LW','2024-08-03','4240','445750491','4240-445750491-1-02','13',50120,'017888','K.Y  HARSHANI PERERA','36/4/A\nWEERASENA SILVA MAWATHA, RATHMALANA\nNEAR THE VIJITHA HALL RATHMALANA','‡∂ö‡∑ö. ‡∑Ä‡∂∫‡∑í. ‡∑Ñ‡∂ª‡∑ä‡∑Ç‡∂±‡∑ì ‡∂¥‡∑ô‡∂ª‡∑ö‡∂ª‡∑è ‡∂∏‡∑ô‡∂±‡∑Ä‡∑í‡∂∫','‡∂±‡∑ú. 36/4/‡∂í,, ‡∑Ä‡∑ì‡∂ª‡∑É‡∑ö‡∂± ‡∑É‡∑í‡∂Ω‡∑ä‡∑Ä‡∑è ‡∂∏‡∑è‡∑Ä‡∂≠,, ‡∂ª‡∂≠‡∑ä‡∂∏‡∂Ω‡∑è‡∂±.\n‡∂ª‡∂≠‡∑ä‡∂∏‡∂Ω‡∑è‡∂± ‡∑Ä‡∑í‡∂¢‡∑í‡∂≠ ‡∑É‡∑í‡∂±‡∂∏‡∑è‡∑Ñ‡∑Ö ‡∂Ö‡∑É‡∑Ö','fla\' jhs\' y¬æIkS fmf¬ærd √±h','r;au,dk','jpUkjp.Nf.it.`u;\\dp ngNuuh','uj;kyhd','P'),(7385,'KP','2024-08-03','1704','491053880','1704-491053880-2-02','5',200000,'030506','S. G. CHANDRASIRI','NO.138/5,  IHALAWATTA,\nUDUWAWALA,, KATUGASTOTA.\nKANDY','‡∂ë‡∑É‡∑ä.‡∂¢‡∑ì. ‡∂†‡∂±‡∑ä‡∂Ø‡∑ä‚Äç‡∂ª‡∑É‡∑í‡∂ª‡∑í ‡∂∏‡∑Ñ‡∂≠‡∑è','‡∂±‡∑ú.138/5,, ‡∂â‡∑Ñ‡∑Ö ‡∑Ä‡∂≠‡∑ä‡∂≠, ‡∂ã‡∂©‡∑î‡∑Ä‡∑è‡∑Ä‡∂Ω,, ‡∂ö‡∂ß‡∑î‡∂ú‡∑É‡∑ä‡∂≠‡∑ú‡∂ß.\n‡∂∏‡∑Ñ‡∂±‡∑î‡∑Ä‡∂ª','tia\'√î\' pka√∏is√ü uy;d','uykqjr','jpU.v];.[p.re;jpurpwp','fz;b','P'),(7386,'KP','2024-08-03','1704','491063378','1704-491063378-9-06','5',200000,'171769','D.A.A  PREMARATNA(Mrs)','NO 37 PANSALA ROAD\nMEDAWACHCHIYA\nMadawachchiya','‡∂©‡∑ì.‡∂í.‡∂í. ‡∂¥‡∑ä‚Äç‡∂ª‡∑ö‡∂∏‡∂ª‡∂≠‡∑ä‡∂± ‡∂∏‡∑í‡∂∫.','‡∂±‡∑ú 37 ‡∂¥‡∂±‡∑ä‡∑É‡∂Ω ‡∂¥‡∑è‡∂ª,, ‡∂∏‡∑ê‡∂Ø‡∑Ä‡∂†‡∑ä‡∂†‡∑í‡∂∫.\n‡∂∏‡∑ê‡∂Ø‡∑Ä‡∂†‡∑ä‡∂†‡∑í‡∂∫ ‡∂∂‡∑É‡∑ä ‡∂±‡∑ê‡∑Ä‡∂≠‡∑î‡∂∏‡∑í‡∂¥‡∂Ω ‡∂â‡∂Ø‡∑í‡∂ª‡∑í‡∂¥‡∑í‡∂ß','√£\'ta\'ta\' fma%ur;ak √±h\'','ueoj√â√ëh','jpUkjp.b.v.v.gpNukuj;d','kjthr;rpa','P'),(7387,'KP','2024-08-03','1704','491072344','1704-491072344-2-06','19',200040,'060944','U.G.SAMPATH','RAKSHANA GAMMANAYA,\nPARANA THANAYAMGODA,, MAPALAGAMA GALLE.\nMAPALAGAMA,KOLAMBA KADE JUNCTION','‡∂∫‡∑ñ.‡∂¢‡∑ì. ‡∑É‡∂∏‡∑ä‡∂¥‡∂≠‡∑ä ‡∂∏‡∑Ñ‡∂≠‡∑è','‡∂ª‡∂ö‡∑ä‡∑Ç‡∂´ ‡∂ú‡∂∏‡∑ä‡∂∏‡∑è‡∂±‡∂∫, ‡∂¥‡∂ª‡∂´ ‡∂≠‡∑è‡∂±‡∑è‡∂∫‡∂∏‡∑ä‡∂ú‡∑ú‡∂©, ‡∂∏‡∑è‡∂¥‡∂Ω‡∂ú‡∂∏, ‡∂ú‡∑è‡∂Ω‡∑ä‡∂Ω, ‡∂∏‡∑è‡∂¥‡∂Ω‡∂ú‡∂∏\n‡∂ö‡∑ú‡∑Ö‡∂π ‡∂ö‡∂©‡∑ö ‡∑Ñ‡∂±‡∑ä‡∂Ø‡∑í‡∂∫.‡∂∏‡∑è‡∂¥‡∂Ω‡∂ú‡∂∏','hQ\'√î\' i√Øm;a uy;d','udm,.u\".d,a,\"','jpU.[P.; rk;gj;','khgyfk','P'),(7388,'KP','2024-08-03','1704','491089229','1704-491089229-1-05','5',200000,'017830','D T WELIWATHTHA','NO,176/A  VIJAYA MAWATHA\nPORE, ATHURUGIRIYA\nATHURUGIRIYA - near the Kaduwela Bus stand , Athurugiriya Main Road','‡∂©‡∑ì.‡∂ß‡∑ì. ‡∑Ä‡∑ê‡∂Ω‡∑í‡∑Ä‡∂≠‡∑ä‡∂≠ ‡∂∏‡∑í‡∂∫','‡∂±‡∑ú. 176/‡∂í, ‡∑Ä‡∑í‡∂¢‡∂∫ ‡∂∏‡∑è‡∑Ä‡∂≠,, ‡∂¥‡∑ù‡∂ª‡∑ö, ‡∂Ö‡∂≠‡∑î‡∂ª‡∑î‡∂ú‡∑í‡∂ª‡∑í‡∂∫.\n‡∂Ö‡∂≠‡∑î‡∂ª‡∑î‡∂ú‡∑í‡∂ª‡∑í‡∂∫  - ‡∂¥‚Äç‡∑ä‚Äç‡∂ª‡∂∞‡∑è‡∂± ‡∂¥‡∑è‡∂ª‡∑ö ‡∂ö‡∂©‡∑î‡∑Ä‡∑ô‡∂Ω ‡∂∂‡∑É‡∑ä‡∂±‡∑ê‡∑Ä‡∂≠‡∑î‡∂∏‡∑ä‡∂¥‡∂Ω ‡∂Ö‡∑É‡∑Ö','√£\'√†\' je,sj;a; √±h','w;=re.s√üh','jpUkjp.b.b.ntyptj;j','mJUfpupa','P'),(7403,'LW','2024-08-04','4241','045411291','4241-045411291-6-08','10',50000,'171895','W.B.PATHMASIRI','331/1 RAJANGANAYA\nTRACK 15, PAHALA MARAGAHAWEWA,\nRAJANGANAYA JUNCTION,KALA OYA','‡∂©‡∂∂‡∑ä.‡∂∂‡∑ì. ‡∂¥‡∂≠‡∑ä‡∂∏‡∑É‡∑í‡∂ª‡∑í ‡∂∏‡∑Ñ‡∂≠‡∑è','331/1‡∂ª‡∑è‡∂¢‡∑è‡∂Ç‡∂ú‡∂±‡∂∫, ‡∂∫‡∑è‡∂∫ - 15, ‡∂¥‡∑Ñ‡∂Ω ‡∂∏‡∑è‡∂ª‡∂ú‡∑Ñ‡∑Ä‡∑ê‡∑Ä.\n‡∂ª‡∑è‡∂¢‡∑è‡∂Ç‡∂ú‡∂±‡∂∫ ‡∑Ñ‡∂±‡∑ä‡∂Ø‡∑í‡∂∫, ‡∂ö‡∂Ω‡∑è‡∂î‡∂∫.','v√≠\'√Æ\' m;auis√ü uy;d','rdcdx.kh yka√àh\" l,dTh\'','jpU.lgps;A.gp.gj;krpup','uh[hq;fda re;jp> fyh Xah','P'),(7404,'LW','2024-08-04','4241','045424416','4241-045424416-9-08','11',50040,'161712','D.C. HEMANTHA','JAYATHILAKA HOTEL,\nPOTTUKKULAMA,, PALLAMA.\nPALLAMA.','‡∂©‡∑ì.‡∑É‡∑ì. ‡∑Ñ‡∑ö‡∂∏‡∂±‡∑ä‡∂≠ ‡∂∏‡∑Ñ‡∂≠‡∑è','‡∂¢‡∂∫‡∂≠‡∑í‡∂Ω‡∂ö ‡∑Ñ‡∑ù‡∂ß‡∂Ω‡∂∫,, ‡∂¥‡∑ú‡∂≠‡∑ä‡∂≠‡∑î‡∂ö‡∑ä‡∂ö‡∑î‡∑Ö‡∂∏,, ‡∂¥‡∂Ω‡∑ä‡∂Ω‡∂∏.\n‡∂¥‡∂Ω‡∑ä‡∂Ω‡∂∏.','√£\'iS\' fyauka; uy;d','m,a,u\'','jpU.b.rp N`ke;j','gy;yk','P'),(7405,'LW','2024-08-04','4241','045434057','4241-045434057-6-03','1',5341053.6,'232446','R. L. D. S. GUNARATHNA','226/B, KANDUBODA,\nDELGODA\nDELGODA','‡∂Ü‡∂ª‡∑ä.‡∂ë‡∂Ω‡∑ä. ‡∂©‡∑ì. ‡∂ë‡∑É‡∑ä. ‡∂ú‡∑î‡∂´‡∂ª‡∂≠‡∑ä‡∂± ‡∂∏‡∑Ñ‡∂≠‡∑è','‡∂Ö‡∂Ç‡∂ö 226/‡∂∂‡∑ì, ‡∂ö‡∂≥‡∑î‡∂∂‡∑ú‡∂©, ‡∂Ø‡∑ô‡∂Ω‡∑ä‡∂ú‡∑ú‡∂©.\n‡∂Ø‡∑ô‡∂Ω‡∑ä‡∂ú‡∑ú‡∂©','wd¬æ\'t,a\'√£\'tia\' .=Kr;ak uy;d','fo,af.dv','jpU.Mu;.vy;.b.v];.Fzuj;d','njy;nfhl','P'),(7406,'LW','2024-08-04','4241','045437541','4241-045437541-2-08','11',50040,'233158','D.M.JAYAWEERA','175, LEMBET SILVA ROAD, 6 TH MILE POST\nANDIAMBALAMA\n16 TH MILE POST,ANDIAMBALAMA','‡∂©‡∑ì. ‡∂ë‡∂∏‡∑ä. ‡∂¢‡∂∫‡∑Ä‡∑ì‡∂ª ‡∂∏‡∑Ñ‡∂≠‡∑è','‡∂Ö‡∂Ç‡∂ö 175, ‡∂Ω‡∑ê‡∂∏‡∑ä‡∂∂‡∂ß‡∑ä ‡∑É‡∑í‡∂Ω‡∑ä‡∑Ä‡∑è ‡∂∏‡∑è‡∑Ä‡∂≠,¬†6 ‡∂ö‡∂´‡∑î‡∑Ä, ‡∂Ü‡∂û‡∑í‡∂Ö‡∂∏‡∑ä‡∂∂‡∂Ω‡∂∏\n¬†6 ‡∂ö‡∂´‡∑î‡∑Ä,‡∂Ü‡∂û‡∑í‡∂Ö‡∂∏‡∑ä‡∂∂‡∂Ω‡∂∏','√£\' t√Ø\' ch√πr uy;d','¬†6 lKqj\"wd√ßw√Øn,u','jpU.b.vk;.n[atPu','Mz;bmk;gyk','P'),(7407,'KP','2024-08-04','1705','061228462','1705-061228462-1-07','5',200000,'151519','L DE S W SIRIWARDANA','259\nMALWANA, WARIYAPOLA\nWariyapola','‡∂ë‡∂Ω‡∑ä. ‡∂Ø ‡∂ë‡∑É‡∑ä.‡∂©‡∂∂‡∑ä. ‡∑É‡∑í‡∂ª‡∑í‡∑í‡∑Ä‡∂ª‡∑ä‡∂∞‡∂± ‡∂∏‡∑Ñ‡∂≠‡∑è','‡∂±‡∑ú. 259, ‡∂∏‡∂Ω‡∑ä‡∑Ä‡∑è‡∂±, ‡∑Ä‡∑è‡∂ª‡∑í‡∂∫‡∂¥‡∑ú‡∂Ω.\n‡∑Ä‡∑è‡∂ª‡∑í‡∂∫‡∂¥‡∑ú‡∂Ω.','t,a\' o tia\'v√≠\' is√üsj¬æOk uy;d','jd√ühfmd,\'','jpU.vy;. j .v];.lg;.rpuptu;jd','thupanghy','P'),(7408,'KP','2024-08-04','1705','061229959','1705-061229959-3-07','5',200000,'232921','K K PRIYANTHI MANEL','NO. 214\nKEPPITIWALANA, BANDURAGODA\nBANDURAGODA','‡∂ö‡∑ö.‡∂ö‡∑ö. ‡∂¥‚Äç‡∑ä‚Äç‡∂ª‡∑í‡∂∫‡∂±‡∑ä‡∂≠‡∑í ‡∂∏‡∑è‡∂±‡∑ô‡∂Ω‡∑ä ‡∂∏‡∑í‡∂∫','‡∂±‡∑ú.214,  ‡∂ö‡∑ê‡∂¥‡∑ä‡∂¥‡∑ô‡∂ß‡∑í‡∑Ä‡∂Ω‡∑è‡∂±, ‡∂∂‡∑è‡∂≥‡∑î‡∂ª‡∑è‡∂ú‡∑ú‡∂©.\n‡∂∂‡∑è‡∂≥‡∑î‡∂ª‡∑è‡∂ú‡∑ú‡∂©','fla\'fla\' ms%hka;s udfk,a √±h','nd√∑rdf.dv','jpUkjp.Nf.Nf.gpupae;jp khndy;','ghe;Juhnfhl','P'),(7511,'KP','2024-08-07','1706','061200995','1706-061200995-3-08','5',200000,'212179','K DAMITH MOHANA','UDAWALAWA JUNCTION-\nCOLABAGE ARA.\nUDAWALAWA JUNCTION','‡∂ö‡∑ö. ‡∂Ø‡∂∏‡∑í‡∂≠‡∑ä ‡∂∏‡∑ù‡∑Ñ‡∂± ‡∂∏‡∑Ñ‡∂≠‡∑è','‡∂ã‡∂©‡∑Ä‡∂Ω‡∑Ä ‡∑Ñ‡∂±‡∑ä‡∂Ø‡∑í‡∂∫,, ‡∂ö‡∑ú‡∑Ö‡∂π‡∂ú‡∑ô‡∂Ü‡∂ª.\n‡∂ã‡∂©‡∑Ä‡∂Ω‡∑Ä ‡∑Ñ‡∂±‡∑ä‡∂Ø‡∑í‡∂∫.','fla\' o√±;a fudayk uy;d','Wvj,j yka√àh\'','jpU.Nf.jkpj; Nkhfd','cltyt re;jp','P'),(7512,'KP','2024-08-07','1706','061235759','1706-061235759-1-00','5',200000,'018238','R. G. P. GUNAWARDHANA','NO 209/42, SANDAGIRIWATTA\nWENIWELKOLA, POLGASOWITA\nNO 209/42, SANDAGIRIWATTA,WENIWELKOLA, POLGASOWITA','‡∂Ü‡∂ª‡∑ä.  ‡∂¢‡∑ì. ‡∂¥‡∑ä‚Äç‡∂ª‡∑í‡∂∫‡∂±‡∑ä‡∂≠ ‡∂ú‡∑î‡∂´‡∑Ä‡∂ª‡∑ä‡∂∞‡∂± ‡∂∏‡∑Ñ‡∂≠‡∑è','‡∂Ö‡∂Ç‡∂ö 209/42, ‡∑É‡∂Ø‡∂ú‡∑í‡∂ª‡∑í‡∑Ä‡∂≠‡∑ä‡∂≠,, ‡∑Ä‡∑ô‡∂±‡∑í‡∑Ä‡∑ê‡∂Ω‡∑ä‡∂ö‡∑ú‡∂Ω, ‡∂¥‡∑ú‡∂Ω‡∑ä‡∂ú‡∑É‡∑ä‡∂ï‡∑Ä‡∑í‡∂ß\n‡∂Ö‡∂Ç‡∂ö 209/42, ‡∑É‡∂Ø‡∂ú‡∑í‡∂ª‡∑í‡∑Ä‡∂≠‡∑ä‡∂≠,‡∑Ä‡∑ô‡∂±‡∑í‡∑Ä‡∑ê‡∂Ω‡∑ä‡∂ö‡∑ú‡∂Ω, ‡∂¥‡∑ú‡∂Ω‡∑ä‡∂ú‡∑É‡∑ä‡∂ï‡∑Ä‡∑í‡∂ß','wd¬æ\'√î\' m%shka; uy;d','bkaOk msrjqq√Øy, wi,\"fmd,a.ia¬¥√∫g','jpU.Mu;.[p.gP. Fztu;jd','nghy;f];Nrhtpl','P'),(7513,'KP','2024-08-07','1706','061238351','1706-061238351-4-02','5',200000,'018256','K. C. W. PIERIS','56/8/B, PUWAKWATTA LANE\nHENDALA, WATTALA\nCOLOMBO FORT','‡∂ö‡∑ö. ‡∑É‡∑ì. ‡∑Ä‡∂≠‡∑ä‡∑É‡∂Ω‡∑è ‡∂¥‡∑ì‡∂ª‡∑í‡∑É‡∑ä ‡∂∏‡∑Ñ‡∂≠‡∑ä‡∂∏‡∑í‡∂∫','‡∂Ö‡∂Ç‡∂ö 56/8/‡∂∂‡∑ì,  ‡∂¥‡∑î‡∑Ä‡∂ö‡∑ä‡∑Ä‡∂≠‡∑ä‡∂≠ ‡∂¥‡∑è‡∂ª,‡∑Ñ‡∑ê‡∂Ø‡∂Ω, ‡∑Ä‡∂≠‡∑ä‡∂≠‡∂Ω\n‡∂ö‡∑ú‡∑Ö‡∂π - ‡∂ö‡∑ú‡∂ß‡∑î‡∑Ä','fla\' iS\' j;ai,d mS√üia √±h','fld<U fldgqj','jpUkjp.Nf.rP.tj;ryh gPup];','nfhOk;G-Nfhl;il','P'),(7514,'KP','2024-08-07','1706','061238666','1706-061238666-2-01','5',200000,'018119','G.R.I.H.ILANGAPERUMA','443/7, PILIYANDALA ROAD\nGODIGAMUWA, MAHARAGAMA\n443/7, PILIYANDALA ROAD,  GODIGAMUWA, MAHARAGAMA','‡∂¢‡∑ì.‡∂Ü‡∂ª‡∑ä.‡∂Ö‡∂∫‡∑í.‡∂ë‡∂†‡∑ä. ‡∂â‡∂Ω‡∂Ç‡∂ú‡∂¥‡∑ô‡∂ª‡∑î‡∂∏ ‡∂∏‡∑Ñ‡∂≠‡∑è','‡∂Ö‡∂Ç‡∂ö 443/7, ‡∂¥‡∑í‡∑Ö‡∑í‡∂∫‡∂±‡∑ä‡∂Ø‡∂Ω ‡∂¥‡∑è‡∂ª,, ‡∂ú‡∑ú‡∂©‡∑í‡∂ú‡∂∏‡∑î‡∑Ä, ‡∂∏‡∑Ñ‡∂ª‡∂ú‡∂∏\n‡∂Ö‡∂Ç‡∂ö 443/7, ‡∂¥‡∑í‡∑Ö‡∑í‡∂∫‡∂±‡∑ä‡∂Ø‡∂Ω ‡∂¥‡∑è‡∂ª,  ‡∂ú‡∑ú‡∂©‡∑í‡∂ú‡∂∏‡∑î‡∑Ä,  ‡∂∏‡∑Ñ‡∂ª‡∂ú‡∂∏','√Ç\'wd¬æ\'whs\'t√â\' b,x.fmreu uy;d','f.d√§.uqj\" uyr.u','jpU. N[.Mu;.I.vr;.,yq;fngUk','nfhbfKt k`ufk','P'),(7515,'LW','2024-08-07','4242','045402596','4242-045402596-6-00','2',1000000,'030652','W.M.BALAMANIKE','146/B,\nHURIKADUWA,, MENIKHINNA\nYAKGAHAPITIYA','‡∂©‡∂∂‡∑ä.‡∂ë‡∂∏‡∑ä. ‡∂∂‡∑è‡∂Ω‡∂∏‡∑ê‡∂´‡∑í‡∂ö‡∑ö ‡∂∏‡∑í‡∂∫','‡∂±‡∑ú. 146 /‡∂∂‡∑ì,, ‡∑Ñ‡∑î‡∂ª‡∑ì‡∂ö‡∂©‡∑î‡∑Ä,, ‡∂∏‡∑ê‡∂´‡∑í‡∂ö‡∑ä‡∑Ñ‡∑í‡∂±‡∑ä‡∂±.\n‡∂∫‡∂ö‡∑ä‡∂ú‡∑Ñ‡∂¥‡∑í‡∂ß‡∑í‡∂∫.','v√≠\'t√Ø\' nd,ueKsfla √±h','hla.yms√°h\'','jpUkjp.lg;.vk;.ghynkzpNf','af;f`gpba','P'),(7516,'LW','2024-08-07','4242','045409103','4242-045409103-2-05','10',50000,'202147','MR. E. P. N. WIJESIRI','GALWALAYAYA ROAD\nTHANAMALWILA\nINFRONT OF THANAMALWILA BUS STAND','‡∂ä. ‡∂¥‡∑ì. ‡∂±‡∑í‡∑Ñ‡∑è‡∂Ω‡∑ä ‡∑Ä‡∑í‡∂¢‡∑ö‡∑É‡∑í‡∂ª‡∑í ‡∂∏‡∑Ñ‡∂≠‡∑è','‡∂ú‡∂Ω‡∑ä‡∑Ä‡∂Ω‡∂∫‡∑è‡∂∫ ‡∂¥‡∑è‡∂ª, ‡∂≠‡∂´‡∂∏‡∂Ω‡∑ä‡∑Ä‡∑í‡∂Ω\n‡∂≠‡∂´‡∂∏‡∂Ω‡∑ä‡∑Ä‡∑í‡∂Ω ‡∂∂‡∑É‡∑ä‡∂±‡∑ê‡∑Ä‡∂≠‡∑î‡∂∏ ‡∂â‡∂Ø‡∑í‡∂ª‡∑í‡∂¥‡∑í‡∂ß','B\' mS\' ksyd,a √∫f√æis√ü uy;d',';Ku,a√∫, niakej;=u b√à√ümsg','jpU.,.gp.vd;.tpn[rpup','jdky;tpy','P'),(7517,'LW','2024-08-07','4242','045422228','4242-045422228-5-05','10',50000,'161811','MR K N B NAIDU','NO 76/112,\nPITAGARA MAWATHA, DANKOTUWA\nNEAR THE PUBLIC MARKET-GONAWILA','‡∂ö‡∑ö.‡∂ë‡∂±‡∑ä.‡∂∂‡∑ì.‡∂±‡∑è‡∂∫‡∑í‡∂©‡∑î ‡∂∏‡∑Ñ‡∂≠‡∑è','5/‡∂í, ‡∂¥‡∑í‡∂ß‡∑è‡∂ú‡∑è‡∂ª ‡∂¥‡∑è‡∂ª,¬†‡∂Ø‡∂Ç‡∂ö‡∑ú‡∂ß‡∑î‡∑Ä\n‡∂ú‡∑ù‡∂±‡∑Ä‡∑í‡∂Ω ‡∂¥‡∑ú‡∂Ø‡∑î ‡∑Ä‡∑ô‡∑Ö‡∂≥‡∑É‡∑ê‡∂Ω ‡∂Ö‡∑É‡∂Ω','fla\'tka\'√Æ\'kdhsvq uy;d','oxfldgqj','jpU.Nf.vd;.gp.ehapL','jq;nfhl;Lt','P'),(7518,'LW','2024-08-07','4242','045435353','4242-045435353-8-05','10',50000,'017746','M.N.K.B.SUJATHA HALUWANA','175/23 E, MAHAWATTHA RD,\nPALANWATTHA, PANNIPITIYA\nFRIDAY FAIR,WELANWATHTA','‡∂ë‡∂∏‡∑ä.‡∂ë‡∂±‡∑ä.‡∂ö‡∑ö.‡∂∂‡∑ì.‡∑É‡∑î‡∂¢‡∑è‡∂≠‡∑è ‡∑Ñ‡∂Ω‡∑î‡∑Ä‡∂± ‡∂∏‡∑í‡∂∫','‡∂±‡∑ú. 175/23/‡∂ä,, ‡∂∏‡∑Ñ‡∑Ä‡∂≠‡∑ä‡∂≠ ‡∂¥‡∑è‡∂ª,, ‡∂¥‡∑ê‡∂Ω‡∑ê‡∂±‡∑ä‡∑Ä‡∂≠‡∑ä‡∂≠, ‡∂¥‡∂±‡∑ä‡∂±‡∑í‡∂¥‡∑í‡∂ß‡∑í‡∂∫\n‡∑É‡∑í‡∂ö‡∑î‡∂ª‡∑è‡∂Ø‡∑è ‡∂¥‡∑ú‡∂Ω.‡∑Ä‡∑ê‡∂Ω‡∂±‡∑ä‡∑Ä‡∂≠‡∑ä‡∂≠','t√Ø\'tka\'fla\'√Æ\'tia\' y√Üjk √±h','je,ekaj;a;','jpUkjp.vk;.vd;.Nf.gp.v];.`Ytd','ntnyd;tj;j','P'),(7609,'KP','2024-08-08','1707','061210629','1707-061210629-8-08','5',200000,'191969','WIMALADASA RATHNAYAKE','WASANA MANDIRAYA,\nBUS STAND,, WELIMADA.\nWasana Mandiraya , Bus Stand - Welimada','‡∑Ä‡∑í‡∂∏‡∂Ω‡∂Ø‡∑è‡∑É ‡∂ª‡∂≠‡∑ä‡∂±‡∑è‡∂∫‡∂ö ‡∂∏‡∑Ñ‡∂≠‡∑è','‡∑Ä‡∑è‡∑É‡∂±‡∑è ‡∂∏‡∂±‡∑ä‡∂Ø‡∑í‡∂ª‡∂∫,, ‡∂∂‡∑É‡∑ä ‡∂±‡∑ê‡∑Ä‡∂≠‡∑î‡∂∏‡∑ä ‡∂¥‡∑ú‡∑Ö,, ‡∑Ä‡∑ê‡∂Ω‡∑í‡∂∏‡∂©.\n‡∑Ä‡∑è‡∑É‡∂±‡∑è ‡∂∏‡∂±‡∑ä‡∂Ø‡∑í‡∂ª‡∂∫ ‡∂∂‡∑É‡∑ä ‡∂±‡∑ê‡∑Ä‡∂≠‡∑î‡∂∏‡∑ä‡∂¥‡∑Ö, ‡∑Ä‡∑ê‡∂Ω‡∑í‡∂∏‡∂©.','√∫u,odi r;akdhl uy;d','je,suv\'','jpU.lgps;A.uj;ehaf;f','ntypkl','P'),(7610,'KP','2024-08-08','1707','061219772','1707-061219772-3-05','5',200000,'212228','H S PREMACHANDRA','326/A WAUNANDA\nELLEPOLA, BALANGODA\nBALANGODA','‡∂ë‡∂†‡∑ä. ‡∑É‡∑î‡∂±‡∑í‡∂Ω‡∑ä ‡∂¥‡∑ä‚Äç‡∂ª‡∑ö‡∂∏‡∂†‡∂±‡∑ä‡∂Ø‡∑ä‚Äç‡∂ª ‡∂∏‡∑Ñ‡∂≠‡∑è','‡∂±‡∑ú. 326/A, ‡∑Ä‡∑Ä‡∑î‡∂±‡∂±‡∑ä‡∂Ø,‡∂á‡∂Ω‡∑ä‡∂Ω‡∑ö‡∂¥‡∑ú‡∂Ω, ‡∂∂‡∂Ω‡∂Ç‡∂ú‡∑ú‡∂©.\n‡∂∂‡∂Ω‡∂Ç‡∂ú‡∑ú‡∂©.','t√â\' iqks,a fma%upka√∏% uy;d','n,xf.dv\'','jpU.vr;.v];.gpNukr;re;jpu','gyq;nfhl','P'),(7611,'KP','2024-08-08','1707','061240621','1707-061240621-4-09','5',200000,'018226','N S DAIN','14/2/A\nSALAWATHTHA ROAD, WELLAMPITIYA\nKOTIKAWATHTHA  JUNCTION','‡∂ë‡∂±‡∑ä. ‡∂ë‡∑É‡∑ä. ‡∂©‡∑ö‡∂±‡∑ä ‡∂∏‡∑Ñ‡∂≠‡∑ä‡∂∏‡∑í‡∂∫','‡∂Ö‡∂Ç‡∂ö14/2‡∂í,, ‡∑É‡∑è‡∂Ω‡∑Ä‡∂≠‡∑ä‡∂≠ ‡∂¥‡∑è‡∂ª,, ‡∑Ä‡∑ê‡∂Ω‡∑ä‡∂Ω‡∂∏‡∑ä‡∂¥‡∑í‡∂ß‡∑í‡∂∫\n‡∂ö‡∑ú‡∂ß‡∑í‡∂ö‡∑è‡∑Ä‡∂≠‡∑ä‡∂≠ ‡∂∏‡∂Ç‡∑É‡∂±‡∑ä‡∂Ø‡∑í‡∂∫','tka\' tia\' f√¢ka √±h','fld√°ldj;a; uxika√àh','jpUkjp.vd;.v];.Nld;','nfhbfhtj;j','P');
/*!40000 ALTER TABLE `winners` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `winners_temp`
--

DROP TABLE IF EXISTS `winners_temp`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `winners_temp` (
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
  `special_no` varchar(6) DEFAULT NULL,
  `draw_time` datetime DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7544 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `winners_temp`
--

LOCK TABLES `winners_temp` WRITE;
/*!40000 ALTER TABLE `winners_temp` DISABLE KEYS */;
INSERT INTO `winners_temp` VALUES (7368,'LW','2024-08-03','4240','445710829','4240-445710829-6-06','10',50000,'080911','K. W. K. U. JAYALAL','NO 107 JANAUDANA GAMMANAYA,\nMIDDENIYA\nINFRONT OF MADURASA HOTEL-  MIDDENIYA','‡∂ö‡∑ö. ‡∂©‡∂∂‡∑ä. ‡∑ô‡∂ö‡∑ä. ‡∂ã‡∂Ø‡∑è‡∂ª ‡∂¢‡∂∫‡∂Ω‡∑è‡∂Ω‡∑ä ‡∂∏‡∑Ñ‡∂≠‡∑è','‡∂±‡∑ú. 107, ‡∂¢‡∂± ‡∂ã‡∂Ø‡∑ä‚Äç‡∂∫‡∑è‡∂±‡∂ú‡∂∏,  ‡∂∏‡∑í‡∂Ø‡∑ä‡∂Ø‡∑ô‡∂±‡∑í‡∂∫.\n‡∂∏‡∂∞‡∑î‡∂ª‡∑É ‡∂Ö‡∑è‡∂¥‡∂± ‡∑Å‡∑ò‡∂Ω‡∑è‡∑Ä ‡∂â‡∂Ø‡∑í‡∂ª‡∑í‡∂¥‡∑í‡∂ß-‡∂∏‡∑í‡∂Ø‡∑ä‡∑ô‡∂Ø‡∂±‡∑í‡∂∫','fla\'v√≠\' fla\'Wodr ch,d,a uy;d','√±oafoKsh','jpU.Nf.lgs;A+.Nf.A+.[ayhy;','kpj;njdpa','P',NULL,NULL),(7369,'LW','2024-08-03','4240','445723954','4240-445723954-9-06','10',50000,'141472','M.G.K.R.PRASAD','511, CHAMPA MAWATHA\nANDAMKULAM, TRINCOMALEE\nTRINCOMALEE ORSHILL','‡∂ë‡∂∏‡∑ä.‡∂¢‡∑í. ‡∂ö‡∑î‡∑Ç‡∑è‡∂±‡∑ä ‡∂ª‡∂¢‡∑í‡∂≠ ‡∂¥‡∑ä‚Äç‡∂ª‡∑É‡∑è‡∂Ø‡∑ä ‡∂∏‡∑Ñ‡∂≠‡∑è','‡∂Ö‡∂Ç‡∂ö 511, ‡∂†‡∂∏‡∑ä‡∂¥‡∑è ‡∂∏‡∑è‡∑Ä‡∂≠, ‡∂Ü‡∂±‡∑ä‡∂Ø‡∂∏‡∑ä‡∂ö‡∑î‡∂Ω‡∂∏‡∑ä, ‡∂≠‡∑ä‚Äç‡∂ª‡∑í‡∂ö‡∑î‡∂´‡∑è‡∂∏‡∂Ω‡∂∫\n‡∂ï‡∂ª‡∑ä‡∑É‡∑ä ‡∑Ñ‡∑í‡∂Ω‡∑ä ‡∂≠‡∑ä‚Äç‡∂ª‡∑í‡∂ö‡∑î‡∂´‡∑è‡∂∏‡∂Ω‡∂∫','t√Ø\'√∞\'l=Idka r√∞; m%idoa uy;d','¬¥¬æia ys,a ;%sl=Kdu,h','jpU.vk;.[p.Nf.Mu;.gpurhj;','Xu];`py; jpUNfhzkiy','P',NULL,NULL),(7370,'LW','2024-08-03','4240','445737079','4240-445737079-2-06','10',50000,'151616','L.P. CHANDRAPALA','NO 63 KURUNEGALA ROAD\nPANNALA\nPannala','‡∂ë‡∂Ω‡∑ä.‡∂¥‡∑ì. ‡∂†‡∂±‡∑ä‡∂Ø‡∑ä‚Äç‡∂ª‡∂¥‡∑è‡∂Ω ‡∂∏‡∑Ñ‡∂≠‡∑è','‡∂±‡∑ú. 63, ‡∂ö‡∑î‡∂ª‡∑î‡∂´‡∑ë‡∂ú‡∂Ω ‡∂¥‡∑è‡∂ª, ‡∂¥‡∂±‡∑ä‡∂±‡∂Ω.\n‡∂¥‡∂±‡∑ä‡∂±‡∂Ω','t,a\'mS\' pka√∏%md, uy;d','mkak,','jpU.vy;.gP.re;jpughy','gd;dy','P',NULL,NULL),(7371,'LW','2024-08-03','4240','445750204','4240-445750204-7-06','10',50000,'018035','P.D.M. PUSHPAKUMARA','NO.71, RANAVIRUGAMA\nAKARAWITA, KOSGAMA\nNEAR THE HOSPITAL ROAD, SALAWA, KOSGAMA','‡∂¥‡∑ì.‡∂©‡∑ì.‡∂ë‡∂∏‡∑ä. ‡∂¥‡∑î‡∑Ç‡∑ä‡∂¥‡∂ö‡∑î‡∂∏‡∑è‡∂ª ‡∂∏‡∑Ñ‡∂≠‡∑è','‡∂±‡∑ú. 71, ‡∂ª‡∂´‡∑Ä‡∑í‡∂ª‡∑î‡∂ú‡∂∏,, ‡∂Ö‡∂ö‡∂ª‡∑Ä‡∑í‡∂ß, ‡∂Ö‡∑Ä‡∑í‡∑É‡∑ä‡∑É‡∑è‡∑Ä‡∑ö‡∂Ω‡∑ä‡∂Ω.\n‡∑Å‡∑è‡∂Ω‡∑è‡∑Ä ‡∂ª‡∑ù‡∑Ñ‡∂Ω ‡∂¥‡∑è‡∂ª ‡∂Ö‡∑É‡∑Ö. ‡∂ö‡∑ú‡∑É‡∑ä‡∂ú‡∂∏,','mS\'√£\'t√Ø\' mqIaml=udr uy;d','id,dj frday, mdr fldia.u\"','jpU.gp.B.vk; G\\;g Fkhu','rhyht> nfh];fk','P',NULL,NULL),(7376,'LW','2024-08-04','4241','045411291','4241-045411291-6-08','10',50000,'171895','W.B.PATHMASIRI','331/1 RAJANGANAYA\nTRACK 15, PAHALA MARAGAHAWEWA,\nRAJANGANAYA JUNCTION,KALA OYA','‡∂©‡∂∂‡∑ä.‡∂∂‡∑ì. ‡∂¥‡∂≠‡∑ä‡∂∏‡∑É‡∑í‡∂ª‡∑í ‡∂∏‡∑Ñ‡∂≠‡∑è','331/1‡∂ª‡∑è‡∂¢‡∑è‡∂Ç‡∂ú‡∂±‡∂∫, ‡∂∫‡∑è‡∂∫ - 15, ‡∂¥‡∑Ñ‡∂Ω ‡∂∏‡∑è‡∂ª‡∂ú‡∑Ñ‡∑Ä‡∑ê‡∑Ä.\n‡∂ª‡∑è‡∂¢‡∑è‡∂Ç‡∂ú‡∂±‡∂∫ ‡∑Ñ‡∂±‡∑ä‡∂Ø‡∑í‡∂∫, ‡∂ö‡∂Ω‡∑è‡∂î‡∂∫.','v√≠\'√Æ\' m;auis√ü uy;d','rdcdx.kh yka√àh\" l,dTh\'','jpU.lgps;A.gp.gj;krpup','uh[hq;fda re;jp> fyh Xah','P','179522',NULL),(7377,'LW','2024-08-04','4241','045424416','4241-045424416-9-08','10',50000,'161712','D.C. HEMANTHA','JAYATHILAKA HOTEL,\nPOTTUKKULAMA,, PALLAMA.\nPALLAMA.','‡∂©‡∑ì.‡∑É‡∑ì. ‡∑Ñ‡∑ö‡∂∏‡∂±‡∑ä‡∂≠ ‡∂∏‡∑Ñ‡∂≠‡∑è','‡∂¢‡∂∫‡∂≠‡∑í‡∂Ω‡∂ö ‡∑Ñ‡∑ù‡∂ß‡∂Ω‡∂∫,, ‡∂¥‡∑ú‡∂≠‡∑ä‡∂≠‡∑î‡∂ö‡∑ä‡∂ö‡∑î‡∑Ö‡∂∏,, ‡∂¥‡∂Ω‡∑ä‡∂Ω‡∂∏.\n‡∂¥‡∂Ω‡∑ä‡∂Ω‡∂∏.','√£\'iS\' fyauka; uy;d','m,a,u\'','jpU.b.rp N`ke;j','gy;yk','P','179522',NULL),(7378,'LW','2024-08-04','4241','045437541','4241-045437541-2-08','10',50000,'233158','D.M.JAYAWEERA','175, LEMBET SILVA ROAD, 6 TH MILE POST\nANDIAMBALAMA\n16 TH MILE POST,ANDIAMBALAMA','‡∂©‡∑ì. ‡∂ë‡∂∏‡∑ä. ‡∂¢‡∂∫‡∑Ä‡∑ì‡∂ª ‡∂∏‡∑Ñ‡∂≠‡∑è','‡∂Ö‡∂Ç‡∂ö 175, ‡∂Ω‡∑ê‡∂∏‡∑ä‡∂∂‡∂ß‡∑ä ‡∑É‡∑í‡∂Ω‡∑ä‡∑Ä‡∑è ‡∂∏‡∑è‡∑Ä‡∂≠,¬†6 ‡∂ö‡∂´‡∑î‡∑Ä, ‡∂Ü‡∂û‡∑í‡∂Ö‡∂∏‡∑ä‡∂∂‡∂Ω‡∂∏\n¬†6 ‡∂ö‡∂´‡∑î‡∑Ä,‡∂Ü‡∂û‡∑í‡∂Ö‡∂∏‡∑ä‡∂∂‡∂Ω‡∂∏','√£\' t√Ø\' ch√πr uy;d','¬†6 lKqj\"wd√ßw√Øn,u','jpU.b.vk;.n[atPu','Mz;bmk;gyk','P','179522',NULL),(7388,'LW','2024-08-06','4242','045406600','4242-045406600-9-03','10',50000,'030643','D.R.WIJESINGHA','H 8/ A, UDUMULLA\nMOLLIGODA, MAWANELLA\nGALAHA JUNCTION','‡∂©‡∑ì.‡∂Ü‡∂ª‡∑ä. ‡∑Ä‡∑í‡∂¢‡∑ö‡∑É‡∑í‡∂Ç‡∑Ñ ‡∂∏‡∑Ñ‡∂≠‡∑è','‡∂ë‡∂†‡∑ä8/‡∂í, ‡∂ã‡∂©‡∑î‡∂∏‡∑î‡∂Ω‡∑ä‡∂Ω, ‡∂∏‡∑ú‡∂Ω‡∑ä‡∂Ω‡∑í‡∂ú‡∑ú‡∂©,, ‡∂∏‡∑è‡∑Ä‡∂±‡∑ê‡∂Ω‡∑ä‡∂Ω\n‡∂ú‡∂Ω‡∑Ñ ‡∑Ñ‡∂±‡∑ä‡∂Ø‡∑í‡∂∫.','√£\'wd¬æ\' √∫f√æisxy uy;d','.,y yka√àh\'','jpU.b.Mu;.tpN[rpq;`','fy`h re;jp','P','138036','2024-08-06 15:21:07'),(7389,'LW','2024-08-06','4242','045419725','4242-045419725-1-03','10',50000,'191964','T. J. P. PERERA','WARAKARODA WATTA,\nWELIMADA ROAD,, BANDARAWELA.\nDHARMAWIJAYA MAWATHA, NEAR SATHOSA','‡∂ß‡∑ì.‡∂¢‡∑ö.‡∂¥‡∑ì.  ‡∂¥‡∑ô‡∂ª‡∑ö‡∂ª‡∑è ‡∂∏‡∑Ñ‡∂≠‡∑è','‡∑Ä‡∂ª‡∂ö‡∂ª‡∑ù‡∂Ø‡∑Ä‡∂≠‡∑ä‡∂≠,, ‡∑Ä‡∑ê‡∂Ω‡∑í‡∂∏‡∂© ‡∂¥‡∑è‡∂ª,, ‡∂∂‡∂´‡∑ä‡∂©‡∑è‡∂ª‡∑Ä‡∑ô‡∂Ω.\n‡∂∞‡∂ª‡∑ä‡∂∏‡∑Ä‡∑í‡∂¢‡∂∫ ‡∂∏‡∑è‡∑Ä‡∂≠, ‡∑É‡∂≠‡∑ú‡∑É ‡∂Ö‡∑É‡∂Ω ‡∂∂‡∂´‡∑ä‡∂©‡∑è‡∂ª‡∑Ä‡∑ô‡∂Ω','√†\'f√æ\'mS\' fmf¬ærd uy;d','nKavdrfj,','jpU.B.N[.gP.ngNuuh','gz;lhutis','P','138036','2024-08-06 15:21:07'),(7390,'LW','2024-08-06','4242','045445975','4242-045445975-7-03','10',50000,'020327','A.M. NIHAL BANDARA','WADUGAMA PANSALA PARA\nDODAMGODA\nCentral Junction , Nagoda','‡∂í.‡∂ë‡∂∏‡∑ä. ‡∂±‡∑í‡∑Ñ‡∑è‡∂Ω‡∑ä ‡∂∂‡∂´‡∑ä‡∂©‡∑è‡∂ª ‡∂∏‡∑Ñ‡∂≠‡∑è','‡∑Ä‡∂©‡∑î‡∂ú‡∂∏ ‡∂¥‡∂±‡∑ä‡∑É‡∂Ω ‡∂¥‡∑è‡∂ª, ‡∂Ø‡∑ú‡∂©‡∂∏‡∑ä‡∂ú‡∑ú‡∂©.\n‡∑É‡∑ö‡∂±‡∑ä‡∂ß‡∑î‡∂Ω‡∑ä ‡∑Ñ‡∂±‡∑ä‡∂Ø‡∑í‡∂∫, ‡∂±‡∑è‡∂ú‡∑ú‡∂©.','ta\'t√Ø\' ksyd,a nKavdr uy;d','fikag%,a yka√àh\" kdf.dv\'','jpU.V.vk;.ep`hy; gz;lhu','ehnfhil','P','138036','2024-08-06 15:21:07'),(7394,'LW','2024-08-07','4242','045404028','4242-045404028-1-03','10',50000,'099007','K. THILAKAWATHY','91/08, KARAINAGAR ROAD,\nKODDADY,, JAFFNA.\nHospital Road, Jaffna','‡∂ö‡∑ö. ‡∂≠‡∑í‡∂Ω‡∂ö‡∑è‡∑Ä‡∂≠‡∑ì ‡∂∏‡∑Ñ‡∂≠‡∑ä‡∂∏‡∑í‡∂∫','‡∂±‡∑ú. 91/8, ‡∂ö‡∂ª‡∑ô‡∂∫‡∑í‡∂±‡∂ú‡∂ª‡∑ä ‡∂¥‡∑è‡∂ª,, ‡∂ö‡∑ú‡∂ß‡∑ä‡∂ß‡∂©‡∑í,, ‡∂∫‡∑è‡∂¥‡∂±‡∂∫.\n‡∑Ä‡∂∫‡∑í‡∂ª‡∑Ä‡∂ª‡∑ä ‡∂ö‡∑ù‡∑Ä‡∑í‡∂Ω ‡∂Ö‡∑É‡∑Ö, ‡∂∫‡∑è‡∂¥‡∂±‡∂∫','fla\' ;s,ldj;S uy;aa√±h','jhsrj¬æ flda√∫, wi,\" hdmkh','jpUkjp.Nf.jpyfhtjp','itutu; Nfhtpy;yb> aho;g;ghzk;','P','209402','2024-08-07 14:42:24'),(7395,'LW','2024-08-07','4242','045417153','4242-045417153-4-03','10',50000,'060841','M.V. SOMASIRI','ISURU, BUDAPANAGAMA\nUNANVITIYA, GALLE\nNagoda Junction Galle','‡∂ë‡∂∏‡∑ä. ‡∑Ä‡∑ì. ‡∑É‡∑ù‡∂∏‡∑É‡∑í‡∂ª‡∑í ‡∂∏‡∑Ñ‡∂≠‡∑è','‡∂â‡∑É‡∑î‡∂ª‡∑î \'\' ‡∂∂‡∑î‡∂Ø‡∂¥‡∂±‡∑è‡∂ú‡∂∏, ‡∂ã‡∂±‡∂±‡∑ä‡∑Ä‡∑í‡∂ß‡∑í‡∂∫, ‡∂ú‡∑è‡∂Ω‡∑ä‡∂Ω.\n‡∂±‡∑è‡∂ú‡∑ú‡∂© ‡∑Ñ‡∂±‡∑ä‡∂Ø‡∑í‡∂∫, ‡∂ú‡∑è‡∂Ω‡∑ä‡∂Ω','t√Ø\'√π\' fidauis√ü uy;d','kdf.dv yka√àh\" .d,a,','jpU.vk;.tp.Nrhkrpup','ehnfhl> fhyp','P','209402','2024-08-07 14:42:24'),(7396,'LW','2024-08-07','4242','045430278','4242-045430278-7-03','10',50000,'151718','V H JINASENA','WELIHERAGEDARA\nKUMBUKGATE\nNear the Ceylon Filling Station, Kumbukgate','‡∑Ä‡∑ì.‡∂ë‡∂†‡∑ä. ‡∂¢‡∑í‡∂±‡∑É‡∑ö‡∂± ‡∂∏‡∑Ñ‡∂≠‡∑è','‡∑Ä‡∑ê‡∂Ω‡∑í‡∑Ñ‡∑ê‡∂ª ‡∂ú‡∑ô‡∂Ø‡∂ª, ‡∂ö‡∑î‡∂π‡∑î‡∂ö‡∑ä‡∂ú‡∑ê‡∂ß‡∑ö.\n‡∂∏‡∂Ç‡∂¢‡∑î‡∂Ω ‡∑É‡∑ä‡∂ß‡∑ù‡∂ª‡∑ä‡∑É‡∑ä, ‡∂∂‡∑ô‡∂Ω‡∑í‡∂ú‡∂Ω‡∑ä‡∂Ω ‡∂¥‡∑è‡∂ª, ‡∂ö‡∑î‡∂∏‡∑î‡∂ö‡∑ä‡∂ú‡∑ê‡∂ß‡∑ö.','√π\'t√â\' √∞kfiak uy;d','l=Uqla.ef√ú\"l=reKE.,','jpU.tP.vr;.[pdNrd','FKf;nfNl','P','209402','2024-08-07 14:42:24'),(7397,'LW','2024-08-07','4242','045443403','4242-045443403-1-03','10',50000,'222515','A.W.M.H.M.JAYARATHNA','F/2, KAHANAVITA\nDEHIOVITA\nF/2, KAHANAVITA, DEHIOVITA','‡∂í.‡∂©‡∂∂‡∑ä.‡∂ë‡∂∏‡∑ä.‡∑Ñ‡∂ª‡∑ä‡∑Ç ‡∂∏‡∑ú‡∑Ñ‡∑è‡∂±‡∑ä ‡∂¢‡∂∫‡∂ª‡∂≠‡∑ä‡∂± ‡∂∏‡∑Ñ‡∂≠‡∑è','‡∂ë‡∑Ü‡∑ä /2, ‡∂ö‡∑Ñ‡∂±‡∑è‡∑Ä‡∑í‡∂ß, ‡∂Ø‡∑ô‡∑Ñ‡∑í‡∂ï‡∑Ä‡∑í‡∂ß\n‡∂ö‡∑Ñ‡∂±‡∑è‡∑Ä‡∑í‡∂ß, ‡∂Ø‡∑ô‡∑Ñ‡∑í‡∂ï‡∑Ä‡∑í‡∂ß','y¬æI fudydka chr;ak uy;d','lykd√∫g\" foys¬¥√∫g','jpU.lgps;A.vk;.vr;.vk;.[auj;d','nj`pXtpl','P','209402','2024-08-07 14:42:24');
/*!40000 ALTER TABLE `winners_temp` ENABLE KEYS */;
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
INSERT INTO `zodiacs` VALUES (1,'LW','A','ARIES','‡∂∏‡∑ö‡∑Ç',NULL,_binary 'âPNG\r\n\Z\n\0\0\0\rIHDR\0\0\0L\0\0\0`\0\0\0∑˘îf\0\0\0sRGB\0Æ\Œ\È\0\0\0gAMA\0\0±è¸a\0\0\0	pHYs\0\0\√\0\0\√\«o®d\0\0äIDATx^\Ìö;R\‰JE\Ÿ ˚`≥V¿Ò\«èÙºCÃâHíí∫\Î\'5›à˝™§\ SôYR\√\Õ\ÈPï`ï:ÄU\Í\0V©X•`ï\⁄\ÿ\Î\Î\Î\'˚éö\n\Ï˝˝˝ÙÙÙt˙ı\Î\◊\È\Ê\Ê¶h\\£\Õ\€\€€ø^◊≠)¿àû˚˚˚\"†5£œµÉ\nåàZu{{˚q\Ì\·\·\·\√÷Äq◊™a¿ûüü?†D«Å\¬y@.âàP\Ó{wwwzyy˘\◊\Íz4\ÿ\„\„\„\'g9n)\Íøˇ˛tåh\\æµ∫ÅEXDI\Ô\ÍWJk\Ó˚\Áœü-ˆU∞ã\’.G\«8JªºRrLÙê≤%ëé•\ﬂ{QhÜ£\—˘(@\Â4=g¥/	®π-©ªóöÅ9˚l£Ju£à!\\«π\ÕR:ó¢çI\⁄#⁄öÄ=8]J;Rr\Õ1A\‰(-â\’4\ﬁ€∫∂U#\›JÉç∞ÿø§¯\«{-’≤¨\“K1«π~\ŒR50 1»òä\÷R-*©tØKïSü{lm\’¿Ñc\·çiRY\–k˚)¢-\◊B¢m¶™Å90ƒÄ=\∆˘Z\Ÿ˜ít$zòúR\Í1y\÷Bå˝Y_	M¿åkIKJE\ÿkıP1äx\÷RΩr1\“Z&ÒúöÄ¨|\Ï\“\⁄A?útÑ∞§∏(hîÑµà~¨©\0^õêZU\√a`9õ8æ&[z˘å∂&R\0Xç\„yQıH50\Â@÷¢+ß`\"Lõë6*G˚Ω/ªM¿òuQ©î\”b©`o°∏í∑\‘€®&`Ä\ bîÉÛıcoQ˜Ñv…™º§&`Æé•[\ÃŸé,∂#$∞ûI\ÏñÅxû\»\⁄+˝ñ\ƒX\÷3∂&`ÆzQ¶)∞z\Îh\»2—ª\»4#Ää≥\◊Sf\ \Z\÷˝M¿P¸ÙpE$%[î?cà\–\—\“qe\Ôπw30\≈\√HmëßØãDúuœµºl2ä∫_L¶µU\€|ïå≤6hê3(grøeÒ\À\0xk\n(æ˜≠\Ÿ.5,äó\ﬁ\Ë/5˙ñjJ	\0ë¢Ö%\„:\—I3>∂@\Ô©]™Xî—≥Êå∂**F⁄ö≠¥eMCÅeôñZå\ƒ\ZëÆqà \0ô˙[j*∞,lÜ\Ï\«=ˆ‘∑∂uDe\Ìåî™’èVª¥I`{k\”∏\Í’æiˇX`:]˚q˛#ÅÒéÑ\√Ò£˝R˝H`z\Ê]¨V?o\ﬂ:åÛµä˝gø…ü\”&¿|\√\ÁmΩU[˚\ﬂB”Å\≈\Ë\Ëq∂\'•Gj:0£´•\ÿGıºÙé\‘T`±X˜~zØ^Ωö\n\Ãﬂ¥F9)¸¸ìˆñö,˛t\›]\ /Ö=\Î\ÿ4`D\Œı¨åY˛!cœ¥ú,˛/\√\ËÙÒá\ƒ\⁄\Ô\—Qö\Ã\Ëö·ò´\Â\»»≠—¥îÙΩ	˝*\‡}˜xâù]F+\Ê(G|9¥j*0ƒõæ´õN∂|OFç˙zh\—t`*ˇ\Âß7\‚ˆä≤ÕÄ©∏Çb§,\Áj£\Œ\‚èm˘^∂90DJ)FúF\‰±H\0(\Z\Ì9_\ÍÉmı/Vª\0ã\¬Q`î˛5\‡úQYX∂¸çlw`Y\‘:\"\nDî\∆1\Á©{ΩãFèÆÿµ´\Z\·O}â≥OJmô{™\ZiA˝\0˚¿£˜~;\‹\€r\Â´˘\ﬁ]FA\Œı\"æÑbÆjlç2∂±ﬂπö\√s\0\Œµ÷∞\Ÿ\‚\Ÿ¯q)¥\"0níóoúA]ú!\‹\‚,¿p\ÏÉ\√~\ZaK\‡xñ/±Ùa@ß\œ:7°Q\≈\È®+Pº˚\\∑ù?\Z\«M)\Œa§/\€\“/<Éˆä\Áq\Ãpèk\”`\Œ,N\"ˆÅàxç≠—Ñ\”GPŸå\“(\'$*ó&∆æå¡®uåà\Î•˚óD_Ö_ \ÁÙò0[fõzM@Ù<vK4Å\0!}c$)\⁄F\«\—\Z∞ÿû{\∆Û\ÓücT˙e¬ß5-ã¥H\„sfÿè\Ì¨o¿\Ê\ÿkYÙµ˛!S\ZL\Êæ—Ü\‚˘sä\„pºà\Á\Â\…\À˙\‚ÅQ\”\Áò\◊h\«\0\Ÿ\Ê\Î<\‘\„\Zm\‹/âk±\ËÎÄé-C¥q,Ò¸öº/b\ﬂ\Á—üg≠\È\Îîˇ\'\„F\Ã<∆æ\‰\Ÿråì‹ú-\«:\Ï@?Æc¿ƒÄX\Áπ\ÓÄ1\∆`\‰q\Ã$\·[˜ci†ØÁóåvà>ûcü1≥\œ3ó&UÅ!\Ó\‡Û\Ã\«k2\nGxpl\„`ó4\'\nxÙQLí˜\ f\ÈàcZ2\'Ωt\r\„˘Kì™Å*\Î\0V©i¿HS\¬<ß3!üS3µ\«\÷ƒ•t4u\\eK©<C”ÄYè∞(-N\”a!∞/h⁄±∞\ÿV£&b¥\ÂYú\«÷™ö,:\¬6~	U>˜ç®í\Ï\ÔO?£sÜ¶\0Û\’pD¢J\∆>Á∏Ü2∞RÑ)“êˆ<ß¥bè\÷`8\Ë;î¨QãF˚X\√8ÅÖm¥(R–¥∆æUJñÄ`§gº.H|ˇâ\◊KÄ£çc\‡\”ñÜ\ﬂ\Ÿ¬ã#ö≥èC\Á\0\”ˆR`Fo¨a>kñÜﬂô¡\ZMätBÜt\‹sqXgÛzLE\Ì\€}S§ÙyYj\√u!∞,¢\«\Ÿbˇÿ¶ÙÏëöªˇS¿*u\0´\‘¨R∞J¿*u\0´\‘¨R∞J¿™t:˝î\∆;Ù±\0\0\0\0IENDÆB`Ç'),(2,'LW','B','TAURUS','‡∑Ä‡∑ò‡∑Ç‡∂∑',NULL,_binary 'âPNG\r\n\Z\n\0\0\0\rIHDR\0\0\0I\0\0\0Y\0\0\0r•	G\0\0\0sRGB\0Æ\Œ\È\0\0\0gAMA\0\0±è¸a\0\0\0	pHYs\0\0\√\0\0\√\«o®d\0\0yIDATx^\Ìô=R\Ï:Ö\Ÿ ˚∏ã`	¨Ä\rêììíí±ÉπıQ|\‘)a{d[\“Ãªœß™À£∑∫è∫[2‹úú\≈ARí*pêTÅ\Ó$}~~û^^^Nß˚˚˚/y||¸\ÍØ\≈\”\”\”œª\Ì\◊\◊\◊\Ô\—˛\ËJ\Œ\‹\‹\‹|\…\Ì\Ì\ÌW˚˝˝˝{t=x\ËR\ÁÛÛÛ˜h?t!\È\„\„\„\«ÑHj	¢\Ó\Ó\ÓG?Q\⁄\ÕI\"\r4æAâ?˛¸¨C\ZˆBSí\ \Íi8µ!MI ù\Ìit\"\◊cÉz†I\ÂÆ\"{ät-\ 5{lL3í(û•¡CNûb\Õ)ﬁå$çL≤HøûäëW\r§5öh§`k \—\√n\⁄\ÓUó2ΩY?\Îak4\—H\Ì\—@H\ 6\“˙vúëczIRè\‚\›<íºÿï)Ä3{\n9»ºm#|\ﬁ8f_èãe≥\ÿL\„!\rUˆ)‹îç∂©\Ô7˙RßÀ´\Ìå\ŒLÔ∑∑∑\Ô\ﬁv\ÿEN\ÍPlì®rl´†=I∫ÛÛ\ƒhUZaI\ÏV\Z7\'8E40øLøµ\¬zê†î\—5\'kˇ\‚0Ö\’$µà\nÖ\ËH\«!íTDX\«˛LÂ≠ÇŒ≠®&âE\“X~\„\·Oh-\Ï⁄íC÷£-uÉÙ%*ó\"˝\Ã¡ûú\„ø%™Ib1œÖ\»YBm-B>¡∆îf\r,¡‹¥Å\Ã56Õí\ƒNî\ Ÿô⁄Çh\r\ B\€êbT\Õ$∞y*kSp1í≤8µ¿hv∑AÇH`ùZg3˝≠ã$aD\Ó@çA¶ç\0ı\r€∞s.¢à§$h)=ßPU∏\À\Z\√\"ÙABjaDZõñ-êˆYo¥+≥Y\"sU$ú.úH	ô≤£î5%#QMí ºY\"¶AF•ö`ß\ÏPà¨µ—ìXMR	4µ\Ã˚su´5í$ëv\Ì\≈nííTÜ5;\Ÿ\Í§cX\'ıMë\‘MµZ@)é	\ÿR4Y3Z≠IÂ∫≠–î§ºÄ&Yø∂:B\‰®\…TB\'}Dl4èO	IÉ!LGê-0ïë<rcZ’†\ÕIJ£Àù≈â≠\Èf-Bø\∆]\◊\Z\ÕIê#QkÆˇkatıæóu!	$Q{ˆ<$ ®µ\Ó\›Hû:-ù!\≈Úî\Î˝\r∫í∏°[7Z§û∫êºÙDwí@Û=;ü)\\\n=1Ñ$\‡`\ÎG&ê†ûá¡Üë\‰I¥ı®\ŒOèQi&Üë§É{\Ó3\Íôj`Iy\ ÌâÇ\‘\”˚\ÿOt\'â#[\«Z\\˙zßM°;I˛\◊ÒdÉ8\nxMTq2Êßà\'e\¬k—ù$6\"2m\Ê\"Çt èb\”+xØ\⁄\›IÚÛ\Èhˆ\'íH\»˘\'ìÜ§πã§i\»s\n§$Qàdëˆì\‰üJ7\‡ß\œ=ªüQ9\‚õM!)S°)µ \Z≥>\ÕE_/!	@î•ê:8	DX\n}YÙï=˜¨≠Fí(ù^#£o\⁄\‚\ÍI\ 4\€S\œˆ`8IôB:ùi¶¢\«˘k\ÍXK\')o\‡\Á˛l\¬\—_;∑\'Üìîé#suÜh\ Bü\—5\Z\√IMd¯-\«X˛\rπdÅãê≤\÷,	5\Ï“∏IÄîQ£p™çºU/\·¢$%¶N∂k¡’êtÕò%âSà]\Õ/û\‡D\·¶QØz¶\⁄Zü&I*ãj\Ô\‚â\—\‘&jî)«â6w=ÿãµı\ÓI˛áL~#8\‡á%\ ˘m\Ì¿A\⁄8àÃç˘zK`4\Î8á\ﬂ\0¢x∑5\‘_ã\…H\ á1ûªÚdú\'¿¡úüc¸vå>\»˜)\–\…\›r Öqﬂá \ÔH\Áv\«KB\Ÿ$S+\ﬂg\Õs˙≥$\Í`dHòb{ä$˙ú£@¿\⁄\Ó&˙%\„yó\'Ç	\Âù%\‰\\°\ÓCØ©¨M\Ákeò\◊)\–acIëH7J\Ï\√Ê†Éßøø\—	òGø∫\—\≈z\“9\ﬁYB\Œ\Ë\’\«\ÏÙ’§ﬁØïQX\ZÑ#8érû8¿	\”\∆X\‘HT„º´QÙõ\Œ\'¸—ß6)ù\ÎAO|;á_+\ÎÑ\ \ŸY\"D\Â8dî\‡òOCò9\Ã7\"iÛõ˜$œöÉ\ﬁgm⁄åKúd¢{¶Ñ9<y\'˚µ\'\«\ËC≤\Ô&∑G\Á\0(\Ã~\⁄\Ã\≈)˚pÿÖSèDõ~A?mûF¨Nª.pì¶Ñ˜!xj=Kc5Xé\·	∞ (p«ß07Üvù\Ÿ\Ó≤Qp\rXMRk@ı\¬\Ë\‚	a5µb.N\“õH¢òó˘Mü \n\ +S\'€æOö!¶¥µ$ëm\∆YÒù\ÿDí8\≈#ñt°ùE\«\È\„)l;ñBm\¬i\«D\Ía<˚{`W∫ALy7¡`N(åvw\”9aªfL\‰\\\"äuµÕ∫\÷\ZMIbwqÇ\'ò\Z\Èú(â4\„Iª6í¢∂A†)I8à\—8Å\·\Ót:\'l;F\ÍtÅ¢\‘\√<à5\›jø\≈÷¢)I8à±)Ù¸çs¥ì$ûFd\«J\“hCHí\¬;iKK4#…Çù`\Ãn≠b\Á\Èáê$ı\ÿf\ÔZÉ¯\r úy¶)ÛÆ2íp\»ZÄ\—e]¿QÑ3Fá)cp§´\Àq\ﬁ+\Á±&$!\Â\⁄-±ã§ˇí*pêTÅÉ§\n$U\‡ ©I8H:ã\”\È/#û\Ì\∆,+öG\0\0\0\0IENDÆB`Ç'),(3,'LW','C','GEMINI','‡∂∏‡∑í‡∂Æ‡∑î‡∂±',NULL,_binary 'âPNG\r\n\Z\n\0\0\0\rIHDR\0\0\0J\0\0\0Y\0\0\0ôí≤D\0\0\0sRGB\0Æ\Œ\È\0\0\0gAMA\0\0±è¸a\0\0\0	pHYs\0\0\√\0\0\√\«o®d\0\0üIDATx^\Ìò=≤;Ö\Ÿ ˚`,Å∞rrbRRBB2v0Ø>\Í~U\Á˘µmπ\Ê\Œ}5ßJ’û∂lK«í\Ïûw∑\'JxUƒì®\"ûDÒ$™àCD˝˛˝˚ˆ\Î◊Ø%y´X&\nr>˛|{˜\Ó\›nyˇ˛˝\Ì”ßO∑\Ôﬂø\ﬂ˛¸˘Û2Ûccâ(ú\¬I\∆YH˚Ú\Â\À\ﬂˆ\÷Ôîè?˛ã0\Â\Î◊Ø/+<.ñà\"páè\‚«è…ì,\Ê$ZKD}˚ˆ\ÌØS>|¯O\ \€:¥íN\Ë•<5•\ﬁH ì®©¬¥<#ZØ¿ÆbûNYà6%ã}\’Ò‹ÑÇ\ÔÖe¢\0\≈\ZáFi°:ë@˙D\„£aQPâ\»\¬Òï(Å$Ù˛¸˘Ú\Ê1∞Lîª^u\‹†\ZU\ÍÛ|$,\Âë\ŒUÅ4\⁄[\⁄_ÅD9í˜≤\ﬁaÇ>µÒ™K\ÏQ\–\Z\«eg0RC[\Ë\‹\ËF2zD¨\nsùôæKDY\ƒqf\Âd2\nGc\“IOS#\ná+˜3tÿ®år6\Ô,\Ânk0§3=H\‘(¢àLtpÚ∞)\⁄[Ω¢åP&\ \œ¢\n@V¶\…(ZZ¢òr[xˇZç\ÿ\⁄;\ﬂîâ2ú3¸iWä\'\„àHri\' \«>ÇgsW YG“∞DîM´H\Á!áy$,#\À\Õ\‡ùŒµ:{\·‹£Ù°DT•∆å†√π£\‘4\ﬁ17p3≤FY∑à€ª>p˛ΩQ5%\n\„“°Ux;o£¢ù\◊oØ§ûµ9Ú\ﬂQú±Ç)QF\”\ﬁ\‚\n![ëêDπ\€8QD[[õ\–7]yéN\Ÿ$ú\Õ[≈ê(åebÑà\–i€≥XBrH)£©ï∂&bèá¨n>\Ï¶\Â%3«é•\—\Ìº§ñÇlÅ®\€:f`æ\’1¢T\Ãã`\‡ﬁÖZ¥D9gıKtIV5B\ÓB∏ä®≠K,\œY\‘“èR¡›à“π≥âJBh\”\◊Û¨uï;ﬁõ$\ ;“ë\„^x9ù\·à˝ØBî)VMô<	gWÜ7Gî˜à\"¢éû†5≥\À¸nD\Ìπá$ ßΩ;ë>{!Q‘†‘ª\‰ïê®ôAUêÇŒâ\ÏÖ\ÃP%tØíz	O¢#E\nWàR\Ôr¢tj$‘üC<\ﬁ\Ÿ\Ì=–¶\ ı@/\'\nxs\∆1Öö\√3\ÎN˚/@Fi\≈\—-∞.\„+\…\⁄v¢f0B™\∆{ü⁄ì\ŒFS5mµk\œ\›\Ìt¢Äü:D\ÿFD5Fp5B‘ßV\ÂÆ\'≥MΩÑ(†Q≥;íD≠Ÿ¶le3dX\–SòcFˆeDyπõEäü)QçÆ§wÇçs=§ú∂/\œ\”\·éWjO\Zæ%\Ïx\Œ\„\‹{j\rDIÚ\ ˇ\ÁóµR§%Ñ(D\ﬂtD$)#GëU$I´ß\ÏeD\Èl%ï$%uiÛéyû™{¢Ií\⁄9+∏å(ùüÅ\œuÛ?®Q~PW\"5a\Õ\\)˛âKà¢¿bT•PJí};áD≠\‘`4%¡¨¡<ï4ºÑ(\ÎS%=fDµï˙8\ÈıÉh]1CDaWû∂ïTºÑ(å¡Ä\Ÿ\nXs⁄î\Ëà\nùL9\Ï\ÊµR≠uß5J;vù~%\Z$\ÈENØ¶∞	8i*\"å!O=û3˝\ƒ\ÈD\·0Ü∏Sê”Ü˙ñÙà\ZE	0Rfz¿ÇIïhOúJî\Œ!¥5L¡@\"Äà¢d\ÏQ\ËsüÇ\ﬁ#F˙#\‰\È:\”\›¬©Da∏Ñhm[\›Aâ\"ı 7\Ál\Â\»\ÈZ\≈iD•!Æ~\Ë&\⁄htN#í»≤∆ô\Ê#<QôˇG\"Ú≤û1DlE§:ï\„á ä¸\«!v˚àùôæZsRüˆ*N!äh™ÑˇôjU\¬W7RYkßE\‘$I+i\Îò*ºJTäãSà:ÇºeØ\÷6\«UˇºÀµVÒ0D\ÌIØ#y\◊\Z!z•Æ%^ù®# u|ˆó30ızüE#ºi¢\0Ö_≤h˜\Í\ÂëC¢Ov¡\œ\“cıÜ}\‰aÄ1ºÉûy´ﬂì\‚`Hîw#DhÛNH \Ô˜\ÏR\Ê\·D\¬\—\’\ra}o\Í[Ç\›[\ÈI\‚\€S¢\⁄sGp\„\Ã˝ºK±8ßQ)—£kÛ\Í$ÂÜ¨Ä±\Ã\„ö\»h±	?fÖ£8\œbL\∆BtògK&\Ôp:\ﬂA&Çn/Rì1\Óë–µáuíÙ2tyáCía‘†è.ø\È\Á\Èx⁄Ä∂ªa/xüD&Q\Ãgö#F.\Ôì\‹\‘Cáπx\ÊX\◊ulSÑ.Q8ècLä0ôÖS<€ªà:.,1¶}∂ã\‡=˙Æ	í(˙\ŸE\'yè\0\ﬁ\”f\√\Êf\ÁM{\È\À6d9æáQ,Ç%,Œ≥$®OQv∑˘\Õ|Ù˘˘¿\Ô$J#1òq\Œœöÿë¢Æ\„ }\ƒ9±Ö±Æ\Á|†%\ 6s˜\–%\ \‘#\›Xcp\¬Ù∞O`0\Ô\Ïì$\”\’]f\–#\ 6c\0:ÃÅ>c\Î•BüÑ∏Üs;èO@\ﬂQ\Ÿn\—%\nh∞I-\nã@(0\‚~3VíåEhâåF}\Ë3QŒ•O\÷E8\‡d™O]\⁄=â8∆Ñî»æ\‹EÄÉÙI\ƒUÇ6˝≠§æ¿q˙x\ÊŒ®Œßé∂âlk[Jk_ã)Q=@J\nªëDù\ÁUà.¢\√\ﬂ[xv\’\ÓrÖ\—D*d1ø\Èq/rªâ∫\'H	R ¥z\rº	¢ß\Â\ÈF\r\·I∫ﬁµbë¶Mq§\Ôº¥∫Y˛NΩ+p\ZQíD˝¿X~ß\·¥u\\:è\0\“\Ã\ﬂÙ°Gõß∫)\ÏKΩ+p\ZQ	9â4ö˛$\ k\0\ŒszA2\«6D{≤ıà\ hµ/ıÆ¿©Di<Œ∂\«7˝≠\0âÚ\“\Áì˛Q\Œ\”\Ë{≥D•Sæ\Î9AøÑíRFñcì\0\ÁD\„\ÏKΩ+p\ZQ\ﬁwº›íZ:zNHT\÷&\‡\ÿ$ âr~˚R\Ô\núF∞∂(ß\·˘^\—yà\Ë3†D\»#ıÆ¿©Dv\Zc-\÷BgR\0ë§.O\€Ùù©k[\‰\Ô∂\ÔLúN\‘ˇO¢äxUƒì®\"ûDïpª˝\»u∞Œå∏\0\0\0\0IENDÆB`Ç'),(4,'LW','D','CANCER','‡∂ö‡∂ß‡∂ö',NULL,_binary 'âPNG\r\n\Z\n\0\0\0\rIHDR\0\0\0]\0\0\0Y\0\0\0\\\‡(\’\0\0\0sRGB\0Æ\Œ\È\0\0\0gAMA\0\0±è¸a\0\0\0	pHYs\0\0\√\0\0\√\«o®d\0\0	CIDATx^\ÌôAí\‘8E˚Ç‹ÉCpN¿ÿ≥gÕñ-Kñ\Ï∏AMºÛ#ëm©⁄≤MO˝àå∂eIñ^¶Rrı\”\Ì°\√ıÄ~Ç\–O\–˙	˙´†ˇ˛˝ˆı\Î\◊\€\Áœüoﬂæ}˚U˙Ø>|¯l<ø∫.˝«è∑è?\ﬁﬁºys{zzz∂∑o\ﬂ>ÉO\·üø{˜\Óπ\›Uui\Ë\Ôﬂøˇ\r¸Z$Û,\Î_5\Í/ùhMÄ8†\Í\ÁœüøÆ˛)&\€]¸%°W‡§ó*\“G\ÀàÙì\Ì[\Œ9SóÉ^S\ƒRÑìjj^Wôﬂ±ñ\”\Œ\‘\Â†\◊(\Áƒí(¿1¥\≈u?∏R¥_zÇ\ (Z\Êkèå¨\“I\Õ\›8+˚™\Œ;SóÜN‘ìB\Í\ÊX”Ö9º\¬\œh@_QM\’Z˘π\Êpå~\“Y8\–\’1*∂¥‹£KAØ)!ç˛\ÂÀó_5ˇT›Äó¨¶°\·<˜ê=4˙\»$ôòpàh ∑>˘óDΩz\\¨\∆;F6U\Í\⁄ˆáµ4:ë\€![ßñqÜß=\∆u:\„]Ω˙Ù\È\”\ÔvD¸ö\nù\…\Ê	dI9±Q(=j\Â¸\ﬁ\ﬂf\“a=s\È\—4\ËÇ\‹\Zh._lt˘˜™n\–=é\≈1\Ÿ\ÊÚ–çê≠Åí≥ùmz#pT≠4≥•\ZóÜûÀôâÆâ\r”∫≥Ä´\næg\ﬂ»ç˘\“\–3zÙö\\ˆk\«¡=e\ \ÿ\Zó π\ÏuVüÄt¶ıÄp\Ô\«KØàlOIΩQ\Î\\X!{\Ì5\”r∫ì\€Z\¬ı\\\›ODY\ÎúûiKé´\'§-\ËÙì©h\œ\‘7\r:\0zú´´{ÄŒ£ºµjÄNπi\n´\Á\È\‹74ú∞§˙uª˜v\ZÙ¯\÷GE˛FÇ˘˚ä¿±ûH\ÀU\„\nk∑ˇñ*pl\ÕA˜h\Zt7,m+&`¢∫¶Ée}†\◊UÑ≠Øc\∆ˆér4\r:\ \»\Î˘ÑN\’hø\‰∏\‹ µ<∂j§º5eä\¬f\0GS°g^\«zN\'Yøe8\0´q\ÀX9k?V1Æ\Í§Y¿\—T\Ë(O\0[ë\÷:a\0´,\÷Z)¥]R=°h=´Ú%öù<ôõZI\÷vÈßï(w\„$qü0[i©:£\Ã~fj:tU\'|ó<éIH{M\‹íN\ƒ≠±µ\n˜\‘tñ#Écì¬à¨ë\”IZ-_ÀΩ£\ =Ö1∂\“	˜≠ÛˇLuCØÀ∫e[ÉØ\ÁÒ4&?ci/9\√gh(\“dki[ëJ¥U¯≥\'_¡Ø?è\–]9∞º.Uå≤àL\⁄6Gl^Çg|{âq≥∫Ic Ù§™]6R^^OLé®^ìuèÄn~\œMı^\—W+\‡plèvÅÆ<-§-\≈![uˆî\–\„àÚ®\Íµ\„Nq\ÊÆ\–\Î\—sí,;\‡R\Â\∆|D~M\'∑ƒ∏\“˘=˚ó6z\‚\⁄:bu\„j≠\0mè\Â\ﬁ+\ﬂI\‘ò@®{◊≠‘°QüTJ£∞\’\Ó\–ë\≈¿÷ÄcG§eäŸ≤:fú@pÙlí=ö=µ˛\Ë£[ki8ÿåÒëvXéL*#\Ó\»ÙD\ﬁI\‰∫5\∆vT\0Ω*¡ﬂõG\Â\ÊMN>SßAœè£\Ÿ_§\ ˜ù“™NÉé\ÃıG§SÀë\ÈlIáC\'\ H-y¨|@ü®\÷?0Œæ3\≈&n>\«ÚxF™9z˝`™6csh\¬^≤£ˆµ;t&\Íqå	ª5q¢\r\–DπeΩ?ıàtí_ñ\Ïå#\À\“x7m<B2áY´`:ÒÛôIhî±åó&ïFd\ÂÑ\–©Ü#hæà©V,ŸåU0}\‰G†j[ü\–˘É\‡áGÖ3u qhKÙ\Õ|¨\ÀJX\nù\Ê\«\›=\„JuC\Áe≠iòtÅ˝£À¥ıó˝ñL\rCO/\«G˝µü,“ò_œ∏Z\ZN/N\ŒÙB¥\Ï˘E…ä†ﬂ∫ÒÚﬁ≠QOg=\Ì%c\"P\Ïõ˜Æ≠{ﬁ≥˚F∫∑\÷&\‹2ú∞ΩÖ£[YQ\ÍÚ\–\—T\'ãÅU\«s†!\0ÛN\ÌUF˙k\‘˙	z@?Aá@\'ˆˇö\nùç&?8\ÿ¯^É^∫i\ﬂ\rΩFnΩ8†9æyÆ\∆ı˜ï\⁄nÙ¯u¥Ûz\…w¿0t Ω|Ω\Â\◊B\„\„	)\‡\ÁÄÛ(\œ¿Ù_\€^IáG∫\ÏG\‡(Û*S‘ß\\\–\»´Çæt$_ÜØQ\√–Å4£*+Ä\¬=uÑ\…3ÆïN†æu\Ïÿ¨ûqü\Ì™\Ï\'\ÕUF#_•~Úßπ\Z\Èì{E 0NÇ\Á\ﬁT8ù\nö®\ƒ\0\' ûüÅµ†9)C;\Ã~ò˜YoIºG\Á“ékE_km´®K?4\Ó5\\S¶x\‡1\∆jΩ\rC8^frà{ÉxNπ´pı1\'C=&\«D(3∫∞ñàB˚ß}r-\0\À{\ƒ{\‡\ÌW\'V\Ë\\˚å\0YQj∫0òp\‚¿¢(8AG(\'@D\ŸÒó˚ÑN\€8˙2F\Í2yWâ\Â=¢\rmiì\–)g<k–ù˚®\ÓÇnd0\0\ \0ÖLg4Ú\\@\‘K0<\œteüñ\·ú*™hc=⁄∏)ﬂí{á¢˚¶=˝¨A\«)=\Ô©\ZÜ.L¯¸§˘êÅ*\·e}† &L;\ ufˇkì\—¡:ñ!Ã≥5´u˘kjÛZ\Ë∂qº^3\ﬁQ\rCG\∆¸©\◊\◊D\ÎW\ÈÑ\Ïs©nä>Û\›yM{üØôÆ\‚:«êm\“\Ó\’]\–zô¶B\'Z\‹4ç\Ë™\Ze\ hMµ\ πïw‘•æÒée\È˘lMÉ^Û9ñ˘^ô\◊\Î¶I]\ ŸàïeÇ˘\’˛1s1≤~5Ú12/Wsoò•)\–\›FD	\'#©n ©fõ\nΩˆ\…_\ÓÖj}\ 3Mß=üÒµù}\Œ\–\ËN&\’J\r\‘#2=˘\‰sÅÒ\‹\»K\ËÄ\„:W¢úw°Í§™\÷8]°tΩµDC=&â∏n•WÉ{\◊\0¡∏¶lI÷Øf°ÛW\„˛ØL/=\œ \0ö*î¿0àxúB\Ÿ(t\⁄q≠\—	ôî\‚7G]934∫y1E\ƒRn>u≠\ÊÜ*0d*—Ä\ÊJ©êxáeˆ!\‰*°+øT/MÅnÄkétD†ëø±\Ì<\◊xÓÜö\–QûÜ®ãtÆ´≈Ω°B˜y\Z™\–q$cpú≥4: ì	\∆D(C\¬r\√S¿¢(:¢ü+¡i\‹+˚h™–ëmf¶ôi\–UFñ\‚\ﬁ4S\≈3úÅ\’v≠2D_≠>≠ﬂ≤|^ïufh:Ùá˛\‘˙	z@?A\Ë\'\Ë˝=†ü†Ù\√uª˝Ù\¬¡ä\0î\0\0\0\0IENDÆB`Ç'),(5,'LW','E','LEO','‡∑É‡∑í‡∂Ç‡∑Ñ',NULL,_binary 'âPNG\r\n\Z\n\0\0\0\rIHDR\0\0\0G\0\0\0Z\0\0\0\Í¯KZ\0\0\0sRGB\0Æ\Œ\È\0\0\0gAMA\0\0±è¸a\0\0\0	pHYs\0\0\√\0\0\√\«o®d\0\0*IDATx^\Ìò;rIDyA›Éá\‡x]@>}\Ÿr\Â“îIO7¿\∆\„\Ím§ö˝\Ã\0X	Q1ø˛UVVuß;ö∏ì\”¡ùú\Ó\‰tp9oooß\Á\Á\Áˇ\Ï\Â\Â\Â˝\›9¯Ò\„«Øª\À\‡P\Â|ˇ˛˝Ùõ=>>ûæ~˝˙´≈ø\‡m?˛<}˚ˆ\ÌÙ\ÂÀó\”\”\”\”{_Æó\ƒ.‰ºæææ;¨\·Q\∆PMIˆ\È”ß˜∂Ùıù}>˛¸[[ç∂ó\ƒn\‰\‡lÕ°£\r’ùõÆ-\ÏñV§AK%i®Ö¬©|_ˆ\Â˚\Ãxe:\Óâ\›kéı#=Hëf§yo;¿7å¥ˆ\·J\Ì°}*ÙHb¿\Ó\‰@Üã«≤NXO$\‡†m2=T\"}D\÷\'£\ÔQ)v´98l§”àÙ^®çè°\÷$q/úE™-òwD\À4:Ãßëz\Â‹©\»=∞ôjÄãÇ\0yGDo\Ê\Ã\¬\ÕZ2ï\œ¡29® #)∑\0H\ \Õ`èbΩDp∑\‡z\r•åêπ\Îm\≈49πS\\˙øäΩ4E©§bF\ƒπµÆ 	⁄™)rúÇjÄ¢Qó(⁄≥≈ës\Õ\nhè\”X+ Y∂`HWá[®ëì\∆\‚\Ãú\‚§\Àì\—M\„\ƒfJ@2kiı©!\◊\≈x´ËíÉ#>⁄ïlác8\œbjg†-¶Z\÷Ku¢`´\È\’%«≥Né`DYLÇï\—\∆YHÑp⁄ßµN\⁄ˆ\„;*Ù\Á\ÔGá?\Áß˝\nö\‰§jf7˝ZQ\ƒ!∑≤{êJà1k˝T\‘h\Ã\‹iW\‘\”$gE5 ÛbèÑ8\ﬂT\„\ Oå\Ê\»Fe\Â \Â\ \‘:¶\ l°Õçe6xUr2*êÉg\‰ò˝V\‰ª\n\∆vûŸ£B*{6\‡Ur\ äµjI\"s\Â%àãB\÷9~.\‘wiµ:•B\À9jp\ﬁTŒå/†JéÉ§Õ∞\ÌÓÅ•C§Yéï\Ê!\’P3w\Z`\ c£¥\ 5•Õ§Vï`Z8ã\Í°LE¡˚Râ,\ÿE\Î¥‰†¨LXìq\Õ1{)úäAq\Ã\«õ\…\Õî∫Œñ;ñƒó\‰¯\rl_¶H{ib™œ§`â]\»I’¥\n$ë\"Ωt–æ$\'˚£¿\Z1\¬\„\÷RBí∏ä]\»Q\\W`\Ì\0ŒµrP£~∂\…¿Ã†\Îu*¢Öå^K5-†\Z\«\÷\—\’3í˜c}⁄ïú\‹ejHbFªF\rI\ŒÂÄô\‡8\œ≈îì\ƒa+\«rQ#gï\‰¨)®®∂´Bé\∆j†\ÊÆ2{∏9∂s≠÷≠r\€\«JB\Œ;a\Ô\\ê*Zâº}@:Ÿõ´D=#ïp\√ÿï\‡ƒ£bõπ_[`âö*}\Óm\ﬂ	ÅıÇbõôu%Ü\‰X\È=\Ê˜`\€ı\‘\Íô\œ3ıã3ê\Ì{Û•\"W1\Ï°\"fjA™a•TZi(¢\“\Œt\Z\’9É@˚U\…Ò¸Å\Õ\»R©\œ\Á\ZA3)•BqxTüúcDx\rSZ3J=˘äîÒL{úc\·\Ã1C~:C§k_=?Å)rr7ö\ŸI≤˝\Ã_`Üò\Ÿ:#≤˝\ (¶\»a`\'ôïß\ÈÖQ`∑,.±Jpüm_bäêŒé∂uam\–X\‰*I˘ú{¶ñÅ$sFï5Lììµd•Úgç\–pñ£\È\«}ö\Ôπ\Zym∂nlQz\r\”‰Ä¨%≥eÙWmUqês\“yâ\–˚-5J∑å(@v\Õfù´}À£cùÉer@÷í$ßF\'Èô≠ï1 ±k\‡{nÁ§æ\„è˙\Œ`9 ”ÑÖê:\\y\ÊæU\—:\◊dm\Îh¡5ILk\ÏUl&§¸\”z?5HÖt\Á Éøı\∆(r1\‡,r@nôi,∫U/“ôöıLrW˙m¡\Ÿ\‰Ä¸ÖM∫π¯ëì˜tî{\‘\ÿ\"ò∫•°¥=âªêT©\·Ω\Ì\Z¥9F\⁄9¶©\‰¯<Å\›\»D<ùÃ¢Mdg~(ñÄî\'ˇ\Î\·•Ö]…©ÅsGûtâ>Ex§àLRTeb\Ÿ+8úë;ëÜÛ\Â∂_∂´ër)\\åA¥À¢äÛ§d*å{v\¬k\‚\‚\‰ì$©Æ\◊&E\\çÅj$\»]\ËVpur\0©Übz\Áõk†Kª\nE;Z\Í∑Fhí\„Èï´[\ÍQ±\›3Û˘C≤⁄ûìzÙ˝µ\"ö\‰p∏re@û{\Á\n⁄∏-{?\„m ≈∂\Ã\”#à`ç\ÏÅ\0\ÁA≤á*9LnëT5\ﬁ◊ê0\ÂvåçÒ,\‹\≈n\»!˜â$¶£\ﬁsDáåÄu⁄õ~>∑\Í	˝$\÷t\·œÄ~<ß	æ\Â∏eªTmˆ\„\ﬁs\’UrXd‡∞ñ\‰p1\\!\¬\Ì\ÿs\ﬂ\\úé\◊¿7˙2éi\À\‚y¯&\È¥Iß∏\«}h\Áz-9}Ò¡9ì¿\Z>êCb0&JG∏\\ºF;ISUˆ)a\\(é1gI\∆;\⁄`ÃìﬂÄcIW◊ú\„qo\Ó]c\»q0Æy∏G)N\∆\‚$&kã\Ô\0mk\ !ÇÙaùÆ)„ù™\≈q’äÅÀπQqI6˜Æ¯æÖ_3\nL\∆=ÛÃΩ\“dÅ8ï\ﬂxáÉˆ\'2\‹◊ê\ÔGk\‰0ßi¬ò\‹\Á∑r,TC\⁄\ÓJê\'!É{\ﬁ	\»]ÖI≥£üNï\‡=\ﬂ%X\‡\0\ÔÅ\Ë`iπ\«\‚\œ\‹”Ø’óˆ9o\r}\Í˛r\‹\…\È\‡prêu\r\‘eØπ\√ûIìZAø%á\…oÆ%≤FiY,\À\Ô‘àíº£qUríåÑõ@íAÒß\»^W%á˘¶±-˙@P\¬ÚíÍπ©¥rk\Œ{\—\Î(\‹dZ\—\ÁØWNãké˝H7\Í\ÕYsJµ¥Úæˆ\«\ÌV\0ÇJ8\⁄˙&8\ﬂ¸±\Áúˇ;\Ó\‰tp\'ßÉ;9\‹\…\È\‡NNwr:∏ì\”\ƒ\ÈÙá¥à\‡b™\∆U\0\0\0\0IENDÆB`Ç'),(6,'LW','F','VIRGO','‡∂ö‡∂±‡∑ä‚Äç‡∂∫‡∑è',NULL,_binary 'âPNG\r\n\Z\n\0\0\0\rIHDR\0\0\0M\0\0\0W\0\0\0AD\»M\0\0\0sRGB\0Æ\Œ\È\0\0\0gAMA\0\0±è¸a\0\0\0	pHYs\0\0\√\0\0\√\«o®d\0\0\„IDATx^\Ìô;R\Ï0E\Ÿ ˚`,Å∞rrbRRBB2v0Ø≈ôj¸d[í\’øWs´∫l\Î\”R_˜Gûπ9]—å+i∏í÷ÅCëˆÒÒqz?Ωºº|\À\”\”\”\È\·\·\·/y~~˛\Ó||¸\’ˆ˘˘˘£)%\rÇ0£onn6zˆ¿EH{}}=\›\ﬁ\ﬁ˛eÙ\›\›\›\Ÿs=Naﬁà\‡Öq.˙˛[Oã\∆Bœê\–ºSÃøøøˇæ{{˚ëã]Iì0º\œ\ÈA\‘AxâãmYÿç4Ω£7åæææ\Œ\ƒpùÇ~t#\ŸÿÖ4\ﬁ˛V¬òã*\Ê\»yå\·e\"ù¥hpk\Óz°π«≤n\“I3-y\»ZºòñÒ=H\'\rêû∞¨%¢<\Ô!\Ã\…\Ãm©§ôc0§µÍ∏ídy[*iæı\÷Û\„ôW™íê\¬YØ§≤—ëqI%\rÉ\ÿxK®-Ñ˚\Z©\Ë\…\”T\“0iÅﬁπñéK§\‚uíiQ\ËIK8ixès÷é1\ÏK!\–C#\·™G\Ê∑Cë\÷c DCí©\0‚¶ïZ\Ôu\Ë›Ö¥\⁄„ÜÜg$oè/#>\ÍSI´I\Ë\"ÜfbÅ\ŸJ\\*iÜE\ri3F\'\ÌΩm´\'ßífé™˘à1Y§\·≈£º§í¶˜‘ê\ÊÒ\0\„F\¬=†∑\∆\„kêJöD\‘V-\∆\"µÖ£):Æ)ê¥⁄êÛ\”g\‘\—\0†è™<á\"\ÕÒ˚#\‡1\ÊüÒ4\ <n\…SV\\ÉyF¬µØÑ),.kﬂ®≠H%\rH@-b•C Øk%¯≥‰è®ö\‚p§+≤%¨ ⁄≥\Ÿ»™|H“ÄÛ∂zà!Zs\Ï©\≈\·I\€ZÙ⁄°˘\ÁöBã\r∑ñ|\“{ eüKÆ£êJöˇ¨˝†8ÖÛZÚ$ë¯\ÕaQ\–3ÚóìT\“<#µ\Ê%´gmH\≈¬Å\‡UH€öKH#\Õ\–DZ\‡WAKH3Gô\ÁêFö∆∑¸\nKItk.≥Jf¸Ä9E\ni*	≥ñC©a\ŸS1}IΩÖ£\√I3ø@@\À¡\‘yΩU\Œ¸πÜÆ‚èéHk\÷;{\¬\À#\ \»c\≈Üë+XO\≈Ú<\’^QF`ó0Ñ¥ò¿{zii\Ê≥-ﬂ©-\ÿL\Zm=Wï`àA@ˆM∞ô4\œG≠∆ñÄóÚ\–\≈¢\∆s∂\‰\¬^l\"Õê\Z˘#ûCà÷Ü©^æ\'∫W3,ê=\ŒF\Ô\”=–∂†G†õ4\√b\Œ\ÀÙ\»\›\ÊSı®íÙü^tì¶\”\rKfî^O(\Èö\n¡^\ﬂE\Z\·\·fı$Æû\ K\“R(bEF ØD\…\ﬂ\„Fõç.\“0¿M\nßÑk¨z\—[b˚\"aS]Kà\Î0okZX\¬0\“|.mV¨˘\ŸÉ\€Ú”ê`_\Œ5ã∏!§˘E0WÙÇµ(˘QΩ•p¨¡\‘S3\–E\Zpcxè•Œì\Ïg\Œ\ÃO[çç/µ∆ª[\—MZ\Ã!í2˜U\n\ÁÃã#≠ı\Ótì¶\’r\ŒC\«,Ö]K\Ó´Áªåº∂â4»ò7Gä\·ºÙ´¨ûÜóõHxÜ§p-ó•™\Ë\Ôbkπ\Ô\“Bö¿ÀêRHƒº∂\‰míüU˘F`(ik0¸êπº\…\≈+˜˛Æ¨¡Æ§\·Åzâ•Û$\„≥©Ωÿï4ü\n$A`©Ωî/ç\›I±xLÖ|vâ∞,y}	#M∞Q\n$r\›\‚YÑ1\ﬁ\Ÿ\Z\Œ|2è\n_3ˇilúO\ﬁ2pè¢h}¥\”\∆=a≈ò¯ñòKã{\œx\∆Ú’êô£X´\Ï\Àˇ\ÿ\ﬂ\\ëg\“ ¿\–0L`ù´\…\√\ÌSoòAzxF‘Ö\ÓŸú\œGÇé å}.\·iº%\rì}àÇ\0=•àÑ\È5¡u\¬=æú•¸¡tDâ\ﬁ˚\ÎÿÜ∞ÆK⁄π˙Çπg\Ô\Ó\ﬂ1K8ìÜR\»q≤^\¬f$ìE\ÿ }q! I\¬\Õ\–OªÛlV\"\Á@k∫V$ò˝†ì˝“é∞ék\Ãâ\Ë≤°èÒ\ÿ\Î≥\ÎH¸\ŒVj 1hBD–Ü0Üçs\"izW¿F\ÿ `}s§I\nÇ±Ïã±@ª{Eûénß\Õ1\⁄¿<\÷SêDÙHæsµu	g\“t\Àhº\∆\≈>í\ÿo#h\√u:G£¶@∫òIìtuCÜû¢ëÆ¡≥˙\À8ˆÖË≤ü{diæA\ÁMpe\„\\Q¶¡Ù\È=\Ãq¨\‡}¥\”\∆87\Ïú90N\¬ı¿gÙ˚r œó•^I±]\Ëd\r<å{tuì\∆\‚(G\"q‹£\\h∏ƒò5=Ã°]ås>˜Ù1f	Ãç:\—√∫@˝\≈⁄Äqåè\œq\r^6˝\Ë⁄äü]ã±\ﬁ\œ\·L\⁄ı∏í÷Å+iB\Zπdö´L\⁄\ÊÛ\œ\‹Gâ9†á¸C$M˚m\ÊL∆ö¯˜¿0OcÛ1ÅRïhÉ\0à\·ê–π\Áä`<\œ\√xà\"\—;\∆g¡=m¨G?œÆµÜëfµ\‚sâ¥=X9#\"\Êè=\\#òcu\Ã\∆0\“4Ü∑\Ì\ ÛVçßI\n˜\—xSÄÛß`ç)\ŸYF\Z0dM\»%\“4í{\…<\«∆≥¢\«q?E\\#CW19ö1ïH1âiòCî/Å{=Z\œ\Ãaù=0î4™(!1\ÁÃë$Ñv\0<C˜\Ë4\—KA6k\–\∆X˙˝\"\»\∆P“Ä!°Q†^íj8CÜzHíTÄá\“˚\„K\ \∆p\“FB\Á@ˇ⁄òö¥£\‚JZÆ§u\‡JZ3Nß?¶=<ô^†\0\0\0\0IENDÆB`Ç'),(7,'LW','G','LIBRA','‡∂≠‡∑î‡∂Ω‡∑è',NULL,_binary 'âPNG\r\n\Z\n\0\0\0\rIHDR\0\0\0P\0\0\0U\0\0\0\ﬁ\‹c\0\0\0sRGB\0Æ\Œ\È\0\0\0gAMA\0\0±è¸a\0\0\0	pHYs\0\0\√\0\0\√\«o®d\0\0≤IDATx^\Ìò9n;EµA\Ô√ã¥o¿πs\«Jï*T\Ë\Ã;x\ÁCG∏ \»ní=º∫@°\'éáUEæ˜t˘\“&}‹®/Äu5Äﬂøˇ∏ªo]\r\‡œü?////O˜´´\ﬁ#x\·\’\0æøø_ûûû.ˇ˛˝xsü\⁄\Ì\Ì\ÌÚ˙˙:Äøˇ˛x∫OMÿ∑o\ﬂ˛á†í# )O˜¨iÄ%º4º≤Gl$î«É\ÔUS\0ˇ¸˘Û	ê?~¸¯|ˆ›øˇ>J∑e;\œ\œ\œo\ÓOS\0\∆5ı\Î◊ØOà‹Ø	Oµ¸Ωjj\‰N∫z\Èçk^Hæ\\j\Î¥	`M\ÈU=^h\Ÿ\Ÿ0\Ê8D?\‘«∏\ÔI{iwÄà\›\’2LpIñ\√F\'\Œ(\Îk\‰\‡≥<z\n +\Õ@[\ M\∆	±\„2©Rñ£^Ø¯%ì\Ì\„y\\≥Ωµ\≈\€CS\0=~ê\Ôj\Á> \ÂDJ£∞J@\Ô9RXe\Ë\“ˆ\ M\ÓMÃïn≠≤ê1Ú\"\À\–nm\„]K ˝à\’Œú9æëÉ˝å¶\0fà∂òõIN\Ô$îk!W\Z¿)WÜ~¨-†)F;\‚@\‰\‡ñ~\À\Íq@hâ\…\·qx\Ï\ZPBí˛r\ÀÕÇÁ¨É©\È\÷Ûº\◊Za\'\nò\ﬁñ∂®WzQ\ÀjãS\÷=R”≠\Á […∫\‹LÙ†ë›ë≤K@ÒÚö≤¸ë\⁄ \÷˙wπ5qº≤u¥Y@YÑûç\¬(Y∞Qm\Ënª¶LÄrKª∞\ﬁY\€Uk\ M™ïáM!K9x´6N\¬\\ìõF\Ê–ö\—&ÂñºS/lÖqn6#^>¢]\0fÆ\Îı E\Î\≈-60\ Pƒ≥,S\„\»˝\⁄ r∞-o\ËÅí˘≠4æQyd©Öq§\ﬁöXK\–\Ê∏VN\ZE;Ky3≠(=kmt[4\r\–A%@\Ó}\ﬂ\⁄g‘õ7\ÀÙaî∏[¢£•]\"Ûì=B\‰\€V\ﬁ,w[ ¶\Í\Ó©\›2A{D»îà†\ 0\Œ<M:\‡~o/\‹ 2y3°£é•\Ëß\‹i3O\ÁI°6\ÊYôwÇk©£π\ÁòòøFœÜ{©c{ˆÚ\¬)Ä\Ïä=iÂ¶≥\‰S{G\∆@†9∏%Ä	zè≥·à≤\ÔTz\·˘˘PÄ\»›Øß\Ïû\ 1ñ\“\Àcœåà<\÷u6¨\…1\÷\“Gé´ûêÛ†\ÂÀ£\∆Q2T[π\Œ#\ŒV/< 2l\Œ:zm\÷\r\Ó4ÄYß\Á√≠Zà\\\‘-Qq\Z@\‰±∆âaGÖ¥ˇ\ƒ,\Ì˛B\ﬁ\‚ÖS\0G§Ñ,uj\0l\r°ñ\\¨• üw≥9–ï\√Z\0˝s\‘0©\ﬂF<xD=\0ëã\ Xf¥@ˇ≥\À0]≤\Ÿ˜ Ö[˚G(r%£\⁄ê\\Ú2é\‰!ö«ôô¡é\»~z<\‹Ò\œ,\Í0@&N\ﬁrÄ•Ò\r®î\À\„\n\…zGe\Ïß`:\ƒ\Ë\¬ÃüeiÄ\—\ÀJ\⁄\Óà\Za~¥\Ï´7«∫∏£c\€ $\02`VëÁößûÒsé1\ÿ_Ørë{°£©à\Ë§w\√–ñ\Œd{j`\÷Ò\¬iÄ™\œ\“8r\Ã?\ﬂT\Ó¨#\ Õê\≈f‹§†%mà∞\Á)V®\Â&r¶\‹z\“û\«\È\0`µ\”ƒö7\Ó\÷$¿rÚ\¬bÅ˝7f\Õjc\Í!∫\Ÿ\·Q\‹˜\Ê\ÍÑ\ }O=¿µC}\ZÄDºœ¥æ\ﬂ\◊rüzÄπãñ,@é50xZz\ÈZ\ﬁK=î\‚QLæÙB\0zF\’xjÜ≠∂ñ˜Rô\—\⁄Ò™e#ﬁá r7\Ó5†è\Í°\"¬±ˆì#|˝\„cVP±yòˇ çÑgÄ\Œh®ªï	\Zw˜û&\\R|w\Â)g˜˘ZøRZöı\¬!Äú‚ôº\Á%ÆÄÒ@à–†É\‚ù	ù≤Ü\‘Læ\ÈsT\€5\r˚mπ\Ìªrº\Á\‘\œ3\ÔÒHv4\Ã\„Ç^J9 ∂tæ\€mv<ªP∂k?\nÄ>SÜ∂XPÆæ\Áj;åáv(S;\'.i\ÿ^Ñ<A8	\ﬁ1\«dôP˘&@Æ|kâ∫NêkJÄ¥I?N\ÿﬂ∏\ oÙÖïm\Ÿ>r,µ˛\÷4P\ÔR	Çé\”\ﬂ\0™\«	û\Ál\'≈§)\Àwçg=ùg&\Í\‚—ó∞∏*\ﬁSn \ E\È\—@\Z¶3&C\Át\∆3`∏2P=Òû{B#s\"ß\\M˛µÑú¥õW\Zvà´\Ì*\√q`æ\Ô\—@\ƒ\ƒ\Èc¿Ñ\r\Í]ziπäB‰õìk	 \0\“{ë£>W`\“?\ﬂiär\‘3úó\0\“W\⁄\‰ä\—\Ê\»	a b0q˜ \œNé¡3Aû)kΩ%\È9x£}\—&\œDÙ\…}N\ÿÚäo~\œEs,•çj\n`ä¡á	29\0\ﬁ∞9\…%\·=\‘\—#Ùê|ó Æ≠\Õ\0pé^HK¬ÉY†≥BªU\ÌR∑\‰m5\›,¿{\—)\0Ò§L˛)ﬁªKrüF\ﬁ\”ÕÖiehS\÷zg\È\Ê\0z,\¬\0\·yQÄ~sGÊ™®K˛\‰˝Y°s\0πG\0\0 Pê\0ïﬁñ\0=:eΩ£u\”!åYg-Ñ=¿s\0\"˜g\Ë¶Cò≈´PÜ∞\Á\ÀSø\”mpü\ﬁyîn6ÑQzR\¬\0\ƒ^\«7¿Rºﬂè‘©\0ôêƒê–≤\∆=\÷ Å˘F-d\r\È⁄¢\Ì©S\0\‚!L4\Õ\‚\ﬁP,\À\‰\‰VÜ$ê(\«+U∂qÑN¯\»˙∏Q_\07\Í\‡&].ˇı$wlz\‚|\0\0\0\0IENDÆB`Ç'),(8,'LW','H','SCORPIO','‡∑Ä‡∑ò‡∑Å‡∑ä‡∂†‡∑í‡∂ö',NULL,_binary 'âPNG\r\n\Z\n\0\0\0\rIHDR\0\0\0b\0\0\0^\0\0\0\ÿ¡\ÿ\0\0\0sRGB\0Æ\Œ\È\0\0\0gAMA\0\0±è¸a\0\0\0	pHYs\0\0\√\0\0\√\«o®d\0\0	\ZIDATx^\Ìõ;r\‹:EµA\ÌCã\–ºo¿πr\≈Nù:t®\Ã;òWG•\„∫\’r4¸`FºU]\‰\‡\”\ÓE7@\ ~8áÉ\‡bBÇª\‚◊Ø_ßøˇ~¸∫M-\ƒ\Î\Î\Î\È€∑oˇ\Ï«èM\¬\‚ÒÒÒÙ˚˜Ôèí\€√êB@(\ƒ><<¸\œ(yyy\'?Ò˝˚˜˜z\Ín\√	¡ï¸û===ù˛¸˘Û\—ÛÙ˛õÚ\Á\Á\ÁõKUC	y¨hR\…Xí˙ˆˆˆèp\Õ(†\ŒH¢\Õ-\·f7kˆãÉ\ﬂ ÖBîö\¬F\≈\Õ\n!Le§£õª\"!\Œ\Ë∏y!H]ûÄ|\ÀS§ü?~‹çÖõÇΩD\¬s\„ôæ\‹GH[5zF¿\Õë)®\n¡&ü\«`~õ\ 8ÓéÑªd\Í\"zÄ‚åî¶nBVraæ\»ıÑ\0û¢<Yô\Œd/π]¢]—âs{\»˛yzRúû¿[ch!í\‰J&§S\œ\∆k]+\Ô[W_Li£`h! c’∫ÇΩˆåtc\‰∞X^?*\ƒ(\náèSGn\ \Z¢ê˜9	Ah∂°.≈´∞≠¢\Ìç\·˜!©§üs´òîe[≠ıô\„b\ÏêÑ	\œ˛óúrr\Ôh¡M¸¢\“d\◊M˜3\Á˛¸\ƒ\·[µ†Nüá\r¯I\"\…qe˚p	£û∂à.E¿z\Ô[c(!|9É|H4\◊F°ê§∫|ß∏\÷\Ô\“\ÿDà\÷f\Ÿ´3â¬ÆMô¢\“F¨.Ñ\‰ö\Z¶@;SJn\ÿ\◊`\‰Hõ	Aäò˚,%p_hΩ}èÄ’Ö\‡$\‰Jú+\∆\ZB\‡ü◊¶∫µ∞\…ë/Xs“ÇB∞äó\œ\≈Áóçê\«HlŒ™¥\ÌRpó§\»-±â¿c§\÷€º)\œZ\nFŸí>óƒ¶£2=êr0~\Á\ﬂ\Í\À∂T*…Ω\nQF\√.\ÀCA46R_\Ê4\"HQñJ\'˙û˚^≥%vãSæ\’tÖëñ\\±§©%\≈yı\€\”\ÿ=aB6\ƒ≠Mºä\—\€[¶\‡\\m¥®s\Á*®˚QCzõ˚◊µ*Ç6\“;\≈.B∏qSg\›;ZÜ(Dπè_ûì\"òﬁ≤l1vãà¸˛\”;Âëì®0-\Âﬂ¢\ÁZ\›cRåNQª¶&7O¨n†êì\Ô\'R |DWöıZko±\œ\Ÿª\në1WMÚµ§µÆB5\"\0©\À\ÁO˘Yªo\÷Si¶Eêü+∞|!l±mã\–˙\":ˆ\ƒ\ÓB\0\“Ñ≥:!r∞^Óñºπ)%Ökâa\‘\Ïâ!Ñ∏πw¥HÌÅ∂-12=\‚∑\'˛\⁄J#Å\ËhRè≤ó\ÊızR\„πGyùJwk`(!*—ê¢0•ıéºS\‡%∞˙r#˜uI§-Ö\·R\ƒW¢\“ mâØj™\ »ç}kπG@iDA\‹¿[\ÔüQ¶\ÔÑ\Ô6ó¶Ωk1§â%\…OU-!\‹G\Í\Ê\⁄^à•\0Òπ â:\«ΩHYw)Do5Cn\Ï18Oh\‹B,\0ˆí∫ Öuo\Z\ \œΩHYw\'Dè\ƒ|qCëe§8GD\\\”\nF\⁄\·;+<Eêt\·ûPçˆ[\‚nÖ8g)ƒπ>[\‚K\nëßßöä\‹#éà∏ûÑ\Œd†\Ãˇç\‘{øXw\'D~¶hY%∏\n·ßèL_[\‡\ÓÑ\0≠{Z˝N•ü\"ÆıF\ﬂ\√]\n! ∑¶™äå\0ø3__WB˛9ñ\»’é\0\÷aDR\Ó![\·K\Í˚Ñõñ\“ÚDµ%æåÄH0˝T£ú\„\Ô^ò%°\  Ø\Ÿ¿\ËO\Z\–÷ò4>\Á¯e§+\∆A\ÃIEr∞V⁄ö¢Üt=˛ùmº´é\…ÛEjXÚd¬üNÒã}f≥Eòﬁü_·Äπ0v\Át	\Ê\ÃuR&\≈ u$ôÄ´˜ÄkN?Ñ®\«IN3îS\œ3h/\\/\ƒ\‰aåüAè¨$ü\Î•/üL\n¡  \r\"˝\„\nø!è1i\Ó-ß=m¡\\©sµ\“O\‚)7\⁄Ëßüs`rF¶∞}\Î™\ÂwZÇ>Yó\ƒÒå\ﬂ˙õeö®>¶ƒòêπ\“t,¡òë@{D£\rm˝l\0\…\\ÒA;D†)\«xû\œ\ËÅg\·Ù\Â9\‹;F\Í%éÉ:Ø\÷˚\‰<\0m¯çÆˆ\„^| ΩÇlÉ/Óô´ı-L\nëg\ÂH†\„Am à{\ MGì\Ì Üvé6F	†\œ\·™\ÿ	\∆B?…¢\r>uòc°\r\œ¯Ûjd£R≥N_=!\‰ÇrÆ¶\‘l\„ò\0<Ù0K\Ì¿†É\ƒr Ù£\Ã˛!8W\ÎΩ\ZARÅO&\ƒ|b\'M|—Ü+˘\\ùmÒA{˚a<ü~ñ3G\«k9cSå{ómÄı\0?éßbRªjq\ŒDXÖîCF9´àvÜAQ\Œo\⁄1h\Ó)cP¥\Á\ÿø\\ióıê!âπò ˜˙ó\'ûBÄ¨ó<û©¯\\˘M9~ç˚\Êâh<ìysüæ\ÏãY÷är0)`Ú<àÍà´\«\0É•åˆ\‘s¸¶mï\”Wˇ\\[\— \Ë\Ô3π¶1aI£ù˜\ŸHö˜ˆMõr\Í\„“ßcu>pD†ºZıüò%\ƒ-#£\"\·äw/@\”´v4¿óêR 4\ƒ\ÊBò\ﬂÕ≥	s.fÆMò\ÀÒë{Hˆ\√ùı¸∂éæ\Èõﬂπ\0€∑∆∏6Çëß\"N/§¡§)\„$ÇqüD\–\÷>˙ë@H£Æöı>/ç>Ä{OAÑ_À∏2ñsá•∞ô¨<&\Ê§ â\…2y ®#\Íär\Ís%Si@!2\Ì[Çπz≤o∂s\∆Eª\Ïª6ô4Ö\ÿ$≠äTAüJBJæB\‡á\ﬂ\÷qîÙ\Õ˛\‹K8\Ì¯\Ìb0RÑã`mlöö â”ã\·Ôäó\»$+Å/\ !\ﬂ˛\Z˛\–7\Î1\”˜\‘\ÎØ\n°\Ô\ﬁ\"Y\nõ	¡Dò¨0\n∏zü©«ï\rL\—D+\"∏wØi•9\Í±$ï∂ä\\˚•|ml&ÑdCêH\ !ÜU\Ïõ.ø3I4mıkzI!Ä\ÈD!Ò£Ø\n\⁄Y«ïq\ËákçÆµ∞ijÇ<&Æ\Â*g%õ≤0\Ó3B\\ô\Z\"X_Ö\0\‘+\‘\\!@cØ\ﬂ\“\ÿT\0YZ\Á\Í æU_\”\»2˙•®âVù\œ\ËıYõq†çCàAp1!¡!\ƒ 8ÑáÉ\‡bBÇCà!p:˝˝1®∫¨\‘ˆÅ\0\0\0\0IENDÆB`Ç'),(9,'LW','I','SAGITTARIUS','‡∂∞‡∂±‡∑î',NULL,_binary 'âPNG\r\n\Z\n\0\0\0\rIHDR\0\0\0Z\0\0\0`\0\0\0ùIe\…\0\0\0sRGB\0Æ\Œ\È\0\0\0gAMA\0\0±è¸a\0\0\0	pHYs\0\0\√\0\0\√\«o®d\0\0\ÀIDATx^\Ìö=í\’8F{É\ÏÉE∞V¿\»…âII		\…\ÿASßk\Œ\‘W\ZŸñlY\œoWu\Î…∂~èÆÆdwøºﬁö¢Ù$›†\'\È=I7\ËI∫AO\“t\–ﬂæ}{≥øMSAˇ˛˝ı\Â\Â\ÂÕûMø~˝z\Îˇó/_^?~¸¯f=ö:\‚Ø_ø>\Ëﬂøø˛¯Ò„≠ø\0}˜\Ó›ø˝\÷\0ﬂ£øt\‘\“\»€´áÅ~Dú\Íœü?ª†ñˆ\·√áj\Î\”\√@cñ{\ƒ>\0,\Ÿ(\—†≤=\∆\ƒÙÜ54`\È\Áœüˇ3à£<∞é\n\œfE}˙Ù©\⁄ŒíYÖSAøˇ˛≠√®Ñ\Õ3@ññy4\Óè´j+å0)G44f@ä£R9ò%è%Ñ$êΩ±≤&6\√5\–\ŸÁΩö\ZPt∫ÙFñq\È\›å{KÒŸï¯£\ ±õâ8™i†ÒT:Ω∂kK‡•ú4Ä\ÔUz1øÒ≤måU7B\”@;à/d\”\—kó\ ¯ú\—#Úß\Áƒó{\¬\»4\r¥É\ËYÜRJ†\÷\◊s¸cK/N\Â\‰Ú|\ÔQÆ¶i†=øˆv\ﬁre\È\Õ$•∑íÆ\…\ÁX\À\ \Î\—4\–†W\∆c<,\’\n∫Ù‚µ≥∞}\\\€Gˆj\nhºò\Ï›ºêPıÙ%\–5/ﬁä\Á\‰;≤¡Æi\nhΩri\…n\…ÿôPX\'úV/Nëd\\NM\›s‚®©&∏\∆JÂâ¢≈ãu∑N\»MΩw %hWH.ÛÚ\\|&¥=öZ/KèÏë†ïg(J/&v∑zÒLM\Ì∆µW\∆h%X\Í’ã±\—G≤ëö\ZGvs\ \ÎΩ(\·˙\Ïä^ú:¥Gª’´,O\ÏM\»/3xÛ\ﬁ\–4CßÉfìJPΩr\„\„\„N˘Yµf¨ú+?¥\◊\ﬁ¯Yzpy¢`\≈pn\Œ\Ô\"ÿàøƒå\‘\È†Ò\‰#∑ºÜW/y,q:O =∞\Œ\÷\È†›∏zﬂ∏Ä\Èic\…jﬂ™ëìsd≠\”A•GãÅ•ceò\‡àWìœØ\‚’ßÇ\Ã\ZåR•Ø\≈u¬Ñ\ÁÛög[\œU\Œ÷ßÇv#\\Z\‚©“ãÅæ%`[¶î\·c\Ôig¥N\Ì_Û™“ã\ﬁ#Ω∫úA∑LÚù\nz	ÇJ/f\”\‹OZ∂\·&¸WÑ!ñ*Ωò#\Ÿ^YOÇŒê≤4…≥u\Zh\»@Ò¨T\È\≈G>g.\≈h\€`Æ¢\”@sc∞nFÑÖÙb\¬\n†éhi≥ΩZ\ÿ@ª@ëA0@@¶	r\ÕFhæ˘fx%oFª=\ZX¥\«F\≈LO4\ﬂ˝Ä5≤ùQ::à±û.∂å|#d¸\«Ùf¬ê\ﬂ{Dú°a1ö¡oÖéQ\0j@ù\ÏQì9Z\√7CÄª¨KÒ\›!ˇå•<e0ΩØfi8hU˚K\»\—SÜ\'L†y\Ôjq9u\ZËå£\ÿ\—S\0`\rûΩsÛ¯ïu\Zh$å¯}D\∆O	˛äõ_©i†èlRÜ¿*7ø´|4\⁄“©†\ÀS\»(xÆ\Âç¡\œù\n:O{\·¯\⁄nx∞\Œ#+\‰:¥Kﬁç∞∂\ﬂ2Ñ˙¨ê—©†˝∫ñØ\…z\Ë\Ï¸2G¯®\≈\Èg“©†`\ ˇ\√¥∞€óº\⁄8M9\“œ®\”A≥!ñ/-∞}égª\nFºY>JßÉŒ∞ëJ\ÿ\Â9ÿó&¡W\ÓQüV•\”AØ)aÁõùõ†\«√£/;W\–CA£\ZlΩXªÚ7åV=4*a\Áã\Œ3\Âj∫h$lM\–\œõ\’e@£Ùl\Ìˇ6–•@£ˆëG∏íÜÉ\∆ÅuDæbwå.îp0^2é\0\œ˙£ì˜h\r\rÄÇÅGcx\"Äy<æëfìÛzI\‘c…∫ûQC@Ûö\ÃÎ±êΩ bl~ ÚuZ\€\n\rî\Â\\˝\Ï±z\Ë\‹¿Ñ\Õy√É˘\≈\„.˘∏^˚∏§hÉUêVÉœΩ\\-¥¡µ}B<£>T´\◊g#54\ﬂ*\0]vP\–x;∞\Ïd¯}om	Äb5\0Ç_&á¥ıãv©\„ög\¬\Áô‡≠ó˙¨ˇ≤†ä\0(D\Ôc:É!çH∑Ä\∆SÅ~”õ#P!ÆúD\”ÙG\–÷õıc8\∆H\r]Ko±Û	\Z\Ê_˘)o}îä\‡¨\œv\œ/˘KOˆó˚\÷k}\\c\‘9RC@\„\rî_;\À H\”a\”¸:8\Ê˝ÙŒöò.D\‰\Í°\ÍC@≥[†\…G\›\»˚¥3\Z2\Z\Z/=ç4˜É\‡ûy¸\Á~∑@å∫®\√ID\0ujàgN®\‚⁄ç∞\»:1\√⁄•A#;è2≠\0Ü)\“¿nÄ\»\Í∆ú0\≈süaL†ib6@ör¸™≤_gh(\Ë-•WßmÅ&<\0áÚi	àxeô£çÚ\Ÿ\Ë\ÕnKSA≥\‰ÅZZzWMÄ\⁄u\”c\Êq\Ô—ö\nzØ∂&\"E^†c=\Â\ŒV3h:≠ß‘ñ1é<K±ŒçÜ∏ôy,á¯≠\Ì-\›W\Â5≤\Ó•2\Ÿv¶\◊\ŸW\ \÷\∆–¢&\–xÀóe\»Ú$ÕΩÀì˚µeJ9û•Yûésç\ <öq∂v¿{)\Î.çêí\œÀ¥\‚ö˚à2\\\'É\‹#∂\‘ö—Ä\‚\⁄cï¢aèu)w˚Ù$Í≤æ\⁄\0©_à)<åº^—ÜÉ\œg÷ùûJªÙe€µ~d}§ù \‰~–™&\–z+pÒ\ƒrŸ∞îx.à<sΩ÷°\⁄\0{AÙ\0 ∫\ÕdÛ\‹<\Ÿv≠\Ÿ˝·ö±\‘l©	4b zlv\0\—q¡∏¥T\Êe†Bƒåy\‰I˘ºT\r¥aç∫X §]\“÷ùFˇ\\]\Ÿv≠\\g[@Ne¯\\Sh\Ë\n\ÀNqMZ\ÿ¸r≠\—1\√u\–qÀìß6¿–Ä\„ûeH€ûu≥\¬\\uπ∫≤\ÌZ?∏∂-«ÉsÜ†5Å¶\¬∏2¨\–!ç¸\»\Á\ŸQ@xØ6¿V\–N2ıŸ∂∞ùT\€A^⁄ºŒ¥\ﬁn[z-i\'9ÜV5\Âty\‚≠z¨ ™Æ\“\ÎÙ“Ç\Ã¡™V\–9\·J¯\‰±nA#˚êÅ∏ŒæÒÀµ≤≠d¿ΩV5ÅFt\÷\Œ\Á±&ë*\Ô\Á9ZØA∞\Ã\ÀÛÃì\"/e\–R>ÚpøV∑˜¯≠=ßˆ≥yePñ\€R3\Ë[\«tÉû§Ù$›†\'\È=I7\ËI∫AO\“\rzín–ìtÉû¢\◊\◊?w3>ï<õ∂\0\0\0\0IENDÆB`Ç'),(10,'LW','J','CAPRICORN','‡∂∏‡∂ö‡∂ª',NULL,_binary 'âPNG\r\n\Z\n\0\0\0\rIHDR\0\0\0M\0\0\0W\0\0\0AD\»M\0\0\0sRGB\0Æ\Œ\È\0\0\0gAMA\0\0±è¸a\0\0\0	pHYs\0\0\√\0\0\√\«o®d\0\0\n˜IDATx^\Ìó=≤9Ñ\ﬂπá\‡úÄ\‡\„c\„\‚bb\‚qÉ\Ÿ˝æç\‹\nI-ukÜG\ƒdD\≈t\Î∑*ïU\Íyπ=±å\'i\'$\Ìû§ù¿_O\⁄œü?o_æ|π}˛¸˘?˚˙ı\Î\Ô\ﬁ˚\‡Ø&\Ì\„«è∑óóó¶Ω{˜\Óˆ\„«è\ﬂ#˜\‚’ìˆ\Ì€∑\€˚˜\Ôooﬁº˘EÑ*\‚YÇﬁæ}{˚Ù\È\”/ï%ë¥è˝˚˜S™|’§î§A†œ§f\ns‰≤éÄ§>¸o\rûW\»{(i8èÕ¶\r\n3(TD∞ä(}ê\√8∆∞~7cåù\≈\√H\Àt\¬H£ñî$\›)\¬6u]$Æˆõ ™\œ1=Zxi\Èx>\„(Ñ@@+xç A¶+\œ\À\Zº£ºT\'Ñ\0Å1æ3ñwå€óv~gqw\“p\»@u\Zgm´F∞°=\"IA¡ö¨\Á¿/\„X\À´µ\Ã1˙5ãªì¶:L\'¿©\Z$¡†∆µP\ÎD&\\_É q=SëòJû\≈√îf0g9=EH∫\nˆÄxW≠¸f-ØRi¿S\≈qS%\r51FC%´\ﬂOí°2M\’#¨\‘2Ò\“8In-ÇY±öä=ò¢	\÷-ˆÑ\ƒ<ïáµæÒf\“¡˘?ëgÃÄL1l50àr<kqH™˚\»\Œ`i8\⁄\ŒCB\ÃA\÷\Z\∆\“Vâ:é¿\\«≥¶)\ÁßFö≈∏ôµ[∏Lößö†-\’b8A89jé•è6÷ôk\Á^\Ï\›;,Aˇj\›óI3`$ù$Äb¨s<C1†Ñ$ÚèÇM06”ê}\Ía•±Ø\Ï\—\¬•µ<:E˙õ™ÎÅî3\›<\”2\ËUπ-\ÀÒ´\ÿR\”2=f†\ﬂÒ™.¡A@*}(©G\0™jé5çu\ÿKc=\…˛\„§=\"KË∏©BJìæ≥7a=Htè\–\—\‹l#mΩtN#`\Á“ÄPÉ_«¥*$ˇ®Dú\≈\√I#X\«Pä£ùî1µZ\»20\Zg:\œ*\€I#Nïêêí®\“˙x\“W\¬F*éª∂≠9÷™ñA\‘†æ\\˜\Ë?%∆∏´ukÑm§e\Í\Ï\Ìd§\Ã,P+\ÍL≤xûπÒ¨gG\‰^¡V\r §%lBLi\«cê5[\–= \Ï(˝˝?Ém§¥\◊T¥ΩÇ S°\ZD±\∆J`ê\‰0S\n2V±ç¥\—5_o3Çí ç˘§\‰\‰ç\\U.ì\ÈéÒ~[H£\Èà\ﬂXôíî©\«8\Í\Œ\Ÿ\”P—´c5\Â\”fTY±Ö4\‘¡IBñ™J\‰\ÁcfkTÅ∫èkˆ\»\œcn˙¢≠~˛lKOA\0\÷$≥fÒú\ﬂk+6≠ä©äÆ\»\‡∞\ƒ\ÂØ¶\Èv\“RZØŒå†z+Q¨O\–3µ\œ\À	ÇzÄLîøRK∑ì\∆\…g†Ω:\”sQh-ÿê~\ÊíÇ8S∑F8M\Zß\√	bôv˘\È1Cò\Î8É¥\ﬁ\È´a_”ÆI[9∏ú\"\Õ:ïÜ∫Ä*• Tiá\"zjÇú÷æ\Ãc≠$\Ì»óU,ì∆©\·$°™>\Î\Ÿ\ËS\"ï•™F`-\◊f<>\‘z\◊\⁄O“òªK§ë8°™í©\·0m5ù!0&◊¨∞üı*\ÿ€π´ıpÑi\“\ÿT Øu≤ÚL°JÆÑA&c	îîd-©\È)!(eÙi\·û\’\'RZ_\ÿs¶I´\≈:ãˇT¢äÄ†\\Oì	¬éT¢¢Zƒ∞ükè.çLìÜcdäÚûƒçR-O\\R¨7ºc\nœêd\rõ=\»i’Æ<π\ÀÅ¡b¶ü*™\È!t\‹Òl™J∂§±ñÑ≠§î~\’\√SÖöávÀ§\'\∆\…Ú¨Ú\“\ÏD`éß-\”\≈˙•µc.k¥ßçyπ/∞}¥\Ó*ñISM*CG\“1MRT£≠~«©»Ñ\ƒk≠\‡\Ì´\»y≠˛Uú^\“Ñì\Ã\”∂		ñ4\0AINÆQ%L´©\Ë>µΩŒõ≠ì=ú&-\ÎW%≠\¬OîLEïEª\œ\ÎJ)ØrMq\Ê$lwQIøz!\\\◊\Íø8\"\Õ`\\@z-“ôr^öıê1¨”ö\„-ù˚\0òe\‰\n∂ê\Ê7ñiôH\≈@ñ¡◊îb\Õ\ÏY\¬}ÚíQ≈†5g[Hò\ÈU—™MT	KpöDò\ﬁZ\÷JUm\nz†\Ï\rú\”;\‹l#\Õt:™\≈RÜ9©@ˇàD`ö˘[kõ\ J≥˚~\€H\À\‚~YwPá\Í¨\ q\⁄y\Á\0D¶6øBU\›Yl#\r\‡v§îH\◊!8U£\"-\Í*\«\‚è•úèJ\»∂í¶J8›≥p\r\»<´	™JIï£¶,W3l%-Où\‡Wa§©2S\œ\"\ﬂRJ\÷7\∆{y06o\·º4\Œb+i\0ßt0\Î\ÃrFG¿¶ù©\ŸK√¨á-\€A\ÿN\Z08å:Ro\»µ)ïÄı\nµ˝£\⁄\≈z\Ãw,\‰\„\√h\Œ*\ÓB\ZH\«1\'Upû¿Pa%K£›öñ∞tâ\Ÿq´∏i¿\‚;2î@ZA&5çÇ4\’¡/®ƒü\ƒ]Iú6Dd\ ZØZ¢ß\Â\Ìx/ı¨\‡Ó§≠uö\ yõBX\Ôs\‚\—8$ç˙ÉR¸òº÷ÄàXwÚ´\Ëí∆©r∫û4÷ª\’f¡z÷®Y@Ú=\Îÿôœê.icH≤Üp\“\ÌG´µä4Ç`~[äd\\ﬁî;ª¯Ü_´i\ﬂ%çñ$&pk\»\¬^MbAU+v\Êt_∫§ú\Í •¯E%¸z√© àÒ&Ù”Ä\”„ôæ<I\◊\Z›Çµ~±vK°åK\À}z}<\'Xª∂°I\ZãäHí\ÿ¿w˚HaUß\¬xñ`\…8\ﬂjO\–o ¨	\—\Ïë\nå\√é˛ºdz}¥\÷eMbXQˇê4IB-ò\Ì™%˜C\‰ÉO\–>r2\Á∞\œ\‡3JuA∑\ÃœΩlπkè‘ühí¶CúäaS\"1\÷66\‰ó~ïl\„ó9âú\€Cˆ\'i¨\…zºsàÙa<Cø¶±æÃí∆∫#ı\'ö§ù!H\ÊówNîw6Tâ¶œí…¥€ñkp™#0\«`*iº≥/øÇıÿèımg\r¿˚,i9nÑ.i8Å3,¨•£ú,mê`ø\ƒe™0\«~åw\÷Åq\÷J\÷\œgïD˚\—\Œ~¥”¶ZX\–_I£\r´˚˘%∫§	\‚4Z˘\Ó)1\∆\r[3∑∑F\ÓY≠Œ∑∏á\‡YeßOŒ©∂ÇC\“˛f†∞\÷!^≈ê4NÄçMâ\nQë\'X˚[*J¥÷§ç¥C9-dOç\Zc¥µ\Êå\–%ç\\\'\Á5\ﬁ+¨gï‘úß∞µ$-kï˝\¬\À$\«f\‡\÷—¥$∑ˆa\∆9º\Á\≈d\€\Õ\ﬁZqÇÖ,≤¿6\∆\·xÇv\÷\0¨ÅSåï˙\Ès|ˆ≥_\Óã\"r,Yê˝@U\œy8r$(«ú&çIı˚™\ \Z\«91ùHâÛn`¿@@í\" \’Ò\Ÿ\œs™\0§Ù\’¿\ÊKB>¢íÜ1˜iN ç*t™ìÄwaöWR\“^2í4~ù\◊BØüv\’\œs5a¨º\Î\Ô)\“Z$Ä<a6aıÜqlà	˙tÇ˛LI°Ü\„≤&\⁄RÅˇ\„j?†]bx\∆O\ 	{•2S ñk\Ë\Õ^úÕ¥Ä∞tDípSM`û[¡\0\⁄\”)Ê≤ñddø$Qôí¶}(–ñæ(\0áw\÷5´\‹°\Ÿ\Îb8®t\rÃçuJH\"†ñ4\ƒÒµﬂΩÒ\ËSô¯c?DHb\ÓÕª§\0\«c%çıx\«F\Ëˆ≤ \‡\0yö8úNàlÁ∑í*hØÛùã”µü6ˆ\«¸ë0ë˝X›óµà%°Ã≠˝Ω¯cJüh\‚I\⁄	<I;Å\'iÀ∏\›˛◊íH|W\Ÿ®\0\0\0\0IENDÆB`Ç'),(11,'LW','K','AQUARIUS','‡∂ö‡∑î‡∂∏‡∑ä‡∂∑',NULL,_binary 'âPNG\r\n\Z\n\0\0\0\rIHDR\0\0\0F\0\0\0W\0\0\0π§3∫\0\0\0sRGB\0Æ\Œ\È\0\0\0gAMA\0\0±è¸a\0\0\0	pHYs\0\0\√\0\0\√\«o®d\0\0\ŒIDATx^\Ì\⁄;í\…Öa6\»>XK`≥ttdTT\ƒ\—\ÿA_˚˙Ú\ﬂ\Îñı\Í\Œ\ bl˙òπe\∆\€˝ÑªGduø{z\√&ﬁà9ÅáÛ˝˚˜ßoﬂæ˝.˝˝ı\◊s˝üÄáÛÛ\Áœßw\Ô\ﬁ=\À˚˜\Ôü\ÎR\›\ﬂˇ˝\\˜\„«èg≤<è\∆CC\È”ßO\œD|˛¸˘πÏ©å®}ˆ9\n\œ1å\Œk¿ª∫ı\Î\◊ˇës§\Á¸\ƒL\"Úí_ø~˝Æyz˙Ú\Â\Àsù∂£Pbx\0É?~¸¯ª\Êˇ3â\…k˛5\ƒ\‰ùDíÆÚáûÀ°\‹sdûy1[^¿s&Q\–i5Û\–x1y\∆46R¶W\‰)+YG\‡!\ƒDBßå\„Yy\Êö˙<Ç8úòB£ªJ	8\ÔëtK¿\»q|\'FbetßN\Ânª%\‰£/t+%¶OÅº£r!Ty=ïÅCâ)\Èvù*ø≥AD°\Â∂˚HûcJ¨°\”\'\"ÑS}q\ZÖ√â\Èb◊©T^!\ﬂy“¨;\Zá\Î\ﬂV\ <QÅè\ 7!\n°¬•K^û\Âõıóæ#0b\÷o•>\·_\’\·\·\√x(úf\Ë¨˘\ËH<4\«Ãã]\'\œ	k∏â√â)d±~L\"\ÂaáSíçÑºg^\Ë\"\Â!#ëB†;L!ëBx\‚\ÊœúG\·b¶±	RJÆ]‚Ñç2Bºb3\Ïé\¬›âYmø¯{Æ\ƒxüeà¨.ÉG\·\Ó\ƒdX\«2£3¥#∫\\íá\Ã\–*¸f\›8åòiX\◊~\·¡º°\Í»é∏\‰\»d|Wb$\‹iX∆©\ﬂ\ —Ü®\Ó5Ñ\'Uˆ<\‚\√Ún\ƒ\Ã\›f\Ëj\Ï5¢!Ê®≠\„˛^∏1%U≤~\0Ú\n\Ì<GòM≤Ñõ:\ÌÖ€Ñ±≥ˇ=\…Ÿùòn∂â0x≠∆ó´\»$ß|¥7v\'¶ì≈ÆÛÄiåPê.\›IxO\ÎDJ&…Öï∫{`Wb\n!ª2	:%˙LOX€∂ºÆ˛\÷\›ªì¢[˘Åó;Ω\ÊñU\·àåsﬁ•]s\Ìç›à\Èb¯-`∏<±E\Ê5(t\◊$ˇZ\ÏFL\·ÚR_äº\∆˙{bb\Ï:\Â\Óï/¡\⁄\‰RRøªsØ]ªÛ\‰\⁄J\–/\≈.\ƒt\Z^£º\Á\Ó≠0∑5\÷>\Ïz-v!¶\ÀWâ0Qñ˜\»;4\√\Àeâdﬂùf^^ã]â°º\›d¿JRäs}ªMêf\Ã*\Íµ\Îª5AF^©Ø∫?öò	û≤µ\À/aÉå≠<Ré˚\«≥\"è\»cÚ\n\„ß ≥v˝/Ö¢>$1ù”Ωèo)	ˇq\ƒ\ÿYä%à\⁄Û\Ë‹Ç˘\◊¸CèΩ∞1πÚñ I2}≠\'	\'Ûòo\”Û}\œ\ÕÿÖHAª&§¶¬â:\ÓÆ#\ 9[¢è\\£ˇ\÷\\Û*P\›◊Ç∞1\›%<É\ﬂ^îOπ∑ä\”\rYà≠kç=±1óvN(Òû¿H˝W…≥¶wù\n≈ºi\œ0Ç›àÅvèAG\0i÷ª\«7⁄Æ\ƒ\ÿ\’vù\“˜Ñpj≠Z{aWbÄKß\ﬁ\ÓÑj!tØ\rÿù(§\ÓA\Œ$\Âû!{b`í\„}8û#\Âﬁø˝‹çò\‰0‰•πÄóÙ\ŸAéH\Ów%\Ïre‘µ·•ü˛s¸ΩÚ÷äªv|5ê®\„	\ËıÖ\Ã\Ï{è\”\Á^Eå„ô≤\…%\Ë#ºV£œâ<\ K&^E]\≈\Ì&îØ˝X\‰EFîÒI^s\ÓOπØÒúkıªHLJ\‰Åa\Ì(ÉÑ\ƒ\‹]\Ì)aúÚ^∞\ÓK\–\◊˘58ªB\”ıΩgddx\ÌH\Ë\ﬂ…àˆ\ﬁ}\0˛Spí\∆3™#\◊S]$ \0ID?$2úx\'\⁄Ù˝\Õs\Œsx\€L\¬y(œõˇE•m\Ê\Ôkà\Ë≥\Õ\Í◊æ[∏H1ôgÑ0P\‘\Á!\Í\ 7$rRRüåù0¶ßvc=g(÷áB\¬FyB\„&¨≥ç>t5ˇ%ú$∆¢&2)\÷=3lìwXLπSG{êíûsßAu\ƒ8ÜÙåPkF\Ãj(Ã∫∞ELsX+RO\·$13ñr&\ƒ4Ö#,C,™≠ˆ\∆!	ÙW\œ)ªÜR ö\”\Ê\ÀcÚ\n\Ôı\€2t÷Ös\ƒ\Ã˘N\·$12\≈dm\'0\€\\\Î=∑îQ\'d\⁄\0\œ<!<\’\’fæ\¬ÙQß=±\ﬁ\⁄\÷\¬\—ÛN\»I(Wé1)œ®è:\œ	\∆\Œz\Ô[0WJ6Wòm\ÍW	ç\€j\ﬂj[u\›\¬YbVîS\n°ΩêWLP>\œyn\"(|\Õqw+êìã\€\0\Âkvˆ^∏ôò{\"∑$!\·EƒúRû\'I\Œdz\’\ÍekÃπU7%\ﬂ˙Î∏µ,Ú\¬-}\œ\·E°$\„ØÒOÅNûN+ß®+â\¬Znlß\Z0∞˘àı\Ê)D@ü9We\‰»Ö\∆\Ë;ıπ7C˘üª®\ÃSÇ|y;GL\ 3$DL®\Ï©/u[\ƒ\‘?\ÔQ\◊Iz\rn&¶K\√	¨F¿T\Ï1y`;πç◊èsã\«@\Ë9˚\\Éõà\…Âπ§Öº3\Ë1?G\‰Y˙´\œ\À&1õ°{âò\Èﬁùr\Êh#Ø¡Mƒ§xäY,•(d∑#Ç\⁄Ay\Ês4NüBâò)ìlsŒµ\Í\Ê\ÍÛ\ZèêIf_ã´â\·ù	¨\‰M¶Ä˜\»\ËD;cçYï\’n\‹$êÆÒCá÷•KÛö\Í\“ix	7yeW\Ã:J\€F ÉR˝¥ë\Í<çôP◊ú\Îz\ \⁄\◊qÖˆL˛†ü:m\Î\\óp1ˇ&ºsoƒú¿1\'F\Ã&ûû˛GNzZ\⁄0Nå\0\0\0\0IENDÆB`Ç'),(12,'LW','L','PISCES','‡∂∏‡∑ì‡∂±',NULL,_binary 'âPNG\r\n\Z\n\0\0\0\rIHDR\0\0\0[\0\0\0\\\0\0\03\…!\0\0\0sRGB\0Æ\Œ\È\0\0\0gAMA\0\0±è¸a\0\0\0	pHYs\0\0\√\0\0\√\«o®d\0\0uIDATx^\Ìô1í\‘:EgÉ\ÏÉE∞V¿\»\'\'&%%$$cMù©~]Ñ›∂[“õn∆∑\Íï›∂,YGWOÚ\Ã\”\ÂTôNÿÖ:a\ÍÑ]®v°\ÓˆØ_ø.?~¸xâG\◊\›\¬~~~æ<==˝>|xπ˜Û\Á\œˇJ>é\Óˆ∑o\ﬂ^Ä\n˜”ßOóœü?_>~¸xy˜\Ó\›\‡ﬂøˇR˛QtW∞Åö0Å\€:ò\ﬂ_æ|˘c@àGp˙t\ÿ\‰\\bK¿˜\Ô\ﬂ/_ø~˝\ﬂ…§ç%QwùA∏gMá-ƒ≠ÈÆ´Åú\“¡\‹_S\Â˜\Ók®$ç\‚öÛÑ∫¥\Î\04u\\Éjîm\ÌTõEƒöCΩø¶Ωn\›\”\÷k©6é¿\Z\ÔçPnY<\ÔE•∞M\'D;ÕΩ>J¨\÷Iªkãl•Ja„≤Ñê˘\Ÿk{\ƒ\Ã`\'≤%Rè˘û∫9æÊæº6¶≥Ni\·≥mS\◊\»T¶§#ªé{\»\Â%∞ÅL\'\È∞rl:±Ãñc\ \·“£[ºvãX≠Rg\„Je:\—\›Kefà\ -b\Âó\Áa\ÿ8ã>Úí∫∂Õó∫å\Î\¬7\’Ãñ\ÔT	¸0l_r-p\rep(\0\Èàœ¥˘X7ì^(gU≤˝*\‡á{ñPéFõ\ uSây|\œNcî*Å\ﬂd£\‹\0àê∏g\‰Ä\‡Z*ésfù¿lÒæºè∞ç6’ç\‘\Õsˆ\»\"\√ –©%\«Ú<ı\‡jw&[ı›Ö,\…Y¥æ\«hu%Hù∞[A\«⁄éo}\Ì\—^/púm{¡\Ÿ\Ë:3C›´QN\√6Mù\œ\≈†K3\»\‹±O∂Ωä¥Ö∫a# â\0\ÓVµ\–ÛCµé\ÏQ\÷5\"5mil\ƒ\‘3ˇ\n¢ß∏\⁄˙\“\Â\Ó`å%˜ë)¨\‚U\√`#‡∂©\0\◊˜@\œ\r@\⁄∞zDéQ\œ\rÖ≠p[ª\Ëıl©ps\Œ\Z\"°˜\Ó¨{\÷¬®¶¿V	\«˜®MS\»≈π◊ï\÷”≥¿\Ô\—T\ÿh\‰48°F∏SP\«\ÏøNá\r:BåıeJÚ_`Ω;\ﬂq\ÊÆd:l§˚z∂Ñkr˚ñnøEæc\Ô\Ó\ÊöJ`ªò\Õ\⁄^	™g°tE*ô\Â\Ó\ÿ\ÓçgmØF,î\Ì˛Ω˜\„lI%∞qäùò1Ms]\ËY\‰x7\Œhø`{T9M{∑Äkr\◊CÙ.ñ8⁄øj§©û›é*ÉùÓû±P¢t\Â8˘1≈±\Á\√ï¡F∫eñªQ˚\’àAKó˜\‘W\n;ß˙,w˚Åb\‰\\\\\Ÿ˚uò≥\ÊV‡•∞ë\Œ\ÎY»∂î\ÎCp/t\Î∫5áó\√N\Á\Õ˙[D;ÉÄXÀø\0\ƒ¡\‹Û9Ú6\ÔIp\›oÜ[\ÃR˘âM\Ã˙b(ı\Á˙\0º6ß∑ÚΩˆ\ƒQ≥LÉùn¿\Èê\Ã∑N\…-\ÂÄf˝^ﬂÇ\Õ{9`∏òÚ9;,s\‰ks\Z\Ï\Ï\ÏV\Ã¯≤Ã≠f\ÓªMcÄZí\œ\\s≠È¶≠{KS\”H˚	T\‹¡@\Ë˙ÆVI∞¥\Á˚,π\“{{ Ú˛kÉ∂§\È9õ\Œ9ÅM\ﬁ-ni\–hKxy\ﬂ˜V+\Àcî=∫ã4\“*?pˆ(π;Xsò`s!\÷Òmﬁû˝ï[\ŸIóèH!∏ö˙÷∂bK\ﬁM\«\'\‘L{3T\n\·0\›FY`\÷tÕÖF\Îb∑Ä\Ÿ~\œzè\ a´t9qﬁë¸∑W\È\‚T∫\ÿ¡\“#∞§WÉç\Ëdªw\≈]K\◊1{tg\Ê\·VÆ#@\Œ] µm_è^∂:n\ Ù\¬˘≠\–u≥©\√:[1∂ômˇ”∞S\0N∑\„æ[>\È˝®2K\ 4cº\ÿ\ \0\›‹∫W.Ç\–\◊D[ñ#\ﬁlE\«[\Ë\\€≥ò&ƒ≠Å ≤o∂F:ï \œs}\rºq±\‹\Âi\„\Õ\√VKã)¡o\·\r`\Œ\ﬁOou¥¸^=\Ï\‡Å Ç\⁄\¬7ˆ∫∫B\rª\ÈÑ˝2Épt1≠\–?˚\ﬁ56\Œ\"w2µçY9\—46π¿\‰R2™\—¿T\⁄!/\”∆®¥1k\'Ç¶¿n)\"ap\ÓüW9g ¸ΩW _â$\«^Òº\Î\—wŸ´)iw∞\„´\rw\¬/8~;\0\\˜ú\‡\ﬁ^Qû∂¨óﬂªÜ\√Œ©\Ì˜r\Œn0ø	\\\…}!g@ägÛ\„Ö-\œp≠˝\€	◊®\'\Î\ kÑ\Ó\Õ2(\Ôç\÷Pÿº$¿\Á\'∞◊Åbg¯M0B\‰˜Z\Œ\‰∫˜¸\“[r4©\≈OzﬁÉ˙)Cyé¸\Ê\‹ˇ\‹–¶¢>Ç˚º˚h\rÖ\rH^∑\Ê8Ç\‰háG!rè\Œ.)a\Áπ3óH∑R\¬∏\Âm*\Œ}6M0JSúç+\Ë \ÁtN\Ë: NU]à∏ó R\\˜^ûSè\«Ûúõb\0\«9–∏áˆ\¬fpx\Ôë\Z\n\ŸY \–I\0\„õ@spçÛµÈõÄÛ	,ay\\£Ω∞\€6Fh8l ó7ÄØpL{è\‡7Æâéäcû;ê\‘\Õ9°£yÆS˘ú¢]~æ\ÂyÆ]x{5∂\¬!8Vß§êº\«q©\\\npñk#EΩÑ\‚~\¬u∆©∂.#Àå\“4ÿß˛\÷	ªPe∞ôæ\ÊZ#ß7yíP\‰NÚ¶ãk;≠π\Ôé\'\Ô/µC∏rüÚ÷ùm\ŒVlÚ `\Ë8ê9\Ê¢($h.\Œsë\Â\\P.fﬁ∑\ÍyÇ\Î»≤\\\„Y\ V/áM\'ùp\¬\Êòp\Ÿ¯ú{ı\‹)p0Q\Ó∑˜p∂¢æµ\Ì\Êhï\√\∆qúó\ŸÒÑ-PÇkπª–çk≤\“ } ⁄∑n⁄Æç\ agêsÖ Ey¿òóu:Ä¯Ω¶-\ÿ¿\‘c\›\Ÿ\ÓLΩö≥\€O((s,\¬\Ÿ<\À5\œ\◊Õª∂ì\œ+⁄§\Ól{kF™v\Ê\ÏT\¬\∆qÑPú˙\0Êöã\Á\Á\\C∂√†pn¯,˜\0úœæiÿÄ\Âç\‹1êÚ>\Á\Ê^\€i√∫s= Ú\Ÿ\Ÿ*Éç\0±&\0gj@∫.\…˚≠ºûëup\ÓıJï\¬~\Î:a\ÍÑ]®v°NÿÖ:a\ÍÑ]®vô.óﬂ±_8 †-,\0\0\0\0IENDÆB`Ç');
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
	select g.known_name, g.known_name_sinhala, g.org_index_code, dc.day_color, dc.next_day, nd.day_color as next_day_color, z.english,
    d.int_game_code, d.draw_no, d.draw_date, d.draw_day, d.draw_type, d.act_no1 as no1, d.act_no2 as no2, d.act_no3 as no3, d.act_no4 as no4,
    d.super_no, d.special_no, d.special_winner_count, d.today_super, d.next_super, d.sold_book_range, d.sold_books, d.sold_e_tickets,
    d.sold_price, d.total_sold_tickets, d.total_winners, d.total_prize, d.total_price, d.main_payout, d.special_payout, d.status,
    w.* from lottery_new.games g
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
	select d.draw_time, dp.prize_code, dp.prize_value, dp.winner_count, dp.prize_description, dp.prize_value * dp.winner_count as amount, ifnull(dp2.no4_zod_count, 0) as no4_zod_count, ifnull(dp3.no4_count, 0) as no4_count, 
		g.known_name, ifnull(w.special_winner_count, 0) as special_winner_count, g.special_prize, d.draw_no, d.draw_date, d.draw_day, d.act_no1 as no1, d.act_no2 as no2, d.act_no3 as no3, d.act_no4 as no4, d.no5,
		d.no6, d.super_no, d.special_no, d.today_super, d.next_super, d.total_sold_tickets, d.main_payout, d.special_payout, d.main_payout + d.special_payout as total_payout,
		d.status from draw_prizes dp
	join lottery_new.draws d on dp.int_game_code = d.int_game_code and dp.draw_no = d.draw_no
	join lottery_new.games g ON d.int_game_code = g.int_short_code 
    left outer join  ( select int_game_code, draw_no, winner_count as no4_zod_count from lottery_new.draw_prizes where prize_code = '1') dp2 
			on d.int_game_code = dp2.int_game_code and d.draw_no = dp2.draw_no
    left outer join  ( select int_game_code, draw_no, winner_count as no4_count from lottery_new.draw_prizes where prize_code = '2') dp3 
			on d.int_game_code = dp3.int_game_code and d.draw_no = dp3.draw_no
	left outer join ( select int_game_code, draw_no, count(*) as special_winner_count from lottery_new.winners where cast(prize_tier as unsigned) >= 10
			group by int_game_code, draw_no) w on d.int_game_code = w.int_game_code and d.draw_no = w.draw_no
	WHERE dp.int_game_code = in_ticket_code AND dp.draw_no = in_draw
)m 
order by cast(m.prize_code as unsigned) asc;
    
elseif in_ticket_code = 'KP'
then
-- KAPRUKA
select distinct * from (
	-- select dp.prize_code, dp.prize_value, dp.main_count as winner_count, (dp.prize_value * dp.winner_count) + ((dp.main_count - dp.winner_count) * g.retail_price) as amount, dp.prize_description, ifnull(dp2.no4_let_sup_count, 0) as no4_let_sup_count, ifnull(dp3.no4_let_count, 0) as no4_let_count, 
	select d.draw_time, dp.prize_code, dp.prize_value, dp.winner_count, dp.prize_value * dp.winner_count as amount, dp.prize_description, ifnull(dp2.no4_let_sup_count, 0) as no4_let_sup_count, ifnull(dp3.no4_let_count, 0) as no4_let_count, 
		g.known_name, d.draw_no, d.draw_date, d.draw_day, d.act_no1 as no1, d.act_no2 as no2, d.act_no3 as no3, d.act_no4 as no4, d.no5,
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
	select d.draw_time, dp.prize_code, dp.prize_value, dp.e_count as winner_count, dp.prize_description, dp.prize_value * dp.e_count as amount, ifnull(dp2.no4_zod_count, 0) as no4_zod_count, ifnull(dp3.no4_count, 0) as no4_count, 
		g.known_name, ifnull(w.special_winner_count, 0) as special_winner_count, g.special_prize, d.draw_no, d.draw_date, d.draw_day, d.act_no1 as no1, d.act_no2 as no2, d.act_no3 as no3, d.act_no4 as no4, d.no5,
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
	select d.draw_time, dp.prize_code, dp.prize_value, dp.e_count as winner_count, dp.prize_description, dp.prize_value * dp.e_count as amount, ifnull(dp2.no4_let_sup_count, 0) as no4_let_sup_count, ifnull(dp3.no4_let_count, 0) as no4_let_count, 
		g.known_name, d.draw_no, d.draw_date, d.draw_day, d.act_no1 as no1, d.act_no2 as no2, d.act_no3 as no3, d.act_no4 as no4, d.no5,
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
		d.draw_time, 
		d.draw_no,
		d.draw_date,
		d.draw_day,
		d.act_no1 as no1,
		d.act_no2 as no2,
		d.act_no3 as no3,
		d.act_no4 as no4,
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
		d.draw_time, 
		d.draw_no,
		d.draw_date,
		d.draw_day,
		d.act_no1 as no1,
		d.act_no2 as no2,
		d.act_no3 as no3,
		d.act_no4 as no4,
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
		SELECT int_game_code, draw_no, prize_description, prize_code, floor(prize_value) as prize_value, winner_count, winner_count * floor(prize_value) as amount FROM lottery_new.draw_prizes dp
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
		SELECT int_game_code, draw_no, prize_description, prize_code, floor(prize_value) as prize_value, winner_count, winner_count * floor(prize_value) as amount FROM lottery_new.draw_prizes dp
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
	select d.draw_time, dp.prize_code, dp.prize_value, dp.winner_count, dp.prize_description, dp.prize_value * dp.print_count as amount, ifnull(dp2.no4_zod_count, 0) as no4_zod_count, ifnull(dp3.no4_count, 0) as no4_count, 
		g.known_name, ifnull(w.special_winner_count, 0) as special_winner_count, g.special_prize, d.draw_no, d.draw_date, d.draw_day, d.act_no1 as no1, d.act_no2 as no2, d.act_no3 as no3, d.act_no4 as no4, d.no5,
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
		select d.draw_time, g.known_name, g.known_name_sinhala, dc.day as draw_day, dc.day_sinhala as draw_day_sinhala, dc.next_day, dc.next_day_sinhala, d.no1, d.no2, d.no3,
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
        select d.draw_time, g.known_name, g.known_name_sinhala, dc.day as draw_day, dc.day_sinhala as draw_day_sinhala, dc.next_day, dc.next_day_sinhala, d.no1, d.no2, d.no3,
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
/*
    select distinct * from (
	select g.known_name, p.org_prize_code as prize_tier, p.prize_description, p.prize_value,    
    d.draw_time, d.today_super, d.draw_no, d.draw_date, w.agent_code, w.ticket_no, w.agent_name_en, w.agent_name_sin_ttf, w.agent_name_tm, w.agent_adrs_en, w.agent_adrs_sin_ttf, w.agent_adrs_tm
	from lottery_new.games g
	left outer join lottery_new.prizing_tiers p on g.int_short_code = p.int_game_code
	left outer join lottery_new.draws d on g.int_short_code = d.int_game_code
	left outer join
    (
		-- super jackpot & jackpot
		select int_game_code, draw_no, draw_date, 
			case when prize_tier = 18 then 2 
				when prize_tier = 19 then 1
                else prize_tier end as prize_tier, agent_code, ticket_no, agent_name_en, agent_name_sin_ttf, agent_name_tm, agent_adrs_en, agent_adrs_sin_ttf, agent_adrs_tm
		from lottery_new.winners where int_game_code = in_ticket_code and draw_no = in_draw and prize_tier in (1, 2, 18, 19)
		union
        -- second chances
		select int_game_code, draw_no, draw_date, 10 as prize_tier, agent_code, ticket_no, agent_name_en, agent_name_sin_ttf, agent_name_tm, agent_adrs_en, agent_adrs_sin_ttf, agent_adrs_tm
		from lottery_new.winners where int_game_code = in_ticket_code and draw_no = in_draw and prize_tier >= 10
    ) w 
    on d.int_game_code = w.int_game_code and d.draw_no = w.draw_no and p.org_prize_code = w.prize_tier and d.draw_date = w.draw_date
	where g.int_short_code = in_ticket_code and d.draw_no = in_draw and (p.org_prize_code >= 10 or p.org_prize_code in ('1', '2')) and w.agent_code is not null
)m;
*/
select distinct * from (
	select g.known_name, p.org_prize_code as prize_tier, p.prize_description, p.prize_value,    
    d.draw_time, d.today_super, d.draw_no, d.draw_date, 
    case when w.agent_code is null then 'NO WINNER'
		else w.agent_code end as agent_code, w.ticket_no, w.agent_name_en, 	
    case when w.agent_code is null then '--------√àkd ke;--------'
		else w.agent_name_sin_ttf end as agent_name_sin_ttf, w.agent_name_tm, w.agent_adrs_en, 	
    case when w.agent_code is null then '--------√àkd ke;--------'
		else w.agent_adrs_sin_ttf end as agent_adrs_sin_ttf, w.agent_adrs_tm
	from lottery_new.prizing_tiers p
	left outer join lottery_new.draws d on p.int_game_code = d.int_game_code
	left outer join lottery_new.games g on g.int_short_code = d.int_game_code
	left outer join
    (
		-- super jackpot & jackpot
		select int_game_code, draw_no, draw_date, 
			case when prize_tier = 18 then 2 
				when prize_tier = 19 then 1
                else prize_tier end as prize_tier, agent_code, ticket_no, agent_name_en, agent_name_sin_ttf, agent_name_tm, agent_adrs_en, agent_adrs_sin_ttf, agent_adrs_tm
		from lottery_new.winners where int_game_code = in_ticket_code and draw_no = in_draw and prize_tier in (1, 2, 18, 19)
		union
        -- second chances
		select int_game_code, draw_no, draw_date, 10 as prize_tier, agent_code, ticket_no, agent_name_en, agent_name_sin_ttf, agent_name_tm, agent_adrs_en, agent_adrs_sin_ttf, agent_adrs_tm
		from lottery_new.winners where int_game_code = in_ticket_code and draw_no = in_draw and prize_tier >= 10
    ) as w 
    on p.org_prize_code = w.prize_tier and d.int_game_code = w.int_game_code and d.draw_no = w.draw_no and d.draw_date = w.draw_date
	where g.int_short_code = in_ticket_code and d.draw_no = in_draw
)m
order by cast(prize_tier as unsigned), agent_code asc;

elseif in_ticket_code = 'KP'
then
-- KAPRUKA
/*
    select distinct * from (
	select d.draw_time, g.known_name, p.org_prize_code as prize_tier, p.prize_description, p.prize_value, d.today_super, d.draw_no, d.draw_date, w.agent_code, w.ticket_no, w.agent_name_en, w.agent_name_sin_ttf, w.agent_name_tm, w.agent_adrs_en, w.agent_adrs_sin_ttf, w.agent_adrs_tm
	from lottery_new.games g
	left outer join lottery_new.prizing_tiers p on g.int_short_code = p.int_game_code
	left outer join lottery_new.draws d on g.int_short_code = d.int_game_code
	left outer join lottery_new.winners w on d.int_game_code = w.int_game_code and d.draw_no = w.draw_no and p.org_prize_code = w.prize_tier and d.draw_date = w.draw_date
	where g.int_short_code = in_ticket_code and d.draw_no = in_draw and (p.org_prize_code in ('1', '2', '3', '4', '5') or p.org_prize_code >= 13)
)m;
*/

select distinct * from (
	select d.draw_time, g.known_name, p.org_prize_code as prize_tier, p.prize_value, p.prize_description, d.today_super, d.draw_no, d.draw_date, 
    case when w.agent_code is null then 'NO WINNER'
		else w.agent_code end as agent_code, w.ticket_no, w.agent_name_en, 	
    case when w.agent_code is null then '--------√àkd ke;--------'
		else w.agent_name_sin_ttf end as agent_name_sin_ttf, w.agent_name_tm, w.agent_adrs_en, 	
    case when w.agent_code is null then '--------√àkd ke;--------'
		else w.agent_adrs_sin_ttf end as agent_adrs_sin_ttf, w.agent_adrs_tm
	from lottery_new.games g
	left outer join lottery_new.prizing_tiers p on g.int_short_code = p.int_game_code
	left outer join lottery_new.draws d on g.int_short_code = d.int_game_code
	left outer join
    (select int_game_code, draw_no, draw_date, case when prize_tier = 19 then 5 else prize_tier end as prize_tier, agent_code, ticket_no, agent_name_en, agent_name_sin_ttf, agent_name_tm, agent_adrs_en, agent_adrs_sin_ttf, agent_adrs_tm
		from lottery_new.winners where prize_tier in ('1', '2', '3', '4', '5') or prize_tier = 19) w 
	on d.int_game_code = w.int_game_code and d.draw_no = w.draw_no and p.org_prize_code = w.prize_tier and d.draw_date = w.draw_date
	where g.int_short_code = in_ticket_code and d.draw_no = in_draw and p.org_prize_code in  ('1', '2', '3', '4', '5')
)m
order by cast(prize_tier as unsigned), agent_code;

end if;
    
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `rpt_get_winners_temp` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `rpt_get_winners_temp`(in in_ticket_code text, in in_draw_date text, in in_draw text, in in_spc_count int)
BEGIN
	SELECT g.known_name, g.special_prize, special_no, g.special_prize * in_spc_count as amount, w.*, 10 as prize_code, in_spc_count as winner_count, in_spc_count as special_winner_count, d.district
	FROM winners_temp w
	left outer join games g on g.int_short_code = w.int_game_code
	left outer join districts d on substring(w.agent_code, 1, 2) = d.dist_code
	WHERE w.int_game_code = in_ticket_code and w.draw_date = in_draw_date and w.draw_no = in_draw;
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
	select g.known_name, g.known_name_sinhala, g.org_index_code, dc.day_color, dc.next_day, nd.day_color as next_day_color, z.english,
    d.int_game_code, d.draw_no, d.draw_date, d.draw_day, d.draw_type, d.act_no1 as no1, d.act_no2 as no2, d.act_no3 as no3, d.act_no4 as no4,
    d.super_no, d.special_no, d.special_winner_count, d.today_super, d.next_super, d.sold_book_range, d.sold_books, d.sold_e_tickets,
    d.sold_price, d.total_sold_tickets, d.total_winners, d.total_prize, d.total_price, d.main_payout, d.special_payout, d.status,
    w.* from lottery_new.games g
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
    select g.known_name, g.known_name_sinhala, g.org_index_code, dc.day_color, DATE_ADD(d.draw_date, INTERVAL 1 DAY) AS next_draw_date, dc.next_day, nd.day_color as next_day_color, z.english, 
    d.int_game_code, d.draw_no, d.draw_date, d.draw_day, d.draw_type, d.act_no1 as no1, d.act_no2 as no2, d.act_no3 as no3, d.act_no4 as no4,
    d.super_no, d.special_no, d.special_winner_count, d.today_super, d.next_super, d.sold_book_range, d.sold_books, d.sold_e_tickets,
    d.sold_price, d.total_sold_tickets, d.total_winners, d.total_prize, d.total_price, d.main_payout, d.special_payout, d.status, w.* from lottery_new.games g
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

-- Dump completed on 2024-08-26  7:57:16
