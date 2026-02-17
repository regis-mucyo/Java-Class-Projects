package com.epayment.controller;

import com.epayment.dao.AdminDAO;
import com.epayment.dao.PaymentDAO;
import com.epayment.model.Payment;
import com.epayment.model.FeeType;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/admin")
public class AdminServlet extends HttpServlet {

    // Show Dashboard
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        PaymentDAO payDao = new PaymentDAO();
        List<Payment> paymentList = payDao.selectAllPayments();

        AdminDAO adminDao = new AdminDAO();
        List<FeeType> feeList = adminDao.getAllFees();
        request.setAttribute("listPayments", paymentList);
        request.setAttribute("feeList", feeList);

        request.getRequestDispatcher("dashboard.jsp").forward(request, response);
    }

    // Handle Form Submissions (Add Fee)
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        AdminDAO dao = new AdminDAO();

        if ("add".equals(action)) {
            String newFee = request.getParameter("feeName");
            String amountStr = request.getParameter("feeAmount");
            if (newFee != null && amountStr != null) {
                dao.addFeeType(newFee, Double.parseDouble(amountStr));
            }
        }
        else if ("update".equals(action)) {
            String idStr = request.getParameter("feeId");
            String name = request.getParameter("feeName");
            String amountStr = request.getParameter("feeAmount");
            if (idStr != null && name != null && amountStr != null) {
                dao.updateFeeType(Integer.parseInt(idStr), name, Double.parseDouble(amountStr));
            }
        }
        else if ("delete".equals(action)) {
            // NEW: Delete Logic
            String idStr = request.getParameter("feeId");
            if (idStr != null) {
                dao.deleteFeeType(Integer.parseInt(idStr));
            }
        }

        response.sendRedirect("admin");
    }}