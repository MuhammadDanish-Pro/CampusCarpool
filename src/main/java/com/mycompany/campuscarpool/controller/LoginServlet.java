/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.campuscarpool.controller;

import com.mycompany.campuscarpool.dao.UserDAO;
import com.mycompany.campuscarpool.filter.AuthFilter;
import com.mycompany.campuscarpool.model.UserModel;
import com.mycompany.campuscarpool.util.PasswordUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;

/**
 *
 * @author AHMAD DANISH AZHARIN BIN AHMAD JOSLI
 */

@WebServlet(name = "LoginServlet", urlPatterns = {"/login"})
public class LoginServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        String email = request.getParameter("email") == null ? "" : request.getParameter("email").trim().toLowerCase();
        String password = request.getParameter("password") == null ? "" : request.getParameter("password").trim();

        // SRS Use Case 2 - Ex1: Blank fields check
        if (email.isEmpty() || password.isEmpty()) {
            request.setAttribute("error", "Please fill in all required fields");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        UserDAO userDAO = new UserDAO();
        try {
            String hashedPassword = PasswordUtil.hashPassword(password);
            UserModel user = userDAO.authenticate(email, hashedPassword);

            // SRS Use Case 2 - Ex2: Invalid credentials
            if (user == null) {
                request.setAttribute("error", "Invalid email or password");
                request.getRequestDispatcher("login.jsp").forward(request, response);
                return;
            }

            // Prevent session fixation by rotating session ID on authentication
            HttpSession oldSession = request.getSession(false);
            if (oldSession != null) {
                oldSession.invalidate();
            }
            HttpSession session = request.getSession(true);
            session.setAttribute("user", user);
            session.setAttribute("role", user.getRole());
            AuthFilter.ensureCsrfToken(session);

            // Role-based redirect directly to dashboard servlets
            String contextPath = request.getContextPath();
            String role = user.getRole() == null ? "" : user.getRole().toLowerCase();
            switch (role) {
                case "driver":
                    response.sendRedirect(contextPath + "/driver/dashboard");
                    break;
                case "passenger":
                    response.sendRedirect(contextPath + "/passenger/dashboard");
                    break;
                case "security_admin":
                case "security admin":
                    response.sendRedirect(contextPath + "/admin/dashboard");
                    break;
                default:
                    session.invalidate();
                    response.sendRedirect(contextPath + "/login.jsp");
            }
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "Database error occurred. Please try again.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}
