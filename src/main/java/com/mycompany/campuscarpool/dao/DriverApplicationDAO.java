/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.campuscarpool.dao;

/**
 *
 * @author AHMAD DANISH AZHARIN BIN AHMAD JOSLI
 */

import com.mycompany.campuscarpool.model.DriverApplicationModel;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class DriverApplicationDAO {

    //UC3 (Ex3): Check if driver already has a Pending or Approved application
    public boolean hasActiveApplication(int driverId) throws SQLException {
        String sql = "SELECT COUNT(*) FROM driver_applications WHERE driver_id = ? AND status IN ('Pending', 'Approved')";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, driverId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() && rs.getInt(1) > 0;
            }
        }
    }

    //Helper for Increment 3 (UC5): Verify if driver has an Approved application
    public boolean isDriverApproved(int driverId) throws SQLException {
        String sql = "SELECT COUNT(*) FROM driver_applications WHERE driver_id = ? AND status = 'Approved'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, driverId);
            try (ResultSet rs = ps.executeQuery()) {
                return rs.next() && rs.getInt(1) > 0;
            }
        }
    }

    //UC3: Atomically check for an active application and insert a new 'Pending' application
    //Returns false if driver already has a Pending or Approved application
    public boolean submitApplicationIfNoActive(DriverApplicationModel app) throws SQLException {
        String lockDriverSql = "SELECT user_id FROM users WHERE user_id = ? FOR UPDATE";
        String checkActiveSql = "SELECT COUNT(*) FROM driver_applications WHERE driver_id = ? AND status IN ('Pending', 'Approved')";
        String insertSql = "INSERT INTO driver_applications (driver_id, license_number, license_image_path, vehicle_plate_number, vehicle_model, vehicle_color, vehicle_registration_image_path, status) VALUES (?, ?, ?, ?, ?, ?, ?, 'Pending')";

        try (Connection conn = DBConnection.getConnection()) {
            conn.setAutoCommit(false);
            try {
                try (PreparedStatement psLock = conn.prepareStatement(lockDriverSql)) {
                    psLock.setInt(1, app.getDriverId());
                    try (ResultSet rs = psLock.executeQuery()) {
                        if (!rs.next()) {
                            conn.rollback();
                            return false;
                        }
                    }
                }

                try (PreparedStatement psCheck = conn.prepareStatement(checkActiveSql)) {
                    psCheck.setInt(1, app.getDriverId());
                    try (ResultSet rs = psCheck.executeQuery()) {
                        if (rs.next() && rs.getInt(1) > 0) {
                            conn.rollback();
                            return false;
                        }
                    }
                }

                int inserted;
                try (PreparedStatement psInsert = conn.prepareStatement(insertSql)) {
                    psInsert.setInt(1, app.getDriverId());
                    psInsert.setString(2, app.getLicenseNumber());
                    psInsert.setString(3, app.getLicenseImagePath());
                    psInsert.setString(4, app.getVehiclePlateNumber());
                    psInsert.setString(5, app.getVehicleModel());
                    psInsert.setString(6, app.getVehicleColor());
                    psInsert.setString(7, app.getVehicleRegistrationImagePath());
                    inserted = psInsert.executeUpdate();
                }

                conn.commit();
                return inserted > 0;
            } catch (SQLException e) {
                conn.rollback();
                throw e;
            } finally {
                conn.setAutoCommit(true);
            }
        }
    }

    //UC3: Insert new driver verification application with status 'Pending'
    public boolean submitApplication(DriverApplicationModel app) throws SQLException {
        String sql = "INSERT INTO driver_applications (driver_id, license_number, license_image_path, vehicle_plate_number, vehicle_model, vehicle_color, vehicle_registration_image_path, status) VALUES (?, ?, ?, ?, ?, ?, ?, 'Pending')";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, app.getDriverId());
            ps.setString(2, app.getLicenseNumber());
            ps.setString(3, app.getLicenseImagePath());
            ps.setString(4, app.getVehiclePlateNumber());
            ps.setString(5, app.getVehicleModel());
            ps.setString(6, app.getVehicleColor());
            ps.setString(7, app.getVehicleRegistrationImagePath());
            return ps.executeUpdate() > 0;
        }
    }

    //UC4: Get the latest application submitted by a specific driver
    public DriverApplicationModel getLatestByDriver(int driverId) throws SQLException {
        String sql = "SELECT da.*, u.full_name AS driver_name, u.student_staff_id, u.email AS driver_email, u.phone_number AS driver_phone, rev.full_name AS reviewer_name "
                   + "FROM driver_applications da "
                   + "INNER JOIN users u ON da.driver_id = u.user_id "
                   + "LEFT JOIN users rev ON da.reviewed_by = rev.user_id "
                   + "WHERE da.driver_id = ? "
                   + "ORDER BY da.submitted_at DESC, da.application_id DESC LIMIT 1";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, driverId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapRow(rs);
                }
            }
        }
        return null;
    }

    //UC14: Get all pending driver applications for Security Admin
    public List<DriverApplicationModel> findPendingApplications() throws SQLException {
        List<DriverApplicationModel> list = new ArrayList<>();
        String sql = "SELECT da.*, u.full_name AS driver_name, u.student_staff_id, u.email AS driver_email, u.phone_number AS driver_phone, rev.full_name AS reviewer_name "
                   + "FROM driver_applications da "
                   + "INNER JOIN users u ON da.driver_id = u.user_id "
                   + "LEFT JOIN users rev ON da.reviewed_by = rev.user_id "
                   + "WHERE da.status = 'Pending' "
                   + "ORDER BY da.submitted_at ASC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                list.add(mapRow(rs));
            }
        }
        return list;
    }

    //UC14 and UC13: Get full details of a single application by ID
    public DriverApplicationModel findById(int applicationId) throws SQLException {
        String sql = "SELECT da.*, u.full_name AS driver_name, u.student_staff_id, u.email AS driver_email, u.phone_number AS driver_phone, rev.full_name AS reviewer_name "
                   + "FROM driver_applications da "
                   + "INNER JOIN users u ON da.driver_id = u.user_id "
                   + "LEFT JOIN users rev ON da.reviewed_by = rev.user_id "
                   + "WHERE da.application_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, applicationId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapRow(rs);
                }
            }
        }
        return null;
    }

    //UC13: Atomically approve a Pending application (returns false if already processed)
    public boolean approveApplication(int applicationId, int adminId) throws SQLException {
        String sql = "UPDATE driver_applications SET status = 'Approved', rejection_reason = NULL, reviewed_by = ?, reviewed_at = NOW() WHERE application_id = ? AND status = 'Pending'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, adminId);
            ps.setInt(2, applicationId);
            return ps.executeUpdate() > 0;
        }
    }

    //UC13: Atomically reject a Pending application with a reason (returns false if already processed)
    public boolean rejectApplication(int applicationId, int adminId, String rejectionReason) throws SQLException {
        String sql = "UPDATE driver_applications SET status = 'Rejected', rejection_reason = ?, reviewed_by = ?, reviewed_at = NOW() WHERE application_id = ? AND status = 'Pending'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, rejectionReason);
            ps.setInt(2, adminId);
            ps.setInt(3, applicationId);
            return ps.executeUpdate() > 0;
        }
    }

    //Helper: Map ResultSet row to DriverApplicationModel bean
    private DriverApplicationModel mapRow(ResultSet rs) throws SQLException {
        DriverApplicationModel app = new DriverApplicationModel();
        app.setApplicationId(rs.getInt("application_id"));
        app.setDriverId(rs.getInt("driver_id"));
        app.setLicenseNumber(rs.getString("license_number"));
        app.setLicenseImagePath(rs.getString("license_image_path"));
        app.setVehiclePlateNumber(rs.getString("vehicle_plate_number"));
        app.setVehicleModel(rs.getString("vehicle_model"));
        app.setVehicleColor(rs.getString("vehicle_color"));
        app.setVehicleRegistrationImagePath(rs.getString("vehicle_registration_image_path"));
        app.setStatus(rs.getString("status"));
        app.setRejectionReason(rs.getString("rejection_reason"));
        app.setSubmittedAt(rs.getTimestamp("submitted_at"));

        int revId = rs.getInt("reviewed_by");
        app.setReviewedBy(rs.wasNull() ? null : revId);
        app.setReviewedAt(rs.getTimestamp("reviewed_at"));

        app.setDriverName(rs.getString("driver_name"));
        app.setDriverStudentStaffId(rs.getString("student_staff_id"));
        app.setDriverEmail(rs.getString("driver_email"));
        app.setDriverPhone(rs.getString("driver_phone"));
        app.setReviewerName(rs.getString("reviewer_name"));
        return app;
    }
}
