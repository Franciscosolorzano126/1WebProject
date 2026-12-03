-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: signdb
-- ------------------------------------------------------
-- Server version	8.0.45

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `signdb`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `signdb` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `signdb`;

--
-- Table structure for table `movie`
--

DROP TABLE IF EXISTS `movie`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `movie` (
  `id` int NOT NULL AUTO_INCREMENT,
  `title` varchar(150) NOT NULL,
  `year` int DEFAULT NULL,
  `film_director` varchar(100) DEFAULT NULL,
  `gender` varchar(50) DEFAULT NULL,
  `punctuation` decimal(3,2) DEFAULT '0.00',
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `movie`
--

LOCK TABLES `movie` WRITE;
/*!40000 ALTER TABLE `movie` DISABLE KEYS */;
INSERT INTO `movie` VALUES (1,'Inception',2010,'Christopher Nolan','Ciencia ficcion',4.00),(2,'Titanic',1997,'James Cameron','Romance',4.50),(3,'The Dark Knight',2008,'Christopher Nolan','Accion',5.00),(4,'Coco',2017,'Lee Unkrich','Animacion',4.50);
/*!40000 ALTER TABLE `movie` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `review`
--

DROP TABLE IF EXISTS `review`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `review` (
  `id` int NOT NULL AUTO_INCREMENT,
  `dateTime` datetime DEFAULT CURRENT_TIMESTAMP,
  `commentary` text,
  `puntuation` decimal(2,1) NOT NULL,
  `id_movie` int NOT NULL,
  `id_user` bigint NOT NULL,
  PRIMARY KEY (`id`),
  KEY `idx_review_movie` (`id_movie`),
  KEY `idx_review_user` (`id_user`),
  CONSTRAINT `fk_review_movie` FOREIGN KEY (`id_movie`) REFERENCES `movie` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_review_user` FOREIGN KEY (`id_user`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `chk_review_puntuation` CHECK ((`puntuation` between 0 and 5))
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `review`
--

LOCK TABLES `review` WRITE;
/*!40000 ALTER TABLE `review` DISABLE KEYS */;
INSERT INTO `review` VALUES (1,'2026-11-26 13:59:02','Una pelicula muy original, con una historia que te hace pensar. Muy recomendable.',5.0,1,10226001),(2,'2026-11-26 13:59:02','Una historia emocionante, con grandes interpretaciones y una banda sonora inolvidable.',4.5,2,10226001),(3,'2026-11-26 13:59:02','Muy buena pelicula de accion, con una trama intensa y actuaciones excelentes.',5.0,3,10226001),(4,'2026-11-26 13:59:02','Una pelicula de animacion preciosa y emotiva. Me encanto la musica y su mensaje.',4.5,4,10226001),(6,'2026-12-02 12:18:52','Hola peliculon.\n',2.5,1,345678401);
/*!40000 ALTER TABLE `review` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `zip` int DEFAULT NULL,
  `id` bigint NOT NULL AUTO_INCREMENT,
  `phone` bigint DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `email` varchar(255) DEFAULT NULL,
  `firstName` varchar(255) DEFAULT NULL,
  `lastName` varchar(255) DEFAULT NULL,
  `middleInitial` varchar(255) DEFAULT NULL,
  `password` varchar(255) DEFAULT NULL,
  `state` varchar(255) DEFAULT NULL,
  `street` varchar(255) DEFAULT NULL,
  `rol` enum('admin','user') NOT NULL DEFAULT 'user',
  PRIMARY KEY (`id`),
  UNIQUE KEY `UKemail` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=345678412 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
INSERT INTO `user` VALUES (10032,10226001,15556969699,'New York','fran@enterprise.net','John','Smith','S.','Hola1234','New York','163rd St.','user'),(10032,102263301,15556969699,'New York','jsmith@enterprise.net','John','Smith','S.','abcd*1234','New York','163rd St.','user'),(10056,299985563,16665984477,'Philadelphia','awallace@gmail.com','Ann','Wallace','M.','qwerty*9876','Pennsylvania','Main St.','user'),(10032,345678401,15556969699,'New York','rjwilliams@enterprise.net','Raymond','Williams','J.','zxcv*6543','New York','163rd St.','user'),(12045,345678402,4846585,'Madrid','rams@enterprie.net','Fran','Sol','I','#Hello1234','Madrid','Calle Prueba 1','user'),(54196,345678403,1961855,'caca','adadad@lcadca.com','gsgfsgf','sfssf','V',',4Tt#x&5Dg%b&y','caca','caaca','user'),(161552,345678404,4532543245,'cadad','hdadw@jfandfua.com','dadaw','fqfq','V','q8;>Cu,ymNWm@','asfaef','CVAScva','user'),(125036,345678405,15052655,'aadffda','francisco.solorzano1@educa.madrid.org','dajda','fafafef','V','#Hola1234','fafwef','CAllea dad','user'),(12058,345678406,2052820,'fcafd','aqfdqew@caadc.com','dadqad','adfadfa','V','#Hello1234','dwsq','Caledajewj','user'),(11875,345678407,4245235,'caca','afdfewf@dfqadqw.com','Hola','adfadfa','f','TBzD642C*n6\'MN','caca','Calle Prueba 1','user'),(11875,345678408,14256987,'fsfsfs','example@example.com','gwgwg','sfswfw','w','TBzD642C*n6\'MN','gswegs','Clalle loca','user'),(14520,345678409,1961855,'adadad','fdafda@dada.com','Kiko','dadadad','V','7E%bCXqK&J~}%P9','fafaf','Calle Prueba 1','user'),(NULL,345678410,NULL,NULL,'admin@peliculas.com','Admin','Principal',NULL,'CAMBIAR_POR_HASH_SEGURO',NULL,NULL,'admin'),(213342,345678411,0,'Madrid','prueba@rol.rol','Prueba','Rol','V','})Y3aQE7xk)x!MJ','Madrid','Calle Prueba 1','user');
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user_movie`
--

DROP TABLE IF EXISTS `user_movie`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user_movie` (
  `id_user` bigint NOT NULL,
  `id_movie` int NOT NULL,
  PRIMARY KEY (`id_user`,`id_movie`),
  KEY `idx_user_movie_movie` (`id_movie`),
  CONSTRAINT `fk_user_movie_movie` FOREIGN KEY (`id_movie`) REFERENCES `movie` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_user_movie_user` FOREIGN KEY (`id_user`) REFERENCES `user` (`id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user_movie`
--

LOCK TABLES `user_movie` WRITE;
/*!40000 ALTER TABLE `user_movie` DISABLE KEYS */;
INSERT INTO `user_movie` VALUES (10226001,1),(10226001,2),(10226001,3),(10226001,4);
/*!40000 ALTER TABLE `user_movie` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping events for database 'signdb'
--

--
-- Dumping routines for database 'signdb'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-03 13:43:02
