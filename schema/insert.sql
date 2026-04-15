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
('13c0b...', 'Smartphones', NOW(), NOW()),
('5567b...', 'Laptops', NOW(), NOW()),
('a113e...', 'Tablets', NOW(), NOW()),
('730ef...', 'Headphones', NOW(), NOW()),
('b4b0e...', 'Monitors', NOW(), NOW()),
('3f7a8...', 'Storage', NOW(), NOW()),
('b2a9f...', 'Chargers', NOW(), NOW()),
('f25be...', 'Gaming', NOW(), NOW()),
('6e4c1...', 'Networking', NOW(), NOW()),
('fd0f8...', 'Accessories', NOW(), NOW());


INSERT INTO `merchants` (`id`, `store_name`, `store_address`, `store_phone`, `zipcode`, `createdAt`, `updatedAt`) VALUES
('d55c4...', 'Store 1', 'Address 1', '0665543211', '10000', NOW(), NOW()),
('a79a3...', 'Store 2', 'Address 2', '0678321321', '20000', NOW(), NOW()),
('2eb71...', 'Store 3', 'Address 3', '0689931122', '30000', NOW(), NOW()),
('29a26...', 'Store 4', 'Address 4', '0698478455', '40000', NOW(), NOW()),
('6a315...', 'Store 5', 'Address 5', '0651123344', '50000', NOW(), NOW()),
('d8da7...', 'Store 6', 'Address 6', '0667883344', '60000', NOW(), NOW()),
('7c7a3...', 'Store 7', 'Address 7', '0678009000', '70000', NOW(), NOW()),
('25c20...', 'Store 8', 'Address 8', '0655332211', '80000', NOW(), NOW()),
('04c44...', 'Store 9', 'Address 9', '0688992211', '90000', NOW(), NOW()),
('22180...', 'Store 10', 'Address 10', '0691234567', '10001', NOW(), NOW());


INSERT INTO `transactions` (`id`, `amount`, `date`, `category_id`, `merchant_id`, `createdAt`, `updatedAt`) VALUES
('cb9db...', 1041.68, CURDATE() - INTERVAL 0 DAY, '13c0b...', 'd55c4...', NOW(), NOW()),
('dce49...', 3588.91, CURDATE() - INTERVAL 1 DAY, '5567b...', 'a79a3...', NOW(), NOW()),
('85758...', 1537.28, CURDATE() - INTERVAL 2 DAY, 'a113e...', '2eb71...', NOW(), NOW()),
('00b1d...', 1700.17, CURDATE() - INTERVAL 3 DAY, '730ef...', '29a26...', NOW(), NOW()),
('24e6b...', 1728.72, CURDATE() - INTERVAL 4 DAY, 'b4b0e...', '6a315...', NOW(), NOW()),
('c79a8...', 4862.32, CURDATE() - INTERVAL 5 DAY, '3f7a8...', 'd8da7...', NOW(), NOW()),
('8fc44...', 2938.37, CURDATE() - INTERVAL 6 DAY, 'b2a9f...', '7c7a3...', NOW(), NOW()),
('79c6e...', 4627.39, CURDATE() - INTERVAL 7 DAY, 'f25be...', '25c20...', NOW(), NOW()),
('c36a3...', 3230.36, CURDATE() - INTERVAL 8 DAY, '6e4c1...', '04c44...', NOW(), NOW()),
('3fe64...', 3021.33, CURDATE() - INTERVAL 9 DAY, 'fd0f8...', '22180...', NOW(), NOW());


INSERT INTO `products` (`id`, `name`, `transaction_id`, `merchant_id`, `createdAt`, `updatedAt`) VALUES
('9931b...', 'iPhone 13', 'cb9db...', 'd55c4...', NOW(), NOW()),
('a5f36...', 'MacBook Air', 'dce49...', 'a79a3...', NOW(), NOW()),
('b5a31...', 'iPad Mini', '85758...', '2eb71...', NOW(), NOW()),
('e1075...', 'Sony WH-1000XM4', '00b1d...', '29a26...', NOW(), NOW()),
('929c6...', 'Dell Monitor', '24e6b...', '6a315...', NOW(), NOW()),
('91c11...', 'WD SSD', 'c79a8...', 'd8da7...', NOW(), NOW()),
('31939...', 'Anker Charger', '8fc44...', '7c7a3...', NOW(), NOW()),
('2fbc1...', 'PS5', '79c6e...', '25c20...', NOW(), NOW()),
('d6f82...', 'TP-Link Router', 'c36a3...', '04c44...', NOW(), NOW()),
('c94fc...', 'USB Hub', '3fe64...', '22180...', NOW(), NOW());


