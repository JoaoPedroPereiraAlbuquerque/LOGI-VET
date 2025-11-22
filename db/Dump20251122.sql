-- MySQL dump 10.13  Distrib 8.0.42, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: logivet
-- ------------------------------------------------------
-- Server version	8.0.42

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
-- Table structure for table `atendimentos`
--

DROP TABLE IF EXISTS `atendimentos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `atendimentos` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nome_animal` varchar(100) NOT NULL,
  `especie` varchar(50) NOT NULL,
  `professor` varchar(100) NOT NULL,
  `data_atendimento` datetime DEFAULT CURRENT_TIMESTAMP,
  `data_cadastro` datetime DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=50 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `atendimentos`
--

LOCK TABLES `atendimentos` WRITE;
/*!40000 ALTER TABLE `atendimentos` DISABLE KEYS */;
INSERT INTO `atendimentos` VALUES (44,'zeus','Cães','Pedro Albuquerque','2025-06-14 11:34:54','2025-06-14 00:00:00'),(46,'a','Cães','João Pedro Pereira Albuquerque','2025-06-15 22:11:51','2025-06-15 00:00:00'),(47,'a','Cães','João Pedro Pereira Albuquerque','2025-06-15 22:11:53','2025-06-15 00:00:00'),(48,'a','Cães','João Pedro Pereira Albuquerque','2025-06-15 22:11:54','2025-06-15 00:00:00'),(49,'a','Cães','João Pedro Pereira Albuquerque','2025-06-15 22:12:02','2025-06-15 00:00:00');
/*!40000 ALTER TABLE `atendimentos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `log_registro`
--

DROP TABLE IF EXISTS `log_registro`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `log_registro` (
  `id` int NOT NULL AUTO_INCREMENT,
  `data_registro` date NOT NULL,
  `horario` time NOT NULL,
  `professor` varchar(100) DEFAULT NULL,
  `animal` varchar(100) DEFAULT NULL,
  `especie` varchar(100) DEFAULT NULL,
  `responsavel` varchar(100) DEFAULT NULL,
  `produtos` text,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `log_registro`
--

LOCK TABLES `log_registro` WRITE;
/*!40000 ALTER TABLE `log_registro` DISABLE KEYS */;
INSERT INTO `log_registro` VALUES (8,'2025-06-10','19:40:27','João Pedro','Andre','Equinos','','ÁGUA PRA INJETÁVEIS - 1;agulha 13 x 0,45 - 1;agulha 40 x 16 - 1;agulha 30 x 0,8 - 1;fio sutura NYLON 1 - 1;CLORETO DE POTÁSSIO 10% 10ML - 1;fio sutura VICRYL 1 (Ácido Poli.) - 1'),(9,'2025-06-10','19:44:33','João Pedro','a','Cães','','ÁGUA PRA INJETÁVEIS - 1;CLORETO DE POTÁSSIO 10% 10ML - 3;Dipirona Mono Hidr.(ampolha) - 1'),(10,'2025-06-10','19:45:01','João Pedro','a','Cães','','CLORETO DE POTÁSSIO 10% 10ML - 3;ÁGUA PRA INJETÁVEIS - 2;fio sutura NYLON 0 - 1;Dipirona Mono Hidr.(ampolha) - 1;fio sutura VICRYL 1 (Ácido Poli.) - 1'),(11,'2025-06-10','22:39:56','Raí Lugano','Agustinho','Gatos','','ÁGUA PRA INJETÁVEIS - 4;EQUIPO MACROGOTAS - 6;Dipirona Mono Hidr.(ampolha) - 2;CLORETO DE POTÁSSIO 10% 10ML - 2;SONDA URETRAL P GATOS 4 - 2;LAMINA DE BISTURI 15 - 2'),(12,'2025-06-12','15:49:07','João Pedro Pereira Albuquerque','a','Cães','','ÁGUA PRA INJETÁVEIS - 1;agulha 13 x 0,45 - 1'),(13,'2025-06-14','00:01:36','João Pedro Pereira Albuquerque','a','Cães','','andre - 2'),(14,'2025-06-14','11:33:54','João Pedro Pereira Albuquerque','a','Cães','','agulha 13 x 0,45 - 3;ÁGUA PRA INJETÁVEIS - 4;CEFTRIAXONA - 3;agulha 40 x 16 - 1'),(15,'2025-06-14','13:00:00','João Pedro Pereira Albuquerque','a','Cães','','andre - 3');
/*!40000 ALTER TABLE `log_registro` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `produtos`
--

DROP TABLE IF EXISTS `produtos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `produtos` (
  `id` int NOT NULL AUTO_INCREMENT,
  `codigo_barras` varchar(100) DEFAULT NULL,
  `nome` varchar(255) NOT NULL,
  `validade` date DEFAULT NULL,
  `quantidade` int DEFAULT NULL,
  `unidade_medida` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `codigo_barras` (`codigo_barras`)
) ENGINE=InnoDB AUTO_INCREMENT=273 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `produtos`
--

LOCK TABLES `produtos` WRITE;
/*!40000 ALTER TABLE `produtos` DISABLE KEYS */;
INSERT INTO `produtos` VALUES (1,'7898157724824','agulha 13 x 0,45',NULL,73,NULL),(2,'7898259491297','agulha 20 x 0,55',NULL,37,NULL),(3,'7899780136107','agulha 25 x 0,7',NULL,37,NULL),(4,'7899780159137','agulha 25 x 0,8',NULL,21,NULL),(5,NULL,'agulha 30 x 0,7',NULL,52,NULL),(6,'78909762','agulha 30 x 0,8',NULL,37,NULL),(7,'7898259491457','agulha 40 x 12',NULL,31,NULL),(8,'78909724','agulha 40 x 16',NULL,45,NULL),(9,'7898599571031','lâminas de vidro 50',NULL,1,NULL),(10,NULL,'Agemoxi(amoxilina)',NULL,1,NULL),(11,NULL,'Aliv V',NULL,1,NULL),(12,NULL,'Hyfren(epinefrina)',NULL,24,NULL),(13,NULL,'Dipirona(D-500)',NULL,1,NULL),(14,NULL,'Febrax',NULL,1,NULL),(15,NULL,'Dipirona Mono Hidr.(ampolha)',NULL,18,NULL),(16,'7898416702280','Biodex 50ML',NULL,1,NULL),(17,NULL,'Dexamestrasona(ampolha)',NULL,16,NULL),(18,NULL,'enrofloxacina 10%',NULL,1,NULL),(19,NULL,'enrofloxacina 2,50%',NULL,1,NULL),(20,NULL,'maxicam 2%',NULL,1,NULL),(21,NULL,'maxicam 0,20%',NULL,1,NULL),(22,NULL,'fio sutura NYLON 0',NULL,24,NULL),(23,NULL,'fio sutura NYLON 1',NULL,15,NULL),(24,NULL,'fio sutura NYLON 2-0',NULL,0,NULL),(25,'7898652374302','fio sutura NYLON 3-0',NULL,18,NULL),(26,'7899825716639','fio sutura VICRYL 0',NULL,9,NULL),(27,'7899825719944','fio sutura VICRYL 1 (Ácido Poli.)',NULL,4,NULL),(28,'7899825719784','fio sutura VICRYL 2',NULL,1,NULL),(29,'7899825705855','fio sutura VICRYL 2-0(Ácido Poli.)',NULL,4,NULL),(30,'7899825716493','fio sutura VICRYL 3-0',NULL,6,NULL),(31,NULL,'fio sutura VICRYL 2-0(Poliglecaprone)',NULL,5,NULL),(32,NULL,'fio sutura VICRYL 3-0(Poliglecaprone)',NULL,22,NULL),(33,NULL,'fio sutura VICRYL 1 (Poliglecaprone)',NULL,1,NULL),(34,'7898157729447','fio sutura VICRYL 1 (poliglicólico)',NULL,12,NULL),(35,NULL,'buscofini INJ',NULL,1,NULL),(36,NULL,'Borgal INJ',NULL,0,NULL),(37,NULL,'Imidocarb INJ',NULL,1,NULL),(38,'7896014688128','Aproprina',NULL,13,NULL),(39,NULL,'FUROSEMIDA INJ',NULL,10,NULL),(40,NULL,'METOCLOPRAMIDA INJ.',NULL,10,NULL),(41,'7898470684157','ONDANSETRONA INJ',NULL,13,NULL),(42,NULL,'PROMETAZIA',NULL,7,NULL),(43,NULL,'PLUG ADAPTADOR PRN',NULL,4,NULL),(44,'7898157723407','ESCALPE 19G',NULL,13,NULL),(45,'7899780154491','ESCALPE 21G',NULL,11,NULL),(46,'7498357726767','ESCALPE 23G',NULL,7,NULL),(47,'7898614930652','ESCALPE 25G',NULL,7,NULL),(48,NULL,'LAMINA DE GILETE',NULL,11,NULL),(49,NULL,'LAMINA DE BISTURI 15',NULL,65,NULL),(50,NULL,'LAMINA DE BISTURI 24',NULL,61,NULL),(51,NULL,'BIONEW INJ',NULL,1,NULL),(52,NULL,'ORNITIL',NULL,1,NULL),(53,'11111','AMINOFILINA INJ','2026-07-22',20,NULL),(54,NULL,'SUCRAFALTO 2G',NULL,3,NULL),(55,NULL,'ÁCIDO TRANEXÂMICO 50MG',NULL,1,NULL),(56,'7899470806259','RIFAMACINA 20ML',NULL,2,NULL),(57,NULL,'MONOVIN A, B1, K 20 ML',NULL,3,NULL),(58,'5703188233691','SONDA URETRAL P GATOS',NULL,11,NULL),(59,'7898652374661','SONDA URETRAL P GATOS 4',NULL,17,NULL),(60,'7899780140319','SONDA URETRAL 6',NULL,8,NULL),(61,'7549371','SONDA URETRAL 8',NULL,5,NULL),(62,'7898487860575','SONDA URETAL 10',NULL,6,NULL),(63,'7898451970057','SONDA URETAL 12',NULL,10,NULL),(64,NULL,'CL. DE SÓDIO 20%',NULL,0,NULL),(65,'7898166040328','ÁGUA PRA INJETÁVEIS','2025-06-17',30,NULL),(66,'7897406112641','CEFTRIAXONA',NULL,1,NULL),(67,'7896014688630','OMEPRAZOL SÓDICO',NULL,10,NULL),(68,'7898361700034','GLICOSE 50% 10ML',NULL,31,NULL),(69,'7898415824112','CLORETO DE POTÁSSIO 10% 10ML',NULL,22,NULL),(70,'7898468477617','SONDA URETAL 14',NULL,14,NULL),(71,'7898487860612','SONDA URETAL 18',NULL,17,NULL),(72,'7898487860322','SONDA NOSAG LONGA 4',NULL,1,NULL),(73,'7899780140197','SONDA NOSAG LONGA 6',NULL,9,NULL),(74,'7898451970408','SONDA NOSAG LONGA 8',NULL,10,NULL),(75,'7898451970415','SONDA NOSAG LONGA 10',NULL,10,NULL),(76,'7899780140241','SONDA NOSAG LONGA 12',NULL,11,NULL),(77,NULL,'METRANIDAZOL INJ',NULL,20,NULL),(78,NULL,'MEGACILIN INJ (PENFORT )',NULL,1,NULL),(79,NULL,'EQUIPALAZONE INJ',NULL,3,NULL),(80,NULL,'FLUNIXIN',NULL,2,NULL),(81,'7898487860711','SONDA RETAL 16',NULL,8,NULL),(82,'7842826010190','SIRINGA 1ML',NULL,23,NULL),(83,'7842826600018','SIRINGA 60ML',NULL,4,NULL),(84,'7842826030303','SIRINGA 3ML',NULL,50,NULL),(85,'7842826050301','SIRINGA 5ML',NULL,31,NULL),(86,'7842826100112','SERINGA 10ML',NULL,40,NULL),(87,'7908630600252','SERINGA 20 ML',NULL,25,NULL),(88,'7897889122304','EQUIPO MACROGOTAS',NULL,12,NULL),(89,'7898652370465','EQUIPO MICROGOTAS',NULL,32,NULL),(269,'111111111111111111111111','andre','2026-03-11',106,NULL),(272,'11111111','aaa','2021-02-11',12,NULL);
/*!40000 ALTER TABLE `produtos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `produtos_atendimentos`
--

DROP TABLE IF EXISTS `produtos_atendimentos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `produtos_atendimentos` (
  `id` int NOT NULL AUTO_INCREMENT,
  `atendimento_id` int NOT NULL,
  `produto_id` int NOT NULL,
  `quantidade_utilizada` int NOT NULL,
  PRIMARY KEY (`id`),
  KEY `atendimento_id` (`atendimento_id`),
  KEY `produto_id` (`produto_id`),
  CONSTRAINT `produtos_atendimentos_ibfk_1` FOREIGN KEY (`atendimento_id`) REFERENCES `atendimentos` (`id`),
  CONSTRAINT `produtos_atendimentos_ibfk_2` FOREIGN KEY (`produto_id`) REFERENCES `produtos` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=98 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `produtos_atendimentos`
--

LOCK TABLES `produtos_atendimentos` WRITE;
/*!40000 ALTER TABLE `produtos_atendimentos` DISABLE KEYS */;
INSERT INTO `produtos_atendimentos` VALUES (94,44,65,1),(96,46,65,4),(97,46,1,4);
/*!40000 ALTER TABLE `produtos_atendimentos` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `professores`
--

DROP TABLE IF EXISTS `professores`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `professores` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(255) NOT NULL,
  `especialidade` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `professores`
--

LOCK TABLES `professores` WRITE;
/*!40000 ALTER TABLE `professores` DISABLE KEYS */;
INSERT INTO `professores` VALUES (4,'Rafael Borges','Veterinario'),(5,'Raí Lugano','Banco'),(6,'João Pedro Pereira Albuquerque','Veterinario'),(7,'pedro','a'),(8,'Pedro Albuquerque','Veterinario');
/*!40000 ALTER TABLE `professores` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuarios`
--

DROP TABLE IF EXISTS `usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuarios` (
  `id` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `senha` varchar(255) NOT NULL,
  `funcao` enum('Administrador','Estoquista') DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=3 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuarios`
--

LOCK TABLES `usuarios` WRITE;
/*!40000 ALTER TABLE `usuarios` DISABLE KEYS */;
INSERT INTO `usuarios` VALUES (1,'Joao Pedro Pereira','joaopedro06@gmail.com','Allbuquerque12!','Estoquista'),(2,'pedro','pedroa@gmail.com','12345','Estoquista');
/*!40000 ALTER TABLE `usuarios` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2025-11-22 14:56:50
