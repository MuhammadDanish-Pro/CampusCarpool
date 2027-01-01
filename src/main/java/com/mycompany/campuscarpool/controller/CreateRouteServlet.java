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
import java.math.BigDecimal;
import java.sql.Date;
import java.sql.SQLException;
import java.sql.Time;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.LocalTime;
import java.time.ZoneId;
import java.time.format.DateTimeParseException;

@WebServlet("/driver/create-route")
public class CreateRouteServlet extends HttpServlet {

    private static final ZoneId MY_ZONE = ZoneId.of("Asia/Kuala_Lumpur");
    private static final BigDecimal MAX_FARE = new BigDecimal("9999.99");

    private final DriverApplicationDAO driverAppDAO = new DriverApplicationDAO();
    private final RouteDAO routeDAO = new RouteDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        UserModel currentUser = (UserModel) session.getAttribute("user");

        try {
            boolean isApproved = driverAppDAO.isDriverApproved(currentUser.getUserId());
            request.setAttribute("isApproved", isApproved);
            request.setAttribute("todayDate", LocalDate.now(MY_ZONE).toString());

            if (!isApproved) {
                // UC5 Ex2: Unapproved driver cannot post routes
                request.setAttribute("errorMessage", "Unauthorized action");
            }

            request.getRequestDispatcher("/driver/createRoute.jsp").forward(request, response);
        } catch (SQLException e) {
            throw new ServletException("Error verifying driver approval status.", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        UserModel currentUser = (UserModel) session.getAttribute("user");
        request.setAttribute("todayDate", LocalDate.now(MY_ZONE).toString());

        try {
            // UC5 Ex2: Re-check approval status on POST (never trust client-side guards alone)
            boolean isApproved = driverAppDAO.isDriverApproved(currentUser.getUserId());
            request.setAttribute("isApproved", isApproved);
            if (!isApproved) {
                request.setAttribute("errorMessage", "Unauthorized action");
                request.getRequestDispatcher("/driver/createRoute.jsp").forward(request, response);
                return;
            }

            // 1. Read & trim form parameters
            String origin = trimParam(request.getParameter("origin"));
            String destination = trimParam(request.getParameter("destination"));
            String departureDateStr = trimParam(request.getParameter("departureDate"));
            String departureTimeStr = trimParam(request.getParameter("departureTime"));
            String totalSeatsStr = trimParam(request.getParameter("totalSeats"));
            String fareStr = trimParam(request.getParameter("fare"));

            // Preserve form values in case validation fails
            preserveFormInputs(request, origin, destination, departureDateStr, departureTimeStr, totalSeatsStr, fareStr);

            // 2. UC5 Ex1: Mandatory fields check
            if (origin.isEmpty() || destination.isEmpty() || departureDateStr.isEmpty()
                    || departureTimeStr.isEmpty() || totalSeatsStr.isEmpty() || fareStr.isEmpty()) {
                request.setAttribute("errorMessage", "Please fill in all required fields");
                request.getRequestDispatcher("/driver/createRoute.jsp").forward(request, response);
                return;
            }

            // 3. Enhanced server-side validation
            if (origin.length() > 150 || destination.length() > 150) {
                request.setAttribute("errorMessage", "Origin and destination must not exceed 150 characters.");
                request.getRequestDispatcher("/driver/createRoute.jsp").forward(request, response);
                return;
            }

            if (origin.equalsIgnoreCase(destination)) {
                request.setAttribute("errorMessage", "Origin and destination cannot be the same location.");
                request.getRequestDispatcher("/driver/createRoute.jsp").forward(request, response);
                return;
            }

            LocalDate parsedDate;
            LocalTime parsedTime;
            try {
                parsedDate = LocalDate.parse(departureDateStr);
                parsedTime = LocalTime.parse(departureTimeStr);
            } catch (DateTimeParseException e) {
                request.setAttribute("errorMessage", "Invalid departure date or time format.");
                request.getRequestDispatcher("/driver/createRoute.jsp").forward(request, response);
                return;
            }

            LocalDateTime departureDateTime = LocalDateTime.of(parsedDate, parsedTime);
            if (departureDateTime.isBefore(LocalDateTime.now(MY_ZONE))) {
                request.setAttribute("errorMessage", "Departure date and time must be in the future.");
                request.getRequestDispatcher("/driver/createRoute.jsp").forward(request, response);
                return;
            }

            int totalSeats;
            try {
                totalSeats = Integer.parseInt(totalSeatsStr);
            } catch (NumberFormatException e) {
                request.setAttribute("errorMessage", "Total seats must be a valid whole number.");
                request.getRequestDispatcher("/driver/createRoute.jsp").forward(request, response);
                return;
            }
            if (totalSeats < 1 || totalSeats > 8) {
                request.setAttribute("errorMessage", "Total seats must be between 1 and 8.");
                request.getRequestDispatcher("/driver/createRoute.jsp").forward(request, response);
                return;
            }

            BigDecimal fare;
            try {
                fare = new BigDecimal(fareStr);
            } catch (NumberFormatException e) {
                request.setAttribute("errorMessage", "Fare must be a valid amount in RM.");
                request.getRequestDispatcher("/driver/createRoute.jsp").forward(request, response);
                return;
            }
            if (fare.compareTo(BigDecimal.ZERO) < 0 || fare.compareTo(MAX_FARE) > 0) {
                request.setAttribute("errorMessage", "Fare must be between RM 0.00 and RM 9,999.99.");
                request.getRequestDispatcher("/driver/createRoute.jsp").forward(request, response);
                return;
            }
            if (fare.stripTrailingZeros().scale() > 2) {
                request.setAttribute("errorMessage", "Fare can have at most 2 decimal places.");
                request.getRequestDispatcher("/driver/createRoute.jsp").forward(request, response);
                return;
            }

            // 4. Populate JavaBean and persist via DAO
            RouteModel route = new RouteModel();
            route.setDriverId(currentUser.getUserId());
            route.setOrigin(origin);
            route.setDestination(destination);
            route.setDepartureDate(Date.valueOf(parsedDate));
            route.setDepartureTime(Time.valueOf(parsedTime));
            route.setTotalSeats(totalSeats);
            route.setAvailableSeats(totalSeats);
            route.setFare(fare);

            boolean saved = routeDAO.createRoute(route);
            if (saved) {
                session.setAttribute("flashSuccess", "Route created successfully");
                response.sendRedirect(request.getContextPath() + "/driver/routes");
            } else {
                request.setAttribute("errorMessage", "Unable to save route. Please try again.");
                request.getRequestDispatcher("/driver/createRoute.jsp").forward(request, response);
            }

        } catch (SQLException e) {
            throw new ServletException("Database error while creating route.", e);
        }
    }

    private String trimParam(String value) {
        return (value == null) ? "" : value.trim();
    }

    private void preserveFormInputs(HttpServletRequest request, String origin, String destination,
                                    String departureDate, String departureTime,
                                    String totalSeats, String fare) {
        request.setAttribute("origin", origin);
        request.setAttribute("destination", destination);
        request.setAttribute("departureDate", departureDate);
        request.setAttribute("departureTime", departureTime);
        request.setAttribute("totalSeats", totalSeats);
        request.setAttribute("fare", fare);
    }
}
