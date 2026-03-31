USE game_acc_store;

DROP TABLE IF EXISTS transactions;
DROP TABLE IF EXISTS accounts;
DROP TABLE IF EXISTS users;

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    balance DECIMAL(10, 2) DEFAULT 0.00,
    role ENUM('user', 'admin') DEFAULT 'user',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE accounts (
    id INT AUTO_INCREMENT PRIMARY KEY,
    game_name ENUM('Wuthering Waves', 'Uma Musume', 'Honkai: Star Rail', 'Stella Sora') NOT NULL,
    acc_type ENUM('Normal', 'Reroll', 'VIP') NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    ingame_username VARCHAR(100) DEFAULT 'Chưa cập nhật',
    ingame_password VARCHAR(100) DEFAULT 'Chưa cập nhật',
    description TEXT,
    status ENUM('available', 'sold') DEFAULT 'available',
    image_url VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE transactions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    type ENUM('deposit', 'buy_acc') NOT NULL,
    amount DECIMAL(10, 2) NOT NULL,
    description VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id)
);

INSERT INTO users (username, password, balance) VALUES ('testuser', '123456', 500000.00);

INSERT INTO accounts (game_name, acc_type, price, description, image_url, status) VALUES 
('Wuthering Waves', 'Reroll', 65000, '[ Asia ] 64000+ Astrite | 110+ Tides', 'images/wuthering waves/acc1.webp', 'available'),
('Wuthering Waves', 'Reroll', 85000, '[ Asia ] 69000+ Astrite | 150+ Tides', 'images/wuthering waves/acc2.webp', 'available'),
('Wuthering Waves', 'Reroll', 110000, '[ Asia ] 73000+ Astrite | 150+ Tides', 'images/wuthering waves/acc3.webp', 'available'),
('Wuthering Waves', 'Reroll', 50000, '[ Sea ] 61000+ Astrite | 120+ Tides', 'images/wuthering waves/acc4.webp', 'available'),
('Wuthering Waves', 'Reroll', 65000, '[ Sea ] 65000+ Astrite | 120+ Tides', 'images/wuthering waves/acc5.webp', 'available');

INSERT INTO accounts (game_name, acc_type, price, description, image_url, status) VALUES 
('Uma Musume', 'Reroll', 30000, '[ Global ] Uma Musume List Acc Reroll', 'images/Uma_Musume/acc1.webp', 'available'),
('Uma Musume', 'Reroll', 135000, '[ Global ] 47000+ Jewels | List acc Reroll 2', 'images/Uma_Musume/acc2.webp', 'available'),
('Uma Musume', 'Reroll', 230000, '[ JP ] 170000 Gem + Card SSR Như Hình #10', 'images/Uma_Musume/acc3.webp', 'available'),
('Uma Musume', 'Reroll', 310000, '[ JP ] 175000 Gem + Card SSR Như Hình #1', 'images/Uma_Musume/acc4.webp', 'available'),
('Uma Musume', 'Reroll', 500000, '[ JP ] 145000 Gem + Card SSR Như Hình #17', 'images/Uma_Musume/acc5.webp', 'available');

INSERT INTO accounts (game_name, acc_type, price, description, image_url, status) VALUES 
('Stella Sora', 'Reroll', 50000, '[ Global ] Stella Sora Reroll | 28000+ Gems | 80 Tickets | 50 Tickets', 'images/stella sora/j.webp', 'available');

