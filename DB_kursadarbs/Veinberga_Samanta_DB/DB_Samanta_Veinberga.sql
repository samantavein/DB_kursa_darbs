-- MySQL dump 10.13  Distrib 8.0.30, for Win64 (x86_64)
--
-- Host: localhost    Database: kursa_darbs
-- ------------------------------------------------------
-- Server version	5.7.36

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
-- Table structure for table `firma`
--

DROP TABLE IF EXISTS `firma`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `firma` (
  `idFirma` int(11) NOT NULL AUTO_INCREMENT,
  `F_nosaukums` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`idFirma`)
) ENGINE=InnoDB AUTO_INCREMENT=28 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `firma`
--

LOCK TABLES `firma` WRITE;
/*!40000 ALTER TABLE `firma` DISABLE KEYS */;
INSERT INTO `firma` VALUES (1,'Nashville'),(2,'TMA'),(3,'Richwood'),(4,'Cort'),(5,'SX-Guitars'),(6,'Casio'),(7,'Medeli'),(8,'Soundsation'),(9,'NuX'),(10,'Korg'),(11,'Dynatone'),(12,'Gewa'),(13,'Serenelli'),(14,'Weltmeister'),(15,'Junior'),(16,'Peace'),(17,'Hayman'),(18,'Angel'),(19,'Boston'),(20,'Cascha'),(21,'Belcanto'),(22,'Suzuki'),(23,'Hohner'),(24,'Valenica'),(25,'Leonardo'),(26,'Mahalo'),(27,'Flight');
/*!40000 ALTER TABLE `firma` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `instrumenta_veids`
--

DROP TABLE IF EXISTS `instrumenta_veids`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `instrumenta_veids` (
  `idInstrumenta_veids` int(11) NOT NULL AUTO_INCREMENT,
  `I_nosaukums` varchar(45) DEFAULT NULL,
  `idKategorija` int(11) NOT NULL,
  PRIMARY KEY (`idInstrumenta_veids`),
  KEY `idKategorija_idx` (`idKategorija`),
  CONSTRAINT `idKategorija` FOREIGN KEY (`idKategorija`) REFERENCES `kategorija` (`idkategorija`) ON DELETE NO ACTION ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `instrumenta_veids`
--

LOCK TABLES `instrumenta_veids` WRITE;
/*!40000 ALTER TABLE `instrumenta_veids` DISABLE KEYS */;
INSERT INTO `instrumenta_veids` VALUES (1,'Akustiskā Ģitāra',1),(2,'Klasiskā ģitāra',1),(3,'Elektriskā ģitāra',1),(4,'Basģitāra',1),(5,'Ukulele',1),(6,'Sintezators',2),(7,'Digitālās klavieres',2),(8,'Akordeons',2),(9,'Akustiskās bungas',3),(10,'Elektroniskās bungas',3),(11,'Flauta',4),(12,'Trompete',4),(13,'Harmonikas',4),(14,'Vijole',5),(15,'Čells',5),(16,'Kontrabass',5);
/*!40000 ALTER TABLE `instrumenta_veids` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `instrumenti`
--

DROP TABLE IF EXISTS `instrumenti`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `instrumenti` (
  `idinstrumenti` int(11) NOT NULL AUTO_INCREMENT,
  `idInstrumenta_veids` int(11) NOT NULL,
  `idFirma` int(11) NOT NULL,
  `Modelis` varchar(45) DEFAULT NULL,
  `Izmers` varchar(30) DEFAULT NULL,
  `Cena` decimal(6,2) DEFAULT NULL,
  `Krasa` tinytext,
  `Korpusa_virsma` tinytext,
  PRIMARY KEY (`idinstrumenti`),
  KEY `idFrima_idx` (`idFirma`),
  KEY `idInstrumenta_veids_idx` (`idInstrumenta_veids`),
  CONSTRAINT `idFirma` FOREIGN KEY (`idFirma`) REFERENCES `firma` (`idFirma`) ON DELETE NO ACTION ON UPDATE CASCADE,
  CONSTRAINT `idInstrumenta_veids` FOREIGN KEY (`idInstrumenta_veids`) REFERENCES `instrumenta_veids` (`idInstrumenta_veids`) ON DELETE NO ACTION ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `instrumenti`
--

LOCK TABLES `instrumenti` WRITE;
/*!40000 ALTER TABLE `instrumenti` DISABLE KEYS */;
INSERT INTO `instrumenti` VALUES (1,1,1,'GSD-6034-SB','3/4',79.00,'Dabiska koka','Liepa'),(2,1,5,'SD204-TBK','4/4',99.00,'Dabiska koks','Egle'),(3,2,24,'VC102','1/2',69.00,'Dabiska koka','Liepa'),(4,2,2,'C-144','4/4',79.00,'Dabiska koka(matēta)','Egle'),(5,3,4,'G100-OPB','4/4',149.00,'Melna','Meranti'),(6,3,5,'ED1-WT','4/4',149.00,'Balta','Liepa'),(7,4,4,'Action-Bass-Plus-BK','4/4',235.00,'Melna(lakota)','Poplar'),(8,4,5,'BD2-EB','4/4',189.00,'Zila','Liepa'),(9,5,26,'MK1-TBU','Soprāna',29.00,'Zila','Sengon'),(10,5,27,'TUS-35-BK','Soprāna',39.00,'Melna','Liepa'),(11,6,6,'SA-68H7','44 taustiņi',65.00,'Melna',NULL),(12,6,7,'MK100','61 taustiņš',139.00,'Melna',NULL),(13,7,9,'NPK-10-BK','88 taustiņi',379.00,'Melna',NULL),(14,7,7,'SP4000WH','88 taustiņi',399.00,'Balta',NULL),(15,8,13,'VOCE-2648-BK','26 taustiņi',589.00,'Melna',NULL),(16,8,14,'Perle-II-Black','26 taustiņi',1850.00,'Melna',NULL),(17,9,17,'HM-30-MR',NULL,139.00,'Sarkana',NULL),(18,9,8,'JDK313-MR',NULL,149.00,'Sarkana',NULL),(19,10,7,'DD401','970x450x1180',359.00,'Melna',NULL),(20,10,9,'DM-210','',499.00,'Melna',NULL),(21,11,18,'AWF-N','35 cm',8.00,'Melna','ABS'),(22,12,19,'PH-90-BK','50 cm',12.00,'Melna',NULL),(23,13,20,'HH-2275','10 skaņas caurumi',6.00,'Zila','ABS'),(24,13,22,'MR-250C','10 skaņas caurumi',35.00,NULL,'Cieta ABS plastmasa'),(25,14,8,'VSVI-12','1/2',115.00,'Brūna','Egle, Kļava'),(26,14,24,'V400 4/4','4/4',159.00,'Brūna','Egle'),(27,15,8,'VSPCE-44','4/4',439.00,'Brūna','Egle, Kļava'),(28,15,25,'LC-2744-M','4/4',899.00,'Brūna','Egle, Kļava'),(29,16,8,'P606-44','4/4',639.00,'Brūna','Plywood'),(30,16,8,'P906-34','3/4',2250.00,'Brūna','Egle, Kļava');
/*!40000 ALTER TABLE `instrumenti` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kategorija`
--

DROP TABLE IF EXISTS `kategorija`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `kategorija` (
  `idkategorija` int(11) NOT NULL AUTO_INCREMENT,
  `K_nosaukums` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`idkategorija`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kategorija`
--

LOCK TABLES `kategorija` WRITE;
/*!40000 ALTER TABLE `kategorija` DISABLE KEYS */;
INSERT INTO `kategorija` VALUES (1,'Ģitāras'),(2,'Taustiņ instrumenti'),(3,'Sitaminstrumenti'),(4,'Pūšaminstrumenti'),(5,'Stīgu instrumenti');
/*!40000 ALTER TABLE `kategorija` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `klients`
--

DROP TABLE IF EXISTS `klients`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `klients` (
  `idKlients` int(11) NOT NULL AUTO_INCREMENT,
  `Vards` varchar(45) NOT NULL,
  `Uzvards` varchar(45) NOT NULL,
  `Telefons` varchar(12) NOT NULL,
  `Epasts` varchar(45) NOT NULL,
  `Pilseta` varchar(45) NOT NULL,
  `Iela` varchar(45) NOT NULL,
  PRIMARY KEY (`idKlients`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `klients`
--

LOCK TABLES `klients` WRITE;
/*!40000 ALTER TABLE `klients` DISABLE KEYS */;
INSERT INTO `klients` VALUES (1,'Ieva','Liepa','22222222','epsasts1@gmail.com','Ventspils','Pētera 2'),(2,'Jānis','Kļava','23333333','epasts2@inbox.lv','Ventspils','Lielā 4'),(3,'Pēteris','Ozols','24444444','epasts3@email.com','Rīga','Zvaigžņu 13'),(4,'Līga','Liepiņa','25555555','epasts4@gmail.com','Rīga','Koku 7'),(5,'Anna','Ziediņa','26666666','epasts5@inbox.lv','Ventspils','Saules 5'),(6,'Ilze','Bērziņa','27777777','epasts6@gmail.com','Jelgava','Liepu 6'),(7,'Raimonds','Zariņā','28888888','epasts7@email.com','Jelgava','Vaļņu 14'),(8,'Rūddolfs','Kļava','29999999','epasts8@gmail.com','Iecava','Katoļu 12'),(9,'Līga','Bērziņa','21111111','epasts9@inbox.lv','Valmiera','Lielā 3'),(10,'Līga','Aizupe','21212121','epasts10@email.com','Valmiera','Krasta 23');
/*!40000 ALTER TABLE `klients` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `maksajuma_veids`
--

DROP TABLE IF EXISTS `maksajuma_veids`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `maksajuma_veids` (
  `idMaksajuma_veids` int(11) NOT NULL AUTO_INCREMENT,
  `veids` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`idMaksajuma_veids`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `maksajuma_veids`
--

LOCK TABLES `maksajuma_veids` WRITE;
/*!40000 ALTER TABLE `maksajuma_veids` DISABLE KEYS */;
INSERT INTO `maksajuma_veids` VALUES (1,'Bankas pārskaitījums'),(2,'Internetbanka'),(3,'Maksājumu karte'),(4,'Skaidra nauda piegādes brīdī');
/*!40000 ALTER TABLE `maksajuma_veids` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pasutijums`
--

DROP TABLE IF EXISTS `pasutijums`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pasutijums` (
  `idPasutijums` int(11) NOT NULL AUTO_INCREMENT,
  `idKlients` int(11) NOT NULL,
  `idInstrumenti` int(11) NOT NULL,
  `Pasutijuma_nummurs` varchar(10) NOT NULL,
  `Pasutijuma_datums` date NOT NULL,
  `Atlaide` tinyint(3) NOT NULL,
  `Summa` decimal(6,2) NOT NULL,
  `idMaksajuma_veids` int(11) NOT NULL,
  `Samaksats` tinyint(1) NOT NULL,
  PRIMARY KEY (`idPasutijums`),
  KEY `idKlients_idx` (`idKlients`),
  KEY `idInstrumenti_idx` (`idInstrumenti`),
  KEY `idMaksajuma_veids_idx` (`idMaksajuma_veids`),
  CONSTRAINT `idInstrumenti` FOREIGN KEY (`idInstrumenti`) REFERENCES `instrumenti` (`idinstrumenti`) ON DELETE NO ACTION ON UPDATE CASCADE,
  CONSTRAINT `idKlients` FOREIGN KEY (`idKlients`) REFERENCES `klients` (`idKlients`) ON DELETE NO ACTION ON UPDATE CASCADE,
  CONSTRAINT `idMaksajuma_veids` FOREIGN KEY (`idMaksajuma_veids`) REFERENCES `maksajuma_veids` (`idMaksajuma_veids`) ON DELETE NO ACTION ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pasutijums`
--

LOCK TABLES `pasutijums` WRITE;
/*!40000 ALTER TABLE `pasutijums` DISABLE KEYS */;
INSERT INTO `pasutijums` VALUES (1,1,2,'P0001','2022-10-12',0,99.00,4,0),(2,4,3,'P0002','2022-10-13',5,65.55,4,0),(3,2,5,'P0003','2022-10-16',0,149.00,1,1),(4,3,8,'P0004','2022-10-17',50,94.50,1,1),(5,4,12,'P0005','2022-10-17',50,69.50,2,1),(6,5,12,'P0006','2022-10-17',50,69.50,3,1),(7,6,8,'P0007','2022-10-17',30,132.30,4,0),(8,7,7,'P0008','2022-10-19',0,235.00,3,1),(9,8,9,'P0009','2022-10-22',0,29.00,4,0),(10,9,12,'P0010','2022-10-22',50,69.50,1,1),(11,9,6,'P0011','2022-10-23',0,149.00,2,1),(12,2,13,'P0012','2022-10-24',40,227.40,1,1),(13,5,12,'P0013','2022-10-25',50,69.50,4,0),(14,9,3,'P0014','2022-10-26',15,58.65,3,1),(15,8,12,'P0015','2022-10-26',0,139.00,4,0);
/*!40000 ALTER TABLE `pasutijums` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2022-10-28 12:05:28
