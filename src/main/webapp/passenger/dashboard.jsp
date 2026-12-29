<%-- 
    Document   : dashboard
    Created on : 1 Dec 2026, 5:29:44 pm
    Author     : LOQ
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core"%>
<%@taglib prefix="fmt" uri="jakarta.tags.fmt"%>
<%
    if (request.getAttribute("recentBookings") == null) {
        response.sendRedirect(request.getContextPath() + "/passenger/dashboard");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Passenger Dashboard — CampusCarpool</title>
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
                   class="flex items-center gap-3 rounded-xl bg-zinc-950 px-3.5 py-2.5 text-white">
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
                    <h1 class="text-base font-semibold tracking-tight text-zinc-950">Passenger Workspace</h1>
                </div>
                <div class="inline-flex items-center gap-2 rounded-full border border-zinc-200 bg-white px-3 py-1 text-xs font-medium text-zinc-600">
                    <span class="relative flex h-2 w-2">
                        <span class="absolute inline-flex h-full w-full animate-ping rounded-full bg-emerald-400 opacity-75"></span>
                        <span class="relative inline-flex h-2 w-2 rounded-full bg-emerald-500"></span>
                    </span>
                    Session active
                </div>
            </header>

            <main class="mx-auto w-full max-w-5xl flex-1 space-y-8 p-6 lg:p-8">
                <!-- Quick Search Bar Wired to SearchRoutesServlet -->
                <section id="find-ride" class="rounded-2xl border border-zinc-200/80 bg-white p-6 shadow-2xs">
                    <div class="mb-4 flex items-center justify-between">
                        <div>
                            <h2 class="text-sm font-semibold text-zinc-950">Find an upcoming ride</h2>
                            <p class="mt-0.5 text-xs text-zinc-500">Filter available campus routes by pickup point, destination, and date.</p>
                        </div>
                        <a href="${pageContext.request.contextPath}/passenger/routes" class="text-xs font-semibold text-zinc-950 hover:underline">
                            Browse all (<span class="route-count">&ndash;</span>) &rarr;
                        </a>
                    </div>
                    <form action="${pageContext.request.contextPath}/passenger/routes" method="GET" class="grid gap-3 md:grid-cols-12">
                        <input type="hidden" name="action" value="search">
                        <div class="md:col-span-4">
                            <input type="text" name="origin" placeholder="Pickup location" required
                                   class="w-full rounded-xl border border-zinc-200 bg-zinc-50/50 px-3.5 py-2.5 text-sm text-zinc-950 placeholder:text-zinc-400 focus:border-zinc-950 focus:bg-white focus:outline-none">
                        </div>
                        <div class="md:col-span-4">
                            <input type="text" name="destination" placeholder="Destination" required
                                   class="w-full rounded-xl border border-zinc-200 bg-zinc-50/50 px-3.5 py-2.5 text-sm text-zinc-950 placeholder:text-zinc-400 focus:border-zinc-950 focus:bg-white focus:outline-none">
                        </div>
                        <div class="md:col-span-2">
                            <input type="date" name="date" required
                                   class="w-full rounded-xl border border-zinc-200 bg-zinc-50/50 px-3.5 py-2.5 text-sm text-zinc-700 focus:border-zinc-950 focus:bg-white focus:outline-none">
                        </div>
                        <div class="md:col-span-2">
                            <button type="submit"
                                    class="w-full rounded-xl bg-zinc-950 px-4 py-2.5 text-sm font-semibold text-white transition-all hover:bg-zinc-800 active:scale-[0.98]">
                                Search
                            </button>
                        </div>
                    </form>
                </section>

                <!-- KPI Strip -->
                <section class="grid gap-4 sm:grid-cols-3">
                    <div class="rounded-2xl border border-zinc-200/80 bg-white p-5">
                        <p class="text-xs font-medium text-zinc-500">Upcoming Bookings</p>
                        <p class="mt-2 text-2xl font-bold tabular-nums text-zinc-950">${upcomingCount}</p>
                        <p class="mt-1 text-xs text-zinc-400">Confirmed active seats</p>
                    </div>
                    <div class="rounded-2xl border border-zinc-200/80 bg-white p-5">
                        <p class="text-xs font-medium text-zinc-500">Completed Trips</p>
                        <p class="mt-2 text-2xl font-bold tabular-nums text-zinc-950">${completedCount}</p>
                        <p class="mt-1 text-xs text-zinc-400">Past shared rides</p>
                    </div>
                    <a href="${pageContext.request.contextPath}/passenger/routes"
                       class="block rounded-2xl border border-zinc-200/80 bg-white p-5 transition-colors hover:border-zinc-400">
                        <p class="text-xs font-medium text-zinc-500">Available Routes</p>
                        <p class="route-count mt-2 text-2xl font-bold tabular-nums text-emerald-600">&ndash;</p>
                        <p class="mt-1 text-xs text-zinc-400">Open for booking now &rarr;</p>
                    </a>
                </section>

                <!-- Recent Bookings Panel -->
                <section id="bookings" class="overflow-hidden rounded-2xl border border-zinc-200/80 bg-white">
                    <div class="flex items-center justify-between border-b border-zinc-100 px-6 py-4">
                        <h2 class="text-sm font-semibold text-zinc-950">Your Ride Bookings</h2>
                        <a href="${pageContext.request.contextPath}/passenger/bookings" class="text-xs font-semibold text-zinc-700 hover:text-zinc-950">
                            View all &rarr;
                        </a>
                    </div>

                    <c:choose>
                        <c:when test="${empty recentBookings}">
                            <div class="flex flex-col items-center justify-center px-6 py-14 text-center">
                                <div class="flex h-11 w-11 items-center justify-center rounded-full bg-zinc-100 text-zinc-400">
                                    <svg class="h-5 w-5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round">
                                        <path d="M19 17h2c.6 0 1-.4 1-1v-3c0-.9-.7-1.7-1.5-1.9C18.7 10.6 16 10 16 10s-1.3-1.4-2.2-2.3c-.5-.4-1.1-.7-1.8-.7H5c-.6 0-1.1.4-1.4.9l-1.4 2.9A3.7 3.7 0 0 0 2 12v4c0 .6.4 1 1 1h2"/>
                                        <circle cx="7" cy="17" r="2"/><path d="M9 17h6"/><circle cx="17" cy="17" r="2"/>
                                    </svg>
                                </div>
                                <p class="mt-4 text-sm font-semibold text-zinc-900">No active ride bookings</p>
                                <p class="mt-1 max-w-sm text-xs leading-relaxed text-zinc-500">
                                    Search for an available campus route above to reserve your seat.
                                </p>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="overflow-x-auto">
                                <table class="w-full text-left text-xs">
                                    <thead class="border-b border-zinc-100 bg-zinc-50/70 text-[11px] font-semibold uppercase tracking-wider text-zinc-500">
                                        <tr>
                                            <th class="px-6 py-3.5">Route</th>
                                            <th class="px-6 py-3.5">Schedule</th>
                                            <th class="px-6 py-3.5">Fare</th>
                                            <th class="px-6 py-3.5">Status</th>
                                            <th class="px-6 py-3.5 text-right">Action</th>
                                        </tr>
                                    </thead>
                                    <tbody class="divide-y divide-zinc-100">
                                        <c:forEach var="b" items="${recentBookings}">
                                            <tr class="booking-row">
                                                <td class="px-6 py-3.5 font-semibold text-zinc-950">
                                                    <c:out value="${b.origin}"/> &rarr; <c:out value="${b.destination}"/>
                                                </td>
                                                <td class="px-6 py-3.5 text-zinc-600">
                                                    <c:out value="${b.departureDate}"/> &middot; <c:out value="${b.formattedTimeDisplay}"/>
                                                </td>
                                                <td class="px-6 py-3.5 font-semibold tabular-nums text-zinc-950">
                                                    RM <fmt:formatNumber value="${b.fare}" minFractionDigits="2" maxFractionDigits="2"/>
                                                </td>
                                                <td class="px-6 py-3.5">
                                                    <span class="rounded-full px-2.5 py-0.5 text-[11px] font-semibold ${b.status == 'Confirmed' ? 'bg-emerald-50 text-emerald-700' : 'bg-red-50 text-red-700'}">
                                                        <c:out value="${b.status}"/>
                                                    </span>
                                                </td>
                                                <td class="px-6 py-3.5 text-right">
                                                    <a href="${pageContext.request.contextPath}/passenger/route-details?id=${b.routeId}"
                                                       class="font-semibold text-zinc-900 hover:underline">
                                                        View
                                                    </a>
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

        // A ride is gone once its date AND departure time have passed
        function hasLeft(row) {
            const date = row.dataset.date.slice(0, 10).split('-').map(Number);
            const text = row.cells[2].querySelectorAll('p')[1].textContent;
            const t = text.match(/(\d{1,2})[:.](\d{2})(?::\d{2})?\s*([ap]\.?m)?/i);
            let hour = 23, minute = 59; // unreadable time: keep it until the day ends
            if (t) {
                hour = Number(t[1]);
                minute = Number(t[2]);
                if (t[3]) hour = hour % 12 + (t[3][0].toLowerCase() === 'p' ? 12 : 0);
            }
            return new Date(date[0], date[1] - 1, date[2], hour, minute) < new Date();
        }

        // Count upcoming routes by reading the Find a Ride page (screen only)
        fetch('${pageContext.request.contextPath}/passenger/routes')
            .then(response => {
                if (!response.ok || response.redirected) throw new Error('Routes not loaded');
                return response.text();
            })
            .then(html => {
                const page = new DOMParser().parseFromString(html, 'text/html');
                const count = Array.from(page.querySelectorAll('.ride-row'))
                    .filter(row => !hasLeft(row)).length;
                document.querySelectorAll('.route-count').forEach(el => el.textContent = count);
            })
            .catch(error => console.error(error));

        // Pagination for bookings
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
