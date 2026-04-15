INSERT INTO `locations` (`zipcode`, `city`, `state`, `createdAt`, `updatedAt`) VALUES
('10000', 'Rabat', 'Rabat-Salé-Kénitra', NOW(), NOW()),
('20000', 'Casablanca', 'Casablanca-Settat', NOW(), NOW()),
('30000', 'Fès', 'Fès-Meknès', NOW(), NOW()),
('40000', 'Marrakech', 'Marrakech-Safi', NOW(), NOW()),
('50000', 'Agadir', 'Souss-Massa', NOW(), NOW()),
('60000', 'Tanger', 'Tanger-Tétouan-Al Hoceïma', NOW(), NOW()),
('70000', 'Oujda', 'Oriental', NOW(), NOW()),
('80000', 'Laâyoune', 'Laâyoune-Sakia El Hamra', NOW(), NOW()),
('90000', 'Dakhla', 'Dakhla-Oued Ed-Dahab', NOW(), NOW()),
('10001', 'Kenitra', 'Rabat-Salé-Kénitra', NOW(), NOW());

INSERT INTO `categories` (`id`, `name`, `createdAt`, `updatedAt`) VALUES
(1, 'Smartphones', NOW(), NOW()),
(2, 'Laptops', NOW(), NOW()),
(3, 'Tablets', NOW(), NOW()),
(4, 'Headphones', NOW(), NOW()),
(5, 'Monitors', NOW(), NOW()),
(6, 'Storage', NOW(), NOW()),
(7, 'Chargers', NOW(), NOW()),
(8, 'Gaming', NOW(), NOW()),
(9, 'Networking', NOW(), NOW()),
(10, 'Accessories', NOW(), NOW());


INSERT INTO `merchants` (`id`, `store_name`, `store_address`, `store_phone`, `zipcode`, `createdAt`, `updatedAt`) VALUES
(1, 'Store 1', 'Address 1', '0665543211', '10000', NOW(), NOW()),
(2, 'Store 2', 'Address 2', '0678321321', '20000', NOW(), NOW()),
(3, 'Store 3', 'Address 3', '0689931122', '30000', NOW(), NOW()),
(4, 'Store 4', 'Address 4', '0698478455', '40000', NOW(), NOW()),
(5, 'Store 5', 'Address 5', '0651123344', '50000', NOW(), NOW()),
(6, 'Store 6', 'Address 6', '0667883344', '60000', NOW(), NOW()),
(7, 'Store 7', 'Address 7', '0678009000', '70000', NOW(), NOW()),
(8, 'Store 8', 'Address 8', '0655332211', '80000', NOW(), NOW()),
(9, 'Store 9', 'Address 9', '0688992211', '90000', NOW(), NOW()),
(10, 'Store 10', 'Address 10', '0691234567', '10001', NOW(), NOW());


INSERT INTO `transactions` (`id`, `amount`, `date`, `category_id`, `merchant_id`, `createdAt`, `updatedAt`) VALUES
(1, 999.99, CURDATE() - INTERVAL 0 DAY, 1, 1, NOW(), NOW()),
(2, 1299.00, CURDATE() - INTERVAL 1 DAY, 2, 2, NOW(), NOW()),
(3, 599.99, CURDATE() - INTERVAL 2 DAY, 3, 3, NOW(), NOW()),
(4, 299.99, CURDATE() - INTERVAL 3 DAY, 4, 4, NOW(), NOW()),
(5, 399.99, CURDATE() - INTERVAL 4 DAY, 5, 5, NOW(), NOW()),
(6, 199.99, CURDATE() - INTERVAL 5 DAY, 6, 6, NOW(), NOW()),
(7, 49.99, CURDATE() - INTERVAL 6 DAY, 7, 7, NOW(), NOW()),
(8, 499.99, CURDATE() - INTERVAL 7 DAY, 8, 8, NOW(), NOW()),
(9, 149.99, CURDATE() - INTERVAL 8 DAY, 9, 9, NOW(), NOW()),
(10, 29.99, CURDATE() - INTERVAL 9 DAY, 10, 10, NOW(), NOW());


INSERT INTO `products` (`id`, `name`, `transaction_id`, `merchant_id`, `createdAt`, `updatedAt`) VALUES
-- Smartphones (3)
(1, 'iPhone 13', 1, 1, NOW(), NOW()),
(2, 'Samsung Galaxy S22', 1, 1, NOW(), NOW()),
(3, 'Google Pixel 7', 1, 1, NOW(), NOW()),

-- Laptops (3)
(4, 'MacBook Air', 2, 2, NOW(), NOW()),
(5, 'Dell XPS 13', 2, 2, NOW(), NOW()),
(6, 'HP Spectre x360', 2, 2, NOW(), NOW()),

-- Tablets (3)
(7, 'iPad Air', 3, 3, NOW(), NOW()),
(8, 'Samsung Galaxy Tab S8', 3, 3, NOW(), NOW()),
(9, 'Lenovo Tab P11', 3, 3, NOW(), NOW()),

-- Headphones (3)
(10, 'Sony WH-1000XM4', 4, 4, NOW(), NOW()),
(11, 'Bose QC 45', 4, 4, NOW(), NOW()),
(12, 'Apple AirPods Pro', 4, 4, NOW(), NOW()),

-- Monitors (3)
(13, 'Dell 27" 4K', 5, 5, NOW(), NOW()),
(14, 'LG UltraFine 5K', 5, 5, NOW(), NOW()),
(15, 'ASUS ProArt', 5, 5, NOW(), NOW()),

-- Storage (3)
(16, 'Samsung 1TB SSD', 6, 6, NOW(), NOW()),
(17, 'WD 2TB HDD', 6, 6, NOW(), NOW()),
(18, 'Seagate 1TB External', 6, 6, NOW(), NOW()),

-- Chargers (3)
(19, 'Anker USB-C', 7, 7, NOW(), NOW()),
(20, 'Apple MagSafe', 7, 7, NOW(), NOW()),
(21, 'Samsung Fast Charger', 7, 7, NOW(), NOW()),

-- Gaming (5)
(22, 'PS5 Console', 8, 8, NOW(), NOW()),
(23, 'Xbox Series X', 8, 8, NOW(), NOW()),
(24, 'Nintendo Switch OLED', 8, 8, NOW(), NOW()),
(25, 'Logitech G Pro Controller', 8, 8, NOW(), NOW()),
(26, 'Razer Gaming Mouse', 8, 8, NOW(), NOW()),

-- Networking (3)
(27, 'TP-Link AX3000', 9, 9, NOW(), NOW()),
(28, 'Netgear Nighthawk', 9, 9, NOW(), NOW()),
(29, 'Asus WiFi 6 Router', 9, 9, NOW(), NOW()),

-- Accessories (2)
(30, 'USB-C Hub', 10, 10, NOW(), NOW()),
(31, 'Laptop Stand', 10, 10, NOW(), NOW());
