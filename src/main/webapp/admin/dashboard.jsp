<%-- 
    Document   : dashboard
    Created on : 1 Dec 2026, 5:30:03 pm
    Author     : LOQ
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core"%>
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
                <a href="${pageContext.request.contextPath}/admin/dashboard.jsp"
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
                        <p id="usersValue" class="mt-1 text-3xl font-bold tabular-nums tracking-tight">&ndash;</p>
                        <p id="usersNote" class="mt-1 truncate text-xs text-zinc-500">Loading...</p>
                    </div>
                    <div class="rounded-2xl border border-zinc-200/80 bg-white p-5">
                        <p class="text-sm font-medium text-zinc-500">Awaiting Review</p>
                        <p id="queueValue" class="mt-1 text-3xl font-bold tabular-nums tracking-tight">&ndash;</p>
                        <p id="queueNote" class="mt-1 truncate text-xs text-zinc-500">Loading...</p>
                    </div>
                    <div class="rounded-2xl border border-zinc-200/80 bg-white p-5">
                        <p class="text-sm font-medium text-zinc-500">Upcoming Routes</p>
                        <p id="upcomingValue" class="mt-1 text-3xl font-bold tabular-nums tracking-tight">&ndash;</p>
                        <p id="upcomingNote" class="mt-1 truncate text-xs text-zinc-500">Loading...</p>
                    </div>
                    <div class="rounded-2xl border border-zinc-200/80 bg-white p-5">
                        <p class="text-sm font-medium text-zinc-500">Confirmed Bookings</p>
                        <p id="bookingsValue" class="mt-1 text-3xl font-bold tabular-nums tracking-tight">&ndash;</p>
                        <p id="bookingsNote" class="mt-1 truncate text-xs text-zinc-500">Loading...</p>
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
                                <div id="barApproved" class="w-0 bg-emerald-500 transition-all duration-1000 ease-out"></div>
                                <div id="barPending" class="w-0 bg-amber-400 transition-all duration-1000 ease-out"></div>
                                <div id="barRejected" class="w-0 bg-red-400 transition-all duration-1000 ease-out"></div>
                            </div>
                            <div class="mt-3 flex flex-wrap gap-x-4 gap-y-1 text-xs text-zinc-500">
                                <span><span class="mr-1.5 inline-block h-2 w-2 rounded-full bg-emerald-500"></span>Approved <b id="approved" class="text-zinc-950">&ndash;</b></span><span><span class="mr-1.5 inline-block h-2 w-2 rounded-full bg-amber-400"></span>Pending <b id="pending" class="text-zinc-950">&ndash;</b></span><span><span class="mr-1.5 inline-block h-2 w-2 rounded-full bg-red-400"></span>Rejected <b id="rejected" class="text-zinc-950">&ndash;</b></span>
                            </div>
                        </div>
                    </div>
                    <div class="rounded-2xl border border-zinc-200/80 bg-white p-5">
                        <div>
                            <h3 class="text-sm font-semibold">Seat utilization</h3>
                            <p id="seatRate" class="mt-1 text-3xl font-bold tabular-nums">&ndash;</p>
                            <div class="mt-2 h-2.5 overflow-hidden rounded-full bg-zinc-100">
                                <div id="seatBar" class="h-full w-0 bg-zinc-950 transition-all duration-1000 ease-out"></div>
                            </div>
                            <p id="seatNote" class="mt-2 text-xs text-zinc-500">Loading...</p>
                        </div>
                    </div>
                </section>

                <section class="grid gap-4 lg:grid-cols-2">
                    <div class="rounded-2xl border border-zinc-200/80 bg-white p-5">
                        <div class="flex items-center justify-between">
                            <h3 class="text-sm font-semibold">Pending applications</h3>
                            <a href="${pageContext.request.contextPath}/admin/pending-drivers" class="text-xs font-semibold text-zinc-600 hover:text-zinc-950">View queue &rarr;</a>
                        </div>
                        <ul id="appList" class="mt-1 divide-y divide-zinc-100 text-sm"><li class="py-2.5 text-xs text-zinc-400">Loading...</li></ul>
                    </div>
                    <div class="rounded-2xl border border-zinc-200/80 bg-white p-5">
                        <div class="flex items-center justify-between">
                            <h3 class="text-sm font-semibold">Next rides</h3>
                            <a href="${pageContext.request.contextPath}/admin/routes" class="text-xs font-semibold text-zinc-600 hover:text-zinc-950">All routes &rarr;</a>
                        </div>
                        <ul id="rideList" class="mt-1 divide-y divide-zinc-100 text-sm"><li class="py-2.5 text-xs text-zinc-400">Loading...</li></ul>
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

        // Reads the existing admin pages and shows their data (screen only).
        // No JavaScript template literals: JSP would read them as EL.
        const base = '${pageContext.request.contextPath}/admin/';
        const byId = id => document.getElementById(id);
        const show = (id, text) => byId(id).textContent = text;
        const clean = el => el.textContent.replace(/\s+/g, ' ').trim();

        function load(path) {
            return fetch(base + path).then(response => {
                if (!response.ok || response.redirected) throw new Error('Could not load ' + path);
                return response.text();
            }).then(html => new DOMParser().parseFromString(html, 'text/html'));
        }

        // textContent only, so names typed by users are never run as code
        function fill(id, items, emptyText) {
            const list = byId(id);
            list.textContent = '';
            if (!items.length) items = [{ title: emptyText, note: '' }];
            items.forEach(item => {
                const li = document.createElement('li');
                li.className = 'flex items-center justify-between gap-3 py-2.5';
                const title = document.createElement('span');
                title.className = 'truncate';
                title.textContent = item.title;
                const note = document.createElement('span');
                note.className = 'shrink-0 font-mono text-xs text-zinc-500';
                note.textContent = item.note;
                li.append(title, note);
                list.appendChild(li);
            });
        }

        function failed(ids) {
            return error => {
                console.error(error);
                ids.forEach(id => show(id, 'Could not load'));
            };
        }

        load('report').then(page => {
            const cards = Array.from(page.querySelectorAll('main section.grid > div'))
                .map(card => Array.from(card.querySelectorAll('p')).map(clean));
            const users = cards[0], drivers = cards[1], seat = cards[2], booked = cards[3];
            show('usersValue', users[1]);
            show('usersNote', users[2]);
            show('bookingsValue', booked[1]);
            show('bookingsNote', booked[2]);

            const approved = parseInt(drivers[1], 10) || 0;
            const counts = drivers[2].match(/\d+/g) || [0, 0];
            const pending = Number(counts[0]), rejected = Number(counts[1]);
            show('approved', approved);
            show('pending', pending);
            show('rejected', rejected);
            const total = approved + pending + rejected;
            if (total) {
                byId('barApproved').style.width = approved / total * 100 + '%';
                byId('barPending').style.width = pending / total * 100 + '%';
                byId('barRejected').style.width = rejected / total * 100 + '%';
            }

            show('seatRate', seat[1].replace(' %', '%'));
            show('seatNote', seat[2]);
            byId('seatBar').style.width = Math.min(parseFloat(seat[1]) || 0, 100) + '%';
        }).catch(failed(['usersNote', 'bookingsNote', 'seatNote']));

        load('pending-drivers').then(page => {
            const rows = Array.from(page.querySelectorAll('.app-row'));
            show('queueValue', rows.length);
            show('queueNote', rows.length ? 'Driver applications to check' : 'All caught up');
            rows.sort((a, b) => clean(b.cells[3]).localeCompare(clean(a.cells[3])));
            fill('appList', rows.slice(0, 3).map(row => ({
                title: clean(row.cells[1].querySelector('p')),
                note: clean(row.cells[2].querySelector('p'))
            })), 'No pending applications');
        }).catch(failed(['queueNote', 'appList']));

        load('routes').then(page => {
            const now = new Date();
            const today = [now.getFullYear(),
                String(now.getMonth() + 1).padStart(2, '0'),
                String(now.getDate()).padStart(2, '0')].join('-');
            const rows = Array.from(page.querySelectorAll('.route-row'));
            const upcoming = rows.filter(row => row.dataset.date.slice(0, 10) >= today)
                .sort((a, b) => a.dataset.date.localeCompare(b.dataset.date));
            show('upcomingValue', upcoming.length);
            show('upcomingNote', rows.length + ' routes published in total');
            fill('rideList', upcoming.slice(0, 3).map(row => {
                const places = row.cells[2].querySelectorAll('p');
                return { title: clean(places[0]) + ' ' + clean(places[1]), note: row.dataset.date };
            }), 'No upcoming rides');
        }).catch(failed(['upcomingNote', 'rideList']));
    </script>
</body>
</html>
