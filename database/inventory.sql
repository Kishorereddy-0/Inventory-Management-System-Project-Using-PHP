CREATE DATABASE IF NOT EXISTS `inventory`
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE `inventory`;

CREATE TABLE IF NOT EXISTS `user` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `username` VARCHAR(100) NOT NULL,
  `email` VARCHAR(255) NOT NULL,
  `password` VARCHAR(255) NOT NULL,
  `usertype` VARCHAR(20) NOT NULL DEFAULT 'Admin',
  `register_date` DATETIME NOT NULL,
  `last_login` DATETIME NOT NULL,
  `notes` TEXT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `uniq_user_email` (`email`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `catagories` (
  `cid` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `parent_cat` INT UNSIGNED NOT NULL DEFAULT 0,
  `catagory_name` VARCHAR(100) NOT NULL,
  `status` TINYINT(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`cid`),
  KEY `idx_cat_parent` (`parent_cat`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `brands` (
  `bid` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `brand_name` VARCHAR(100) NOT NULL,
  `status` TINYINT(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`bid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `products` (
  `pid` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `cid` INT UNSIGNED NOT NULL,
  `bid` INT UNSIGNED NOT NULL,
  `product_name` VARCHAR(150) NOT NULL,
  `product_price` DECIMAL(12,2) NOT NULL DEFAULT 0.00,
  `product_stock` INT NOT NULL DEFAULT 0,
  `added_date` DATE NOT NULL,
  `p_status` TINYINT(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`pid`),
  KEY `idx_products_cid` (`cid`),
  KEY `idx_products_bid` (`bid`),
  CONSTRAINT `fk_products_category` FOREIGN KEY (`cid`) REFERENCES `catagories` (`cid`)
    ON UPDATE CASCADE ON DELETE RESTRICT,
  CONSTRAINT `fk_products_brand` FOREIGN KEY (`bid`) REFERENCES `brands` (`bid`)
    ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `invoice` (
  `invoice_no` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `customer_name` VARCHAR(150) NOT NULL,
  `phone` VARCHAR(30) NOT NULL,
  `order_date` DATE NOT NULL,
  `sub_total` DECIMAL(12,2) NOT NULL DEFAULT 0.00,
  `Revenue%` DECIMAL(8,2) NOT NULL DEFAULT 0.00,
  `net_total` DECIMAL(12,2) NOT NULL DEFAULT 0.00,
  `paid` DECIMAL(12,2) NOT NULL DEFAULT 0.00,
  `due` DECIMAL(12,2) NOT NULL DEFAULT 0.00,
  `payment_type` VARCHAR(30) NOT NULL,
  `total_profit` DECIMAL(12,2) NOT NULL DEFAULT 0.00,
  PRIMARY KEY (`invoice_no`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE IF NOT EXISTS `invoice_details` (
  `id` INT UNSIGNED NOT NULL AUTO_INCREMENT,
  `invoice_no` INT UNSIGNED NOT NULL,
  `product_name` VARCHAR(150) NOT NULL,
  `price` DECIMAL(12,2) NOT NULL DEFAULT 0.00,
  `qty` DECIMAL(10,2) NOT NULL DEFAULT 0.00,
  PRIMARY KEY (`id`),
  KEY `idx_invoice_details_invoice_no` (`invoice_no`),
  CONSTRAINT `fk_invoice_details_invoice` FOREIGN KEY (`invoice_no`) REFERENCES `invoice` (`invoice_no`)
    ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
