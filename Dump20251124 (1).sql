-- MySQL dump 10.13  Distrib 8.0.36, for Linux (x86_64)
--
-- Host: 127.0.0.1    Database: techmarica
-- ------------------------------------------------------
-- Server version	8.0.44-0ubuntu0.22.04.1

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
-- Table structure for table `FUNCIONARIOS`
--

DROP TABLE IF EXISTS `FUNCIONARIOS`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `FUNCIONARIOS` (
  `funcionario_id` int NOT NULL,
  `nome_completo` varchar(100) NOT NULL,
  `area_atuacao` varchar(50) NOT NULL,
  `situacao_ativa` char(1) NOT NULL DEFAULT 'A',
  PRIMARY KEY (`funcionario_id`),
  CONSTRAINT `FUNCIONARIOS_chk_1` CHECK ((`situacao_ativa` in (_utf8mb4'A',_utf8mb4'I')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `FUNCIONARIOS`
--

LOCK TABLES `FUNCIONARIOS` WRITE;
/*!40000 ALTER TABLE `FUNCIONARIOS` DISABLE KEYS */;
INSERT INTO `FUNCIONARIOS` VALUES (1,'João Pereira','Gerente de Produção','A'),(2,'Maria Oliveira','Operador de Máquina','A'),(3,'Pedro Souza','Técnico de Manutenção','I'),(4,'Camila Lima','Inspetora de Qualidade','A'),(5,'Ricardo Alves','Operador de Máquina','A');
/*!40000 ALTER TABLE `FUNCIONARIOS` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `MAQUINAS`
--

DROP TABLE IF EXISTS `MAQUINAS`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `MAQUINAS` (
  `maquina_id` int NOT NULL,
  `nome_maquina` varchar(50) NOT NULL,
  `setor` varchar(50) NOT NULL,
  PRIMARY KEY (`maquina_id`),
  UNIQUE KEY `nome_maquina` (`nome_maquina`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `MAQUINAS`
--

LOCK TABLES `MAQUINAS` WRITE;
/*!40000 ALTER TABLE `MAQUINAS` DISABLE KEYS */;
INSERT INTO `MAQUINAS` VALUES (10,'Montadora-01','Linha A'),(20,'Testadora-03','Controle de Qualidade'),(30,'Placadora-05','Linha B');
/*!40000 ALTER TABLE `MAQUINAS` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `ORDENS_PRODUCAO`
--

DROP TABLE IF EXISTS `ORDENS_PRODUCAO`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `ORDENS_PRODUCAO` (
  `ordem_id` int NOT NULL,
  `produto_id` int NOT NULL,
  `maquina_id` int NOT NULL,
  `funcionario_autorizacao_id` int NOT NULL,
  `data_inicio` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `data_conclusao` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `status_ordem` varchar(20) NOT NULL DEFAULT 'EM PRODUÇÃO',
  PRIMARY KEY (`ordem_id`),
  KEY `produto_id` (`produto_id`),
  KEY `maquina_id` (`maquina_id`),
  KEY `funcionario_autorizacao_id` (`funcionario_autorizacao_id`),
  CONSTRAINT `ORDENS_PRODUCAO_ibfk_1` FOREIGN KEY (`produto_id`) REFERENCES `PRODUTOS` (`produto_id`),
  CONSTRAINT `ORDENS_PRODUCAO_ibfk_2` FOREIGN KEY (`maquina_id`) REFERENCES `MAQUINAS` (`maquina_id`),
  CONSTRAINT `ORDENS_PRODUCAO_ibfk_3` FOREIGN KEY (`funcionario_autorizacao_id`) REFERENCES `FUNCIONARIOS` (`funcionario_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `ORDENS_PRODUCAO`
--

LOCK TABLES `ORDENS_PRODUCAO` WRITE;
/*!40000 ALTER TABLE `ORDENS_PRODUCAO` DISABLE KEYS */;
INSERT INTO `ORDENS_PRODUCAO` VALUES (1001,101,10,1,'2025-01-10 08:00:00','2025-11-24 13:29:21','EM PRODUÇÃO'),(1002,102,30,4,'2025-02-15 14:30:00','2025-11-24 13:29:21','EM PRODUÇÃO'),(1003,103,10,1,'2025-03-01 09:15:00','2025-11-24 13:29:21','EM PRODUÇÃO'),(1004,105,30,5,'2025-04-20 11:00:00','2025-11-24 13:29:21','EM PRODUÇÃO'),(1005,101,10,1,'2024-11-01 10:00:00','2025-11-24 14:11:44','EM PRODUÇÃO');
/*!40000 ALTER TABLE `ORDENS_PRODUCAO` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `PRODUTOS`
--

DROP TABLE IF EXISTS `PRODUTOS`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `PRODUTOS` (
  `produto_id` int NOT NULL,
  `codigo_interno` varchar(10) NOT NULL,
  `nome_comercial` varchar(100) NOT NULL,
  `responsavel_tecnico` varchar(100) NOT NULL,
  `custo_producao` decimal(10,2) NOT NULL,
  PRIMARY KEY (`produto_id`),
  UNIQUE KEY `codigo_interno` (`codigo_interno`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `PRODUTOS`
--

LOCK TABLES `PRODUTOS` WRITE;
/*!40000 ALTER TABLE `PRODUTOS` DISABLE KEYS */;
INSERT INTO `PRODUTOS` VALUES (101,'SENS-001','Sensor de Temperatura Ultra','Ana Silva',15.50),(102,'PLC-10A','Placa de Circuito Mestre','Carlos Santos',45.90),(103,'MOD-WIFI','Módulo Smart Conexão Wi-Fi','Beatriz Costa',88.00),(104,'SENS-002','Sensor de Pressão Digital','Ana Silva',22.10),(105,'PLC-20B','Placa de Alimentação Auxiliar','Carlos Santos',30.00);
/*!40000 ALTER TABLE `PRODUTOS` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `VW_RESUMO_PRODUCAO`
--

DROP TABLE IF EXISTS `VW_RESUMO_PRODUCAO`;
/*!50001 DROP VIEW IF EXISTS `VW_RESUMO_PRODUCAO`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `VW_RESUMO_PRODUCAO` AS SELECT 
 1 AS `ordem_id`,
 1 AS `Produto`,
 1 AS `Custo_Estimado`,
 1 AS `Maquina`,
 1 AS `Setor_Maquina`,
 1 AS `Autorizador`,
 1 AS `data_inicio`,
 1 AS `data_conclusao`,
 1 AS `status_ordem`*/;
SET character_set_client = @saved_cs_client;

--
-- Final view structure for view `VW_RESUMO_PRODUCAO`
--

/*!50001 DROP VIEW IF EXISTS `VW_RESUMO_PRODUCAO`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `VW_RESUMO_PRODUCAO` AS select `OP`.`ordem_id` AS `ordem_id`,`P`.`nome_comercial` AS `Produto`,`P`.`custo_producao` AS `Custo_Estimado`,`M`.`nome_maquina` AS `Maquina`,`M`.`setor` AS `Setor_Maquina`,`F`.`nome_completo` AS `Autorizador`,`OP`.`data_inicio` AS `data_inicio`,`OP`.`data_conclusao` AS `data_conclusao`,`OP`.`status_ordem` AS `status_ordem` from (((`ORDENS_PRODUCAO` `OP` join `PRODUTOS` `P` on((`OP`.`produto_id` = `P`.`produto_id`))) join `MAQUINAS` `M` on((`OP`.`maquina_id` = `M`.`maquina_id`))) join `FUNCIONARIOS` `F` on((`OP`.`funcionario_autorizacao_id` = `F`.`funcionario_id`))) where (`OP`.`status_ordem` in ('EM PRODUÇÃO','FINALIZADA')) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-11-24 15:48:36
