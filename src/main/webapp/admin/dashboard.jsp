<%-- 
    Document   : dashboard
    Created on : 1 Dec 2026, 5:30:03 pm
    Author     : LOQ
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core"%>
<%@taglib prefix="fmt" uri="jakarta.tags.fmt"%>
<%
    if (request.getAttribute("summary") == null) {
        response.sendRedirect(request.getContextPath() + "/admin/dashboard");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Console — CampusCarpool</title>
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
                   class="flex items-center gap-3 rounded-xl bg-white/10 px-3.5 py-2.5 text-white">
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
                    <h1 class="text-base font-semibold tracking-tight">Administration Console</h1>
                </div>
                <div class="flex items-center gap-2.5">
                <a href="${pageContext.request.contextPath}/admin/pending-drivers"
                   class="rounded-xl bg-zinc-950 px-3.5 py-2 text-xs font-semibold text-white hover:bg-zinc-800">
                    Review Driver Applications
                </a>
                    <div class="hidden items-center gap-2 rounded-full border border-zinc-200 bg-white px-3 py-1 text-xs font-medium text-zinc-600 md:inline-flex">
                        <span class="relative flex h-2 w-2">
                            <span class="absolute inline-flex h-full w-full animate-ping rounded-full bg-emerald-400 opacity-75"></span>
                            <span class="relative inline-flex h-2 w-2 rounded-full bg-emerald-500"></span>
                        </span>
                        All services operational
                    </div>
                </div>
            </header>

            <main class="mx-auto flex w-full max-w-6xl flex-1 flex-col gap-4 p-5 lg:px-6">
                <h2 class="text-xl font-bold tracking-tight">Overview</h2>

                <section class="grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
                    <div class="rounded-2xl border border-zinc-200/80 bg-white p-5">
                        <p class="text-sm font-medium text-zinc-500">Campus Users</p>
                        <p class="mt-1 text-3xl font-bold tabular-nums tracking-tight">${summary.totalUsers}</p>
                        <p class="mt-1 truncate text-xs text-zinc-500">${summary.totalDrivers} drivers &middot; ${summary.totalPassengers} passengers</p>
                    </div>
                    <div class="rounded-2xl border border-zinc-200/80 bg-white p-5">
                        <p class="text-sm font-medium text-zinc-500">Awaiting Review</p>
                        <p class="mt-1 text-3xl font-bold tabular-nums tracking-tight">${pendingQueueCount}</p>
                        <p class="mt-1 truncate text-xs text-zinc-500">${pendingQueueCount > 0 ? 'Driver applications to check' : 'All caught up'}</p>
                    </div>
                    <div class="rounded-2xl border border-zinc-200/80 bg-white p-5">
                        <p class="text-sm font-medium text-zinc-500">Upcoming Routes</p>
                        <p class="mt-1 text-3xl font-bold tabular-nums tracking-tight">${upcomingRoutesCount}</p>
                        <p class="mt-1 truncate text-xs text-zinc-500">${totalRoutesCount} routes published in total</p>
                    </div>
                    <div class="rounded-2xl border border-zinc-200/80 bg-white p-5">
                        <p class="text-sm font-medium text-zinc-500">Confirmed Bookings</p>
                        <p class="mt-1 text-3xl font-bold tabular-nums tracking-tight">${summary.confirmedBookings}</p>
                        <p class="mt-1 truncate text-xs text-zinc-500">
                            Est. shared fare: RM <fmt:formatNumber value="${summary.totalSharedFare}" minFractionDigits="2" maxFractionDigits="2"/>
                        </p>
                    </div>
                </section>

                <section class="grid gap-4 lg:grid-cols-2">
                    <div class="rounded-2xl border border-zinc-200/80 bg-white p-5">
                        <div>
                            <div class="flex items-center justify-between">
                                <h3 class="text-sm font-semibold">Driver verification</h3>
                                <a href="${pageContext.request.contextPath}/admin/report" class="text-xs font-semibold text-zinc-600 hover:text-zinc-950">Report &rarr;</a>
                            </div>
                            <div class="mt-4 flex h-2.5 gap-px overflow-hidden rounded-full bg-zinc-100">
                                <div class="bg-emerald-500 transition-all duration-1000 ease-out" style="width: ${approvedPct}%"></div>
                                <div class="bg-amber-400 transition-all duration-1000 ease-out" style="width: ${pendingPct}%"></div>
                                <div class="bg-red-400 transition-all duration-1000 ease-out" style="width: ${rejectedPct}%"></div>
                            </div>
                            <div class="mt-3 flex flex-wrap gap-x-4 gap-y-1 text-xs text-zinc-500">
                                <span><span class="mr-1.5 inline-block h-2 w-2 rounded-full bg-emerald-500"></span>Approved <b class="text-zinc-950">${summary.approvedApps}</b></span>
                                <span><span class="mr-1.5 inline-block h-2 w-2 rounded-full bg-amber-400"></span>Pending <b class="text-zinc-950">${summary.pendingApps}</b></span>
                                <span><span class="mr-1.5 inline-block h-2 w-2 rounded-full bg-red-400"></span>Rejected <b class="text-zinc-950">${summary.rejectedApps}</b></span>
                            </div>
                        </div>
                    </div>
                    <div class="rounded-2xl border border-zinc-200/80 bg-white p-5">
                        <div>
                            <h3 class="text-sm font-semibold">Seat utilization</h3>
                            <p class="mt-1 text-3xl font-bold tabular-nums">
                                <fmt:formatNumber value="${summary.utilizationRate}" maxFractionDigits="1"/>%
                            </p>
                            <div class="mt-2 h-2.5 overflow-hidden rounded-full bg-zinc-100">
                                <div class="h-full bg-zinc-950 transition-all duration-1000 ease-out" style="width: ${summary.utilizationRate > 100 ? 100 : summary.utilizationRate}%"></div>
                            </div>
                            <p class="mt-2 text-xs text-zinc-500">${summary.filledSeats} of ${summary.totalCapacity} seats filled</p>
                        </div>
                    </div>
                </section>

                <section class="grid gap-4 lg:grid-cols-2">
                    <div class="rounded-2xl border border-zinc-200/80 bg-white p-5">
                        <div class="flex items-center justify-between">
                            <h3 class="text-sm font-semibold">Pending applications</h3>
                            <a href="${pageContext.request.contextPath}/admin/pending-drivers" class="text-xs font-semibold text-zinc-600 hover:text-zinc-950">View queue &rarr;</a>
                        </div>
                        <ul class="mt-1 divide-y divide-zinc-100 text-sm">
                            <c:choose>
                                <c:when test="${empty topPendingApps}">
                                    <li class="py-2.5 text-xs text-zinc-400">No pending applications</li>
                                </c:when>
                                <c:otherwise>
                                    <c:forEach var="appItem" items="${topPendingApps}">
                                        <li class="flex items-center justify-between gap-3 py-2.5">
                                            <a href="${pageContext.request.contextPath}/admin/pending-drivers?id=${appItem.applicationId}"
                                               class="truncate hover:underline">
                                                <c:out value="${appItem.driverName}"/>
                                            </a>
                                            <span class="shrink-0 font-mono text-xs text-zinc-500">
                                                <c:out value="${appItem.vehicleModel}"/> (<c:out value="${appItem.vehicleColor}"/>)
                                            </span>
                                        </li>
                                    </c:forEach>
                                </c:otherwise>
                            </c:choose>
                        </ul>
                    </div>
                    <div class="rounded-2xl border border-zinc-200/80 bg-white p-5">
                        <div class="flex items-center justify-between">
                            <h3 class="text-sm font-semibold">Next rides</h3>
                            <a href="${pageContext.request.contextPath}/admin/routes" class="text-xs font-semibold text-zinc-600 hover:text-zinc-950">All routes &rarr;</a>
                        </div>
                        <ul class="mt-1 divide-y divide-zinc-100 text-sm">
                            <c:choose>
                                <c:when test="${empty topUpcomingRoutes}">
                                    <li class="py-2.5 text-xs text-zinc-400">No upcoming rides</li>
                                </c:when>
                                <c:otherwise>
                                    <c:forEach var="ride" items="${topUpcomingRoutes}">
                                        <li class="flex items-center justify-between gap-3 py-2.5">
                                            <a href="${pageContext.request.contextPath}/admin/route-details?id=${ride.routeId}"
                                               class="truncate hover:underline">
                                                <c:out value="${ride.origin}"/> to <c:out value="${ride.destination}"/>
                                            </a>
                                            <span class="shrink-0 font-mono text-xs text-zinc-500">
                                                <c:out value="${ride.departureDate}"/> &middot; <c:out value="${ride.formattedTimeDisplay}"/>
                                            </span>
                                        </li>
                                    </c:forEach>
                                </c:otherwise>
                            </c:choose>
                        </ul>
                    </div>
                </section>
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
