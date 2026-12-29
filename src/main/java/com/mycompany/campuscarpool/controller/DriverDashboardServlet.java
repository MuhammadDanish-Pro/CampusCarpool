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
import com.mycompany.campuscarpool.model.BookingModel;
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

@WebServlet("/driver/dashboard")
public class DriverDashboardServlet extends HttpServlet {

    private final BookingDAO bookingDAO = new BookingDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        UserModel currentUser = (session != null) ? (UserModel) session.getAttribute("user") : null;
        if (currentUser == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp?error=unauthorized");
            return;
        }

        try {
            List<BookingModel> incomingBookings = bookingDAO.findByDriver(currentUser.getUserId());

            int activeBookingsCount = 0;
            int completedBookingsCount = 0;
            for (BookingModel b : incomingBookings) {
                if ("Confirmed".equalsIgnoreCase(b.getStatus())) {
                    if (b.isCompletedTrip()) {
                        completedBookingsCount++;
                    } else {
                        activeBookingsCount++;
                    }
                }
            }

            request.setAttribute("incomingBookings", incomingBookings);
            request.setAttribute("activeBookingsCount", activeBookingsCount);
            request.setAttribute("completedBookingsCount", completedBookingsCount);

            request.getRequestDispatcher("/driver/dashboard.jsp").forward(request, response);
        } catch (SQLException e) {
            throw new ServletException("Error loading driver dashboard.", e);
        }
    }
}
