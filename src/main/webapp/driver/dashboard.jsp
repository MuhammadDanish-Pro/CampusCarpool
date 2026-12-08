<%-- 
    Document   : dashboard
    Created on : 1 Dec 2026, 5:29:16 pm
    Author     : LOQ
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.mycompany.campuscarpool.model.UserModel"%>
<%
    UserModel currentUser = (UserModel) session.getAttribute("user");
    String displayIdentity = "Driver";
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
        <aside id="sidebar" class="fixed inset-y-0 left-0 z-40 flex w-64 -translate-x-full flex-col border-r border-zinc-200/80 bg-white transition-transform duration-200 lg:static lg:translate-x-0">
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
                <a href="${pageContext.request.contextPath}/driver/dashboard.jsp"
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
                <a href="#routes"
                   class="flex items-center gap-3 rounded-xl px-3.5 py-2.5 text-zinc-600 transition-colors hover:bg-zinc-100 hover:text-zinc-950">
                    <svg class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <circle cx="6" cy="19" r="3"/><path d="M9 19h8.5a3.5 3.5 0 0 0 0-7h-11a3.5 3.5 0 0 1 0-7H15"/><circle cx="18" cy="5" r="3"/>
                    </svg>
                    Published Rides
                </a>
                <a href="#requests"
                   class="flex items-center gap-3 rounded-xl px-3.5 py-2.5 text-zinc-600 transition-colors hover:bg-zinc-100 hover:text-zinc-950">
                    <svg class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M16 21v-2a4 4 0 0 0-4-4H6a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M22 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/>
                    </svg>
                    Passenger Requests
                </a>
            </nav>

            <div class="border-t border-zinc-100 p-4">
                <div class="mb-3 rounded-xl bg-zinc-50 px-3.5 py-2.5">
                    <p class="text-[11px] font-medium text-zinc-400">Driver account</p>
                    <p class="truncate text-xs font-semibold text-zinc-900"><%= displayIdentity %></p>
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

                <button type="button" id="openRideModal"
                        class="inline-flex items-center gap-2 rounded-xl bg-zinc-950 px-4 py-2 text-xs font-semibold text-white shadow-xs transition-all hover:bg-zinc-800 active:scale-[0.98]">
                    <svg class="h-3.5 w-3.5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.2"><line x1="12" x2="12" y1="5" y2="19"/><line x1="5" x2="19" y1="12" y2="12"/></svg>
                    Publish ride
                </button>
            </header>

            <main class="mx-auto w-full max-w-5xl flex-1 space-y-8 p-6 lg:p-8">
                <!-- KPI Cards -->
                <section class="grid gap-4 sm:grid-cols-3">
                    <div class="rounded-2xl border border-zinc-200/80 bg-white p-5">
                        <p class="text-xs font-medium text-zinc-500">Active Routes</p>
                        <p class="mt-2 text-2xl font-bold tabular-nums text-zinc-950">0</p>
                        <p class="mt-1 text-xs text-zinc-400">Open for campus bookings</p>
                    </div>
                    <div class="rounded-2xl border border-zinc-200/80 bg-white p-5">
                        <p class="text-xs font-medium text-zinc-500">Pending Requests</p>
                        <p class="mt-2 text-2xl font-bold tabular-nums text-zinc-950">0</p>
                        <p class="mt-1 text-xs text-zinc-400">Awaiting seat approval</p>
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
                        <span class="text-xs font-medium text-zinc-400">Schedule</span>
                    </div>
                    <div class="flex flex-col items-center justify-center px-6 py-12 text-center">
                        <p class="text-sm font-semibold text-zinc-900">No rides published yet</p>
                        <p class="mt-1 max-w-sm text-xs leading-relaxed text-zinc-500">
                            Complete driver verification first, then use "Publish ride" above once Increment 3 is wired up to list departure times, seat counts, and fare splits.
                        </p>
                    </div>
                </section>

                <!-- Passenger Requests -->
                <section id="requests" class="rounded-2xl border border-zinc-200/80 bg-white">
                    <div class="flex items-center justify-between border-b border-zinc-100 px-6 py-4">
                        <h2 class="text-sm font-semibold text-zinc-950">Incoming Passenger Requests</h2>
                        <span class="rounded-full bg-zinc-100 px-2.5 py-0.5 text-[11px] font-medium text-zinc-600">0 pending</span>
                    </div>
                    <div class="px-6 py-10 text-center text-xs text-zinc-500">
                        No seat requests waiting for approval.
                    </div>
                </section>
            </main>
        </div>
    </div>

    <!-- Publish Ride Modal Shell (Wire action to Increment 3 RouteServlet) -->
    <div id="rideModal" class="fixed inset-0 z-50 hidden items-center justify-center bg-zinc-950/40 p-4 backdrop-blur-xs">
        <div class="w-full max-w-md rounded-2xl border border-zinc-200 bg-white p-6 shadow-2xl">
            <div class="flex items-center justify-between">
                <h3 class="text-base font-semibold text-zinc-950">Publish a new ride</h3>
                <button type="button" id="closeRideModal" class="rounded-lg p-1 text-zinc-400 hover:bg-zinc-100 hover:text-zinc-700" aria-label="Close modal">
                    <svg class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><line x1="18" x2="6" y1="6" y2="18"/><line x1="6" x2="18" y1="6" y2="18"/></svg>
                </button>
            </div>
            <form action="#" method="POST" class="mt-5 space-y-4">
                <div>
                    <label class="block text-xs font-semibold uppercase tracking-wider text-zinc-600">Origin</label>
                    <input type="text" name="origin" required placeholder="Departure point"
                           class="mt-1.5 w-full rounded-xl border border-zinc-200 px-3.5 py-2 text-sm focus:border-zinc-950 focus:outline-none">
                </div>
                <div>
                    <label class="block text-xs font-semibold uppercase tracking-wider text-zinc-600">Destination</label>
                    <input type="text" name="destination" required placeholder="Campus destination"
                           class="mt-1.5 w-full rounded-xl border border-zinc-200 px-3.5 py-2 text-sm focus:border-zinc-950 focus:outline-none">
                </div>
                <div class="grid grid-cols-2 gap-3">
                    <div>
                        <label class="block text-xs font-semibold uppercase tracking-wider text-zinc-600">Departure</label>
                        <input type="datetime-local" name="departureTime" required
                               class="mt-1.5 w-full rounded-xl border border-zinc-200 px-3 py-2 text-sm focus:border-zinc-950 focus:outline-none">
                    </div>
                    <div>
                        <label class="block text-xs font-semibold uppercase tracking-wider text-zinc-600">Seats</label>
                        <input type="number" name="seats" min="1" max="6" value="3" required
                               class="mt-1.5 w-full rounded-xl border border-zinc-200 px-3 py-2 text-sm focus:border-zinc-950 focus:outline-none">
                    </div>
                </div>
                <div class="flex justify-end gap-2 pt-2">
                    <button type="button" id="cancelRideModal" class="rounded-xl border border-zinc-200 px-4 py-2 text-xs font-semibold text-zinc-700 hover:bg-zinc-50">
                        Cancel
                    </button>
                    <button type="submit" class="rounded-xl bg-zinc-950 px-4 py-2 text-xs font-semibold text-white hover:bg-zinc-800">
                        Save route
                    </button>
                </div>
            </form>
        </div>
    </div>

    <script>
        const sidebar = document.getElementById('sidebar');
        document.getElementById('menuToggle').addEventListener('click', () => {
            sidebar.classList.toggle('-translate-x-full');
        });

        const modal = document.getElementById('rideModal');
        const toggleModal = (show) => {
            modal.classList.toggle('hidden', !show);
            modal.classList.toggle('flex', show);
        };
        document.getElementById('openRideModal').addEventListener('click', () => toggleModal(true));
        document.getElementById('closeRideModal').addEventListener('click', () => toggleModal(false));
        document.getElementById('cancelRideModal').addEventListener('click', () => toggleModal(false));
    </script>
</body>
</html>