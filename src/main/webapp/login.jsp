<%-- 
    Document   : login
    Created on : 1 Dec 2026, 5:28:31 pm
    Author     : AHMAD DANISH AZHARIN BIN AHMAD JOSLI
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="jakarta.tags.core"%>
<%
    String errorMsg = (String) request.getAttribute("error");
    if ((errorMsg == null || errorMsg.isEmpty()) && "unauthorized".equals(request.getParameter("error"))) {
        errorMsg = "Please sign in to access that page.";
        request.setAttribute("error", errorMsg);
    }
    String successMsg = (String) request.getAttribute("success");
    boolean loggedOut = "true".equals(request.getParameter("logout"));
    boolean registered = "true".equals(request.getParameter("registered"));
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sign In — CampusCarpool</title>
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
        <!-- Left Minimalist Brand Panel -->
        <aside class="relative hidden flex-col justify-between overflow-hidden bg-zinc-950 p-12 text-white lg:col-span-5 lg:flex">
            <div class="pointer-events-none absolute inset-0 bg-grid-dark opacity-60"></div>
            <div class="pointer-events-none absolute -bottom-32 -left-20 h-96 w-96 rounded-full bg-emerald-500/20 blur-3xl"></div>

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
                <div class="inline-flex items-center gap-2 rounded-full border border-white/10 bg-white/5 px-3 py-1 text-xs font-medium text-zinc-300">
                    <span class="h-1.5 w-1.5 rounded-full bg-emerald-400"></span>
                    Role-based access control
                </div>
                <h2 class="mt-5 text-3xl font-bold tracking-tight leading-snug">
                    One account.<br>Every campus commute.
                </h2>
                <p class="mt-4 text-sm leading-relaxed text-zinc-400">
                    Sign in to access your Passenger, Driver, or Administrator workspace automatically routed by your verified role.
                </p>
            </div>

            <p class="relative z-10 text-xs text-zinc-500">
                Secure session authentication active.
            </p>
        </aside>

        <!-- Right Auth Form -->
        <main class="flex flex-col justify-center px-6 py-12 sm:px-12 lg:col-span-7">
            <div class="mx-auto w-full max-w-md">
                <div class="mb-8 flex items-center justify-between lg:hidden">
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
                    <h1 class="text-2xl font-bold tracking-tight text-zinc-950">Welcome back</h1>
                    <p class="mt-2 text-sm text-zinc-500">
                        Enter your credentials to continue to your dashboard.
                    </p>
                </div>

                <!-- Alerts -->
                <c:if test="${not empty error}">
                <div class="mt-6 flex items-start gap-3 rounded-xl border border-red-200 bg-red-50 px-4 py-3 text-sm text-red-700" role="alert">
                    <svg class="mt-0.5 h-4 w-4 shrink-0 text-red-500" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <circle cx="12" cy="12" r="10"/><line x1="12" y1="8" x2="12" y2="12"/><line x1="12" y1="16" x2="12.01" y2="16"/>
                    </svg>
                    <span><c:out value="${error}"/></span>
                </div>
                </c:if>

                <% if (successMsg != null && !successMsg.isEmpty()) { %>
                <div class="mt-6 flex items-start gap-3 rounded-xl border border-emerald-200 bg-emerald-50 px-4 py-3 text-sm text-emerald-800" role="status">
                    <svg class="mt-0.5 h-4 w-4 shrink-0 text-emerald-600" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"/><polyline points="22 4 12 14.01 9 11.01"/>
                    </svg>
                    <span><c:out value="${success}"/></span>
                </div>
                <% } else if (registered) { %>
                <div class="mt-6 flex items-start gap-3 rounded-xl border border-emerald-200 bg-emerald-50 px-4 py-3 text-sm text-emerald-800" role="status">
                    <svg class="mt-0.5 h-4 w-4 shrink-0 text-emerald-600" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"/><polyline points="22 4 12 14.01 9 11.01"/>
                    </svg>
                    <span>Account created successfully. Sign in to continue.</span>
                </div>
                <% } else if (loggedOut) { %>
                <div class="mt-6 flex items-start gap-3 rounded-xl border border-zinc-200 bg-white px-4 py-3 text-sm text-zinc-700" role="status">
                    <svg class="mt-0.5 h-4 w-4 shrink-0 text-zinc-500" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <circle cx="12" cy="12" r="10"/><line x1="12" y1="16" x2="12" y2="12"/><line x1="12" y1="8" x2="12.01" y2="8"/>
                    </svg>
                    <span>You have been signed out safely.</span>
                </div>
                <% } %>

                <!-- Verify action="/login" and input names against LoginServlet.java -->
                <form action="${pageContext.request.contextPath}/login" method="POST" id="loginForm" class="mt-8 space-y-5">
                    <div>
                        <label for="email" class="block text-xs font-semibold uppercase tracking-wider text-zinc-600">
                            Email address
                        </label>
                        <input
                            type="email"
                            id="email"
                            name="email"
                            required
                            autocomplete="email"
                            placeholder="2026123456@student.uitm.edu.my"
                            class="mt-2 block w-full rounded-xl border border-zinc-200 bg-white px-4 py-2.5 text-sm text-zinc-950 placeholder:text-zinc-400 shadow-2xs transition-all focus:border-zinc-950 focus:outline-none focus:ring-2 focus:ring-zinc-950/10">
                    </div>

                    <div>
                        <div class="flex items-center justify-between">
                            <label for="password" class="block text-xs font-semibold uppercase tracking-wider text-zinc-600">
                                Password
                            </label>
                        </div>
                        <div class="relative mt-2">
                            <input
                                type="password"
                                id="password"
                                name="password"
                                required
                                autocomplete="current-password"
                                placeholder="Enter your password"
                                class="block w-full rounded-xl border border-zinc-200 bg-white py-2.5 pl-4 pr-11 text-sm text-zinc-950 placeholder:text-zinc-400 shadow-2xs transition-all focus:border-zinc-950 focus:outline-none focus:ring-2 focus:ring-zinc-950/10">
                            <button type="button" id="togglePassword" aria-label="Toggle password visibility"
                                    class="absolute inset-y-0 right-0 flex items-center px-3.5 text-zinc-400 transition-colors hover:text-zinc-700">
                                <svg id="eyeIcon" class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                    <path d="M2 12s3-7 10-7 10 7 10 7-3 7-10 7-10-7-10-7Z"/>
                                    <circle cx="12" cy="12" r="3"/>
                                </svg>
                            </button>
                        </div>
                    </div>

                    <button type="submit" id="submitBtn"
                            class="mt-2 flex w-full items-center justify-center gap-2 rounded-xl bg-zinc-950 px-4 py-3 text-sm font-semibold text-white shadow-sm transition-all duration-200 hover:bg-zinc-800 active:scale-[0.99]">
                        <span>Sign in</span>
                        <svg class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M5 12h14"/><path d="m12 5 7 7-7 7"/>
                        </svg>
                    </button>
                </form>

                <p class="mt-8 text-center text-sm text-zinc-500">
                    New to CampusCarpool?
                    <a href="${pageContext.request.contextPath}/register.jsp" class="font-semibold text-zinc-950 underline-offset-4 hover:underline">
                        Create an account
                    </a>
                </p>

                <div class="mt-6 text-center">
                    <a href="${pageContext.request.contextPath}/index.jsp" class="inline-flex items-center gap-1.5 text-xs font-medium text-zinc-400 transition-colors hover:text-zinc-700">
                        <svg class="h-3.5 w-3.5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <path d="m12 19-7-7 7-7"/><path d="M19 12H5"/>
                        </svg>
                        Back to home
                    </a>
                </div>
            </div>
        </main>
    </div>

    <script>
        const toggleBtn = document.getElementById('togglePassword');
        const passwordInput = document.getElementById('password');
        toggleBtn.addEventListener('click', () => {
            const isHidden = passwordInput.type === 'password';
            passwordInput.type = isHidden ? 'text' : 'password';
        });
    </script>
</body>
</html>
