-- Fix lineup_position for existing starters who don't have one set
-- This assigns positions 0-10 based on jersey_number order within starters

-- Add columns if they don't exist yet (defensive)
ALTER TABLE players ADD COLUMN IF NOT EXISTS lineup_position INTEGER DEFAULT -1;
ALTER TABLE players ADD COLUMN IF NOT EXISTS pac INTEGER DEFAULT 70;
ALTER TABLE players ADD COLUMN IF NOT EXISTS sho INTEGER DEFAULT 70;
ALTER TABLE players ADD COLUMN IF NOT EXISTS pas INTEGER DEFAULT 70;
ALTER TABLE players ADD COLUMN IF NOT EXISTS dri INTEGER DEFAULT 70;
ALTER TABLE players ADD COLUMN IF NOT EXISTS def INTEGER DEFAULT 70;
ALTER TABLE players ADD COLUMN IF NOT EXISTS phy INTEGER DEFAULT 70;

-- Reassign lineup_positions for all starters cleanly (0 to N-1 ordered by jersey_number)
WITH ranked AS (
    SELECT id, ROW_NUMBER() OVER (ORDER BY jersey_number ASC) - 1 AS new_pos
    FROM players WHERE is_starter = TRUE
)
UPDATE players SET lineup_position = ranked.new_pos
FROM ranked WHERE players.id = ranked.id;

-- Set lineup_position = -1 for all non-starters
UPDATE players SET lineup_position = -1 WHERE is_starter = FALSE OR is_starter IS NULL;

-- Update Real Madrid players with realistic FIFA-style stats
-- Casillas (GK)
UPDATE players SET pac=57, sho=15, pas=50, dri=44, def=20, phy=65 WHERE name='Iker Casillas';
-- Ramos (CB)
UPDATE players SET pac=77, sho=55, pas=67, dri=68, def=91, phy=85 WHERE name='Sergio Ramos';
-- Pepe (CB)
UPDATE players SET pac=70, sho=42, pas=58, dri=60, def=87, phy=84 WHERE name='Pepe';
-- Marcelo (LB)
UPDATE players SET pac=82, sho=63, pas=79, dri=83, def=70, phy=77 WHERE name='Marcelo';
-- Carvajal (RB)
UPDATE players SET pac=80, sho=52, pas=68, dri=72, def=82, phy=76 WHERE name='Dani Carvajal';
-- Varane (CB)
UPDATE players SET pac=87, sho=35, pas=62, dri=70, def=86, phy=80 WHERE name='Raphaël Varane';
-- Modric (CM)
UPDATE players SET pac=75, sho=76, pas=89, dri=90, def=72, phy=65 WHERE name='Luka Modrić';
-- Xabi Alonso (CDM)
UPDATE players SET pac=58, sho=71, pas=90, dri=72, def=77, phy=81 WHERE name='Xabi Alonso';
-- Di Maria (LM)
UPDATE players SET pac=91, sho=80, pas=82, dri=87, def=62, phy=67 WHERE name='Ángel Di María';
-- Ronaldo (RW/ST)
UPDATE players SET pac=94, sho=94, pas=83, dri=95, def=37, phy=88 WHERE name='Cristiano Ronaldo';
-- Benzema (ST)
UPDATE players SET pac=76, sho=84, pas=79, dri=87, def=38, phy=75 WHERE name='Karim Benzema';
-- Bale (LW)
UPDATE players SET pac=95, sho=82, pas=69, dri=84, def=44, phy=82 WHERE name='Gareth Bale';
-- Kroos (CM)
UPDATE players SET pac=53, sho=79, pas=93, dri=79, def=52, phy=73 WHERE name='Toni Kroos';
-- James (CAM)
UPDATE players SET pac=70, sho=80, pas=88, dri=83, def=36, phy=66 WHERE name='James Rodríguez';
-- Isco (CAM)
UPDATE players SET pac=73, sho=73, pas=84, dri=88, def=39, phy=60 WHERE name='Isco';
-- Navas (GK)
UPDATE players SET pac=61, sho=13, pas=47, dri=42, def=18, phy=68 WHERE name='Keylor Navas';
-- Khedira (CDM)
UPDATE players SET pac=70, sho=73, pas=74, dri=72, def=80, phy=84 WHERE name='Sami Khedira';
-- Chicharito (ST)
UPDATE players SET pac=82, sho=82, pas=60, dri=74, def=25, phy=65 WHERE name='Chicharito Hernández';
