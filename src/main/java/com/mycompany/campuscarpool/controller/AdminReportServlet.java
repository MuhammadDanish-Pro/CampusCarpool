/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.campuscarpool.controller;

/**
 *
 * @author LOQ
 */


import com.mycompany.campuscarpool.dao.ReportDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.sql.SQLException;
import java.time.LocalDateTime;
import java.time.ZoneId;
import java.time.format.DateTimeFormatter;
import java.util.List;
import java.util.Locale;
import java.util.Map;

@WebServlet("/admin/report")
public class AdminReportServlet extends HttpServlet {

    private final ReportDAO reportDAO = new ReportDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        String export = request.getParameter("export");

        try {
            Map<String, Object> summary = reportDAO.getSystemSummaryMetrics();
            List<Map<String, Object>> routeRows = reportDAO.getRoutePerformanceReport();

            if ("csv".equalsIgnoreCase(export)) {
                exportCsv(response, routeRows);
                return;
            }

            String generatedAt = LocalDateTime.now(ZoneId.of("Asia/Kuala_Lumpur"))
                    .format(DateTimeFormatter.ofPattern("dd MMM yyyy, hh:mm a"));

            request.setAttribute("summary", summary);
            request.setAttribute("routeRows", routeRows);
            request.setAttribute("generatedAt", generatedAt);
            request.getRequestDispatcher("/admin/report.jsp").forward(request, response);
        } catch (SQLException e) {
            throw new ServletException("Error generating system report.", e);
        }
    }

    private void exportCsv(HttpServletResponse response, List<Map<String, Object>> rows) throws IOException {
        response.setContentType("text/csv; charset=UTF-8");
        response.setHeader("Content-Disposition", "attachment; filename=\"campuscarpool_route_report.csv\"");

        try (PrintWriter out = response.getWriter()) {
            out.println("Route ID,Origin,Destination,Driver,Departure Date,Departure Time,Total Seats,Confirmed Bookings,Cancelled Bookings,Remaining Seats,Fare (RM),Shared Fare Volume (RM),Occupancy (%),Status");
            for (Map<String, Object> r : rows) {
                out.printf(Locale.US, "%d,\"%s\",\"%s\",\"%s\",%s,%s,%d,%d,%d,%d,%.2f,%.2f,%.1f,%s%n",
                        r.get("routeId"),
                        escapeCsv(String.valueOf(r.get("origin"))),
                        escapeCsv(String.valueOf(r.get("destination"))),
                        escapeCsv(String.valueOf(r.get("driverName"))),
                        r.get("departureDate"),
                        r.get("departureTime"),
                        r.get("totalSeats"),
                        r.get("confirmedCount"),
                        r.get("cancelledCount"),
                        r.get("availableSeats"),
                        r.get("fare"),
                        r.get("fareVolume"),
                        r.get("occupancy"),
                        r.get("status"));
            }
        }
    }

    private String escapeCsv(String val) {
        if (val == null) {
            return "";
        }
        String sanitized = val;
        if (!sanitized.isEmpty()) {
            char first = sanitized.charAt(0);
            if (first == '=' || first == '+' || first == '-' || first == '@' || first == '\t' || first == '\r') {
                sanitized = "'" + sanitized;
            }
        }
        return sanitized.replace("\"", "\"\"");
    }
}
