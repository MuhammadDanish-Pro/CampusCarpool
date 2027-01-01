/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.campuscarpool.controller;

import com.mycompany.campuscarpool.dao.UserDAO;
import com.mycompany.campuscarpool.model.UserModel;
import com.mycompany.campuscarpool.util.PasswordUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;

/**
 *
 * @author AHMAD DANISH AZHARIN BIN AHMAD JOSLI
 */
@WebServlet(name = "RegisterServlet", urlPatterns = {"/register"})
public class RegisterServlet extends HttpServlet{
    
    protected void doGet(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException{
        req.getRequestDispatcher("register.jsp").forward(req, res);
    }
    
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException{
        
        String fullName = trimOrEmpty(req.getParameter("fullName"));
        String studentStaffId = trimOrEmpty(req.getParameter("studentStaffId"));
        String email = trimOrEmpty(req.getParameter("email")).toLowerCase();
        String phoneNumber = trimOrEmpty(req.getParameter("phoneNumber"));
        String password = trimOrEmpty(req.getParameter("password"));
        String confirmPassword = trimOrEmpty(req.getParameter("confirmPassword"));
        String role = trimOrEmpty(req.getParameter("role"));

        // Preserve non-sensitive form inputs if validation fails
        req.setAttribute("fullName", fullName);
        req.setAttribute("studentStaffId", studentStaffId);
        req.setAttribute("email", email);
        req.setAttribute("phoneNumber", phoneNumber);
        req.setAttribute("role", role);
        
        //SRS UC1 - Ex2: Blank fields check
        if (fullName.isBlank() || studentStaffId.isEmpty() || email.isEmpty() || phoneNumber.isEmpty() || password.isEmpty() || role.isEmpty()){
            req.setAttribute("error", "Please fill in all required fields");
            req.getRequestDispatcher("register.jsp").forward(req, res);
            return;
        }

        // Match database VARCHAR limits to avoid SQL truncation errors
        if (fullName.length() > 100 || studentStaffId.length() > 20 || email.length() > 100 || phoneNumber.length() > 15) {
            req.setAttribute("error", "One or more fields exceed the maximum allowed length.");
            req.getRequestDispatcher("register.jsp").forward(req, res);
            return;
        }

        if (password.length() < 6) {
            req.setAttribute("error", "Password must be at least 6 characters long.");
            req.getRequestDispatcher("register.jsp").forward(req, res);
            return;
        }

        if (req.getParameter("confirmPassword") != null && !password.equals(confirmPassword)) {
            req.setAttribute("error", "Passwords do not match.");
            req.getRequestDispatcher("register.jsp").forward(req, res);
            return;
        }
        
        //Hanya email UiTM (student 10 digit atau staff) dibenarkan
        if (!email.matches("([0-9]{10}@student|[a-z0-9._%+-]+@staff)\\.uitm\\.edu\\.my")){
            req.setAttribute("error", "Please use your UiTM email (@student.uitm.edu.my or @staff.uitm.edu.my)");
            req.getRequestDispatcher("register.jsp").forward(req, res);
            return;
        }
        
        //Untuk security bagi driver dan passenger je yang boleh buat account sendiri
        if (!role.equalsIgnoreCase("driver") && !role.equalsIgnoreCase("passenger")){
            req.setAttribute("error", "Invalid role selected");
            req.getRequestDispatcher("register.jsp").forward(req, res);
            return;
        }
        String normalizedRole = role.toLowerCase();
        
        UserDAO uDAO = new UserDAO();
        try{
            //SRS UC1 - Ex1: Duplicate email check
            if (uDAO.emailExist(email)){
                req.setAttribute("error", "Email already registered");
                req.getRequestDispatcher("register.jsp").forward(req, res);
                return;
            }
            
            //Check kalau student/staff id dah ada
            if (uDAO.studentIdExist(studentStaffId)){
                req.setAttribute("error", "Student/Staff ID already registered");
                req.getRequestDispatcher("register.jsp").forward(req, res);
                return;
            }
            
            UserModel uM = new UserModel();
            uM.setFullName(fullName);
            uM.setStudentStaffId(studentStaffId);
            uM.setEmail(email);
            uM.setPhoneNumber(phoneNumber);
            uM.setPasswordHash(PasswordUtil.hashPassword(password));
            uM.setRole(normalizedRole);
            
            if (uDAO.registerUser(uM)){
                res.sendRedirect(req.getContextPath() + "/login.jsp?registered=true");
            } else {
                req.setAttribute("error", "Registration failed. Please try again.");
                req.getRequestDispatcher("register.jsp").forward(req, res);
            }
            
        } catch (SQLException e){
            e.printStackTrace();
            req.setAttribute("error", "Database error occurred. Contact administrator");
            req.getRequestDispatcher("register.jsp").forward(req, res);
        }
    }
    
    private String trimOrEmpty(String value){
        return value == null ? "" : value.trim();
    }
}
