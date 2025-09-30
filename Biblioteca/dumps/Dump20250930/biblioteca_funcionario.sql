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
-- Table structure for table `funcionario`
--

DROP TABLE IF EXISTS `funcionario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `funcionario` (
  `idFuncionario` int NOT NULL AUTO_INCREMENT,
  `nome_funcionario` varchar(45) DEFAULT NULL,
  `cargo` varchar(45) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `telefone` varchar(45) DEFAULT NULL,
  `endereco_idEndereco` int DEFAULT NULL,
  `reserva_idReserva` int DEFAULT NULL,
  PRIMARY KEY (`idFuncionario`),
  KEY `endereco_idEndereco` (`endereco_idEndereco`),
  KEY `reserva_idReserva` (`reserva_idReserva`)
) ENGINE=MyISAM AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `funcionario`
--

LOCK TABLES `funcionario` WRITE;
/*!40000 ALTER TABLE `funcionario` DISABLE KEYS */;
INSERT INTO `funcionario` VALUES (1,'João Silva','Bibliotecário','joao1@biblioteca.com','1111-0001',1,NULL),(2,'Maria Souza','Auxiliar','maria1@biblioteca.com','1111-0002',2,NULL),(3,'Carlos Lima','Bibliotecário','carlos1@biblioteca.com','1111-0003',3,NULL),(4,'Ana Paula','Auxiliar','ana1@biblioteca.com','1111-0004',4,NULL),(5,'Pedro Santos','Bibliotecário','pedro1@biblioteca.com','1111-0005',5,NULL),(6,'Mariana Rocha','Auxiliar','mariana1@biblioteca.com','1111-0006',6,NULL),(7,'Lucas Pinto','Bibliotecário','lucas1@biblioteca.com','1111-0007',7,NULL),(8,'Fernanda Costa','Auxiliar','fernanda1@biblioteca.com','1111-0008',8,NULL),(9,'Rafael Alves','Bibliotecário','rafael1@biblioteca.com','1111-0009',9,NULL),(10,'Juliana Dias','Auxiliar','juliana1@biblioteca.com','1111-0010',10,NULL);
/*!40000 ALTER TABLE `funcionario` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-09-30 16:03:13
