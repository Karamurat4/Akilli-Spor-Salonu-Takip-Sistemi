CREATE DATABASE  IF NOT EXISTS `akillisporsalonu` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `akillisporsalonu`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: akillisporsalonu
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `antrenmanprogramlari`
--

DROP TABLE IF EXISTS `antrenmanprogramlari`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `antrenmanprogramlari` (
  `ProgramID` int NOT NULL AUTO_INCREMENT,
  `UyeID` int NOT NULL,
  `AntrenorID` int NOT NULL,
  `ProgramAdi` varchar(100) NOT NULL,
  `OlusturmaTarihi` date NOT NULL,
  `Aciklama` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`ProgramID`),
  KEY `UyeID` (`UyeID`),
  KEY `AntrenorID` (`AntrenorID`),
  CONSTRAINT `antrenmanprogramlari_ibfk_1` FOREIGN KEY (`UyeID`) REFERENCES `uyeler` (`UyeID`),
  CONSTRAINT `antrenmanprogramlari_ibfk_2` FOREIGN KEY (`AntrenorID`) REFERENCES `antrenorler` (`AntrenorID`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `antrenmanprogramlari`
--

LOCK TABLES `antrenmanprogramlari` WRITE;
/*!40000 ALTER TABLE `antrenmanprogramlari` DISABLE KEYS */;
INSERT INTO `antrenmanprogramlari` VALUES (1,1,1,'Kas Gelistirme','2026-12-05','Genel kas gelistirme programi'),(2,2,2,'Kilo Verme','2026-12-05','Kardiyo ve yag yakimi'),(3,3,3,'Kondisyon','2026-12-05','Kondisyon gelistirme'),(4,4,4,'Guc Antrenmani','2026-12-05','Guc kazanma programi'),(5,5,5,'Fitness Baslangic','2026-12-05','Baslangic seviyesi'),(6,6,1,'Kas Gelistirme','2026-12-06','Genel kas gelistirme'),(7,7,2,'Kilo Verme','2026-12-06','Kardiyo programi'),(8,8,3,'Kondisyon','2026-12-06','Kondisyon calismasi'),(9,9,4,'Guc Antrenmani','2026-12-06','Guc kazanma'),(10,10,5,'Fitness Baslangic','2026-12-06','Baslangic programi'),(11,11,1,'Kas Gelistirme','2026-12-07','Kas gelistirme'),(12,12,2,'Kilo Verme','2026-12-07','Kardiyo ve yag yakimi'),(13,13,3,'Kondisyon','2026-12-07','Kondisyon gelistirme'),(14,14,4,'Guc Antrenmani','2026-12-07','Guc antrenmani'),(15,15,5,'Fitness Baslangic','2026-12-07','Baslangic seviyesi'),(16,16,1,'Kas Gelistirme','2026-12-08','Kas gelistirme'),(17,17,2,'Kilo Verme','2026-12-08','Kardiyo programi'),(18,18,3,'Kondisyon','2026-12-08','Kondisyon calismasi'),(19,19,4,'Guc Antrenmani','2026-12-08','Guc kazanma'),(20,20,5,'Fitness Baslangic','2026-12-08','Baslangic programi');
/*!40000 ALTER TABLE `antrenmanprogramlari` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `antrenorler`
--

DROP TABLE IF EXISTS `antrenorler`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `antrenorler` (
  `AntrenorID` int NOT NULL AUTO_INCREMENT,
  `Ad` varchar(70) NOT NULL,
  `Soyad` varchar(70) NOT NULL,
  `Telefon` varchar(15) DEFAULT NULL,
  `Eposta` varchar(115) DEFAULT NULL,
  `UzmanlikAlanı` varchar(100) DEFAULT NULL,
  `Maas` int DEFAULT NULL,
  PRIMARY KEY (`AntrenorID`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `antrenorler`
--

LOCK TABLES `antrenorler` WRITE;
/*!40000 ALTER TABLE `antrenorler` DISABLE KEYS */;
INSERT INTO `antrenorler` VALUES (1,'Emre','Yildiz','05551110001','emre@mail.com','Fitness',70000),(2,'Can','Demir','05551110002','can@mail.com','Vucut Gelistirme',80000),(3,'Burak','Kaya','05551110003','burak2@mail.com','Kardiyo',50000),(4,'Mert','Aydin','05551110004','mert2@mail.com','Fitness',70000),(5,'Ali','Celik','05551110005','ali2@mail.com','Pilates',60000);
/*!40000 ALTER TABLE `antrenorler` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `egzersizler`
--

DROP TABLE IF EXISTS `egzersizler`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `egzersizler` (
  `EgzersizID` int NOT NULL AUTO_INCREMENT,
  `EgzersizAdi` varchar(100) NOT NULL,
  `KasGrubu` varchar(70) DEFAULT NULL,
  `ZorlukSeviyesi` varchar(30) DEFAULT NULL,
  `Aciklama` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`EgzersizID`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `egzersizler`
--

LOCK TABLES `egzersizler` WRITE;
/*!40000 ALTER TABLE `egzersizler` DISABLE KEYS */;
INSERT INTO `egzersizler` VALUES (1,'Bench Press','Gogus','Orta','Gogus kaslarini calistirir'),(2,'Squat','Bacak','Orta','Bacak kaslarini calistirir'),(3,'Deadlift','Sirt','Zor','Sirt ve arka bacak kaslarini calistirir'),(4,'Shoulder Press','Omuz','Orta','Omuz kaslarini calistirir'),(5,'Biceps Curl','Kol','Kolay','On kol kaslarini calistirir'),(6,'Triceps Pushdown','Kol','Kolay','Arka kol kaslarini calistirir'),(7,'Lat Pulldown','Sirt','Orta','Sirt kaslarini calistirir'),(8,'Plank','Karın','Kolay','Karın kaslarini guclendirir'),(9,'Leg Press','Bacak','Orta','Bacak kaslarini calistirir'),(10,'Treadmill','Kardiyo','Kolay','Kardiyo calismasi');
/*!40000 ALTER TABLE `egzersizler` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ekipmanbakimlari`
--

DROP TABLE IF EXISTS `ekipmanbakimlari`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ekipmanbakimlari` (
  `BakimID` int NOT NULL AUTO_INCREMENT,
  `EkipmanID` int NOT NULL,
  `BakimTarihi` date NOT NULL,
  `BakimAciklamasi` varchar(200) DEFAULT NULL,
  `Maliyet` int DEFAULT NULL,
  PRIMARY KEY (`BakimID`),
  KEY `EkipmanID` (`EkipmanID`),
  CONSTRAINT `ekipmanbakimlari_ibfk_1` FOREIGN KEY (`EkipmanID`) REFERENCES `ekipmanlar` (`EkipmanID`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ekipmanbakimlari`
--

LOCK TABLES `ekipmanbakimlari` WRITE;
/*!40000 ALTER TABLE `ekipmanbakimlari` DISABLE KEYS */;
INSERT INTO `ekipmanbakimlari` VALUES (1,1,'2026-11-01','Kosubandi motor bakimi',1500),(2,2,'2026-11-05','Dambil kontrolu',300),(3,4,'2026-11-10','Sehpa vida kontrolu',250),(4,5,'2026-11-15','Leg press yaglama',800),(5,9,'2026-11-20','Eliptik bisiklet tamiri',1200);
/*!40000 ALTER TABLE `ekipmanbakimlari` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ekipmanlar`
--

DROP TABLE IF EXISTS `ekipmanlar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ekipmanlar` (
  `EkipmanID` int NOT NULL AUTO_INCREMENT,
  `EkipmanAdi` varchar(100) NOT NULL,
  `Kategori` varchar(70) DEFAULT NULL,
  `AlimTarihi` date DEFAULT NULL,
  `Durum` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`EkipmanID`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ekipmanlar`
--

LOCK TABLES `ekipmanlar` WRITE;
/*!40000 ALTER TABLE `ekipmanlar` DISABLE KEYS */;
INSERT INTO `ekipmanlar` VALUES (1,'Kosubandi','Kardiyo','2025-01-10','Aktif'),(2,'Dambil Seti','Agirlik','2025-02-15','Aktif'),(3,'Barbell','Agirlik','2025-03-20','Aktif'),(4,'Bench Sehpa','Fitness','2025-04-12','Aktif'),(5,'Leg Press Makinesi','Fitness','2025-05-18','Aktif'),(6,'Bisiklet','Kardiyo','2025-06-22','Aktif'),(7,'Cable Machine','Fitness','2025-07-10','Aktif'),(8,'Squat Rack','Agirlik','2025-08-05','Aktif'),(9,'Eliptik Bisiklet','Kardiyo','2025-09-14','Bakimda'),(10,'Mekik Sehpası','Fitness','2025-10-20','Aktif');
/*!40000 ALTER TABLE `ekipmanlar` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `giriskayitlari`
--

DROP TABLE IF EXISTS `giriskayitlari`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `giriskayitlari` (
  `GirisID` int NOT NULL AUTO_INCREMENT,
  `UyeID` int NOT NULL,
  `GirisTarihi` datetime NOT NULL,
  `CikisTarihi` datetime DEFAULT NULL,
  `GirisYontemi` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`GirisID`),
  KEY `UyeID` (`UyeID`),
  CONSTRAINT `giriskayitlari_ibfk_1` FOREIGN KEY (`UyeID`) REFERENCES `uyeler` (`UyeID`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `giriskayitlari`
--

LOCK TABLES `giriskayitlari` WRITE;
/*!40000 ALTER TABLE `giriskayitlari` DISABLE KEYS */;
INSERT INTO `giriskayitlari` VALUES (1,1,'2026-12-10 09:00:00','2026-12-10 10:30:00','QR Kod'),(2,2,'2026-12-10 10:00:00','2026-12-10 11:15:00','QR Kod'),(3,3,'2026-12-10 11:00:00','2026-12-10 12:00:00','QR Kod'),(4,4,'2026-12-10 12:00:00','2026-12-10 13:30:00','QR Kod'),(5,5,'2026-12-10 13:00:00','2026-12-10 14:00:00','QR Kod'),(6,6,'2026-12-10 14:00:00','2026-12-10 15:30:00','QR Kod'),(7,7,'2026-12-10 15:00:00','2026-12-10 16:00:00','QR Kod'),(8,8,'2026-12-10 16:00:00','2026-12-10 17:15:00','QR Kod'),(9,9,'2026-12-10 17:00:00','2026-12-10 18:30:00','QR Kod'),(10,10,'2026-12-10 18:00:00','2026-12-10 19:00:00','QR Kod'),(11,11,'2026-12-11 09:00:00','2026-12-11 10:00:00','QR Kod'),(12,12,'2026-12-11 10:00:00','2026-12-11 11:30:00','QR Kod'),(13,13,'2026-12-11 11:00:00','2026-12-11 12:15:00','QR Kod'),(14,14,'2026-12-11 12:00:00','2026-12-11 13:00:00','QR Kod'),(15,15,'2026-12-11 13:00:00','2026-12-11 14:30:00','QR Kod'),(16,16,'2026-12-11 14:00:00','2026-12-11 15:00:00','QR Kod'),(17,17,'2026-12-11 15:00:00','2026-12-11 16:30:00','QR Kod'),(18,18,'2026-12-11 16:00:00','2026-12-11 17:00:00','QR Kod'),(19,19,'2026-12-11 17:00:00','2026-12-11 18:15:00','QR Kod'),(20,20,'2026-12-11 18:00:00','2026-12-11 19:00:00','QR Kod');
/*!40000 ALTER TABLE `giriskayitlari` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `odemeler`
--

DROP TABLE IF EXISTS `odemeler`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `odemeler` (
  `OdemeID` int NOT NULL AUTO_INCREMENT,
  `UyelikID` int NOT NULL,
  `Tutar` int NOT NULL,
  `OdemeTarihi` date NOT NULL,
  `OdemeYontemi` varchar(50) DEFAULT NULL,
  `OdemeDurumu` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`OdemeID`),
  KEY `UyelikID` (`UyelikID`),
  CONSTRAINT `odemeler_ibfk_1` FOREIGN KEY (`UyelikID`) REFERENCES `uyelikler` (`UyelikID`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `odemeler`
--

LOCK TABLES `odemeler` WRITE;
/*!40000 ALTER TABLE `odemeler` DISABLE KEYS */;
INSERT INTO `odemeler` VALUES (1,1,1000,'2026-12-01','Kredi Karti','Odendi'),(2,2,2700,'2026-12-01','Nakit','Odendi'),(3,3,4800,'2026-12-01','Banka Karti','Odendi'),(4,4,8500,'2026-12-01','Kredi Karti','Odendi'),(5,5,800,'2026-12-01','Nakit','Odendi'),(6,6,1000,'2026-12-02','Banka Karti','Odendi'),(7,7,2700,'2026-12-02','Kredi Karti','Odendi'),(8,8,4800,'2026-12-02','Nakit','Odendi'),(9,9,8500,'2026-12-02','Banka Karti','Odendi'),(10,10,800,'2026-12-02','Kredi Karti','Odendi'),(11,11,1000,'2026-12-03','Nakit','Odendi'),(12,12,2700,'2026-12-03','Banka Karti','Odendi'),(13,13,4800,'2026-12-03','Kredi Karti','Odendi'),(14,14,8500,'2026-12-03','Nakit','Odendi'),(15,15,800,'2026-12-03','Banka Karti','Odendi'),(16,16,1000,'2026-12-04','Kredi Karti','Odendi'),(17,17,2700,'2026-12-04','Nakit','Odendi'),(18,18,4800,'2026-12-04','Banka Karti','Odendi'),(19,19,8500,'2026-12-04','Kredi Karti','Odendi'),(20,20,800,'2026-12-04','Nakit','Odendi');
/*!40000 ALTER TABLE `odemeler` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `programdetaylari`
--

DROP TABLE IF EXISTS `programdetaylari`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `programdetaylari` (
  `ProgramDetayID` int NOT NULL AUTO_INCREMENT,
  `ProgramID` int NOT NULL,
  `EgzersizID` int NOT NULL,
  `SetSayisi` int NOT NULL,
  `TekrarSayisi` int NOT NULL,
  `DinlenmeSuresi` int DEFAULT NULL,
  PRIMARY KEY (`ProgramDetayID`),
  KEY `ProgramID` (`ProgramID`),
  KEY `EgzersizID` (`EgzersizID`),
  CONSTRAINT `programdetaylari_ibfk_1` FOREIGN KEY (`ProgramID`) REFERENCES `antrenmanprogramlari` (`ProgramID`),
  CONSTRAINT `programdetaylari_ibfk_2` FOREIGN KEY (`EgzersizID`) REFERENCES `egzersizler` (`EgzersizID`)
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `programdetaylari`
--

LOCK TABLES `programdetaylari` WRITE;
/*!40000 ALTER TABLE `programdetaylari` DISABLE KEYS */;
INSERT INTO `programdetaylari` VALUES (1,1,1,3,12,60),(2,1,2,3,12,60),(3,2,8,3,30,45),(4,2,10,3,15,30),(5,3,3,3,10,90),(6,3,7,3,12,60),(7,4,4,3,12,60),(8,4,5,3,12,45),(9,5,1,2,10,60),(10,5,8,2,20,45),(11,6,2,3,12,60),(12,6,9,3,12,60),(13,7,8,3,30,45),(14,7,10,3,15,30),(15,8,3,3,10,90),(16,8,7,3,12,60),(17,9,4,3,12,60),(18,9,6,3,12,45),(19,10,1,2,10,60),(20,10,8,2,20,45),(21,11,2,3,12,60),(22,11,9,3,12,60),(23,12,8,3,30,45),(24,12,10,3,15,30),(25,13,3,3,10,90),(26,13,7,3,12,60),(27,14,4,3,12,60),(28,14,5,3,12,45),(29,15,1,2,10,60),(30,15,8,2,20,45),(31,16,2,3,12,60),(32,16,9,3,12,60),(33,17,8,3,30,45),(34,17,10,3,15,30),(35,18,3,3,10,90),(36,18,7,3,12,60),(37,19,4,3,12,60),(38,19,6,3,12,45),(39,20,1,2,10,60),(40,20,8,2,20,45);
/*!40000 ALTER TABLE `programdetaylari` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `qrkodlar`
--

DROP TABLE IF EXISTS `qrkodlar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `qrkodlar` (
  `QRKodID` int NOT NULL AUTO_INCREMENT,
  `UyeID` int NOT NULL,
  `QRKodDegeri` varchar(150) NOT NULL,
  `OlusturmaTarihi` date NOT NULL,
  `Durum` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`QRKodID`),
  KEY `UyeID` (`UyeID`),
  CONSTRAINT `qrkodlar_ibfk_1` FOREIGN KEY (`UyeID`) REFERENCES `uyeler` (`UyeID`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `qrkodlar`
--

LOCK TABLES `qrkodlar` WRITE;
/*!40000 ALTER TABLE `qrkodlar` DISABLE KEYS */;
INSERT INTO `qrkodlar` VALUES (1,1,'QR-UYE-001','2026-12-01','Aktif'),(2,2,'QR-UYE-002','2026-12-01','Aktif'),(3,3,'QR-UYE-003','2026-12-01','Aktif'),(4,4,'QR-UYE-004','2026-12-01','Aktif'),(5,5,'QR-UYE-005','2026-12-01','Aktif'),(6,6,'QR-UYE-006','2026-12-01','Aktif'),(7,7,'QR-UYE-007','2026-12-01','Aktif'),(8,8,'QR-UYE-008','2026-12-01','Aktif'),(9,9,'QR-UYE-009','2026-12-01','Aktif'),(10,10,'QR-UYE-010','2026-12-01','Aktif'),(11,11,'QR-UYE-011','2026-12-01','Aktif'),(12,12,'QR-UYE-012','2026-12-01','Aktif'),(13,13,'QR-UYE-013','2026-12-01','Aktif'),(14,14,'QR-UYE-014','2026-12-01','Aktif'),(15,15,'QR-UYE-015','2026-12-01','Aktif'),(16,16,'QR-UYE-016','2026-12-01','Aktif'),(17,17,'QR-UYE-017','2026-12-01','Aktif'),(18,18,'QR-UYE-018','2026-12-01','Aktif'),(19,19,'QR-UYE-019','2026-12-01','Aktif'),(20,20,'QR-UYE-020','2026-12-01','Aktif');
/*!40000 ALTER TABLE `qrkodlar` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `uyeler`
--

DROP TABLE IF EXISTS `uyeler`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `uyeler` (
  `UyeID` int NOT NULL AUTO_INCREMENT,
  `Ad` varchar(70) NOT NULL,
  `Soyad` varchar(70) NOT NULL,
  `Telefon` varchar(15) DEFAULT NULL,
  `Eposta` varchar(115) DEFAULT NULL,
  `DogumTarihi` date DEFAULT NULL,
  `KayitTarihi` date NOT NULL,
  PRIMARY KEY (`UyeID`)
) ENGINE=InnoDB AUTO_INCREMENT=24 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `uyeler`
--

LOCK TABLES `uyeler` WRITE;
/*!40000 ALTER TABLE `uyeler` DISABLE KEYS */;
INSERT INTO `uyeler` VALUES (1,'Ahmet','Yılmaz','05000000001','ahmet@mail.com','1998-08-20','2026-12-01'),(2,'Mehmet','Demir','5392467783','mehmet@mail.com','2001-11-10','2026-12-01'),(3,'Ayşe','Gül','5380422955','ayşe@mail.com','1999-06-18','2026-12-01'),(4,'Kıvanc','Kaya','5973563533','kıvanc@mail.com','2002-03-15','2026-12-01'),(5,'Murat','Karaaslan','5485903846','murat@mail.com','2003-09-22','2026-12-01'),(6,'Akgün','Taşkın','5324368954','akgün@mail.com','2008-12-27','2026-12-01'),(7,'Yaman','Koper','5428204569','yaman@mail.com','1997-02-14','2026-12-01'),(8,'Sumeyye','Aydoğan','5796673322','sumeyye@mail.com','2004-07-09','2026-12-01'),(9,'İsmail','Türüt','5783947604','ismail@mail.com','2000-10-25','2026-12-01'),(10,'Mesut','Dan','5034778462','mesut@mail.com','1996-04-17','2026-12-01'),(11,'Dahan','Akdemir','5584946345','dahan@mail.com','2005-01-23','2026-12-01'),(12,'Yamaç','Kocavalı','5846633284','yamaç@mail.com','1999-12-06','2026-12-01'),(13,'Ali','Şentürk','5862345829','ali@mail.com','2001-07-14','2026-12-01'),(14,'Haydar','Savaş','5635493052','haydar@mail.com','2003-11-29','2026-12-01'),(15,'Paşa','Özdemir','5365788928','paşa@mail.com','2000-05-12','2026-12-01'),(16,'Halil','Yıldırım','5365738329','halil@mail.com',NULL,'2026-12-01'),(17,'İbrahim','Akdoğan','5789435663','ibrahim@mail.com',NULL,'2026-12-01'),(18,'Mert','Kipi','5467036430','mert@mail.com',NULL,'2026-12-01'),(19,'Burak','Günay','5748390487','burak@mail.com',NULL,'2026-12-01'),(20,'Arda','Kap','5103894535','arda@mail.com',NULL,'2026-12-01');
/*!40000 ALTER TABLE `uyeler` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `uyelikler`
--

DROP TABLE IF EXISTS `uyelikler`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `uyelikler` (
  `UyelikID` int NOT NULL AUTO_INCREMENT,
  `UyeID` int NOT NULL,
  `PaketID` int NOT NULL,
  `BaslangicTarihi` date NOT NULL,
  `BitisTarihi` date NOT NULL,
  `Durum` varchar(30) NOT NULL,
  PRIMARY KEY (`UyelikID`),
  KEY `UyeID` (`UyeID`),
  KEY `PaketID` (`PaketID`),
  CONSTRAINT `uyelikler_ibfk_1` FOREIGN KEY (`UyeID`) REFERENCES `uyeler` (`UyeID`),
  CONSTRAINT `uyelikler_ibfk_2` FOREIGN KEY (`PaketID`) REFERENCES `uyelikpaketleri` (`PaketID`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `uyelikler`
--

LOCK TABLES `uyelikler` WRITE;
/*!40000 ALTER TABLE `uyelikler` DISABLE KEYS */;
INSERT INTO `uyelikler` VALUES (1,1,1,'2026-12-01','2026-12-31','Aktif'),(2,2,2,'2026-12-01','2027-02-28','Aktif'),(3,3,3,'2026-12-01','2027-05-31','Aktif'),(4,4,4,'2026-12-01','2027-11-30','Aktif'),(5,5,5,'2026-12-01','2026-12-31','Aktif'),(6,6,1,'2026-12-02','2027-01-01','Aktif'),(7,7,2,'2026-12-02','2027-03-01','Aktif'),(8,8,3,'2026-12-02','2027-06-01','Aktif'),(9,9,4,'2026-12-02','2027-12-01','Aktif'),(10,10,5,'2026-12-02','2027-01-01','Aktif'),(11,11,1,'2026-12-03','2027-01-02','Aktif'),(12,12,2,'2026-12-03','2027-03-02','Aktif'),(13,13,3,'2026-12-03','2027-06-02','Aktif'),(14,14,4,'2026-12-03','2027-12-02','Aktif'),(15,15,5,'2026-12-03','2027-01-02','Aktif'),(16,16,1,'2026-12-04','2027-01-03','Aktif'),(17,17,2,'2026-12-04','2027-03-04','Aktif'),(18,18,3,'2026-12-04','2027-06-04','Aktif'),(19,19,4,'2026-12-04','2027-12-04','Aktif'),(20,20,5,'2026-12-04','2027-01-04','Aktif');
/*!40000 ALTER TABLE `uyelikler` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `uyelikpaketleri`
--

DROP TABLE IF EXISTS `uyelikpaketleri`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `uyelikpaketleri` (
  `PaketID` int NOT NULL AUTO_INCREMENT,
  `PaketAdi` varchar(50) NOT NULL,
  `SureAy` int NOT NULL,
  `Fiyat` int NOT NULL,
  `Aciklama` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`PaketID`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `uyelikpaketleri`
--

LOCK TABLES `uyelikpaketleri` WRITE;
/*!40000 ALTER TABLE `uyelikpaketleri` DISABLE KEYS */;
INSERT INTO `uyelikpaketleri` VALUES (1,'Aylik',1,1000,'1 aylik uyelik'),(2,'3 Aylik',3,2700,'3 aylik uyelik'),(3,'6 Aylik',6,4800,'6 aylik uyelik'),(4,'Yillik',12,8500,'12 aylik uyelik'),(5,'Ogrenci',1,800,'Ogrencilere ozel paket');
/*!40000 ALTER TABLE `uyelikpaketleri` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-13 18:03:04
