package com.footballclub.servlet;

import com.footballclub.model.Scout;
import com.footballclub.service.FinanceService;
import com.footballclub.service.ScoutService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/scouting")
public class ScoutServlet extends HttpServlet {
    private ScoutService scoutService;
    private FinanceService financeService;

    public void init() {
        this.scoutService = new ScoutService();
        this.financeService = new FinanceService();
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
                    insertScout(request, response);
                    break;
                case "delete":
                    deleteScout(request, response);
                    break;
                case "buy":
                    buyPlayer(request, response);
                    break;
                default:
                    listScouts(request, response);
                    break;
            }
        } catch (SQLException | IllegalStateException ex) {
            request.setAttribute("error", ex.getMessage());
            try {
                listScouts(request, response);
            } catch (SQLException e) {
                throw new ServletException(e);
            }
        }
    }

    private void listScouts(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException, ServletException {
        List<Scout> listScouts = scoutService.getAllScouts();
        request.setAttribute("listScouts", listScouts);
        request.setAttribute("netBalance", financeService.getNetBalance());
        request.getRequestDispatcher("scouting/list.jsp").forward(request, response);
    }

    private void showNewForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("scouting/add.jsp").forward(request, response);
    }

    private void insertScout(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        String name = request.getParameter("name");
        String region = request.getParameter("region");
        String target = request.getParameter("targetPlayer");
        String status = request.getParameter("status");
        double cost = Double.parseDouble(request.getParameter("estimatedCost"));

        Scout newScout = new Scout(0, name, region, target, status, cost);
        scoutService.addScout(newScout);
        response.sendRedirect("scouting");
    }

    private void deleteScout(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        scoutService.deleteScout(id);
        response.sendRedirect("scouting");
    }

    private void buyPlayer(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        int scoutId = Integer.parseInt(request.getParameter("id"));
        scoutService.buyPlayer(scoutId);
        response.sendRedirect("scouting?success=signed");
    }
}
