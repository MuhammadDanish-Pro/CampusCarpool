<%-- 
    Document   : viewRoutes
    Created on : 9 Dec 2026, 3:19:04 pm
    Author     : LOQ
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core"%>
<%@taglib prefix="fmt" uri="jakarta.tags.fmt"%>
<%
    if (request.getAttribute("routes") == null) {
        response.sendRedirect(request.getContextPath() + "/driver/routes");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Routes — CampusCarpool</title>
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
                   class="flex items-center gap-3 rounded-xl px-3.5 py-2.5 text-zinc-600 transition-colors hover:bg-zinc-100 hover:text-zinc-950">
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
                   class="flex items-center gap-3 rounded-xl bg-zinc-950 px-3.5 py-2.5 text-white">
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
                        <c:out value="${not empty sessionScope.user.fullName ? sessionScope.user.fullName : 'Driver'}"/>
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
                    <h1 class="text-base font-semibold tracking-tight text-zinc-950">Published Rides</h1>
                </div>

                <a href="${pageContext.request.contextPath}/driver/create-route"
                   class="inline-flex items-center gap-2 rounded-xl bg-zinc-950 px-4 py-2 text-xs font-semibold text-white shadow-xs transition-all hover:bg-zinc-800 active:scale-[0.98]">
                    <svg class="h-3.5 w-3.5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2"><line x1="12" x2="12" y1="5" y2="19"/><line x1="5" x2="19" y1="12" y2="12"/></svg>
                    Create route
                </a>
            </header>

            <main class="mx-auto w-full max-w-5xl flex-1 space-y-6 p-6 lg:p-8">
                <div class="flex flex-wrap items-end justify-between gap-4">
                    <div>
                        <h2 class="text-xl font-bold tracking-tight text-zinc-950">My Carpool Routes</h2>
                        <p class="mt-1 text-sm text-zinc-500">
                            Manage your posted travel routes, monitor available seats, or update trip schedules.
                        </p>
                    </div>
                    <c:if test="${not empty routes}">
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
                    <c:when test="${empty routes}">
                        <!-- UC6 Ex1: No routes found -->
                        <div class="rounded-2xl border border-zinc-200/80 bg-white p-12 text-center">
                            <div class="mx-auto flex h-12 w-12 items-center justify-center rounded-2xl bg-zinc-100 text-zinc-600">
                                <svg class="h-6 w-6" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                                    <circle cx="6" cy="19" r="3"/><path d="M9 19h8.5a3.5 3.5 0 0 0 0-7h-11a3.5 3.5 0 0 1 0-7H15"/><circle cx="18" cy="5" r="3"/>
                                </svg>
                            </div>
                            <h3 class="mt-4 text-base font-semibold text-zinc-950">
                                <c:out value="${emptyMessage}"/>
                            </h3>
                            <p class="mx-auto mt-1.5 max-w-sm text-xs leading-relaxed text-zinc-500">
                                You have not posted any travel routes yet. Once verified by Campus Security, create a route to share seats with campus passengers.
                            </p>
                            <a href="${pageContext.request.contextPath}/driver/create-route"
                               class="mt-6 inline-flex items-center gap-2 rounded-xl bg-zinc-950 px-5 py-2.5 text-xs font-semibold text-white transition-all hover:bg-zinc-800">
                                Create your first route
                            </a>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <div class="overflow-hidden rounded-2xl border border-zinc-200/80 bg-white shadow-xs">
                            <div class="overflow-x-auto">
                                <table class="w-full text-left text-sm">
                                    <thead class="border-b border-zinc-100 bg-zinc-50/70 text-[11px] font-semibold uppercase tracking-wider text-zinc-500">
                                        <tr>
                                            <th class="px-6 py-3.5">Route</th>
                                            <th class="px-6 py-3.5">Schedule</th>
                                            <th class="px-6 py-3.5">Seats</th>
                                            <th class="px-6 py-3.5">Fare</th>
                                            <th class="px-6 py-3.5">Status</th>
                                            <th class="px-6 py-3.5 text-right">Actions</th>
                                        </tr>
                                    </thead>
                                    <tbody class="divide-y divide-zinc-100">
                                        <c:forEach var="route" items="${routes}">
                                            <tr class="route-row transition-colors hover:bg-zinc-50/60"
                                                data-date="<c:out value='${route.departureDate}'/>T<c:out value='${route.formattedTimeInput}'/>"
                                                data-id="${route.routeId}">
                                                <td class="px-6 py-4">
                                                    <p class="font-semibold text-zinc-950">
                                                        <c:out value="${route.origin}"/>
                                                    </p>
                                                    <p class="mt-0.5 text-xs text-zinc-500">
                                                        to <c:out value="${route.destination}"/>
                                                    </p>
                                                </td>
                                                <td class="whitespace-nowrap px-6 py-4">
                                                    <p class="font-medium text-zinc-900"><c:out value="${route.departureDate}"/></p>
                                                    <p class="mt-0.5 text-xs text-zinc-500"><c:out value="${route.formattedTimeDisplay}"/></p>
                                                </td>
                                                <td class="whitespace-nowrap px-6 py-4">
                                                    <p class="font-semibold tabular-nums text-zinc-950">
                                                        ${route.availableSeats} / ${route.totalSeats}
                                                    </p>
                                                    <p class="mt-0.5 text-[11px] text-zinc-500">
                                                        ${route.bookedSeats} booked
                                                    </p>
                                                </td>
                                                <td class="whitespace-nowrap px-6 py-4 font-semibold tabular-nums text-zinc-950">
                                                    RM <fmt:formatNumber value="${route.fare}" minFractionDigits="2" maxFractionDigits="2"/>
                                                </td>
                                                <td class="whitespace-nowrap px-6 py-4">
                                                    <c:choose>
                                                        <c:when test="${route.departed or route.status == 'Completed'}">
                                                            <span class="inline-flex items-center gap-1.5 rounded-full bg-zinc-100 px-2.5 py-1 text-xs font-semibold text-zinc-600">
                                                                <span class="h-1.5 w-1.5 rounded-full bg-zinc-400"></span>
                                                                Completed
                                                            </span>
                                                        </c:when>
                                                        <c:when test="${route.availableSeats == 0}">
                                                            <span class="inline-flex items-center gap-1.5 rounded-full bg-amber-50 px-2.5 py-1 text-xs font-semibold text-amber-700">
                                                                <span class="h-1.5 w-1.5 rounded-full bg-amber-500"></span>
                                                                Full
                                                            </span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="inline-flex items-center gap-1.5 rounded-full bg-emerald-50 px-2.5 py-1 text-xs font-semibold text-emerald-700">
                                                                <span class="h-1.5 w-1.5 rounded-full bg-emerald-500"></span>
                                                                <c:out value="${route.status}"/>
                                                            </span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td class="whitespace-nowrap px-6 py-4 text-right">
                                                    <div class="inline-flex items-center justify-end gap-2">
                                                        <c:if test="${not route.departed and route.status != 'Completed'}">
                                                            <a href="${pageContext.request.contextPath}/driver/update-route?id=${route.routeId}"
                                                               class="rounded-xl border border-zinc-200 bg-white px-3 py-1.5 text-xs font-semibold text-zinc-700 transition-colors hover:bg-zinc-50 hover:text-zinc-950">
                                                                Edit
                                                            </a>
                                                        </c:if>
                                                        <button type="button"
                                                                data-route-id="${route.routeId}"
                                                                data-route-label="<c:out value='${route.origin} to ${route.destination}'/>"
                                                                data-route-schedule="<c:out value='${route.departureDate} at ${route.formattedTimeDisplay}'/>"
                                                                class="delete-route-btn rounded-xl border border-red-200 bg-red-50/70 px-3 py-1.5 text-xs font-semibold text-red-700 transition-colors hover:bg-red-100">
                                                            Delete
                                                        </button>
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

    <!-- UC8: Delete Route Confirmation Modal (Submits POST to DeleteRouteServlet) -->
    <div id="deleteModal" class="fixed inset-0 z-50 hidden items-center justify-center bg-zinc-950/40 p-4 backdrop-blur-xs">
        <div class="w-full max-w-md rounded-2xl border border-zinc-200 bg-white p-6 shadow-2xl">
            <div class="flex items-start justify-between gap-4">
                <div>
                    <h3 class="text-base font-semibold text-zinc-950">Delete this route?</h3>
                    <p class="mt-1 text-xs leading-relaxed text-zinc-500">
                        This action removes the travel route from passenger search listings. Routes with confirmed bookings cannot be deleted.
                    </p>
                </div>
                <button type="button" id="closeDeleteModal" class="rounded-lg p-1 text-zinc-400 hover:bg-zinc-100 hover:text-zinc-700" aria-label="Close modal">
                    <svg class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><line x1="18" x2="6" y1="6" y2="18"/><line x1="6" x2="18" y1="6" y2="18"/></svg>
                </button>
            </div>

            <div class="mt-4 rounded-xl border border-zinc-100 bg-zinc-50 px-4 py-3">
                <p id="deleteRouteLabel" class="text-sm font-semibold text-zinc-950"></p>
                <p id="deleteRouteSchedule" class="mt-0.5 text-xs text-zinc-500"></p>
            </div>

            <form action="${pageContext.request.contextPath}/driver/delete-route" method="POST" class="mt-6 flex items-center justify-end gap-2">
                <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">
                <input type="hidden" name="routeId" id="deleteRouteIdInput" value="">
                <button type="button" id="cancelDeleteModal"
                        class="rounded-xl border border-zinc-200 px-4 py-2 text-xs font-semibold text-zinc-700 transition-colors hover:bg-zinc-50">
                    Cancel
                </button>
                <button type="submit"
                        class="rounded-xl bg-red-600 px-4 py-2 text-xs font-semibold text-white transition-colors hover:bg-red-700">
                    Confirm delete
                </button>
            </form>
        </div>
    </div>

    <script>
        const sidebar = document.getElementById('sidebar');
        document.getElementById('menuToggle').addEventListener('click', () => {
            sidebar.classList.toggle('-translate-x-full');
        });

        const deleteModal = document.getElementById('deleteModal');
        const deleteRouteIdInput = document.getElementById('deleteRouteIdInput');
        const deleteRouteLabel = document.getElementById('deleteRouteLabel');
        const deleteRouteSchedule = document.getElementById('deleteRouteSchedule');

        const toggleDeleteModal = (show) => {
            deleteModal.classList.toggle('hidden', !show);
            deleteModal.classList.toggle('flex', show);
        };

        document.querySelectorAll('.delete-route-btn').forEach((btn) => {
            btn.addEventListener('click', () => {
                deleteRouteIdInput.value = btn.dataset.routeId;
                deleteRouteLabel.textContent = btn.dataset.routeLabel;
                deleteRouteSchedule.textContent = btn.dataset.routeSchedule;
                toggleDeleteModal(true);
            });
        });

        document.getElementById('closeDeleteModal').addEventListener('click', () => toggleDeleteModal(false));
        document.getElementById('cancelDeleteModal').addEventListener('click', () => toggleDeleteModal(false));

        // Sorting and pagination (screen only)
        const rows = Array.from(document.querySelectorAll('.route-row'));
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
                    Math.min(start + PER_PAGE, rows.length) + ' of ' + rows.length + ' routes';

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
