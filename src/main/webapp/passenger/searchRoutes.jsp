<%-- 
    Document   : searchRoutes
    Created on : 11 Dec 2026, 4:05:02 pm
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
    <title>Find a Ride — CampusCarpool</title>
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
                    <h1 class="text-base font-semibold tracking-tight text-zinc-950">Find a Ride</h1>
                </div>
                <a href="${pageContext.request.contextPath}/passenger/bookings"
                   class="inline-flex items-center gap-2 rounded-xl border border-zinc-200 bg-white px-3.5 py-2 text-xs font-semibold text-zinc-700 transition-colors hover:bg-zinc-50 hover:text-zinc-950">
                    My Bookings
                </a>
            </header>

            <main class="mx-auto w-full max-w-5xl flex-1 space-y-6 p-6 lg:p-8">
                <div class="flex flex-wrap items-end justify-between gap-4">
                    <div>
                        <h2 class="text-xl font-bold tracking-tight text-zinc-950">Available Campus Routes</h2>
                        <p class="mt-1 text-sm text-zinc-500">
                            Browse verified driver routes or filter by pickup point, destination, and travel date.
                        </p>
                    </div>
                    <c:if test="${not empty routes}">
                        <label class="flex items-center gap-2 rounded-xl border border-zinc-200 bg-white py-1 pl-3.5 pr-2 text-xs font-medium text-zinc-500 shadow-2xs">
                            Sort by
                            <select id="sortBy" class="cursor-pointer rounded-lg bg-transparent py-1.5 text-sm font-semibold text-zinc-950">
                                <option value="date">Earliest date</option>
                                <option value="fare">Lowest fare</option>
                                <option value="seats">Most seats</option>
                            </select>
                        </label>
                    </c:if>
                </div>

                <!-- UC9: Search Form -->
                <section class="rounded-2xl border border-zinc-200/80 bg-white p-6 shadow-2xs">
                    <form action="${pageContext.request.contextPath}/passenger/routes" method="GET" class="grid gap-3 md:grid-cols-12">
                        <input type="hidden" name="action" value="search">
                        <div class="md:col-span-4">
                            <label class="mb-1.5 block text-[11px] font-semibold uppercase tracking-wider text-zinc-500">Pickup Location</label>
                            <input type="text" name="origin" value="<c:out value='${searchOrigin}'/>" placeholder="e.g., UiTM Kampus Kuala Terengganu"
                                   class="w-full rounded-xl border border-zinc-200 bg-zinc-50/50 px-3.5 py-2.5 text-sm text-zinc-950 placeholder:text-zinc-400 focus:border-zinc-950 focus:bg-white focus:outline-none">
                        </div>
                        <div class="md:col-span-4">
                            <label class="mb-1.5 block text-[11px] font-semibold uppercase tracking-wider text-zinc-500">Destination</label>
                            <input type="text" name="destination" value="<c:out value='${searchDestination}'/>" placeholder="e.g., Kuala Ibai or Kuantan"
                                   class="w-full rounded-xl border border-zinc-200 bg-zinc-50/50 px-3.5 py-2.5 text-sm text-zinc-950 placeholder:text-zinc-400 focus:border-zinc-950 focus:bg-white focus:outline-none">
                        </div>
                        <div class="md:col-span-2">
                            <label class="mb-1.5 block text-[11px] font-semibold uppercase tracking-wider text-zinc-500">Travel Date</label>
                            <input type="date" name="date" value="<c:out value='${searchDate}'/>"
                                   class="w-full rounded-xl border border-zinc-200 bg-zinc-50/50 px-3.5 py-2.5 text-sm text-zinc-700 focus:border-zinc-950 focus:bg-white focus:outline-none">
                        </div>
                        <div class="flex items-end gap-2 md:col-span-2">
                            <button type="submit"
                                    class="w-full rounded-xl bg-zinc-950 px-4 py-2.5 text-sm font-semibold text-white transition-all hover:bg-zinc-800 active:scale-[0.98]">
                                Search
                            </button>
                        </div>
                    </form>

                    <c:if test="${isFiltered}">
                        <div class="mt-4 flex items-center justify-between border-t border-zinc-100 pt-3 text-xs">
                            <span class="text-zinc-500">Showing filtered search results</span>
                            <a href="${pageContext.request.contextPath}/passenger/routes" class="font-semibold text-zinc-950 underline-offset-4 hover:underline">
                                Reset &amp; show all routes
                            </a>
                        </div>
                    </c:if>
                </section>

                <c:if test="${not empty errorMessage}">
                    <div class="flex items-start gap-3 rounded-2xl border border-red-200 bg-red-50 px-4 py-3.5 text-sm text-red-800">
                        <svg class="mt-0.5 h-4 w-4 shrink-0 text-red-600" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                            <circle cx="12" cy="12" r="10"/><line x1="12" x2="12" y1="8" y2="12"/><line x1="12" x2="12.01" y1="16" y2="16"/>
                        </svg>
                        <span class="font-medium"><c:out value="${errorMessage}"/></span>
                    </div>
                </c:if>

                <c:choose>
                    <c:when test="${empty routes}">
                        <!-- UC9 Ex1: No routes found -->
                        <div class="rounded-2xl border border-zinc-200/80 bg-white p-12 text-center">
                            <div class="mx-auto flex h-12 w-12 items-center justify-center rounded-2xl bg-zinc-100 text-zinc-600">
                                <svg class="h-6 w-6" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                                    <circle cx="11" cy="11" r="8"/><path d="m21 21-4.3-4.3"/>
                                </svg>
                            </div>
                            <h3 class="mt-4 text-base font-semibold text-zinc-950">
                                <c:out value="${not empty emptyMessage ? emptyMessage : 'No routes found'}"/>
                            </h3>
                            <p class="mx-auto mt-1.5 max-w-sm text-xs leading-relaxed text-zinc-500">
                                No active routes match your criteria right now. Try adjusting your pickup location, destination, or travel date.
                            </p>
                            <c:if test="${isFiltered}">
                                <a href="${pageContext.request.contextPath}/passenger/routes"
                                   class="mt-6 inline-flex items-center gap-2 rounded-xl bg-zinc-950 px-5 py-2.5 text-xs font-semibold text-white transition-all hover:bg-zinc-800">
                                    View all available routes
                                </a>
                            </c:if>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div id="rideCard" class="overflow-hidden rounded-2xl border border-zinc-200/80 bg-white shadow-xs">
                            <div class="overflow-x-auto">
                                <table class="w-full text-left text-sm">
                                    <thead class="border-b border-zinc-100 bg-zinc-50/70 text-[11px] font-semibold uppercase tracking-wider text-zinc-500">
                                        <tr>
                                            <th class="px-6 py-3.5">Route</th>
                                            <th class="px-6 py-3.5">Driver &amp; Vehicle</th>
                                            <th class="px-6 py-3.5">Schedule</th>
                                            <th class="px-6 py-3.5">Available Seats</th>
                                            <th class="px-6 py-3.5">Fare</th>
                                            <th class="px-6 py-3.5 text-right">Action</th>
                                        </tr>
                                    </thead>
                                    <tbody class="divide-y divide-zinc-100">
                                        <c:forEach var="route" items="${routes}">
                                            <tr class="ride-row transition-colors hover:bg-zinc-50/60"
                                                data-date="<c:out value='${route.departureDate}'/>"
                                                data-fare="${route.fare}" data-seats="${route.availableSeats}">
                                                <td class="px-6 py-4">
                                                    <p class="font-semibold text-zinc-950"><c:out value="${route.origin}"/></p>
                                                    <p class="mt-0.5 text-xs text-zinc-500">to <c:out value="${route.destination}"/></p>
                                                </td>
                                                <td class="px-6 py-4">
                                                    <p class="font-medium text-zinc-900"><c:out value="${route.driverName}"/></p>
                                                    <p class="mt-0.5 text-xs text-zinc-500">
                                                        <c:out value="${not empty route.vehicleModel ? route.vehicleModel : 'Verified Vehicle'}"/>
                                                        <c:if test="${not empty route.vehiclePlateNumber}">
                                                            &middot; <span class="font-mono text-[11px] text-zinc-700"><c:out value="${route.vehiclePlateNumber}"/></span>
                                                        </c:if>
                                                    </p>
                                                </td>
                                                <td class="whitespace-nowrap px-6 py-4">
                                                    <p class="font-medium text-zinc-900"><c:out value="${route.departureDate}"/></p>
                                                    <p class="mt-0.5 text-xs text-zinc-500"><c:out value="${route.formattedTimeDisplay}"/></p>
                                                </td>
                                                <td class="whitespace-nowrap px-6 py-4">
                                                    <span class="inline-flex items-center gap-1.5 rounded-full bg-emerald-50 px-2.5 py-1 text-xs font-semibold tabular-nums text-emerald-700">
                                                        <span class="h-1.5 w-1.5 rounded-full bg-emerald-500"></span>
                                                        ${route.availableSeats} of ${route.totalSeats} left
                                                    </span>
                                                </td>
                                                <td class="whitespace-nowrap px-6 py-4 font-semibold tabular-nums text-zinc-950">
                                                    RM <fmt:formatNumber value="${route.fare}" minFractionDigits="2" maxFractionDigits="2"/>
                                                </td>
                                                <td class="whitespace-nowrap px-6 py-4 text-right">
                                                    <a href="${pageContext.request.contextPath}/passenger/route-details?id=${route.routeId}"
                                                       class="inline-flex items-center gap-1.5 rounded-xl bg-zinc-950 px-3.5 py-2 text-xs font-semibold text-white transition-all hover:bg-zinc-800 active:scale-[0.98]">
                                                        View &amp; Book
                                                    </a>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </tbody>
                                </table>
                            </div>
                        </div>

                        <p id="noMatch" hidden class="rounded-2xl border border-zinc-200 bg-white p-8 text-center text-sm text-zinc-500">
                            No upcoming rides right now. Try a different search.
                        </p>
                        <div id="pager" class="flex flex-wrap items-center justify-between gap-3 rounded-2xl border border-zinc-200/80 bg-white px-4 py-3 text-xs text-zinc-500">
                            <span id="pageInfo"></span>
                            <div id="pageButtons" class="flex flex-wrap items-center gap-1 rounded-full bg-zinc-100 p-1"></div>
                        </div>
                    </c:otherwise>
                </c:choose>
            </main>
        </div>
    </div>

    <script>
        const sidebar = document.getElementById('sidebar');
        document.getElementById('menuToggle').addEventListener('click', () => {
            sidebar.classList.toggle('-translate-x-full');
        });

        // Note: avoid JavaScript template literals here, JSP would read them as EL
        const allRows = Array.from(document.querySelectorAll('.ride-row'));
        if (allRows.length) {
            const PER_PAGE = 6;
            const byId = id => document.getElementById(id);
            const tbody = allRows[0].parentElement;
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

            // Hide rides that have already departed
            const upcoming = allRows.filter(row => {
                const past = hasLeft(row);
                row.hidden = past;
                return !past;
            });

            let page = 1;

            function render() {
                const sort = byId('sortBy').value;
                const list = upcoming.slice();

                list.sort((a, b) => {
                    if (sort === 'fare') return a.dataset.fare - b.dataset.fare;
                    if (sort === 'seats') return b.dataset.seats - a.dataset.seats;
                    return a.dataset.date.localeCompare(b.dataset.date);
                });

                const pages = Math.max(1, Math.ceil(list.length / PER_PAGE));
                page = Math.min(page, pages);
                const start = (page - 1) * PER_PAGE;

                upcoming.forEach(row => row.hidden = true);
                list.forEach((row, i) => {
                    tbody.appendChild(row);
                    row.hidden = i < start || i >= start + PER_PAGE;
                });

                byId('rideCard').hidden = list.length === 0;
                byId('noMatch').hidden = list.length > 0;
                byId('pager').hidden = list.length === 0;
                byId('pageInfo').textContent = 'Showing ' + (start + 1) + ' to ' +
                    Math.min(start + PER_PAGE, list.length) + ' of ' + list.length + ' rides';

                const buttons = byId('pageButtons');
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

            byId('sortBy').addEventListener('change', () => { page = 1; render(); });
            render();
        }
    </script>
</body>
</html>
