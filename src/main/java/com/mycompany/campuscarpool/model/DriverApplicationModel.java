/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.campuscarpool.model;

/**
 *
 * @author AHMAD DANISH AZHARIN BIN AHMAD JOSLI
 */

import java.io.Serializable;
import java.sql.Timestamp;

public class DriverApplicationModel implements Serializable {

    private static final long serialVersionUID = 1L;

    private int applicationId;
    private int driverId;
    private String licenseNumber;
    private String licenseImagePath;
    private String vehiclePlateNumber;
    private String vehicleModel;
    private String vehicleColor;
    private String vehicleRegistrationImagePath;
    private String status;
    private String rejectionReason;
    private Timestamp submittedAt;
    private Integer reviewedBy;
    private Timestamp reviewedAt;

    //Joined fields from users table for display in Admin Review & Status pages
    private String driverName;
    private String driverStudentStaffId;
    private String driverEmail;
    private String driverPhone;
    private String reviewerName;

    //Zero argument constructor
    public DriverApplicationModel() {
    }

    //Setter and getter methods
    public int getApplicationId() {
        return applicationId;
    }

    public void setApplicationId(int applicationId) {
        this.applicationId = applicationId;
    }

    public int getDriverId() {
        return driverId;
    }

    public void setDriverId(int driverId) {
        this.driverId = driverId;
    }
    
    public String getLicenseNumber() {
        return licenseNumber;
    }

    public void setLicenseNumber(String licenseNumber) {
        this.licenseNumber = licenseNumber;
    }

    public String getLicenseImagePath() {
        return licenseImagePath;
    }

    public void setLicenseImagePath(String licenseImagePath) {
        this.licenseImagePath = licenseImagePath;
    }

    public String getVehiclePlateNumber() {
        return vehiclePlateNumber;
    }

    public void setVehiclePlateNumber(String vehiclePlateNumber) {
        this.vehiclePlateNumber = vehiclePlateNumber;
    }

    public String getVehicleModel() {
        return vehicleModel;
    }

    public void setVehicleModel(String vehicleModel) {
        this.vehicleModel = vehicleModel;
    }

    public String getVehicleColor() {
        return vehicleColor;
    }

    public void setVehicleColor(String vehicleColor) {
        this.vehicleColor = vehicleColor;
    }

    public String getVehicleRegistrationImagePath() {
        return vehicleRegistrationImagePath;
    }

    public void setVehicleRegistrationImagePath(String vehicleRegistrationImagePath) {
        this.vehicleRegistrationImagePath = vehicleRegistrationImagePath;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getRejectionReason() {
        return rejectionReason;
    }

    public void setRejectionReason(String rejectionReason) {
        this.rejectionReason = rejectionReason;
    }

    public Timestamp getSubmittedAt() {
        return submittedAt;
    }

    public void setSubmittedAt(Timestamp submittedAt) {
        this.submittedAt = submittedAt;
    }

    public Integer getReviewedBy() {
        return reviewedBy;
    }

    public void setReviewedBy(Integer reviewedBy) {
        this.reviewedBy = reviewedBy;
    }

    public Timestamp getReviewedAt() {
        return reviewedAt;
    }

    public void setReviewedAt(Timestamp reviewedAt) {
        this.reviewedAt = reviewedAt;
    }

    public String getDriverName() {
        return driverName;
    }

    public void setDriverName(String driverName) {
        this.driverName = driverName;
    }

    public String getDriverStudentStaffId() {
        return driverStudentStaffId;
    }

    public void setDriverStudentStaffId(String driverStudentStaffId) {
        this.driverStudentStaffId = driverStudentStaffId;
    }

    public String getDriverEmail() {
        return driverEmail;
    }

    public void setDriverEmail(String driverEmail) {
        this.driverEmail = driverEmail;
    }

    public String getDriverPhone() {
        return driverPhone;
    }

    public void setDriverPhone(String driverPhone) {
        this.driverPhone = driverPhone;
    }

    public String getReviewerName() {
        return reviewerName;
    }

    public void setReviewerName(String reviewerName) {
        this.reviewerName = reviewerName;
    }
}
