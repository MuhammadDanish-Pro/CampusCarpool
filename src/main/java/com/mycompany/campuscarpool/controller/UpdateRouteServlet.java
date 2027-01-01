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
import com.mycompany.campuscarpool.model.UserModel;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Date;
import java.sql.SQLException;
import java.sql.Time;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.time.ZoneId;
import java.time.format.DateTimeParseException;

@WebServlet("/driver/update-route")
public class UpdateRouteServlet extends HttpServlet {

    private static final ZoneId MY_ZONE = ZoneId.of("Asia/Kuala_Lumpur");
    private static final BigDecimal MAX_FARE = new BigDecimal("9999.99");

    private final RouteDAO routeDAO = new RouteDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        UserModel currentUser = (UserModel) session.getAttribute("user");

        int routeId = parseIntSafe(request.getParameter("id"));
        if (routeId <= 0) {
            session.setAttribute("flashError", "Route update unavailable");
            response.sendRedirect(request.getContextPath() + "/driver/routes");
            return;
        }

        try {
            RouteModel route = routeDAO.findByIdAndDriver(routeId, currentUser.getUserId());
            if (route == null) {
                // UC7 Ex2: Route not found, removed, or does not belong to this driver
                session.setAttribute("flashError", "Route update unavailable");
                response.sendRedirect(request.getContextPath() + "/driver/routes");
                return;
            }

            if (route.isDeparted() || "Completed".equalsIgnoreCase(route.getStatus())) {
                session.setAttribute("flashError", "Departed or completed routes can no longer be edited.");
                response.sendRedirect(request.getContextPath() + "/driver/routes");
                return;
            }

            request.setAttribute("routeId", route.getRouteId());
            request.setAttribute("bookedSeats", route.getBookedSeats());
            request.setAttribute("origin", route.getOrigin());
            request.setAttribute("destination", route.getDestination());
            request.setAttribute("departureDate", route.getDepartureDate().toString());
            request.setAttribute("departureTime", route.getFormattedTimeInput());
            request.setAttribute("totalSeats", String.valueOf(route.getTotalSeats()));
            request.setAttribute("fare", route.getFare().toPlainString());
            request.setAttribute("todayDate", LocalDate.now(MY_ZONE).toString());

            request.getRequestDispatcher("/driver/editRoute.jsp").forward(request, response);
        } catch (SQLException e) {
            throw new ServletException("Error loading route for editing.", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        UserModel currentUser = (UserModel) session.getAttribute("user");

        int routeId = parseIntSafe(request.getParameter("routeId"));
        if (routeId <= 0) {
            session.setAttribute("flashError", "Route update unavailable");
            response.sendRedirect(request.getContextPath() + "/driver/routes");
            return;
        }

        try {
            // Verify route still exists and belongs to the logged-in driver
            RouteModel existing = routeDAO.findByIdAndDriver(routeId, currentUser.getUserId());
            if (existing == null) {
                session.setAttribute("flashError", "Route update unavailable");
                response.sendRedirect(request.getContextPath() + "/driver/routes");
                return;
            }

            if (existing.isDeparted() || "Completed".equalsIgnoreCase(existing.getStatus())) {
                session.setAttribute("flashError", "Departed or completed routes can no longer be edited.");
                response.sendRedirect(request.getContextPath() + "/driver/routes");
                return;
            }

            String origin = trimParam(request.getParameter("origin"));
            String destination = trimParam(request.getParameter("destination"));
            String departureDateStr = trimParam(request.getParameter("departureDate"));
            String departureTimeStr = trimParam(request.getParameter("departureTime"));
            String totalSeatsStr = trimParam(request.getParameter("totalSeats"));
            String fareStr = trimParam(request.getParameter("fare"));

            // Preserve inputs in case validation fails
            request.setAttribute("routeId", routeId);
            request.setAttribute("bookedSeats", existing.getBookedSeats());
            request.setAttribute("origin", origin);
            request.setAttribute("destination", destination);
            request.setAttribute("departureDate", departureDateStr);
            request.setAttribute("departureTime", departureTimeStr);
            request.setAttribute("totalSeats", totalSeatsStr);
            request.setAttribute("fare", fareStr);
            request.setAttribute("todayDate", LocalDate.now(MY_ZONE).toString());

            // UC7 Ex1: Mandatory fields check
            if (origin.isEmpty() || destination.isEmpty() || departureDateStr.isEmpty()
                    || departureTimeStr.isEmpty() || totalSeatsStr.isEmpty() || fareStr.isEmpty()) {
                request.setAttribute("errorMessage", "Please fill all required fields");
                request.getRequestDispatcher("/driver/editRoute.jsp").forward(request, response);
                return;
            }

            // Enhanced server-side validation
            if (origin.length() > 150 || destination.length() > 150) {
                request.setAttribute("errorMessage", "Origin and destination must not exceed 150 characters.");
                request.getRequestDispatcher("/driver/editRoute.jsp").forward(request, response);
                return;
            }

            if (origin.equalsIgnoreCase(destination)) {
                request.setAttribute("errorMessage", "Origin and destination cannot be the same location.");
                request.getRequestDispatcher("/driver/editRoute.jsp").forward(request, response);
                return;
            }

            LocalDate parsedDate;
            LocalTime parsedTime;
            try {
                parsedDate = LocalDate.parse(departureDateStr);
                parsedTime = LocalTime.parse(departureTimeStr);
            } catch (DateTimeParseException e) {
                request.setAttribute("errorMessage", "Invalid departure date or time format.");
                request.getRequestDispatcher("/driver/editRoute.jsp").forward(request, response);
                return;
            }

            LocalDateTime departureDateTime = LocalDateTime.of(parsedDate, parsedTime);
            if (departureDateTime.isBefore(LocalDateTime.now(MY_ZONE))) {
                request.setAttribute("errorMessage", "Departure date and time must be in the future.");
                request.getRequestDispatcher("/driver/editRoute.jsp").forward(request, response);
                return;
            }

            int totalSeats;
            try {
                totalSeats = Integer.parseInt(totalSeatsStr);
            } catch (NumberFormatException e) {
                request.setAttribute("errorMessage", "Total seats must be a valid whole number.");
                request.getRequestDispatcher("/driver/editRoute.jsp").forward(request, response);
                return;
            }
            if (totalSeats < 1 || totalSeats > 8) {
                request.setAttribute("errorMessage", "Total seats must be between 1 and 8.");
                request.getRequestDispatcher("/driver/editRoute.jsp").forward(request, response);
                return;
            }

            BigDecimal fare;
            try {
                fare = new BigDecimal(fareStr);
            } catch (NumberFormatException e) {
                request.setAttribute("errorMessage", "Fare must be a valid amount in RM.");
                request.getRequestDispatcher("/driver/editRoute.jsp").forward(request, response);
                return;
            }
            if (fare.compareTo(BigDecimal.ZERO) < 0 || fare.compareTo(MAX_FARE) > 0) {
                request.setAttribute("errorMessage", "Fare must be between RM 0.00 and RM 9,999.99.");
                request.getRequestDispatcher("/driver/editRoute.jsp").forward(request, response);
                return;
            }
            if (fare.stripTrailingZeros().scale() > 2) {
                request.setAttribute("errorMessage", "Fare can have at most 2 decimal places.");
                request.getRequestDispatcher("/driver/editRoute.jsp").forward(request, response);
                return;
            }

            RouteModel updated = new RouteModel();
            updated.setRouteId(routeId);
            updated.setDriverId(currentUser.getUserId());
            updated.setOrigin(origin);
            updated.setDestination(destination);
            updated.setDepartureDate(Date.valueOf(parsedDate));
            updated.setDepartureTime(Time.valueOf(parsedTime));
            updated.setTotalSeats(totalSeats);
            updated.setFare(fare);

            String result = routeDAO.updateRoute(updated);
            if ("OK".equals(result)) {
                session.setAttribute("flashSuccess", "Route updated successfully");
                response.sendRedirect(request.getContextPath() + "/driver/routes");
            } else if ("NOT_FOUND".equals(result)) {
                session.setAttribute("flashError", "Route update unavailable");
                response.sendRedirect(request.getContextPath() + "/driver/routes");
            } else if ("TRIP_DEPARTED".equals(result)) {
                session.setAttribute("flashError", "Departed or completed routes can no longer be edited.");
                response.sendRedirect(request.getContextPath() + "/driver/routes");
            } else if ("BOOKED_FIELDS_LOCKED".equals(result)) {
                request.setAttribute("origin", existing.getOrigin());
                request.setAttribute("destination", existing.getDestination());
                request.setAttribute("departureDate", existing.getDepartureDate().toString());
                request.setAttribute("departureTime", existing.getFormattedTimeInput());
                request.setAttribute("fare", existing.getFare().toPlainString());
                request.setAttribute("errorMessage",
                        "Locations, schedule, and fare cannot be changed after passengers have booked. You may only adjust total seats.");
                request.getRequestDispatcher("/driver/editRoute.jsp").forward(request, response);
            } else if (result.startsWith("SEATS_BELOW_BOOKED:")) {
                String bookedCount = result.substring("SEATS_BELOW_BOOKED:".length());
                request.setAttribute("bookedSeats", Integer.parseInt(bookedCount));
                request.setAttribute("errorMessage",
                        "Total seats cannot be less than already booked seats (" + bookedCount + ").");
                request.getRequestDispatcher("/driver/editRoute.jsp").forward(request, response);
            }
        } catch (SQLException e) {
            throw new ServletException("Database error while updating route.", e);
        }
    }

    private String trimParam(String value) {
        return (value == null) ? "" : value.trim();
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