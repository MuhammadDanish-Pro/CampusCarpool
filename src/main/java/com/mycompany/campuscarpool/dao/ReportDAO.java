/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.campuscarpool.dao;

/**
 *
 * @author LOQ
 */

import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class ReportDAO {

    public Map<String, Object> getSystemSummaryMetrics() throws SQLException {
        Map<String, Object> stats = new HashMap<>();

        String userSql = "SELECT "
                       + "COUNT(*) AS total_users, "
                       + "COALESCE(SUM(CASE WHEN role = 'driver' THEN 1 ELSE 0 END), 0) AS total_drivers, "
                       + "COALESCE(SUM(CASE WHEN role = 'passenger' THEN 1 ELSE 0 END), 0) AS total_passengers "
                       + "FROM users";

        String appSql = "SELECT "
                      + "COALESCE(SUM(CASE WHEN status = 'Approved' THEN 1 ELSE 0 END), 0) AS approved_apps, "
                      + "COALESCE(SUM(CASE WHEN status = 'Pending' THEN 1 ELSE 0 END), 0) AS pending_apps, "
                      + "COALESCE(SUM(CASE WHEN status = 'Rejected' THEN 1 ELSE 0 END), 0) AS rejected_apps "
                      + "FROM driver_applications";

        String routeSql = "SELECT "
                        + "COUNT(*) AS total_routes, "
                        + "COALESCE(SUM(total_seats), 0) AS total_capacity, "
                        + "COALESCE(SUM(available_seats), 0) AS total_remaining "
                        + "FROM routes WHERE status != 'Deleted'";

        String bookingSql = "SELECT "
                          + "COALESCE(SUM(CASE WHEN b.status = 'Confirmed' THEN 1 ELSE 0 END), 0) AS confirmed_bookings, "
                          + "COALESCE(SUM(CASE WHEN b.status = 'Cancelled' THEN 1 ELSE 0 END), 0) AS cancelled_bookings, "
                          + "COALESCE(SUM(CASE WHEN b.status = 'Confirmed' THEN r.fare ELSE 0 END), 0.00) AS total_shared_fare "
                          + "FROM bookings b "
                          + "INNER JOIN routes r ON b.route_id = r.route_id "
                          + "WHERE r.status != 'Deleted'";

        try (Connection conn = DBConnection.getConnection()) {
            try (PreparedStatement ps = conn.prepareStatement(userSql); ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    stats.put("totalUsers", rs.getInt("total_users"));
                    stats.put("totalDrivers", rs.getInt("total_drivers"));
                    stats.put("totalPassengers", rs.getInt("total_passengers"));
                }
            }
            try (PreparedStatement ps = conn.prepareStatement(appSql); ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    stats.put("approvedApps", rs.getInt("approved_apps"));
                    stats.put("pendingApps", rs.getInt("pending_apps"));
                    stats.put("rejectedApps", rs.getInt("rejected_apps"));
                }
            }
            try (PreparedStatement ps = conn.prepareStatement(routeSql); ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    int cap = rs.getInt("total_capacity");
                    int rem = rs.getInt("total_remaining");
                    int filled = Math.max(0, cap - rem);
                    double utilization = cap > 0 ? (filled * 100.0) / cap : 0.0;
                    stats.put("totalRoutes", rs.getInt("total_routes"));
                    stats.put("totalCapacity", cap);
                    stats.put("filledSeats", filled);
                    stats.put("utilizationRate", utilization);
                }
            }
            try (PreparedStatement ps = conn.prepareStatement(bookingSql); ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    stats.put("confirmedBookings", rs.getInt("confirmed_bookings"));
                    stats.put("cancelledBookings", rs.getInt("cancelled_bookings"));
                    BigDecimal fareSum = rs.getBigDecimal("total_shared_fare");
                    stats.put("totalSharedFare", fareSum != null ? fareSum : BigDecimal.ZERO);
                }
            }
        }
        return stats;
    }

    public List<Map<String, Object>> getRoutePerformanceReport() throws SQLException {
        List<Map<String, Object>> rows = new ArrayList<>();
        String sql = "SELECT r.route_id, r.origin, r.destination, r.departure_date, r.departure_time, "
                   + "r.total_seats, r.available_seats, r.fare, r.status, u.full_name AS driver_name, "
                   + "COUNT(CASE WHEN b.status = 'Confirmed' THEN 1 END) AS confirmed_count, "
                   + "COUNT(CASE WHEN b.status = 'Cancelled' THEN 1 END) AS cancelled_count "
                   + "FROM routes r "
                   + "INNER JOIN users u ON r.driver_id = u.user_id "
                   + "LEFT JOIN bookings b ON r.route_id = b.route_id "
                   + "WHERE r.status != 'Deleted' "
                   + "GROUP BY r.route_id, r.origin, r.destination, r.departure_date, r.departure_time, "
                   + "r.total_seats, r.available_seats, r.fare, r.status, u.full_name "
                   + "ORDER BY r.departure_date DESC, r.departure_time ASC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Map<String, Object> row = new HashMap<>();
                int totalSeats = rs.getInt("total_seats");
                int confirmed = rs.getInt("confirmed_count");
                BigDecimal fare = rs.getBigDecimal("fare");
                BigDecimal routeFareVolume = fare.multiply(BigDecimal.valueOf(confirmed));
                double occupancy = totalSeats > 0 ? (confirmed * 100.0) / totalSeats : 0.0;

                row.put("routeId", rs.getInt("route_id"));
                row.put("origin", rs.getString("origin"));
                row.put("destination", rs.getString("destination"));
                row.put("departureDate", rs.getDate("departure_date"));
                row.put("departureTime", rs.getTime("departure_time"));
                row.put("driverName", rs.getString("driver_name"));
                row.put("totalSeats", totalSeats);
                row.put("availableSeats", rs.getInt("available_seats"));
                row.put("confirmedCount", confirmed);
                row.put("cancelledCount", rs.getInt("cancelled_count"));
                row.put("fare", fare);
                row.put("fareVolume", routeFareVolume);
                row.put("occupancy", occupancy);
                row.put("status", rs.getString("status"));
                rows.add(row);
            }
        }
        return rows;
    }
}