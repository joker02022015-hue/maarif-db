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
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `evaluations`
--

LOCK TABLES `evaluations` WRITE;
/*!40000 ALTER TABLE `evaluations` DISABLE KEYS */;
/*!40000 ALTER TABLE `evaluations` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-08-07  8:53:27
