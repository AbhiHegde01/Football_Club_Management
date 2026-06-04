package com.footballclub.dao;

import com.footballclub.db.DBConnection;
import com.footballclub.model.Player;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PlayerDAO {
    private static final String INSERT_PLAYER_SQL = "INSERT INTO players (name, position, nationality, jersey_number, photo_url, club_id, is_starter, rating, height, weight, lineup_position, pac, sho, pas, dri, def, phy, goals, successful_passes, goals_outside_box, penalties) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?);";
    private static final String SELECT_PLAYER_BY_ID = "SELECT * FROM players WHERE id = ?;";
    private static final String SELECT_ALL_PLAYERS = "SELECT * FROM players ORDER BY is_starter DESC, lineup_position ASC, jersey_number ASC;";
    private static final String DELETE_PLAYER_SQL = "DELETE FROM players WHERE id = ?;";
    private static final String UPDATE_PLAYER_SQL = "UPDATE players SET name = ?, position = ?, nationality = ?, jersey_number = ?, photo_url = ?, is_starter = ?, rating = ?, height = ?, weight = ?, lineup_position = ?, pac = ?, sho = ?, pas = ?, dri = ?, def = ?, phy = ?, goals = ?, successful_passes = ?, goals_outside_box = ?, penalties = ? WHERE id = ?;";

    public PlayerDAO() {}

    public void insertPlayer(Player player) throws SQLException {
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(INSERT_PLAYER_SQL)) {
            preparedStatement.setString(1, player.getName());
            preparedStatement.setString(2, player.getPosition());
            preparedStatement.setString(3, player.getNationality());
            preparedStatement.setInt(4, player.getJerseyNumber());
            preparedStatement.setString(5, player.getPhotoUrl());
            preparedStatement.setInt(6, player.getClubId());
            preparedStatement.setBoolean(7, player.isStarter());
            preparedStatement.setInt(8, player.getRating());
            preparedStatement.setInt(9, player.getHeight());
            preparedStatement.setInt(10, player.getWeight());
            preparedStatement.setInt(11, player.getLineupPosition());
            preparedStatement.setInt(12, player.getPac());
            preparedStatement.setInt(13, player.getSho());
            preparedStatement.setInt(14, player.getPas());
            preparedStatement.setInt(15, player.getDri());
            preparedStatement.setInt(16, player.getDef());
            preparedStatement.setInt(17, player.getPhy());
            preparedStatement.setInt(18, player.getGoals());
            preparedStatement.setInt(19, player.getSuccessfulPasses());
            preparedStatement.setInt(20, player.getGoalsOutsideBox());
            preparedStatement.setInt(21, player.getPenalties());
            preparedStatement.executeUpdate();
        }
    }

    public Player selectPlayer(int id) {
        Player player = null;
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(SELECT_PLAYER_BY_ID)) {
            preparedStatement.setInt(1, id);
            ResultSet rs = preparedStatement.executeQuery();

            while (rs.next()) {
                String name = rs.getString("name");
                String position = rs.getString("position");
                String nationality = rs.getString("nationality");
                int jerseyNumber = rs.getInt("jersey_number");
                String photoUrl = rs.getString("photo_url");
                int clubId = rs.getInt("club_id");
                boolean isStarter = rs.getBoolean("is_starter");
                int rating = rs.getInt("rating");
                int height = rs.getInt("height");
                int weight = rs.getInt("weight");
                int lineupPosition = rs.getInt("lineup_position");
                int pac = rs.getInt("pac");
                int sho = rs.getInt("sho");
                int pas = rs.getInt("pas");
                int dri = rs.getInt("dri");
                int def = rs.getInt("def");
                int phy = rs.getInt("phy");
                int goals = rs.getInt("goals");
                int successfulPasses = rs.getInt("successful_passes");
                int goalsOutsideBox = rs.getInt("goals_outside_box");
                int penalties = rs.getInt("penalties");
                player = new Player(id, name, position, nationality, jerseyNumber, photoUrl, clubId, isStarter, rating, height, weight, lineupPosition, pac, sho, pas, dri, def, phy, goals, successfulPasses, goalsOutsideBox, penalties);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return player;
    }

    public List<Player> selectAllPlayers() {
        List<Player> players = new ArrayList<>();
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(SELECT_ALL_PLAYERS)) {
            ResultSet rs = preparedStatement.executeQuery();

            while (rs.next()) {
                int id = rs.getInt("id");
                String name = rs.getString("name");
                String position = rs.getString("position");
                String nationality = rs.getString("nationality");
                int jerseyNumber = rs.getInt("jersey_number");
                String photoUrl = rs.getString("photo_url");
                int clubId = rs.getInt("club_id");
                boolean isStarter = rs.getBoolean("is_starter");
                int rating = rs.getInt("rating");
                int height = rs.getInt("height");
                int weight = rs.getInt("weight");
                int lineupPosition = rs.getInt("lineup_position");
                int pac = rs.getInt("pac");
                int sho = rs.getInt("sho");
                int pas = rs.getInt("pas");
                int dri = rs.getInt("dri");
                int def = rs.getInt("def");
                int phy = rs.getInt("phy");
                int goals = rs.getInt("goals");
                int successfulPasses = rs.getInt("successful_passes");
                int goalsOutsideBox = rs.getInt("goals_outside_box");
                int penalties = rs.getInt("penalties");
                players.add(new Player(id, name, position, nationality, jerseyNumber, photoUrl, clubId, isStarter, rating, height, weight, lineupPosition, pac, sho, pas, dri, def, phy, goals, successfulPasses, goalsOutsideBox, penalties));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return players;
    }

    public boolean deletePlayer(int id) throws SQLException {
        boolean rowDeleted;
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(DELETE_PLAYER_SQL)) {
            statement.setInt(1, id);
            rowDeleted = statement.executeUpdate() > 0;
        }
        return rowDeleted;
    }

    public boolean updatePlayer(Player player) throws SQLException {
        boolean rowUpdated;
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(UPDATE_PLAYER_SQL)) {
            statement.setString(1, player.getName());
            statement.setString(2, player.getPosition());
            statement.setString(3, player.getNationality());
            statement.setInt(4, player.getJerseyNumber());
            statement.setString(5, player.getPhotoUrl());
            statement.setBoolean(6, player.isStarter());
            statement.setInt(7, player.getRating());
            statement.setInt(8, player.getHeight());
            statement.setInt(9, player.getWeight());
            statement.setInt(10, player.getLineupPosition());
            statement.setInt(11, player.getPac());
            statement.setInt(12, player.getSho());
            statement.setInt(13, player.getPas());
            statement.setInt(14, player.getDri());
            statement.setInt(15, player.getDef());
            statement.setInt(16, player.getPhy());
            statement.setInt(17, player.getGoals());
            statement.setInt(18, player.getSuccessfulPasses());
            statement.setInt(19, player.getGoalsOutsideBox());
            statement.setInt(20, player.getPenalties());
            statement.setInt(21, player.getId());
            rowUpdated = statement.executeUpdate() > 0;
        }
        return rowUpdated;
    }

    public void updateStartingLineup(int playerId, boolean isStarter) throws SQLException {
        if (isStarter) {
            // Get next available lineup_position first
            int nextPos = 0;
            String selectSql = "SELECT COALESCE(MAX(lineup_position), -1) + 1 FROM players WHERE is_starter = true;";
            try (Connection connection = DBConnection.getConnection();
                 PreparedStatement ps = connection.prepareStatement(selectSql);
                 ResultSet rs = ps.executeQuery()) {
                if (rs.next()) nextPos = rs.getInt(1);
            }
            String updateSql = "UPDATE players SET is_starter = true, lineup_position = ? WHERE id = ?;";
            try (Connection connection = DBConnection.getConnection();
                 PreparedStatement statement = connection.prepareStatement(updateSql)) {
                statement.setInt(1, nextPos);
                statement.setInt(2, playerId);
                statement.executeUpdate();
            }
        } else {
            String sql = "UPDATE players SET is_starter = false, lineup_position = -1 WHERE id = ?;";
            try (Connection connection = DBConnection.getConnection();
                 PreparedStatement statement = connection.prepareStatement(sql)) {
                statement.setInt(1, playerId);
                statement.executeUpdate();
            }
        }
    }

    public void swapLineupPositions(int p1Id, int p2Id) throws SQLException {
        try (Connection connection = DBConnection.getConnection()) {
            connection.setAutoCommit(false);
            try {
                int p1Pos = -1, p2Pos = -1;
                try (PreparedStatement ps = connection.prepareStatement("SELECT id, lineup_position FROM players WHERE id IN (?, ?)")) {
                    ps.setInt(1, p1Id);
                    ps.setInt(2, p2Id);
                    try (ResultSet rs = ps.executeQuery()) {
                        while (rs.next()) {
                            if (rs.getInt("id") == p1Id) p1Pos = rs.getInt("lineup_position");
                            else p2Pos = rs.getInt("lineup_position");
                        }
                    }
                }

                try (PreparedStatement ps = connection.prepareStatement("UPDATE players SET lineup_position = ? WHERE id = ?")) {
                    ps.setInt(1, p2Pos);
                    ps.setInt(2, p1Id);
                    ps.executeUpdate();
                    ps.setInt(1, p1Pos);
                    ps.setInt(2, p2Id);
                    ps.executeUpdate();
                }
                connection.commit();
            } catch (SQLException e) {
                connection.rollback();
                throw e;
            }
        }
    }

    public void swapStarterWithSubstitute(int starterId, int subId) throws SQLException {
        try (Connection connection = DBConnection.getConnection()) {
            connection.setAutoCommit(false);
            try {
                int starterPos = -1;
                try (PreparedStatement ps = connection.prepareStatement("SELECT lineup_position FROM players WHERE id = ?")) {
                    ps.setInt(1, starterId);
                    try (ResultSet rs = ps.executeQuery()) {
                        if (rs.next()) starterPos = rs.getInt(1);
                    }
                }

                try (PreparedStatement ps = connection.prepareStatement("UPDATE players SET is_starter = false, lineup_position = -1 WHERE id = ?")) {
                    ps.setInt(1, starterId);
                    ps.executeUpdate();
                }

                try (PreparedStatement ps = connection.prepareStatement("UPDATE players SET is_starter = true, lineup_position = ? WHERE id = ?")) {
                    ps.setInt(1, starterPos);
                    ps.setInt(2, subId);
                    ps.executeUpdate();
                }
                connection.commit();
            } catch (SQLException e) {
                connection.rollback();
                throw e;
            }
        }
    }
}
