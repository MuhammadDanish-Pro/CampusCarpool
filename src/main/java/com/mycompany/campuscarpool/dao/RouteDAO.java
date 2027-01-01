/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.campuscarpool.dao;

/**
 *
 * @author LOQ
 */

import com.mycompany.campuscarpool.model.RouteModel;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Time;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.time.ZoneId;
import java.util.ArrayList;
import java.util.List;
import java.sql.Date;

public class RouteDAO {

    private static final ZoneId MY_ZONE = ZoneId.of("Asia/Kuala_Lumpur");

    // UC5: Create a new route (available_seats starts equal to total_seats, status = 'Active')
    public boolean createRoute(RouteModel route) throws SQLException {
        String sql = "INSERT INTO routes "
                   + "(driver_id, origin, destination, departure_date, departure_time, total_seats, available_seats, fare, status) "
                   + "VALUES (?, ?, ?, ?, ?, ?, ?, ?, 'Active')";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, route.getDriverId());
            ps.setString(2, route.getOrigin());
            ps.setString(3, route.getDestination());
            ps.setDate(4, route.getDepartureDate());
            ps.setTime(5, route.getDepartureTime());
            ps.setInt(6, route.getTotalSeats());
            ps.setInt(7, route.getTotalSeats());
            ps.setBigDecimal(8, route.getFare());
            return ps.executeUpdate() > 0;
        }
    }

    // UC6: Retrieve all non-deleted routes belonging to a specific driver, sorted by departure date & time
    public List<RouteModel> findByDriver(int driverId) throws SQLException {
        List<RouteModel> routes = new ArrayList<>();
        String sql = "SELECT r.*, "
                   + "(SELECT COUNT(*) FROM bookings b WHERE b.route_id = r.route_id AND b.status = 'Confirmed') AS booked_seats "
                   + "FROM routes r "
                   + "WHERE r.driver_id = ? AND r.status != 'Deleted' "
                   + "ORDER BY r.departure_date ASC, r.departure_time ASC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, driverId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    routes.add(mapRow(rs));
                }
            }
        }
        return routes;
    }

    // UC7 & UC8: Retrieve a single route only if it belongs to the logged-in driver (prevents IDOR)
    public RouteModel findByIdAndDriver(int routeId, int driverId) throws SQLException {
        String sql = "SELECT r.*, "
                   + "(SELECT COUNT(*) FROM bookings b WHERE b.route_id = r.route_id AND b.status = 'Confirmed') AS booked_seats "
                   + "FROM routes r "
                   + "WHERE r.route_id = ? AND r.driver_id = ? AND r.status != 'Deleted'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, routeId);
            ps.setInt(2, driverId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapRow(rs);
                }
            }
        }
        return null;
    }

    // Helper: Count active confirmed bookings for a route
    public int countConfirmedBookings(int routeId) throws SQLException {
        String sql = "SELECT COUNT(*) FROM bookings WHERE route_id = ? AND status = 'Confirmed'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, routeId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() ? rs.getInt(1) : 0;
            }
        }
    }

    // UC7: Atomically validate booked seats, departure status, and update route details inside a transaction
    // Returns: "OK", "NOT_FOUND", "TRIP_DEPARTED", "BOOKED_FIELDS_LOCKED", or "SEATS_BELOW_BOOKED:<count>"
    public String updateRoute(RouteModel route) throws SQLException {
        String lockRouteSql = "SELECT origin, destination, departure_date, departure_time, fare, status "
                            + "FROM routes WHERE route_id = ? AND driver_id = ? AND status != 'Deleted' FOR UPDATE";
        String countBookedSql = "SELECT COUNT(*) FROM bookings WHERE route_id = ? AND status = 'Confirmed'";
        String updateSql = "UPDATE routes "
                         + "SET origin = ?, destination = ?, departure_date = ?, departure_time = ?, "
                         + "total_seats = ?, available_seats = ?, fare = ? "
                         + "WHERE route_id = ? AND driver_id = ? AND status != 'Deleted'";

        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false);
            try {
                String existingOrigin;
                String existingDestination;
                Date existingDate;
                Time existingTime;
                BigDecimal existingFare;
                String existingStatus;

                // 1. Verify route exists and belongs to driver
                try (PreparedStatement psLock = conn.prepareStatement(lockRouteSql)) {
                    psLock.setInt(1, route.getRouteId());
                    psLock.setInt(2, route.getDriverId());
                    try (ResultSet rs = psLock.executeQuery()) {
                        if (!rs.next()) {
                            conn.rollback();
                            return "NOT_FOUND";
                        }
                        existingOrigin = rs.getString("origin");
                        existingDestination = rs.getString("destination");
                        existingDate = rs.getDate("departure_date");
                        existingTime = rs.getTime("departure_time");
                        existingFare = rs.getBigDecimal("fare");
                        existingStatus = rs.getString("status");
                    }
                }

                // Prevent editing already departed or completed trips
                LocalDateTime existingDeparture = LocalDateTime.of(
                        existingDate.toLocalDate(), existingTime.toLocalTime());
                if ("Completed".equalsIgnoreCase(existingStatus)
                        || !LocalDateTime.now(MY_ZONE).isBefore(existingDeparture)) {
                    conn.rollback();
                    return "TRIP_DEPARTED";
                }

                // 2. Check confirmed bookings count so total_seats never drops below booked seats
                int bookedSeats = 0;
                try (PreparedStatement psCount = conn.prepareStatement(countBookedSql)) {
                    psCount.setInt(1, route.getRouteId());
                    try (ResultSet rs = psCount.executeQuery()) {
                        if (rs.next()) {
                            bookedSeats = rs.getInt(1);
                        }
                    }
                }

                if (route.getTotalSeats() < bookedSeats) {
                    conn.rollback();
                    return "SEATS_BELOW_BOOKED:" + bookedSeats;
                }

                // If passengers have already booked, lock locations, schedule, and fare to prevent bait-and-switch
                if (bookedSeats > 0) {
                    boolean unchanged = existingOrigin.equals(route.getOrigin())
                            && existingDestination.equals(route.getDestination())
                            && existingDate.toLocalDate().equals(route.getDepartureDate().toLocalDate())
                            && existingTime.toLocalTime().equals(route.getDepartureTime().toLocalTime())
                            && existingFare.compareTo(route.getFare()) == 0;
                    if (!unchanged) {
                        conn.rollback();
                        return "BOOKED_FIELDS_LOCKED";
                    }
                }

                int newAvailableSeats = route.getTotalSeats() - bookedSeats;

                // 3. Apply update
                try (PreparedStatement psUpdate = conn.prepareStatement(updateSql)) {
                    psUpdate.setString(1, route.getOrigin());
                    psUpdate.setString(2, route.getDestination());
                    psUpdate.setDate(3, route.getDepartureDate());
                    psUpdate.setTime(4, route.getDepartureTime());
                    psUpdate.setInt(5, route.getTotalSeats());
                    psUpdate.setInt(6, newAvailableSeats);
                    psUpdate.setBigDecimal(7, route.getFare());
                    psUpdate.setInt(8, route.getRouteId());
                    psUpdate.setInt(9, route.getDriverId());
                    psUpdate.executeUpdate();
                }

                conn.commit();
                return "OK";
            } catch (SQLException e) {
                conn.rollback();
                throw e;
            } finally {
                conn.setAutoCommit(true);
            }
        }
    }

    // UC8: Atomically check bookings and delete route (hard delete if unreferenced, soft delete if only cancelled bookings exist)
    public boolean deleteRoute(int routeId, int driverId) throws SQLException {
        String lockRouteSql = "SELECT route_id FROM routes WHERE route_id = ? AND driver_id = ? AND status != 'Deleted' FOR UPDATE";
        String countConfirmedSql = "SELECT COUNT(*) FROM bookings WHERE route_id = ? AND status = 'Confirmed'";
        String countAnySql = "SELECT COUNT(*) FROM bookings WHERE route_id = ?";
        String hardDeleteSql = "DELETE FROM routes WHERE route_id = ? AND driver_id = ?";
        String softDeleteSql = "UPDATE routes SET status = 'Deleted' WHERE route_id = ? AND driver_id = ?";

        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false);
            try {
                // 1. Verify route exists and belongs to driver
                try (PreparedStatement psLock = conn.prepareStatement(lockRouteSql)) {
                    psLock.setInt(1, routeId);
                    psLock.setInt(2, driverId);
                    try (ResultSet rs = psLock.executeQuery()) {
                        if (!rs.next()) {
                            conn.rollback();
                            return false;
                        }
                    }
                }

                // 2. UC8 Ex1: Block deletion if route has any Confirmed passenger booking
                try (PreparedStatement psConfirmed = conn.prepareStatement(countConfirmedSql)) {
                    psConfirmed.setInt(1, routeId);
                    try (ResultSet rs = psConfirmed.executeQuery()) {
                        if (rs.next() && rs.getInt(1) > 0) {
                            conn.rollback();
                            return false;
                        }
                    }
                }

                // 3. Check if historical Cancelled bookings reference this route (fk_bookings_route is ON DELETE RESTRICT)
                boolean hasHistoricalBookings = false;
                try (PreparedStatement psAny = conn.prepareStatement(countAnySql)) {
                    psAny.setInt(1, routeId);
                    try (ResultSet rs = psAny.executeQuery()) {
                        hasHistoricalBookings = rs.next() && rs.getInt(1) > 0;
                    }
                }

                // 4. Hard delete if clean; soft delete if historical cancelled rows exist
                String sqlToRun = hasHistoricalBookings ? softDeleteSql : hardDeleteSql;
                int rowsAffected;
                try (PreparedStatement psDel = conn.prepareStatement(sqlToRun)) {
                    psDel.setInt(1, routeId);
                    psDel.setInt(2, driverId);
                    rowsAffected = psDel.executeUpdate();
                }

                conn.commit();
                return rowsAffected > 0;
            } catch (SQLException e) {
                conn.rollback();
                throw e;
            } finally {
                conn.setAutoCommit(true);
            }
        }
    }
    
    // UC9 (Initial Load): List all upcoming active routes with available seats, joined with verified driver & vehicle info
    public List<RouteModel> findAllAvailableRoutes() throws SQLException {
        List<RouteModel> routes = new ArrayList<>();
        String sql = "SELECT r.*, "
                   + "(SELECT COUNT(*) FROM bookings b WHERE b.route_id = r.route_id AND b.status = 'Confirmed') AS booked_seats, "
                   + "u.full_name AS driver_name, u.phone_number AS driver_phone, u.student_staff_id AS driver_staff_id, "
                   + "da.vehicle_plate_number, da.vehicle_model, da.vehicle_color "
                   + "FROM routes r "
                   + "INNER JOIN users u ON r.driver_id = u.user_id "
                   + "LEFT JOIN driver_applications da ON da.application_id = ("
                   + "    SELECT da2.application_id FROM driver_applications da2 "
                   + "    WHERE da2.driver_id = r.driver_id AND da2.status = 'Approved' "
                   + "    ORDER BY da2.reviewed_at DESC, da2.application_id DESC LIMIT 1"
                   + ") "
                   + "WHERE r.status = 'Active' AND r.available_seats > 0 "
                   + "AND TIMESTAMP(r.departure_date, r.departure_time) > ? "
                   + "ORDER BY r.departure_date ASC, r.departure_time ASC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setTimestamp(1, Timestamp.valueOf(LocalDateTime.now(MY_ZONE)));
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    routes.add(mapDetailedRow(rs));
                }
            }
        }
        return routes;
    }

    // UC9 (Search Filter): Search upcoming active routes with available seats by origin, destination, and travel date
    public List<RouteModel> searchAvailableRoutes(String origin, String destination, Date departureDate) throws SQLException {
        List<RouteModel> routes = new ArrayList<>();
        String sql = "SELECT r.*, "
                   + "(SELECT COUNT(*) FROM bookings b WHERE b.route_id = r.route_id AND b.status = 'Confirmed') AS booked_seats, "
                   + "u.full_name AS driver_name, u.phone_number AS driver_phone, u.student_staff_id AS driver_staff_id, "
                   + "da.vehicle_plate_number, da.vehicle_model, da.vehicle_color "
                   + "FROM routes r "
                   + "INNER JOIN users u ON r.driver_id = u.user_id "
                   + "LEFT JOIN driver_applications da ON da.application_id = ("
                   + "    SELECT da2.application_id FROM driver_applications da2 "
                   + "    WHERE da2.driver_id = r.driver_id AND da2.status = 'Approved' "
                   + "    ORDER BY da2.reviewed_at DESC, da2.application_id DESC LIMIT 1"
                   + ") "
                   + "WHERE r.status = 'Active' "
                   + "AND r.available_seats > 0 "
                   + "AND TIMESTAMP(r.departure_date, r.departure_time) > ? "
                   + "AND LOWER(r.origin) LIKE LOWER(?) "
                   + "AND LOWER(r.destination) LIKE LOWER(?) "
                   + "AND r.departure_date = ? "
                   + "ORDER BY r.departure_time ASC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setTimestamp(1, Timestamp.valueOf(LocalDateTime.now(MY_ZONE)));
            ps.setString(2, "%" + origin.trim() + "%");
            ps.setString(3, "%" + destination.trim() + "%");
            ps.setDate(4, departureDate);

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    routes.add(mapDetailedRow(rs));
                }
            }
        }
        return routes;
    }

    // UC10: View full route details (including driver & approved vehicle info) for Passenger and Security Admin
    public RouteModel findDetailedById(int routeId) throws SQLException {
        String sql = "SELECT r.*, "
                   + "(SELECT COUNT(*) FROM bookings b WHERE b.route_id = r.route_id AND b.status = 'Confirmed') AS booked_seats, "
                   + "u.full_name AS driver_name, u.phone_number AS driver_phone, u.student_staff_id AS driver_staff_id, "
                   + "da.vehicle_plate_number, da.vehicle_model, da.vehicle_color "
                   + "FROM routes r "
                   + "INNER JOIN users u ON r.driver_id = u.user_id "
                   + "LEFT JOIN driver_applications da ON da.application_id = ("
                   + "    SELECT da2.application_id FROM driver_applications da2 "
                   + "    WHERE da2.driver_id = r.driver_id AND da2.status = 'Approved' "
                   + "    ORDER BY da2.reviewed_at DESC, da2.application_id DESC LIMIT 1"
                   + ") "
                   + "WHERE r.route_id = ? AND r.status != 'Deleted'";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, routeId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapDetailedRow(rs);
                }
            }
        }
        return null;
    }

    // Security Admin Ride Monitoring: Retrieve all non-deleted routes across all drivers
    public List<RouteModel> findAllRoutesForAdmin() throws SQLException {
        List<RouteModel> routes = new ArrayList<>();
        String sql = "SELECT r.*, "
                   + "(SELECT COUNT(*) FROM bookings b WHERE b.route_id = r.route_id AND b.status = 'Confirmed') AS booked_seats, "
                   + "u.full_name AS driver_name, u.phone_number AS driver_phone, u.student_staff_id AS driver_staff_id, "
                   + "da.vehicle_plate_number, da.vehicle_model, da.vehicle_color "
                   + "FROM routes r "
                   + "INNER JOIN users u ON r.driver_id = u.user_id "
                   + "LEFT JOIN driver_applications da ON da.application_id = ("
                   + "    SELECT da2.application_id FROM driver_applications da2 "
                   + "    WHERE da2.driver_id = r.driver_id AND da2.status = 'Approved' "
                   + "    ORDER BY da2.reviewed_at DESC, da2.application_id DESC LIMIT 1"
                   + ") "
                   + "WHERE r.status != 'Deleted' "
                   + "ORDER BY r.departure_date DESC, r.departure_time ASC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                routes.add(mapDetailedRow(rs));
            }
        }
        return routes;
    }

    private RouteModel mapDetailedRow(ResultSet rs) throws SQLException {
        RouteModel route = mapRow(rs);
        route.setDriverName(rs.getString("driver_name"));
        route.setDriverPhone(rs.getString("driver_phone"));
        route.setDriverStudentStaffId(rs.getString("driver_staff_id"));
        route.setVehiclePlateNumber(rs.getString("vehicle_plate_number"));
        route.setVehicleModel(rs.getString("vehicle_model"));
        route.setVehicleColor(rs.getString("vehicle_color"));
        return route;
    }

    // Helper: Map ResultSet row to RouteModel JavaBean
    private RouteModel mapRow(ResultSet rs) throws SQLException {
        RouteModel route = new RouteModel();
        route.setRouteId(rs.getInt("route_id"));
        route.setDriverId(rs.getInt("driver_id"));
        route.setOrigin(rs.getString("origin"));
        route.setDestination(rs.getString("destination"));
        route.setDepartureDate(rs.getDate("departure_date"));
        route.setDepartureTime(rs.getTime("departure_time"));
        route.setTotalSeats(rs.getInt("total_seats"));
        route.setAvailableSeats(rs.getInt("available_seats"));
        route.setFare(rs.getBigDecimal("fare"));
        route.setStatus(rs.getString("status"));
        route.setCreatedAt(rs.getTimestamp("created_at"));
        route.setBookedSeats(rs.getInt("booked_seats"));
        return route;
    }
}
