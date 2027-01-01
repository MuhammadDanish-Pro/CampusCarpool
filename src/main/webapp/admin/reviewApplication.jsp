<%-- 
    Document   : reviewApplication
    Created on : 8 Dec 2026, 10:55:11 pm
    Author     : AHMAD DANISH AZHARIN BIN AHMAD JOSLI
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core"%>
<%@page import="com.mycompany.campuscarpool.model.DriverApplicationModel"%>
<%
    DriverApplicationModel app = (DriverApplicationModel) request.getAttribute("application");
    if (app == null) {
        response.sendRedirect(request.getContextPath() + "/admin/pending-drivers");
        return;
    }
    boolean isPending = "Pending".equalsIgnoreCase(app.getStatus());
    boolean openRejectModal = Boolean.TRUE.equals(request.getAttribute("openRejectModal"));
    boolean licenseIsPdf = (app.getLicenseImagePath() != null && app.getLicenseImagePath().toLowerCase().endsWith(".pdf"));
    boolean vehicleIsPdf = (app.getVehicleRegistrationImagePath() != null && app.getVehicleRegistrationImagePath().toLowerCase().endsWith(".pdf"));
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Review Driver Application — CampusCarpool</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700&display=swap" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/@tailwindcss/browser@4"></script>
    <style type="text/tailwindcss">
        @theme {
            --font-sans: "Plus Jakarta Sans", ui-sans-serif, system-ui, sans-serif;
        }
    </style>
