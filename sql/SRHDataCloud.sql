CREATE TABLE Users(
	username VARCHAR(25) PRIMARY KEY,
	name VARCHAR(25),
	surname VARCHAR(25),
	email VARCHAR(100),
	dob DATE
);
CREATE TABLE Subscription(
	subscription_id INT PRIMARY KEY,
	type VARCHAR(10) CHECK (type IN ('low','mid','high')),
	monthly_price DECIMAL(10,2) CHECK (monthly_price BETWEEN 100 AND 1000),
	payment_type VARCHAR(20) CHECK (payment_type IN ('credit-card', 'PayPal', 'bank-transfer'))
);
CREATE TABLE UserSubscription (
    username VARCHAR(25) REFERENCES Users(username),
    subscription_id INT REFERENCES Subscription(subscription_id),
    start_date DATE,
    end_date DATE,
    PRIMARY KEY (username, subscription_id)
);
CREATE TABLE Game (
    game_id INT PRIMARY KEY,
    game_name VARCHAR(100),
    game_description VARCHAR(500)
);

CREATE TABLE Library (
    library_connection_token VARCHAR(100) PRIMARY KEY,
    username VARCHAR(50) REFERENCES Users(username),
    library_name VARCHAR(10) CHECK (library_name IN ('Steam','Epic Games'))
);
CREATE TABLE LibraryGame (
    library_connection_token VARCHAR(100) REFERENCES Library(library_connection_token),
    game_id INT REFERENCES Game(game_id),
    PRIMARY KEY (library_connection_token, game_id)
);
CREATE TABLE Computer (
    id INT PRIMARY KEY,
    price DECIMAL(10,2),
    cpu VARCHAR(100),
    gpu VARCHAR(100),
    time_bought DATE,
    maintenance_date DATE
);
CREATE TABLE PlaySession (
    game_id INT REFERENCES Game(game_id),
    computer_id INT REFERENCES Computer(id),
    library_connection_token VARCHAR(100) REFERENCES Library(library_connection_token),
    start_date_time TIMESTAMP,
    end_date_time TIMESTAMP,
    PRIMARY KEY (game_id, computer_id, library_connection_token)
);


INSERT INTO Users (username, name, surname, email, dob) VALUES
('dnritz0', 'dnritz1', 'dnritz2', 'dnritz3', '1997-06-24'),
('Daekon', 'Dogukan', 'Baysal', 'daekon@gmail.com', '1997-06-24'),
('gypsy', 'Ilya', 'Kazbayev', 'mrozenbaum1@gmail.com', '1990-03-06'),
('Marix', 'Daniil', 'Tashkan', 'marix@gmail.com', '1998-05-22');

