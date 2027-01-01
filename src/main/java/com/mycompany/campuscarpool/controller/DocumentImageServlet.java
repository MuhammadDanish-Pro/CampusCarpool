/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.campuscarpool.controller;

/**
 *
 * @author AHMAD DANISH AZHARIN BIN AHMAD JOSLI
 */

import com.mycompany.campuscarpool.dao.DriverApplicationDAO;
import com.mycompany.campuscarpool.model.DriverApplicationModel;
import com.mycompany.campuscarpool.model.UserModel;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.sql.SQLException;

@WebServlet("/document-image")
public class DocumentImageServlet extends HttpServlet {

    public static final String UPLOAD_BASE_DIR = "C:/carpool_uploads";
    private final DriverApplicationDAO dao = new DriverApplicationDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        UserModel currentUser = (session != null) ? (UserModel) session.getAttribute("user") : null;
        if (currentUser == null) {
            response.sendError(HttpServletResponse.SC_UNAUTHORIZED, "Login required.");
            return;
        }

        String appIdParam = request.getParameter("appId");
        String type = request.getParameter("type"); // "license" or "vehicle"
        if (appIdParam == null || type == null) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Missing parameters.");
            return;
        }

        int appId;
        try {
            appId = Integer.parseInt(appIdParam);
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid application ID.");
            return;
        }

        try {
            DriverApplicationModel app = dao.findById(appId);
            if (app == null) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Application not found.");
                return;
            }

            // RBAC: Only Security Admin or the owning Driver can view documents
            String role = currentUser.getRole();
            boolean isAdmin = "security_admin".equalsIgnoreCase(role) || "Security Admin".equalsIgnoreCase(role);
            boolean isOwner = "driver".equalsIgnoreCase(role) && app.getDriverId() == currentUser.getUserId();

            if (!isAdmin && !isOwner) {
                response.sendError(HttpServletResponse.SC_FORBIDDEN, "Access Denied.");
                return;
            }

            String relativePath;
            if ("license".equalsIgnoreCase(type)) {
                relativePath = app.getLicenseImagePath();
            } else if ("vehicle".equalsIgnoreCase(type)) {
                relativePath = app.getVehicleRegistrationImagePath();
            } else {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid document type.");
                return;
            }

            if (relativePath == null || relativePath.isBlank()) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Document path missing.");
                return;
            }

            // Path traversal protection
            Path baseDir = Paths.get(UPLOAD_BASE_DIR).toAbsolutePath().normalize();
            Path filePath = baseDir.resolve(relativePath).normalize();
            if (!filePath.startsWith(baseDir) || !Files.exists(filePath) || !Files.isRegularFile(filePath)) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Document file not found on server.");
                return;
            }

            String mimeType = getServletContext().getMimeType(filePath.getFileName().toString());
            if (mimeType == null) {
                mimeType = "application/octet-stream";
            }

            response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
            response.setHeader("Pragma", "no-cache");
            response.setDateHeader("Expires", 0);
            response.setContentType(mimeType);
            response.setContentLengthLong(Files.size(filePath));
            response.setHeader("Content-Disposition", "inline; filename=\"" + filePath.getFileName().toString() + "\"");
            Files.copy(filePath, response.getOutputStream());

        } catch (SQLException e) {
            throw new ServletException("Database error while retrieving document.", e);
        }
    }
}
