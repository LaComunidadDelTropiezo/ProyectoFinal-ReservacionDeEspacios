CREATE DATABASE  IF NOT EXISTS `db_sistemareservaciondeespacios` /*!40100 DEFAULT CHARACTER SET utf8mb3 */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `db_sistemareservaciondeespacios`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: db_sistemareservaciondeespacios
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
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `espacio`
--

LOCK TABLES `espacio` WRITE;
/*!40000 ALTER TABLE `espacio` DISABLE KEYS */;
INSERT INTO `espacio` VALUES (1,'LABC-001','Laboratorio de computo A','Laboratorio de computo',40,21.913915,-102.316098),(2,'LABC-002','Laboratorio de computo B','Laboratorio de computo',50,21.913915,-102.316098),(3,'LABC-003','Laboratorio de computo C','Laboratorio de computo',54,21.913915,-102.316098),(4,'LABC-004','Laboratorio de Realidad Virtual D','Laboratorio de computo',10,21.913915,-102.316098),(5,'LABC-005','Laboratorio de computo E','Laboratorio de computo',54,21.913915,-102.316098),(6,'LABC-006','Laboratorio de computo MAC','Laboratorio de computo',30,21.913915,-102.316098),(7,'LABC-007','Laboratorio de computo 54-A','Laboratorio de computo',50,21.913663,-102.316326),(8,'LABC-008','Laboratorio de computo 54-B','Laboratorio de computo',50,21.913663,-102.316326),(9,'LABC-009','Laboratorio de computo 57','Laboratorio de computo',50,21.912447,-102.316302),(10,'LABC-010','Laboratorio de computo 203-A','Laboratorio de computo',36,21.910839,-102.316657),(11,'LABF-011','Laboratorio de Fisica 203-B','Laboratorio de fisica',24,21.910839,-102.316657),(12,'LABF-012','Laboratorio de Fisica 57','Laboratorio de fisica',32,21.912474,-102.316259),(13,'LABF-013','Laboratorio de Fisica 203-A','Laboratorio de computo',36,21.910839,-102.316657),(14,'LABQ-014','Laboratorio de Quimica 203-B','Laboratorio de quimica',16,21.910839,-102.316657),(15,'LABQ-015','Laboratorio de Quimica 23-A','Laboratorio de quimica',40,21.914783,-102.31639),(16,'LABQ-016','Laboratorio de Quimica 20-A','Laboratorio de quimica',32,21.915502,-102.316299),(17,'LABB-017','Laboratorio de Biologia 203-C','Laboratorio de biologia',28,21.910839,-102.316657),(18,'LABB-018','Laboratorio de Biologia 23-B','Laboratorio de biologia',32,21.914783,-102.31639),(19,'LABB-019','Laboratorio de Biologia 20-B','Laboratorio de biologia',32,21.915502,-102.316299),(20,'LABB-020','Laboratorio de Biologia 20-B','Laboratorio de biologia',32,21.912248,-102.316763),(21,'CUB-001','Cubiculo 1','Cubiculo',4,21.913021,-102.316763),(22,'CUB-002','Cubiculo 2','Cubiculo',4,21.913021,-102.316763),(23,'CUB-003','Cubiculo 3','Cubiculo',8,21.913021,-102.316763),(24,'CUB-004','Cubiculo 4','Cubiculo',8,21.913021,-102.316763),(25,'CUB-005','Cubiculo 5','Cubiculo',8,21.913021,-102.316763),(26,'CUB-006','Cubiculo 6','Cubiculo',8,21.913021,-102.316763),(27,'CUB-007','Cubiculo 7','Cubiculo',4,21.913021,-102.316763),(28,'CUB-008','Cubiculo 8','Cubiculo',4,21.913021,-102.316763),(29,'CUB-009','Cubiculo 9','Cubiculo',4,21.913021,-102.316763),(30,'CUB-010','Cubiculo 10','Cubiculo',12,21.913021,-102.316763),(31,'SUM-001','Salon de usos multiples edif. 3','Salon',48,21.914329,-102.314119),(32,'SUM-002','Salon de usos multiples edif. 4','Salon',48,21.914648,-102.314376),(33,'SUM-003','Salon de usos multiples edif. 16','Salon',40,21.915427,-102.315663),(34,'SUM-004','Salon de usos multiples edif. 13','Salon',32,21.915631,-102.315001),(35,'SUM-005','Salon de usos multiples edif. 12','Salon',32,21.915222,-102.314843),(36,'SUM-006','Salon de usos multiples edif. 10','Salon',40,21.914437,-102.314848),(37,'SUM-007','Salon de usos multiples edif. 17','Salon',28,21.915863,-102.315843),(38,'SUM-008','Salon de usos multiples edif. 29','Salon',48,21.914496,-102.31697),(39,'CAB-001','Cancha de Baloncesto','Cancha deportiva',20,21.914461,-102.320712),(40,'CAF-001','Cancha de Futbol','Cancha deportiva',200,21.914087,-102.32009);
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
) ENGINE=InnoDB AUTO_INCREMENT=41 DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usuarios`
--

LOCK TABLES `usuarios` WRITE;
/*!40000 ALTER TABLE `usuarios` DISABLE KEYS */;
INSERT INTO `usuarios` VALUES (1,'Pepe','Martinez','ejemplo@edu.uni.com','password','Usuario',NULL),(2,'Luis','Miguel','ejemplo1@gmail.com','$2b$10$j/nkxh5TTzwoJtbmz9UVHeiY7mzGVbbM4tEme9g/bKIGe/AwfZteS','Usuario',NULL),(3,'Juan','Gabriel','ejemplo3@gmail.com','$2b$10$ZX4bu8v1mepDaapaGXD.4O2Bc8SgzU7xJafJZXJtIWR9AGSj/pE.2','Usuario',NULL),(4,'Alejandra','Guzman','ejemplo4@gmail.com','$2b$10$RNuiHVeWFTNORGyZHRtbdOtu1XU5oVBqQjPX67wf5PnVpRumOEKdy','Usuario',NULL),(5,'Vicente','Fernandez','ejemplo5@gmail.com','$2b$10$Y9H4M98DQ3j7JTaHbnVjt.JrOi7OdhVr/d8Pu.qh29kZP7n/2CNHW','Usuario',NULL),(6,'Diego','Velazques','ejemplo6@gmail.com','$2b$10$PVgUJ7NF0p1YFjd8hQoAjuqM5lFUcOhvSq0NGfXIrfapudMKnj0d.','Usuario',NULL),(7,'Alejandro','Torres','ejemplo7@gmail.com','$2b$10$zBcFKKJOkBRZQ1y4HSa3TOkhsHOxW.h.lDKcbCSyRDCttyLwY7ikK','Usuario',NULL),(8,'Maria Teresa','Dolores Villa','ejemplo8@gmail.com','$2b$10$PZKwkOLN9uz5flf0p1PewO..O8fSiAvQbLvevD.bB/1.XVfYHrGR.','Usuario',NULL),(9,'Jose Maria','Perez Gonzales','ejemplo9@gmail.com','$2b$10$K8DX58ifW9bd2bzWA88r3ej1NNRmBaK.tpbSLsXEPxsBZ9pdvdKl.','Usuario',NULL),(10,'Fernando','Garcia','ejemplo10@gmail.com','$2b$10$coYb/SmmnUvNuk9gPT8wGOkKzrdvJ1Z0QHC8VoGcqozX4x0jLyWgK','Usuario',NULL),(11,'Angel','Lomas Lopez','ejemplo11@gmail.com','$2b$10$seOHjgc6QLQquXVoSrRwaufKmKU7zt3t1dZDn45L48vyQisCbe4T2','Usuario',NULL),(12,'Angel Oziel','Diaz de Leon','ejemplo12@gmail.com','$2b$10$7LcmPbYEBzML0hUZ4ZfeTOPOtxQLiZidBSzGccC7gSg/m1wsWJvLq','Administrador',NULL),(13,'Fernando','Davalos Gutierrez','ejemplo13@gmail.com','$2b$10$.ltr1Iti7e94/QxpYwhUnuQMgCRc7WSk8TxyV7QUHdLgKkdBRiJBq','Administrador',NULL),(14,'Diego Emilio','Venegas Flores','ejemplo14@gmail.com','$2b$10$mLj7XtEvrOJ4kdIoMux5iei0D4cSP0FnSWfnAWqNlItGOfEpVZYE.','Administrador',NULL),(15,'Adriano Elijah','Domiguez Estrada','ejemplo15@gmail.com','$2b$10$V6k2eRb3EO7UQoiVaEgWZeBurTN3m2RXIoRWQHMr2xF8fIppXN5Ei','Administrador',NULL),(16,'Irving','Cardona Camacho','ejemplo16@gmail.com','$2b$10$Z/ev4ZNvERCdr8bL0qEEf.iDSmSR.tBbsOeLSYRIK0gClr.ilW.16','Administrador',NULL),(17,'Josefina','Rodrigo Almeria','ejemplo17@gmail.com','$2b$10$PjmD6eSH5j4/wGR2sL8YB.9EFHWLhc46ogg3uchipxrBxNnNZkm9C','Usuario',NULL),(18,'Angela','Celeste Robles','ejemplo18@gmail.com','$2b$10$4A6kCsEDDKTObR9C0o/chOvrkr0lAcp2q2/l7DzXZBaM5htP1TavW','Usuario',NULL),(19,'Sara','Rosario','ejemplo19@gmail.com','$2b$10$jA/a7mSDisJGuRB1y5/w8OVCDklKZJzZY5ywt118kpXeDW9uz8g0O','Usuario',NULL),(20,'Teresa','Querencia','ejemplo20@gmail.com','$2b$10$hJ9tz6immt4toGu53BU/A.UIXxjCqd4w6en3uo3K3KkNdxBwMfezy','Usuario',NULL),(21,'Lizeth','Solano','ejemplo21@gmail.com','$2b$10$ToWueVIrmEVxiD8qbhZgR.btMYDkeM/FSjBMJALLM2/fUaOxPp1gm','Usuario',NULL),(22,'Yazmin','Gonzales Torres','ejemplo22@gmail.com','$2b$10$sQzlOXTPHnRn.n4XFEdhUeILFw7hPwAw1XWhTQPRZVk8KdoK2gAE2','Usuario',NULL),(23,'Dereck','McDonald','ejemplo23@gmail.com','$2b$10$06o.DvmjgPP6n9EkOsYm8OejR6LEjrDMBlK1SmMuaxqNfFcI36vA2','Usuario',NULL),(24,'Juan','Nevero','ejemplo24@gmail.com','$2b$10$u1b5lfMGf43n.vInZh548eqXi.6D5kjcWdpZAzKBnt7.tAIxcVDNm','Usuario',NULL),(25,'Humberto','de Jesus','ejemplo25@gmail.com','$2b$10$TAQHmuHDHjHNQu25kSUDzu2Gr1c23oGd2/3oV3rYMQK0S0KUS1fzC','Usuario',NULL),(26,'Octavio','Paz','ejemplo26@gmail.com','$2b$10$Ex3oBiX3AhyKpgyNQ48OsOUKgkoth3BlnfyWqm9xIhjl7dofz43Ce','Usuario',NULL),(27,'Hector','Guerrero Villa','ejemplo27@gmail.com','$2b$10$ISiXDA6eZX9Mqf0F6SPuAeIK6qt.D4.rK7Du5oqHb06t5LdMruXWK','Usuario',NULL),(28,'Jorge','Salvador de Villa','ejemplo28@gmail.com','$2b$10$08tTIfcbF8Z96nWvHESWHehHfVt6G/qnKWa2K8hLNCZM0qqvsZdW.','Usuario',NULL),(29,'Georgina','Salazar Partida','ejemplo29@gmail.com','$2b$10$O7itZYR7zJw.f23bX2jSeuX4YJzmzjsD2fCp.o14NwgCFzNjWVmSG','Usuario',NULL),(30,'Geronimo','Alfajar','ejemplo30@gmail.com','$2b$10$cL6hFzTpuIymsu1R4f3Xv.zYnFZXjJhPYSZ5Z9X9brY7ruf6PWHPW','Usuario',NULL),(31,'Geronimo','Partas','ejemplo31@gmail.com','$2b$10$P.gikp4CPu6MGVHbw5x.9uLA0YrE6g6PjzcTzyynIlQCFTyg59Hzu','Usuario',NULL),(32,'Polk','Jameson','ejemplo32@gmail.com','$2b$10$vCM48ABNEqQvUSUZr/mp1.CxR0a.djlY1wNXD7N1XK7OZgFZctMhS','Usuario',NULL),(33,'Katy','Suarez','ejemplo33@gmail.com','$2b$10$21FfjEOKyVLtwz1iOosVu.1ZBjDKFdHVKPsFsxRObJ14LwjCJungW','Usuario',NULL),(34,'Juana','de Arco','ejemplo34@gmail.com','$2b$10$TNDq9zUY9Ly5gE7Wj/pDUejD4Cks3OdVZei5jHY4PkpYKxqcoDn8y','Usuario',NULL),(35,'Luisa','Zacatecana','ejemplo35@gmail.com','$2b$10$jQj9gqo32Wlq1IITpso.9O3epVjPDsXMLJsFXxgms61DPW6Rz04c2','Usuario',NULL),(36,'Luisa','Tabasqueña','ejemplo36@gmail.com','$2b$10$3ZjRkbqqGFYNgaUJtR3xzuRHg.a3X5RGgOLVBAU3r.qddjZLQBKya','Usuario',NULL),(37,'Fernando','Tabasqueña','ejemplo37@gmail.com','$2b$10$zEv0tM4NWD4nZf/rf6zenuxMIV/.d.Tw.BtMYjZ5WrYB334ltqt.O','Usuario',NULL),(38,'Angel','Aguilar','ejemplo38@gmail.com','$2b$10$KLP0nEM8s8cezxCbiDn1AeV9Ru8lsqIQOgUHS8LNFMGaw4rAkR.B2','Usuario',NULL),(39,'Boudeque','Bulevar','ejemplo39@gmail.com','$2b$10$I7PB4v8JU4dqKmPAsAEyeuuCHvBSARh36qH9WqY/KlRoIFzeiu9o2','Usuario',NULL),(40,'Juan Carlos','Bodoque','ejemplo40@gmail.com','$2b$10$UETOsvAuIN9WENosi8.gbuje3VLxh0jjZVJBLoHiMAuDTrK1Rltie','Usuario',NULL);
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

-- Dump completed on 2026-12-03  0:31:43
