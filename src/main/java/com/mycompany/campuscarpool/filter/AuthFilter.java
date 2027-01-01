/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.campuscarpool.filter;

/**
 *
 * @author AHMAD DANISH AZHARIN BIN AHMAD JOSLI
 */

import com.mycompany.campuscarpool.model.UserModel;
import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.SecureRandom;
import java.util.Base64;

//Bagitau server untuk intercept URL yang ada driver, passenger atau admin
@WebFilter(urlPatterns = {"/driver/*", "/passenger/*", "/admin/*"})
public class AuthFilter implements Filter {

    public static final String CSRF_TOKEN_ATTR = "csrfToken";
    private static final SecureRandom SECURE_RANDOM = new SecureRandom();

    public static String ensureCsrfToken(HttpSession session) {
        String token = (String) session.getAttribute(CSRF_TOKEN_ATTR);
        if (token == null || token.isBlank()) {
            byte[] bytes = new byte[32];
            SECURE_RANDOM.nextBytes(bytes);
            token = Base64.getUrlEncoder().withoutPadding().encodeToString(bytes);
            session.setAttribute(CSRF_TOKEN_ATTR, token);
        }
        return token;
    }

    public static boolean isValidCsrfToken(HttpSession session, String submittedToken) {
        if (session == null || submittedToken == null || submittedToken.isBlank()) {
            return false;
        }
        String sessionToken = (String) session.getAttribute(CSRF_TOKEN_ATTR);
        if (sessionToken == null || sessionToken.isBlank()) {
            return false;
        }
        return MessageDigest.isEqual(
                sessionToken.getBytes(StandardCharsets.UTF_8),
                submittedToken.getBytes(StandardCharsets.UTF_8));
    }

    @Override
    public void doFilter(ServletRequest req, ServletResponse res, FilterChain chain) throws IOException, ServletException {
        
        //Casting generic ke Http
        HttpServletRequest request = (HttpServletRequest) req;
        HttpServletResponse response = (HttpServletResponse) res;

        // Prevent browser caching of protected pages
        response.setHeader("Cache-Control", "no-cache, no-store, must-revalidate");
        response.setHeader("Pragma", "no-cache");
        response.setDateHeader("Expires", 0);

        //Nak check user dah login ke belum
        HttpSession session = request.getSession(false);
        UserModel user = (session != null) ? (UserModel) session.getAttribute("user") : null;

        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp?error=unauthorized");
            return;
        }

        // Ensure every authenticated session has a CSRF token for forms
        ensureCsrfToken(session);

        //Check role based access using context-relative path
        String contextPath = request.getContextPath();
        String path = request.getRequestURI().substring(contextPath.length());
        String role = user.getRole();

        boolean isDriver = "driver".equalsIgnoreCase(role);
        boolean isPassenger = "passenger".equalsIgnoreCase(role);
        boolean isAdmin = "security_admin".equalsIgnoreCase(role) || "Security Admin".equalsIgnoreCase(role);

        boolean allowed = (path.startsWith("/driver/") && isDriver)
                || (path.startsWith("/passenger/") && isPassenger)
                || (path.startsWith("/admin/") && isAdmin);

        if (!allowed) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Access Denied: Insufficient privileges.");
            return;
        }

        // Enforce CSRF validation on non-multipart POST requests (multipart servlets validate via isValidCsrfToken)
        if ("POST".equalsIgnoreCase(request.getMethod())) {
            String contentType = request.getContentType();
            boolean isMultipart = contentType != null && contentType.toLowerCase().startsWith("multipart/");
            if (!isMultipart) {
                String submittedToken = request.getParameter(CSRF_TOKEN_ATTR);
                if (!isValidCsrfToken(session, submittedToken)) {
                    response.sendError(HttpServletResponse.SC_FORBIDDEN, "Invalid or missing security token. Please refresh and try again.");
                    return;
                }
            }
        }

        chain.doFilter(req, res);
    }
}
