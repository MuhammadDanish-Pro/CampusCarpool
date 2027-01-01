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

@WebServlet("/passenger/cancel-booking")
public class CancelBookingServlet extends HttpServlet {

    private final BookingDAO bookingDAO = new BookingDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/passenger/bookings");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        UserModel currentUser = (UserModel) session.getAttribute("user");

        String bookingIdParam = request.getParameter("bookingId");
        int bookingId;
        try {
            bookingId = Integer.parseInt(bookingIdParam);
        } catch (NumberFormatException e) {
            session.setAttribute("flashError", "Invalid booking reference.");
            response.sendRedirect(request.getContextPath() + "/passenger/bookings");
            return;
        }

        try {
            String result = bookingDAO.cancelBooking(bookingId, currentUser.getUserId());

            switch (result) {
                case "OK":
                    session.setAttribute("flashSuccess", "Booking cancelled successfully and seat availability has been restored.");
                    break;
                case "CUTOFF_PASSED":
                    // UC12 Ex1: Trip started or within 1-hour cutoff window
                    session.setAttribute("flashError", "Cancellation is no longer allowed");
                    break;
                case "ALREADY_CANCELLED":
                    session.setAttribute("flashError", "This booking has already been cancelled.");
                    break;
                default:
                    session.setAttribute("flashError", "Booking record not found.");
                    break;
            }

            response.sendRedirect(request.getContextPath() + "/passenger/bookings");
        } catch (SQLException e) {
            throw new ServletException("Database error while cancelling booking.", e);
        }
    }
}
