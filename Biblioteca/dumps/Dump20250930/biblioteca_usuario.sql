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
-- Table structure for table `usuario`
--

DROP TABLE IF EXISTS `usuario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuario` (
  `idUsuario` int NOT NULL AUTO_INCREMENT,
  `nome_usuario` varchar(45) DEFAULT NULL,
  `telefone` varchar(45) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `cpf` varchar(45) DEFAULT NULL,
  `endereco_idEndereco` int DEFAULT NULL,
  `tipo_usuario` enum('aluno','professor','outro') DEFAULT NULL,
  `reserva_idReserva` int DEFAULT NULL,
  PRIMARY KEY (`idUsuario`),
  KEY `endereco_idEndereco` (`endereco_idEndereco`),
  KEY `reserva_idReserva` (`reserva_idReserva`)
) ENGINE=MyISAM AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuario`
--

LOCK TABLES `usuario` WRITE;
/*!40000 ALTER TABLE `usuario` DISABLE KEYS */;
INSERT INTO `usuario` VALUES (1,'Aluno1','3333-0001','aluno1@email.com','111.111.111-01',1,'professor',NULL),(2,'Aluno2','3333-0002','aluno2@email.com','111.111.111-02',2,'aluno',NULL),(3,'Aluno3','3333-0003','aluno3@email.com','111.111.111-03',3,'aluno',NULL),(4,'Aluno4','3333-0004','aluno4@email.com','111.111.111-04',4,'aluno',NULL),(5,'Professor1','3333-0005','prof1@email.com','111.111.111-05',5,'professor',NULL),(6,'Professor2','3333-0006','prof2@email.com','111.111.111-06',6,'professor',NULL),(7,'Outro1','3333-0007','outro1@email.com','111.111.111-07',7,'outro',NULL),(8,'Outro2','3333-0008','outro2@email.com','111.111.111-08',8,'outro',NULL),(9,'Aluno5','3333-0009','aluno5@email.com','111.111.111-09',9,'aluno',NULL),(10,'Professor3','3333-0010','prof3@email.com','111.111.111-10',10,'professor',NULL);
/*!40000 ALTER TABLE `usuario` ENABLE KEYS */;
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
