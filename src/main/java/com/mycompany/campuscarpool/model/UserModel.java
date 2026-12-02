/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.campuscarpool.model;

import java.io.Serializable;
import java.sql.Timestamp;

/**
 *
 * @author AHMAD DANISH AZHARIN BIN AHMAD JOSLI
 */
public class UserModel implements Serializable{
    private int userId;
    private String fullName, studentStaffId, email, phoneNumber, passwordHash, role;
    private Timestamp createdAt;
    
    //Zero argument constructor
    public UserModel(){
        
    }
    
    //Normal contructor
    public UserModel(int UserId, String fullName, String studentStaffId, String email, String phoneNumber, String passwordHash, String role, Timestamp creaatedAt){
        this.userId = userId;
        this.fullName = fullName;
        this.studentStaffId = studentStaffId;
        this.email = email;
        this.phoneNumber = phoneNumber;
        this.passwordHash = passwordHash;
        this.role = role;
        this.createdAt = createdAt;
    }
    
    //Setter and getter methods

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public String getFullName() {
        return fullName;
    }

    public void setFullName(String fullName) {
        this.fullName = fullName;
    }

    public String getStudentStaffId() {
        return studentStaffId;
    }

    public void setStudentStaffId(String studentStaffId) {
        this.studentStaffId = studentStaffId;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPhoneNumber() {
        return phoneNumber;
    }

    public void setPhoneNumber(String phoneNumber) {
        this.phoneNumber = phoneNumber;
    }

    public String getPasswordHash() {
        return passwordHash;
    }

    public void setPasswordHash(String passwordHash) {
        this.passwordHash = passwordHash;
    }

    public String getRole() {
        return role;
    }

    public void setRole(String role) {
        this.role = role;
    }

    public Timestamp getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }
}