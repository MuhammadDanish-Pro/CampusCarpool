<%-- 
    Document   : routeDetails
    Created on : 11 Dec 2026, 4:07:25 pm
    Author     : LOQ
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core"%>
<%@taglib prefix="fmt" uri="jakarta.tags.fmt"%>
<%
    if (request.getAttribute("route") == null && request.getAttribute("errorMessage") == null) {
        response.sendRedirect(request.getContextPath() + "/admin/routes");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Inspect Route Details — CampusCarpool Admin</title>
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
                   class="flex items-center gap-3 rounded-xl px-3.5 py-2.5 text-zinc-400 transition-colors hover:bg-white/5 hover:text-white">
                    <svg class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="m16 11 2 2 4-4"/>
                    </svg>
                    Pending Drivers
                </a>
                <a href="${pageContext.request.contextPath}/admin/routes"
                   class="flex items-center gap-3 rounded-xl bg-white/10 px-3.5 py-2.5 text-white">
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
                    <p class="truncate text-xs font-semibold text-white"><c:out value="${not empty sessionScope.user.fullName ? sessionScope.user.fullName : sessionScope.user.email}"/></p>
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
                    <h1 class="text-base font-semibold tracking-tight text-zinc-950">Route Security Inspection</h1>
                </div>
                <a href="${pageContext.request.contextPath}/admin/routes"
                   class="rounded-xl border border-zinc-200 bg-white px-3.5 py-2 text-xs font-semibold text-zinc-700 hover:bg-zinc-50">
                    &larr; Back to All Routes
                </a>
            </header>

            <main class="mx-auto w-full max-w-4xl flex-1 space-y-6 p-6 lg:p-8">
                <c:if test="${not empty errorMessage}">
                    <div class="rounded-2xl border border-red-200 bg-red-50 px-4 py-3.5 text-sm font-medium text-red-800">
                        <c:out value="${errorMessage}"/>
                    </div>
                </c:if>

                <c:if test="${not empty route}">
                    <div class="grid gap-6 md:grid-cols-2">
                        <section class="rounded-2xl border border-zinc-200/80 bg-white p-6">
                            <h2 class="text-sm font-semibold text-zinc-950">Trip Record (#${route.routeId})</h2>
                            <dl class="mt-4 divide-y divide-zinc-100 text-sm">
                                <div class="flex justify-between gap-4 py-3">
                                    <dt class="text-zinc-500">Pickup Location</dt>
                                    <dd class="text-right font-semibold text-zinc-950"><c:out value="${route.origin}"/></dd>
                                </div>
                                <div class="flex justify-between gap-4 py-3">
                                    <dt class="text-zinc-500">Destination</dt>
                                    <dd class="text-right font-semibold text-zinc-950"><c:out value="${route.destination}"/></dd>
                                </div>
                                <div class="flex justify-between gap-4 py-3">
                                    <dt class="text-zinc-500">Departure Date &amp; Time</dt>
                                    <dd class="text-right font-medium text-zinc-900"><c:out value="${route.departureDate}"/> at <c:out value="${route.formattedTimeDisplay}"/></dd>
                                </div>
                                <div class="flex justify-between gap-4 py-3">
                                    <dt class="text-zinc-500">Seat Occupancy</dt>
                                    <dd class="text-right font-semibold tabular-nums text-zinc-950">${route.bookedSeats} booked / ${route.totalSeats} total (${route.availableSeats} free)</dd>
                                </div>
                                <div class="flex justify-between gap-4 py-3">
                                    <dt class="text-zinc-500">Fare per Seat</dt>
                                    <dd class="text-right font-semibold tabular-nums text-zinc-950">RM <fmt:formatNumber value="${route.fare}" minFractionDigits="2" maxFractionDigits="2"/></dd>
                                </div>
                            </dl>
                        </section>

                        <section class="rounded-2xl border border-zinc-200/80 bg-white p-6">
                            <h2 class="text-sm font-semibold text-zinc-950">Driver &amp; Vehicle Verification</h2>
                            <dl class="mt-4 divide-y divide-zinc-100 text-sm">
                                <div class="flex justify-between gap-4 py-3">
                                    <dt class="text-zinc-500">Driver Name</dt>
                                    <dd class="text-right font-semibold text-zinc-950"><c:out value="${route.driverName}"/></dd>
                                </div>
                                <div class="flex justify-between gap-4 py-3">
                                    <dt class="text-zinc-500">Matric / Staff ID</dt>
                                    <dd class="text-right font-mono text-xs text-zinc-900"><c:out value="${route.driverStudentStaffId}"/></dd>
                                </div>
                                <div class="flex justify-between gap-4 py-3">
                                    <dt class="text-zinc-500">Phone Number</dt>
                                    <dd class="text-right font-medium text-zinc-900"><c:out value="${route.driverPhone}"/></dd>
                                </div>
                                <div class="flex justify-between gap-4 py-3">
                                    <dt class="text-zinc-500">Vehicle Model &amp; Color</dt>
                                    <dd class="text-right font-medium text-zinc-900"><c:out value="${route.vehicleModel}"/> (<c:out value="${route.vehicleColor}"/>)</dd>
                                </div>
                                <div class="flex justify-between gap-4 py-3">
                                    <dt class="text-zinc-500">Plate Number</dt>
                                    <dd class="text-right font-mono text-xs font-semibold text-zinc-950"><c:out value="${route.vehiclePlateNumber}"/></dd>
                                </div>
                            </dl>
                        </section>
                    </div>
                </c:if>
            </main>
        </div>
    </div>

    <script>
        const sidebar = document.getElementById('sidebar');
        document.getElementById('menuToggle').addEventListener('click', () => {
            sidebar.classList.toggle('-translate-x-full');
        });
    </script>
</body>
</html>
