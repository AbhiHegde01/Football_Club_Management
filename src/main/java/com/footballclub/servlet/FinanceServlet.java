package com.footballclub.servlet;

import com.footballclub.model.Finance;
import com.footballclub.service.FinanceService;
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

@WebServlet("/finance")
public class FinanceServlet extends HttpServlet {
    private FinanceService financeService;

    public void init() {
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
                    insertFinance(request, response);
                    break;
                default:
                    listFinance(request, response);
                    break;
            }
        } catch (SQLException ex) {
            throw new ServletException(ex);
        }
    }

    private void listFinance(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException, ServletException {
        List<Finance> listFinance = financeService.getFullLedger();
        request.setAttribute("listFinance", listFinance);
        request.setAttribute("netBalance", financeService.getNetBalance());
        request.getRequestDispatcher("finance/list.jsp").forward(request, response);
    }

    private void showNewForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("finance/add.jsp").forward(request, response);
    }

    private void insertFinance(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        String type = request.getParameter("transactionType");
        double amount = Double.parseDouble(request.getParameter("amount"));
        String dateStr = request.getParameter("transactionDate");
        String description = request.getParameter("description");

        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        Date date = new Date();
        try {
            date = sdf.parse(dateStr);
        } catch (ParseException e) {
            e.printStackTrace();
        }

        Finance newFinance = new Finance(0, type, amount, date, description);
        financeService.recordTransaction(newFinance);
        response.sendRedirect("finance");
    }
}
