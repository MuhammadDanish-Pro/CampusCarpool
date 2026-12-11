/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.campuscarpool.controller;

/**
 *
 * @author LOQ
 */

import com.mycompany.campuscarpool.dao.RouteDAO;
import com.mycompany.campuscarpool.model.RouteModel;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Date;
import java.sql.SQLException;
import java.util.Collections;
import java.util.List;

@WebServlet("/passenger/routes")
public class SearchRoutesServlet extends HttpServlet {

    private final RouteDAO routeDAO = new RouteDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        String origin = request.getParameter("origin");
        String destination = request.getParameter("destination");
        String dateStr = request.getParameter("date");

        request.setAttribute("searchOrigin", origin != null ? origin.trim() : "");
        request.setAttribute("searchDestination", destination != null ? destination.trim() : "");
        request.setAttribute("searchDate", dateStr != null ? dateStr.trim() : "");

        try {
            List<RouteModel> routes;

            if ("search".equalsIgnoreCase(action)) {
                request.setAttribute("isFiltered", true);

                // UC9 Ex2: Validate mandatory search fields when search form is submitted
                if (origin == null || origin.trim().isEmpty()
                        || destination == null || destination.trim().isEmpty()
                        || dateStr == null || dateStr.trim().isEmpty()) {
                    request.setAttribute("errorMessage", "Please fill in all required fields");
                    routes = routeDAO.findAllAvailableRoutes();
                } else {
                    Date travelDate;
                    try {
                        travelDate = Date.valueOf(dateStr.trim());
                    } catch (IllegalArgumentException e) {
                        request.setAttribute("errorMessage", "Invalid travel date format.");
                        routes = Collections.emptyList();
                        request.setAttribute("routes", routes);
                        request.getRequestDispatcher("/passenger/searchRoutes.jsp").forward(request, response);
                        return;
                    }

                    routes = routeDAO.searchAvailableRoutes(origin, destination, travelDate);
                    if (routes.isEmpty()) {
                        // UC9 Ex1: No matching routes found
                        request.setAttribute("emptyMessage", "No routes found");
                    }
                }
            } else {
                // Default load: list all active routes right away (matching Proposal UI)
                request.setAttribute("isFiltered", false);
                routes = routeDAO.findAllAvailableRoutes();
                if (routes.isEmpty()) {
                    request.setAttribute("emptyMessage", "No routes found");
                }
            }

            request.setAttribute("routes", routes);
            request.getRequestDispatcher("/passenger/searchRoutes.jsp").forward(request, response);
        } catch (SQLException e) {
            throw new ServletException("Error searching available routes.", e);
        }
    }
}
