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

@WebServlet("/admin/approve-reject")
public class ApproveRejectServlet extends HttpServlet {

    private final DriverApplicationDAO dao = new DriverApplicationDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/admin/pending-drivers");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        UserModel adminUser = (UserModel) session.getAttribute("user");

        String appIdParam = request.getParameter("applicationId");
        String decision = request.getParameter("decision");
        String rejectionReason = request.getParameter("rejectionReason");

        int applicationId;
        try {
            applicationId = Integer.parseInt(appIdParam);
        } catch (Exception e) {
            session.setAttribute("flashError", "Applicant details unavailable");
            response.sendRedirect(request.getContextPath() + "/admin/pending-drivers");
            return;
        }

        try {
            if ("Approve".equalsIgnoreCase(decision)) {
                boolean updated = dao.approveApplication(applicationId, adminUser.getUserId());
                if (!updated) {
                    // UC13 Ex1: Another admin already processed it
                    session.setAttribute("flashError", "Application already processed");
                } else {
                    session.setAttribute("flashSuccess", "Application approved. Driver privileges are now active.");
                }
                response.sendRedirect(request.getContextPath() + "/admin/pending-drivers");
                return;
            }

            if ("Reject".equalsIgnoreCase(decision)) {
                String cleanReason = (rejectionReason == null) ? "" : rejectionReason.trim();
                // UC13 Alt1: Rejection reason is mandatory
                if (cleanReason.isEmpty()) {
                    DriverApplicationModel app = dao.findById(applicationId);
                    if (app == null) {
                        session.setAttribute("flashError", "Applicant details unavailable");
                        response.sendRedirect(request.getContextPath() + "/admin/pending-drivers");
                        return;
                    }
                    request.setAttribute("application", app);
                    request.setAttribute("errorMessage", "Please enter a rejection reason before rejecting this application.");
                    request.setAttribute("openRejectModal", true);
                    request.getRequestDispatcher("/admin/reviewApplication.jsp").forward(request, response);
                    return;
                }

                boolean updated = dao.rejectApplication(applicationId, adminUser.getUserId(), cleanReason);
                if (!updated) {
                    // UC13 Ex1: Another admin already processed it
                    session.setAttribute("flashError", "Application already processed");
                } else {
                    session.setAttribute("flashSuccess", "Application rejected with reason recorded.");
                }
                response.sendRedirect(request.getContextPath() + "/admin/pending-drivers");
                return;
            }

            session.setAttribute("flashError", "Invalid review action.");
            response.sendRedirect(request.getContextPath() + "/admin/pending-drivers");

        } catch (SQLException e) {
            throw new ServletException("Database error while processing application.", e);
        }
    }
}
