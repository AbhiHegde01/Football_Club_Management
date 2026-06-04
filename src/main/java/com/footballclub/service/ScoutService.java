package com.footballclub.service;

import com.footballclub.dao.FinanceDAO;
import com.footballclub.dao.PlayerDAO;
import com.footballclub.dao.ScoutDAO;
import com.footballclub.model.Finance;
import com.footballclub.model.Player;
import com.footballclub.model.Scout;
import java.sql.SQLException;
import java.util.Date;
import java.util.List;

public class ScoutService {
    private ScoutDAO scoutDAO;
    private FinanceDAO financeDAO;
    private PlayerDAO playerDAO;

    public ScoutService() {
        this.scoutDAO = new ScoutDAO();
        this.financeDAO = new FinanceDAO();
        this.playerDAO = new PlayerDAO();
    }

    public List<Scout> getAllScouts() {
        return scoutDAO.selectAllScouts();
    }

    public void addScout(Scout scout) throws SQLException {
        scoutDAO.insertScout(scout);
    }

    public void deleteScout(int id) throws SQLException {
        scoutDAO.deleteScout(id);
    }

    public Scout getScoutById(int id) {
        return scoutDAO.selectScout(id);
    }

    public void buyPlayer(int scoutId) throws SQLException {
        Scout scout = scoutDAO.selectScout(scoutId);
        if (scout == null || !"Active".equals(scout.getStatus())) {
            throw new IllegalStateException("Invalid scout target.");
        }

        // Check balance
        List<Finance> finances = financeDAO.selectAllFinance();
        double netBalance = finances.stream()
                .mapToDouble(f -> "Income".equals(f.getTransactionType()) ? f.getAmount() : -f.getAmount())
                .sum();

        if (netBalance < scout.getEstimatedCost()) {
            throw new IllegalStateException("Insufficient funds to sign " + scout.getTargetPlayer());
        }

        // 1. Record Finance Expense
        Finance expense = new Finance(0, "Expense", scout.getEstimatedCost(), new Date(), "Transfer Fee: " + scout.getTargetPlayer());
        financeDAO.insertFinance(expense);

        // 2. Add to Players (Default physical stats)
        Player newPlayer = new Player(0, scout.getTargetPlayer(), "TBD", "Unknown", 99, "", 1, false, 75, 180, 75, -1, 70, 70, 70, 70, 70, 70);
        playerDAO.insertPlayer(newPlayer);

        // 3. Update Scout Status
        scoutDAO.updateScoutStatus(scoutId, "Signed");
    }
}
