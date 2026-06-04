package com.footballclub.servlet;

import com.footballclub.model.Player;
import com.footballclub.service.PlayerService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/players")
public class PlayerServlet extends HttpServlet {
    private PlayerService playerService;

    public void init() {
        this.playerService = new PlayerService();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) action = "list";

        try {
            switch (action) {
                case "new":
                    showNewForm(request, response);
                    break;
                case "insert":
                    insertPlayer(request, response);
                    break;
                case "delete":
                    deletePlayer(request, response);
                    break;
                case "edit":
                    showEditForm(request, response);
                    break;
                case "update":
                    updatePlayer(request, response);
                    break;
                case "view":
                    viewPlayer(request, response);
                    break;
                case "compare":
                    comparePlayers(request, response);
                    break;
                default:
                    listPlayers(request, response);
                    break;
            }
        } catch (SQLException ex) {
            throw new ServletException(ex);
        }
    }

    private void listPlayers(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException, ServletException {
        List<Player> listPlayers = playerService.getAllPlayers();
        request.setAttribute("listPlayers", listPlayers);
        request.getRequestDispatcher("players/list.jsp").forward(request, response);
    }

    private void showNewForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("players/add.jsp").forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Player existingPlayer = playerService.getPlayerById(id);
        request.setAttribute("player", existingPlayer);
        request.getRequestDispatcher("players/edit.jsp").forward(request, response);
    }

    private void viewPlayer(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Player player = playerService.getPlayerById(id);
        request.setAttribute("player", player);
        request.getRequestDispatcher("players/view.jsp").forward(request, response);
    }

    private void comparePlayers(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        List<Player> allPlayers = playerService.getAllPlayers();
        request.setAttribute("allPlayers", allPlayers);

        String p1Id = request.getParameter("p1");
        String p2Id = request.getParameter("p2");

        if (p1Id != null && !p1Id.isEmpty()) {
            request.setAttribute("player1", playerService.getPlayerById(Integer.parseInt(p1Id)));
        }
        if (p2Id != null && !p2Id.isEmpty()) {
            request.setAttribute("player2", playerService.getPlayerById(Integer.parseInt(p2Id)));
        }

        request.getRequestDispatcher("players/compare.jsp").forward(request, response);
    }

    private void insertPlayer(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        String name = request.getParameter("name");
        String position = request.getParameter("position");
        String nationality = request.getParameter("nationality");
        int jerseyNumber = Integer.parseInt(request.getParameter("jerseyNumber"));
        String photoUrl = request.getParameter("photoUrl");
        int clubId = Integer.parseInt(request.getParameter("clubId"));
        int rating = request.getParameter("rating") != null ? Integer.parseInt(request.getParameter("rating")) : 75;
        int height = request.getParameter("height") != null ? Integer.parseInt(request.getParameter("height")) : 180;
        int weight = request.getParameter("weight") != null ? Integer.parseInt(request.getParameter("weight")) : 75;
        int pac = request.getParameter("pac") != null ? Integer.parseInt(request.getParameter("pac")) : 70;
        int sho = request.getParameter("sho") != null ? Integer.parseInt(request.getParameter("sho")) : 70;
        int pas = request.getParameter("pas") != null ? Integer.parseInt(request.getParameter("pas")) : 70;
        int dri = request.getParameter("dri") != null ? Integer.parseInt(request.getParameter("dri")) : 70;
        int def = request.getParameter("def") != null ? Integer.parseInt(request.getParameter("def")) : 70;
        int phy = request.getParameter("phy") != null ? Integer.parseInt(request.getParameter("phy")) : 70;

        Player newPlayer = new Player(0, name, position, nationality, jerseyNumber, photoUrl, clubId, false, rating, height, weight, -1, pac, sho, pas, dri, def, phy);
        playerService.addPlayer(newPlayer);
        response.sendRedirect("players");
    }

    private void updatePlayer(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("name");
        String position = request.getParameter("position");
        String nationality = request.getParameter("nationality");
        int jerseyNumber = Integer.parseInt(request.getParameter("jerseyNumber"));
        String photoUrl = request.getParameter("photoUrl");
        int clubId = Integer.parseInt(request.getParameter("clubId"));
        boolean isStarter = Boolean.parseBoolean(request.getParameter("isStarter"));
        int rating = Integer.parseInt(request.getParameter("rating"));
        int height = Integer.parseInt(request.getParameter("height"));
        int weight = Integer.parseInt(request.getParameter("weight"));

        Player existing = playerService.getPlayerById(id);
        int lineupPos = existing != null ? existing.getLineupPosition() : -1;
        // Read stats from form if provided, else keep existing
        int pac = request.getParameter("pac") != null && !request.getParameter("pac").isEmpty()
                ? Integer.parseInt(request.getParameter("pac")) : (existing != null ? existing.getPac() : 70);
        int sho = request.getParameter("sho") != null && !request.getParameter("sho").isEmpty()
                ? Integer.parseInt(request.getParameter("sho")) : (existing != null ? existing.getSho() : 70);
        int pas = request.getParameter("pas") != null && !request.getParameter("pas").isEmpty()
                ? Integer.parseInt(request.getParameter("pas")) : (existing != null ? existing.getPas() : 70);
        int dri = request.getParameter("dri") != null && !request.getParameter("dri").isEmpty()
                ? Integer.parseInt(request.getParameter("dri")) : (existing != null ? existing.getDri() : 70);
        int def = request.getParameter("def") != null && !request.getParameter("def").isEmpty()
                ? Integer.parseInt(request.getParameter("def")) : (existing != null ? existing.getDef() : 70);
        int phy = request.getParameter("phy") != null && !request.getParameter("phy").isEmpty()
                ? Integer.parseInt(request.getParameter("phy")) : (existing != null ? existing.getPhy() : 70);

        Player player = new Player(id, name, position, nationality, jerseyNumber, photoUrl, clubId, isStarter, rating, height, weight, lineupPos, pac, sho, pas, dri, def, phy);
        playerService.updatePlayer(player);
        response.sendRedirect("players");
    }

    private void deletePlayer(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        playerService.deletePlayer(id);
        response.sendRedirect("players");
    }
}
