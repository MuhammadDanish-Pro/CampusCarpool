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
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/admin/pending-drivers")
public class ViewPendingDriversServlet extends HttpServlet {

    private final DriverApplicationDAO dao = new DriverApplicationDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session != null) {
            String flashSuccess = (String) session.getAttribute("flashSuccess");
            if (flashSuccess != null) {
                request.setAttribute("successMessage", flashSuccess);
                session.removeAttribute("flashSuccess");
            }
            String flashError = (String) session.getAttribute("flashError");
            if (flashError != null) {
                request.setAttribute("errorMessage", flashError);
                session.removeAttribute("flashError");
            }
        }

        String idParam = request.getParameter("id");

        try {
            // Mode 2: Inspect a specific applicant's full profile and documents
            if (idParam != null && !idParam.isBlank()) {
                int applicationId;
                try {
                    applicationId = Integer.parseInt(idParam.trim());
                } catch (NumberFormatException e) {
                    request.setAttribute("errorMessage", "Applicant details unavailable");
                    loadPendingListAndForward(request, response);
                    return;
                }

                DriverApplicationModel application = dao.findById(applicationId);
                if (application == null) {
                    // UC14 Ex2: Record missing or removed
                    request.setAttribute("errorMessage", "Applicant details unavailable");
                    loadPendingListAndForward(request, response);
                    return;
                }

                request.setAttribute("application", application);
                request.getRequestDispatcher("/admin/reviewApplication.jsp").forward(request, response);
                return;
            }

            // Mode 1: List all Pending driver applications
            loadPendingListAndForward(request, response);

        } catch (SQLException e) {
            throw new ServletException("Error loading pending driver applications.", e);
        }
    }

    private void loadPendingListAndForward(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        List<DriverApplicationModel> pendingList = dao.findPendingApplications();
        request.setAttribute("pendingList", pendingList);
        if (pendingList.isEmpty()) {
            // UC14 Ex1: Queue is empty
            request.setAttribute("emptyMessage", "No pending driver applications found");
        }
        request.getRequestDispatcher("/admin/pendingDrivers.jsp").forward(request, response);
    }
}
