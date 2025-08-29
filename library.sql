CREATE DATABASE  IF NOT EXISTS `library` /*!40100 DEFAULT CHARACTER SET utf8mb3 */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `library`;
-- MySQL dump 10.13  Distrib 8.0.30, for Win64 (x86_64)
--
-- Host: localhost    Database: library
-- ------------------------------------------------------
-- Server version	8.0.30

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
-- Table structure for table `book`
--

DROP TABLE IF EXISTS `book`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `book` (
  `idBook` int NOT NULL,
  `BookName` varchar(45) NOT NULL,
  `author` varchar(45) NOT NULL,
  `publisherYear` int NOT NULL,
  `Language` varchar(20) NOT NULL,
  `User_idUser` int NOT NULL,
  PRIMARY KEY (`idBook`,`User_idUser`),
  KEY `fk_Book_User1_idx` (`User_idUser`),
  CONSTRAINT `fk_Book_User1` FOREIGN KEY (`User_idUser`) REFERENCES `user` (`idUser`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `book`
--

LOCK TABLES `book` WRITE;
/*!40000 ALTER TABLE `book` DISABLE KEYS */;
/*!40000 ALTER TABLE `book` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `login`
--

DROP TABLE IF EXISTS `login`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `login` (
  `Password` varchar(45) NOT NULL,
  `User_idUser` int NOT NULL,
  PRIMARY KEY (`Password`,`User_idUser`),
  KEY `fk_Login_User1_idx` (`User_idUser`),
  CONSTRAINT `fk_Login_User1` FOREIGN KEY (`User_idUser`) REFERENCES `user` (`idUser`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `login`
--

LOCK TABLES `login` WRITE;
/*!40000 ALTER TABLE `login` DISABLE KEYS */;
/*!40000 ALTER TABLE `login` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `member`
--

DROP TABLE IF EXISTS `member`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `member` (
  `idMember` int NOT NULL,
  `MemberName` varchar(45) NOT NULL,
  `NIC` varchar(12) NOT NULL,
  `Gender` varchar(10) NOT NULL,
  `Occupation` varchar(20) NOT NULL,
  `Address` varchar(45) NOT NULL,
  `TelephoneNo` int NOT NULL,
  `User_idUser` int NOT NULL,
  `Book_idBook` int NOT NULL,
  PRIMARY KEY (`idMember`,`User_idUser`,`Book_idBook`),
  KEY `fk_Member_User_idx` (`User_idUser`),
  KEY `fk_Member_Book1_idx` (`Book_idBook`),
  CONSTRAINT `fk_Member_Book1` FOREIGN KEY (`Book_idBook`) REFERENCES `book` (`idBook`),
  CONSTRAINT `fk_Member_User` FOREIGN KEY (`User_idUser`) REFERENCES `user` (`idUser`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `member`
--

LOCK TABLES `member` WRITE;
/*!40000 ALTER TABLE `member` DISABLE KEYS */;
/*!40000 ALTER TABLE `member` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `membershipcard`
--

DROP TABLE IF EXISTS `membershipcard`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `membershipcard` (
  `idMemberShipCard` int NOT NULL,
  `ExpireDate` date NOT NULL,
  `Member_idMember` int NOT NULL,
  `Member_User_idUser` int NOT NULL,
  PRIMARY KEY (`idMemberShipCard`,`Member_idMember`,`Member_User_idUser`),
  KEY `fk_MemberShipCard_Member1_idx` (`Member_idMember`,`Member_User_idUser`),
  CONSTRAINT `fk_MemberShipCard_Member1` FOREIGN KEY (`Member_idMember`, `Member_User_idUser`) REFERENCES `member` (`idMember`, `User_idUser`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `membershipcard`
--

LOCK TABLES `membershipcard` WRITE;
/*!40000 ALTER TABLE `membershipcard` DISABLE KEYS */;
/*!40000 ALTER TABLE `membershipcard` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `user`
--

DROP TABLE IF EXISTS `user`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `user` (
  `idUser` int NOT NULL,
  `UserName` varchar(45) NOT NULL,
  `NIC` varchar(12) NOT NULL,
  `Gender` varchar(20) NOT NULL,
  `Email` varchar(45) NOT NULL,
  `TelephoneNo` int NOT NULL,
  `Address` varchar(45) NOT NULL,
  PRIMARY KEY (`idUser`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `user`
--

LOCK TABLES `user` WRITE;
/*!40000 ALTER TABLE `user` DISABLE KEYS */;
/*!40000 ALTER TABLE `user` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2024-11-21  2:19:34
