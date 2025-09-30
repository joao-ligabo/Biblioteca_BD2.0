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
-- Table structure for table `emprestimo`
--

DROP TABLE IF EXISTS `emprestimo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `emprestimo` (
  `idEmprestimo` int NOT NULL AUTO_INCREMENT,
  `data_emprestimo` date DEFAULT NULL,
  `data_devolucao` date DEFAULT NULL,
  `status` varchar(45) DEFAULT NULL,
  `usuario_idUsuario` int DEFAULT NULL,
  `livro_idLivro` int DEFAULT NULL,
  `livro_autor_idAutor` int DEFAULT NULL,
  `livro_funcionario_idFuncionario` int DEFAULT NULL,
  `livro_editora_idEditora` int DEFAULT NULL,
  PRIMARY KEY (`idEmprestimo`),
  KEY `usuario_idUsuario` (`usuario_idUsuario`),
  KEY `livro_idLivro` (`livro_idLivro`),
  KEY `livro_autor_idAutor` (`livro_autor_idAutor`),
  KEY `livro_funcionario_idFuncionario` (`livro_funcionario_idFuncionario`),
  KEY `livro_editora_idEditora` (`livro_editora_idEditora`)
) ENGINE=MyISAM AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `emprestimo`
--

LOCK TABLES `emprestimo` WRITE;
/*!40000 ALTER TABLE `emprestimo` DISABLE KEYS */;
INSERT INTO `emprestimo` VALUES (1,'2025-09-25','2025-10-02','ativo',1,1,1,1,1),(2,'2025-09-26','2025-10-03','ativo',2,2,2,2,2),(3,'2025-09-27','2025-10-04','ativo',3,3,3,3,3),(4,'2025-09-28','2025-10-05','ativo',4,4,4,4,4),(5,'2025-09-29','2025-10-06','ativo',5,5,5,5,5),(6,'2025-09-30','2025-10-07','ativo',6,6,6,6,6),(7,'2025-10-01','2025-10-08','ativo',7,7,7,7,7),(8,'2025-10-02','2025-10-09','ativo',8,8,8,8,8),(9,'2025-10-03','2025-10-10','ativo',9,9,9,9,9);
/*!40000 ALTER TABLE `emprestimo` ENABLE KEYS */;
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
