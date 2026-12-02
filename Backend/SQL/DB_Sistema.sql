-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: db_sistemareservaciondeespacios
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Table structure for table `espacio`
--

CREATE DATABASE IF NOT EXISTS db_sistemareservaciondeespacios
  DEFAULT CHARACTER SET utf8mb4;
USE db_sistemareservaciondeespacios;

DROP TABLE IF EXISTS `espacio`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `espacio` (
  `idEspacio` int NOT NULL AUTO_INCREMENT,
  `codigo` varchar(10) NOT NULL,
  `nombre` varchar(45) NOT NULL DEFAULT 'Sin nombre',
  `tipo` varchar(45) NOT NULL DEFAULT 'Sin tipo',
  `capacidad` int NOT NULL DEFAULT '0',
  `longitud` double DEFAULT NULL,
  `latitud` double DEFAULT NULL,
  PRIMARY KEY (`idEspacio`),
  UNIQUE KEY `codigo_UNIQUE` (`codigo`)
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `espacio`
--

LOCK TABLES `espacio` WRITE;
/*!40000 ALTER TABLE `espacio` DISABLE KEYS */;
INSERT INTO `espacio` VALUES (1,'LABC-001','Laboratorio de computo A','Laboratorio de computo',40,21.91315,-102.316098),(2,'LABC-002','Laboratorio de computo B','Laboratorio de computo',50,21.913915,-102.316098),(3,'LABC-003','Laboratorio de computo C','Laboratorio de computo',54,21.913915,-102.316098),(4,'LABC-004','Laboratorio de Realidad Virtual D','Laboratorio de computo',10,21.913915,-102.316098),(5,'LABC-005','Laboratorio de computo E','Laboratorio de computo',54,21.913915,-102.316098),(6,'LABC-006','Laboratorio de computo MAC','Laboratorio de computo',30,21.913915,-102.316098),(7,'LABC-007','Laboratorio de computo 54-A','Laboratorio de computo',50,21.913663,-102.316326),(8,'LABC-008','Laboratorio de computo 54-B','Laboratorio de computo',50,21.913663,-102.316326),(9,'LABC-009','Laboratorio de computo 57','Laboratorio de computo',50,21.912447,-102.316302),(10,'LABC-010','Laboratorio de computo 203-A','Laboratorio de computo',36,21.910839,-102.316657),(11,'LABF-011','Laboratorio de Fisica 203-B','Laboratorio de fisica',24,21.910839,-102.316657);
/*!40000 ALTER TABLE `espacio` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prestamo`
--

DROP TABLE IF EXISTS `prestamo`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `prestamo` (
  `idPrestamo` int NOT NULL AUTO_INCREMENT,
  `codigo` varchar(10) NOT NULL,
  `estado` enum('Pendiente','Aceptado','En proceso','Finalizado') NOT NULL,
  `fechaInicio` date NOT NULL,
  `fechaFin` date NOT NULL,
  `horarioInicio` time DEFAULT '00:00:00',
  `horarioFin` time DEFAULT '00:00:00',
  `Espacio_idEspacio` int NOT NULL,
  `Usuarios_idUsuarios` int NOT NULL,
  PRIMARY KEY (`idPrestamo`),
  UNIQUE KEY `codigo_UNIQUE` (`codigo`),
  KEY `fk_Prestamo_Espacio_idx` (`Espacio_idEspacio`),
  KEY `fk_Prestamo_Usuarios1_idx` (`Usuarios_idUsuarios`),
  CONSTRAINT `fk_Prestamo_Espacio` FOREIGN KEY (`Espacio_idEspacio`) REFERENCES `espacio` (`idEspacio`) ON DELETE RESTRICT ON UPDATE CASCADE,
  CONSTRAINT `fk_Prestamo_Usuarios1` FOREIGN KEY (`Usuarios_idUsuarios`) REFERENCES `usuarios` (`idUsuarios`) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prestamo`
--

LOCK TABLES `prestamo` WRITE;
/*!40000 ALTER TABLE `prestamo` DISABLE KEYS */;
INSERT INTO `prestamo` VALUES (1,'PREST-001','Pendiente','2026-11-13','2026-12-31','09:00:00','10:00:00',1,1);
/*!40000 ALTER TABLE `prestamo` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `usuarios`
--

DROP TABLE IF EXISTS `usuarios`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `usuarios` (
  `idUsuarios` int NOT NULL AUTO_INCREMENT,
  `nombre` varchar(45) DEFAULT NULL,
  `apellidos` varchar(45) DEFAULT NULL,
  `email` varchar(45) NOT NULL,
  `password` varchar(255) NOT NULL,
  `rol` enum('Administrador','Usuario') DEFAULT 'Usuario',
  `imagenPerfil` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`idUsuarios`),
  UNIQUE KEY `email_UNIQUE` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuarios`
--

LOCK TABLES `usuarios` WRITE;
/*!40000 ALTER TABLE `usuarios` DISABLE KEYS */;
INSERT INTO `usuarios` VALUES (1,'Pepe','Martinez','ejemplo@edu.uni.com','password','Usuario',NULL);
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

-- Dump completed on 2026-11-30 12:00:02
