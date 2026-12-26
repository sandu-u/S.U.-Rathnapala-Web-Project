CREATE DATABASE IF NOT EXISTS pawfect_bites CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE pawfect_bites;

CREATE TABLE IF NOT EXISTS users (
 user_id INT AUTO_INCREMENT PRIMARY KEY,
 username VARCHAR(100) NOT NULL UNIQUE,
 email VARCHAR(150) NULL UNIQUE,
 password_hash VARCHAR(255) NOT NULL,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS products (
 product_id INT AUTO_INCREMENT PRIMARY KEY,
 product_name VARCHAR(180) NOT NULL,
 category VARCHAR(100) NULL,
 description TEXT NULL,
 price DECIMAL(10,2) NOT NULL DEFAULT 0,
 image VARCHAR(255) NULL,
 stock_quantity INT NOT NULL DEFAULT 0,
 is_active TINYINT(1) NOT NULL DEFAULT 1,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS blog_posts (
 post_id INT AUTO_INCREMENT PRIMARY KEY,
 title VARCHAR(255) NOT NULL,
 content MEDIUMTEXT NULL,
 image VARCHAR(255) NULL,
 status ENUM('draft','published') NOT NULL DEFAULT 'published',
 published_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS blog_comments (
 comment_id INT AUTO_INCREMENT PRIMARY KEY,
 post_id INT NOT NULL,
 customer_name VARCHAR(100) NOT NULL,
 customer_email VARCHAR(150) NOT NULL,
 comment TEXT NOT NULL,
 status ENUM('pending','approved','rejected') NOT NULL DEFAULT 'pending',
 comment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 CONSTRAINT fk_comment_post FOREIGN KEY (post_id) REFERENCES blog_posts(post_id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS contact_messages (
 message_id INT AUTO_INCREMENT PRIMARY KEY,
 name VARCHAR(100) NOT NULL,
 email VARCHAR(150) NOT NULL,
 contact_no VARCHAR(30) NULL,
 message TEXT NOT NULL,
 sent_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS carts (
 cart_id INT AUTO_INCREMENT PRIMARY KEY,
 user_id INT NOT NULL,
 status ENUM('active','ordered','abandoned') NOT NULL DEFAULT 'active',
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 CONSTRAINT fk_cart_user FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS cart_items (
 cart_item_id INT AUTO_INCREMENT PRIMARY KEY,
 cart_id INT NOT NULL,
 product_id INT NOT NULL,
 quantity INT NOT NULL DEFAULT 1,
 UNIQUE KEY uq_cart_product (cart_id, product_id),
 CONSTRAINT fk_cart_item_cart FOREIGN KEY (cart_id) REFERENCES carts(cart_id) ON DELETE CASCADE,
 CONSTRAINT fk_cart_item_product FOREIGN KEY (product_id) REFERENCES products(product_id)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS orders (
 order_id INT AUTO_INCREMENT PRIMARY KEY,
 user_id INT NOT NULL,
 order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 total_amount DECIMAL(10,2) NOT NULL,
 payment_method VARCHAR(50) NOT NULL,
 shipping_address TEXT NOT NULL,
 contact_no VARCHAR(30) NOT NULL,
 order_status ENUM('pending','processing','shipped','delivered','cancelled') NOT NULL DEFAULT 'pending',
 CONSTRAINT fk_order_user FOREIGN KEY (user_id) REFERENCES users(user_id)
) ENGINE=InnoDB;

CREATE TABLE IF NOT EXISTS order_details (
 order_detail_id INT AUTO_INCREMENT PRIMARY KEY,
 order_id INT NOT NULL,
 product_id INT NOT NULL,
 quantity INT NOT NULL,
 unit_price DECIMAL(10,2) NOT NULL,
 CONSTRAINT fk_detail_order FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
 CONSTRAINT fk_detail_product FOREIGN KEY (product_id) REFERENCES products(product_id)
) ENGINE=InnoDB;


-- Pawfect Bites original catalogue imported from products.html
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (1, 'Dry Dog Foods', 'Food', NULL, 2450.00, '01_Dry_Dog_Food.png', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (2, 'Wet Dog Foods', 'Food', NULL, 650.00, '03_Wet_Dog_Food.png', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (3, 'Dog Biscuits', 'Food', NULL, 850.00, '05_Dog_Biscuits.png', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (4, 'Dental Chews', 'Food', NULL, 950.00, '08_Dental_Chews.png', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (5, 'wet Cat Foods', 'Food', NULL, 550.00, '04_Wet_Cat_Food.png', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (6, 'Wet Dry Cat Foods', 'Food', NULL, 1850.00, '02_Dry_Cat_Food.png', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (7, 'Cat Crunchy Treats', 'Food', NULL, 750.00, '06_Cat_Crunchy_Treats.png', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (8, 'Training Treats', 'Food', NULL, 900.00, '07_Training_Treats.png', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (9, 'Puppies Foods', 'Food', NULL, 3200.00, '09_Puppy_Food.png', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (10, 'Kittens Foods', 'Food', NULL, 2900.00, '10_Kitten_Food.png', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (11, 'Senior Dog Foods', 'Food', NULL, 4200.00, '11_Senior_Dog_Food.png', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (12, 'Senior Cat Foods', 'Food', NULL, 3900.00, '12_Senior_Cat_Food.jpg', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (13, 'Grain Free Dog Foods', 'Food', NULL, 5800.00, '13_Grain_Free_Dog_Food.jpg', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (14, 'Grain Free Cat Foods', 'Food', NULL, 5600.00, '14_Grain_Free_Cat_Food.jpg', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (15, 'Joint Care Dog Foods', 'Food', NULL, 4900.00, '15_Joint_Care_Dog_Food.jpg', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (16, 'Hairball Control Cat Foods', 'Food', NULL, 4500.00, '16_Hairball_Control_Cat_Food.jpg', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (17, 'Weight Control Dog Foods', 'Food', NULL, 4800.00, '17_Weight_Control_Dog_Food.jpg', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (18, 'Weight Control Cat Foods', 'Food', NULL, 4600.00, '18_Weight_Control_Cat_Food.jpg', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (19, 'Hypoallergenic Dog Foods', 'Food', NULL, 5900.00, '19_Hypoallergenic_Dog_Food.jpg', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (20, 'Hypoallergenic Cat Foods', 'Food', NULL, 5700.00, '20_Hypoallergenic_Cat_Food.jpg', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (21, 'Pet Crate', 'Accessories', NULL, 12500.00, '03_Pet_Crate.png', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (22, 'Pet Carrier', 'Accessories', NULL, 6500.00, '02_Pet_Carrier.png', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (23, 'Dog Harness', 'Accessories', NULL, 2800.00, '06_Dog_Harness.png', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (24, 'Cat Harness', 'Accessories', NULL, 2400.00, '07_Cat_Harness.png', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (25, 'Pets Bowls', 'Accessories', NULL, 1200.00, '10_Food_Bowl.jpg', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (26, 'Dog Collar', 'Accessories', NULL, 950.00, '04_Dog_Collar.png', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (27, 'Cat Collar with Bell', 'Accessories', NULL, 1100.00, '05_Cat_Collar_with_Bell.png', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (28, 'Pets Beds', 'Accessories', NULL, 7500.00, '01_Pet_Bed.png', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (29, 'Leash', 'Accessories', NULL, 1500.00, '08_Leash.png', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (30, 'Retractable Leash', 'Accessories', NULL, 1800.00, '09_Retractable_Leash.png', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (31, 'Water Fountain', 'Accessories', NULL, 7900.00, '11_Water_Fountain.png', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (32, 'Water Bottle', 'Accessories', NULL, 950.00, '12_Water_Bottle.png', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (33, 'Grooming Brush', 'Accessories', NULL, 950.00, '13_Grooming_Brush.png', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (34, 'Nail Clipper', 'Accessories', NULL, 750.00, '14_Nail_Clipper.png', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (35, 'Pet Shampoo', 'Accessories', NULL, 1650.00, '15_Pet_Shampoo.png', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (36, 'Ear Cleaner', 'Accessories', NULL, 1400.00, '16_Ear_Cleaner.png', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (37, 'Tick & Flea Control', 'Toys', NULL, 1850.00, '17_Tick_and_Flea_Control.png', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (38, 'Litter Box', 'Accessories', NULL, 3800.00, '18_Litter_Box.png', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (39, 'Scratching Post', 'Accessories', NULL, 4500.00, '19_Scratching_Post.png', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (40, 'Pet Stairs', 'Accessories', NULL, 6900.00, '20_Pet_Stairs.png', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (41, 'Tennis Ball', 'Toys', NULL, 450.00, '01_Tennis_Ball.jpg', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (42, 'Rubber Chew Bonex', 'Food', NULL, 850.00, '02_Rubber_Chew_Bone.jpg', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (43, 'Rope Toy', 'Toys', NULL, 750.00, '03_Rope_Toy.jpg', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (44, 'Squeaky Duck', 'Toys', NULL, 900.00, '04_Squeaky_Duck.jpg', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (45, 'Chew Ring', 'Food', NULL, 800.00, '05_Chew_Ring.jpg', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (46, 'Plush Teddy', 'Toys', NULL, 1950.00, '06_Plush_Teddy.jpg', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (47, 'Cat Feather Wand', 'Toys', NULL, 650.00, '07_Cat_Feather_Wand.jpg', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (48, 'Cat Bell Ball', 'Toys', NULL, 850.00, '08_Cat_Bell_Ball.jpg', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (49, 'Ball Dispenser', 'Toys', NULL, 2200.00, '09_Treat_Ball_Dispenser.jpg', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (50, 'Puzzle Toy', 'Toys', NULL, 2600.00, '10_Interactive_Puzzle_Toy.jpg', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (51, 'Catnip Mouse', 'Toys', NULL, 450.00, '11_Catnip_Mouse.png', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (52, 'Laser Pointer', 'Toys', NULL, 500.00, '12_Laser_Pointer.png', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (53, 'Bouncy Ball', 'Toys', NULL, 550.00, '13_Bouncy_Ball.png', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (54, 'Flying Disc', 'Toys', NULL, 1100.00, '14_Flying_Disc.png', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (55, 'Tug Toy', 'Toys', NULL, 950.00, '15_Tug_Toy.png', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (56, 'Stuffed Bone', 'Toys', NULL, 950.00, '16_Stuffed_Bone.png', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (57, 'Crinkle Toy', 'Toys', NULL, 650.00, '17_Crinkle_Toy.jpg', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (58, 'Rolling Ball Toy', 'Toys', NULL, 1200.00, '18_Rolling_Ball_Toy.jpg', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (59, 'Teething Toy', 'Toys', NULL, 750.00, '19_Teething_Toy.png', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (60, 'Cat Tunnel', 'Toys', NULL, 2800.00, '20_Cat_Tunnel.png', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (61, 'Chicken Breast', 'Toys', NULL, 1100.00, 'chicken breast twist.png', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (62, 'Chicken Hearts', 'Toys', NULL, 1350.00, 'chicken hearts.png', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (63, 'Chicken Mixed', 'Toys', NULL, 1600.00, 'chicken mixed bag.png', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (64, 'Chicken Wings', 'Toys', NULL, 2400.00, 'chicken wings.png', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (65, 'Chicken,Apple+Veg', 'Toys', NULL, 950.00, 'chicken,apple+vegetable.png', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (66, 'Crocodile Tail', 'Toys', NULL, 1800.00, 'crocodile tail.png', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (67, 'Duck Feets', 'Toys', NULL, 1250.00, 'duck feets.png', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (68, 'duck+Green Veg', 'Toys', NULL, 1000.00, 'duck+green Veg.png', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (69, 'Fishy Treats', 'Food', NULL, 950.00, 'fishy treats.png', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (70, 'Fit 8 Rope Tug', 'Toys', NULL, 1250.00, 'fit 8 rope tug.jpeg', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (71, 'Flexi New Comfort', 'Toys', NULL, 2800.00, 'flexi new comfort tape.jpeg', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;
INSERT INTO products (product_id, product_name, category, description, price, image, stock_quantity, is_active) VALUES (72, 'Dogs and Cat Sofa', 'Toys', NULL, 8500.00, 'Dos and cat Sofa.jpeg', 100, 1) ON DUPLICATE KEY UPDATE product_name=VALUES(product_name), category=VALUES(category), price=VALUES(price), image=VALUES(image), is_active=1;

-- Original blog article shown on blog.html
INSERT INTO blog_posts (post_id, title, content, image, status) VALUES (1, 'How Many Times Should You Feed a Puppy Per Day?', 'The number of meals depends on your puppy’s age and breed. Getting the feeding schedule right is crucial for healthy growth.', NULL, 'published') ON DUPLICATE KEY UPDATE title=VALUES(title), content=VALUES(content), status='published';
