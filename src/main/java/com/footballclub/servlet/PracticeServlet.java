package com.footballclub.servlet;

import com.footballclub.model.PracticeSession;
import com.footballclub.service.PracticeService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.sql.SQLException;
import java.sql.Time;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

@WebServlet("/practice")
public class PracticeServlet extends HttpServlet {
    private PracticeService practiceService;

    public void init() {
        this.practiceService = new PracticeService();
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
                    insertPractice(request, response);
                    break;
                case "delete":
                    deletePractice(request, response);
                    break;
                default:
                    listPractice(request, response);
                    break;
            }
        } catch (SQLException ex) {
            throw new ServletException(ex);
        }
    }

    private void listPractice(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException, ServletException {
        List<PracticeSession> listPractice = practiceService.getAllSessions();
        request.setAttribute("listPractice", listPractice);
        request.getRequestDispatcher("practice/list.jsp").forward(request, response);
    }

    private void showNewForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("practice/add.jsp").forward(request, response);
    }

    private void insertPractice(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        String dateStr = request.getParameter("sessionDate");
        String timeStr = request.getParameter("sessionTime");
        String activity = request.getParameter("activity");
        String description = request.getParameter("description");

        SimpleDateFormat sdfDate = new SimpleDateFormat("yyyy-MM-dd");
        Date date = new Date();
        Time time = new Time(date.getTime());
        try {
            date = sdfDate.parse(dateStr);
            if (timeStr != null && !timeStr.isEmpty()) {
                time = Time.valueOf(timeStr + ":00");
            }
        } catch (ParseException | IllegalArgumentException e) {
            e.printStackTrace();
        }

        PracticeSession newSession = new PracticeSession(0, date, time, activity, description);
        practiceService.addSession(newSession);
        response.sendRedirect("practice");
    }

    private void deletePractice(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        practiceService.deleteSession(id);
        response.sendRedirect("practice");
    }
}
