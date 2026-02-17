package com.epayment.controller;

import com.epayment.dao.AdminDAO;
import com.epayment.model.FeeType;
import com.epayment.model.PaymentMethod;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/student-home")
public class StudentPageServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        AdminDAO dao = new AdminDAO();

        // 1. Get Banks
        List<PaymentMethod> banks = dao.getAllBanks();

        // 2. Get Fees (NEW)
        List<FeeType> fees = dao.getAllFees();

        // 3. Attach both lists
        request.setAttribute("bankList", banks);
        request.setAttribute("feeList", fees); // Send fees to JSP

        request.getRequestDispatcher("index.jsp").forward(request, response);
    }
}