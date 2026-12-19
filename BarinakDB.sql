CREATE DATABASE  IF NOT EXISTS `barinakdb` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `barinakdb`;
-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: barinakdb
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
-- Table structure for table `bakim_kayitlari`
--

DROP TABLE IF EXISTS `bakim_kayitlari`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `bakim_kayitlari` (
  `bakim_ID` int NOT NULL AUTO_INCREMENT,
  `hayvan_ID` int DEFAULT NULL,
  `personel_ID` int DEFAULT NULL,
  `bakim_turu` varchar(50) DEFAULT NULL,
  `bakim_tarihi` date DEFAULT NULL,
  `aciklama` varchar(200) DEFAULT NULL,
  `ucret` decimal(8,2) DEFAULT NULL,
  PRIMARY KEY (`bakim_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bakim_kayitlari`
--

LOCK TABLES `bakim_kayitlari` WRITE;
/*!40000 ALTER TABLE `bakim_kayitlari` DISABLE KEYS */;
INSERT INTO `bakim_kayitlari` VALUES (1,4,1,'Muayene','2025-05-03','Genel sağlık kontrolü yapıldı',450.00),(2,12,3,'Tedavi','2025-05-06','Veteriner kontrolü ve ilaç uygulaması',780.50),(3,9,2,'Beslenme kontrolü','2025-05-09','Beslenme düzeni gözlemlendi',120.00),(4,16,1,'Aşı','2025-05-13','Gerekli aşıları yapıldı',350.00),(5,7,5,'Tüy bakımı','2025-05-16','Tüyleri tarandı ve bakımı yapıldı',180.00),(6,14,4,'Yara bakımı','2025-05-19','Yara temizlenip pansuman yapıldı',260.00);
/*!40000 ALTER TABLE `bakim_kayitlari` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hayvanlar`
--

DROP TABLE IF EXISTS `hayvanlar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `hayvanlar` (
  `hayvan_ID` int NOT NULL AUTO_INCREMENT,
  `hayvan_adi` varchar(200) DEFAULT NULL,
  `tur` varchar(30) DEFAULT NULL,
  `cins` varchar(50) DEFAULT NULL,
  `yas` int DEFAULT NULL,
  `cinsiyet` varchar(10) DEFAULT NULL,
  `renk` varchar(30) DEFAULT NULL,
  `gelis_tarihi` date DEFAULT NULL,
  `durum` varchar(30) DEFAULT NULL,
  PRIMARY KEY (`hayvan_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hayvanlar`
--

LOCK TABLES `hayvanlar` WRITE;
/*!40000 ALTER TABLE `hayvanlar` DISABLE KEYS */;
INSERT INTO `hayvanlar` VALUES (1,'Pamuk','Kedi','Tekir',2,'Dişi','Gri-beyaz','2025-01-12','Sahiplendirildi'),(2,'Karabas','Köpek','Golden Retriever',4,'Erkek','Altın sarısı','2024-11-03','Sahiplendirildi'),(3,'Misket','Kedi','Van Kedisi',1,'Dişi','Beyaz','2025-02-20','Sahiplendirilebilir'),(4,'Duman','Köpek','Kangal',3,'Erkek','Gri','2024-09-15','Tedavi görüyor'),(5,'Boncuk','Kedi','British Shorthair',5,'Dişi','Mavi-gri','2024-12-08','Sahiplendirildi'),(6,'Fındık','Tavşan','Hollanda Lop',1,'Erkek','Kahverengi-beyaz','2025-03-11','Sahiplendirildi'),(7,'Luna','Köpek','Beagle',2,'Dişi','Üç renkli','2025-01-27','Sahiplendirildi'),(8,'Çakıl','Kedi','Sarman',3,'Erkek','Turuncu','2024-10-19','Sahiplendirildi'),(9,'Zeytin','Köpek','Border Collie',1,'Dişi','Siyah-beyaz','2025-04-02','Karantinada'),(10,'Pati','Kedi','Ankara Kedisi',4,'Erkek','Beyaz','2024-08-24','Sahiplendirilebilir'),(11,'Maviş','Muhabbet kuşu','Avustralya',2,'Dişi','Mavi-sarı','2025-02-05','Sahiplendirildi'),(12,'Tarçın','Köpek','Cocker Spaniel',6,'Erkek','Kahverengi','2024-07-13','Tedavi görüyor'),(13,'Minnoş','Kedi','British Shorthair',2,'Dişi','Krem','2025-03-22','Sahiplendirildi'),(14,'Şanslı','Köpek','Melez',5,'Erkek','Siyah','2024-06-30','Sahiplendirildi'),(15,'Pofuduk','Hamster','Suriye Hamsterı',1,'Erkek','Altın sarısı','2025-04-16','Sahiplendirildi'),(16,'Ateş','Kedi','Sarman',3,'Erkek','Turuncu-beyaz','2024-12-29','Karantinada'),(17,'Bonnie','Köpek','Labrador Retriever',2,'Dişi','Siyah','2025-01-05','Sahiplendirildi'),(18,'Köpük','Tavşan','Aslanbaş',2,'Dişi','Beyaz-krem','2024-11-21','Sahiplendirildi'),(19,'Paşa','Kedi','Maine Coon',4,'Erkek','Kahverengi çizgili','2024-09-07','Sahiplendirildi'),(20,'Fıstık','Köpek','Pomeranian',1,'Dişi','Turuncu-krem','2025-04-25','Sahiplendirildi');
/*!40000 ALTER TABLE `hayvanlar` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `personeller`
--

DROP TABLE IF EXISTS `personeller`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `personeller` (
  `personel_ID` int NOT NULL AUTO_INCREMENT,
  `ad` varchar(50) DEFAULT NULL,
  `soyad` varchar(50) DEFAULT NULL,
  `gorev` varchar(50) DEFAULT NULL,
  `telefon` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`personel_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `personeller`
--

LOCK TABLES `personeller` WRITE;
/*!40000 ALTER TABLE `personeller` DISABLE KEYS */;
INSERT INTO `personeller` VALUES (1,'Deniz','Aksoy','Veteriner','05301112233'),(2,'Mert','Yıldız','Hayvan Bakıcısı','05302223344'),(3,'Ece','Kara','Veteriner Teknikeri','05303334455'),(4,'Berk','Aydın','Barınak Görevlisi','05304445566'),(5,'Duru','Şen','Hayvan Bakıcısı','05305556677'),(6,'Arda','Koç','Gönüllü Koordinatörü','05306667788');
/*!40000 ALTER TABLE `personeller` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sahiplendirme`
--

DROP TABLE IF EXISTS `sahiplendirme`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sahiplendirme` (
  `sahiplendirme_ID` int NOT NULL AUTO_INCREMENT,
  `hayvan_ID` int DEFAULT NULL,
  `kisi_ID` int DEFAULT NULL,
  `tarih` date DEFAULT NULL,
  PRIMARY KEY (`sahiplendirme_ID`),
  KEY `hayvan_ID` (`hayvan_ID`),
  KEY `kisi_ID` (`kisi_ID`),
  CONSTRAINT `sahiplendirme_ibfk_1` FOREIGN KEY (`hayvan_ID`) REFERENCES `hayvanlar` (`hayvan_ID`),
  CONSTRAINT `sahiplendirme_ibfk_2` FOREIGN KEY (`kisi_ID`) REFERENCES `sahiplenenler` (`kisi_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sahiplendirme`
--

LOCK TABLES `sahiplendirme` WRITE;
/*!40000 ALTER TABLE `sahiplendirme` DISABLE KEYS */;
INSERT INTO `sahiplendirme` VALUES (1,8,1,'2025-05-10'),(2,2,2,'2025-05-12'),(3,13,3,'2025-05-15'),(4,6,4,'2025-05-18'),(5,19,5,'2025-05-20'),(6,11,6,'2025-05-23'),(7,1,7,'2025-05-25'),(8,17,8,'2025-05-28'),(9,5,9,'2025-06-01'),(10,20,10,'2025-06-04'),(11,15,11,'2025-06-07'),(12,18,12,'2025-06-10');
/*!40000 ALTER TABLE `sahiplendirme` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sahiplenenler`
--

DROP TABLE IF EXISTS `sahiplenenler`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sahiplenenler` (
  `kisi_ID` int NOT NULL AUTO_INCREMENT,
  `ad` varchar(50) DEFAULT NULL,
  `soyad` varchar(50) DEFAULT NULL,
  `telefon` varchar(20) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `adres` varchar(200) DEFAULT NULL,
  PRIMARY KEY (`kisi_ID`)
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sahiplenenler`
--

LOCK TABLES `sahiplenenler` WRITE;
/*!40000 ALTER TABLE `sahiplenenler` DISABLE KEYS */;
INSERT INTO `sahiplenenler` VALUES (1,'Ayşe','Yılmaz','05321234567','ayse.yilmaz@example.com','Kadıköy, İstanbul'),(2,'Mehmet','Demir','05331234568','mehmet.demir@example.com','Çankaya, Ankara'),(3,'Zeynep','Kaya','05441234569','zeynep.kaya@example.com','Konak, İzmir'),(4,'Emir','Şahin','05551234560','emir.sahin@example.com','Nilüfer, Bursa'),(5,'Elif','Çelik','05361234561','elif.celik@example.com','Muratpaşa, Antalya'),(6,'Kerem','Aydın','05461234562','kerem.aydin@example.com','Tepebaşı, Eskişehir'),(7,'Defne','Arslan','05561234563','defne.arslan@example.com','Atakum, Samsun'),(8,'Ege','Doğan','05371234564','ege.dogan@example.com','Ortahisar, Trabzon'),(9,'Merve','Koç','05471234565','merve.koc@example.com','Talas, Kayseri'),(10,'Bora','Öztürk','05571234566','bora.ozturk@example.com','Şahinbey, Gaziantep'),(11,'Selin','Kurt','05381234567','selin.kurt@example.com','Odunpazarı, Eskişehir'),(12,'Can','Özdemir','05481234568','can.ozdemir@example.com','Karşıyaka, İzmir');
/*!40000 ALTER TABLE `sahiplenenler` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-19 20:59:07
