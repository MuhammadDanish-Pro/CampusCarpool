/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.campuscarpool.model;

/**
 *
 * @author LOQ
 */

import java.io.Serializable;
import java.math.BigDecimal;
import java.sql.Date;
import java.sql.Time;
import java.sql.Timestamp;
import java.time.LocalDateTime;
import java.time.ZoneId;
import java.time.format.DateTimeFormatter;

public class RouteModel implements Serializable {

    private static final long serialVersionUID = 1L;

    private int routeId;
    private int driverId;
    private String origin;
    private String destination;
    private Date departureDate;
    private Time departureTime;
    private int totalSeats;
    private int availableSeats;
    private BigDecimal fare;
    private String status;
    private Timestamp createdAt;

    // Derived / joined display helpers
    private int bookedSeats;
    private String driverName;
    private String driverPhone;
    private String driverStudentStaffId;
    private String vehiclePlateNumber;
    private String vehicleModel;
    private String vehicleColor;

    // Zero-argument constructor (JavaBean requirement)
    public RouteModel() {
    }

    // Normal constructor
    public RouteModel(int routeId, int driverId, String origin, String destination,
                      Date departureDate, Time departureTime, int totalSeats,
                      int availableSeats, BigDecimal fare, String status, Timestamp createdAt) {
        this.routeId = routeId;
        this.driverId = driverId;
        this.origin = origin;
        this.destination = destination;
        this.departureDate = departureDate;
        this.departureTime = departureTime;
        this.totalSeats = totalSeats;
        this.availableSeats = availableSeats;
        this.fare = fare;
        this.status = status;
        this.createdAt = createdAt;
    }

    public int getRouteId() { return routeId; }
    public void setRouteId(int routeId) { this.routeId = routeId; }

    public int getDriverId() { return driverId; }
    public void setDriverId(int driverId) { this.driverId = driverId; }

    public String getOrigin() { return origin; }
    public void setOrigin(String origin) { this.origin = origin; }

    public String getDestination() { return destination; }
    public void setDestination(String destination) { this.destination = destination; }

    public Date getDepartureDate() { return departureDate; }
    public void setDepartureDate(Date departureDate) { this.departureDate = departureDate; }

    public Time getDepartureTime() { return departureTime; }
    public void setDepartureTime(Time departureTime) { this.departureTime = departureTime; }

    public int getTotalSeats() { return totalSeats; }
    public void setTotalSeats(int totalSeats) { this.totalSeats = totalSeats; }

    public int getAvailableSeats() { return availableSeats; }
    public void setAvailableSeats(int availableSeats) { this.availableSeats = availableSeats; }

    public BigDecimal getFare() { return fare; }
    public void setFare(BigDecimal fare) { this.fare = fare; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public Timestamp getCreatedAt() { return createdAt; }
    public void setCreatedAt(Timestamp createdAt) { this.createdAt = createdAt; }

    public int getBookedSeats() { return bookedSeats; }
    public void setBookedSeats(int bookedSeats) { this.bookedSeats = bookedSeats; }

    public String getDriverName() { return driverName; }
    public void setDriverName(String driverName) { this.driverName = driverName; }

    public String getDriverPhone() { return driverPhone; }
    public void setDriverPhone(String driverPhone) { this.driverPhone = driverPhone; }

    public String getDriverStudentStaffId() { return driverStudentStaffId; }
    public void setDriverStudentStaffId(String driverStudentStaffId) { this.driverStudentStaffId = driverStudentStaffId; }

    public String getVehiclePlateNumber() { return vehiclePlateNumber; }
    public void setVehiclePlateNumber(String vehiclePlateNumber) { this.vehiclePlateNumber = vehiclePlateNumber; }

    public String getVehicleModel() { return vehicleModel; }
    public void setVehicleModel(String vehicleModel) { this.vehicleModel = vehicleModel; }

    public String getVehicleColor() { return vehicleColor; }
    public void setVehicleColor(String vehicleColor) { this.vehicleColor = vehicleColor; }

    public String getFormattedTimeInput() {
        if (departureTime == null) return "";
        return departureTime.toLocalTime().format(DateTimeFormatter.ofPattern("HH:mm"));
    }

    public String getFormattedTimeDisplay() {
        if (departureTime == null) return "";
        return departureTime.toLocalTime().format(DateTimeFormatter.ofPattern("hh:mm a"));
    }

    public boolean isDeparted() {
        if (departureDate == null || departureTime == null) return false;
        LocalDateTime departure = LocalDateTime.of(departureDate.toLocalDate(), departureTime.toLocalTime());
        return !LocalDateTime.now(ZoneId.of("Asia/Kuala_Lumpur")).isBefore(departure);
    }
}