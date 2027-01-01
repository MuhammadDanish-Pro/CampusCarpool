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
import com.mycompany.campuscarpool.filter.AuthFilter;
import com.mycompany.campuscarpool.model.DriverApplicationModel;
import com.mycompany.campuscarpool.model.UserModel;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;
import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.sql.SQLException;
import java.util.Map;
import java.util.Set;
import java.util.UUID;

@WebServlet("/driver/submit-documents")
@MultipartConfig(
    fileSizeThreshold = 1024 * 1024,      // 1 MB buffer
    maxFileSize = 15 * 1024 * 1024,       // Container ceiling (servlet enforces 5 MB rule cleanly)
    maxRequestSize = 35 * 1024 * 1024
)
public class SubmitDocumentServlet extends HttpServlet {

    private static final long MAX_ALLOWED_BYTES = 5L * 1024 * 1024; // 5 MB
    private static final Map<String, Set<String>> ALLOWED_MIME_BY_EXT = Map.of(
        ".jpg", Set.of("image/jpeg", "image/pjpeg"),
        ".jpeg", Set.of("image/jpeg", "image/pjpeg"),
        ".png", Set.of("image/png", "image/x-png"),
        ".pdf", Set.of("application/pdf", "application/x-pdf")
    );

    private final DriverApplicationDAO dao = new DriverApplicationDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        UserModel currentUser = (UserModel) session.getAttribute("user");

        try {
            boolean hasActive = dao.hasActiveApplication(currentUser.getUserId());
            request.setAttribute("hasActiveApplication", hasActive);
            if (hasActive) {
                request.setAttribute("infoMessage", "Application already submitted.");
            }
            request.getRequestDispatcher("/driver/submitDocuments.jsp").forward(request, response);
        } catch (SQLException e) {
            throw new ServletException("Error checking application status.", e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        UserModel currentUser = (UserModel) session.getAttribute("user");

        // 1. Read inputs safely (handle oversized multipart container exception)
        String licenseNumber;
        String vehiclePlateNumber;
        String vehicleModel;
        String vehicleColor;
        Part licensePart;
        Part vehiclePart;

        String csrfToken;
        try {
            csrfToken = request.getParameter(AuthFilter.CSRF_TOKEN_ATTR);
            licenseNumber = trimOrEmpty(request.getParameter("licenseNumber"));
            vehiclePlateNumber = trimOrEmpty(request.getParameter("vehiclePlateNumber")).toUpperCase();
            vehicleModel = trimOrEmpty(request.getParameter("vehicleModel"));
            vehicleColor = trimOrEmpty(request.getParameter("vehicleColor"));
            licensePart = request.getPart("licenseImage");
            vehiclePart = request.getPart("vehicleRegImage");
        } catch (IllegalStateException e) {
            request.setAttribute("hasActiveApplication", false);
            request.setAttribute("errorMessage", "Invalid file format or file size exceeded");
            request.getRequestDispatcher("/driver/submitDocuments.jsp").forward(request, response);
            return;
        }

        if (!AuthFilter.isValidCsrfToken(session, csrfToken)) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Invalid or missing security token. Please refresh and try again.");
            return;
        }

        request.setAttribute("hasActiveApplication", false);
        // Preserve typed text if validation fails
        request.setAttribute("licenseNumber", licenseNumber);
        request.setAttribute("vehiclePlateNumber", vehiclePlateNumber);
        request.setAttribute("vehicleModel", vehicleModel);
        request.setAttribute("vehicleColor", vehicleColor);

        // 2. Ex1: Validate all required fields and uploaded files
        if (licenseNumber.isEmpty() || vehiclePlateNumber.isEmpty()
                || vehicleModel.isEmpty() || vehicleColor.isEmpty()
                || licensePart == null || licensePart.getSize() == 0
                || vehiclePart == null || vehiclePart.getSize() == 0) {
            request.setAttribute("errorMessage", "Please fill in all required fields");
            request.getRequestDispatcher("/driver/submitDocuments.jsp").forward(request, response);
            return;
        }

        // Match carpool_db.sql VARCHAR limits to prevent SQL truncation errors
        if (licenseNumber.length() > 30 || vehiclePlateNumber.length() > 15
                || vehicleModel.length() > 50 || vehicleColor.length() > 30) {
            request.setAttribute("errorMessage", "One or more fields exceed the maximum allowed length.");
            request.getRequestDispatcher("/driver/submitDocuments.jsp").forward(request, response);
            return;
        }

        // 3. Ex2: Validate file format and size (JPG, PNG, PDF up to 5 MB)
        String licenseExt = extractValidExtension(licensePart);
        String vehicleExt = extractValidExtension(vehiclePart);

        if (licenseExt == null || vehicleExt == null
                || licensePart.getSize() > MAX_ALLOWED_BYTES
                || vehiclePart.getSize() > MAX_ALLOWED_BYTES) {
            request.setAttribute("errorMessage", "Invalid file format or file size exceeded");
            request.getRequestDispatcher("/driver/submitDocuments.jsp").forward(request, response);
            return;
        }

        Path savedLicensePath = null;
        Path savedVehiclePath = null;
        try {
            // 4. Ex3: Quick pre-check before touching disk (final check is atomic in DAO)
            if (dao.hasActiveApplication(currentUser.getUserId())) {
                request.setAttribute("hasActiveApplication", true);
                request.setAttribute("errorMessage", "Application already submitted.");
                request.getRequestDispatcher("/driver/submitDocuments.jsp").forward(request, response);
                return;
            }

            // 5. Save uploaded files to external disk storage
            String uniqueTag = UUID.randomUUID().toString().substring(0, 8);
            String licenseRelPath = "uploads/licenses/driver" + currentUser.getUserId() + "_" + uniqueTag + licenseExt;
            String vehicleRelPath = "uploads/vehicles/driver" + currentUser.getUserId() + "_" + uniqueTag + vehicleExt;

            savedLicensePath = savePartToDisk(licensePart, licenseRelPath);
            savedVehiclePath = savePartToDisk(vehiclePart, vehicleRelPath);

            // 6. Populate JavaBean and persist atomically via DAO
            DriverApplicationModel app = new DriverApplicationModel();
            app.setDriverId(currentUser.getUserId());
            app.setLicenseNumber(licenseNumber);
            app.setLicenseImagePath(licenseRelPath);
            app.setVehiclePlateNumber(vehiclePlateNumber);
            app.setVehicleModel(vehicleModel);
            app.setVehicleColor(vehicleColor);
            app.setVehicleRegistrationImagePath(vehicleRelPath);

            boolean saved = dao.submitApplicationIfNoActive(app);
            if (saved) {
                // Flash confirmation message and redirect to Approval Status (PRG pattern)
                session.setAttribute("flashSuccess", "Documents submitted successfully. Status: Pending");
                response.sendRedirect(request.getContextPath() + "/driver/approval-status");
            } else {
                // Clean up uploaded files if concurrent submission beat us
                deleteQuietly(savedLicensePath);
                deleteQuietly(savedVehiclePath);
                request.setAttribute("hasActiveApplication", true);
                request.setAttribute("errorMessage", "Application already submitted.");
                request.getRequestDispatcher("/driver/submitDocuments.jsp").forward(request, response);
            }

        } catch (SQLException e) {
            deleteQuietly(savedLicensePath);
            deleteQuietly(savedVehiclePath);
            throw new ServletException("Database error while submitting documents.", e);
        } catch (IOException e) {
            deleteQuietly(savedLicensePath);
            deleteQuietly(savedVehiclePath);
            throw e;
        }
    }

