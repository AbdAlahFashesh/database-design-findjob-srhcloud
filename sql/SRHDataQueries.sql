--1
SELECT username, name, surname, email FROM Users;
--2
SELECT price, cpu, gpu FROM Computer 
WHERE price > 15000 
AND time_bought > '2026-01-30' 
AND maintenance_date > '2026-06-10';
--3
SELECT 
    Users.name, 
    Users.surname, 
    UserSubscription.start_date
FROM Users
JOIN UserSubscription ON Users.username = UserSubscription.username
WHERE UserSubscription.start_date > '2026-01-01';
--4
SELECT 
    name, 
    surname, 
    LibraryGame.game_id
FROM Users
JOIN Library ON Users.username = Library.username
JOIN LibraryGame ON Library.library_connection_token = LibraryGame.library_connection_token;
--5
SELECT name, surname
FROM Users
JOIN Library ON Users.username = Library.username
JOIN PlaySession ON Library.library_connection_token = PlaySession.library_connection_token
JOIN Game ON PlaySession.game_id = Game.game_id
JOIN Computer ON PlaySession.computer_id = Computer.id
WHERE Game.game_name = 'Assassin''s Creed Valhalla'
  AND PlaySession.start_date_time > '2022-10-17 23:59:59'
  AND Computer.gpu = 'Nvidia RTX 5090';
--6
SELECT name, surname, 
       SUM(PlaySession.end_date_time - PlaySession.start_date_time) AS total_play_time
FROM Users
JOIN Library ON Users.username = Library.username
JOIN PlaySession ON Library.library_connection_token = PlaySession.library_connection_token
JOIN Game ON PlaySession.game_id = Game.game_id
WHERE Game.game_name = 'Assassin''s Creed Valhalla'
GROUP BY Users.name, Users.surname;
