<%-- 
    Document   : approvalStatus
    Created on : 8 Dec 2026, 10:53:51 pm
    Author     : AHMAD DANISH AZHARIN BIN AHMAD JOSLI
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core"%>
<%@page import="com.mycompany.campuscarpool.model.DriverApplicationModel"%>
<%
    DriverApplicationModel app = (DriverApplicationModel) request.getAttribute("application");
    if (app == null && request.getAttribute("emptyMessage") == null) {
        response.sendRedirect(request.getContextPath() + "/driver/approval-status");
        return;
    }
    String status = (app != null && app.getStatus() != null) ? app.getStatus() : "";
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Approval Status — CampusCarpool</title>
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
                   class="flex items-center gap-3 rounded-xl bg-zinc-950 px-3.5 py-2.5 text-white">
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
                    <h1 class="text-base font-semibold tracking-tight text-zinc-950">Approval Status</h1>
                </div>
            </header>

            <main class="mx-auto w-full max-w-3xl flex-1 space-y-6 p-6 lg:p-8">
                <c:if test="${not empty successMessage}">
                <div class="flex items-start gap-3 rounded-2xl border border-emerald-200 bg-emerald-50 px-4 py-3.5 text-sm text-emerald-800">
                    <svg class="mt-0.5 h-4 w-4 shrink-0 text-emerald-600" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                        <path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"/><polyline points="22 4 12 14.01 9 11.01"/>
                    </svg>
                    <span class="font-medium"><c:out value="${successMessage}"/></span>
                </div>
                </c:if>

                <% if (app == null) { %>
                <!-- UC4 Ex1: No application found -->
                <div class="rounded-2xl border border-zinc-200/80 bg-white p-10 text-center">
                    <div class="mx-auto flex h-12 w-12 items-center justify-center rounded-2xl bg-zinc-100 text-zinc-600">
                        <svg class="h-6 w-6" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.8">
                            <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"/><polyline points="14 2 14 8 20 8"/>
                        </svg>
                    </div>
                    <h2 class="mt-4 text-base font-semibold text-zinc-950"><c:out value="${emptyMessage}"/></h2>
                    <p class="mx-auto mt-1.5 max-w-sm text-xs leading-relaxed text-zinc-500">
                        You have not submitted your driving license and vehicle registration documents yet. Submit them now to get verified by Campus Security.
                    </p>
                    <a href="${pageContext.request.contextPath}/driver/submit-documents"
                       class="mt-6 inline-flex items-center gap-2 rounded-xl bg-zinc-950 px-5 py-2.5 text-xs font-semibold text-white transition-all hover:bg-zinc-800">
                        Submit Verification Documents
                    </a>
                </div>
                <% } else { %>
                <!-- Latest Application Card -->
                <div class="overflow-hidden rounded-2xl border border-zinc-200/80 bg-white">
                    <div class="flex flex-wrap items-center justify-between gap-4 border-b border-zinc-100 px-6 py-5">
                        <div>
                            <p class="text-xs font-medium text-zinc-400">Application #${application.applicationId}</p>
                            <h2 class="mt-0.5 text-lg font-bold tracking-tight text-zinc-950">Verification Summary</h2>
                        </div>

                        <% if ("Approved".equalsIgnoreCase(status)) { %>
                        <span class="inline-flex items-center gap-1.5 rounded-full bg-emerald-50 px-3 py-1 text-xs font-semibold text-emerald-700">
                            <span class="h-1.5 w-1.5 rounded-full bg-emerald-500"></span>
                            Approved
                        </span>
                        <% } else if ("Rejected".equalsIgnoreCase(status)) { %>
                        <span class="inline-flex items-center gap-1.5 rounded-full bg-red-50 px-3 py-1 text-xs font-semibold text-red-700">
                            <span class="h-1.5 w-1.5 rounded-full bg-red-500"></span>
                            Rejected
                        </span>
                        <% } else { %>
                        <span class="inline-flex items-center gap-1.5 rounded-full bg-amber-50 px-3 py-1 text-xs font-semibold text-amber-700">
                            <span class="h-1.5 w-1.5 rounded-full bg-amber-500"></span>
                            Pending Review
                        </span>
                        <% } %>
                    </div>

                    <% if ("Rejected".equalsIgnoreCase(status)) { %>
                    <!-- UC4 Alt1: Rejection Reason & Resubmit Option -->
                    <div class="border-b border-red-100 bg-red-50/70 px-6 py-4">
                        <p class="text-xs font-semibold uppercase tracking-wider text-red-700">Rejection Reason</p>
                        <p class="mt-1 text-sm font-medium text-red-950"><c:out value="${application.rejectionReason}"/></p>
                        <div class="mt-4">
                            <a href="${pageContext.request.contextPath}/driver/submit-documents"
                               class="inline-flex items-center gap-2 rounded-xl bg-zinc-950 px-4 py-2 text-xs font-semibold text-white transition-all hover:bg-zinc-800">
                                Resubmit Documents
                            </a>
                        </div>
                    </div>
                    <% } %>

                    <dl class="grid gap-x-6 gap-y-5 p-6 sm:grid-cols-2">
                        <div>
                            <dt class="text-xs font-medium text-zinc-500">License Number</dt>
                            <dd class="mt-1 text-sm font-semibold text-zinc-950"><c:out value="${application.licenseNumber}"/></dd>
                        </div>
                        <div>
                            <dt class="text-xs font-medium text-zinc-500">Vehicle Plate Number</dt>
                            <dd class="mt-1 text-sm font-semibold text-zinc-950"><c:out value="${application.vehiclePlateNumber}"/></dd>
                        </div>
                        <div>
                            <dt class="text-xs font-medium text-zinc-500">Vehicle Model</dt>
                            <dd class="mt-1 text-sm font-semibold text-zinc-950"><c:out value="${application.vehicleModel}"/></dd>
                        </div>
                        <div>
                            <dt class="text-xs font-medium text-zinc-500">Vehicle Color</dt>
                            <dd class="mt-1 text-sm font-semibold text-zinc-950"><c:out value="${application.vehicleColor}"/></dd>
                        </div>
                        <div>
                            <dt class="text-xs font-medium text-zinc-500">Submitted At</dt>
                            <dd class="mt-1 text-sm font-medium text-zinc-800"><c:out value="${application.submittedAt}"/></dd>
                        </div>
                        <div>
                            <dt class="text-xs font-medium text-zinc-500">Reviewed At</dt>
                            <dd class="mt-1 text-sm font-medium text-zinc-800">
                                <c:out value="${not empty application.reviewedAt ? application.reviewedAt : 'Awaiting Security Admin review'}"/>
                            </dd>
                        </div>
                    </dl>

                    <div class="flex flex-wrap items-center justify-between gap-3 border-t border-zinc-100 bg-zinc-50/60 px-6 py-4">
                        <div class="flex flex-wrap gap-2">
                            <a href="${pageContext.request.contextPath}/document-image?appId=${application.applicationId}&type=license"
                               target="_blank"
                               class="rounded-xl border border-zinc-200 bg-white px-3.5 py-2 text-xs font-semibold text-zinc-700 hover:bg-zinc-50">
                                View License Document
                            </a>
                            <a href="${pageContext.request.contextPath}/document-image?appId=${application.applicationId}&type=vehicle"
                               target="_blank"
                               class="rounded-xl border border-zinc-200 bg-white px-3.5 py-2 text-xs font-semibold text-zinc-700 hover:bg-zinc-50">
                                View Vehicle Document
                            </a>
                        </div>

                        <div class="flex flex-wrap items-center gap-2">
                            <% if ("Approved".equalsIgnoreCase(status)) { %>
                            <a href="${pageContext.request.contextPath}/driver/create-route"
                               class="rounded-xl bg-zinc-950 px-4 py-2 text-xs font-semibold text-white transition-colors hover:bg-zinc-800">
                                Create Route
                            </a>
                            <% } %>
                            <a href="${pageContext.request.contextPath}/driver/dashboard"
                               class="rounded-xl border border-zinc-200 bg-white px-4 py-2 text-xs font-semibold text-zinc-700 hover:bg-zinc-50">
                                Back to Dashboard
                            </a>
                        </div>
                    </div>
                </div>
                <% } %>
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