/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.campuscarpool.controller;

/**
 *
 * @author AHMAD DANISH AZHARIN BIN AHMAD JOSLI
 */

import com.mycompany.campuscarpool.dao.DriverApplicationDAO;
import com.mycompany.campuscarpool.model.DriverApplicationModel;
import com.mycompany.campuscarpool.model.UserModel;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/driver/approval-status")
public class CheckApprovalStatusServlet extends HttpServlet {

    private final DriverApplicationDAO dao = new DriverApplicationDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        UserModel currentUser = (UserModel) session.getAttribute("user");

        // Move one-time flash message from session to request scope
        String flashSuccess = (String) session.getAttribute("flashSuccess");
        if (flashSuccess != null) {
            request.setAttribute("successMessage", flashSuccess);
            session.removeAttribute("flashSuccess");
        }

        try {
            DriverApplicationModel latestApp = dao.getLatestByDriver(currentUser.getUserId());

            if (latestApp == null) {
                // UC4 Ex1: Driver has not submitted any documents yet
                request.setAttribute("emptyMessage", "No application found");
            } else {
                // Bind JavaBean to request scope for JSP Expression Language
                request.setAttribute("application", latestApp);
            }

            request.getRequestDispatcher("/driver/approvalStatus.jsp").forward(request, response);
        } catch (SQLException e) {
            throw new ServletException("Error retrieving approval status.", e);
        }
    }
}