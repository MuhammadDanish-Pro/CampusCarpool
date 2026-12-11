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
import com.mycompany.campuscarpool.model.BookingModel;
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

@WebServlet("/passenger/dashboard")
public class PassengerDashboardServlet extends HttpServlet {

    private final BookingDAO bookingDAO = new BookingDAO();
    private final RouteDAO routeDAO = new RouteDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        UserModel currentUser = (UserModel) session.getAttribute("user");

        try {
            List<BookingModel> allBookings = bookingDAO.findByPassenger(currentUser.getUserId());
            List<RouteModel> availableRoutes = routeDAO.findAllAvailableRoutes();

            int upcomingCount = 0;
            int completedCount = 0;
            for (BookingModel b : allBookings) {
                if ("Confirmed".equalsIgnoreCase(b.getStatus())) {
                    if (b.isCompletedTrip()) {
                        completedCount++;
                    } else {
                        upcomingCount++;
                    }
                }
            }

            request.setAttribute("upcomingCount", upcomingCount);
            request.setAttribute("completedCount", completedCount);
            request.setAttribute("availableRoutesCount", availableRoutes.size());
            request.setAttribute("recentBookings", allBookings);

            request.getRequestDispatcher("/passenger/dashboard.jsp").forward(request, response);
        } catch (SQLException e) {
            throw new ServletException("Error loading passenger dashboard.", e);
        }
    }
}
