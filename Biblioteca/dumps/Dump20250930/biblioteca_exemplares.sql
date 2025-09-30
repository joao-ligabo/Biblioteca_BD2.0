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
-- Table structure for table `exemplares`
--

DROP TABLE IF EXISTS `exemplares`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `exemplares` (
  `idExemplares` int NOT NULL AUTO_INCREMENT,
  `status` varchar(45) DEFAULT NULL,
  `quantidade` int DEFAULT NULL,
  `emprestimo_idEmprestimo` int DEFAULT NULL,
  `emprestimo_livro_idLivro` int DEFAULT NULL,
  `emprestimo_livro_autor_idAutor` int DEFAULT NULL,
  `emprestimo_livro_funcionario_idFuncionario` int DEFAULT NULL,
  `emprestimo_livro_editora_idEditora` int DEFAULT NULL,
  PRIMARY KEY (`idExemplares`),
  KEY `emprestimo_idEmprestimo` (`emprestimo_idEmprestimo`),
  KEY `emprestimo_livro_idLivro` (`emprestimo_livro_idLivro`),
  KEY `emprestimo_livro_autor_idAutor` (`emprestimo_livro_autor_idAutor`),
  KEY `emprestimo_livro_funcionario_idFuncionario` (`emprestimo_livro_funcionario_idFuncionario`),
  KEY `emprestimo_livro_editora_idEditora` (`emprestimo_livro_editora_idEditora`)
) ENGINE=MyISAM AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `exemplares`
--

LOCK TABLES `exemplares` WRITE;
/*!40000 ALTER TABLE `exemplares` DISABLE KEYS */;
INSERT INTO `exemplares` VALUES (1,'disponível',3,1,1,1,1,1),(2,'emprestado',2,2,2,2,2,2),(3,'disponível',4,3,3,3,3,3),(4,'emprestado',1,4,4,4,4,4),(5,'disponível',5,5,5,5,5,5),(6,'emprestado',2,6,6,6,6,6),(7,'disponível',3,7,7,7,7,7),(8,'emprestado',1,8,8,8,8,8),(9,'disponível',2,9,9,9,9,9),(10,'emprestado',4,10,10,10,10,10);
/*!40000 ALTER TABLE `exemplares` ENABLE KEYS */;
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
