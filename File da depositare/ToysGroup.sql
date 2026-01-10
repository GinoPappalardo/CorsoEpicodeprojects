-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: localhost    Database: toysgroup
-- ------------------------------------------------------
-- Server version	8.0.44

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
-- Table structure for table `category`
--

DROP TABLE IF EXISTS `category`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `category` (
  `categoryid` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  PRIMARY KEY (`categoryid`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `category`
--

LOCK TABLES `category` WRITE;
/*!40000 ALTER TABLE `category` DISABLE KEYS */;
INSERT INTO `category` VALUES (1,'Action Figures'),(2,'Board Games'),(3,'Dolls'),(4,'Puzzle'),(5,'Vehicles'),(6,'Plush Toys'),(7,'Electronic Toys'),(8,'Building Sets'),(9,'Arts & Crafts'),(10,'Educational Toys'),(11,'Outdoor Toys'),(12,'Musical Toys'),(13,'Water Toys'),(14,'Science Kits'),(15,'Role Play'),(16,'Sports Toys'),(17,'Baby Toys'),(18,'Games'),(19,'Model Kits'),(20,'Party Toys');
/*!40000 ALTER TABLE `category` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product`
--

DROP TABLE IF EXISTS `product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product` (
  `productid` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `listprice` decimal(10,2) NOT NULL,
  `categoryid` int NOT NULL,
  PRIMARY KEY (`productid`),
  KEY `categoryid` (`categoryid`),
  CONSTRAINT `product_ibfk_1` FOREIGN KEY (`categoryid`) REFERENCES `category` (`categoryid`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product`
--

LOCK TABLES `product` WRITE;
/*!40000 ALTER TABLE `product` DISABLE KEYS */;
INSERT INTO `product` VALUES (1,'Superman Figure',19.99,1),(2,'Monopoly',29.50,2),(3,'Barbie Doll',24.99,3),(4,'1000-Piece Puzzle',15.50,4),(5,'Hot Wheels Car',12.99,5),(6,'Teddy Bear',18.00,6),(7,'Electronic Robot',49.99,7),(8,'Lego Set',59.90,8),(9,'Coloring Kit',9.99,9),(10,'Math Learning Game',19.99,10),(11,'Trampoline',120.00,11),(12,'Toy Piano',39.99,12),(13,'Water Gun',14.99,13),(14,'Chemistry Kit',29.99,14),(15,'Doctor Kit',19.99,15),(16,'Basketball Set',25.00,16),(17,'Rattle',9.99,17),(18,'Card Game',12.50,18),(19,'Model Airplane',34.99,19),(20,'Party Hat',4.99,20);
/*!40000 ALTER TABLE `product` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `region`
--

DROP TABLE IF EXISTS `region`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `region` (
  `regionid` int NOT NULL AUTO_INCREMENT,
  `stname` varchar(50) NOT NULL,
  `regname` varchar(50) NOT NULL,
  PRIMARY KEY (`regionid`)
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `region`
--

LOCK TABLES `region` WRITE;
/*!40000 ALTER TABLE `region` DISABLE KEYS */;
INSERT INTO `region` VALUES (1,'EU','Europe'),(2,'AS','Asia'),(3,'AF','Africa'),(4,'NA','North America'),(5,'SA','South America'),(6,'OC','Oceania'),(7,'RU','Russia'),(8,'CN','China'),(9,'IN','India'),(10,'JP','Japan'),(11,'ME','Middle East'),(12,'SEA','South East Asia'),(13,'CA','Central America'),(14,'EA','East Asia'),(15,'WA','West Africa'),(16,'EAf','East Africa'),(17,'SAf','South Africa'),(18,'NEU','Northern Europe'),(19,'SEU','Southern Europe');
/*!40000 ALTER TABLE `region` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sales`
--

DROP TABLE IF EXISTS `sales`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sales` (
  `salesid` int NOT NULL AUTO_INCREMENT,
  `orderdate` date NOT NULL,
  `orderquantity` int NOT NULL,
  `unitprice` decimal(10,2) NOT NULL,
  `totalprcost` decimal(10,2) NOT NULL,
  `salesamount` decimal(10,2) NOT NULL,
  `regionid` int NOT NULL,
  `productkey` int NOT NULL,
  PRIMARY KEY (`salesid`),
  KEY `regionid` (`regionid`),
  KEY `productkey` (`productkey`),
  CONSTRAINT `sales_ibfk_1` FOREIGN KEY (`regionid`) REFERENCES `region` (`regionid`),
  CONSTRAINT `sales_ibfk_2` FOREIGN KEY (`productkey`) REFERENCES `product` (`productid`)
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sales`
--

LOCK TABLES `sales` WRITE;
/*!40000 ALTER TABLE `sales` DISABLE KEYS */;
INSERT INTO `sales` VALUES (21,'2022-12-01',5,19.99,15.00,99.95,1,1),(22,'2022-12-02',3,29.50,20.00,88.50,2,2),(23,'2022-12-03',2,24.99,18.00,49.98,3,3),(24,'2022-12-04',6,15.50,10.00,93.00,4,4),(25,'2022-12-05',10,12.99,8.00,129.90,5,5),(26,'2022-12-06',4,18.00,12.00,72.00,6,6),(27,'2022-12-07',1,49.99,35.00,49.99,7,7),(28,'2022-12-08',3,59.90,40.00,179.70,8,8),(29,'2022-12-09',2,9.99,7.00,19.98,9,9),(30,'2022-12-10',7,19.99,12.00,139.93,10,10);
/*!40000 ALTER TABLE `sales` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-01-09 16:55:27
