-- FootballClub Management System: Proofs and Queries

-- 1. Get all players in the Real Madrid 2014 squad
SELECT * FROM players ORDER BY jersey_number;

-- 2. Calculate Total Income, Total Expenses, and Net Balance
SELECT 
    SUM(CASE WHEN transaction_type = 'Income' THEN amount ELSE 0 END) AS total_income,
    SUM(CASE WHEN transaction_type = 'Expense' THEN amount ELSE 0 END) AS total_expenses,
    SUM(CASE WHEN transaction_type = 'Income' THEN amount ELSE -amount END) AS net_balance
FROM finances;

-- 3. List all fixtures and their results, ordered by date
SELECT * FROM fixtures ORDER BY fixture_date;

-- 4. Count players by position
SELECT position, COUNT(*) as player_count 
FROM players 
GROUP BY position 
ORDER BY player_count DESC;

-- 5. Find all 'Active' scouts and their target regions
SELECT name, region, target_player 
FROM scouts 
WHERE status = 'Active';

-- 6. Get players with a specific nationality (e.g., Spain)
SELECT name, position, jersey_number 
FROM players 
WHERE nationality = 'Spain';
