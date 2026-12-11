<%-- 
    Document   : routeDetails
    Created on : 11 Dec 2026, 4:07:25 pm
    Author     : LOQ
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core"%>
<%@taglib prefix="fmt" uri="jakarta.tags.fmt"%>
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

    <div class="flex min-h-screen">
        <!-- Admin Sidebar -->
        <aside id="sidebar" class="fixed inset-y-0 left-0 z-40 flex w-64 -translate-x-full flex-col border-r border-zinc-200/80 bg-zinc-950 text-zinc-300 transition-transform duration-200 lg:static lg:translate-x-0">
            <div class="flex h-16 items-center gap-2.5 border-b border-white/10 px-6">
                <span class="flex h-7 w-7 items-center justify-center rounded-lg bg-white text-zinc-950">
                    <svg class="h-3.5 w-3.5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10"/></svg>
                </span>
                <span class="text-sm font-semibold tracking-tight text-white">CampusCarpool</span>
                <span class="ml-auto rounded-md bg-white/10 px-2 py-0.5 text-[10px] font-semibold uppercase tracking-wider text-zinc-200">
                    Admin
                </span>
            </div>

            <nav class="flex-1 space-y-1 p-4 text-sm font-medium">
                <a href="${pageContext.request.contextPath}/admin/dashboard.jsp"
                   class="flex items-center gap-3 rounded-xl px-3.5 py-2.5 text-zinc-400 transition-colors hover:bg-white/5 hover:text-white">
                    System Overview
                </a>
                <a href="${pageContext.request.contextPath}/admin/pending-drivers"
                   class="flex items-center gap-3 rounded-xl px-3.5 py-2.5 text-zinc-400 transition-colors hover:bg-white/5 hover:text-white">
                    Pending Drivers
                </a>
                <a href="${pageContext.request.contextPath}/admin/routes"
                   class="flex items-center gap-3 rounded-xl bg-white/10 px-3.5 py-2.5 text-white">
                    Ride Monitoring
                </a>
                <a href="${pageContext.request.contextPath}/admin/report"
                   class="flex items-center gap-3 rounded-xl px-3.5 py-2.5 text-zinc-400 transition-colors hover:bg-white/5 hover:text-white">
                    System Report
                </a>
            </nav>

            <div class="border-t border-white/10 p-4">
                <a href="${pageContext.request.contextPath}/logout"
                   class="flex w-full items-center justify-center gap-2 rounded-xl border border-white/10 px-3.5 py-2 text-xs font-semibold text-zinc-300 transition-colors hover:border-red-500/40 hover:bg-red-500/10 hover:text-red-300">
                    Sign out
                </a>
            </div>
        </aside>

        <!-- Main Workspace -->
        <div class="flex flex-1 flex-col">
            <header class="sticky top-0 z-30 flex h-16 items-center justify-between border-b border-zinc-200/80 bg-white/80 px-6 backdrop-blur-md">
                <h1 class="text-base font-semibold tracking-tight text-zinc-950">Route Security Inspection</h1>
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
                                <div class="flex justify-between py-3">
                                    <dt class="text-zinc-500">Pickup Location</dt>
                                    <dd class="font-semibold text-zinc-950"><c:out value="${route.origin}"/></dd>
                                </div>
                                <div class="flex justify-between py-3">
                                    <dt class="text-zinc-500">Destination</dt>
                                    <dd class="font-semibold text-zinc-950"><c:out value="${route.destination}"/></dd>
                                </div>
                                <div class="flex justify-between py-3">
                                    <dt class="text-zinc-500">Departure Date &amp; Time</dt>
                                    <dd class="font-medium text-zinc-900"><c:out value="${route.departureDate}"/> at <c:out value="${route.formattedTimeDisplay}"/></dd>
                                </div>
                                <div class="flex justify-between py-3">
                                    <dt class="text-zinc-500">Seat Occupancy</dt>
                                    <dd class="font-semibold tabular-nums text-zinc-950">${route.bookedSeats} booked / ${route.totalSeats} total (${route.availableSeats} free)</dd>
                                </div>
                                <div class="flex justify-between py-3">
                                    <dt class="text-zinc-500">Fare per Seat</dt>
                                    <dd class="font-semibold tabular-nums text-zinc-950">RM <fmt:formatNumber value="${route.fare}" minFractionDigits="2" maxFractionDigits="2"/></dd>
                                </div>
                            </dl>
                        </section>

                        <section class="rounded-2xl border border-zinc-200/80 bg-white p-6">
                            <h2 class="text-sm font-semibold text-zinc-950">Driver &amp; Vehicle Verification</h2>
                            <dl class="mt-4 divide-y divide-zinc-100 text-sm">
                                <div class="flex justify-between py-3">
                                    <dt class="text-zinc-500">Driver Name</dt>
                                    <dd class="font-semibold text-zinc-950"><c:out value="${route.driverName}"/></dd>
                                </div>
                                <div class="flex justify-between py-3">
                                    <dt class="text-zinc-500">Matric / Staff ID</dt>
                                    <dd class="font-mono text-xs text-zinc-900"><c:out value="${route.driverStudentStaffId}"/></dd>
                                </div>
                                <div class="flex justify-between py-3">
                                    <dt class="text-zinc-500">Phone Number</dt>
                                    <dd class="font-medium text-zinc-900"><c:out value="${route.driverPhone}"/></dd>
                                </div>
                                <div class="flex justify-between py-3">
                                    <dt class="text-zinc-500">Vehicle Model &amp; Color</dt>
                                    <dd class="font-medium text-zinc-900"><c:out value="${route.vehicleModel}"/> (<c:out value="${route.vehicleColor}"/>)</dd>
                                </div>
                                <div class="flex justify-between py-3">
                                    <dt class="text-zinc-500">Plate Number</dt>
                                    <dd class="font-mono text-xs font-semibold text-zinc-950"><c:out value="${route.vehiclePlateNumber}"/></dd>
                                </div>
                            </dl>
                        </section>
                    </div>
                </c:if>
            </main>
        </div>
    </div>
</body>
</html>
