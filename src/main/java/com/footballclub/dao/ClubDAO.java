package com.footballclub.dao;

import com.footballclub.db.DBConnection;
import com.footballclub.model.Club;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ClubDAO {
    private static final String SELECT_CLUB_BY_ID = "SELECT * FROM clubs WHERE id = ?;";
    private static final String SELECT_ALL_CLUBS = "SELECT * FROM clubs;";

    public Club selectClub(int id) {
        Club club = null;
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(SELECT_CLUB_BY_ID)) {
            preparedStatement.setInt(1, id);
            ResultSet rs = preparedStatement.executeQuery();

            while (rs.next()) {
                String name = rs.getString("name");
                int year = rs.getInt("founded_year");
                String stadium = rs.getString("stadium");
                String city = rs.getString("city");
                String formation = rs.getString("formation");
                club = new Club(id, name, year, stadium, city, formation);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return club;
    }

    public List<Club> selectAllClubs() {
        List<Club> clubs = new ArrayList<>();
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(SELECT_ALL_CLUBS)) {
            ResultSet rs = preparedStatement.executeQuery();

            while (rs.next()) {
                int id = rs.getInt("id");
                String name = rs.getString("name");
                int year = rs.getInt("founded_year");
                String stadium = rs.getString("stadium");
                String city = rs.getString("city");
                String formation = rs.getString("formation");
                clubs.add(new Club(id, name, year, stadium, city, formation));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return clubs;
    }

    public void updateFormation(int id, String formation) throws SQLException {
        String sql = "UPDATE clubs SET formation = ? WHERE id = ?;";
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(sql)) {
            statement.setString(1, formation);
            statement.setInt(2, id);
            statement.executeUpdate();
        }
    }
}
