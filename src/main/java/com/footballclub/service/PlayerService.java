package com.footballclub.service;

import com.footballclub.dao.PlayerDAO;
import com.footballclub.model.Player;
import java.sql.SQLException;
import java.util.List;
import java.util.stream.Collectors;

public class PlayerService {
    private PlayerDAO playerDAO;

    public PlayerService() {
        this.playerDAO = new PlayerDAO();
    }

    public List<Player> getAllPlayers() {
        return playerDAO.selectAllPlayers();
    }

    public Player getPlayerById(int id) {
        return playerDAO.selectPlayer(id);
    }

    public void addPlayer(Player player) throws SQLException {
        playerDAO.insertPlayer(player);
    }

    public void updatePlayer(Player player) throws SQLException {
        playerDAO.updatePlayer(player);
    }

    public void deletePlayer(int id) throws SQLException {
        playerDAO.deletePlayer(id);
    }

    public List<Player> getStartingXI() {
        return playerDAO.selectAllPlayers().stream()
                .filter(Player::isStarter)
                .collect(Collectors.toList());
    }

    public List<Player> getSubstitutes() {
        return playerDAO.selectAllPlayers().stream()
                .filter(p -> !p.isStarter())
                .collect(Collectors.toList());
    }

    public double getAverageSquadRating() {
        return getStartingXI().stream()
                .mapToInt(Player::getRating)
                .average()
                .orElse(0.0);
    }

    public double getAverageSquadRating(String formation) {
        List<Player> starters = getStartingXI();
        if (starters.isEmpty()) return 0.0;
        
        double totalRating = 0;
        for (int i = 0; i < starters.size(); i++) {
            Player p = starters.get(i);
            String expectedRole = getExpectedRole(formation, i);
            double actualRating = p.getRating();
            
            if (!expectedRole.equals("Unknown") && !expectedRole.equalsIgnoreCase(p.getPosition())) {
                actualRating *= 0.85; // 15% penalty for playing out of position
            }
            totalRating += actualRating;
        }
        return totalRating / starters.size();
    }

    private String getExpectedRole(String formation, int index) {
        if (index == 0) return "Goalkeeper";
        
        try {
            int defCount = Integer.parseInt(formation.substring(0, 1));
            int midCount = Integer.parseInt(formation.substring(2, 3));
            int fwdCount = Integer.parseInt(formation.substring(4, 5));
            
            if (index <= defCount) return "Defender";
            if (index <= defCount + midCount) return "Midfielder";
            if (index <= defCount + midCount + fwdCount) return "Forward";
        } catch (Exception e) {
            // fallback if formation string is malformed
        }
        return "Unknown";
    }

    public void toggleStarter(int playerId, boolean isStarter) throws SQLException {
        if (isStarter && getStartingXI().size() >= 11) {
            throw new IllegalStateException("Maximum 11 starters allowed.");
        }
        playerDAO.updateStartingLineup(playerId, isStarter);
    }

    public void swapStarters(int p1Id, int p2Id) throws SQLException {
        playerDAO.swapLineupPositions(p1Id, p2Id);
    }

    public void swapWithBench(int starterId, int subId) throws SQLException {
        playerDAO.swapStarterWithSubstitute(starterId, subId);
    }

    public String comparePlayers(int p1Id, int p2Id, String targetRole) {
        Player p1 = playerDAO.selectPlayer(p1Id);
        Player p2 = playerDAO.selectPlayer(p2Id);
        if (p1 == null || p2 == null) return "{}";
        
        String suggestion = "Both players look great!";
        boolean isAttacking = targetRole.contains("ST") || targetRole.contains("LW") || targetRole.contains("RW") || targetRole.contains("CF") || targetRole.contains("Forward");
        boolean isMid = targetRole.contains("CM") || targetRole.contains("CAM") || targetRole.contains("CDM") || targetRole.contains("LM") || targetRole.contains("RM") || targetRole.contains("Midfielder");
        boolean isDef = targetRole.contains("CB") || targetRole.contains("LB") || targetRole.contains("RB") || targetRole.contains("LWB") || targetRole.contains("RWB") || targetRole.contains("Defender") || targetRole.contains("GK");
        
        if (isAttacking) {
            if (p2.getSho() + p2.getPac() > p1.getSho() + p1.getPac()) {
                suggestion = p2.getName() + " is a better fit for this role due to superior Pace and Shooting.";
            } else {
                suggestion = p1.getName() + " remains the better fit for this role due to superior Pace and Shooting.";
            }
        } else if (isMid) {
            if (p2.getPas() + p2.getDri() > p1.getPas() + p1.getDri()) {
                suggestion = p2.getName() + " is a better fit for the Midfield role due to superior Passing and Dribbling.";
            } else {
                suggestion = p1.getName() + " remains the better fit for the Midfield role due to superior Passing and Dribbling.";
            }
        } else if (isDef) {
            if (p2.getDef() + p2.getPhy() > p1.getDef() + p1.getPhy()) {
                suggestion = p2.getName() + " is a better fit for the Defensive role due to superior Defending and Physicality.";
            } else {
                suggestion = p1.getName() + " remains the better fit for the Defensive role due to superior Defending and Physicality.";
            }
        }
        
        return String.format("{\"p1\": {\"name\": \"%s\", \"pac\": %d, \"sho\": %d, \"pas\": %d, \"dri\": %d, \"def\": %d, \"phy\": %d}, \"p2\": {\"name\": \"%s\", \"pac\": %d, \"sho\": %d, \"pas\": %d, \"dri\": %d, \"def\": %d, \"phy\": %d}, \"suggestion\": \"%s\"}", 
            p1.getName(), p1.getPac(), p1.getSho(), p1.getPas(), p1.getDri(), p1.getDef(), p1.getPhy(),
            p2.getName(), p2.getPac(), p2.getSho(), p2.getPas(), p2.getDri(), p2.getDef(), p2.getPhy(), suggestion);
    }
}
