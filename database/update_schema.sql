-- Update Schema for FootballClub Management System

-- 1. Add formation to clubs
ALTER TABLE clubs ADD COLUMN IF NOT EXISTS formation VARCHAR(20) DEFAULT '4-3-3';

-- 2. Add is_starter and rating to players
ALTER TABLE players ADD COLUMN IF NOT EXISTS is_starter BOOLEAN DEFAULT FALSE;
ALTER TABLE players ADD COLUMN IF NOT EXISTS rating INTEGER DEFAULT 75;
ALTER TABLE players ADD COLUMN IF NOT EXISTS height INTEGER DEFAULT 180; -- in cm
ALTER TABLE players ADD COLUMN IF NOT EXISTS weight INTEGER DEFAULT 75; -- in kg

-- 3. Add estimated_cost to scouts
ALTER TABLE scouts ADD COLUMN IF NOT EXISTS estimated_cost DECIMAL(15, 2) DEFAULT 0.00;

-- Update existing data to have some starters for Real Madrid (Assuming club_id = 1)
UPDATE players SET is_starter = TRUE WHERE id IN (SELECT id FROM players WHERE club_id = 1 LIMIT 11);
