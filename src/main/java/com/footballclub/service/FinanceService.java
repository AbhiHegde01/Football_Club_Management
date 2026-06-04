package com.footballclub.service;

import com.footballclub.dao.FinanceDAO;
import com.footballclub.model.Finance;
import java.sql.SQLException;
import java.util.List;

public class FinanceService {
    private FinanceDAO financeDAO;

    public FinanceService() {
        this.financeDAO = new FinanceDAO();
    }

    public List<Finance> getFullLedger() {
        return financeDAO.selectAllFinance();
    }

    public void recordTransaction(Finance finance) throws SQLException {
        financeDAO.insertFinance(finance);
    }

    public double getNetBalance() {
        List<Finance> finances = financeDAO.selectAllFinance();
        double income = finances.stream().filter(f -> "Income".equals(f.getTransactionType())).mapToDouble(Finance::getAmount).sum();
        double expense = finances.stream().filter(f -> "Expense".equals(f.getTransactionType())).mapToDouble(Finance::getAmount).sum();
        return income - expense;
    }

    public double getTotalIncome() {
        return financeDAO.selectAllFinance().stream()
                .filter(f -> "Income".equals(f.getTransactionType()))
                .mapToDouble(Finance::getAmount)
                .sum();
    }

    public double getTotalExpenses() {
        return financeDAO.selectAllFinance().stream()
                .filter(f -> "Expense".equals(f.getTransactionType()))
                .mapToDouble(Finance::getAmount)
                .sum();
    }
}
