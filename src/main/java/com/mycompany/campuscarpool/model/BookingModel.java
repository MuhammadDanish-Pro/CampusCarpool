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

public class BookingModel implements Serializable {

    private static final long serialVersionUID = 1L;

    private int bookingId;
    private int routeId;
    private int passengerId;
    private String status;
    private Timestamp bookedAt;
    private Timestamp cancelledAt;

    // Joined Route & Driver fields for My Bookings view
    private String origin;
    private String destination;
    private Date departureDate;
    private Time departureTime;
    private BigDecimal fare;
    private int availableSeats;
    private int totalSeats;
    private String routeStatus;
    private String driverName;
    private String driverPhone;
    private String vehiclePlateNumber;
    private String vehicleModel;

    // Joined Passenger fields for Driver Dashboard view
    private String passengerName;
    private String passengerPhone;
    private String passengerStudentStaffId;

    public BookingModel() {
    }

    public BookingModel(int bookingId, int routeId, int passengerId, String status, Timestamp bookedAt, Timestamp cancelledAt) {
        this.bookingId = bookingId;
        this.routeId = routeId;
        this.passengerId = passengerId;
        this.status = status;
        this.bookedAt = bookedAt;
        this.cancelledAt = cancelledAt;
    }

    public int getBookingId() { return bookingId; }
    public void setBookingId(int bookingId) { this.bookingId = bookingId; }

    public int getRouteId() { return routeId; }
    public void setRouteId(int routeId) { this.routeId = routeId; }

    public int getPassengerId() { return passengerId; }
    public void setPassengerId(int passengerId) { this.passengerId = passengerId; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public Timestamp getBookedAt() { return bookedAt; }
    public void setBookedAt(Timestamp bookedAt) { this.bookedAt = bookedAt; }

    public Timestamp getCancelledAt() { return cancelledAt; }
    public void setCancelledAt(Timestamp cancelledAt) { this.cancelledAt = cancelledAt; }

    public String getOrigin() { return origin; }
    public void setOrigin(String origin) { this.origin = origin; }

    public String getDestination() { return destination; }
    public void setDestination(String destination) { this.destination = destination; }

    public Date getDepartureDate() { return departureDate; }
    public void setDepartureDate(Date departureDate) { this.departureDate = departureDate; }

    public Time getDepartureTime() { return departureTime; }
    public void setDepartureTime(Time departureTime) { this.departureTime = departureTime; }

    public BigDecimal getFare() { return fare; }
    public void setFare(BigDecimal fare) { this.fare = fare; }

    public int getAvailableSeats() { return availableSeats; }
    public void setAvailableSeats(int availableSeats) { this.availableSeats = availableSeats; }

    public int getTotalSeats() { return totalSeats; }
    public void setTotalSeats(int totalSeats) { this.totalSeats = totalSeats; }

    public String getRouteStatus() { return routeStatus; }
    public void setRouteStatus(String routeStatus) { this.routeStatus = routeStatus; }

    public String getDriverName() { return driverName; }
    public void setDriverName(String driverName) { this.driverName = driverName; }

    public String getDriverPhone() { return driverPhone; }
    public void setDriverPhone(String driverPhone) { this.driverPhone = driverPhone; }

    public String getVehiclePlateNumber() { return vehiclePlateNumber; }
    public void setVehiclePlateNumber(String vehiclePlateNumber) { this.vehiclePlateNumber = vehiclePlateNumber; }

    public String getVehicleModel() { return vehicleModel; }
    public void setVehicleModel(String vehicleModel) { this.vehicleModel = vehicleModel; }

    public String getPassengerName() { return passengerName; }
    public void setPassengerName(String passengerName) { this.passengerName = passengerName; }

    public String getPassengerPhone() { return passengerPhone; }
    public void setPassengerPhone(String passengerPhone) { this.passengerPhone = passengerPhone; }

    public String getPassengerStudentStaffId() { return passengerStudentStaffId; }
    public void setPassengerStudentStaffId(String passengerStudentStaffId) { this.passengerStudentStaffId = passengerStudentStaffId; }

    public String getFormattedTimeDisplay() {
        if (departureTime == null) return "";
        return departureTime.toLocalTime().format(DateTimeFormatter.ofPattern("hh:mm a"));
    }

    // Professional 1-hour before departure cutoff check for UI button state
    public boolean isCancellable() {
        if (!"Confirmed".equalsIgnoreCase(status) || departureDate == null || departureTime == null) {
            return false;
        }
        LocalDateTime departure = LocalDateTime.of(departureDate.toLocalDate(), departureTime.toLocalTime());
        LocalDateTime cutoff = departure.minusHours(1);
        return LocalDateTime.now(ZoneId.of("Asia/Kuala_Lumpur")).isBefore(cutoff);
    }

    public boolean isCompletedTrip() {
        if (!"Confirmed".equalsIgnoreCase(status) || departureDate == null || departureTime == null) {
            return false;
        }
        LocalDateTime departure = LocalDateTime.of(departureDate.toLocalDate(), departureTime.toLocalTime());
        return !LocalDateTime.now(ZoneId.of("Asia/Kuala_Lumpur")).isBefore(departure);
    }
}