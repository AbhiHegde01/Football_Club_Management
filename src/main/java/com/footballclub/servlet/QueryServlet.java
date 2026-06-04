package com.footballclub.servlet;

import com.footballclub.model.Player;
import com.footballclub.service.FinanceService;
import com.footballclub.service.FixtureService;
import com.footballclub.service.PlayerService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;
import java.util.stream.Collectors;

@WebServlet("/queries")
public class QueryServlet extends HttpServlet {
    private PlayerService playerService;
    private FinanceService financeService;
    private FixtureService fixtureService;

    public void init() {
        this.playerService = new PlayerService();
        this.financeService = new FinanceService();
        this.fixtureService = new FixtureService();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String type = request.getParameter("type");
        if (type == null) type = "players";

        switch (type) {
            case "finance":
                handleFinanceQueries(request, response);
                break;
            case "fixtures":
                handleFixtureQueries(request, response);
                break;
            default:
                handlePlayerQueries(request, response);
                break;
        }
    }

    private void handlePlayerQueries(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Player> allPlayers = playerService.getAllPlayers();
        
        String nationality = request.getParameter("nationality");
        if (nationality != null && !nationality.isEmpty()) {
            allPlayers = allPlayers.stream()
                    .filter(p -> p.getNationality().equalsIgnoreCase(nationality))
                    .collect(Collectors.toList());
        }

        String name = request.getParameter("playerName");
        if (name != null && !name.isEmpty()) {
            allPlayers = allPlayers.stream()
                    .filter(p -> p.getName().toLowerCase().contains(name.toLowerCase()))
                    .collect(Collectors.toList());
        }

        request.setAttribute("players", allPlayers);
        request.getRequestDispatcher("queries/player_queries.jsp").forward(request, response);
    }

    private void handleFinanceQueries(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("totalIncome", financeService.getTotalIncome());
        request.setAttribute("totalExpense", financeService.getTotalExpenses());
        request.setAttribute("netBalance", financeService.getNetBalance());
        request.getRequestDispatcher("queries/finance_queries.jsp").forward(request, response);
    }

    private void handleFixtureQueries(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("fixtures", fixtureService.getAllFixtures());
        request.getRequestDispatcher("queries/fixture_queries.jsp").forward(request, response);
    }
}
