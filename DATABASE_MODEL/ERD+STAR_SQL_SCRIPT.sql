-- MySQL Workbench Forward Engineering

SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0;
SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0;
SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION';

-- -----------------------------------------------------
-- Schema mydb
-- -----------------------------------------------------
-- -----------------------------------------------------
-- Schema global_superstore
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema global_superstore
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `global_superstore` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci ;
-- -----------------------------------------------------
-- Schema global_superstore_star
-- -----------------------------------------------------

-- -----------------------------------------------------
-- Schema global_superstore_star
-- -----------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `global_superstore_star` DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci ;
USE `global_superstore` ;

-- -----------------------------------------------------
-- Table `global_superstore`.`customers`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `global_superstore`.`customers` (
  `CustomerID` VARCHAR(50) NOT NULL,
  `CustomerName` VARCHAR(100) NULL DEFAULT NULL,
  `Segment` VARCHAR(50) NULL DEFAULT NULL,
  PRIMARY KEY (`CustomerID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `global_superstore`.`location`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `global_superstore`.`location` (
  `LocationID` INT NOT NULL AUTO_INCREMENT,
  `CustomerID` VARCHAR(50) NULL DEFAULT NULL,
  `City` VARCHAR(50) NULL DEFAULT NULL,
  `State` VARCHAR(50) NULL DEFAULT NULL,
  `Country` VARCHAR(50) NULL DEFAULT NULL,
  `PostalCode` VARCHAR(20) NULL DEFAULT NULL,
  `Market` VARCHAR(50) NULL DEFAULT NULL,
  `Region` VARCHAR(50) NULL DEFAULT NULL,
  PRIMARY KEY (`LocationID`),
  INDEX `CustomerID` (`CustomerID` ASC) VISIBLE,
  CONSTRAINT `location_ibfk_1`
    FOREIGN KEY (`CustomerID`)
    REFERENCES `global_superstore`.`customers` (`CustomerID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `global_superstore`.`orders`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `global_superstore`.`orders` (
  `OrderID` VARCHAR(50) NOT NULL,
  `OrderDate` DATE NULL DEFAULT NULL,
  `ShipDate` DATE NULL DEFAULT NULL,
  `ShipMode` VARCHAR(50) NULL DEFAULT NULL,
  `CustomerID` VARCHAR(50) NULL DEFAULT NULL,
  PRIMARY KEY (`OrderID`),
  INDEX `CustomerID` (`CustomerID` ASC) VISIBLE,
  CONSTRAINT `orders_ibfk_1`
    FOREIGN KEY (`CustomerID`)
    REFERENCES `global_superstore`.`customers` (`CustomerID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `global_superstore`.`products`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `global_superstore`.`products` (
  `ProductID` VARCHAR(50) NOT NULL,
  `ProductName` VARCHAR(150) NULL DEFAULT NULL,
  `Category` VARCHAR(50) NULL DEFAULT NULL,
  `SubCategory` VARCHAR(50) NULL DEFAULT NULL,
  PRIMARY KEY (`ProductID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `global_superstore`.`orderdetails`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `global_superstore`.`orderdetails` (
  `OrderDetailID` INT NOT NULL AUTO_INCREMENT,
  `OrderID` VARCHAR(50) NULL DEFAULT NULL,
  `ProductID` VARCHAR(50) NULL DEFAULT NULL,
  `Sales` DECIMAL(10,2) NULL DEFAULT NULL,
  `Quantity` INT NULL DEFAULT NULL,
  `Discount` DECIMAL(5,2) NULL DEFAULT NULL,
  `Profit` DECIMAL(10,2) NULL DEFAULT NULL,
  PRIMARY KEY (`OrderDetailID`),
  INDEX `OrderID` (`OrderID` ASC) VISIBLE,
  INDEX `ProductID` (`ProductID` ASC) VISIBLE,
  CONSTRAINT `orderdetails_ibfk_1`
    FOREIGN KEY (`OrderID`)
    REFERENCES `global_superstore`.`orders` (`OrderID`),
  CONSTRAINT `orderdetails_ibfk_2`
    FOREIGN KEY (`ProductID`)
    REFERENCES `global_superstore`.`products` (`ProductID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;

USE `global_superstore_star` ;

-- -----------------------------------------------------
-- Table `global_superstore_star`.`customer`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `global_superstore_star`.`customer` (
  `CustomerID` VARCHAR(50) NOT NULL,
  `CustomerName` VARCHAR(100) NULL DEFAULT NULL,
  `Segment` VARCHAR(50) NULL DEFAULT NULL,
  PRIMARY KEY (`CustomerID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `global_superstore_star`.`dates`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `global_superstore_star`.`dates` (
  `DateID` DATE NOT NULL,
  `Year` INT NULL DEFAULT NULL,
  `Quarter` INT NULL DEFAULT NULL,
  `Month` INT NULL DEFAULT NULL,
  `Day` INT NULL DEFAULT NULL,
  PRIMARY KEY (`DateID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `global_superstore_star`.`location`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `global_superstore_star`.`location` (
  `LocationID` INT NOT NULL AUTO_INCREMENT,
  `City` VARCHAR(50) NULL DEFAULT NULL,
  `State` VARCHAR(50) NULL DEFAULT NULL,
  `Country` VARCHAR(50) NULL DEFAULT NULL,
  `PostalCode` VARCHAR(20) NULL DEFAULT NULL,
  `Market` VARCHAR(50) NULL DEFAULT NULL,
  `Region` VARCHAR(50) NULL DEFAULT NULL,
  PRIMARY KEY (`LocationID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `global_superstore_star`.`product`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `global_superstore_star`.`product` (
  `ProductID` VARCHAR(50) NOT NULL,
  `ProductName` VARCHAR(150) NULL DEFAULT NULL,
  `Category` VARCHAR(50) NULL DEFAULT NULL,
  `SubCategory` VARCHAR(50) NULL DEFAULT NULL,
  PRIMARY KEY (`ProductID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


-- -----------------------------------------------------
-- Table `global_superstore_star`.`sales`
-- -----------------------------------------------------
CREATE TABLE IF NOT EXISTS `global_superstore_star`.`sales` (
  `FactID` INT NOT NULL AUTO_INCREMENT,
  `OrderID` VARCHAR(50) NULL DEFAULT NULL,
  `ProductID` VARCHAR(50) NULL DEFAULT NULL,
  `CustomerID` VARCHAR(50) NULL DEFAULT NULL,
  `LocationID` INT NULL DEFAULT NULL,
  `OrderDateID` DATE NULL DEFAULT NULL,
  `ShipDateID` DATE NULL DEFAULT NULL,
  `Sales` DECIMAL(10,5) NULL DEFAULT NULL,
  `Quantity` INT NULL DEFAULT NULL,
  `Discount` DECIMAL(10,5) NULL DEFAULT NULL,
  `ShippingCost` DECIMAL(10,5) NULL DEFAULT NULL,
  `OrderPriority` VARCHAR(20) NULL DEFAULT NULL,
  PRIMARY KEY (`FactID`),
  INDEX `ProductID` (`ProductID` ASC) VISIBLE,
  INDEX `CustomerID` (`CustomerID` ASC) VISIBLE,
  INDEX `LocationID` (`LocationID` ASC) VISIBLE,
  INDEX `OrderDateID` (`OrderDateID` ASC) VISIBLE,
  INDEX `ShipDateID` (`ShipDateID` ASC) VISIBLE,
  CONSTRAINT `sales_ibfk_1`
    FOREIGN KEY (`ProductID`)
    REFERENCES `global_superstore_star`.`product` (`ProductID`),
  CONSTRAINT `sales_ibfk_2`
    FOREIGN KEY (`CustomerID`)
    REFERENCES `global_superstore_star`.`customer` (`CustomerID`),
  CONSTRAINT `sales_ibfk_3`
    FOREIGN KEY (`LocationID`)
    REFERENCES `global_superstore_star`.`location` (`LocationID`),
  CONSTRAINT `sales_ibfk_4`
    FOREIGN KEY (`OrderDateID`)
    REFERENCES `global_superstore_star`.`dates` (`DateID`),
  CONSTRAINT `sales_ibfk_5`
    FOREIGN KEY (`ShipDateID`)
    REFERENCES `global_superstore_star`.`dates` (`DateID`))
ENGINE = InnoDB
DEFAULT CHARACTER SET = utf8mb4
COLLATE = utf8mb4_0900_ai_ci;


SET SQL_MODE=@OLD_SQL_MODE;
SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS;
SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS;
