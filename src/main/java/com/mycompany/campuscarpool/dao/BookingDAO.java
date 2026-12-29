/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.campuscarpool.dao;

/**
 *
 * @author LOQ
 */

import com.mycompany.campuscarpool.model.BookingModel;
import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Time;
import java.time.LocalDateTime;
import java.time.ZoneId;
import java.util.ArrayList;
import java.util.List;

public class BookingDAO {

    private static final int CANCELLATION_CUTOFF_HOURS = 1;

    // Helper: Check if passenger already holds an active Confirmed booking for a route
    public boolean hasConfirmedBooking(int routeId, int passengerId) throws SQLException {
        String sql = "SELECT COUNT(*) FROM bookings WHERE route_id = ? AND passenger_id = ? AND status = 'Confirmed'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, routeId);
            ps.setInt(2, passengerId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() && rs.getInt(1) > 0;
            }
        }
    }

    // UC11: Atomically book 1 seat on a route inside an ACID transaction
    // Returns: "OK", "NOT_FOUND", "NO_SEATS", "ALREADY_BOOKED", "SELF_BOOKING", or "TRIP_DEPARTED"
    public String bookRoute(int routeId, int passengerId) throws SQLException {
        String lockRouteSql = "SELECT driver_id, available_seats, departure_date, departure_time, status FROM routes WHERE route_id = ? FOR UPDATE";
        String checkExistingSql = "SELECT COUNT(*) FROM bookings WHERE route_id = ? AND passenger_id = ? AND status = 'Confirmed'";
        String insertBookingSql = "INSERT INTO bookings (route_id, passenger_id, status) VALUES (?, ?, 'Confirmed')";
        String decrementSeatsSql = "UPDATE routes SET available_seats = available_seats - 1 WHERE route_id = ? AND available_seats > 0";

        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false);
            try {
                int driverId;
                int availableSeats;
                Date departureDate;
                Time departureTime;
                String status;

                // 1. Lock route row to guarantee accurate seat count under concurrent bookings
                try (PreparedStatement psLock = conn.prepareStatement(lockRouteSql)) {
                    psLock.setInt(1, routeId);
                    try (ResultSet rs = psLock.executeQuery()) {
                        if (!rs.next()) {
                            conn.rollback();
                            return "NOT_FOUND";
                        }
                        driverId = rs.getInt("driver_id");
                        availableSeats = rs.getInt("available_seats");
                        departureDate = rs.getDate("departure_date");
                        departureTime = rs.getTime("departure_time");
                        status = rs.getString("status");
                    }
                }

                if (!"Active".equalsIgnoreCase(status)) {
                    conn.rollback();
                    return "NOT_FOUND";
                }

                if (driverId == passengerId) {
                    conn.rollback();
                    return "SELF_BOOKING";
                }

                // Prevent booking trips that have already departed
                LocalDateTime departure = LocalDateTime.of(departureDate.toLocalDate(), departureTime.toLocalTime());
                if (!LocalDateTime.now(ZoneId.of("Asia/Kuala_Lumpur")).isBefore(departure)) {
                    conn.rollback();
                    return "TRIP_DEPARTED";
                }

                // 2. UC11 Ex2: Check duplicate confirmed booking
                try (PreparedStatement psDup = conn.prepareStatement(checkExistingSql)) {
                    psDup.setInt(1, routeId);
                    psDup.setInt(2, passengerId);
                    try (ResultSet rs = psDup.executeQuery()) {
                        if (rs.next() && rs.getInt(1) > 0) {
                            conn.rollback();
                            return "ALREADY_BOOKED";
                        }
                    }
                }

                // 3. UC11 Ex1: Check seat availability
                if (availableSeats <= 0) {
                    conn.rollback();
                    return "NO_SEATS";
                }

                // 4. Insert confirmed booking and decrement available seats atomically
                try (PreparedStatement psInsert = conn.prepareStatement(insertBookingSql)) {
                    psInsert.setInt(1, routeId);
                    psInsert.setInt(2, passengerId);
                    psInsert.executeUpdate();
                }

                try (PreparedStatement psDec = conn.prepareStatement(decrementSeatsSql)) {
                    psDec.setInt(1, routeId);
                    int updated = psDec.executeUpdate();
                    if (updated == 0) {
                        conn.rollback();
                        return "NO_SEATS";
                    }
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

    // UC12: Atomically cancel a booking before the 1-hour cutoff and restore 1 available seat
    // Returns: "OK", "NOT_FOUND", "ALREADY_CANCELLED", or "CUTOFF_PASSED"
    public String cancelBooking(int bookingId, int passengerId) throws SQLException {
        String lockSql = "SELECT b.booking_id, b.route_id, b.status AS booking_status, "
                       + "r.departure_date, r.departure_time "
                       + "FROM bookings b "
                       + "INNER JOIN routes r ON b.route_id = r.route_id "
                       + "WHERE b.booking_id = ? AND b.passenger_id = ? FOR UPDATE";
        String cancelSql = "UPDATE bookings SET status = 'Cancelled', cancelled_at = NOW() "
                         + "WHERE booking_id = ? AND passenger_id = ? AND status = 'Confirmed'";
        String restoreSeatSql = "UPDATE routes SET available_seats = LEAST(total_seats, available_seats + 1) "
                              + "WHERE route_id = ?";

        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false);
            try {
                int routeId;
                String bookingStatus;
                Date departureDate;
                Time departureTime;

                // 1. Lock booking + route rows
                try (PreparedStatement psLock = conn.prepareStatement(lockSql)) {
                    psLock.setInt(1, bookingId);
                    psLock.setInt(2, passengerId);
                    try (ResultSet rs = psLock.executeQuery()) {
                        if (!rs.next()) {
                            conn.rollback();
                            return "NOT_FOUND";
                        }
                        routeId = rs.getInt("route_id");
                        bookingStatus = rs.getString("booking_status");
                        departureDate = rs.getDate("departure_date");
                        departureTime = rs.getTime("departure_time");
                    }
                }

                if (!"Confirmed".equalsIgnoreCase(bookingStatus)) {
                    conn.rollback();
                    return "ALREADY_CANCELLED";
                }

                // 2. UC12 Ex1: Enforce 1-hour before departure cutoff
                LocalDateTime departure = LocalDateTime.of(departureDate.toLocalDate(), departureTime.toLocalTime());
                LocalDateTime cutoff = departure.minusHours(CANCELLATION_CUTOFF_HOURS);
                if (!LocalDateTime.now(ZoneId.of("Asia/Kuala_Lumpur")).isBefore(cutoff)) {
                    conn.rollback();
                    return "CUTOFF_PASSED";
                }

                // 3. Update booking status and restore available seat atomically
                try (PreparedStatement psCancel = conn.prepareStatement(cancelSql)) {
                    psCancel.setInt(1, bookingId);
                    psCancel.setInt(2, passengerId);
                    psCancel.executeUpdate();
                }

                try (PreparedStatement psRestore = conn.prepareStatement(restoreSeatSql)) {
                    psRestore.setInt(1, routeId);
                    psRestore.executeUpdate();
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

    // Retrieve all bookings (Confirmed and Cancelled) for a passenger, newest trip first
    public List<BookingModel> findByPassenger(int passengerId) throws SQLException {
        List<BookingModel> list = new ArrayList<>();
        String sql = "SELECT b.booking_id, b.route_id, b.passenger_id, b.status, b.booked_at, b.cancelled_at, "
                   + "r.origin, r.destination, r.departure_date, r.departure_time, r.fare, "
                   + "r.available_seats, r.total_seats, r.status AS route_status, "
                   + "u.full_name AS driver_name, u.phone_number AS driver_phone, "
                   + "da.vehicle_plate_number, da.vehicle_model "
                   + "FROM bookings b "
                   + "INNER JOIN routes r ON b.route_id = r.route_id "
                   + "INNER JOIN users u ON r.driver_id = u.user_id "
                   + "LEFT JOIN driver_applications da ON da.application_id = ("
                   + "    SELECT da2.application_id FROM driver_applications da2 "
                   + "    WHERE da2.driver_id = r.driver_id AND da2.status = 'Approved' "
                   + "    ORDER BY da2.reviewed_at DESC, da2.application_id DESC LIMIT 1"
                   + ") "
                   + "WHERE b.passenger_id = ? "
                   + "ORDER BY FIELD(b.status, 'Confirmed', 'Cancelled'), r.departure_date DESC, r.departure_time ASC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, passengerId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    BookingModel bm = new BookingModel();
                    bm.setBookingId(rs.getInt("booking_id"));
                    bm.setRouteId(rs.getInt("route_id"));
                    bm.setPassengerId(rs.getInt("passenger_id"));
                    bm.setStatus(rs.getString("status"));
                    bm.setBookedAt(rs.getTimestamp("booked_at"));
                    bm.setCancelledAt(rs.getTimestamp("cancelled_at"));
                    bm.setOrigin(rs.getString("origin"));
                    bm.setDestination(rs.getString("destination"));
                    bm.setDepartureDate(rs.getDate("departure_date"));
                    bm.setDepartureTime(rs.getTime("departure_time"));
                    bm.setFare(rs.getBigDecimal("fare"));
                    bm.setAvailableSeats(rs.getInt("available_seats"));
                    bm.setTotalSeats(rs.getInt("total_seats"));
                    bm.setRouteStatus(rs.getString("route_status"));
                    bm.setDriverName(rs.getString("driver_name"));
                    bm.setDriverPhone(rs.getString("driver_phone"));
                    bm.setVehiclePlateNumber(rs.getString("vehicle_plate_number"));
                    bm.setVehicleModel(rs.getString("vehicle_model"));
                    list.add(bm);
                }
            }
        }
        return list;
    }

    // Retrieve all passenger bookings (Confirmed and Cancelled) on routes published by a specific driver
    public List<BookingModel> findByDriver(int driverId) throws SQLException {
        List<BookingModel> list = new ArrayList<>();
        String sql = "SELECT b.booking_id, b.route_id, b.passenger_id, b.status, b.booked_at, b.cancelled_at, "
                   + "r.origin, r.destination, r.departure_date, r.departure_time, r.fare, "
                   + "r.available_seats, r.total_seats, r.status AS route_status, "
                   + "p.full_name AS passenger_name, p.phone_number AS passenger_phone, p.student_staff_id AS passenger_staff_id "
                   + "FROM bookings b "
                   + "INNER JOIN routes r ON b.route_id = r.route_id "
                   + "INNER JOIN users p ON b.passenger_id = p.user_id "
                   + "WHERE r.driver_id = ? AND r.status != 'Deleted' "
                   + "ORDER BY FIELD(b.status, 'Confirmed', 'Cancelled'), r.departure_date DESC, r.departure_time ASC, b.booked_at DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, driverId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    BookingModel bm = new BookingModel();
                    bm.setBookingId(rs.getInt("booking_id"));
                    bm.setRouteId(rs.getInt("route_id"));
                    bm.setPassengerId(rs.getInt("passenger_id"));
                    bm.setStatus(rs.getString("status"));
                    bm.setBookedAt(rs.getTimestamp("booked_at"));
                    bm.setCancelledAt(rs.getTimestamp("cancelled_at"));
                    bm.setOrigin(rs.getString("origin"));
                    bm.setDestination(rs.getString("destination"));
                    bm.setDepartureDate(rs.getDate("departure_date"));
                    bm.setDepartureTime(rs.getTime("departure_time"));
                    bm.setFare(rs.getBigDecimal("fare"));
                    bm.setAvailableSeats(rs.getInt("available_seats"));
                    bm.setTotalSeats(rs.getInt("total_seats"));
                    bm.setRouteStatus(rs.getString("route_status"));
                    bm.setPassengerName(rs.getString("passenger_name"));
                    bm.setPassengerPhone(rs.getString("passenger_phone"));
                    bm.setPassengerStudentStaffId(rs.getString("passenger_staff_id"));
                    list.add(bm);
                }
            }
        }
        return list;
    }
}
