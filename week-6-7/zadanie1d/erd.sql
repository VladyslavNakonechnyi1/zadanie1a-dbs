-- Northwind star schema (MySQL 8.0)
-- Grain: one row = one OrderDetails line

CREATE SCHEMA IF NOT EXISTS `northwind_dwh` DEFAULT CHARACTER SET utf8mb4;
USE `northwind_dwh`;

CREATE TABLE IF NOT EXISTS `dim_date` (
  `date_key`    INT         NOT NULL,
  `full_date`   DATE        NOT NULL,
  `year`        SMALLINT    NOT NULL,
  `quarter`     TINYINT     NOT NULL,
  `month`       TINYINT     NOT NULL,
  `month_name`  VARCHAR(20) NOT NULL,
  `day`         TINYINT     NOT NULL,
  `day_of_week` TINYINT     NOT NULL,
  `day_name`    VARCHAR(20) NOT NULL,
  PRIMARY KEY (`date_key`)
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS `dim_customer` (
  `customer_key`  INT NOT NULL AUTO_INCREMENT,
  `customer_id`   INT NOT NULL,
  `customer_name` VARCHAR(50) NULL,
  `contact_name`  VARCHAR(50) NULL,
  `address`       VARCHAR(100) NULL,
  `city`          VARCHAR(50) NULL,
  `postal_code`   VARCHAR(20) NULL,
  `country`       VARCHAR(50) NULL,
  PRIMARY KEY (`customer_key`),
  UNIQUE INDEX `uq_dim_customer_id` (`customer_id`)
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS `dim_product` (
  `product_key`          INT NOT NULL AUTO_INCREMENT,
  `product_id`           INT NOT NULL,
  `product_name`         VARCHAR(100) NULL,
  `unit`                 VARCHAR(50) NULL,
  `list_price`           DECIMAL(10,2) NULL,
  `category_name`        VARCHAR(50) NULL,
  `category_description` VARCHAR(255) NULL,
  `supplier_name`        VARCHAR(100) NULL,
  `supplier_city`        VARCHAR(50) NULL,
  `supplier_country`     VARCHAR(50) NULL,
  PRIMARY KEY (`product_key`),
  UNIQUE INDEX `uq_dim_product_id` (`product_id`)
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS `dim_employee` (
  `employee_key` INT NOT NULL AUTO_INCREMENT,
  `employee_id`  INT NOT NULL,
  `last_name`    VARCHAR(50) NULL,
  `first_name`   VARCHAR(50) NULL,
  PRIMARY KEY (`employee_key`),
  UNIQUE INDEX `uq_dim_employee_id` (`employee_id`)
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS `dim_shipper` (
  `shipper_key`  INT NOT NULL AUTO_INCREMENT,
  `shipper_id`   INT NOT NULL,
  `shipper_name` VARCHAR(50) NULL,
  `phone`        VARCHAR(30) NULL,
  PRIMARY KEY (`shipper_key`),
  UNIQUE INDEX `uq_dim_shipper_id` (`shipper_id`)
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS `fact_sales` (
  `order_detail_id` INT NOT NULL,
  `order_id`        INT NOT NULL,
  `date_key`        INT NOT NULL,
  `customer_key`    INT NOT NULL,
  `product_key`     INT NOT NULL,
  `employee_key`    INT NOT NULL,
  `shipper_key`     INT NOT NULL,
  `quantity`        INT NOT NULL,
  `unit_price`      DECIMAL(10,2) NOT NULL,
  `total_amount`    DECIMAL(12,2) NOT NULL,
  PRIMARY KEY (`order_detail_id`),
  INDEX `idx_fs_date` (`date_key`),
  INDEX `idx_fs_customer` (`customer_key`),
  INDEX `idx_fs_product` (`product_key`),
  INDEX `idx_fs_employee` (`employee_key`),
  INDEX `idx_fs_shipper` (`shipper_key`),
  CONSTRAINT `fk_fs_date`     FOREIGN KEY (`date_key`)     REFERENCES `dim_date` (`date_key`),
  CONSTRAINT `fk_fs_customer` FOREIGN KEY (`customer_key`) REFERENCES `dim_customer` (`customer_key`),
  CONSTRAINT `fk_fs_product`  FOREIGN KEY (`product_key`)  REFERENCES `dim_product` (`product_key`),
  CONSTRAINT `fk_fs_employee` FOREIGN KEY (`employee_key`) REFERENCES `dim_employee` (`employee_key`),
  CONSTRAINT `fk_fs_shipper`  FOREIGN KEY (`shipper_key`)  REFERENCES `dim_shipper` (`shipper_key`)
) ENGINE = InnoDB;
