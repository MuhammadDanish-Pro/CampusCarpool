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
import com.mycompany.campuscarpool.model.UserModel;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/driver/delete-route")
public class DeleteRouteServlet extends HttpServlet {

    private final RouteDAO routeDAO = new RouteDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Never allow destructive actions via GET
        response.sendRedirect(request.getContextPath() + "/driver/routes");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        UserModel currentUser = (UserModel) session.getAttribute("user");

        int routeId = parseIntSafe(request.getParameter("routeId"));
        if (routeId <= 0) {
            session.setAttribute("flashError", "Route deletion failed");
            response.sendRedirect(request.getContextPath() + "/driver/routes");
            return;
        }

        try {
            boolean deleted = routeDAO.deleteRoute(routeId, currentUser.getUserId());
            if (deleted) {
                session.setAttribute("flashSuccess", "Route deleted successfully");
            } else {
                // UC8 Ex1: Route already booked by passengers or cannot be found
                session.setAttribute("flashError", "Route deletion failed");
            }
            response.sendRedirect(request.getContextPath() + "/driver/routes");
        } catch (SQLException e) {
            throw new ServletException("Database error while deleting route.", e);
        }
    }

    private int parseIntSafe(String value) {
        if (value == null || value.isBlank()) {
            return -1;
        }
        try {
            return Integer.parseInt(value.trim());
        } catch (NumberFormatException e) {
            return -1;
        }
    }
}
