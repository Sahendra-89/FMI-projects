-- Fresh Database Setup for Farmer Merchant Integration (FMI)
-- Compatible with MySQL & MariaDB

CREATE DATABASE IF NOT EXISTS `fmidb`;
USE `fmidb`;

DROP TABLE IF EXISTS `booking`;
CREATE TABLE `booking` (
  `regid` VARCHAR(50) DEFAULT NULL,
  `name` VARCHAR(100) DEFAULT NULL,
  `village` VARCHAR(100) DEFAULT NULL,
  `post` VARCHAR(100) DEFAULT NULL,
  `district` VARCHAR(100) DEFAULT NULL,
  `state` VARCHAR(100) DEFAULT NULL,
  `pincode` VARCHAR(20) DEFAULT NULL,
  `contactno` VARCHAR(20) DEFAULT NULL,
  `aadharno` VARCHAR(30) NOT NULL,
  `noofpacket` INT DEFAULT NULL,
  `duration` INT DEFAULT NULL,
  `rate` INT DEFAULT NULL,
  `totalamt` INT DEFAULT NULL,
  `advanceamt` INT DEFAULT NULL,
  `restamt` INT DEFAULT NULL,
  `bookingdate` DATE DEFAULT NULL,
  PRIMARY KEY (`aadharno`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

DROP TABLE IF EXISTS `enquiry`;
CREATE TABLE `enquiry` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `name` VARCHAR(100) DEFAULT NULL,
  `gender` VARCHAR(20) DEFAULT NULL,
  `address` VARCHAR(255) DEFAULT NULL,
  `contactno` VARCHAR(20) DEFAULT NULL,
  `emailaddress` VARCHAR(100) DEFAULT NULL,
  `enquirytext` TEXT DEFAULT NULL,
  `enquirydate` DATE DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

DROP TABLE IF EXISTS `farmerinfo`;
CREATE TABLE `farmerinfo` (
  `regid` VARCHAR(50) NOT NULL,
  `name` VARCHAR(100) DEFAULT NULL,
  `fname` VARCHAR(100) DEFAULT NULL,
  `mname` VARCHAR(100) DEFAULT NULL,
  `gender` VARCHAR(20) DEFAULT NULL,
  `village` VARCHAR(100) DEFAULT NULL,
  `post` VARCHAR(100) DEFAULT NULL,
  `district` VARCHAR(100) DEFAULT NULL,
  `state` VARCHAR(100) DEFAULT NULL,
  `pincode` VARCHAR(20) DEFAULT NULL,
  `contactno` VARCHAR(20) DEFAULT NULL,
  `aadharno` VARCHAR(30) DEFAULT NULL,
  `panno` VARCHAR(30) DEFAULT NULL,
  `regdate` DATE DEFAULT NULL,
  PRIMARY KEY (`regid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

DROP TABLE IF EXISTS `login`;
CREATE TABLE `login` (
  `userid` VARCHAR(100) NOT NULL,
  `password` VARCHAR(100) DEFAULT NULL,
  PRIMARY KEY (`userid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Default Admin Account
INSERT INTO `login` (`userid`, `password`) VALUES ('admin', 'admin');

DROP TABLE IF EXISTS `news`;
CREATE TABLE `news` (
  `id` INT NOT NULL AUTO_INCREMENT,
  `newstext` TEXT DEFAULT NULL,
  `posteddate` DATE DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- Initial Welcome News
INSERT INTO `news` (`newstext`, `posteddate`) VALUES ('Welcome to Farmer Merchant Integration Cold Storage Portal!', CURDATE());
