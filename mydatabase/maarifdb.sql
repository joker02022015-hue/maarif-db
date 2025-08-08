CREATE DATABASE  IF NOT EXISTS `maarifdb` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `maarifdb`;
-- MySQL dump 10.13  Distrib 8.0.43, for Win64 (x86_64)
--
-- Host: localhost    Database: maarifdb
-- ------------------------------------------------------
-- Server version	8.0.43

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
-- Table structure for table `employees`
--

DROP TABLE IF EXISTS `employees`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employees` (
  `id` int NOT NULL AUTO_INCREMENT,
  `user_id` int DEFAULT NULL,
  `employee_number` varchar(50) COLLATE utf8mb4_unicode_ci NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `arabic_name` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `national_id` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `specialization` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `job_title` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `category` enum('teacher','admin','staff') COLLATE utf8mb4_unicode_ci NOT NULL,
  `branch` varchar(100) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `user_id` (`user_id`),
  CONSTRAINT `employees_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=202 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employees`
--

LOCK TABLES `employees` WRITE;
/*!40000 ALTER TABLE `employees` DISABLE KEYS */;
INSERT INTO `employees` VALUES (1,NULL,'26194','Khaled Saleh Abdou','','','','','','English Language Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:11'),(2,NULL,'26301','Wael Attyah Ayoub','','','','','','Mathematics Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:11'),(3,NULL,'26433','Naif Maqbul Alharthi','','','','','','Social Science Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:11'),(4,NULL,'18774','Abdelrahman Mohamed   Elbelihy','','','','','','Mathematics Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:11'),(5,NULL,'22346','Amir Mohamed   Mohamed','','','','','','Mathematics Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:11'),(6,NULL,'23311','Moustafa Mohamed Elfadly Elsheikh','','','','','','English Language Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:11'),(7,NULL,'25268','Faisal Nasser Alamri','','','','','','Islamic Education Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:11'),(8,NULL,'23736','Ashraf Aly Abdelwahab Ibrahim','','','','','','Science Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:11'),(9,NULL,'24395','Abdulelah Yousef Ibrahim Aldhafar','','','','','','Social Science Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:11'),(10,NULL,'24425','Mansour Majed Abdulaziz Althafar','','','','','','Physical Education Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:11'),(11,NULL,'25558','Mohamed Fathi Nassar','','','','','','Arabic Language Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:11'),(12,NULL,'25676','Ahmed Mubarak Mansour','','','','','','Science Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:11'),(13,NULL,'25987','Albara Khaled Alkhamis','','','','','','Islamic Education Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:11'),(14,NULL,'26211','Tarek Hassane Abdelrahman','','','','','','Computer Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:11'),(15,NULL,'17369','Nasr Elazab Mohamed Khattab','','','','','','Physical Education Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:11'),(16,NULL,'26390','Moenes Abdeldayan Alsaeidy','','','','','','Arabic Language Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:11'),(17,NULL,'27114','Mohamed Ahmed Helal','','','','','','Mathematics Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:11'),(18,NULL,'16658','Sayed Abdelmawgod Ibrahim Askalani','','','','','','Lower elementary supervisor','teacher','Noor Alislam School','','2025-08-05 20:20:11'),(19,NULL,'16763','Mohammed Abdulaal Abdullah Abdulraziq','','','','','','Humanitarian Science Supervisor','teacher','Noor Alislam School','','2025-08-05 20:20:11'),(20,NULL,'23761','Asham Abdulraouf Abdullah Gewida','','','','','','Mathematic Supervisor','teacher','Noor Alislam School','','2025-08-05 20:20:12'),(21,NULL,'16662','Mohamed Moustafa Ezzat Elshimi','','','','','','Homeroom Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:12'),(22,NULL,'16664','Abdelhamid Fathy Mohamed Ibrahim Asil','','','','','','Homeroom Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:12'),(23,NULL,'16677','Mohamed Shalabi Mohamed Shalabi','','','','','','Homeroom Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:12'),(24,NULL,'16697','Ahmed Mahmoud Mohamed Abdellatif','','','','','','English Language Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:12'),(25,NULL,'16704','Hafez Moustafa Farag Hussein','','','','','','Homeroom Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:12'),(26,NULL,'16755','Ahmed Aly Mahmoud Darwish','','','','','','Mathematics Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:12'),(27,NULL,'16760','Hassan Abdulfattah Mohamed Hassan','','','','','','Mathematics Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:12'),(28,NULL,'17753','Mostafa Mohamed Hefny Mohamed','','','','','','Social Science Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:12'),(29,NULL,'17963','Ahmed Mohamed Embaby Khattab','','','','','','English Language Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:12'),(30,NULL,'18722','Saad Eid Taha Elashmawy','','','','','','Mathematics Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:12'),(31,NULL,'18760','Mohamed Saad Ibrahim Abouelenin','','','','','','Homeroom Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:12'),(32,NULL,'20598','Momtaz Elsayed Eisawy Kamh','','','','','','Arts Education Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:12'),(33,NULL,'20847','Wael Issa Mossa Kamel','','','','','','Arabic Language Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:12'),(34,NULL,'21429','Ahmed Hamada Magd Khalil','','','','','','Computer Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:12'),(35,NULL,'23318','Mohamed Omar Elnagdy Eltaher','','','','','','English Language Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:12'),(36,NULL,'23319','Ahmed Shehata Mohammed Hussein','','','','','','English Language Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:12'),(37,NULL,'23324','Mohammed Fawzy Kmaledin Ali','','','','','','Arabic Language Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:12'),(38,NULL,'24000','Omar Faisal Mohammed Almubrad','','','','','','Islamic Education Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:12'),(39,NULL,'24413','Moath Abdullah   Almutair','','','','','','Physical Education Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:12'),(40,NULL,'24416','Mohammed Abdullah Ali Alqarni','','','','','','Mathematics Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:12'),(41,NULL,'24493','Mishaal Othman Saleh Alabdulhai','','','','','','Science Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:12'),(42,NULL,'25475','Mohammed Mohammed Khafagi','','','','','','English Language Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:12'),(43,NULL,'25499','Essam Abdelahahmid Hemaid','','','','','','Science Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:12'),(44,NULL,'25556','Haitham Rahmtalla Ahmed','','','','','','Biology Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:12'),(45,NULL,'26374','Hatem Muhammed Salama','','','','','','English Language Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:12'),(46,NULL,'26379','Ashraf Hossny El Zaniny','','','','','','Homeroom Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:12'),(47,NULL,'26392','Hesham Abdullah Alrasheed','','','','','','Physical Education Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:12'),(48,NULL,'26979','Hossameldin Sabry Abouelyazid','','','','','','Mathematics Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:12'),(49,NULL,'24839','Hassan Ahmed Sabi','','','','','','Arts Education Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:12'),(50,NULL,'26806','Yazeed Abdulaziz Alriziahan','','','','','','Islamic Education Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:12'),(51,NULL,'22765','Deyaaldin Sobhy Abdelhamid Abdelkawy','','','','','','Science Supervisor','teacher','Noor Alislam School','','2025-08-05 20:20:12'),(52,NULL,'22061','Mohamed Elsayed Abdelrazek Ali','','','','','','HOD - Computer','teacher','Noor Alislam School','','2025-08-05 20:20:12'),(53,NULL,'23325','Abdelatif Hassan Gad','','','','','','English Language Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:12'),(54,NULL,'111111111','ظبداننç جهêن','','','','','','Arabic Language Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:12'),(55,NULL,'16725','Ahmed Abdelkhalk   Elbalkemy','','','','','','Physics Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:12'),(56,NULL,'16729','Hassn Abdelsalam Hassan Ibrahim','','','','','','Mathematics Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:12'),(57,NULL,'16762','Abdelfattah Mohamed Noureldin Elbalat','','','','','','English Language Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:12'),(58,NULL,'17922','Ahmed Abdelhamid Teleb Sayed','','','','','','Arabic Language Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:12'),(59,NULL,'18775','Ashraf Sayyed Ali Mabrouk','','','','','','Mathematics Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:12'),(60,NULL,'19722','Walid Mohiey Elsayed Hantash','','','','','','English Language Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:12'),(61,NULL,'20675','Rashed Rashed Rezk Elkammash','','','','','','Arabic Language Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:12'),(62,NULL,'22348','Osama Samy Yousef Alagawy','','','','','','Chemistry Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:12'),(63,NULL,'22411','Ahmed Ezzat Mohamed Affefi','','','','','','Physics Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:12'),(64,NULL,'22905','Naser Gamal Ahmed Abdelaal','','','','','','Mathematics Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:12'),(65,NULL,'23036','Mustafa Alamine Mohamed Babkeer','','','','','','Biology Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:12'),(66,NULL,'23674','Mohammed Abdulaziz Abdullah Alismail','','','','','','Islamic Education Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:12'),(67,NULL,'23790','Ayman Ibrahim Metwalli Ali','','','','','','Chemistry Teacher','teacher','Noor Alislam School','','2025-08-05 20:20:12'),(68,NULL,'23035','Farahat Saad Ibrahim Hassan','','','','','','Mathematics Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:12'),(69,NULL,'23317','Hassan Fathy Allam','','','','','','English Language Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:12'),(70,NULL,'24394','Yousef Abdullatif Yousef Alhumaidan','','','','','','Islamic Education Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:12'),(71,NULL,'24498','Ahmed Mohamed Ibrahim Elmansoury','','','','','','Biology Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:12'),(72,NULL,'24742','Esmeil Khalefha Al Semaeil','','','','','','Islamic Education Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:12'),(73,NULL,'24828','Nawaf Mohammed Alasmari','','','','','','Social Science Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:12'),(74,NULL,'25259','Mohammed Jafar Aljasim','','','','','','Physical Education Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:12'),(75,NULL,'25393','Yasser Hassan Ahmed','','','','','','English Language Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:12'),(76,NULL,'26209','Sameh Mahmoud Azmy Alshami','','','','','','Chemistry Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:12'),(77,NULL,'16953','Ahmed Mohamed   Elsayed','','','','','','Homeroom Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:12'),(78,NULL,'17656','Mohamed Mahmoud Ibrahim Saad','','','','','','Arabic Language Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:12'),(79,NULL,'18560','Mohamed Hamed Abdelgawwad Awad','','','','','','Homeroom Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:12'),(80,NULL,'19728','Salama Abdelgalil Salama Abdelgalil','','','','','','English Language Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:12'),(81,NULL,'20676','Mohamed Mohamed Youness Elshamy','','','','','','Homeroom Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:12'),(82,NULL,'21418','Osama Bedir Ibrahim Balais','','','','','','English Language Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:12'),(83,NULL,'21426','Sherif Abdelrahim Mohamed Elashri','','','','','','English Language Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:12'),(84,NULL,'23005','Mohamed Elsayed Ahmed Selim','','','','','','Mathematics Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:12'),(85,NULL,'23316','Ahmed Mohamed Elsayed Mohamed','','','','','','Arts Education Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:12'),(86,NULL,'23573','Mansour Abdullah Mohammed Al Omair','','','','','','Islamic Education Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:12'),(87,NULL,'23582','Abdullah Abdulrahman Fahad Al Obaid','','','','','','Islamic Education Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:12'),(88,NULL,'23714','Medhat Ibrahim Ahmed Saleh','','','','','','Arabic Language Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:12'),(89,NULL,'23800','Mohamed Abbas Mohamed Youssef','','','','','','English Language Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:12'),(90,NULL,'24024','Ashraf Ahmed Mohamed Soliman','','','','','','Mathematics Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:12'),(91,NULL,'24218','Karim Shalabi Mohamed Shalabi','','','','','','Homeroom Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:12'),(92,NULL,'24219','Mohamed Atef Mohamed Abdelsamad','','','','','','English Language Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:12'),(93,NULL,'24393','Abdullah Ahmed Abdullah Alghamdi','','','','','','Islamic Education Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:12'),(94,NULL,'25358','Hassan Mamdouh Hassan','','','','','','English Language Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:12'),(95,NULL,'25381','Saber Abdelfattah Bder','','','','','','Homeroom Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:12'),(96,NULL,'25491','Ibrahim Gouda Hussin','','','','','','Mathematics Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:12'),(97,NULL,'25498','Mahmoud Essameldin Abdelaal','','','','','','Science Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:12'),(98,NULL,'25806','Mohamed Ragab Homos','','','','','','Computer Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:12'),(99,NULL,'25934','Mahmoud Fadl Ramadan','','','','','','Computer Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:12'),(100,NULL,'26210','Omran Issa Kuteish','','','','','','English Language Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:12'),(101,NULL,'26233','Ahmed Alshahat Muhammad','','','','','','Mathematics Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:12'),(102,NULL,'26238','Abouobida Loutfi Elsayed','','','','','','English Language Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:13'),(103,NULL,'26376','Rasoul Mahrous Mousa','','','','','','Arabic Language Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:13'),(104,NULL,'26383','Abdulaziz Ghazi Alsuhaymi','','','','','','Islamic Education Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:13'),(105,NULL,'26384','Sultan Salem Alsaeed','','','','','','Islamic Education Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:13'),(106,NULL,'26431','Mohammed Ali Al Mubarak','','','','','','Physical Education Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:13'),(107,NULL,'26670','Abdelrahman Mostafa Ahmed','','','','','','Mathematics Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:13'),(108,NULL,'26812','Ibrahim Abdullah Alrajeh','','','','','','Science Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:13'),(109,NULL,'27208','Hany Ahmed Amisa','','','','','','Homeroom Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:13'),(110,NULL,'111111112','çاوê ابراçêه انسهاحê','','','','','','Mathematics Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:13'),(111,NULL,'10421','Abdelrahman Osman Mahdy Hassan','','','','','','Mathematics Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:13'),(112,NULL,'20074','Ahmed Ismiel Ali Abdelrazek','','','','','','Science Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:13'),(113,NULL,'23624','Ali Ihsan Ali Almzain','','','','','','Islamic Education Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:13'),(114,NULL,'21603','Walid Abdelfattah Elsayed Mohamed','','','','','','Arabic Language Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:13'),(115,NULL,'22345','Nader Ragab   Mohamed','','','','','','Mathematics Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:13'),(116,NULL,'23504','Ahmed Abdelaal Ahmed Hassan','','','','','','English Language Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:13'),(117,NULL,'26303','Mohammed Yousef Alaradi','','','','','','Islamic Education Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:13'),(118,NULL,'26497','Redha Nassar Al Mousa','','','','','','Arts Education Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:13'),(119,NULL,'25126','Gamal Ahmed Khalil','','','','','','Science Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:13'),(120,NULL,'25395','Tamer Elsaid Ibrahim','','','','','','English Language Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:13'),(121,NULL,'25642','Osama Abdelghany Soltan','','','','','','Science Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:13'),(122,NULL,'26300','Mohamed Rajab Abdulbari','','','','','','Arabic Language Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:13'),(123,NULL,'111111113','حاته هحهد أحهد','','','','','','Arabic Language Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:13'),(124,NULL,'23651','Mujahid Hassan Mefrah Alamri','','','','','','Islamic Education Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:13'),(125,NULL,'27033','Gomaa Nazih Elkorma','','','','','','Mathematics Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:13'),(126,NULL,'23747','Magdy Mohamed Abdelrazek Hassan','','','','','','Mathematic Supervisor','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:13'),(127,NULL,'16656','Amr Fathy Omara Ali','','','','','','English Language Supervisor','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:13'),(128,NULL,'26401','Khaled Jamal Qarni Ahmed','','','','','','Mathematics Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:13'),(129,NULL,'10408','Samir Saad Eltantawy Mohamed Abdallah','','','','','','Arabic Language Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:13'),(130,NULL,'10426','Mohamad Faeez   Alnachef','','','','','','Mathematics Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:13'),(131,NULL,'10444','Abdelmoatty Mohamad Abdelreheim Ahmed','','','','','','Biology Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:13'),(132,NULL,'14722','Mohamed Ibrahim Kamel Atta','','','','','','Mathematics Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:13'),(133,NULL,'15707','Oussama Soubhi Mahmoud Mohamed','','','','','','Mathematics Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:13'),(134,NULL,'15708','Hossam Mahmoud Ramadan Ahmed','','','','','','English Language Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:13'),(135,NULL,'16640','Ahmed Yahiya Hashem Ali','','','','','','Physical Education Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:13'),(136,NULL,'19726','Khaled Tawfik Kotb Eldamaty','','','','','','Physics Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:13'),(137,NULL,'20175','Nasser Ibrahim Hassan Elmasry','','','','','','Arabic Language Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:13'),(138,NULL,'20730','Ahmed Mohamed Hassan Mohamed','','','','','','Chemistry Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:13'),(139,NULL,'21517','Gamal Fathy Hammad Mady','','','','','','Physics Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:13'),(140,NULL,'111111114','ظبداننç اندèêش','','','','','','Physical Education Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:13'),(141,NULL,'26474','Zakarya Mohyeldin Abdelrazik','','','','','','Mathematics Teacher','teacher','Manarat Al-Dammam School','','2025-08-05 20:20:13'),(142,NULL,'15057','Refat Abdelgalil Ali Mousa','','','','','','Homeroom Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:13'),(143,NULL,'15633','Ahmad Elsayed Abd Nasr Saleh','','','','','','Science Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:13'),(144,NULL,'17546','Abdualla Abdelrazig   Taha','','','','','','Arabic Language Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:13'),(145,NULL,'19702','Helmi Nabil Elshahat Erfan','','','','','','Physical Education Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:13'),(146,NULL,'22209','Saud Saad Saud Alsaleem','','','','','','Islamic Education Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:13'),(147,NULL,'22378','Wael Mohamed Abdel Hamied Khalefa','','','','','','English Language Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:13'),(148,NULL,'22849','Mahmoud Mohamed Elsayed Hafez','','','','','','English Language Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:13'),(149,NULL,'24448','Sultan Abdulrahman Saleh Alghamdi','','','','','','Mathematics Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:13'),(150,NULL,'111111115','أحهد انظ×ار','','','','','','Computer Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:13'),(151,NULL,'111111116','هص×لé إسهاظêن','','','','','','Homeroom Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:13'),(152,NULL,'25394','Hossam Mahmoud Hussin','','','','','','Homeroom Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:13'),(153,NULL,'26380','Mohamed Magdi Mohamed','','','','','','English Language Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:13'),(154,NULL,'26391','Ahmed Kamel Masoud','','','','','','Mathematics Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:13'),(155,NULL,'26400','Maged Abdelati Ali','','','','','','Science Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:13'),(156,NULL,'26415','Ashraf Fouad Mohamed Hussein','','','','','','Mathematics Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:13'),(157,NULL,'26789','Youssef Fathi Ali','','','','','','Arabic Language Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:13'),(158,NULL,'27410','Mabrouk Ramadan Hatab','','','','','','Science Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:13'),(159,NULL,'17640','Ahmed Abdelghaffar Mohamed Eldamaty','','','','','','English Language Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:13'),(160,NULL,'20105','Abdallah Mohamed Ahmed Khaireldin','','','','','','Mathematics Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:13'),(161,NULL,'21019','Khalifah Abdulrahman M Alhumoud','','','','','','Social Science Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:13'),(162,NULL,'21408','Ashraf Nabil Ahmed Oloufa','','','','','','English Language Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:13'),(163,NULL,'22376','Mohammed Ahmed Mohammed El Moselhy','','','','','','Computer Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:13'),(164,NULL,'22440','Ali Mohamed Abdel Rahim Hassan','','','','','','Arabic Language Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:13'),(165,NULL,'24122','Rakan Nabil Ibrehim Alobaydullah','','','','','','Islamic Education Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:13'),(166,NULL,'24465','Abdulmalik Abdullaha   Alamer','','','','','','Social Science Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:13'),(167,NULL,'25104','Mohamed Abouelela Gad','','','','','','Arabic Language Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:13'),(168,NULL,'24525','Elsayed Samir Eliwa Mohamed','','','','','','Physical Education Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:13'),(169,NULL,'25654','Yasin Mohammad Mousa','','','','','','Mathematics Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:13'),(170,NULL,'22178','Othman Ghuwayzi Rubayan Almutairi','','','','','','Islamic Education Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:13'),(171,NULL,'27141','khaled Mohamed Elsayed','','','','','','Science Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:13'),(172,NULL,'27243','Ibrahim Faleh AlMutair','','','','','','Arts Education Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:14'),(173,NULL,'22337','Ahmed Mahmoud Ahmed Adel Aziz','','','','','','Science Supervisor','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:14'),(174,NULL,'13749','Mansour Hassan Mohamed Hassan','','','','','','Mathematic Supervisor','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:14'),(175,NULL,'24185','Mohamed Ezzat Elsayed Elsayed Moustafa','','','','','','Arabic Language Supervisor','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:14'),(176,NULL,'24217','Ahmed Zeinelabdeen Sharaf Moustafa','','','','','','English Language Supervisor','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:14'),(177,NULL,'10224','Emad Taha Mohamed Abdulghani','','','','','','Mathematics Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:14'),(178,NULL,'13926','Ziad Ibrahim Saad Alkhataba','','','','','','Chemistry Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:14'),(179,NULL,'15628','Mohammed Elsayed Mohammed Mashal','','','','','','English Language Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:14'),(180,NULL,'15630','Walid Adel Mohammad Abdelhamid','','','','','','Mathematics Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:14'),(181,NULL,'17662','Hussein Ali   Mohamed','','','','','','Arabic Language Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:14'),(182,NULL,'17680','Ahmed Fathy Zaky Abouomar','','','','','','English Language Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:14'),(183,NULL,'19027','Mahmoud Mohammed   Yahia','','','','','','Physics Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:14'),(184,NULL,'20669','Ahmed Nageh Elsherbiny Ahmed Nosir','','','','','','Mathematics Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:14'),(185,NULL,'21305','Ahmed Marai Hussein Gomaa','','','','','','Physics Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:14'),(186,NULL,'22866','Abdulmoneem Saad   Almuhaisen','','','','','','Islamic Education Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:14'),(187,NULL,'23012','Ahmed Farouk Salama Elhakiem','','','','','','Physics Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:14'),(188,NULL,'23307','Abdelsalam Mohamed Taher Abdelsalam Elgamal','','','','','','HOD - Arts Education','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:14'),(189,NULL,'23501','Mahmoud Nabil Abdelhakim Aly','','','','','','Biology Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:14'),(190,NULL,'24269','Reda Mohamed Abdelgawwad Moustafa','','','','','','English Language Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:14'),(191,NULL,'24904','Saleh Khalid Albahar','','','','','','Physical Education Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:14'),(192,NULL,'25269','Saif Saad Alyabis','','','','','','Social Science Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:14'),(193,NULL,'25474','Mohammed Salah Alshanawa','','','','','','Science Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:14'),(194,NULL,'25496','Mahmoud Osman Galal','','','','','','Mathematics Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:14'),(195,NULL,'111111117','هحهèد بêèهê','','','','','','Mathematics Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:14'),(196,NULL,'26213','Mustafa Abdulaziz Abu Habiba','','','','','','Computer Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:14'),(197,NULL,'24812','Fahad Dalih Alanazi','','','','','','Islamic Education Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:14'),(198,NULL,'27248','Ahmed Hosni Haikal','','','','','','Arabic Language Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:14'),(199,NULL,'111111118','سظêد انجهان','','','','','','English Language Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:14'),(200,NULL,'25375','Ahmed Ramadan Ali','','','','','','English Language Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:14'),(201,NULL,'27325','Sameh Elsayed Mohamed','','','','','','Mathematics Teacher','teacher','Manarat Al-Kkobar School','','2025-08-05 20:20:14');
/*!40000 ALTER TABLE `employees` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `evaluation_tools`
--

DROP TABLE IF EXISTS `evaluation_tools`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `evaluation_tools` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `goal` text COLLATE utf8mb4_unicode_ci,
  `evaluation_indicator` text COLLATE utf8mb4_unicode_ci,
  `item1_text` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `item2_text` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `item3_text` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `item4_text` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `item5_text` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `item6_text` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `item7_text` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `item8_text` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `item9_text` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `item10_text` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `item11_text` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `item12_text` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `item13_text` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `item14_text` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `item15_text` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `item16_text` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `item17_text` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `item18_text` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `item19_text` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `item20_text` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `item21_text` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `item22_text` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `item23_text` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `item24_text` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `item25_text` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `evaluation_tools`
--

LOCK TABLES `evaluation_tools` WRITE;
/*!40000 ALTER TABLE `evaluation_tools` DISABLE KEYS */;
INSERT INTO `evaluation_tools` VALUES (1,'التقييم الأسبوعي للمعلم','تقييم اسبوعي للمعلم من قبل رئيس القسم','ترسيخ المفاهيم التعليمية وبناء المعرفة بشكل منتظم وفق نواتج تعلم محددة يوميًا\nتنمية مهارات الطلاب في التعلم الرقمي والتفاعل مع المحتوى\nتوثيق سير العملية التعليمية وتفعيل وسائل متنوعة تسهم في تحسين استيعاب الطلاب وتنوع أنماط التعلم\nخلق بيئة مدرسية آمنة ومنضبطة','التزام بالخطة الزمنية\nجودة الشرح\nتفاعل الطلاب\nاستخدام يومي للمنصة','تنفيذ الدروس اليومية حسب الخطة الفصلية وفق الحصص المدرجة في جدول المعلم','تفعيل المنصة التعليمية والتقنيات الرقمية','اصطحاب المعلم لسجل المتابعة وتفعيله، واستخدام الأدوات المعينة في الحصة','المناوبة والإشراف على الطلاب','ضبط السلوك داخل الصف والتفاعل','تسجيل الحضور بدقة عبر النظام ، وسجل المتابعة','تحليل أداء الطلاب وتحديد الفاقد التعليمي','تنفيذ أنشطة صفية تتضمن معارف ومهارات وقيم','حضور اجتماعات القسم أو المادة','إعداد الخطة الأسبوعية لنشرها على البوابة التعليمية أو جروبات الطلاب','تنفيذ الاختبارات القصيرة','متابعة المهام الأدائية للطلاب (مثل المشاريع، العروض، النشاطات التطبيقية)','تحليل الغياب والسلوك','تنفيذ خطة القدرات والتحصيلي الأسبوعية','تحديث ملف تتبع القدرات في اختبارات مركز القياس أسبوعيا','إعداد تقارير المستوى للطلاب','رفع خطط علاجية للطلاب المتعثرين','المشاركة في برامج إرشادية وأنشطة مدرسية','تدريب الطلاب على التعلم الإلكتروني','تحديث ملف الإنجاز المهني للمعلم','المشاركة في المسابقات والمنافسات التي تنظمها الوزارة أو غيرها','تطوير أدوات تقييم مدعومة بالذكاء الاصطناعي','الاستعداد الجيد لاختبارات معارف المركزية','تحليل نتائج الفصل وبناء خطط التحسين','المشاركة في الحفل الختامي للأنشطة الطلابية','2025-08-05 23:42:26'),(2,'EMCOT','اداة معارف للملاحظة الصفية','تقيم الشرف للمععلم','معاير ومؤشرات بالحصص الدراسبة','التحضير','الانضباط العمل النعاوني','الاستراتيجيات','الواجبة','التقييم','التحضير','الانضباط العمل النعاوني','الاستراتيجيات','الواجبة','التقييم','التحضير','الانضباط العمل النعاوني','الاستراتيجيات','الواجبة','التقييم','التحضير','الانضباط العمل النعاوني','الاستراتيجيات','الواجبة','التقييم','التحضير','الانضباط العمل النعاوني','الاستراتيجيات','الواجبة','التقييم','2025-08-05 23:42:26');
/*!40000 ALTER TABLE `evaluation_tools` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `evaluations`
--

DROP TABLE IF EXISTS `evaluations`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `evaluations` (
  `id` int NOT NULL AUTO_INCREMENT,
  `tool_id` int NOT NULL,
  `evaluatee_employee_id` int NOT NULL,
  `evaluator_user_id` int NOT NULL,
  `period_start` date NOT NULL,
  `period_end` date NOT NULL,
  `item1_score` tinyint DEFAULT NULL,
  `item2_score` tinyint DEFAULT NULL,
  `item3_score` tinyint DEFAULT NULL,
  `item4_score` tinyint DEFAULT NULL,
  `item5_score` tinyint DEFAULT NULL,
  `item6_score` tinyint DEFAULT NULL,
  `item7_score` tinyint DEFAULT NULL,
  `item8_score` tinyint DEFAULT NULL,
  `item9_score` tinyint DEFAULT NULL,
  `item10_score` tinyint DEFAULT NULL,
  `item11_score` tinyint DEFAULT NULL,
  `item12_score` tinyint DEFAULT NULL,
  `item13_score` tinyint DEFAULT NULL,
  `item14_score` tinyint DEFAULT NULL,
  `item15_score` tinyint DEFAULT NULL,
  `item16_score` tinyint DEFAULT NULL,
  `item17_score` tinyint DEFAULT NULL,
  `item18_score` tinyint DEFAULT NULL,
  `item19_score` tinyint DEFAULT NULL,
  `item20_score` tinyint DEFAULT NULL,
  `item21_score` tinyint DEFAULT NULL,
  `item22_score` tinyint DEFAULT NULL,
  `item23_score` tinyint DEFAULT NULL,
  `item24_score` tinyint DEFAULT NULL,
  `item25_score` tinyint DEFAULT NULL,
  `strengths` text COLLATE utf8mb4_unicode_ci,
  `improvement_opportunities` text COLLATE utf8mb4_unicode_ci,
  `notes` text COLLATE utf8mb4_unicode_ci,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  KEY `tool_id` (`tool_id`),
  KEY `evaluatee_employee_id` (`evaluatee_employee_id`),
  KEY `evaluator_user_id` (`evaluator_user_id`),
  CONSTRAINT `evaluations_ibfk_1` FOREIGN KEY (`tool_id`) REFERENCES `evaluation_tools` (`id`),
  CONSTRAINT `evaluations_ibfk_2` FOREIGN KEY (`evaluatee_employee_id`) REFERENCES `employees` (`id`),
  CONSTRAINT `evaluations_ibfk_3` FOREIGN KEY (`evaluator_user_id`) REFERENCES `users` (`id`),
  CONSTRAINT `evaluations_chk_1` CHECK ((`item1_score` between 1 and 5)),
  CONSTRAINT `evaluations_chk_10` CHECK ((`item10_score` between 1 and 5)),
  CONSTRAINT `evaluations_chk_11` CHECK ((`item11_score` between 1 and 5)),
  CONSTRAINT `evaluations_chk_12` CHECK ((`item12_score` between 1 and 5)),
  CONSTRAINT `evaluations_chk_13` CHECK ((`item13_score` between 1 and 5)),
  CONSTRAINT `evaluations_chk_14` CHECK ((`item14_score` between 1 and 5)),
  CONSTRAINT `evaluations_chk_15` CHECK ((`item15_score` between 1 and 5)),
  CONSTRAINT `evaluations_chk_16` CHECK ((`item16_score` between 1 and 5)),
  CONSTRAINT `evaluations_chk_17` CHECK ((`item17_score` between 1 and 5)),
  CONSTRAINT `evaluations_chk_18` CHECK ((`item18_score` between 1 and 5)),
  CONSTRAINT `evaluations_chk_19` CHECK ((`item19_score` between 1 and 5)),
  CONSTRAINT `evaluations_chk_2` CHECK ((`item2_score` between 1 and 5)),
  CONSTRAINT `evaluations_chk_20` CHECK ((`item20_score` between 1 and 5)),
  CONSTRAINT `evaluations_chk_21` CHECK ((`item21_score` between 1 and 5)),
  CONSTRAINT `evaluations_chk_22` CHECK ((`item22_score` between 1 and 5)),
  CONSTRAINT `evaluations_chk_23` CHECK ((`item23_score` between 1 and 5)),
  CONSTRAINT `evaluations_chk_24` CHECK ((`item24_score` between 1 and 5)),
  CONSTRAINT `evaluations_chk_25` CHECK ((`item25_score` between 1 and 5)),
  CONSTRAINT `evaluations_chk_3` CHECK ((`item3_score` between 1 and 5)),
  CONSTRAINT `evaluations_chk_4` CHECK ((`item4_score` between 1 and 5)),
  CONSTRAINT `evaluations_chk_5` CHECK ((`item5_score` between 1 and 5)),
  CONSTRAINT `evaluations_chk_6` CHECK ((`item6_score` between 1 and 5)),
  CONSTRAINT `evaluations_chk_7` CHECK ((`item7_score` between 1 and 5)),
  CONSTRAINT `evaluations_chk_8` CHECK ((`item8_score` between 1 and 5)),
  CONSTRAINT `evaluations_chk_9` CHECK ((`item9_score` between 1 and 5))
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `evaluations`
--

LOCK TABLES `evaluations` WRITE;
/*!40000 ALTER TABLE `evaluations` DISABLE KEYS */;
INSERT INTO `evaluations` VALUES (1,2,186,1,'2025-01-01','2025-12-31',5,4,4,5,4,5,4,5,4,5,4,5,4,5,4,5,4,5,4,5,4,5,4,5,4,NULL,NULL,'{\"strength\":\"يسسيس\",\"improvement\":\"يششسي\",\"general\":\"شيي\"}','2025-08-07 08:59:19'),(2,2,186,1,'2025-01-01','2025-12-31',5,4,4,5,4,5,4,5,4,5,4,5,4,5,4,5,4,5,4,5,4,5,4,5,4,NULL,NULL,'{\"strength\":\"يسسيس\",\"improvement\":\"\",\"general\":\"شيي\"}','2025-08-07 09:00:02'),(3,2,186,1,'2025-01-01','2025-12-31',5,4,4,5,4,5,4,5,4,5,4,5,4,5,4,5,4,5,4,5,4,5,4,5,4,NULL,NULL,'{\"strength\":\"\",\"improvement\":\"\",\"general\":\"شيي\"}','2025-08-07 09:00:10'),(4,2,186,1,'2025-01-01','2025-12-31',5,4,4,5,4,5,4,5,4,5,4,5,4,5,4,5,4,5,4,5,4,5,4,5,4,NULL,NULL,'{\"strength\":\"\",\"improvement\":\"\",\"general\":\"شيي\"}','2025-08-07 09:00:28'),(5,2,131,1,'2025-08-07','2025-08-06',4,5,5,4,5,5,5,5,5,4,5,5,4,5,5,4,5,5,5,5,5,5,5,5,5,NULL,NULL,'{\"strength\":\"تجرب111\",\"improvement\":\"تجربة22222222\",\"general\":\"تجرببببة1111\"}','2025-08-07 12:10:54'),(6,2,131,1,'2025-08-07','2025-08-06',5,4,5,4,3,1,5,4,4,5,4,4,4,5,4,4,5,5,4,4,3,5,4,4,5,NULL,NULL,'{\"strength\":\"تجربة 2222\",\"improvement\":\"تجربة 2\",\"general\":\"تجرربببة22\"}','2025-08-07 14:53:56');
/*!40000 ALTER TABLE `evaluations` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` enum('admin','teacher','student','external') COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'Mohamed Elbarbary','admin1@maarif.com','admin123','admin','2025-08-05 19:40:32'),(2,'خالد المعلم','teacher1@maarif.com','teach123','teacher','2025-08-05 19:40:32'),(3,'عمر الطالب','student1@maarif.com','student123','student','2025-08-05 19:40:32'),(4,'فهد الزائر الخارجي','guest1@example.com','guest123','external','2025-08-05 19:40:32');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-08-07 19:14:18
