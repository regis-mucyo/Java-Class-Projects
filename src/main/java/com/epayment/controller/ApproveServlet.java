package com.epayment.controller;

import com.epayment.dao.PaymentDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/approve")
public class ApproveServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String idStr = request.getParameter("id");

        if (idStr != null) {
            try {
                int id = Integer.parseInt(idStr);

                // 1. Update Database
                PaymentDAO dao = new PaymentDAO();
                dao.verifyPayment(id); // Use the verify method

            } catch (NumberFormatException e) {
                e.printStackTrace();
            }
        }

        // 2. CRITICAL FIX: Redirect to the SERVLET ("/admin"), not the JSP.
        // This ensures the data is re-loaded from the database.
        response.sendRedirect("admin");
    }
}