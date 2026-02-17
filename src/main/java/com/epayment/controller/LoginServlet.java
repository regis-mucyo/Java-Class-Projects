package com.epayment.controller;

import com.epayment.dao.UserDAO;
import com.epayment.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String uName = request.getParameter("username");
        String pass = request.getParameter("password");

        UserDAO dao = new UserDAO();
        User user = dao.checkLogin(uName, pass);

        if (user != null) {
            // LOGIN SUCCESS: Save user in Session
            HttpSession session = request.getSession();
            session.setAttribute("user", user);

            // Redirect based on Role
            if ("ADMIN".equals(user.getRole())) {
                response.sendRedirect("admin-bank"); // CORRECT (Goes to Servlet)
            } else if ("MANAGER".equals(user.getRole())) {
                // Manager goes to the Servlet first to load data!
                response.sendRedirect("admin");
            } else {
                response.sendRedirect("student-home"); // Student Page
            }
        } else {
            // LOGIN FAILED
            response.sendRedirect("login.jsp?error=Invalid Credentials");
        }
    }

    // Logout Logic
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        session.invalidate(); // Kill session
        response.sendRedirect("login.jsp");
    }
}