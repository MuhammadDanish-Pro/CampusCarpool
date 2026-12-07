/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.campuscarpool.dao;

import com.mycompany.campuscarpool.model.UserModel;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

/**
 *
 * @author AHMAD DANISH AZHARIN BIN AHMAD JOSLI
 */
public class UserDAO {
    
    //Function untuk check email dah exist ke belum
    public boolean emailExist(String email) throws SQLException{
        String sql = "SELECT email FROM users WHERE email = ?";
        try (Connection conn = DBConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)){
            ps.setString(1, email);
            try (ResultSet rs = ps.executeQuery()){
                return rs.next();
            }
        }
    }
    
    //Function untuk check student/staff ID dah exist ke belum
    public boolean studentIdExist(String studentStaffId) throws SQLException{
        String sql = "SELECT student_staff_id FROM users WHERE student_staff_id = ?";
        try (Connection conn = DBConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)){
            ps.setString(1, studentStaffId);
            try (ResultSet rs = ps.executeQuery()){
                return rs.next();
            }
        }
    }
    
    //Function untuk register user baru
    public boolean registerUser(UserModel user) throws SQLException{
        String sql = "INSERT INTO `users` (`full_name`, `student_staff_id`, `email`, `phone_number`, `password_hash`, `role`) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)){
            ps.setString(1, user.getFullName());
            ps.setString(2, user.getStudentStaffId());
            ps.setString(3, user.getEmail());
            ps.setString(4, user.getPhoneNumber());
            ps.setString(5, user.getPasswordHash());
            ps.setString(6, user.getRole());
            return ps.executeUpdate() > 0;
        }
    }
    
    //Function guna untuk login yang akan check email dengan value hash password sama ke tak
    public UserModel authenticate(String email, String passwordHash) throws SQLException{
        String sql = "SELECT * FROM users WHERE email = ? AND password_hash = ?";
        try (Connection conn = DBConnection.getConnection(); PreparedStatement ps = conn.prepareStatement(sql)){
            ps.setString(1, email);
            ps.setString(2, passwordHash);
            try (ResultSet rs = ps.executeQuery()){
                if (rs.next()){
                    UserModel user = new UserModel();
                    user.setUserId(rs.getInt("user_id"));
                    user.setFullName(rs.getString("full_name"));
                    user.setStudentStaffId(rs.getString("student_staff_id"));
                    user.setEmail(rs.getString("email"));
                    user.setPhoneNumber(rs.getString("phone_number"));
                    user.setRole(rs.getString("role"));
                    user.setCreatedAt(rs.getTimestamp("created_at"));
                    return user;
                }
            }
        }
        return null;
    }
}
