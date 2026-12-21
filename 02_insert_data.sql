-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: ecommerce_analytics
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
-- Dumping data for table `categories`
--

LOCK TABLES `categories` WRITE;
/*!40000 ALTER TABLE `categories` DISABLE KEYS */;
INSERT INTO `categories` VALUES (1,'Electronics','Electronic devices and accessories'),(2,'Clothing','Men and women clothing'),(3,'Books','Educational and fictional books'),(4,'Home Appliances','Household electronic appliances'),(5,'Sports','Sports equipment and accessories');
/*!40000 ALTER TABLE `categories` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `customers`
--

LOCK TABLES `customers` WRITE;
/*!40000 ALTER TABLE `customers` DISABLE KEYS */;
INSERT INTO `customers` VALUES (1,'Rahul','Sharma','rahul@gmail.com','9876543210','Hyderabad','Telangana','2026-12-11 05:04:50'),(2,'Priya','Reddy','priya@gmail.com','9876543211','Vijayawada','Andhra Pradesh','2026-12-11 05:04:50'),(3,'Arjun','Kumar','arjun@gmail.com','9876543212','Bangalore','Karnataka','2026-12-11 05:04:50'),(4,'Sneha','Patel','sneha@gmail.com','9876543213','Mumbai','Maharashtra','2026-12-11 05:04:50'),(5,'Kiran','Rao','kiran@gmail.com','9876543214','Chennai','Tamil Nadu','2026-12-11 05:04:50'),(6,'Ananya','Verma','ananya@gmail.com','9876543215','Delhi','Delhi','2026-12-11 05:04:50'),(7,'Vikram','Singh','vikram@gmail.com','9876543216','Pune','Maharashtra','2026-12-11 05:04:50'),(8,'Divya','Nair','divya@gmail.com','9876543217','Kochi','Kerala','2026-12-11 05:04:50'),(9,'Suresh','Reddy','suresh@gmail.com','9876543218','Guntur','Andhra Pradesh','2026-12-11 05:04:50'),(10,'Meera','Joshi','meera@gmail.com','9876543219','Jaipur','Rajasthan','2026-12-11 05:04:50');
/*!40000 ALTER TABLE `customers` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `order_items`
--

LOCK TABLES `order_items` WRITE;
/*!40000 ALTER TABLE `order_items` DISABLE KEYS */;
INSERT INTO `order_items` VALUES (1,1,1,1,55000.00),(2,1,3,2,1500.00),(3,2,4,3,599.00),(4,2,7,1,499.00),(5,3,2,1,25000.00),(6,3,8,2,699.00),(7,4,5,2,1299.00),(8,4,6,1,2499.00),(9,5,10,1,28000.00),(10,5,12,1,8500.00),(11,6,9,2,899.00),(12,6,14,2,900.00),(13,7,11,1,22000.00),(14,7,15,1,1200.00),(15,8,13,2,1800.00),(16,8,14,1,900.00),(17,9,1,1,55000.00),(18,9,7,2,499.00),(19,10,3,1,1500.00),(20,10,4,2,599.00),(21,11,2,1,25000.00),(22,11,5,1,1299.00),(23,12,8,1,699.00),(24,12,9,1,899.00),(25,13,6,1,2499.00),(26,14,10,1,28000.00),(27,14,13,1,1800.00),(28,15,15,2,1200.00);
/*!40000 ALTER TABLE `order_items` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `orders`
--

LOCK TABLES `orders` WRITE;
/*!40000 ALTER TABLE `orders` DISABLE KEYS */;
INSERT INTO `orders` VALUES (1,1,'2026-01-04 18:30:00','Delivered'),(2,2,'2026-01-06 18:30:00','Delivered'),(3,3,'2026-01-09 18:30:00','Shipped'),(4,4,'2026-01-11 18:30:00','Processing'),(5,5,'2026-01-14 18:30:00','Delivered'),(6,1,'2026-01-17 18:30:00','Delivered'),(7,6,'2026-01-19 18:30:00','Pending'),(8,7,'2026-01-21 18:30:00','Delivered'),(9,8,'2026-01-24 18:30:00','Shipped'),(10,9,'2026-01-27 18:30:00','Delivered'),(11,10,'2026-01-31 18:30:00','Processing'),(12,2,'2026-02-03 18:30:00','Delivered'),(13,3,'2026-02-06 18:30:00','Cancelled'),(14,5,'2026-02-09 18:30:00','Delivered'),(15,1,'2026-02-11 18:30:00','Pending');
/*!40000 ALTER TABLE `orders` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `payments`
--

LOCK TABLES `payments` WRITE;
/*!40000 ALTER TABLE `payments` DISABLE KEYS */;
INSERT INTO `payments` VALUES (1,1,'2026-12-11 05:21:12','UPI',58000.00,'Completed','TXN1001'),(2,2,'2026-12-11 05:21:12','Credit Card',2296.00,'Completed','TXN1002'),(3,3,'2026-12-11 05:21:12','Debit Card',26398.00,'Completed','TXN1003'),(4,4,'2026-12-11 05:21:12','UPI',5097.00,'Pending','TXN1004'),(5,5,'2026-12-11 05:21:12','Credit Card',36500.00,'Completed','TXN1005'),(6,6,'2026-12-11 05:21:12','UPI',3598.00,'Completed','TXN1006'),(7,7,'2026-12-11 05:21:12','Net Banking',23200.00,'Pending','TXN1007'),(8,8,'2026-12-11 05:21:12','UPI',4500.00,'Completed','TXN1008'),(9,9,'2026-12-11 05:21:12','Credit Card',55998.00,'Completed','TXN1009'),(10,10,'2026-12-11 05:21:12','Debit Card',2698.00,'Completed','TXN1010'),(11,11,'2026-12-11 05:21:12','UPI',26299.00,'Completed','TXN1011'),(12,12,'2026-12-11 05:21:12','Cash',1598.00,'Completed','TXN1012'),(13,13,'2026-12-11 05:21:12','UPI',2499.00,'Failed','TXN1013'),(14,14,'2026-12-11 05:21:12','Credit Card',29800.00,'Completed','TXN1014'),(15,15,'2026-12-11 05:21:12','UPI',2400.00,'Pending','TXN1015');
/*!40000 ALTER TABLE `payments` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping data for table `products`
--

LOCK TABLES `products` WRITE;
/*!40000 ALTER TABLE `products` DISABLE KEYS */;
INSERT INTO `products` VALUES (1,'Laptop',1,55000.00,20),(2,'Smartphone',1,25000.00,35),(3,'Headphones',1,1500.00,50),(4,'T-Shirt',2,599.00,100),(5,'Jeans',2,1299.00,60),(6,'Jacket',2,2499.00,30),(7,'SQL Programming',3,499.00,40),(8,'Python Programming',3,699.00,35),(9,'Data Science',3,899.00,25),(10,'Refrigerator',4,28000.00,10),(11,'Washing Machine',4,22000.00,15),(12,'Microwave Oven',4,8500.00,20),(13,'Cricket Bat',5,1800.00,25),(14,'Football',5,900.00,40),(15,'Badminton Racket',5,1200.00,30);
/*!40000 ALTER TABLE `products` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-11 13:27:34
