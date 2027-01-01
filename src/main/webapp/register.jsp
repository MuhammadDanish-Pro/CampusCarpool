<%-- 
    Document   : register
    Created on : 1 Dec 2026, 5:28:40 pm
    Author     : AHMAD DANISH AZHARIN BIN AHMAD JOSLI
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core"%>
<%
    String selectedRole = (String) request.getAttribute("role");
    boolean isDriverSelected = "driver".equalsIgnoreCase(selectedRole);
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Create Account — CampusCarpool</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700&display=swap" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/@tailwindcss/browser@4"></script>
    <style type="text/tailwindcss">
        @theme {
            --font-sans: "Plus Jakarta Sans", ui-sans-serif, system-ui, sans-serif;
        }
    </style>
    <style>
        .bg-grid-dark {
            background-image: radial-gradient(rgba(255, 255, 255, 0.1) 1px, transparent 1px);
            background-size: 24px 24px;
        }
    </style>
</head>
<body class="min-h-screen bg-zinc-50 font-sans text-zinc-950 antialiased">

    <div class="grid min-h-screen lg:grid-cols-12">
        <!-- Left Brand Panel -->
        <aside class="relative hidden flex-col justify-between overflow-hidden bg-zinc-950 p-12 text-white lg:col-span-5 lg:flex">
            <div class="pointer-events-none absolute inset-0 bg-grid-dark opacity-60"></div>
            <div class="pointer-events-none absolute -top-24 -right-24 h-96 w-96 rounded-full bg-emerald-500/20 blur-3xl"></div>

            <div class="relative z-10">
                <a href="${pageContext.request.contextPath}/index.jsp" class="inline-flex items-center gap-2.5">
                    <span class="flex h-8 w-8 items-center justify-center rounded-lg bg-white text-zinc-950">
                        <svg class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M19 17h2c.6 0 1-.4 1-1v-3c0-.9-.7-1.7-1.5-1.9C18.7 10.6 16 10 16 10s-1.3-1.4-2.2-2.3c-.5-.4-1.1-.7-1.8-.7H5c-.6 0-1.1.4-1.4.9l-1.4 2.9A3.7 3.7 0 0 0 2 12v4c0 .6.4 1 1 1h2"/>
                            <circle cx="7" cy="17" r="2"/><path d="M9 17h6"/><circle cx="17" cy="17" r="2"/>
                        </svg>
                    </span>
                    <span class="text-sm font-semibold tracking-tight">CampusCarpool</span>
                </a>
            </div>

            <div class="relative z-10 max-w-sm">
                <h2 class="text-3xl font-bold tracking-tight leading-snug">
                    Join your campus network in sixty seconds.
                </h2>
                <ul class="mt-6 space-y-4 text-sm text-zinc-400">
                    <li class="flex items-start gap-3">
                        <span class="mt-0.5 flex h-5 w-5 shrink-0 items-center justify-center rounded-full bg-emerald-500/15 text-emerald-400">
                            <svg class="h-3 w-3" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><polyline points="20 6 9 17 4 12"/></svg>
                        </span>
                        Choose Passenger or Driver mode based on how you commute.
                    </li>
                    <li class="flex items-start gap-3">
                        <span class="mt-0.5 flex h-5 w-5 shrink-0 items-center justify-center rounded-full bg-emerald-500/15 text-emerald-400">
                            <svg class="h-3 w-3" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><polyline points="20 6 9 17 4 12"/></svg>
                        </span>
                        Passwords are hashed securely before storage.
                    </li>
                    <li class="flex items-start gap-3">
                        <span class="mt-0.5 flex h-5 w-5 shrink-0 items-center justify-center rounded-full bg-emerald-500/15 text-emerald-400">
                            <svg class="h-3 w-3" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5"><polyline points="20 6 9 17 4 12"/></svg>
                        </span>
                        Immediate access to your role-specific workspace.
                    </li>
                </ul>
            </div>

            <p class="relative z-10 text-xs text-zinc-500">
                Verified campus commuter onboarding.
            </p>
        </aside>

        <!-- Right Registration Form -->
        <main class="flex flex-col justify-center px-6 py-10 sm:px-12 lg:col-span-7">
            <div class="mx-auto w-full max-w-lg">
                <div class="mb-6 flex items-center lg:hidden">
                    <a href="${pageContext.request.contextPath}/index.jsp" class="flex items-center gap-2">
                        <span class="flex h-8 w-8 items-center justify-center rounded-lg bg-zinc-950 text-white">
                            <svg class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M19 17h2c.6 0 1-.4 1-1v-3c0-.9-.7-1.7-1.5-1.9C18.7 10.6 16 10 16 10s-1.3-1.4-2.2-2.3c-.5-.4-1.1-.7-1.8-.7H5c-.6 0-1.1.4-1.4.9l-1.4 2.9A3.7 3.7 0 0 0 2 12v4c0 .6.4 1 1 1h2"/>
                                <circle cx="7" cy="17" r="2"/><path d="M9 17h6"/><circle cx="17" cy="17" r="2"/>
                            </svg>
                        </span>
                        <span class="text-sm font-semibold">CampusCarpool</span>
                    </a>
                </div>

                <div>
                    <h1 class="text-2xl font-bold tracking-tight text-zinc-950">Create your account</h1>
                    <p class="mt-1.5 text-sm text-zinc-500">
                        Select your role and fill in your campus details.
                    </p>
                </div>

                <c:if test="${not empty error}">
                <div class="mt-5 flex items-start gap-3 rounded-xl border border-red-200 bg-red-50 px-4 py-3 text-sm text-red-700" role="alert">
                    <svg class="mt-0.5 h-4 w-4 shrink-0 text-red-500" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="12"/><line x1="12" y1="16" x2="12.01" y2="16"/>
                    </svg>
                    <span><c:out value="${error}"/></span>
                </div>
                </c:if>

                <form action="${pageContext.request.contextPath}/register" method="POST" id="registerForm" class="mt-7 space-y-5">

                    <!-- Interactive Role Cards -->
                    <div>
                        <span class="block text-xs font-semibold uppercase tracking-wider text-zinc-600">Select role</span>
                        <div class="mt-2 grid grid-cols-2 gap-3">
                            <label class="relative cursor-pointer">
                                <input type="radio" name="role" value="passenger" <%= !isDriverSelected ? "checked" : "" %> class="peer sr-only">
                                <div class="rounded-xl border border-zinc-200 bg-white p-4 transition-all hover:border-zinc-300 peer-checked:border-zinc-950 peer-checked:ring-1 peer-checked:ring-zinc-950 peer-checked:[&_.role-dot]:border-zinc-950 peer-checked:[&_.role-dot]:bg-zinc-950">
                                    <div class="flex items-center justify-between">
                                        <span class="text-sm font-semibold text-zinc-950">Passenger</span>
                                        <span class="role-dot flex h-4 w-4 items-center justify-center rounded-full border border-zinc-300 transition-colors">
                                            <span class="h-1.5 w-1.5 rounded-full bg-white"></span>
                                        </span>
                                    </div>
                                    <p class="mt-1 text-xs text-zinc-500">Find and book daily campus rides</p>
                                </div>
                            </label>

                            <label class="relative cursor-pointer">
                                <input type="radio" name="role" value="driver" <%= isDriverSelected ? "checked" : "" %> class="peer sr-only">
                                <div class="rounded-xl border border-zinc-200 bg-white p-4 transition-all hover:border-zinc-300 peer-checked:border-zinc-950 peer-checked:ring-1 peer-checked:ring-zinc-950 peer-checked:[&_.role-dot]:border-zinc-950 peer-checked:[&_.role-dot]:bg-zinc-950">
                                    <div class="flex items-center justify-between">
                                        <span class="text-sm font-semibold text-zinc-950">Driver</span>
                                        <span class="role-dot flex h-4 w-4 items-center justify-center rounded-full border border-zinc-300 transition-colors">
                                            <span class="h-1.5 w-1.5 rounded-full bg-white"></span>
                                        </span>
                                    </div>
                                    <p class="mt-1 text-xs text-zinc-500">Offer spare seats and split fuel</p>
                                </div>
                            </label>
                        </div>
                    </div>

                    <div class="grid gap-4 sm:grid-cols-2">
                        <div>
                            <label for="fullName" class="block text-xs font-semibold uppercase tracking-wider text-zinc-600">
                                Full name
                            </label>
                            <input
                                type="text"
                                id="fullName"
                                name="fullName"
                                maxlength="100"
                                required
                                value="<c:out value='${fullName}'/>"
                                autocomplete="name"
                                placeholder="Full legal name"
                                class="mt-2 block w-full rounded-xl border border-zinc-200 bg-white px-4 py-2.5 text-sm text-zinc-950 placeholder:text-zinc-400 shadow-2xs transition-all focus:border-zinc-950 focus:outline-none focus:ring-2 focus:ring-zinc-950/10">
                        </div>

                        <div>
                            <label for="studentStaffId" class="block text-xs font-semibold uppercase tracking-wider text-zinc-600">
                                Student / Staff ID
                            </label>
                            <input
                                type="text"
                                id="studentStaffId"
                                name="studentStaffId"
                                maxlength="20"
                                required
                                value="<c:out value='${studentStaffId}'/>"
                                placeholder="e.g. 2026123456"
                                class="mt-2 block w-full rounded-xl border border-zinc-200 bg-white px-4 py-2.5 text-sm text-zinc-950 placeholder:text-zinc-400 shadow-2xs transition-all focus:border-zinc-950 focus:outline-none focus:ring-2 focus:ring-zinc-950/10">
                        </div>
                    </div>

                    <div>
                        <label for="email" class="block text-xs font-semibold uppercase tracking-wider text-zinc-600">
                            UiTM email
                        </label>
                        <input
                            type="email"
                            id="email"
                            name="email"
                            maxlength="100"
                            required
                            value="<c:out value='${email}'/>"
                            autocomplete="email"
                            pattern="([0-9]{10}@student|[a-zA-Z0-9._%+-]+@staff)\.uitm\.edu\.my"
                            title="Use your UiTM email, e.g. 2026123456@student.uitm.edu.my or name@staff.uitm.edu.my"
                            placeholder="2026123456@student.uitm.edu.my"
                            class="mt-2 block w-full rounded-xl border border-zinc-200 bg-white px-4 py-2.5 text-sm text-zinc-950 placeholder:text-zinc-400 shadow-2xs transition-all focus:border-zinc-950 focus:outline-none focus:ring-2 focus:ring-zinc-950/10">
                        <p class="mt-1.5 text-xs text-zinc-500">Only @student.uitm.edu.my or @staff.uitm.edu.my</p>
                    </div>

                    <div>
                        <label for="phoneNumber" class="block text-xs font-semibold uppercase tracking-wider text-zinc-600">
                            Phone number
                        </label>
                        <input
                            type="tel"
                            id="phoneNumber"
                            name="phoneNumber"
                            maxlength="15"
                            required
                            value="<c:out value='${phoneNumber}'/>"
                            autocomplete="tel"
                            placeholder="01X-XXXXXXX"
                            class="mt-2 block w-full rounded-xl border border-zinc-200 bg-white px-4 py-2.5 text-sm text-zinc-950 placeholder:text-zinc-400 shadow-2xs transition-all focus:border-zinc-950 focus:outline-none focus:ring-2 focus:ring-zinc-950/10">
                    </div>

                    <div class="grid gap-4 sm:grid-cols-2">
                        <div>
                            <label for="password" class="block text-xs font-semibold uppercase tracking-wider text-zinc-600">
                                Password
                            </label>
                            <input
                                type="password"
                                id="password"
                                name="password"
                                required
                                minlength="6"
                                autocomplete="new-password"
                                placeholder="Min. 6 characters"
                                class="mt-2 block w-full rounded-xl border border-zinc-200 bg-white px-4 py-2.5 text-sm text-zinc-950 placeholder:text-zinc-400 shadow-2xs transition-all focus:border-zinc-950 focus:outline-none focus:ring-2 focus:ring-zinc-950/10">
                        </div>

                        <div>
                            <label for="confirmPassword" class="block text-xs font-semibold uppercase tracking-wider text-zinc-600">
                                Confirm password
                            </label>
                            <input
                                type="password"
                                id="confirmPassword"
                                name="confirmPassword"
                                required
                                minlength="6"
                                autocomplete="new-password"
                                placeholder="Repeat password"
                                class="mt-2 block w-full rounded-xl border border-zinc-200 bg-white px-4 py-2.5 text-sm text-zinc-950 placeholder:text-zinc-400 shadow-2xs transition-all focus:border-zinc-950 focus:outline-none focus:ring-2 focus:ring-zinc-950/10">
                        </div>
                    </div>

                    <p id="matchWarning" class="hidden text-xs font-medium text-red-600">
                        Passwords do not match.
                    </p>

                    <button type="submit"
                            class="mt-2 flex w-full items-center justify-center gap-2 rounded-xl bg-zinc-950 px-4 py-3 text-sm font-semibold text-white shadow-sm transition-all duration-200 hover:bg-zinc-800 active:scale-[0.99]">
                        <span>Create account</span>
                        <svg class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M5 12h14"/><path d="m12 5 7 7-7 7"/>
                        </svg>
                    </button>
                </form>

                <p class="mt-7 text-center text-sm text-zinc-500">
                    Already registered?
                    <a href="${pageContext.request.contextPath}/login.jsp" class="font-semibold text-zinc-950 underline-offset-4 hover:underline">
                        Sign in
                    </a>
                </p>
            </div>
        </main>
    </div>

    <script>
        const form = document.getElementById('registerForm');
        const pwd = document.getElementById('password');
        const confirmPwd = document.getElementById('confirmPassword');
        const warning = document.getElementById('matchWarning');

        function checkMatch() {
            if (confirmPwd.value && pwd.value !== confirmPwd.value) {
                warning.classList.remove('hidden');
                confirmPwd.classList.add('border-red-400');
                return false;
            }
            warning.classList.add('hidden');
            confirmPwd.classList.remove('border-red-400');
            return true;
        }

        pwd.addEventListener('input', checkMatch);
        confirmPwd.addEventListener('input', checkMatch);
        form.addEventListener('submit', (e) => {
            if (!checkMatch()) {
                e.preventDefault();
                confirmPwd.focus();
            }
        });
    </script>
</body>
</html>
