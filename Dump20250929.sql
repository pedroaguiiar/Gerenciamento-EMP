-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: 127.0.0.1    Database: gerenciamento
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `cargo`
--

DROP TABLE IF EXISTS `cargo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `cargo` (
  `codigocargo` int(11) NOT NULL AUTO_INCREMENT,
  `cargo` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`codigocargo`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cargo`
--

LOCK TABLES `cargo` WRITE;
/*!40000 ALTER TABLE `cargo` DISABLE KEYS */;
INSERT INTO `cargo` VALUES (1,'tecnico notebook'),(2,'tecnico smartphone'),(3,'gerente'),(4,'vendedor');
/*!40000 ALTER TABLE `cargo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `financeiro`
--

DROP TABLE IF EXISTS `financeiro`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `financeiro` (
  `codigofinanceiro` int(11) NOT NULL AUTO_INCREMENT,
  `descricao` varchar(100) DEFAULT NULL,
  `valor` decimal(10,2) DEFAULT NULL,
  `tipo` int(11) DEFAULT NULL,
  `servico` int(11) DEFAULT NULL,
  `data_lancamento` date DEFAULT NULL,
  `pgto` tinyint(4) DEFAULT NULL,
  PRIMARY KEY (`codigofinanceiro`)
) ENGINE=InnoDB AUTO_INCREMENT=22 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `financeiro`
--

LOCK TABLES `financeiro` WRITE;
/*!40000 ALTER TABLE `financeiro` DISABLE KEYS */;
INSERT INTO `financeiro` VALUES (1,'Venda notebook',3000.00,0,0,'2025-09-23',0),(2,'Venda notebook',3000.00,0,0,'2025-09-25',0),(3,'Venda notebook',3000.00,0,0,'2025-09-26',0),(4,'Venda smartphone',1500.00,0,0,'2025-09-24',0),(5,'Venda smartphone',1500.00,0,0,'2025-09-24',0),(6,'Venda smartphone',1500.00,0,0,'2025-09-27',0),(7,'Venda smartphone',2000.00,0,0,'2025-09-28',0),(8,'Venda smartphone',2000.00,0,0,'2025-09-25',0),(9,'Manutenção notebook',500.00,0,0,'2025-09-25',0),(10,'Manutenção notebook',400.00,0,0,'2025-09-26',0),(11,'Manutenção notebook',400.00,0,0,'2025-09-29',0),(12,'Manutenção smartphone',200.00,0,0,'2025-09-29',0),(13,'Manutenção smartphone',200.00,0,0,'2025-09-24',0),(14,'Conta de luz',600.00,0,0,'2025-10-01',1),(15,'Conta de agua',450.00,0,0,'2025-10-01',1),(16,'Conta de aluguel',2000.00,0,0,'2025-10-01',1),(17,'Salario ',3000.00,0,0,'2025-10-01',1),(18,'Salario ',3000.00,0,0,'2025-10-01',1),(19,'Salario ',2000.00,0,0,'2025-10-01',1),(20,'Salario ',2000.00,0,0,'2025-10-01',1),(21,'Salario ',4500.00,0,0,'2025-10-01',1);
/*!40000 ALTER TABLE `financeiro` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `funcionario`
--

DROP TABLE IF EXISTS `funcionario`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `funcionario` (
  `codigo` int(11) NOT NULL AUTO_INCREMENT,
  `nome` varchar(60) DEFAULT NULL,
  `email` varchar(60) DEFAULT NULL,
  `senha` varchar(255) DEFAULT NULL,
  `salario` varchar(60) DEFAULT NULL,
  `cargo` int(11) DEFAULT NULL,
  PRIMARY KEY (`codigo`),
  KEY `fk_cargo` (`cargo`),
  CONSTRAINT `fk_cargo` FOREIGN KEY (`cargo`) REFERENCES `cargo` (`codigocargo`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `funcionario`
--

LOCK TABLES `funcionario` WRITE;
/*!40000 ALTER TABLE `funcionario` DISABLE KEYS */;
INSERT INTO `funcionario` VALUES (1,'João Silva','joaosilva@gmail.com','$2a$11$cKsRBbXmMKlT1vFYvZ8z6.D5Te8qKwbW5ehdAkdY.eAl3WFoY5bx2','3000.00',1),(2,'Maria Oliveira','mariaoliveira@gmail.com','$2a$11$sjeTBeFvp8aQ4misknM2yej7RQJhXrFbN14tiUfveeIumtAYSZuLK','3000.00',2),(3,'Carlos Souza','carlossouza@gmail.com','$2a$11$azZSfoIxFanbcmJgCEmVsOxONAwD7px66y8HjG2OTqEDvq4Cjozdi','4500.00',1),(4,'Miguel Henrique','miguelhenrique@gmail.com','$2a$11$u/khMCao2/woVegxJtaYP.2GwjPFlolmFUMmwSam1oTLSWPMQw3i2','2000.00',4),(5,'Jaqueline ','jaqueline@gmail.com','$2a$11$UL/sMSMeypegn0lHn5Ksyuw24L60XmDUx5EuG6oCsjfRgObo80lH6','2000.00',4);
/*!40000 ALTER TABLE `funcionario` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `produto`
--

DROP TABLE IF EXISTS `produto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `produto` (
  `codigoproduto` int(11) NOT NULL AUTO_INCREMENT,
  `descricao` varchar(100) DEFAULT NULL,
  `valor` decimal(5,2) DEFAULT NULL,
  `quantidade` int(11) DEFAULT NULL,
  `foto` varchar(100) DEFAULT NULL,
  `nome` varchar(45) DEFAULT NULL,
  `tipo` int(11) DEFAULT NULL,
  PRIMARY KEY (`codigoproduto`),
  KEY `fk_tipo` (`tipo`),
  CONSTRAINT `fk_tipo` FOREIGN KEY (`tipo`) REFERENCES `tipo` (`codigotipo`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `produto`
--

LOCK TABLES `produto` WRITE;
/*!40000 ALTER TABLE `produto` DISABLE KEYS */;
INSERT INTO `produto` VALUES (1,'Manutenção',250.00,0,'Produto\\manutençao celular.png','Smartphone',6),(2,'Manutenção',500.00,0,'Produto\\manutencao notebook.png','Notebook',7),(3,'Smartphones',999.99,60,'Produto\\celular.png','celular',4),(4,'notebook',999.99,40,'Produto\\comp.png','Computador',3);
/*!40000 ALTER TABLE `produto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tipo`
--

DROP TABLE IF EXISTS `tipo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tipo` (
  `codigotipo` int(11) NOT NULL AUTO_INCREMENT,
  `descricao` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`codigotipo`)
) ENGINE=InnoDB AUTO_INCREMENT=8 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tipo`
--

LOCK TABLES `tipo` WRITE;
/*!40000 ALTER TABLE `tipo` DISABLE KEYS */;
INSERT INTO `tipo` VALUES (3,'Notebook'),(4,'Smartphone'),(6,'Manutencao smartphone'),(7,'Manutencao notebook');
/*!40000 ALTER TABLE `tipo` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-09-29 11:19:57
