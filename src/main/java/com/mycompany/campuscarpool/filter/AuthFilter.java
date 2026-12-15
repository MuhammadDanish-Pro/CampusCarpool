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

//Bagitau server untuk intercept URL yang ada driver, passenger atau admin
@WebFilter(urlPatterns = {"/driver/*", "/passenger/*", "/admin/*"})
public class AuthFilter implements Filter {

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

        //Check role based access
        String uri = request.getRequestURI();
        String role = user.getRole();

        boolean isDriver = "driver".equalsIgnoreCase(role);
        boolean isPassenger = "passenger".equalsIgnoreCase(role);
        boolean isAdmin = "security_admin".equalsIgnoreCase(role) || "Security Admin".equalsIgnoreCase(role);

        boolean allowed = (uri.contains("/driver/") && isDriver) || (uri.contains("/passenger/") && isPassenger) || (uri.contains("/admin/") && isAdmin);

        if (!allowed) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Access Denied: Insufficient privileges.");
            return;
        }

        chain.doFilter(req, res);
    }
}