</head>
<body class="min-h-screen bg-zinc-50 font-sans text-zinc-950 antialiased">

    <div class="flex h-screen overflow-hidden">
        <!-- Sidebar -->
        <aside id="sidebar" class="fixed inset-y-0 left-0 z-40 flex w-64 -translate-x-full flex-col overflow-y-auto border-r border-zinc-200/80 bg-zinc-950 text-zinc-300 transition-transform duration-200 lg:sticky lg:top-0 lg:h-screen lg:shrink-0 lg:translate-x-0">
            <div class="flex h-16 shrink-0 items-center gap-2.5 border-b border-white/10 px-6">
                <span class="flex h-7 w-7 items-center justify-center rounded-lg bg-white text-zinc-950">
                    <svg class="h-3.5 w-3.5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10"/>
                    </svg>
                </span>
                <span class="text-sm font-semibold tracking-tight text-white">CampusCarpool</span>
                <span class="ml-auto rounded-md bg-white/10 px-2 py-0.5 text-[10px] font-semibold uppercase tracking-wider text-zinc-200">
                    Admin
                </span>
            </div>

            <nav class="flex-1 space-y-1 p-4 text-sm font-medium">
                <a href="${pageContext.request.contextPath}/admin/dashboard"
                   class="flex items-center gap-3 rounded-xl px-3.5 py-2.5 text-zinc-400 transition-colors hover:bg-white/5 hover:text-white">
                    <svg class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <rect width="7" height="9" x="3" y="3" rx="1"/><rect width="7" height="5" x="14" y="3" rx="1"/><rect width="7" height="9" x="14" y="12" rx="1"/><rect width="7" height="5" x="3" y="16" rx="1"/>
                    </svg>
                    System Overview
                </a>
                <a href="${pageContext.request.contextPath}/admin/pending-drivers"
                   class="flex items-center gap-3 rounded-xl bg-white/10 px-3.5 py-2.5 text-white">
                    <svg class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="m16 11 2 2 4-4"/>
                    </svg>
                    Pending Drivers
                </a>
                <a href="${pageContext.request.contextPath}/admin/routes"
                   class="flex items-center gap-3 rounded-xl px-3.5 py-2.5 text-zinc-400 transition-colors hover:bg-white/5 hover:text-white">
                    <svg class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <polyline points="22 12 18 12 15 21 9 3 6 12 2 12"/>
                    </svg>
                    Ride Monitoring
                </a>
                <a href="${pageContext.request.contextPath}/admin/report"
                   class="flex items-center gap-3 rounded-xl px-3.5 py-2.5 text-zinc-400 transition-colors hover:bg-white/5 hover:text-white">
                    <svg class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <line x1="18" x2="18" y1="20" y2="10"/><line x1="12" x2="12" y1="20" y2="4"/><line x1="6" x2="6" y1="20" y2="14"/>
                    </svg>
                    System Report
                </a>
            </nav>

            <div class="border-t border-white/10 p-4">
                <div class="mb-3 rounded-xl bg-white/5 px-3.5 py-2.5">
                    <p class="text-[11px] font-medium text-zinc-500">Administrator</p>
                    <p class="truncate text-xs font-semibold text-white"><c:out value="${not empty sessionScope.user.fullName ? sessionScope.user.fullName : 'Administrator'}"/></p>
                </div>
                <a href="${pageContext.request.contextPath}/logout"
                   class="flex w-full items-center justify-center gap-2 rounded-xl border border-white/10 px-3.5 py-2 text-xs font-semibold text-zinc-300 transition-colors hover:border-red-500/40 hover:bg-red-500/10 hover:text-red-300">
                    <svg class="h-3.5 w-3.5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/><polyline points="16 17 21 12 16 7"/><line x1="21" x2="9" y1="12" y2="12"/>
                    </svg>
                    Sign out
                </a>
            </div>
        </aside>

        <!-- Main Workspace -->
        <div class="flex min-w-0 flex-1 flex-col overflow-y-auto">
            <header class="sticky top-0 z-30 flex h-16 shrink-0 items-center justify-between border-b border-zinc-200/80 bg-white/80 px-6 backdrop-blur-md">
                <div class="flex items-center gap-3">
                    <button id="menuToggle" type="button" class="rounded-lg border border-zinc-200 p-2 text-zinc-600 lg:hidden" aria-label="Toggle navigation">
                        <svg class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><line x1="4" x2="20" y1="12" y2="12"/><line x1="4" x2="20" y1="6" y2="6"/><line x1="4" x2="20" y1="18" y2="18"/></svg>
                    </button>
                    <h1 class="text-base font-semibold tracking-tight text-zinc-950">Review Application #${application.applicationId}</h1>
                </div>
                <a href="${pageContext.request.contextPath}/admin/pending-drivers"
                   class="rounded-xl border border-zinc-200 bg-white px-3.5 py-2 text-xs font-semibold text-zinc-700 hover:bg-zinc-50">
                    Back to Queue
                </a>
            </header>

            <main class="mx-auto w-full max-w-5xl flex-1 space-y-6 p-6 lg:p-8">
                <c:if test="${not empty errorMessage}">
                <div class="rounded-2xl border border-red-200 bg-red-50 px-4 py-3.5 text-sm font-medium text-red-800">
                    <c:out value="${errorMessage}"/>
                </div>
                </c:if>

                <!-- Applicant & Vehicle Details -->
                <div class="grid gap-6 lg:grid-cols-2">
                    <section class="rounded-2xl border border-zinc-200/80 bg-white p-6">
                        <h2 class="text-xs font-semibold uppercase tracking-wider text-zinc-400">Applicant Profile</h2>
                        <dl class="mt-4 space-y-3.5 text-sm">
                            <div class="flex justify-between gap-4">
                                <dt class="text-zinc-500">Full Name</dt>
                                <dd class="font-semibold text-zinc-950"><c:out value="${application.driverName}"/></dd>
                            </div>
                            <div class="flex justify-between gap-4">
                                <dt class="text-zinc-500">Student / Staff ID</dt>
                                <dd class="font-mono font-medium text-zinc-900"><c:out value="${application.driverStudentStaffId}"/></dd>
                            </div>
                            <div class="flex justify-between gap-4">
                                <dt class="text-zinc-500">Campus Email</dt>
                                <dd class="font-medium text-zinc-900"><c:out value="${application.driverEmail}"/></dd>
                            </div>
                            <div class="flex justify-between gap-4">
                                <dt class="text-zinc-500">Phone Number</dt>
                                <dd class="font-medium text-zinc-900"><c:out value="${application.driverPhone}"/></dd>
                            </div>
                        </dl>
                    </section>

                    <section class="rounded-2xl border border-zinc-200/80 bg-white p-6">
                        <h2 class="text-xs font-semibold uppercase tracking-wider text-zinc-400">License &amp; Vehicle Information</h2>
                        <dl class="mt-4 space-y-3.5 text-sm">
                            <div class="flex justify-between gap-4">
                                <dt class="text-zinc-500">License Number</dt>
                                <dd class="font-mono font-semibold text-zinc-950"><c:out value="${application.licenseNumber}"/></dd>
                            </div>
                            <div class="flex justify-between gap-4">
                                <dt class="text-zinc-500">Vehicle Plate</dt>
                                <dd class="font-mono font-semibold text-zinc-950"><c:out value="${application.vehiclePlateNumber}"/></dd>
                            </div>
                            <div class="flex justify-between gap-4">
                                <dt class="text-zinc-500">Vehicle Model</dt>
                                <dd class="font-medium text-zinc-900"><c:out value="${application.vehicleModel}"/> (<c:out value="${application.vehicleColor}"/>)</dd>
                            </div>
                            <div class="flex justify-between gap-4">
                                <dt class="text-zinc-500">Submitted At</dt>
                                <dd class="font-medium text-zinc-900"><c:out value="${application.submittedAt}"/></dd>
                            </div>
                        </dl>
                    </section>
                </div>

                <!-- Submitted Documents -->
                <section class="rounded-2xl border border-zinc-200/80 bg-white p-6">
                    <h2 class="text-xs font-semibold uppercase tracking-wider text-zinc-400">Submitted Verification Documents</h2>
                    <div class="mt-4 grid gap-6 sm:grid-cols-2">
                        <div class="overflow-hidden rounded-xl border border-zinc-200 bg-zinc-50">
                            <div class="flex items-center justify-between border-b border-zinc-200 bg-white px-4 py-3">
                                <span class="text-xs font-semibold text-zinc-900">Driving License</span>
                                <a href="${pageContext.request.contextPath}/document-image?appId=${application.applicationId}&type=license" target="_blank"
                                   class="text-xs font-semibold text-zinc-600 underline hover:text-zinc-950">
                                    Open full file
                                </a>
                            </div>
                            <div class="flex h-60 items-center justify-center p-3">
                                <% if (licenseIsPdf) { %>
                                <a href="${pageContext.request.contextPath}/document-image?appId=${application.applicationId}&type=license" target="_blank"
                                   class="rounded-xl border border-zinc-300 bg-white px-4 py-2 text-xs font-semibold text-zinc-800 hover:bg-zinc-100">
                                    View PDF License Document
                                </a>
                                <% } else { %>
                                <img src="${pageContext.request.contextPath}/document-image?appId=${application.applicationId}&type=license"
                                     alt="Driving license document"
                                     class="max-h-full max-w-full rounded-lg object-contain"
                                     onerror="this.outerHTML='<p class=\'text-xs text-zinc-400\'>Image file not found on disk.</p>';">
                                <% } %>
                            </div>
                        </div>
                        <div class="overflow-hidden rounded-xl border border-zinc-200 bg-zinc-50">
                            <div class="flex items-center justify-between border-b border-zinc-200 bg-white px-4 py-3">
                                <span class="text-xs font-semibold text-zinc-900">Vehicle Registration</span>
                                <a href="${pageContext.request.contextPath}/document-image?appId=${application.applicationId}&type=vehicle" target="_blank"
                                   class="text-xs font-semibold text-zinc-600 underline hover:text-zinc-950">
                                    Open full file
                                </a>
                            </div>
                            <div class="flex h-60 items-center justify-center p-3">
                                <% if (vehicleIsPdf) { %>
                                <a href="${pageContext.request.contextPath}/document-image?appId=${application.applicationId}&type=vehicle" target="_blank"
                                   class="rounded-xl border border-zinc-300 bg-white px-4 py-2 text-xs font-semibold text-zinc-800 hover:bg-zinc-100">
                                    View PDF Vehicle Registration
                                </a>
                                <% } else { %>
                                <img src="${pageContext.request.contextPath}/document-image?appId=${application.applicationId}&type=vehicle"
                                     alt="Vehicle registration document"
                                     class="max-h-full max-w-full rounded-lg object-contain"
                                     onerror="this.outerHTML='<p class=\'text-xs text-zinc-400\'>Image file not found on disk.</p>';">
                                <% } %>
                            </div>
                        </div>
                    </div>
                </section>

                <!-- UC13 Decision Bar -->
                <% if (isPending) { %>
                <section class="flex flex-wrap items-center justify-between gap-4 rounded-2xl border border-zinc-200/80 bg-white p-6">
                    <div>
                        <h3 class="text-sm font-semibold text-zinc-950">Verification Decision</h3>
                        <p class="text-xs text-zinc-500">Approving enables this driver to publish campus carpool routes.</p>
                    </div>
                    <div class="flex items-center gap-3">
                        <button type="button" id="openRejectBtn"
                                class="rounded-xl border border-red-200 bg-red-50 px-5 py-2.5 text-xs font-semibold text-red-700 transition-colors hover:bg-red-100">
                            Reject Application
                        </button>
                        <form action="${pageContext.request.contextPath}/admin/approve-reject" method="POST"
                              onsubmit="return confirm('Approve this driver application?');">
                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                            <input type="hidden" name="applicationId" value="${application.applicationId}">
                            <input type="hidden" name="decision" value="Approve">
                            <button type="submit"
                                    class="rounded-xl bg-emerald-600 px-5 py-2.5 text-xs font-semibold text-white shadow-xs transition-colors hover:bg-emerald-700">
                                Approve Driver
                            </button>
                        </form>
                    </div>
                </section>
                <% } else { %>
                <div class="rounded-2xl border border-zinc-200 bg-zinc-100 px-6 py-4 text-xs font-medium text-zinc-700">
                    This application has already been processed (Status: <strong><c:out value="${application.status}"/></strong>).
                </div>
                <% } %>
            </main>
        </div>
    </div>

    <!-- Reject Reason Modal (UC13 Alt1) -->
    <div id="rejectModal" class="fixed inset-0 z-50 <%= openRejectModal ? "flex" : "hidden" %> items-center justify-center bg-zinc-950/40 p-4 backdrop-blur-xs">
        <div class="w-full max-w-md rounded-2xl border border-zinc-200 bg-white p-6 shadow-2xl">
            <div class="flex items-center justify-between">
                <h3 class="text-base font-semibold text-zinc-950">Reject Driver Application</h3>
                <button type="button" id="closeRejectModal" class="rounded-lg p-1 text-zinc-400 hover:bg-zinc-100 hover:text-zinc-700" aria-label="Close modal">
                    <svg class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><line x1="18" x2="6" y1="6" y2="18"/><line x1="6" x2="18" y1="6" y2="18"/></svg>
                </button>
            </div>
            <p class="mt-1 text-xs text-zinc-500">Provide a clear reason so the driver knows what to fix before resubmitting.</p>

            <form action="${pageContext.request.contextPath}/admin/approve-reject" method="POST" class="mt-4 space-y-4">
                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                <input type="hidden" name="applicationId" value="${application.applicationId}">
                <input type="hidden" name="decision" value="Reject">
                <div>
                    <label for="rejectionReason" class="block text-xs font-semibold uppercase tracking-wider text-zinc-600">
                        Rejection Reason
                    </label>
                    <textarea id="rejectionReason" name="rejectionReason" rows="4" required
                              placeholder="e.g., Driving license image is blurry and unreadable."
                              class="mt-1.5 w-full rounded-xl border border-zinc-200 px-3.5 py-2.5 text-sm text-zinc-950 placeholder:text-zinc-400 focus:border-zinc-950 focus:outline-none"></textarea>
                </div>
                <div class="flex justify-end gap-2 pt-2">
                    <button type="button" id="cancelRejectModal"
                            class="rounded-xl border border-zinc-200 px-4 py-2 text-xs font-semibold text-zinc-700 hover:bg-zinc-50">
                        Cancel
                    </button>
                    <button type="submit"
                            class="rounded-xl bg-red-600 px-4 py-2 text-xs font-semibold text-white hover:bg-red-700">
                        Confirm Rejection
                    </button>
                </div>
            </form>
        </div>
    </div>

    <script>
        const sidebar = document.getElementById('sidebar');
        document.getElementById('menuToggle').addEventListener('click', () => {
            sidebar.classList.toggle('-translate-x-full');
        });

        const rejectModal = document.getElementById('rejectModal');
        const toggleReject = (show) => {
            rejectModal.classList.toggle('hidden', !show);
            rejectModal.classList.toggle('flex', show);
        };
        const openBtn = document.getElementById('openRejectBtn');
        if (openBtn) openBtn.addEventListener('click', () => toggleReject(true));
        document.getElementById('closeRejectModal').addEventListener('click', () => toggleReject(false));
        document.getElementById('cancelRejectModal').addEventListener('click', () => toggleReject(false));
    </script>
</body>
</html>
