-- MySQL dump 10.13  Distrib 8.0.41, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: biblioteca
-- ------------------------------------------------------
-- Server version	9.1.0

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
-- Table structure for table `multa`
--

DROP TABLE IF EXISTS `multa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `multa` (
  `idMulta` int NOT NULL AUTO_INCREMENT,
  `valor` int DEFAULT NULL,
  `data_multa` date DEFAULT NULL,
  `status` varchar(45) DEFAULT NULL,
  `data_pagamento` date DEFAULT NULL,
  `emprestimo_idEmprestimo` int DEFAULT NULL,
  `emprestimo_livro_idLivro` int DEFAULT NULL,
  `emprestimo_livro_autor_idAutor` int DEFAULT NULL,
  `emprestimo_livro_funcionario_idFuncionario` int DEFAULT NULL,
  `emprestimo_livro_editora_idEditora` int DEFAULT NULL,
  PRIMARY KEY (`idMulta`),
  KEY `emprestimo_idEmprestimo` (`emprestimo_idEmprestimo`),
  KEY `emprestimo_livro_idLivro` (`emprestimo_livro_idLivro`),
  KEY `emprestimo_livro_autor_idAutor` (`emprestimo_livro_autor_idAutor`),
  KEY `emprestimo_livro_funcionario_idFuncionario` (`emprestimo_livro_funcionario_idFuncionario`),
  KEY `emprestimo_livro_editora_idEditora` (`emprestimo_livro_editora_idEditora`)
) ENGINE=MyISAM AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `multa`
--

LOCK TABLES `multa` WRITE;
/*!40000 ALTER TABLE `multa` DISABLE KEYS */;
INSERT INTO `multa` VALUES (2,30,'2025-10-04','paga','2025-10-05',2,2,2,2,2),(3,20,'2025-10-05','pendente',NULL,3,3,3,3,3),(4,40,'2025-10-06','paga','2025-10-07',4,4,4,4,4),(5,35,'2025-10-07','pendente',NULL,5,5,5,5,5),(6,45,'2025-10-08','paga','2025-10-09',6,6,6,6,6),(7,25,'2025-10-09','pendente',NULL,7,7,7,7,7),(8,60,'2025-10-10','paga','2025-10-11',8,8,8,8,8),(9,55,'2025-10-11','pendente',NULL,9,9,9,9,9),(10,65,'2025-10-12','paga','2025-10-13',10,10,10,10,10);
/*!40000 ALTER TABLE `multa` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-09-30 16:03:14
