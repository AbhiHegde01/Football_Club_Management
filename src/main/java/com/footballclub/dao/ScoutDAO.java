package com.footballclub.dao;

import com.footballclub.db.DBConnection;
import com.footballclub.model.Scout;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ScoutDAO {
    private static final String INSERT_SCOUT_SQL = "INSERT INTO scouts (name, region, target_player, status, estimated_cost) VALUES (?, ?, ?, ?, ?);";
    private static final String SELECT_ALL_SCOUTS = "SELECT * FROM scouts;";
    private static final String DELETE_SCOUT_SQL = "DELETE FROM scouts WHERE id = ?;";

    public void insertScout(Scout scout) throws SQLException {
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(INSERT_SCOUT_SQL)) {
            preparedStatement.setString(1, scout.getName());
            preparedStatement.setString(2, scout.getRegion());
            preparedStatement.setString(3, scout.getTargetPlayer());
            preparedStatement.setString(4, scout.getStatus());
            preparedStatement.setDouble(5, scout.getEstimatedCost());
            preparedStatement.executeUpdate();
        }
    }

    public List<Scout> selectAllScouts() {
        List<Scout> scouts = new ArrayList<>();
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(SELECT_ALL_SCOUTS)) {
            ResultSet rs = preparedStatement.executeQuery();
            while (rs.next()) {
                int id = rs.getInt("id");
                String name = rs.getString("name");
                String region = rs.getString("region");
                String target = rs.getString("target_player");
                String status = rs.getString("status");
                double cost = rs.getDouble("estimated_cost");
                scouts.add(new Scout(id, name, region, target, status, cost));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return scouts;
    }

    public Scout selectScout(int id) {
        Scout scout = null;
        String sql = "SELECT * FROM scouts WHERE id = ?;";
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(sql)) {
            preparedStatement.setInt(1, id);
            ResultSet rs = preparedStatement.executeQuery();
            while (rs.next()) {
                String name = rs.getString("name");
                String region = rs.getString("region");
                String target = rs.getString("target_player");
                String status = rs.getString("status");
                double cost = rs.getDouble("estimated_cost");
                scout = new Scout(id, name, region, target, status, cost);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return scout;
    }

    public void updateScoutStatus(int id, String status) throws SQLException {
        String sql = "UPDATE scouts SET status = ? WHERE id = ?;";
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setString(1, status);
            statement.setInt(2, id);
            statement.executeUpdate();
        }
    }


    public boolean deleteScout(int id) throws SQLException {
        boolean rowDeleted;
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(DELETE_SCOUT_SQL)) {
            statement.setInt(1, id);
            rowDeleted = statement.executeUpdate() > 0;
        }
        return rowDeleted;
    }
}
