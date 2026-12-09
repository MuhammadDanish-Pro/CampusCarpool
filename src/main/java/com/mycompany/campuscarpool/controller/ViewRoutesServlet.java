/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.campuscarpool.controller;

/**
 *
 * @author LOQ
 */

import com.mycompany.campuscarpool.dao.DriverApplicationDAO;
import com.mycompany.campuscarpool.dao.RouteDAO;
import com.mycompany.campuscarpool.model.RouteModel;
import com.mycompany.campuscarpool.model.UserModel;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet("/driver/routes")
public class ViewRoutesServlet extends HttpServlet {

    private final RouteDAO routeDAO = new RouteDAO();
    private final DriverApplicationDAO driverAppDAO = new DriverApplicationDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        UserModel currentUser = (UserModel) session.getAttribute("user");

        // Move one-time flash messages from session to request scope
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

        try {
            boolean isApproved = driverAppDAO.isDriverApproved(currentUser.getUserId());
            List<RouteModel> routes = routeDAO.findByDriver(currentUser.getUserId());

            request.setAttribute("isApproved", isApproved);
            request.setAttribute("routes", routes);

            if (routes.isEmpty()) {
                // UC6 Ex1: No routes found
                request.setAttribute("emptyMessage", "No routes found");
            }

            request.getRequestDispatcher("/driver/viewRoutes.jsp").forward(request, response);
        } catch (SQLException e) {
            throw new ServletException("Error retrieving driver routes.", e);
        }
    }
}