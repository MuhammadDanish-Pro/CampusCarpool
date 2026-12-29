<%-- 
    Document   : dashboard
    Created on : 1 Dec 2026, 5:29:16 pm
    Author     : LOQ
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core"%>
<%@taglib prefix="fmt" uri="jakarta.tags.fmt"%>
<%
    if (request.getAttribute("incomingBookings") == null) {
        response.sendRedirect(request.getContextPath() + "/driver/dashboard");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Driver Dashboard — CampusCarpool</title>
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
        <aside id="sidebar" class="fixed inset-y-0 left-0 z-40 flex w-64 -translate-x-full flex-col border-r border-zinc-200/80 bg-white transition-transform duration-200 lg:sticky lg:top-0 lg:h-screen lg:shrink-0 lg:translate-x-0">
            <div class="flex h-16 items-center gap-2.5 border-b border-zinc-100 px-6">
                <span class="flex h-7 w-7 items-center justify-center rounded-lg bg-zinc-950 text-white">
                    <svg class="h-3.5 w-3.5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <circle cx="12" cy="12" r="10"/><circle cx="12" cy="12" r="2"/><path d="M12 14v8"/><path d="m10 12-7.5-2.5"/><path d="m14 12 7.5-2.5"/>
                    </svg>
                </span>
                <span class="text-sm font-semibold tracking-tight">CampusCarpool</span>
                <span class="ml-auto rounded-md bg-emerald-50 px-2 py-0.5 text-[10px] font-semibold uppercase tracking-wider text-emerald-700">
                    Driver
                </span>
            </div>

            <nav class="flex-1 space-y-1 p-4 text-sm font-medium">
                <a href="${pageContext.request.contextPath}/driver/dashboard"
                   class="flex items-center gap-3 rounded-xl bg-zinc-950 px-3.5 py-2.5 text-white">
                    <svg class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <rect width="7" height="9" x="3" y="3" rx="1"/><rect width="7" height="5" x="14" y="3" rx="1"/><rect width="7" height="9" x="14" y="12" rx="1"/><rect width="7" height="5" x="3" y="16" rx="1"/>
                    </svg>
                    Overview
                </a>
                <a href="${pageContext.request.contextPath}/driver/submit-documents"
                   class="flex items-center gap-3 rounded-xl px-3.5 py-2.5 text-zinc-600 transition-colors hover:bg-zinc-100 hover:text-zinc-950">
                    <svg class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/><polyline points="14 2 14 8 20 8"/><path d="M12 18v-6"/><path d="m9 15 3-3 3 3"/>
                    </svg>
                    Submit Documents
                </a>
                <a href="${pageContext.request.contextPath}/driver/approval-status"
                   class="flex items-center gap-3 rounded-xl px-3.5 py-2.5 text-zinc-600 transition-colors hover:bg-zinc-100 hover:text-zinc-950">
                    <svg class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10"/><path d="m9 12 2 2 4-4"/>
                    </svg>
                    Approval Status
                </a>
                <a href="${pageContext.request.contextPath}/driver/routes"
                   class="flex items-center gap-3 rounded-xl px-3.5 py-2.5 text-zinc-600 transition-colors hover:bg-zinc-100 hover:text-zinc-950">
                    <svg class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <circle cx="6" cy="19" r="3"/><path d="M9 19h8.5a3.5 3.5 0 0 0 0-7h-11a3.5 3.5 0 0 1 0-7H15"/><circle cx="18" cy="5" r="3"/>
                    </svg>
                    Published Rides
                </a>
                <a href="${pageContext.request.contextPath}/driver/create-route"
                   class="flex items-center gap-3 rounded-xl px-3.5 py-2.5 text-zinc-600 transition-colors hover:bg-zinc-100 hover:text-zinc-950">
                    <svg class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <circle cx="12" cy="12" r="10"/><line x1="12" x2="12" y1="8" y2="16"/><line x1="8" x2="16" y1="12" y2="12"/>
                    </svg>
                    Create Route
                </a>
            </nav>

            <div class="border-t border-zinc-100 p-4">
                <div class="mb-3 rounded-xl bg-zinc-50 px-3.5 py-2.5">
                    <p class="text-[11px] font-medium text-zinc-400">Driver account</p>
                    <p class="truncate text-xs font-semibold text-zinc-900">
                        <c:out value="${not empty sessionScope.user.fullName ? sessionScope.user.fullName : (not empty sessionScope.user.email ? sessionScope.user.email : 'Driver')}"/>
                    </p>
                </div>
                <a href="${pageContext.request.contextPath}/logout"
                   class="flex w-full items-center justify-center gap-2 rounded-xl border border-zinc-200 px-3.5 py-2 text-xs font-semibold text-zinc-700 transition-colors hover:border-red-200 hover:bg-red-50 hover:text-red-700">
                    <svg class="h-3.5 w-3.5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M9 21H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h4"/><polyline points="16 17 21 12 16 7"/><line x1="21" x2="9" y1="12" y2="12"/>
                    </svg>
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
                    <h1 class="text-base font-semibold tracking-tight text-zinc-950">Driver Operations</h1>
                </div>

                <a href="${pageContext.request.contextPath}/driver/create-route"
                   class="inline-flex items-center gap-2 rounded-xl bg-zinc-950 px-4 py-2 text-xs font-semibold text-white shadow-xs transition-all hover:bg-zinc-800 active:scale-[0.98]">
                    <svg class="h-3.5 w-3.5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2"><line x1="12" x2="12" y1="5" y2="19"/><line x1="5" x2="19" y1="12" y2="12"/></svg>
                    Publish ride
                </a>
            </header>

            <main class="mx-auto w-full max-w-5xl flex-1 space-y-8 p-6 lg:p-8">
                <!-- Quick Access Cards -->
                <section class="grid gap-4 sm:grid-cols-3">
                    <div class="rounded-2xl border border-zinc-200/80 bg-white p-5">
                        <p class="text-xs font-medium text-zinc-500">Route Management</p>
                        <div class="mt-2 flex items-center justify-between gap-2">
                            <a href="${pageContext.request.contextPath}/driver/routes"
                               class="text-sm font-bold text-zinc-950 underline decoration-zinc-300 underline-offset-4 hover:decoration-zinc-950">
                                View routes
                            </a>
                            <a href="${pageContext.request.contextPath}/driver/create-route"
                               class="rounded-lg bg-zinc-950 px-2.5 py-1 text-[11px] font-semibold text-white hover:bg-zinc-800">
                                New
                            </a>
                        </div>
                        <p class="mt-1.5 text-xs text-zinc-400">Create, edit, or delete trips</p>
                    </div>
                    <div class="rounded-2xl border border-zinc-200/80 bg-white p-5">
                        <p class="text-xs font-medium text-zinc-500">Active Bookings</p>
                        <p class="mt-2 text-2xl font-bold tabular-nums text-zinc-950">${activeBookingsCount}</p>
                        <p class="mt-1 text-xs text-zinc-400">
                            ${completedBookingsCount} completed ${completedBookingsCount == 1 ? 'trip' : 'trips'}
                        </p>
                    </div>
                    <div class="rounded-2xl border border-zinc-200/80 bg-white p-5">
                        <p class="text-xs font-medium text-zinc-500">Verification Status</p>
                        <div class="mt-2 flex items-center justify-between gap-2">
                            <a href="${pageContext.request.contextPath}/driver/approval-status"
                               class="text-sm font-bold text-zinc-950 underline decoration-zinc-300 underline-offset-4 hover:decoration-zinc-950">
                                Check status
                            </a>
                            <a href="${pageContext.request.contextPath}/driver/submit-documents"
                               class="rounded-lg bg-zinc-950 px-2.5 py-1 text-[11px] font-semibold text-white hover:bg-zinc-800">
                                Submit
                            </a>
                        </div>
                        <p class="mt-1.5 text-xs text-zinc-400">Required before publishing rides</p>
                    </div>
                </section>

                <!-- Published Rides -->
                <section id="routes" class="rounded-2xl border border-zinc-200/80 bg-white">
                    <div class="flex items-center justify-between border-b border-zinc-100 px-6 py-4">
                        <h2 class="text-sm font-semibold text-zinc-950">Published Rides</h2>
                        <a href="${pageContext.request.contextPath}/driver/routes"
                           class="text-xs font-semibold text-zinc-700 underline decoration-zinc-300 underline-offset-4 hover:text-zinc-950 hover:decoration-zinc-950">
                            Manage all routes
                        </a>
                    </div>
                    <div class="flex flex-col items-center justify-center px-6 py-12 text-center">
                        <p class="text-sm font-semibold text-zinc-900">Manage your travel schedule</p>
                        <p class="mt-1 max-w-sm text-xs leading-relaxed text-zinc-500">
                            View, update, or remove your posted carpool routes, or publish a new trip once your driver verification is approved by Campus Security.
                        </p>
                        <div class="mt-5 flex flex-wrap justify-center gap-2">
                            <a href="${pageContext.request.contextPath}/driver/routes"
                               class="rounded-xl border border-zinc-200 bg-white px-4 py-2 text-xs font-semibold text-zinc-700 transition-colors hover:bg-zinc-50">
                                View my routes
                            </a>
                            <a href="${pageContext.request.contextPath}/driver/create-route"
                               class="rounded-xl bg-zinc-950 px-4 py-2 text-xs font-semibold text-white transition-colors hover:bg-zinc-800">
                                Create route
                            </a>
                        </div>
                    </div>
                </section>

                <!-- Incoming Passenger Bookings -->
                <section id="requests" class="overflow-hidden rounded-2xl border border-zinc-200/80 bg-white">
                    <div class="flex items-center justify-between border-b border-zinc-100 px-6 py-4">
                        <h2 class="text-sm font-semibold text-zinc-950">Incoming Passenger Bookings</h2>
                        <span class="rounded-full px-2.5 py-0.5 text-[11px] font-semibold ${activeBookingsCount > 0 ? 'bg-emerald-50 text-emerald-700' : 'bg-zinc-100 text-zinc-600'}">
                            ${activeBookingsCount} active
                        </span>
                    </div>

                    <c:choose>
                        <c:when test="${empty incomingBookings}">
                            <div class="flex flex-col items-center justify-center px-6 py-12 text-center">
                                <div class="flex h-11 w-11 items-center justify-center rounded-full bg-zinc-100 text-zinc-400">
                                    <svg class="h-5 w-5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round">
                                        <path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M22 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/>
                                    </svg>
                                </div>
                                <p class="mt-4 text-sm font-semibold text-zinc-900">No passenger bookings yet</p>
                                <p class="mt-1 max-w-sm text-xs leading-relaxed text-zinc-500">
                                    Passenger seat reservations for your published routes will appear here with their contact details.
                                </p>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="overflow-x-auto">
                                <table class="w-full text-left text-xs">
                                    <thead class="border-b border-zinc-100 bg-zinc-50/70 text-[11px] font-semibold uppercase tracking-wider text-zinc-500">
                                        <tr>
                                            <th class="px-6 py-3.5">Passenger</th>
                                            <th class="px-6 py-3.5">Route</th>
                                            <th class="px-6 py-3.5">Schedule</th>
                                            <th class="px-6 py-3.5">Fare</th>
                                            <th class="px-6 py-3.5">Status</th>
                                        </tr>
                                    </thead>
                                    <tbody class="divide-y divide-zinc-100">
                                        <c:forEach var="b" items="${incomingBookings}">
                                            <tr class="booking-row transition-colors hover:bg-zinc-50/60">
                                                <td class="px-6 py-3.5">
                                                    <p class="font-semibold text-zinc-950">
                                                        <c:out value="${b.passengerName}"/>
                                                    </p>
                                                    <p class="mt-0.5 text-[11px] text-zinc-500">
                                                        <span class="font-mono"><c:out value="${b.passengerStudentStaffId}"/></span>
                                                        &middot; <c:out value="${b.passengerPhone}"/>
                                                    </p>
                                                </td>
                                                <td class="px-6 py-3.5">
                                                    <p class="font-semibold text-zinc-950">
                                                        <c:out value="${b.origin}"/> &rarr; <c:out value="${b.destination}"/>
                                                    </p>
                                                    <p class="mt-0.5 font-mono text-[11px] text-zinc-400">
                                                        Booking #${b.bookingId}
                                                    </p>
                                                </td>
                                                <td class="whitespace-nowrap px-6 py-3.5 text-zinc-600">
                                                    <p class="font-medium text-zinc-900"><c:out value="${b.departureDate}"/></p>
                                                    <p class="mt-0.5 text-[11px] text-zinc-500"><c:out value="${b.formattedTimeDisplay}"/></p>
                                                </td>
                                                <td class="whitespace-nowrap px-6 py-3.5 font-semibold tabular-nums text-zinc-950">
                                                    RM <fmt:formatNumber value="${b.fare}" minFractionDigits="2" maxFractionDigits="2"/>
                                                </td>
                                                <td class="whitespace-nowrap px-6 py-3.5">
                                                    <c:choose>
                                                        <c:when test="${b.status == 'Cancelled'}">
                                                            <span class="inline-flex items-center gap-1.5 rounded-full bg-red-50 px-2.5 py-0.5 text-[11px] font-semibold text-red-700">
                                                                <span class="h-1.5 w-1.5 rounded-full bg-red-500"></span>
                                                                Cancelled
                                                            </span>
                                                        </c:when>
                                                        <c:when test="${b.completedTrip}">
                                                            <span class="inline-flex items-center gap-1.5 rounded-full bg-zinc-100 px-2.5 py-0.5 text-[11px] font-semibold text-zinc-700">
                                                                <span class="h-1.5 w-1.5 rounded-full bg-zinc-500"></span>
                                                                Completed
                                                            </span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="inline-flex items-center gap-1.5 rounded-full bg-emerald-50 px-2.5 py-0.5 text-[11px] font-semibold text-emerald-700">
                                                                <span class="h-1.5 w-1.5 rounded-full bg-emerald-500"></span>
                                                                Confirmed
                                                            </span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </tbody>
                                </table>
                            </div>
                            <div class="flex flex-wrap items-center justify-between gap-3 border-t border-zinc-100 px-6 py-3 text-xs text-zinc-500">
                                <span id="pageInfo"></span>
                                <div id="pageButtons" class="flex flex-wrap items-center gap-1 rounded-full bg-zinc-100 p-1"></div>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </section>
            </main>
        </div>
    </div>

    <script>
        const sidebar = document.getElementById('sidebar');
        document.getElementById('menuToggle').addEventListener('click', () => {
            sidebar.classList.toggle('-translate-x-full');
        });

        // Pagination for incoming passenger bookings
        const rows = Array.from(document.querySelectorAll('.booking-row'));
        if (rows.length) {
            const PER_PAGE = 6;
            const pages = Math.ceil(rows.length / PER_PAGE);
            let page = 1;

            function render() {
                const start = (page - 1) * PER_PAGE;
                rows.forEach((row, i) => row.hidden = i < start || i >= start + PER_PAGE);

                document.getElementById('pageInfo').textContent = 'Showing ' + (start + 1) + ' to ' +
                    Math.min(start + PER_PAGE, rows.length) + ' of ' + rows.length + ' bookings';

                const buttons = document.getElementById('pageButtons');
                buttons.innerHTML = '';
                const addButton = (label, target, disabled) => {
                    const b = document.createElement('button');
                    b.type = 'button';
                    b.textContent = label;
                    b.disabled = disabled;
                    b.className = 'h-8 min-w-8 rounded-full px-3 font-semibold transition-colors disabled:opacity-40 ' +
                        (label === page ? 'bg-zinc-950 text-white' : 'text-zinc-600 enabled:hover:bg-white');
                    b.addEventListener('click', () => { page = target; render(); });
                    buttons.appendChild(b);
                };

                addButton('Prev', page - 1, page === 1);
                for (let n = 1; n <= pages; n++) addButton(n, n, false);
                addButton('Next', page + 1, page === pages);
            }

            render();
        }
    </script>
</body>
</html>