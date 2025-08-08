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
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-08-07  8:53:27
