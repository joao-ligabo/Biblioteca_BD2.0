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
-- Table structure for table `livro`
--

DROP TABLE IF EXISTS `livro`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `livro` (
  `idLivro` int NOT NULL AUTO_INCREMENT,
  `nome_livro` varchar(45) DEFAULT NULL,
  `data_lancamento` date DEFAULT NULL,
  `genero` varchar(45) DEFAULT NULL,
  `autor_idAutor` int DEFAULT NULL,
  `funcionario_idFuncionario` int DEFAULT NULL,
  `editora_idEditora` int DEFAULT NULL,
  PRIMARY KEY (`idLivro`),
  KEY `autor_idAutor` (`autor_idAutor`),
  KEY `funcionario_idFuncionario` (`funcionario_idFuncionario`),
  KEY `editora_idEditora` (`editora_idEditora`)
) ENGINE=MyISAM AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `livro`
--

LOCK TABLES `livro` WRITE;
/*!40000 ALTER TABLE `livro` DISABLE KEYS */;
INSERT INTO `livro` VALUES (1,'Dom Casmurro - Edição Especial','1899-01-01','Romance',1,1,1),(2,'A Hora da Estrela','1977-01-01','Romance',2,2,2),(3,'O Guarani','1857-01-01','Romance',3,3,3),(4,'Gabriela, Cravo e Canela','1958-01-01','Romance',4,4,4),(5,'O Alquimista','1988-01-01','Ficção',5,5,5),(6,'Vidas Secas','1938-01-01','Romance',6,6,6),(7,'Alguma Poesia','1930-01-01','Poesia',7,7,7),(8,'Livro de Bordo','1990-01-01','Poesia',8,8,8),(9,'O Tempo e o Vento','1949-01-01','Romance',9,9,9),(10,'Ou Isto ou Aquilo','1964-01-01','Poesia',10,10,10);
/*!40000 ALTER TABLE `livro` ENABLE KEYS */;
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