    private String trimOrEmpty(String value) {
        return (value == null) ? "" : value.trim();
    }

    private String extractValidExtension(Part part) throws IOException {
        String submittedName = part.getSubmittedFileName();
        String contentType = part.getContentType();
        if (submittedName == null || contentType == null) {
            return null;
        }
        String lowerName = submittedName.toLowerCase();
        int dotIndex = lowerName.lastIndexOf('.');
        if (dotIndex < 0) {
            return null;
        }
        String ext = lowerName.substring(dotIndex);
        Set<String> validMimes = ALLOWED_MIME_BY_EXT.get(ext);
        if (validMimes == null || !validMimes.contains(contentType.toLowerCase())) {
            return null;
        }
        if (!matchesMagicBytes(part, ext)) {
            return null;
        }
        return ext;
    }

    private boolean matchesMagicBytes(Part part, String ext) throws IOException {
        byte[] header = new byte[8];
        int bytesRead;
        try (InputStream in = part.getInputStream()) {
            bytesRead = in.read(header);
        }
        if (bytesRead < 4) {
            return false;
        }
        if (".jpg".equals(ext) || ".jpeg".equals(ext)) {
            return (header[0] & 0xFF) == 0xFF
                    && (header[1] & 0xFF) == 0xD8
                    && (header[2] & 0xFF) == 0xFF;
        }
        if (".png".equals(ext)) {
            return bytesRead >= 8
                    && (header[0] & 0xFF) == 0x89
                    && header[1] == 0x50
                    && header[2] == 0x4E
                    && header[3] == 0x47
                    && header[4] == 0x0D
                    && header[5] == 0x0A
                    && header[6] == 0x1A
                    && header[7] == 0x0A;
        }
        if (".pdf".equals(ext)) {
            return bytesRead >= 5
                    && header[0] == '%'
                    && header[1] == 'P'
                    && header[2] == 'D'
                    && header[3] == 'F'
                    && header[4] == '-';
        }
        return false;
    }

    private Path savePartToDisk(Part part, String relativePath) throws IOException {
        Path destination = Paths.get(DocumentImageServlet.UPLOAD_BASE_DIR, relativePath).toAbsolutePath().normalize();
        Files.createDirectories(destination.getParent());
        try (InputStream in = part.getInputStream()) {
            Files.copy(in, destination, StandardCopyOption.REPLACE_EXISTING);
        }
        return destination;
    }

    private void deleteQuietly(Path path) {
        if (path != null) {
            try {
                Files.deleteIfExists(path);
            } catch (IOException ignored) {
                // Best-effort cleanup
            }
        }
    }
}