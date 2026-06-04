package com.footballclub.servlet;

import com.footballclub.model.Fixture;
import com.footballclub.service.FixtureService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

@WebServlet("/fixtures")
public class FixtureServlet extends HttpServlet {
    private FixtureService fixtureService;

    public void init() {
        this.fixtureService = new FixtureService();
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
                    insertFixture(request, response);
                    break;
                case "delete":
                    deleteFixture(request, response);
                    break;
                default:
                    listFixtures(request, response);
                    break;
            }
        } catch (SQLException ex) {
            throw new ServletException(ex);
        }
    }

    private void listFixtures(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException, ServletException {
        List<Fixture> listFixtures = fixtureService.getAllFixtures();
        request.setAttribute("listFixtures", listFixtures);
        request.getRequestDispatcher("fixtures/list.jsp").forward(request, response);
    }

    private void showNewForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("fixtures/add.jsp").forward(request, response);
    }

    private void insertFixture(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        String opponent = request.getParameter("opponent");
        String dateStr = request.getParameter("fixtureDate");
        String venue = request.getParameter("venue");
        String competition = request.getParameter("competition");
        String result = request.getParameter("result");

        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm");
        Date date = new Date();
        try {
            date = sdf.parse(dateStr);
        } catch (ParseException e) {
            e.printStackTrace();
        }

        Fixture newFixture = new Fixture(0, opponent, date, venue, competition, result);
        fixtureService.addFixture(newFixture);
        response.sendRedirect("fixtures");
    }

    private void deleteFixture(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        fixtureService.deleteFixture(id);
        response.sendRedirect("fixtures");
    }
}
