package com.mycompany.campuscarpool.controller;

import com.mycompany.campuscarpool.dao.DriverApplicationDAO;
import com.mycompany.campuscarpool.dao.ReportDAO;
import com.mycompany.campuscarpool.dao.RouteDAO;
import com.mycompany.campuscarpool.model.DriverApplicationModel;
import com.mycompany.campuscarpool.model.RouteModel;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import java.util.Map;

@WebServlet("/admin/dashboard")
public class AdminDashboardServlet extends HttpServlet {

    private final ReportDAO reportDAO = new ReportDAO();
    private final DriverApplicationDAO driverAppDAO = new DriverApplicationDAO();
    private final RouteDAO routeDAO = new RouteDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            Map<String, Object> summary = reportDAO.getSystemSummaryMetrics();
            List<DriverApplicationModel> pendingApps = driverAppDAO.findPendingApplications();
            List<RouteModel> allRoutes = routeDAO.findAllRoutesForAdmin();

            // Sort pending applications newest-first for the overview preview (top 3)
            List<DriverApplicationModel> newestPending = new ArrayList<>(pendingApps);
            newestPending.sort(Comparator.comparing(
                    DriverApplicationModel::getSubmittedAt,
                    Comparator.nullsLast(Comparator.reverseOrder()))
                    .thenComparing(DriverApplicationModel::getApplicationId, Comparator.reverseOrder()));
            List<DriverApplicationModel> topPendingApps = newestPending.subList(0, Math.min(3, newestPending.size()));

            // Filter upcoming (non-departed) routes sorted earliest-first (top 3)
            List<RouteModel> upcomingRoutes = new ArrayList<>();
            for (RouteModel route : allRoutes) {
                if (!route.isDeparted()) {
                    upcomingRoutes.add(route);
                }
            }
            upcomingRoutes.sort(Comparator.comparing(RouteModel::getDepartureDate)
                    .thenComparing(RouteModel::getDepartureTime)
                    .thenComparingInt(RouteModel::getRouteId));
            List<RouteModel> topUpcomingRoutes = upcomingRoutes.subList(0, Math.min(3, upcomingRoutes.size()));

            int approvedApps = ((Number) summary.getOrDefault("approvedApps", 0)).intValue();
            int pendingCount = ((Number) summary.getOrDefault("pendingApps", 0)).intValue();
            int rejectedApps = ((Number) summary.getOrDefault("rejectedApps", 0)).intValue();
            int totalApps = approvedApps + pendingCount + rejectedApps;

            double approvedPct = totalApps > 0 ? (approvedApps * 100.0) / totalApps : 0.0;
            double pendingPct = totalApps > 0 ? (pendingCount * 100.0) / totalApps : 0.0;
            double rejectedPct = totalApps > 0 ? (rejectedApps * 100.0) / totalApps : 0.0;

            request.setAttribute("summary", summary);
            request.setAttribute("pendingQueueCount", pendingApps.size());
            request.setAttribute("topPendingApps", topPendingApps);
            request.setAttribute("upcomingRoutesCount", upcomingRoutes.size());
            request.setAttribute("totalRoutesCount", allRoutes.size());
            request.setAttribute("topUpcomingRoutes", topUpcomingRoutes);
            request.setAttribute("approvedPct", approvedPct);
            request.setAttribute("pendingPct", pendingPct);
            request.setAttribute("rejectedPct", rejectedPct);

            request.getRequestDispatcher("/admin/dashboard.jsp").forward(request, response);
        } catch (SQLException e) {
            throw new ServletException("Error loading admin dashboard.", e);
        }
    }
}
