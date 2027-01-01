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
import com.mycompany.campuscarpool.model.UserModel;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.SQLException;

@WebServlet("/passenger/book-route")
public class BookRouteServlet extends HttpServlet {

    private final BookingDAO bookingDAO = new BookingDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/passenger/routes");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        UserModel currentUser = (UserModel) session.getAttribute("user");

        String routeIdParam = request.getParameter("routeId");
        int routeId;
        try {
            routeId = Integer.parseInt(routeIdParam);
        } catch (NumberFormatException e) {
            session.setAttribute("flashError", "Invalid route selection.");
            response.sendRedirect(request.getContextPath() + "/passenger/routes");
            return;
        }

        try {
            String result = bookingDAO.bookRoute(routeId, currentUser.getUserId());

            switch (result) {
                case "OK":
                    session.setAttribute("flashSuccess", "Seat booked successfully! Your booking is confirmed.");
                    response.sendRedirect(request.getContextPath() + "/passenger/bookings");
                    return;
                case "NO_SEATS":
                    // UC11 Ex1
                    session.setAttribute("flashError", "No seats available");
                    break;
                case "ALREADY_BOOKED":
                    // UC11 Ex2
                    session.setAttribute("flashError", "Booking already exists");
                    break;
                case "SELF_BOOKING":
                    session.setAttribute("flashError", "You cannot book a seat on your own route.");
                    break;
                case "TRIP_DEPARTED":
                    session.setAttribute("flashError", "This trip has already departed and can no longer be booked.");
                    break;
                default:
                    session.setAttribute("flashError", "Route details unavailable");
                    response.sendRedirect(request.getContextPath() + "/passenger/routes");
                    return;
            }

            response.sendRedirect(request.getContextPath() + "/passenger/route-details?id=" + routeId);
        } catch (SQLException e) {
            throw new ServletException("Database error while booking route.", e);
        }
    }
}
