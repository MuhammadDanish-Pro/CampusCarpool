<%-- 
    Document   : createRoute
    Created on : 9 Dec 2026, 3:19:37 pm
    Author     : LOQ
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core"%>
<%
    if (request.getAttribute("isApproved") == null) {
        response.sendRedirect(request.getContextPath() + "/driver/create-route");
        return;
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Create Route — CampusCarpool</title>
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
                   class="flex items-center gap-3 rounded-xl px-3.5 py-2.5 text-zinc-600 transition-colors hover:bg-zinc-100 hover:text-zinc-950">
                    <svg class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <circle cx="6" cy="19" r="3"/><path d="M9 19h8.5a3.5 3.5 0 0 0 0-7h-11a3.5 3.5 0 0 1 0-7H15"/><circle cx="18" cy="5" r="3"/>
                    </svg>
                    Published Rides
                </a>
                <a href="${pageContext.request.contextPath}/driver/create-route"
                   class="flex items-center gap-3 rounded-xl bg-zinc-950 px-3.5 py-2.5 text-white">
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
        <div class="flex flex-1 flex-col">
            <header class="sticky top-0 z-30 flex h-16 items-center justify-between border-b border-zinc-200/80 bg-white/80 px-6 backdrop-blur-md">
                <div class="flex items-center gap-3">
                    <button id="menuToggle" type="button" class="rounded-lg border border-zinc-200 p-2 text-zinc-600 lg:hidden" aria-label="Toggle navigation">
                        <svg class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><line x1="4" x2="20" y1="12" y2="12"/><line x1="4" x2="20" y1="6" y2="6"/><line x1="4" x2="20" y1="18" y2="18"/></svg>
                    </button>
                    <h1 class="text-base font-semibold tracking-tight text-zinc-950">Create Route</h1>
                </div>
                <a href="${pageContext.request.contextPath}/driver/routes"
                   class="inline-flex items-center gap-2 rounded-xl border border-zinc-200 bg-white px-3.5 py-2 text-xs font-semibold text-zinc-700 transition-colors hover:bg-zinc-50">
                    View my routes
                </a>
            </header>

            <main class="mx-auto w-full max-w-3xl flex-1 space-y-6 p-6 lg:p-8">
                <div>
                    <h2 class="text-xl font-bold tracking-tight text-zinc-950">Publish a New Travel Route</h2>
                    <p class="mt-1 text-sm text-zinc-500">
                        Enter your pickup point, destination, departure schedule, available seats, and fare per seat in RM.
                    </p>
                </div>

                <c:if test="${not empty errorMessage}">
                    <div class="flex items-start gap-3 rounded-2xl border border-red-200 bg-red-50 px-4 py-3.5 text-sm text-red-800">
                        <svg class="mt-0.5 h-4 w-4 shrink-0 text-red-600" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                            <circle cx="12" cy="12" r="10"/><line x1="12" x2="12" y1="8" y2="12"/><line x1="12" x2="12.01" y1="16" y2="16"/>
                        </svg>
                        <span class="font-medium"><c:out value="${errorMessage}"/></span>
                    </div>
                </c:if>

                <c:choose>
                    <c:when test="${not isApproved}">
                        <!-- UC5 Ex2: Unapproved Driver Gate -->
                        <div class="rounded-2xl border border-amber-200 bg-amber-50 p-6">
                            <div class="flex items-start gap-3">
                                <svg class="mt-0.5 h-5 w-5 shrink-0 text-amber-600" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                                    <path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10"/><line x1="12" x2="12" y1="8" y2="12"/><line x1="12" x2="12.01" y1="16" y2="16"/>
                                </svg>
                                <div>
                                    <h3 class="text-sm font-semibold text-amber-950">Driver verification required</h3>
                                    <p class="mt-1 text-xs leading-relaxed text-amber-800">
                                        Only drivers approved by the Campus Security Admin can publish carpool routes. Submit your documents or check your current verification status below.
                                    </p>
                                    <div class="mt-4 flex flex-wrap gap-2">
                                        <a href="${pageContext.request.contextPath}/driver/approval-status"
                                           class="inline-flex items-center gap-2 rounded-xl bg-zinc-950 px-4 py-2 text-xs font-semibold text-white hover:bg-zinc-800">
                                            Check approval status
                                        </a>
                                        <a href="${pageContext.request.contextPath}/driver/submit-documents"
                                           class="inline-flex items-center gap-2 rounded-xl border border-amber-300 bg-white px-4 py-2 text-xs font-semibold text-amber-900 hover:bg-amber-100/50">
                                            Submit documents
                                        </a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </c:when>
                    <c:otherwise>
                        <form action="${pageContext.request.contextPath}/driver/create-route"
                              method="POST"
                              class="rounded-2xl border border-zinc-200/80 bg-white p-6 shadow-xs sm:p-8">

                            <input type="hidden" name="csrfToken" value="${sessionScope.csrfToken}">

                            <div class="space-y-6">
                                <!-- Locations -->
                                <div>
                                    <h3 class="text-xs font-semibold uppercase tracking-wider text-zinc-400">Trip Locations</h3>
                                    <div class="mt-4 grid gap-4 sm:grid-cols-2">
                                        <div>
                                            <label for="origin" class="block text-xs font-semibold uppercase tracking-wider text-zinc-600">
                                                Origin (Pickup Point)
                                            </label>
                                            <input type="text" id="origin" name="origin" maxlength="150" required
                                                   value="<c:out value='${origin}'/>"
                                                   placeholder="e.g., UiTM Kampus Kuala Terengganu"
                                                   class="mt-1.5 w-full rounded-xl border border-zinc-200 bg-zinc-50/40 px-3.5 py-2.5 text-sm text-zinc-950 placeholder:text-zinc-400 focus:border-zinc-950 focus:bg-white focus:outline-none">
                                        </div>
                                        <div>
                                            <label for="destination" class="block text-xs font-semibold uppercase tracking-wider text-zinc-600">
                                                Destination (Drop-off)
                                            </label>
                                            <input type="text" id="destination" name="destination" maxlength="150" required
                                                   value="<c:out value='${destination}'/>"
                                                   placeholder="e.g., Mayang Mall"
                                                   class="mt-1.5 w-full rounded-xl border border-zinc-200 bg-zinc-50/40 px-3.5 py-2.5 text-sm text-zinc-950 placeholder:text-zinc-400 focus:border-zinc-950 focus:bg-white focus:outline-none">
                                        </div>
                                    </div>
                                </div>

                                <hr class="border-zinc-100">

                                <!-- Schedule -->
                                <div>
                                    <h3 class="text-xs font-semibold uppercase tracking-wider text-zinc-400">Departure Schedule</h3>
                                    <div class="mt-4 grid gap-4 sm:grid-cols-2">
                                        <div>
                                            <label for="departureDate" class="block text-xs font-semibold uppercase tracking-wider text-zinc-600">
                                                Departure Date
                                            </label>
                                            <input type="date" id="departureDate" name="departureDate" min="${todayDate}" required
                                                   value="<c:out value='${departureDate}'/>"
                                                   class="mt-1.5 w-full rounded-xl border border-zinc-200 bg-zinc-50/40 px-3.5 py-2.5 text-sm text-zinc-950 focus:border-zinc-950 focus:bg-white focus:outline-none">
                                        </div>
                                        <div>
                                            <label for="departureTime" class="block text-xs font-semibold uppercase tracking-wider text-zinc-600">
                                                Departure Time
                                            </label>
                                            <input type="time" id="departureTime" name="departureTime" required
                                                   value="<c:out value='${departureTime}'/>"
                                                   class="mt-1.5 w-full rounded-xl border border-zinc-200 bg-zinc-50/40 px-3.5 py-2.5 text-sm text-zinc-950 focus:border-zinc-950 focus:bg-white focus:outline-none">
                                        </div>
                                    </div>
                                </div>

                                <hr class="border-zinc-100">

                                <!-- Capacity & Fare -->
                                <div>
                                    <h3 class="text-xs font-semibold uppercase tracking-wider text-zinc-400">Capacity &amp; Fare</h3>
                                    <div class="mt-4 grid gap-4 sm:grid-cols-2">
                                        <div>
                                            <label for="totalSeats" class="block text-xs font-semibold uppercase tracking-wider text-zinc-600">
                                                Total Seats Offered
                                            </label>
                                            <input type="number" id="totalSeats" name="totalSeats" min="1" max="8" required
                                                   value="<c:out value='${not empty totalSeats ? totalSeats : 3}'/>"
                                                   class="mt-1.5 w-full rounded-xl border border-zinc-200 bg-zinc-50/40 px-3.5 py-2.5 text-sm tabular-nums text-zinc-950 focus:border-zinc-950 focus:bg-white focus:outline-none">
                                            <p class="mt-1 text-[11px] text-zinc-400">Between 1 and 8 passenger seats.</p>
                                        </div>
                                        <div>
                                            <label for="fare" class="block text-xs font-semibold uppercase tracking-wider text-zinc-600">
                                                Fare per Seat (RM)
                                            </label>
                                            <input type="number" id="fare" name="fare" min="0" max="9999.99" step="0.01" required
                                                   value="<c:out value='${fare}'/>"
                                                   placeholder="e.g., 5.00"
                                                   class="mt-1.5 w-full rounded-xl border border-zinc-200 bg-zinc-50/40 px-3.5 py-2.5 text-sm tabular-nums text-zinc-950 placeholder:text-zinc-400 focus:border-zinc-950 focus:bg-white focus:outline-none">
                                            <p class="mt-1 text-[11px] text-zinc-400">Settled externally between driver and passenger.</p>
                                        </div>
                                    </div>
                                </div>

                                <div class="flex items-center justify-end gap-3 border-t border-zinc-100 pt-5">
                                    <a href="${pageContext.request.contextPath}/driver/routes"
                                       class="rounded-xl border border-zinc-200 px-4 py-2.5 text-xs font-semibold text-zinc-700 transition-colors hover:bg-zinc-50">
                                        Cancel
                                    </a>
                                    <button type="submit"
                                            class="inline-flex items-center gap-2 rounded-xl bg-zinc-950 px-5 py-2.5 text-xs font-semibold text-white shadow-xs transition-all hover:bg-zinc-800 active:scale-[0.98]">
                                        Publish route
                                    </button>
                                </div>
                            </div>
                        </form>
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
    </script>
</body>
</html>
