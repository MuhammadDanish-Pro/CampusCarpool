<%-- 
    Document   : routeDetails
    Created on : 11 Dec 2026, 4:05:52 pm
    Author     : LOQ
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core"%>
<%@taglib prefix="fmt" uri="jakarta.tags.fmt"%>
<%
    if (request.getAttribute("route") == null && request.getAttribute("errorMessage") == null) {
        response.sendRedirect(request.getContextPath() + "/passenger/routes");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Route Details — CampusCarpool</title>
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
        <!-- Sidebar -->
        <aside id="sidebar" class="fixed inset-y-0 left-0 z-40 flex w-64 -translate-x-full flex-col border-r border-zinc-200/80 bg-white transition-transform duration-200 lg:static lg:translate-x-0">
            <div class="flex h-16 items-center gap-2.5 border-b border-zinc-100 px-6">
                <span class="flex h-7 w-7 items-center justify-center rounded-lg bg-zinc-950 text-white">
                    <svg class="h-3.5 w-3.5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M19 17h2c.6 0 1-.4 1-1v-3c0-.9-.7-1.7-1.5-1.9C18.7 10.6 16 10 16 10s-1.3-1.4-2.2-2.3c-.5-.4-1.1-.7-1.8-.7H5c-.6 0-1.1.4-1.4.9l-1.4 2.9A3.7 3.7 0 0 0 2 12v4c0 .6.4 1 1 1h2"/>
                        <circle cx="7" cy="17" r="2"/><path d="M9 17h6"/><circle cx="17" cy="17" r="2"/>
                    </svg>
                </span>
                <span class="text-sm font-semibold tracking-tight">CampusCarpool</span>
                <span class="ml-auto rounded-md bg-zinc-100 px-2 py-0.5 text-[10px] font-semibold uppercase tracking-wider text-zinc-600">
                    Passenger
                </span>
            </div>

            <nav class="flex-1 space-y-1 p-4 text-sm font-medium">
                <a href="${pageContext.request.contextPath}/passenger/dashboard"
                   class="flex items-center gap-3 rounded-xl px-3.5 py-2.5 text-zinc-600 transition-colors hover:bg-zinc-100 hover:text-zinc-950">
                    <svg class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <rect width="7" height="9" x="3" y="3" rx="1"/><rect width="7" height="5" x="14" y="3" rx="1"/><rect width="7" height="9" x="14" y="12" rx="1"/><rect width="7" height="5" x="3" y="16" rx="1"/>
                    </svg>
                    Overview
                </a>
                <a href="${pageContext.request.contextPath}/passenger/routes"
                   class="flex items-center gap-3 rounded-xl bg-zinc-950 px-3.5 py-2.5 text-white">
                    <svg class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <circle cx="11" cy="11" r="8"/><path d="m21 21-4.3-4.3"/>
                    </svg>
                    Find a Ride
                </a>
                <a href="${pageContext.request.contextPath}/passenger/bookings"
                   class="flex items-center gap-3 rounded-xl px-3.5 py-2.5 text-zinc-600 transition-colors hover:bg-zinc-100 hover:text-zinc-950">
                    <svg class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <rect width="18" height="18" x="3" y="4" rx="2"/><line x1="16" x2="16" y1="2" y2="6"/><line x1="8" x2="8" y1="2" y2="6"/><line x1="3" x2="21" y1="10" y2="10"/>
                    </svg>
                    My Bookings
                </a>
            </nav>

            <div class="border-t border-zinc-100 p-4">
                <div class="mb-3 rounded-xl bg-zinc-50 px-3.5 py-2.5">
                    <p class="text-[11px] font-medium text-zinc-400">Signed in as</p>
                    <p class="truncate text-xs font-semibold text-zinc-900">
                        <c:out value="${not empty sessionScope.user.fullName ? sessionScope.user.fullName : sessionScope.user.email}"/>
                    </p>
                </div>
                <a href="${pageContext.request.contextPath}/logout"
                   class="flex w-full items-center justify-center gap-2 rounded-xl border border-zinc-200 px-3.5 py-2 text-xs font-semibold text-zinc-700 transition-colors hover:border-red-200 hover:bg-red-50 hover:text-red-700">
                    Sign out
                </a>
            </div>
        </aside>

        <!-- Main Workspace -->
        <div class="flex flex-1 flex-col">
            <header class="sticky top-0 z-30 flex h-16 items-center justify-between border-b border-zinc-200/80 bg-white/80 px-6 backdrop-blur-md">
                <div class="flex items-center gap-3">
                    <button id="menuToggle" type="button" class="rounded-lg border border-zinc-200 p-2 text-zinc-600 lg:hidden" aria-label="Toggle navigation">
                        <svg class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><line x1="4" x2="20" y1="12" y2="12"/><line x1="4" x2="20" y1="6" y2="6"/><line x1="4" x2="20" y1="18" y2="18"/></svg>
                    </button>
                    <h1 class="text-base font-semibold tracking-tight text-zinc-950">Route Details</h1>
                </div>
                <a href="${pageContext.request.contextPath}/passenger/routes"
                   class="inline-flex items-center gap-2 rounded-xl border border-zinc-200 bg-white px-3.5 py-2 text-xs font-semibold text-zinc-700 transition-colors hover:bg-zinc-50 hover:text-zinc-950">
                    &larr; Back to Search
                </a>
            </header>

            <main class="mx-auto w-full max-w-4xl flex-1 space-y-6 p-6 lg:p-8">
                <c:if test="${not empty errorMessage}">
                    <div class="flex items-start gap-3 rounded-2xl border border-red-200 bg-red-50 px-4 py-3.5 text-sm text-red-800">
                        <svg class="mt-0.5 h-4 w-4 shrink-0 text-red-600" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                            <circle cx="12" cy="12" r="10"/><line x1="12" x2="12" y1="8" y2="12"/><line x1="12" x2="12.01" y1="16" y2="16"/>
                        </svg>
                        <span class="font-medium"><c:out value="${errorMessage}"/></span>
                    </div>
                </c:if>

                <c:if test="${not empty route}">
                    <div class="flex flex-col justify-between gap-4 sm:flex-row sm:items-center">
                        <div>
                            <div class="flex items-center gap-2.5">
                                <span class="rounded-md bg-zinc-200/70 px-2 py-0.5 font-mono text-xs font-semibold text-zinc-700">
                                    Route #${route.routeId}
                                </span>
                                <c:choose>
                                    <c:when test="${route.availableSeats == 0}">
                                        <span class="inline-flex items-center gap-1.5 rounded-full bg-amber-50 px-2.5 py-0.5 text-xs font-semibold text-amber-700">
                                            <span class="h-1.5 w-1.5 rounded-full bg-amber-500"></span> Full
                                        </span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="inline-flex items-center gap-1.5 rounded-full bg-emerald-50 px-2.5 py-0.5 text-xs font-semibold text-emerald-700">
                                            <span class="h-1.5 w-1.5 rounded-full bg-emerald-500"></span> Available
                                        </span>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                            <h2 class="mt-2 text-xl font-bold tracking-tight text-zinc-950">
                                <c:out value="${route.origin}"/> &rarr; <c:out value="${route.destination}"/>
                            </h2>
                        </div>
                        <div class="rounded-2xl border border-zinc-200/80 bg-white px-5 py-3 text-right">
                            <p class="text-[11px] font-medium uppercase tracking-wider text-zinc-400">Shared Fare / Seat</p>
                            <p class="text-2xl font-bold tabular-nums text-zinc-950">
                                RM <fmt:formatNumber value="${route.fare}" minFractionDigits="2" maxFractionDigits="2"/>
                            </p>
                        </div>
                    </div>

                    <div class="grid gap-6 md:grid-cols-2">
                        <!-- Trip Information Card -->
                        <section class="rounded-2xl border border-zinc-200/80 bg-white p-6">
                            <h3 class="text-sm font-semibold text-zinc-950">Trip Schedule &amp; Capacity</h3>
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
                                    <dt class="text-zinc-500">Departure Date</dt>
                                    <dd class="font-medium text-zinc-900"><c:out value="${route.departureDate}"/></dd>
                                </div>
                                <div class="flex justify-between py-3">
                                    <dt class="text-zinc-500">Departure Time</dt>
                                    <dd class="font-medium text-zinc-900"><c:out value="${route.formattedTimeDisplay}"/></dd>
                                </div>
                                <div class="flex justify-between py-3">
                                    <dt class="text-zinc-500">Seats Available</dt>
                                    <dd class="font-semibold tabular-nums text-zinc-950">${route.availableSeats} / ${route.totalSeats}</dd>
                                </div>
                            </dl>
                        </section>

                        <!-- Verified Driver & Vehicle Card -->
                        <section class="rounded-2xl border border-zinc-200/80 bg-white p-6">
                            <div class="flex items-center justify-between">
                                <h3 class="text-sm font-semibold text-zinc-950">Verified Driver &amp; Vehicle</h3>
                                <span class="rounded-md bg-emerald-50 px-2 py-0.5 text-[10px] font-semibold uppercase tracking-wider text-emerald-700">
                                    Security Verified
                                </span>
                            </div>
                            <dl class="mt-4 divide-y divide-zinc-100 text-sm">
                                <div class="flex justify-between py-3">
                                    <dt class="text-zinc-500">Driver Name</dt>
                                    <dd class="font-semibold text-zinc-950"><c:out value="${route.driverName}"/></dd>
                                </div>
                                <div class="flex justify-between py-3">
                                    <dt class="text-zinc-500">Contact Number</dt>
                                    <dd class="font-medium tabular-nums text-zinc-900"><c:out value="${route.driverPhone}"/></dd>
                                </div>
                                <div class="flex justify-between py-3">
                                    <dt class="text-zinc-500">Vehicle Model</dt>
                                    <dd class="font-medium text-zinc-900">
                                        <c:out value="${not empty route.vehicleModel ? route.vehicleModel : 'N/A'}"/>
                                    </dd>
                                </div>
                                <div class="flex justify-between py-3">
                                    <dt class="text-zinc-500">Plate Number</dt>
                                    <dd class="font-mono text-xs font-semibold text-zinc-950">
                                        <c:out value="${not empty route.vehiclePlateNumber ? route.vehiclePlateNumber : 'N/A'}"/>
                                    </dd>
                                </div>
                                <div class="flex justify-between py-3">
                                    <dt class="text-zinc-500">Vehicle Color</dt>
                                    <dd class="font-medium text-zinc-900">
                                        <c:out value="${not empty route.vehicleColor ? route.vehicleColor : 'N/A'}"/>
                                    </dd>
                                </div>
                            </dl>
                        </section>
                    </div>

                    <!-- UC11: Book Route Action Box -->
                    <section class="rounded-2xl border border-zinc-200/80 bg-white p-6">
                        <div class="flex flex-col justify-between gap-4 sm:flex-row sm:items-center">
                            <div>
                                <h3 class="text-sm font-semibold text-zinc-950">Reserve Your Seat (1 Seat per Booking)</h3>
                                <p class="mt-1 text-xs text-zinc-500">
                                    Fare is settled directly with the driver. Free cancellation is allowed up to 1 hour before departure.
                                </p>
                            </div>

                            <div class="shrink-0">
                                <c:choose>
                                    <c:when test="${alreadyBooked}">
                                        <div class="flex items-center gap-3">
                                            <span class="rounded-xl border border-emerald-200 bg-emerald-50 px-4 py-2.5 text-xs font-semibold text-emerald-700">
                                                Already Booked
                                            </span>
                                            <a href="${pageContext.request.contextPath}/passenger/bookings"
                                               class="rounded-xl bg-zinc-950 px-4 py-2.5 text-xs font-semibold text-white hover:bg-zinc-800">
                                                Manage Booking
                                            </a>
                                        </div>
                                    </c:when>
                                    <c:when test="${route.availableSeats <= 0}">
                                        <button type="button" disabled
                                                class="cursor-not-allowed rounded-xl bg-zinc-200 px-5 py-2.5 text-xs font-semibold text-zinc-500">
                                            No Seats Available
                                        </button>
                                    </c:when>
                                    <c:when test="${route.departed}">
                                        <button type="button" disabled
                                                class="cursor-not-allowed rounded-xl bg-zinc-200 px-5 py-2.5 text-xs font-semibold text-zinc-500">
                                            Trip Departed
                                        </button>
                                    </c:when>
                                    <c:otherwise>
                                        <form action="${pageContext.request.contextPath}/passenger/book-route" method="POST">
                                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                                            <input type="hidden" name="routeId" value="${route.routeId}">
                                            <button type="submit"
                                                    class="rounded-xl bg-zinc-950 px-6 py-2.5 text-xs font-semibold text-white shadow-xs transition-all hover:bg-zinc-800 active:scale-[0.98]">
                                                Confirm &amp; Book Seat
                                            </button>
                                        </form>
                                    </c:otherwise>
                                </c:choose>
                            </div>
                        </div>
                    </section>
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