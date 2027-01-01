<%-- 
    Document   : pendingDrivers
    Created on : 8 Dec 2026, 10:54:31 pm
    Author     : AHMAD DANISH AZHARIN BIN AHMAD JOSLI
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core"%>
<%@page import="java.util.List"%>
<%@page import="com.mycompany.campuscarpool.model.DriverApplicationModel"%>
<%
    if (request.getAttribute("pendingList") == null) {
        response.sendRedirect(request.getContextPath() + "/admin/pending-drivers");
        return;
    }
    List<DriverApplicationModel> pendingList = (List<DriverApplicationModel>) request.getAttribute("pendingList");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Pending Driver Verifications — CampusCarpool</title>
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
                    <h1 class="text-base font-semibold tracking-tight text-zinc-950">Pending Driver Applications</h1>
                </div>
                <span class="rounded-full bg-amber-50 px-3 py-1 text-xs font-semibold text-amber-700">
                    <%= (pendingList != null) ? pendingList.size() : 0 %> awaiting review
                </span>
            </header>

            <main class="mx-auto w-full max-w-6xl flex-1 space-y-6 p-6 lg:p-8">
                <c:if test="${not empty successMessage}">
                <div class="rounded-2xl border border-emerald-200 bg-emerald-50 px-4 py-3.5 text-sm font-medium text-emerald-800">
                    <c:out value="${successMessage}"/>
                </div>
                </c:if>

                <c:if test="${not empty errorMessage}">
                <div class="rounded-2xl border border-red-200 bg-red-50 px-4 py-3.5 text-sm font-medium text-red-800">
                    <c:out value="${errorMessage}"/>
                </div>
                </c:if>

                <section class="overflow-hidden rounded-2xl border border-zinc-200/80 bg-white">
                    <div class="flex flex-wrap items-center justify-between gap-3 border-b border-zinc-100 px-6 py-4">
                        <div>
                            <h2 class="text-sm font-semibold text-zinc-950">Verification Queue</h2>
                            <p class="text-xs text-zinc-500">Select an applicant to inspect their submitted driving license and vehicle registration.</p>
                        </div>
                        <% if (pendingList != null && !pendingList.isEmpty()) { %>
                        <label class="flex items-center gap-2 rounded-xl border border-zinc-200 bg-white py-1 pl-3.5 pr-2 text-xs font-medium text-zinc-500">
                            Sort by
                            <select id="sortBy" class="cursor-pointer rounded-lg bg-transparent py-1 text-xs font-semibold text-zinc-950">
                                <option value="newest">Newest submitted</option>
                                <option value="oldest">Oldest submitted</option>
                            </select>
                        </label>
                        <% } %>
                    </div>

                    <div class="overflow-x-auto">
                        <table class="w-full text-left text-xs">
                            <thead class="border-b border-zinc-100 bg-zinc-50/70 text-[11px] font-semibold uppercase tracking-wider text-zinc-500">
                                <tr>
                                    <th class="px-6 py-3.5">App ID</th>
                                    <th class="px-6 py-3.5">Applicant</th>
                                    <th class="px-6 py-3.5">Vehicle</th>
                                    <th class="px-6 py-3.5">Submitted At</th>
                                    <th class="px-6 py-3.5">Status</th>
                                    <th class="px-6 py-3.5 text-right">Action</th>
                                </tr>
                            </thead>
                            <tbody class="divide-y divide-zinc-100">
                                <c:choose>
                                    <c:when test="${empty pendingList}">
                                        <tr>
                                            <td colspan="6" class="px-6 py-12 text-center text-sm text-zinc-500">
                                                <c:out value="${not empty emptyMessage ? emptyMessage : 'No pending driver applications found'}"/>
                                            </td>
                                        </tr>
                                    </c:when>
                                    <c:otherwise>
                                        <c:forEach var="item" items="${pendingList}">
                                            <tr class="app-row transition-colors hover:bg-zinc-50/80">
                                                <td class="px-6 py-4 font-mono font-semibold text-zinc-700">#${item.applicationId}</td>
                                                <td class="px-6 py-4">
                                                    <p class="font-semibold text-zinc-950"><c:out value="${item.driverName}"/></p>
                                                    <p class="text-[11px] text-zinc-500"><c:out value="${item.driverStudentStaffId}"/> &middot; <c:out value="${item.driverEmail}"/></p>
                                                </td>
                                                <td class="px-6 py-4">
                                                    <p class="font-medium text-zinc-900"><c:out value="${item.vehicleModel}"/> (<c:out value="${item.vehicleColor}"/>)</p>
                                                    <p class="font-mono text-[11px] text-zinc-500"><c:out value="${item.vehiclePlateNumber}"/></p>
                                                </td>
                                                <td class="submitted-at whitespace-nowrap px-6 py-4 text-zinc-600"><c:out value="${item.submittedAt}"/></td>
                                                <td class="px-6 py-4">
                                                    <span class="inline-flex items-center gap-1.5 rounded-full bg-amber-50 px-2.5 py-0.5 text-[11px] font-semibold text-amber-700">
                                                        <span class="h-1.5 w-1.5 rounded-full bg-amber-500"></span>
                                                        <c:out value="${item.status}"/>
                                                    </span>
                                                </td>
                                                <td class="px-6 py-4 text-right">
                                                    <a href="${pageContext.request.contextPath}/admin/pending-drivers?id=${item.applicationId}"
                                                       class="inline-flex items-center rounded-xl bg-zinc-950 px-3.5 py-1.5 text-xs font-semibold text-white transition-colors hover:bg-zinc-800">
                                                        Review
                                                    </a>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </c:otherwise>
                                </c:choose>
                            </tbody>
                        </table>
                    </div>

                    <% if (pendingList != null && !pendingList.isEmpty()) { %>
                    <div class="flex flex-wrap items-center justify-between gap-3 border-t border-zinc-100 px-6 py-3 text-xs text-zinc-500">
                        <span id="pageInfo"></span>
                        <div id="pageButtons" class="flex flex-wrap items-center gap-1 rounded-full bg-zinc-100 p-1"></div>
                    </div>
                    <% } %>
                </section>
            </main>
        </div>
    </div>

    <script>
        const sidebar = document.getElementById('sidebar');
        document.getElementById('menuToggle').addEventListener('click', () => {
            sidebar.classList.toggle('-translate-x-full');
        });

        // Show "2026-12-01 08:20:00.0" as "1 Dec 2026, 8:20 AM" (screen only)
        const MONTHS = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
        document.querySelectorAll('.submitted-at').forEach(cell => {
            cell.parentElement.dataset.date = cell.textContent.trim();
            const m = cell.textContent.trim().match(/^(\d{4})-(\d{2})-(\d{2})[ T](\d{2}):(\d{2})/);
            if (!m) return;
            const hour = Number(m[4]);
            cell.textContent = Number(m[3]) + ' ' + MONTHS[m[2] - 1] + ' ' + m[1] + ', ' +
                (hour % 12 || 12) + ':' + m[5] + (hour < 12 ? ' AM' : ' PM');
        });

        // Pagination
        const rows = Array.from(document.querySelectorAll('.app-row'));
        if (rows.length) {
            const PER_PAGE = 8;
            const pages = Math.ceil(rows.length / PER_PAGE);
            const sortBy = document.getElementById('sortBy');
            const tbody = rows[0].parentElement;
            let page = 1;

            function render() {
                const start = (page - 1) * PER_PAGE;
                const direction = sortBy.value === 'oldest' ? 1 : -1;
                rows.sort((a, b) => direction * a.dataset.date.localeCompare(b.dataset.date));
                rows.forEach((row, i) => {
                    tbody.appendChild(row);
                    row.hidden = i < start || i >= start + PER_PAGE;
                });

                document.getElementById('pageInfo').textContent = 'Showing ' + (start + 1) + ' to ' +
                    Math.min(start + PER_PAGE, rows.length) + ' of ' + rows.length + ' applications';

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
