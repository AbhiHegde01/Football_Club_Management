-- Extended Seed Data for FootballClub Management System

-- 1. Add Bench Players for Real Madrid (Assuming club_id = 1)
-- These will have is_starter = FALSE
INSERT INTO players (name, position, nationality, jersey_number, photo_url, club_id, is_starter, rating, height, weight) VALUES
('Keylor Navas', 'Goalkeeper', 'Costa Rica', 13, 'assets/images/players/navas.jpg', 1, FALSE, 82, 185, 80),
('Nacho Fernández', 'Defender', 'Spain', 18, 'assets/images/players/nacho.jpg', 1, FALSE, 78, 180, 76),
('Fabio Coentrão', 'Defender', 'Portugal', 5, 'assets/images/players/coentrao.jpg', 1, FALSE, 79, 179, 70),
('Álvaro Arbeloa', 'Defender', 'Spain', 17, 'assets/images/players/arbeloa.jpg', 1, FALSE, 77, 184, 79),
('Sami Khedira', 'Midfielder', 'Germany', 6, 'assets/images/players/khedira.jpg', 1, FALSE, 81, 189, 90),
('Asier Illarramendi', 'Midfielder', 'Spain', 24, 'assets/images/players/illarramendi.jpg', 1, FALSE, 76, 179, 75),
('Jesé Rodríguez', 'Forward', 'Spain', 20, 'assets/images/players/jese.jpg', 1, FALSE, 75, 178, 72),
('Chicharito Hernández', 'Forward', 'Mexico', 14, 'assets/images/players/chicharito.jpg', 1, FALSE, 80, 175, 73);

-- 2. Add High-Profile Scouting Targets
-- These include estimated_cost for the 'Buy' feature
INSERT INTO scouts (name, region, target_player, status, estimated_cost) VALUES
('Juni Calafat', 'Europe', 'Paul Pogba', 'Active', 85000000.00),
('Graham Hunter', 'Germany', 'Marco Reus', 'Active', 55000000.00),
('Zinedine Zidane', 'Belgium', 'Eden Hazard', 'Monitoring', 90000000.00),
('Roberto Carlos', 'Italy', 'Arturo Vidal', 'Active', 45000000.00),
('Fernando Hierro', 'England', 'David De Gea', 'Interested', 40000000.00),
('Butragueño', 'Poland', 'Robert Lewandowski', 'Active', 75000000.00);
