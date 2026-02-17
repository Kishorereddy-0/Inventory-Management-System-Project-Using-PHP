USE `inventory`;

-- Demo user
INSERT INTO `user` (`id`, `username`, `email`, `password`, `usertype`, `register_date`, `last_login`, `notes`)
VALUES
  (1, 'Admin Demo', 'admin@inventory.local', '$2y$08$sJwi/WJ78NZj0z2fMpkVxeclUK6gSNDDRZjkBmi3jgmWAlEakDVeC', 'Admin', '2026-01-01 09:00:00', '2026-02-17 10:00:00', 'Default demo admin account')
ON DUPLICATE KEY UPDATE
  `username` = VALUES(`username`),
  `password` = VALUES(`password`),
  `usertype` = VALUES(`usertype`),
  `last_login` = VALUES(`last_login`);

-- Demo categories
INSERT INTO `catagories` (`cid`, `parent_cat`, `catagory_name`, `status`)
VALUES
  (1, 0, 'Electronics', 1),
  (2, 1, 'Mobile Phones', 1),
  (3, 1, 'Laptops', 1),
  (4, 0, 'Accessories', 1)
ON DUPLICATE KEY UPDATE
  `parent_cat` = VALUES(`parent_cat`),
  `catagory_name` = VALUES(`catagory_name`),
  `status` = VALUES(`status`);

-- Demo brands
INSERT INTO `brands` (`bid`, `brand_name`, `status`)
VALUES
  (1, 'Samsung', 1),
  (2, 'Apple', 1),
  (3, 'Dell', 1),
  (4, 'Logitech', 1)
ON DUPLICATE KEY UPDATE
  `brand_name` = VALUES(`brand_name`),
  `status` = VALUES(`status`);

-- Demo products
INSERT INTO `products` (`pid`, `cid`, `bid`, `product_name`, `product_price`, `product_stock`, `added_date`, `p_status`)
VALUES
  (1, 2, 1, 'Samsung Galaxy A15', 18999.00, 35, '2026-01-10', 1),
  (2, 2, 2, 'iPhone 14', 59999.00, 15, '2026-01-10', 1),
  (3, 3, 3, 'Dell Inspiron 15', 52999.00, 8, '2026-01-12', 1),
  (4, 4, 4, 'Logitech M331 Mouse', 1299.00, 60, '2026-01-15', 1)
ON DUPLICATE KEY UPDATE
  `cid` = VALUES(`cid`),
  `bid` = VALUES(`bid`),
  `product_name` = VALUES(`product_name`),
  `product_price` = VALUES(`product_price`),
  `product_stock` = VALUES(`product_stock`),
  `added_date` = VALUES(`added_date`),
  `p_status` = VALUES(`p_status`);

-- Demo invoices
INSERT INTO `invoice` (`invoice_no`, `customer_name`, `phone`, `order_date`, `sub_total`, `Revenue%`, `net_total`, `paid`, `due`, `payment_type`, `total_profit`)
VALUES
  (1, 'Rahul Sharma', '9876543210', '2026-02-10', 20298.00, 5.00, 21312.90, 21000.00, 312.90, 'Cash', 1014.90),
  (2, 'Neha Patel', '9123456780', '2026-02-12', 52999.00, 3.00, 54588.97, 54588.97, 0.00, 'Card', 1589.97)
ON DUPLICATE KEY UPDATE
  `customer_name` = VALUES(`customer_name`),
  `phone` = VALUES(`phone`),
  `order_date` = VALUES(`order_date`),
  `sub_total` = VALUES(`sub_total`),
  `Revenue%` = VALUES(`Revenue%`),
  `net_total` = VALUES(`net_total`),
  `paid` = VALUES(`paid`),
  `due` = VALUES(`due`),
  `payment_type` = VALUES(`payment_type`),
  `total_profit` = VALUES(`total_profit`);

-- Demo invoice lines
INSERT INTO `invoice_details` (`id`, `invoice_no`, `product_name`, `price`, `qty`)
VALUES
  (1, 1, 'Samsung Galaxy A15', 18999.00, 1.00),
  (2, 1, 'Logitech M331 Mouse', 1299.00, 1.00),
  (3, 2, 'Dell Inspiron 15', 52999.00, 1.00)
ON DUPLICATE KEY UPDATE
  `invoice_no` = VALUES(`invoice_no`),
  `product_name` = VALUES(`product_name`),
  `price` = VALUES(`price`),
  `qty` = VALUES(`qty`);
