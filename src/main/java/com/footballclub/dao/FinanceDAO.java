package com.footballclub.dao;

import com.footballclub.db.DBConnection;
import com.footballclub.model.Finance;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class FinanceDAO {
    private static final String INSERT_FINANCE_SQL = "INSERT INTO finances (transaction_type, amount, transaction_date, description) VALUES (?, ?, ?, ?);";
    private static final String SELECT_ALL_FINANCE = "SELECT * FROM finances ORDER BY transaction_date DESC;";
    private static final String SELECT_FINANCE_BY_ID = "SELECT * FROM finances WHERE id = ?;";
    private static final String DELETE_FINANCE_SQL = "DELETE FROM finances WHERE id = ?;";

    public FinanceDAO() {}

    public void insertFinance(Finance finance) throws SQLException {
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(INSERT_FINANCE_SQL)) {
            preparedStatement.setString(1, finance.getTransactionType());
            preparedStatement.setDouble(2, finance.getAmount());
            preparedStatement.setDate(3, new java.sql.Date(finance.getTransactionDate().getTime()));
            preparedStatement.setString(4, finance.getDescription());
            preparedStatement.executeUpdate();
        }
    }

    public List<Finance> selectAllFinance() {
        List<Finance> finances = new ArrayList<>();
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(SELECT_ALL_FINANCE)) {
            ResultSet rs = preparedStatement.executeQuery();

            while (rs.next()) {
                int id = rs.getInt("id");
                String type = rs.getString("transaction_type");
                double amount = rs.getDouble("amount");
                Date date = rs.getDate("transaction_date");
                String desc = rs.getString("description");
                finances.add(new Finance(id, type, amount, date, desc));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return finances;
    }

    public Finance selectFinance(int id) {
        Finance finance = null;
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement preparedStatement = connection.prepareStatement(SELECT_FINANCE_BY_ID)) {
            preparedStatement.setInt(1, id);
            ResultSet rs = preparedStatement.executeQuery();

            while (rs.next()) {
                String type = rs.getString("transaction_type");
                double amount = rs.getDouble("amount");
                Date date = rs.getDate("transaction_date");
                String desc = rs.getString("description");
                finance = new Finance(id, type, amount, date, desc);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return finance;
    }

    public boolean deleteFinance(int id) throws SQLException {
        boolean rowDeleted;
        try (Connection connection = DBConnection.getConnection();
             PreparedStatement statement = connection.prepareStatement(DELETE_FINANCE_SQL)) {
            statement.setInt(1, id);
            rowDeleted = statement.executeUpdate() > 0;
        }
        return rowDeleted;
    }
}
