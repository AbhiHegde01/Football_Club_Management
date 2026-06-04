package com.footballclub.servlet;

import com.footballclub.model.Fixture;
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

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {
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
        
        request.setAttribute("playerCount", playerService.getAllPlayers().size());
        request.setAttribute("netBalance", financeService.getNetBalance());
        request.setAttribute("totalIncome", financeService.getTotalIncome());
        request.setAttribute("totalExpense", financeService.getTotalExpenses());
        request.setAttribute("avgRating", String.format("%.1f", playerService.getAverageSquadRating()));
        
        List<Fixture> fixtures = fixtureService.getAllFixtures();
        request.setAttribute("fixtureCount", fixtures.size());
        request.setAttribute("recentFinances", financeService.getFullLedger().stream().limit(5).collect(Collectors.toList()));
        
        if (!fixtures.isEmpty()) {
            request.setAttribute("nextFixture", fixtures.get(0));
        }

        request.getRequestDispatcher("dashboard.jsp").forward(request, response);
    }
}