INSERT INTO Subscription (subscription_id, type, monthly_price, payment_type) VALUES
(1, 'high', 450.00, 'credit-card'),
(2, 'mid', 350.00, 'PayPal'),
(3, 'low', 150.00, 'bank-transfer'),
(4, 'high', 450.00, 'credit-card'),
(5, 'low', 450.00, 'credit-card');
INSERT INTO UserSubscription (username, subscription_id, start_date, end_date) VALUES
('dnritz0', 1, '2021-02-18', '2021-10-18'),
('Daekon', 2, '2022-05-23', '2023-05-23'),
('gypsy', 3, '2022-12-03', '2023-06-03'),
('Marix', 5, '2021-04-11', '2023-12-31'),
('dnritz0', 4, '2021-10-19', '2022-10-19');
INSERT INTO Game (game_id, game_name, game_description) VALUES
(1, 'God of War: Ragnarok', 'God of War Ragnarök is an action-adventure game developed by Santa Monica Studio and published by Sony Interactive Entertainment. It was released worldwide on November 9, 2022, for the PlayStation 4 and PlayStation 5, marking the first cross-gen release in the God of War series.'),
(2, 'Cyberpunk 2077', 'Cyberpunk 2077 is an action role-playing video game developed by CD Projekt Red and published by CD Projekt. The story takes place in Night City, an open world set in the Cyberpunk universe.'),
(3, 'Assassin''s Creed Valhalla', 'Assassin''s Creed Valhalla is a 2020 action role-playing video game developed by Ubisoft Montreal and published by Ubisoft. It is the twelfth major installment in the Assassin''s Creed series, and the successor to 2018''s Assassin''s Creed Odyssey.'),
(4, 'The Witcher 3: Wild Hunt', 'The Witcher 3: Wild Hunt is a 2015 action role-playing game developed and published by CD Projekt. It is the sequel to the 2011 game The Witcher 2: Assassins of Kings and the third game in The Witcher video game series, played in an open world with a third-person perspective.'),
(5, 'Don''t Starve Together', 'Don''t Starve Together is the standalone multiplayer expansion of the uncompromising wilderness survival game, Don''t Starve. Now including Reign of Giants; adding new characters, seasons, creatures, biomes, and Giant new challenges to Don''t Starve Together.'),
(6, 'unkown game name ', 'No description');
INSERT INTO Library (library_connection_token, library_name, username) VALUES
('044e61f9d672', 'Steam', 'dnritz0'),
('9f9d8e6173ea', 'Epic Games', 'Daekon'),
('074a94021595', 'Steam', 'gypsy'),
('881cd083a7c2', 'Steam', 'Marix'),
('1e89613783dd', 'Epic Games', 'Marix');
INSERT INTO LibraryGame (library_connection_token, game_id) VALUES
('044e61f9d672', 1),
('044e61f9d672', 3),
('044e61f9d672', 4),
('9f9d8e6173ea', 2),
('074a94021595', 5),
('074a94021595', 6),
('074a94021595', 4),
('1e89613783dd', 2),
('1e89613783dd', 3),
('881cd083a7c2', 1),
('881cd083a7c2', 4);
INSERT INTO Computer (id, price, cpu, gpu, time_bought, maintenance_date) VALUES
(1, 12000, 'AMD Ryzen 3 4100 Processor', 'Nvidia GTX 1650', '2021-03-15', '2021-12-21'),
(2, 36000, 'Intel® Core™ i7-12700F Processor', 'Nvidia RTX 5080', '2022-01-27', '2022-06-30'),
(3, 66000, 'Intel® Core™ i9-12900K Processor', 'Nvidia RTX 5090', '2022-05-06', '2022-11-06'),
(4, 12000, 'AMD Ryzen 3 4100 Processor', 'Nvidia GTX 1650', '2021-03-15', '2021-12-21'),
(5, 36000, 'Intel® Core™ i7-12700F Processor', 'Nvidia RTX 5080', '2022-01-27', '2022-06-30'),
(6, 66000, 'Intel® Core™ i9-12900K Processor', 'Nvidia RTX 5090', '2022-05-06', '2022-11-06'),
(7, 12000, 'AMD Ryzen 3 4100 Processor', 'Nvidia GTX 1650', '2021-03-15', '2021-12-21'),
(8, 66000, 'Intel® Core™ i9-12900K Processor', 'Nvidia RTX 5090', '2022-05-06', '2022-11-06'),
(9, 36000, 'Intel® Core™ i7-12700F Processor', 'Nvidia RTX 3080', '2022-01-27', '2022-06-30'),
(10, 12000, 'AMD Ryzen 3 4100 Processor', 'Nvidia GTX 1650', '2021-03-15', '2021-12-21'),
(11, 66000, 'Intel® Core™ i9-12900K Processor', 'Nvidia RTX 5090', '2022-05-06', '2022-11-06'),
(12, 36000, 'Intel® Core™ i7-12700F Processor', 'Nvidia RTX 4080', '2022-01-27', '2022-06-30'),
(13, 66000, 'Intel® Core™ i9-12900K Processor', 'Nvidia RTX 3090', '2022-05-06', '2022-11-06'),
(14, 66000, 'Intel® Core™ i9-12900K Processor', 'Nvidia RTX 3090', '2022-05-06', '2022-11-06'),
(15, 36000, 'Intel® Core™ i7-12700F Processor', 'Nvidia RTX 3080', '2022-01-27', '2022-06-30'),
(16, 66000, 'Intel® Core™ i9-12900K Processor', 'Nvidia RTX 3090', '2022-05-06', '2022-11-06'),
(17, 36000, 'Intel® Core™ i7-12700F Proceccor', 'Nvidia RTX 5080', '2022-01-27', '2022-06-30'),
(18, 36000, 'Intel® Core™ i7-12700F Processor', 'Nvidia RTX 3080', '2022-01-27', '2022-06-30'),
(19, 12000, 'AMD Ryzen 3 4100 Processor', 'Nvidia GTX 1650', '2021-03-15', '2021-12-21');

INSERT INTO PlaySession (game_id, computer_id, library_connection_token, start_date_time, end_date_time) VALUES
(1, 4, '044e61f9d672', '2022-10-10 13:50:00', '2022-10-10 15:50:00'),
(2, 2, '9f9d8e6173ea', '2022-11-08 18:36:00', '2022-11-08 23:06:00'),
(6, 6, '074a94021595', '2022-04-23 09:50:00', '2022-04-23 12:53:00'),
(3, 3, '1e89613783dd', '2022-10-18 21:38:00', '2022-10-18 22:01:00'),
(3, 1, '044e61f9d672', '2022-10-14 13:50:00', '2022-10-14 15:50:00'),
(2, 10, '9f9d8e6173ea', '2022-04-23 09:50:00', '2022-04-23 13:53:00'),
(5, 12, '074a94021595', '2022-10-16 13:58:00', '2022-10-16 15:47:00'),
(4, 8, '881cd083a7c2', '2022-11-13 22:10:00', '2022-11-14 00:26:00'),
(4, 19, '044e61f9d672', '2022-11-13 22:10:00', '2022-11-14 00:26:00');