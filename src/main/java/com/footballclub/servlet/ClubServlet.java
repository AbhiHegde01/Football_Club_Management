package com.footballclub.servlet;

import com.footballclub.model.Club;
import com.footballclub.model.Player;
import com.footballclub.service.ClubService;
import com.footballclub.service.PlayerService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/club")
public class ClubServlet extends HttpServlet {
    private ClubService clubService;
    private PlayerService playerService;

    public void init() {
        this.clubService = new ClubService();
        this.playerService = new PlayerService();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) action = "view";

        try {
            switch (action) {
                case "updateFormation":
                    updateFormation(request, response);
                    break;
                case "toggleStarter":
                    toggleStarter(request, response);
                    break;
                case "swapStarters":
                    swapStarters(request, response);
                    break;
                case "swapWithBench":
                    swapWithBench(request, response);
                    break;
                case "compare":
                    compare(request, response);
                    break;
                default:
                    viewClub(request, response);
                    break;
            }
        } catch (SQLException | IllegalStateException ex) {
            request.setAttribute("error", ex.getMessage());
            try {
                viewClub(request, response);
            } catch (SQLException e) {
                throw new ServletException(e);
            }
        }
    }

    private void viewClub(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException, ServletException {
        // Industry standard: business logic is encapsulated in the Service layer
        Club club = clubService.getClubInfo(1); 
        List<Player> starters = playerService.getStartingXI();
        List<Player> subs = playerService.getSubstitutes();
        double avgRating = playerService.getAverageSquadRating(club.getFormation());

        request.setAttribute("club", club);
        request.setAttribute("starters", starters);
        request.setAttribute("subs", subs);
        request.setAttribute("avgRating", String.format("%.1f", avgRating));
        
        request.getRequestDispatcher("club/view.jsp").forward(request, response);
    }

    private void updateFormation(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        String formation = request.getParameter("formation");
        clubService.updateFormation(id, formation);
        response.sendRedirect("club");
    }

    private void toggleStarter(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        int playerId = Integer.parseInt(request.getParameter("playerId"));
        boolean isStarter = Boolean.parseBoolean(request.getParameter("isStarter"));
        
        playerService.toggleStarter(playerId, isStarter);
        response.sendRedirect("club");
    }

    private void swapStarters(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        int p1Id = Integer.parseInt(request.getParameter("p1"));
        int p2Id = Integer.parseInt(request.getParameter("p2"));
        playerService.swapStarters(p1Id, p2Id);
        response.sendRedirect("club");
    }

    private void swapWithBench(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        int starterId = Integer.parseInt(request.getParameter("starterId"));
        int subId = Integer.parseInt(request.getParameter("subId"));
        playerService.swapWithBench(starterId, subId);
        response.sendRedirect("club");
    }

    private void compare(HttpServletRequest request, HttpServletResponse response) throws IOException {
        int p1Id = Integer.parseInt(request.getParameter("p1Id"));
        int p2Id = Integer.parseInt(request.getParameter("p2Id"));
        String role = request.getParameter("role");
        
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");
        response.getWriter().write(playerService.comparePlayers(p1Id, p2Id, role));
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
