-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: project2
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
-- Table structure for table `authors`
--

DROP TABLE IF EXISTS `authors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `authors` (
  `auID` int NOT NULL,
  `aName` varchar(30) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`auID`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `authors`
--

LOCK TABLES `authors` WRITE;
/*!40000 ALTER TABLE `authors` DISABLE KEYS */;
INSERT INTO `authors` VALUES (101,'HERBERT SCHILD','HERBERT@YAHOO.COM','2137823450'),(102,'JAMES GOODWILL','GOODWILL@HOTMAIL.COM','9095871243'),(103,'DAVAID HUNTER','HUNTER@HOTMAIL.COM','9094235581'),(104,'STEPHEN WALTHER','WALTHER@GMAIL.COM','2138773902'),(105,'KEVIN LONEY','LONEY@ORACLE.COM','9493423410'),(106,'ED. ROMANS','ROMANS@THESERVERSIDE.COM','9495012201');
/*!40000 ALTER TABLE `authors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customer`
--

DROP TABLE IF EXISTS `customer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer` (
  `custID` int NOT NULL,
  `custName` varchar(50) NOT NULL,
  `zip` varchar(10) DEFAULT NULL,
  `city` varchar(30) DEFAULT NULL,
  `state` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`custID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customer`
--

LOCK TABLES `customer` WRITE;
/*!40000 ALTER TABLE `customer` DISABLE KEYS */;
INSERT INTO `customer` VALUES (1,'ABRAHAM SILBERSCHATZ','91770','LA PUENTE','CA'),(2,'HENRY KORTH','91744','HACIENDA HEIGHTS','CA'),(3,'CALVIN HARRIS','90001','LOS ANGELES','CA'),(4,'MARTIN GARRIX','92801','ANAHEIM','CA'),(5,'JAMES GOODWILL','91745','CITY OF INDUSTRY','CA');
/*!40000 ALTER TABLE `customer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `publishers`
--

DROP TABLE IF EXISTS `publishers`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `publishers` (
  `pubID` int NOT NULL,
  `pname` varchar(30) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `phone` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`pubID`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `publishers`
--

LOCK TABLES `publishers` WRITE;
/*!40000 ALTER TABLE `publishers` DISABLE KEYS */;
INSERT INTO `publishers` VALUES (1,'WILLEY','WDT@VSNL.NET','9112326087'),(2,'WROX','INFO@WROX.COM',NULL),(3,'TATA MCGRAW-HILL','FEEDBACK@TATAMCGRAWHILL.COM','9133333322'),(4,'TECHMEDIA','BOOKS@TECHMEDIA.COM','9133257660');
/*!40000 ALTER TABLE `publishers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `subjects`
--

DROP TABLE IF EXISTS `subjects`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `subjects` (
  `subID` varchar(5) NOT NULL,
  `sName` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`subID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `subjects`
--

LOCK TABLES `subjects` WRITE;
/*!40000 ALTER TABLE `subjects` DISABLE KEYS */;
INSERT INTO `subjects` VALUES ('ASP','ASP.NET'),('JAVA','JAVA LANGUAGE'),('JEE','JAVA ENTEPRISE EDITION'),('ORA','ORACLE DATABASE'),('VB','VISUAL BASIC.NET');
/*!40000 ALTER TABLE `subjects` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `titleauthors`
--

DROP TABLE IF EXISTS `titleauthors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `titleauthors` (
  `titleID` int NOT NULL,
  `auID` int NOT NULL,
  `importance` int DEFAULT NULL,
  PRIMARY KEY (`titleID`,`auID`),
  KEY `auID` (`auID`),
  CONSTRAINT `titleauthors_ibfk_1` FOREIGN KEY (`titleID`) REFERENCES `titles` (`titleID`),
  CONSTRAINT `titleauthors_ibfk_2` FOREIGN KEY (`auID`) REFERENCES `authors` (`auID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `titleauthors`
--

LOCK TABLES `titleauthors` WRITE;
/*!40000 ALTER TABLE `titleauthors` DISABLE KEYS */;
INSERT INTO `titleauthors` VALUES (1001,104,1),(1002,105,1),(1003,106,1),(1004,103,1),(1005,102,2),(1005,103,1);
/*!40000 ALTER TABLE `titleauthors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `titles`
--

DROP TABLE IF EXISTS `titles`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `titles` (
  `titleID` int NOT NULL,
  `title` varchar(30) DEFAULT NULL,
  `pubID` int DEFAULT NULL,
  `subID` varchar(5) DEFAULT NULL,
  `pubDate` date DEFAULT NULL,
  `cover` varchar(10) DEFAULT NULL,
  `price` int DEFAULT NULL,
  PRIMARY KEY (`titleID`),
  KEY `pubID` (`pubID`),
  KEY `subID` (`subID`),
  CONSTRAINT `titles_ibfk_1` FOREIGN KEY (`pubID`) REFERENCES `publishers` (`pubID`),
  CONSTRAINT `titles_ibfk_2` FOREIGN KEY (`subID`) REFERENCES `subjects` (`subID`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `titles`
--

LOCK TABLES `titles` WRITE;
/*!40000 ALTER TABLE `titles` DISABLE KEYS */;
INSERT INTO `titles` VALUES (1001,'ASP.NET UNLEASHED',4,'ASP','2002-04-02','HARD COVER',513),(1002,'ORACLE10G COMP. REF.',3,'ORA','2005-05-01','PAPER BACK',661),(1003,'MASTERING EJB',1,'JEE','2005-02-03','PAPER BACK',546),(1004,'JAVA COMP. REF',3,'JAVA','2005-04-03','PAPER BACK',574),(1005,'PRO. VB.NET',2,'VB','2005-06-15','HARD COVER',518),(1006,'INTRO. VB.NET',2,'VB','2002-12-02','PAPER BACK',404);
/*!40000 ALTER TABLE `titles` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-04-20  3:26:52
