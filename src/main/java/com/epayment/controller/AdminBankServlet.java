package com.epayment.controller;

import com.epayment.dao.AdminDAO;
import com.epayment.model.PaymentMethod;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/admin-bank")
public class AdminBankServlet extends HttpServlet {

    // Display the Dashboard with list of Banks
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        AdminDAO dao = new AdminDAO();
        List<PaymentMethod> banks = dao.getAllBanks();

        request.setAttribute("bankList", banks);
        request.getRequestDispatcher("admin_dashboard.jsp").forward(request, response);
    }

    // Handle "Add Bank" Form Submission
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String name = request.getParameter("bankName");
        String acc = request.getParameter("accountNumber");

        AdminDAO dao = new AdminDAO();
        dao.addBank(name, acc);

        // Reload the page to show new bank
        response.sendRedirect("admin-bank");
    }
}