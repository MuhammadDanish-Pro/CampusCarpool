/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.campuscarpool.controller;

/**
 *
 * @author LOQ
 */

import com.mycompany.campuscarpool.dao.BookingDAO;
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

@WebServlet(urlPatterns = {"/passenger/route-details", "/admin/route-details"})
public class ViewRouteDetailsServlet extends HttpServlet {

    private final RouteDAO routeDAO = new RouteDAO();
    private final BookingDAO bookingDAO = new BookingDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        UserModel currentUser = (UserModel) session.getAttribute("user");
        boolean isAdminRoute = request.getRequestURI().contains("/admin/");

        // Transfer one-time flash messages if redirected from BookRouteServlet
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

        String idParam = request.getParameter("id");
        int routeId;
        try {
            routeId = Integer.parseInt(idParam);
        } catch (NumberFormatException e) {
            // UC10 Ex1: Route details unavailable
            request.setAttribute("errorMessage", "Route details unavailable");
            forwardByRole(request, response, isAdminRoute);
            return;
        }

        try {
            RouteModel route = routeDAO.findDetailedById(routeId);
            if (route == null) {
                // UC10 Ex1: Selected route deleted or not found
                request.setAttribute("errorMessage", "Route details unavailable");
            } else {
                request.setAttribute("route", route);
                if (!isAdminRoute) {
                    boolean alreadyBooked = bookingDAO.hasConfirmedBooking(routeId, currentUser.getUserId());
                    request.setAttribute("alreadyBooked", alreadyBooked);
                }
            }
            forwardByRole(request, response, isAdminRoute);
        } catch (SQLException e) {
            throw new ServletException("Error loading route details.", e);
        }
    }

    private void forwardByRole(HttpServletRequest request, HttpServletResponse response, boolean isAdminRoute)
            throws ServletException, IOException {
        String targetJsp = isAdminRoute ? "/admin/routeDetails.jsp" : "/passenger/routeDetails.jsp";
        request.getRequestDispatcher(targetJsp).forward(request, response);
    }
}
