-- Seed Data for Real Madrid 2014

-- Insert Club
INSERT INTO clubs (name, founded_year, stadium, city) 
VALUES ('Real Madrid CF', 1902, 'Santiago Bernabéu', 'Madrid');

-- Get the club id (assuming it's 1)
-- Insert Players (2013-14 and 2014-15 squads)
INSERT INTO players (name, position, nationality, jersey_number, photo_url, club_id, is_starter, rating, height, weight) VALUES
('Iker Casillas', 'Goalkeeper', 'Spain', 1, 'assets/images/players/casillas.jpg', 1, TRUE, 88, 182, 84),
('Sergio Ramos', 'Defender', 'Spain', 4, 'assets/images/players/ramos.jpg', 1, TRUE, 89, 184, 82),
('Pepe', 'Defender', 'Portugal', 3, 'assets/images/players/pepe.jpg', 1, TRUE, 87, 188, 81),
('Marcelo', 'Defender', 'Brazil', 12, 'assets/images/players/marcelo.jpg', 1, TRUE, 86, 174, 75),
('Dani Carvajal', 'Defender', 'Spain', 15, 'assets/images/players/carvajal.jpg', 1, TRUE, 84, 173, 73),
('Raphaël Varane', 'Defender', 'France', 2, 'assets/images/players/varane.jpg', 1, FALSE, 83, 191, 81),
('Luka Modrić', 'Midfielder', 'Croatia', 19, 'assets/images/players/modric.jpg', 1, TRUE, 87, 172, 66),
('Xabi Alonso', 'Midfielder', 'Spain', 14, 'assets/images/players/alonso.jpg', 1, TRUE, 85, 183, 80),
('Ángel Di María', 'Midfielder', 'Argentina', 22, 'assets/images/players/dimaria.jpg', 1, TRUE, 86, 180, 70),
('Cristiano Ronaldo', 'Forward', 'Portugal', 7, 'assets/images/players/ronaldo.jpg', 1, TRUE, 94, 187, 83),
('Karim Benzema', 'Forward', 'France', 9, 'assets/images/players/benzema.jpg', 1, TRUE, 87, 185, 81),
('Gareth Bale', 'Forward', 'Wales', 11, 'assets/images/players/bale.jpg', 1, TRUE, 88, 185, 82),
('Toni Kroos', 'Midfielder', 'Germany', 8, 'assets/images/players/kroos.jpg', 1, FALSE, 85, 183, 76),
('James Rodríguez', 'Midfielder', 'Colombia', 10, 'assets/images/players/james.jpg', 1, FALSE, 84, 180, 75),
('Isco', 'Midfielder', 'Spain', 23, 'assets/images/players/isco.jpg', 1, FALSE, 83, 176, 74);

-- Insert Finances
INSERT INTO finances (transaction_type, amount, transaction_date, description) VALUES
('Income', 550000000.00, '2014-06-30', 'Annual Revenue 2013-14'),
('Expense', 80000000.00, '2014-07-22', 'Transfer Fee: James Rodríguez from Monaco'),
('Expense', 25000000.00, '2014-07-17', 'Transfer Fee: Toni Kroos from Bayern Munich'),
('Income', 75000000.00, '2014-08-26', 'Transfer Fee: Ángel Di María to Manchester United');

-- Insert Fixtures
INSERT INTO fixtures (opponent, fixture_date, venue, competition, result) VALUES
('Atletico Madrid', '2014-05-24 20:45:00', 'Estádio da Luz, Lisbon', 'UEFA Champions League Final', 'W 4-1 (AET)'),
('Sevilla', '2014-08-12 20:45:00', 'Cardiff City Stadium', 'UEFA Super Cup', 'W 2-0'),
('Cordoba', '2014-08-25 20:00:00', 'Santiago Bernabéu', 'La Liga', 'W 2-0'),
('Real Sociedad', '2014-08-31 21:00:00', 'Anoeta', 'La Liga', 'L 2-4');

-- Insert Practice Sessions
INSERT INTO practice_sessions (session_date, session_time, activity, description) VALUES
('2014-05-20', '10:00:00', 'Tactical Drill', 'Focus on defensive positioning for UCL final'),
('2014-05-21', '10:30:00', 'Set Pieces', 'Attacking corners and free kicks'),
('2014-08-10', '09:00:00', 'Fitness', 'Pre-season conditioning and sprint tests');

-- Insert Scouts
INSERT INTO scouts (name, region, target_player, status) VALUES
('Juni Calafat', 'South America', 'Martin Ødegaard', 'Active'),
('Graham Hunter', 'Europe', 'Marco Reus', 'Monitoring');
