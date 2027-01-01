<%-- 
    Document   : myBookings
    Created on : 11 Dec 2026, 4:06:17 pm
    Author     : LOQ
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core"%>
<%@taglib prefix="fmt" uri="jakarta.tags.fmt"%>
<%
    if (request.getAttribute("bookings") == null) {
        response.sendRedirect(request.getContextPath() + "/passenger/bookings");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Bookings — CampusCarpool</title>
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
        <aside id="sidebar" class="fixed inset-y-0 left-0 z-40 flex w-64 -translate-x-full flex-col overflow-y-auto border-r border-zinc-200/80 bg-white transition-transform duration-200 lg:sticky lg:top-0 lg:h-screen lg:shrink-0 lg:translate-x-0">
            <div class="flex h-16 shrink-0 items-center gap-2.5 border-b border-zinc-100 px-6">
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
                   class="flex items-center gap-3 rounded-xl px-3.5 py-2.5 text-zinc-600 transition-colors hover:bg-zinc-100 hover:text-zinc-950">
                    <svg class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <circle cx="11" cy="11" r="8"/><path d="m21 21-4.3-4.3"/>
                    </svg>
                    Find a Ride
                </a>
                <a href="${pageContext.request.contextPath}/passenger/bookings"
                   class="flex items-center gap-3 rounded-xl bg-zinc-950 px-3.5 py-2.5 text-white">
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
                    <h1 class="text-base font-semibold tracking-tight text-zinc-950">My Bookings</h1>
                </div>
                <a href="${pageContext.request.contextPath}/passenger/routes"
                   class="inline-flex items-center gap-2 rounded-xl bg-zinc-950 px-4 py-2 text-xs font-semibold text-white transition-all hover:bg-zinc-800">
                    Find a Ride
                </a>
            </header>

            <main class="mx-auto w-full max-w-5xl flex-1 space-y-6 p-6 lg:p-8">
                <div class="flex flex-wrap items-end justify-between gap-4">
                    <div>
                        <h2 class="text-xl font-bold tracking-tight text-zinc-950">Ride Reservations</h2>
                        <p class="mt-1 text-sm text-zinc-500">
                            Track your confirmed carpool seats or cancel upcoming trips at least 1 hour before departure.
                        </p>
                    </div>
                    <c:if test="${not empty bookings}">
                        <label class="flex items-center gap-2 rounded-xl border border-zinc-200 bg-white py-1 pl-3.5 pr-2 text-xs font-medium text-zinc-500 shadow-2xs">
                            Sort by
                            <select id="sortBy" class="cursor-pointer rounded-lg bg-transparent py-1.5 text-sm font-semibold text-zinc-950">
                                <option value="newest">Newest date</option>
                                <option value="oldest">Oldest date</option>
                            </select>
                        </label>
                    </c:if>
                </div>

                <c:if test="${not empty successMessage}">
                    <div class="flex items-start gap-3 rounded-2xl border border-emerald-200 bg-emerald-50 px-4 py-3.5 text-sm text-emerald-800">
                        <svg class="mt-0.5 h-4 w-4 shrink-0 text-emerald-600" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                            <path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"/><polyline points="22 4 12 14.01 9 11.01"/>
                        </svg>
                        <span class="font-medium"><c:out value="${successMessage}"/></span>
                    </div>
                </c:if>

                <c:if test="${not empty errorMessage}">
                    <div class="flex items-start gap-3 rounded-2xl border border-red-200 bg-red-50 px-4 py-3.5 text-sm text-red-800">
                        <svg class="mt-0.5 h-4 w-4 shrink-0 text-red-600" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                            <circle cx="12" cy="12" r="10"/><line x1="12" x2="12" y1="8" y2="12"/><line x1="12" x2="12.01" y1="16" y2="16"/>
                        </svg>
                        <span class="font-medium"><c:out value="${errorMessage}"/></span>
                    </div>
                </c:if>

                <c:choose>
                    <c:when test="${empty bookings}">
                        <div class="rounded-2xl border border-zinc-200/80 bg-white p-12 text-center">
                            <h3 class="text-base font-semibold text-zinc-950">No bookings yet</h3>
                            <p class="mx-auto mt-1.5 max-w-sm text-xs leading-relaxed text-zinc-500">
                                You haven't reserved any campus carpool rides yet. Browse available routes to book your seat.
                            </p>
                            <a href="${pageContext.request.contextPath}/passenger/routes"
                               class="mt-6 inline-flex items-center gap-2 rounded-xl bg-zinc-950 px-5 py-2.5 text-xs font-semibold text-white transition-all hover:bg-zinc-800">
                                Browse Available Routes
                            </a>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="overflow-hidden rounded-2xl border border-zinc-200/80 bg-white shadow-xs">
                            <div class="overflow-x-auto">
                                <table class="w-full text-left text-sm">
                                    <thead class="border-b border-zinc-100 bg-zinc-50/70 text-[11px] font-semibold uppercase tracking-wider text-zinc-500">
                                        <tr>
                                            <th class="px-6 py-3.5">Booking</th>
                                            <th class="px-6 py-3.5">Route &amp; Driver</th>
                                            <th class="px-6 py-3.5">Schedule</th>
                                            <th class="px-6 py-3.5">Fare</th>
                                            <th class="px-6 py-3.5">Status</th>
                                            <th class="px-6 py-3.5 text-right">Actions</th>
                                        </tr>
                                    </thead>
                                    <tbody class="divide-y divide-zinc-100">
                                        <c:forEach var="b" items="${bookings}">
                                            <tr class="booking-row transition-colors hover:bg-zinc-50/60"
                                                data-date="<c:out value='${b.departureDate}'/>T<c:out value='${b.departureTime}'/>"
                                                data-id="${b.bookingId}">
                                                <td class="whitespace-nowrap px-6 py-4 font-mono text-xs font-semibold text-zinc-700">
                                                    #${b.bookingId}
                                                </td>
                                                <td class="px-6 py-4">
                                                    <p class="font-semibold text-zinc-950">
                                                        <c:out value="${b.origin}"/> &rarr; <c:out value="${b.destination}"/>
                                                    </p>
                                                    <p class="mt-0.5 text-xs text-zinc-500">
                                                        Driver: <c:out value="${b.driverName}"/> (<c:out value="${b.driverPhone}"/>)
                                                        <c:if test="${not empty b.vehiclePlateNumber}">
                                                            &middot; <span class="font-mono"><c:out value="${b.vehiclePlateNumber}"/></span>
                                                        </c:if>
                                                    </p>
                                                </td>
                                                <td class="whitespace-nowrap px-6 py-4">
                                                    <p class="font-medium text-zinc-900"><c:out value="${b.departureDate}"/></p>
                                                    <p class="mt-0.5 text-xs text-zinc-500"><c:out value="${b.formattedTimeDisplay}"/></p>
                                                </td>
                                                <td class="whitespace-nowrap px-6 py-4 font-semibold tabular-nums text-zinc-950">
                                                    RM <fmt:formatNumber value="${b.fare}" minFractionDigits="2" maxFractionDigits="2"/>
                                                </td>
                                                <td class="whitespace-nowrap px-6 py-4">
                                                    <c:choose>
                                                        <c:when test="${b.status == 'Cancelled'}">
                                                            <span class="inline-flex items-center gap-1.5 rounded-full bg-red-50 px-2.5 py-1 text-xs font-semibold text-red-700">
                                                                <span class="h-1.5 w-1.5 rounded-full bg-red-500"></span>
                                                                Cancelled
                                                            </span>
                                                        </c:when>
                                                        <c:when test="${b.completedTrip}">
                                                            <span class="inline-flex items-center gap-1.5 rounded-full bg-zinc-100 px-2.5 py-1 text-xs font-semibold text-zinc-700">
                                                                <span class="h-1.5 w-1.5 rounded-full bg-zinc-500"></span>
                                                                Completed
                                                            </span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="inline-flex items-center gap-1.5 rounded-full bg-emerald-50 px-2.5 py-1 text-xs font-semibold text-emerald-700">
                                                                <span class="h-1.5 w-1.5 rounded-full bg-emerald-500"></span>
                                                                Confirmed
                                                            </span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td class="whitespace-nowrap px-6 py-4 text-right">
                                                    <div class="inline-flex items-center justify-end gap-2">
                                                        <a href="${pageContext.request.contextPath}/passenger/route-details?id=${b.routeId}"
                                                           class="rounded-xl border border-zinc-200 bg-white px-3 py-1.5 text-xs font-semibold text-zinc-700 transition-colors hover:bg-zinc-50 hover:text-zinc-950">
                                                            Details
                                                        </a>
                                                        <c:choose>
                                                            <c:when test="${b.cancellable}">
                                                                <button type="button"
                                                                        data-booking-id="${b.bookingId}"
                                                                        data-route-label="<c:out value='${b.origin} to ${b.destination}'/>"
                                                                        data-route-schedule="<c:out value='${b.departureDate} at ${b.formattedTimeDisplay}'/>"
                                                                        class="cancel-booking-btn rounded-xl border border-red-200 bg-red-50/70 px-3 py-1.5 text-xs font-semibold text-red-700 transition-colors hover:bg-red-100">
                                                                    Cancel
                                                                </button>
                                                            </c:when>
                                                            <c:when test="${b.status == 'Confirmed' and not b.completedTrip}">
                                                                <span class="rounded-xl border border-zinc-200 bg-zinc-50 px-3 py-1.5 text-xs font-medium text-zinc-400"
                                                                      title="Cancellation is only allowed at least 1 hour before departure">
                                                                    Cutoff passed
                                                                </span>
                                                            </c:when>
                                                        </c:choose>
                                                    </div>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </tbody>
                                </table>
                            </div>
                        </div>

                        <div class="flex flex-wrap items-center justify-between gap-3 rounded-2xl border border-zinc-200/80 bg-white px-4 py-3 text-xs text-zinc-500">
                            <span id="pageInfo"></span>
                            <div id="pageButtons" class="flex flex-wrap items-center gap-1 rounded-full bg-zinc-100 p-1"></div>
                        </div>
                    </c:otherwise>
                </c:choose>
            </main>
        </div>
    </div>

    <!-- UC12: Cancel Booking Confirmation Modal -->
    <div id="cancelModal" class="fixed inset-0 z-50 hidden items-center justify-center bg-zinc-950/40 p-4 backdrop-blur-xs">
        <div class="w-full max-w-md rounded-2xl border border-zinc-200 bg-white p-6 shadow-2xl">
            <div class="flex items-start justify-between gap-4">
                <div>
                    <h3 class="text-base font-semibold text-zinc-950">Cancel this booking?</h3>
                    <p class="mt-1 text-xs leading-relaxed text-zinc-500">
                        Your reserved seat will be released back to other passengers. Cancellations are only allowed at least 1 hour before departure.
                    </p>
                </div>
                <button type="button" id="closeCancelModal" class="rounded-lg p-1 text-zinc-400 hover:bg-zinc-100 hover:text-zinc-700" aria-label="Close modal">
                    <svg class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><line x1="18" x2="6" y1="6" y2="18"/><line x1="6" x2="18" y1="6" y2="18"/></svg>
                </button>
            </div>

            <div class="mt-4 rounded-xl border border-zinc-100 bg-zinc-50 px-4 py-3">
                <p id="cancelRouteLabel" class="text-sm font-semibold text-zinc-950"></p>
                <p id="cancelRouteSchedule" class="mt-0.5 text-xs text-zinc-500"></p>
            </div>

            <form action="${pageContext.request.contextPath}/passenger/cancel-booking" method="POST" class="mt-6 flex items-center justify-end gap-2">
                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                <input type="hidden" name="bookingId" id="cancelBookingIdInput" value="">
                <button type="button" id="dismissCancelModal"
                        class="rounded-xl border border-zinc-200 px-4 py-2 text-xs font-semibold text-zinc-700 transition-colors hover:bg-zinc-50">
                    Keep Booking
                </button>
                <button type="submit"
                        class="rounded-xl bg-red-600 px-4 py-2 text-xs font-semibold text-white transition-colors hover:bg-red-700">
                    Confirm Cancellation
                </button>
            </form>
        </div>
    </div>

    <script>
        const sidebar = document.getElementById('sidebar');
        document.getElementById('menuToggle').addEventListener('click', () => {
            sidebar.classList.toggle('-translate-x-full');
        });

        const cancelModal = document.getElementById('cancelModal');
        const cancelBookingIdInput = document.getElementById('cancelBookingIdInput');
        const cancelRouteLabel = document.getElementById('cancelRouteLabel');
        const cancelRouteSchedule = document.getElementById('cancelRouteSchedule');

        const toggleCancelModal = (show) => {
            cancelModal.classList.toggle('hidden', !show);
            cancelModal.classList.toggle('flex', show);
        };

        document.querySelectorAll('.cancel-booking-btn').forEach((btn) => {
            btn.addEventListener('click', () => {
                cancelBookingIdInput.value = btn.dataset.bookingId;
                cancelRouteLabel.textContent = btn.dataset.routeLabel;
                cancelRouteSchedule.textContent = btn.dataset.routeSchedule;
                toggleCancelModal(true);
            });
        });

        document.getElementById('closeCancelModal').addEventListener('click', () => toggleCancelModal(false));
        document.getElementById('dismissCancelModal').addEventListener('click', () => toggleCancelModal(false));

        // Sorting and pagination (screen only)
        const rows = Array.from(document.querySelectorAll('.booking-row'));
        if (rows.length) {
            const PER_PAGE = 6;
            const sortBy = document.getElementById('sortBy');
            const tbody = rows[0].parentElement;
            let page = 1;

            function render() {
                const direction = sortBy.value === 'oldest' ? 1 : -1;
                rows.sort((a, b) => direction *
                    (a.dataset.date.localeCompare(b.dataset.date) || a.dataset.id - b.dataset.id));

                const pages = Math.ceil(rows.length / PER_PAGE);
                const start = (page - 1) * PER_PAGE;

                rows.forEach((row, i) => {
                    tbody.appendChild(row);
                    row.hidden = i < start || i >= start + PER_PAGE;
                });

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

            sortBy.addEventListener('change', () => { page = 1; render(); });
            render();
        }
    </script>
</body>
</html>
