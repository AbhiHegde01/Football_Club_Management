package com.footballclub.dao;

import com.footballclub.db.DBConnection;
import com.footballclub.model.Fixture;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class FixtureDAO {
    private static final String INSERT_FIXTURE_SQL = "INSERT INTO fixtures (opponent, fixture_date, venue, competition, result) VALUES (?, ?, ?, ?, ?);";
    private static final String SELECT_ALL_FIXTURES = "SELECT * FROM fixtures ORDER BY fixture_date;";
    private static final String SELECT_FIXTURE_BY_ID = "SELECT * FROM fixtures WHERE id = ?;";
    private static final String DELETE_FIXTURE_SQL = "DELETE FROM fixtures WHERE id = ?;";

    public FixtureDAO() {}

    public void insertFixture(Fixture fixture) throws SQLException {
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(INSERT_FIXTURE_SQL)) {
            preparedStatement.setString(1, fixture.getOpponent());
            preparedStatement.setTimestamp(2, new java.sql.Timestamp(fixture.getFixtureDate().getTime()));
            preparedStatement.setString(3, fixture.getVenue());
            preparedStatement.setString(4, fixture.getCompetition());
            preparedStatement.setString(5, fixture.getResult());
            preparedStatement.executeUpdate();
        }
    }

    public List<Fixture> selectAllFixtures() {
        List<Fixture> fixtures = new ArrayList<>();
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(SELECT_ALL_FIXTURES)) {
            ResultSet rs = preparedStatement.executeQuery();

            while (rs.next()) {
                int id = rs.getInt("id");
                String opponent = rs.getString("opponent");
                Timestamp date = rs.getTimestamp("fixture_date");
                String venue = rs.getString("venue");
                String competition = rs.getString("competition");
                String result = rs.getString("result");
                fixtures.add(new Fixture(id, opponent, date, venue, competition, result));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return fixtures;
    }

    public Fixture selectFixture(int id) {
        Fixture fixture = null;
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(SELECT_FIXTURE_BY_ID)) {
            preparedStatement.setInt(1, id);
            ResultSet rs = preparedStatement.executeQuery();

            while (rs.next()) {
                String opponent = rs.getString("opponent");
                Timestamp date = rs.getTimestamp("fixture_date");
                String venue = rs.getString("venue");
                String competition = rs.getString("competition");
                String result = rs.getString("result");
                fixture = new Fixture(id, opponent, date, venue, competition, result);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return fixture;
    }

    public boolean deleteFixture(int id) throws SQLException {
        boolean rowDeleted;
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(DELETE_FIXTURE_SQL)) {
            statement.setInt(1, id);
            rowDeleted = statement.executeUpdate() > 0;
        }
        return rowDeleted;
    }
}
