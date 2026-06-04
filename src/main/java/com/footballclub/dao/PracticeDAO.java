package com.footballclub.dao;

import com.footballclub.db.DBConnection;
import com.footballclub.model.PracticeSession;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PracticeDAO {
    private static final String INSERT_PRACTICE_SQL = "INSERT INTO practice_sessions (session_date, session_time, activity, description) VALUES (?, ?, ?, ?);";
    private static final String SELECT_ALL_PRACTICE = "SELECT * FROM practice_sessions ORDER BY session_date DESC;";
    private static final String DELETE_PRACTICE_SQL = "DELETE FROM practice_sessions WHERE id = ?;";

    public void insertPractice(PracticeSession session) throws SQLException {
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(INSERT_PRACTICE_SQL)) {
            preparedStatement.setDate(1, new java.sql.Date(session.getSessionDate().getTime()));
            preparedStatement.setTime(2, session.getSessionTime());
            preparedStatement.setString(3, session.getActivity());
            preparedStatement.setString(4, session.getDescription());
            preparedStatement.executeUpdate();
        }
    }

    public List<PracticeSession> selectAllSessions() {
        List<PracticeSession> sessions = new ArrayList<>();
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(SELECT_ALL_PRACTICE)) {
            ResultSet rs = preparedStatement.executeQuery();
            while (rs.next()) {
                int id = rs.getInt("id");
                Date date = rs.getDate("session_date");
                Time time = rs.getTime("session_time");
                String activity = rs.getString("activity");
                String desc = rs.getString("description");
                sessions.add(new PracticeSession(id, date, time, activity, desc));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return sessions;
    }

    public boolean deleteSession(int id) throws SQLException {
        boolean rowDeleted;
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(DELETE_PRACTICE_SQL)) {
            statement.setInt(1, id);
            rowDeleted = statement.executeUpdate() > 0;
        }
        return rowDeleted;
    }
}
