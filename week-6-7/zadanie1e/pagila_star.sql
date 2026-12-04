-- Pagila star schema (MySQL 8.0)
-- Grain: one row = one payment (a payment for a rental)

CREATE SCHEMA IF NOT EXISTS `pagila_dwh` DEFAULT CHARACTER SET utf8mb4;
USE `pagila_dwh`;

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
  `customer_key` INT NOT NULL AUTO_INCREMENT,
  `customer_id`  INT NOT NULL,
  `first_name`   VARCHAR(45) NULL,
  `last_name`    VARCHAR(45) NULL,
  `email`        VARCHAR(50) NULL,
  `active`       TINYINT(1) NULL,
  `address`      VARCHAR(100) NULL,
  `district`     VARCHAR(50) NULL,
  `postal_code`  VARCHAR(10) NULL,
  `city`         VARCHAR(50) NULL,
  `country`      VARCHAR(50) NULL,
  PRIMARY KEY (`customer_key`),
  UNIQUE INDEX `uq_dim_customer_id` (`customer_id`)
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS `dim_film` (
  `film_key`          INT NOT NULL AUTO_INCREMENT,
  `film_id`           INT NOT NULL,
  `title`             VARCHAR(255) NULL,
  `release_year`      SMALLINT NULL,
  `language`          VARCHAR(20) NULL,
  `rating`            VARCHAR(10) NULL,
  `length`            SMALLINT NULL,
  `rental_duration`   TINYINT NULL,
  `rental_rate`       DECIMAL(4,2) NULL,
  `replacement_cost`  DECIMAL(5,2) NULL,
  `category_name`     VARCHAR(25) NULL,
  PRIMARY KEY (`film_key`),
  UNIQUE INDEX `uq_dim_film_id` (`film_id`)
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS `dim_staff` (
  `staff_key`  INT NOT NULL AUTO_INCREMENT,
  `staff_id`   INT NOT NULL,
  `first_name` VARCHAR(45) NULL,
  `last_name`  VARCHAR(45) NULL,
  `email`      VARCHAR(50) NULL,
  `active`     TINYINT(1) NULL,
  PRIMARY KEY (`staff_key`),
  UNIQUE INDEX `uq_dim_staff_id` (`staff_id`)
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS `dim_store` (
  `store_key`     INT NOT NULL AUTO_INCREMENT,
  `store_id`      INT NOT NULL,
  `address`       VARCHAR(100) NULL,
  `city`          VARCHAR(50) NULL,
  `country`       VARCHAR(50) NULL,
  `manager_name`  VARCHAR(90) NULL,
  PRIMARY KEY (`store_key`),
  UNIQUE INDEX `uq_dim_store_id` (`store_id`)
) ENGINE = InnoDB;

CREATE TABLE IF NOT EXISTS `fact_payment` (
  `payment_id`   INT NOT NULL,
  `rental_id`    INT NULL,
  `date_key`     INT NOT NULL,
  `customer_key` INT NOT NULL,
  `film_key`     INT NOT NULL,
  `staff_key`    INT NOT NULL,
  `store_key`    INT NOT NULL,
  `amount`       DECIMAL(6,2) NOT NULL,
  PRIMARY KEY (`payment_id`),
  INDEX `idx_fp_date` (`date_key`),
  INDEX `idx_fp_customer` (`customer_key`),
  INDEX `idx_fp_film` (`film_key`),
  INDEX `idx_fp_staff` (`staff_key`),
  INDEX `idx_fp_store` (`store_key`),
  CONSTRAINT `fk_fp_date`     FOREIGN KEY (`date_key`)     REFERENCES `dim_date` (`date_key`),
  CONSTRAINT `fk_fp_customer` FOREIGN KEY (`customer_key`) REFERENCES `dim_customer` (`customer_key`),
  CONSTRAINT `fk_fp_film`     FOREIGN KEY (`film_key`)     REFERENCES `dim_film` (`film_key`),
  CONSTRAINT `fk_fp_staff`    FOREIGN KEY (`staff_key`)    REFERENCES `dim_staff` (`staff_key`),
  CONSTRAINT `fk_fp_store`    FOREIGN KEY (`store_key`)    REFERENCES `dim_store` (`store_key`)
) ENGINE = InnoDB;
