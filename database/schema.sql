-- Database Schema for FootballClub Management System

-- Drop tables if they exist to allow clean re-runs
DROP TABLE IF EXISTS scouts CASCADE;
DROP TABLE IF EXISTS practice_sessions CASCADE;
DROP TABLE IF EXISTS fixtures CASCADE;
DROP TABLE IF EXISTS finances CASCADE;
DROP TABLE IF EXISTS players CASCADE;
DROP TABLE IF EXISTS clubs CASCADE;

-- Clubs Table
CREATE TABLE clubs (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    founded_year INTEGER,
    stadium VARCHAR(100),
    city VARCHAR(100)
);

-- Players Table
CREATE TABLE players (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    position VARCHAR(50),
    nationality VARCHAR(50),
    jersey_number INTEGER,
    photo_url VARCHAR(255),
    club_id INTEGER REFERENCES clubs(id) ON DELETE CASCADE
);

-- Finances Table
CREATE TABLE finances (
    id SERIAL PRIMARY KEY,
    transaction_type VARCHAR(20) CHECK (transaction_type IN ('Income', 'Expense')),
    amount DECIMAL(15, 2) NOT NULL,
    transaction_date DATE DEFAULT CURRENT_DATE,
    description TEXT
);

-- Fixtures Table
CREATE TABLE fixtures (
    id SERIAL PRIMARY KEY,
    opponent VARCHAR(100) NOT NULL,
    fixture_date TIMESTAMP NOT NULL,
    venue VARCHAR(100),
    competition VARCHAR(100),
    result VARCHAR(20) -- e.g., 'W 3-1', 'L 0-1', 'D 2-2' or 'TBD'
);

-- Practice Sessions Table
CREATE TABLE practice_sessions (
    id SERIAL PRIMARY KEY,
    session_date DATE NOT NULL,
    session_time TIME,
    activity VARCHAR(100),
    description TEXT
);

-- Scouts Table
CREATE TABLE scouts (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    region VARCHAR(100),
    target_player VARCHAR(100),
    status VARCHAR(50) DEFAULT 'Active'
);
