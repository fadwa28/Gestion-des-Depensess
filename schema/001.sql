-- Drop the existing database if it exists
DROP DATABASE IF EXISTS `depenses`;

-- Create the database if it doesn't exist
CREATE DATABASE IF NOT EXISTS `depenses`;

-- Use the newly created database
USE `depenses`;

-- Create LOCATIONS table
CREATE TABLE `LOCATIONS` (
  `zipcode` VARCHAR(255) NOT NULL,
  `city` VARCHAR(255) NOT NULL,
  `state` VARCHAR(35) NOT NULL,
  PRIMARY KEY (`zipcode`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Create MERCHANT table with foreign key constraint to LOCATIONS
CREATE TABLE `MERCHANT` (
  `mID` INT(11) NOT NULL AUTO_INCREMENT,
  `storeName` VARCHAR(120) NOT NULL DEFAULT '',
  `storeAddress` VARCHAR(255) NOT NULL DEFAULT '',
  `storePhone` VARCHAR(20) NOT NULL DEFAULT '',
  `zipcode` VARCHAR(255) NOT NULL,
  PRIMARY KEY (`mID`),
  KEY `zipcode` (`zipcode`),
  CONSTRAINT `FK_Merchant_Location` FOREIGN KEY (`zipcode`) REFERENCES `LOCATIONS` (`zipcode`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=234 DEFAULT CHARSET=utf8;

-- Create CATEGORIES table
CREATE TABLE `CATEGORIES` (
  `cID` INT(11) NOT NULL AUTO_INCREMENT,
  `category` VARCHAR(120) NOT NULL DEFAULT '',
  PRIMARY KEY (`cID`)
) ENGINE=InnoDB AUTO_INCREMENT=71 DEFAULT CHARSET=utf8;

-- Create TRANSACTIONS table with foreign key constraints to CATEGORIES and MERCHANT
CREATE TABLE `TRANSACTIONS` (
  `tID` INT(11) NOT NULL AUTO_INCREMENT,
  `amount` DECIMAL(20,2) NOT NULL DEFAULT '0.00',
  `date` VARCHAR(20) NOT NULL DEFAULT '',
  `categoryID` INT(11) NOT NULL,
  `storeID` INT(11) NOT NULL,
  `paymentType` VARCHAR(100) NOT NULL DEFAULT '',
  `isReturned` TINYINT(1) NOT NULL DEFAULT '0',
  PRIMARY KEY (`tID`),
  KEY `categoryID` (`categoryID`),
  KEY `storeID` (`storeID`),
  CONSTRAINT `FK_Transaction_Category` FOREIGN KEY (`categoryID`) REFERENCES `CATEGORIES` (`cID`),
  CONSTRAINT `FK_Transaction_Store` FOREIGN KEY (`storeID`) REFERENCES `MERCHANT` (`mID`)
) ENGINE=InnoDB AUTO_INCREMENT=35 DEFAULT CHARSET=utf8;

-- Create PRODUCTS table
CREATE TABLE `PRODUCTS` (
  `pID` INT(11) NOT NULL AUTO_INCREMENT,
  `productName` VARCHAR(120) NOT NULL DEFAULT '',
  `price` DECIMAL(10,2) NOT NULL DEFAULT '0.00',
  `categoryID` INT(11) NOT NULL,
  PRIMARY KEY (`pID`),
  KEY `categoryID` (`categoryID`),
  CONSTRAINT `FK_Product_Category` FOREIGN KEY (`categoryID`) REFERENCES `CATEGORIES` (`cID`)
) ENGINE=InnoDB AUTO_INCREMENT=100 DEFAULT CHARSET=utf8;
