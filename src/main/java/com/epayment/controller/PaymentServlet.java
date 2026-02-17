package com.epayment.controller;

import com.epayment.dao.PaymentDAO;
import com.epayment.model.Payment;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.UUID;

@WebServlet("/pay")
public class PaymentServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String studentId = request.getParameter("studentId");
        String amountStr = request.getParameter("amount");
        String type = request.getParameter("paymentType");
        String method = request.getParameter("paymentMethod"); // MTN, BK, etc.

        try {
            double amount = Double.parseDouble(amountStr);

            // SIMULATION: Generate a fake Transaction Reference (e.g., TXN-8f3a...)
            String mockTxnRef = "TXN-" + UUID.randomUUID().toString().substring(0, 8).toUpperCase();

            // Create Payment with new fields
            Payment newPayment = new Payment(studentId, amount, type, method, mockTxnRef);

            PaymentDAO dao = new PaymentDAO();
            boolean success = dao.insertPayment(newPayment);

            if (success) {
                // OLD: response.sendRedirect("success.jsp?ref=" + mockTxnRef);

                // NEW: Go back to the student page with a 'status=success' flag
                response.sendRedirect("student-home?status=success&ref=" + mockTxnRef);
            } else {
                response.sendRedirect("student-home?error=DatabaseFail");
            }
        } catch (NumberFormatException e) {
            response.sendRedirect("index.jsp?error=InvalidAmount");
        }
    }
}