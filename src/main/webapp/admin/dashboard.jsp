<%-- 
    Document   : dashboard
    Created on : 1 Dec 2026, 5:30:03 pm
    Author     : LOQ
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.mycompany.campuscarpool.model.UserModel"%>
<%
    UserModel currentUser = (UserModel) session.getAttribute("user");
    String displayIdentity = "Administrator";
    if (currentUser != null) {
        if (currentUser.getFullName() != null && !currentUser.getFullName().isBlank()) {
            displayIdentity = currentUser.getFullName();
        } else if (currentUser.getEmail() != null) {
            displayIdentity = currentUser.getEmail();
        }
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

    <div class="flex min-h-screen">
        <!-- Sidebar -->
        <aside id="sidebar" class="fixed inset-y-0 left-0 z-40 flex w-64 -translate-x-full flex-col border-r border-zinc-200/80 bg-zinc-950 text-zinc-300 transition-transform duration-200 lg:static lg:translate-x-0">
            <div class="flex h-16 items-center gap-2.5 border-b border-white/10 px-6">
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
                <a href="#users"
                   class="flex items-center gap-3 rounded-xl px-3.5 py-2.5 text-zinc-400 transition-colors hover:bg-white/5 hover:text-white">
                    <svg class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M22 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/>
                    </svg>
                    User Directory
                </a>
                <a href="#monitoring"
                   class="flex items-center gap-3 rounded-xl px-3.5 py-2.5 text-zinc-400 transition-colors hover:bg-white/5 hover:text-white">
                    <svg class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <polyline points="22 12 18 12 15 21 9 3 6 12 2 12"/>
                    </svg>
                    Ride Monitoring
                </a>
            </nav>

            <div class="border-t border-white/10 p-4">
                <div class="mb-3 rounded-xl bg-white/5 px-3.5 py-2.5">
                    <p class="text-[11px] font-medium text-zinc-500">Administrator</p>
                    <p class="truncate text-xs font-semibold text-white"><%= displayIdentity %></p>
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
        <div class="flex flex-1 flex-col">
            <header class="sticky top-0 z-30 flex h-16 items-center justify-between border-b border-zinc-200/80 bg-white/80 px-6 backdrop-blur-md">
                <div class="flex items-center gap-3">
                    <button id="menuToggle" type="button" class="rounded-lg border border-zinc-200 p-2 text-zinc-600 lg:hidden" aria-label="Toggle navigation">
                        <svg class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><line x1="4" x2="20" y1="12" y2="12"/><line x1="4" x2="20" y1="6" y2="6"/><line x1="4" x2="20" y1="18" y2="18"/></svg>
                    </button>
                    <h1 class="text-base font-semibold tracking-tight text-zinc-950">Administration Console</h1>
                </div>
                <div class="flex items-center gap-3">
                    <a href="${pageContext.request.contextPath}/admin/pending-drivers"
                       class="inline-flex items-center gap-2 rounded-xl bg-zinc-950 px-3.5 py-2 text-xs font-semibold text-white transition-colors hover:bg-zinc-800">
                        Review Driver Applications
                    </a>
                    <div class="hidden items-center gap-2 rounded-full border border-zinc-200 bg-white px-3 py-1 text-xs font-medium text-zinc-600 sm:inline-flex">
                        <span class="relative flex h-2 w-2">
                            <span class="absolute inline-flex h-full w-full animate-ping rounded-full bg-emerald-400 opacity-75"></span>
                            <span class="relative inline-flex h-2 w-2 rounded-full bg-emerald-500"></span>
                        </span>
                        All services operational
                    </div>
                </div>
            </header>

            <main class="mx-auto w-full max-w-6xl flex-1 space-y-8 p-6 lg:p-8">
                <!-- Metrics Grid -->
                <section class="grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
                    <div class="rounded-2xl border border-zinc-200/80 bg-white p-5">
                        <p class="text-xs font-medium text-zinc-500">Registered Users</p>
                        <p class="mt-2 text-2xl font-bold tabular-nums text-zinc-950">--</p>
                        <p class="mt-1 text-xs text-zinc-400">Campus community accounts</p>
                    </div>
                    <div class="rounded-2xl border border-zinc-200/80 bg-white p-5">
                        <p class="text-xs font-medium text-zinc-500">Active Drivers</p>
                        <p class="mt-2 text-2xl font-bold tabular-nums text-zinc-950">--</p>
                        <p class="mt-1 text-xs text-zinc-400">Verified accounts</p>
                    </div>
                    <div class="rounded-2xl border border-zinc-200/80 bg-white p-5">
                        <p class="text-xs font-medium text-zinc-500">Ongoing Rides</p>
                        <p class="mt-2 text-2xl font-bold tabular-nums text-zinc-950">--</p>
                        <p class="mt-1 text-xs text-zinc-400">Scheduled today</p>
                    </div>
                    <a href="${pageContext.request.contextPath}/admin/pending-drivers"
                       class="block rounded-2xl border border-zinc-200/80 bg-white p-5 transition-colors hover:border-zinc-400">
                        <p class="text-xs font-medium text-zinc-500">Pending Reviews</p>
                        <p class="mt-2 text-lg font-bold text-zinc-950">Open Queue &rarr;</p>
                        <p class="mt-1 text-xs text-amber-600">Inspect driver verifications</p>
                    </a>
                </section>

                <!-- User Directory Table Shell -->
                <section id="users" class="overflow-hidden rounded-2xl border border-zinc-200/80 bg-white">
                    <div class="flex flex-col gap-3 border-b border-zinc-100 px-6 py-4 sm:flex-row sm:items-center sm:justify-between">
                        <div>
                            <h2 class="text-sm font-semibold text-zinc-950">User Management</h2>
                            <p class="text-xs text-zinc-500">Inspect registered passengers, drivers, and account statuses.</p>
                        </div>
                        <input type="search" placeholder="Filter by email or role..."
                               class="w-full rounded-xl border border-zinc-200 bg-zinc-50/50 px-3.5 py-2 text-xs text-zinc-900 placeholder:text-zinc-400 focus:border-zinc-950 focus:bg-white focus:outline-none sm:w-64">
                    </div>

                    <div class="overflow-x-auto">
                        <table class="w-full text-left text-xs">
                            <thead class="border-b border-zinc-100 bg-zinc-50/70 text-[11px] font-semibold uppercase tracking-wider text-zinc-500">
                                <tr>
                                    <th class="px-6 py-3.5">User</th>
                                    <th class="px-6 py-3.5">Role</th>
                                    <th class="px-6 py-3.5">Status</th>
                                    <th class="px-6 py-3.5 text-right">Action</th>
                                </tr>
                            </thead>
                            <tbody class="divide-y divide-zinc-100">
                                <tr>
                                    <td colspan="4" class="px-6 py-12 text-center text-zinc-500">
                                        Connect an <code class="rounded bg-zinc-100 px-1.5 py-0.5 font-mono text-[11px] text-zinc-800">AdminDashboardServlet</code> backed by <code class="rounded bg-zinc-100 px-1.5 py-0.5 font-mono text-[11px] text-zinc-800">UserDAO.findAll()</code> to populate live records here.
                                    </td>
                                </tr>
                            </tbody>
                        </table>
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