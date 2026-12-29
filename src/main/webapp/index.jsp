<%-- 
    Document   : index
    Created on : 1 Dec 2026, 5:28:20 pm
    Author     : AHMAD DANISH AZHARIN BIN AHMAD JOSLI
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en" class="scroll-smooth">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CampusCarpool — Shared Campus Mobility</title>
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
        @keyframes fadeUp {
            from { opacity: 0; transform: translateY(14px); }
            to { opacity: 1; transform: translateY(0); }
        }
        .animate-fade-up { animation: fadeUp 0.6s cubic-bezier(0.16, 1, 0.3, 1) forwards; }
        .delay-100 { animation-delay: 100ms; opacity: 0; }
        .delay-200 { animation-delay: 200ms; opacity: 0; }
        .bg-grid {
            background-image: radial-gradient(rgba(24, 24, 27, 0.08) 1px, transparent 1px);
            background-size: 24px 24px;
        }

        /* Motion */
        @keyframes wordIn { from { opacity: 0; filter: blur(12px); transform: translateY(.35em); } }
        @keyframes travel { from { top: 0; opacity: 0; } 15%, 85% { opacity: 1; } to { top: 100%; opacity: 0; } }
        .word { display: inline-block; animation: wordIn 1s cubic-bezier(.16,1,.3,1) both; }
        .track { position: relative; }
        .track::after {
            content: ""; position: absolute; left: -2.5px; width: 6px; height: 6px; margin-top: -3px;
            border-radius: 99px; background: #10b981; box-shadow: 0 0 10px 3px rgba(16,185,129,.4);
            animation: travel 2.4s ease-in-out infinite;
        }
        #roles > div:hover {
            background-image: radial-gradient(260px circle at var(--x) var(--y), rgba(16,185,129,.12), transparent 70%);
        }
        @media (prefers-reduced-motion: reduce) {
            .word, .track::after, .animate-fade-up { animation: none; opacity: 1; }
            .track::after { display: none; }
        }
    </style>
</head>
<body class="bg-zinc-50 text-zinc-950 font-sans antialiased selection:bg-emerald-500/20 selection:text-emerald-950">

    <!-- Navigation -->
    <header class="sticky top-0 z-50 border-b border-zinc-200/80 bg-white/80 backdrop-blur-md">
        <div class="mx-auto flex h-16 max-w-6xl items-center justify-between px-6">
            <a href="${pageContext.request.contextPath}/index.jsp" class="flex items-center gap-2.5 group">
                <span class="flex h-8 w-8 items-center justify-center rounded-lg bg-zinc-950 text-white transition-transform duration-200 group-hover:scale-105">
                    <svg class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M19 17h2c.6 0 1-.4 1-1v-3c0-.9-.7-1.7-1.5-1.9C18.7 10.6 16 10 16 10s-1.3-1.4-2.2-2.3c-.5-.4-1.1-.7-1.8-.7H5c-.6 0-1.1.4-1.4.9l-1.4 2.9A3.7 3.7 0 0 0 2 12v4c0 .6.4 1 1 1h2"/>
                        <circle cx="7" cy="17" r="2"/>
                        <path d="M9 17h6"/>
                        <circle cx="17" cy="17" r="2"/>
                    </svg>
                </span>
                <span class="text-sm font-semibold tracking-tight text-zinc-950">CampusCarpool</span>
            </a>

            <nav class="hidden items-center gap-8 text-sm font-medium text-zinc-600 md:flex">
                <a href="#how-it-works" class="transition-colors hover:text-zinc-950">How it works</a>
                <a href="#roles" class="transition-colors hover:text-zinc-950">Roles</a>
            </nav>

            <div class="flex items-center gap-3">
                <a href="${pageContext.request.contextPath}/login.jsp"
                   class="rounded-lg px-3.5 py-2 text-sm font-medium text-zinc-700 transition-colors hover:bg-zinc-100 hover:text-zinc-950">
                    Sign in
                </a>
                <a href="${pageContext.request.contextPath}/register.jsp"
                   class="rounded-lg bg-zinc-950 px-4 py-2 text-sm font-medium text-white shadow-xs transition-all duration-200 hover:bg-zinc-800 active:scale-[0.98]">
                    Get started
                </a>
            </div>
        </div>
    </header>

    <!-- Hero Section -->
    <main class="relative overflow-hidden">
        <div class="pointer-events-none absolute inset-0 bg-grid [mask-image:linear-gradient(to_bottom,white,transparent_75%)]"></div>
        <div class="pointer-events-none absolute -top-24 left-1/2 h-96 w-[40rem] -translate-x-1/2 rounded-full bg-emerald-500/10 blur-3xl"></div>

        <section class="relative mx-auto max-w-6xl px-6 pb-24 pt-20 md:pt-28">
            <div class="grid items-center gap-14 lg:grid-cols-12">
                <!-- Left Copy -->
                <div class="lg:col-span-7 animate-fade-up">
                    <div class="mb-6 inline-flex items-center gap-2 rounded-full border border-zinc-200 bg-white px-3 py-1 text-xs font-medium text-zinc-700 shadow-2xs">
                        <span class="relative flex h-2 w-2">
                            <span class="absolute inline-flex h-full w-full animate-ping rounded-full bg-emerald-400 opacity-75"></span>
                            <span class="relative inline-flex h-2 w-2 rounded-full bg-emerald-500"></span>
                        </span>
                        Verified campus ride-sharing network
                    </div>

                    <h1 class="text-4xl font-bold tracking-tight text-zinc-950 sm:text-5xl lg:text-[3.25rem] lg:leading-[1.1]">
                        <span class="word">Commute</span> <span class="word [animation-delay:.1s]">together.</span><br>
                        <span class="text-zinc-400"><span class="word [animation-delay:.25s]">Cut</span> <span class="word [animation-delay:.35s]">costs,</span> <span class="word [animation-delay:.45s]">not</span> <span class="word [animation-delay:.55s]">schedules.</span></span>
                    </h1>

                    <p class="mt-6 max-w-xl text-base leading-relaxed text-zinc-600 sm:text-lg">
                        Match with verified students heading along your exact campus route. Publish spare seats as a driver or reserve reliable daily rides as a passenger in seconds.
                    </p>

                    <div class="mt-9 flex flex-wrap items-center gap-3.5">
                        <a href="${pageContext.request.contextPath}/register.jsp"
                           class="inline-flex items-center gap-2 rounded-xl bg-zinc-950 px-5 py-3 text-sm font-semibold text-white shadow-sm transition-all duration-200 hover:-translate-y-0.5 hover:bg-zinc-800 active:scale-[0.98]">
                            Create account
                            <svg class="h-4 w-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M5 12h14"/><path d="m12 5 7 7-7 7"/>
                            </svg>
                        </a>
                        <a href="${pageContext.request.contextPath}/login.jsp"
                           class="inline-flex items-center gap-2 rounded-xl border border-zinc-200 bg-white px-5 py-3 text-sm font-semibold text-zinc-900 shadow-2xs transition-all duration-200 hover:border-zinc-300 hover:bg-zinc-50">
                            Sign in to dashboard
                        </a>
                    </div>
                </div>

                <!-- Right Live Route Visual Card -->
                <div class="lg:col-span-5 animate-fade-up delay-100">
                    <div class="rounded-2xl border border-zinc-200/90 bg-white p-6 shadow-xl shadow-zinc-950/[0.04]">
                        <div class="flex items-center justify-between border-b border-zinc-100 pb-4">
                            <div>
                                <p class="text-xs font-medium uppercase tracking-wider text-zinc-400">Live Route Preview</p>
                                <p class="mt-0.5 text-sm font-semibold text-zinc-950">Morning Campus Corridor</p>
                            </div>
                            <span class="inline-flex items-center gap-1.5 rounded-full bg-emerald-50 px-2.5 py-1 text-xs font-medium text-emerald-700 ring-1 ring-inset ring-emerald-600/15">
                                <span class="h-1.5 w-1.5 rounded-full bg-emerald-500"></span>
                                Open seats
                            </span>
                        </div>

                        <!-- Route Timeline -->
                        <div class="mt-5 space-y-4">
                            <div class="flex gap-3.5">
                                <div class="flex flex-col items-center pt-1">
                                    <span class="h-2.5 w-2.5 rounded-full border-2 border-zinc-950 bg-white"></span>
                                    <span class="track my-1 h-10 w-px bg-zinc-200"></span>
                                    <span class="h-2.5 w-2.5 rounded-full bg-emerald-500"></span>
                                </div>
                                <div class="flex-1 space-y-5">
                                    <div class="flex items-start justify-between">
                                        <div>
                                            <p class="text-sm font-semibold text-zinc-950">Residential College Gate</p>
                                            <p class="text-xs text-zinc-500">Pickup checkpoint</p>
                                        </div>
                                        <span class="text-xs font-medium tabular-nums text-zinc-500">07:45 AM</span>
                                    </div>
                                    <div class="flex items-start justify-between">
                                        <div>
                                            <p class="text-sm font-semibold text-zinc-950">Main Faculty Complex</p>
                                            <p class="text-xs text-zinc-500">Drop-off bay</p>
                                        </div>
                                        <span class="text-xs font-medium tabular-nums text-zinc-500">08:05 AM</span>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <div class="mt-6 grid grid-cols-3 gap-3 rounded-xl bg-zinc-50 p-3.5 ring-1 ring-zinc-100">
                            <div>
                                <p class="text-[11px] font-medium text-zinc-500">Capacity</p>
                                <p class="mt-0.5 text-sm font-semibold text-zinc-950">3 Seats</p>
                            </div>
                            <div>
                                <p class="text-[11px] font-medium text-zinc-500">Cost Split</p>
                                <p class="mt-0.5 text-sm font-semibold text-zinc-950">Shared</p>
                            </div>
                            <div>
                                <p class="text-[11px] font-medium text-zinc-500">Access</p>
                                <p class="mt-0.5 text-sm font-semibold text-emerald-700">Verified</p>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- How It Works / Role Pillars -->
        <section id="how-it-works" class="border-t border-zinc-200/80 bg-white py-20">
            <div class="mx-auto max-w-6xl px-6">
                <div class="max-w-xl">
                    <p class="text-xs font-semibold uppercase tracking-wider text-emerald-600">Built for daily schedules</p>
                    <h2 class="mt-2 text-2xl font-bold tracking-tight text-zinc-950 sm:text-3xl">
                        Minimal friction from sign-up to drop-off.
                    </h2>
                </div>

                <div id="roles" class="mt-12 grid gap-6 md:grid-cols-3">
                    <!-- Passenger -->
                    <div class="group rounded-2xl border border-zinc-200/80 bg-zinc-50/50 p-6 transition-all duration-200 hover:-translate-y-0.5 hover:border-zinc-300 hover:bg-white hover:shadow-md hover:shadow-zinc-950/[0.03]">
                        <div class="flex h-10 w-10 items-center justify-center rounded-xl bg-white text-zinc-900 shadow-2xs ring-1 ring-zinc-200">
                            <svg class="h-5 w-5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round">
                                <circle cx="11" cy="11" r="8"/><path d="m21 21-4.3-4.3"/>
                            </svg>
                        </div>
                        <h3 class="mt-5 text-base font-semibold text-zinc-950">For Passengers</h3>
                        <p class="mt-2 text-sm leading-relaxed text-zinc-600">
                            Browse scheduled routes by pickup point and departure time. Reserve a confirmed seat without endless group chat messages.
                        </p>
                    </div>

                    <!-- Driver -->
                    <div class="group rounded-2xl border border-zinc-200/80 bg-zinc-50/50 p-6 transition-all duration-200 hover:-translate-y-0.5 hover:border-zinc-300 hover:bg-white hover:shadow-md hover:shadow-zinc-950/[0.03]">
                        <div class="flex h-10 w-10 items-center justify-center rounded-xl bg-white text-zinc-900 shadow-2xs ring-1 ring-zinc-200">
                            <svg class="h-5 w-5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round">
                                <circle cx="12" cy="12" r="10"/><circle cx="12" cy="12" r="2"/><path d="M12 14v8"/><path d="m10 12-7.5-2.5"/><path d="m14 12 7.5-2.5"/>
                            </svg>
                        </div>
                        <h3 class="mt-5 text-base font-semibold text-zinc-950">For Drivers</h3>
                        <p class="mt-2 text-sm leading-relaxed text-zinc-600">
                            Post your existing commute in under a minute, manage seat capacity, approve riders, and offset daily fuel expenses.
                        </p>
                    </div>

                    <!-- Admin -->
                    <div class="group rounded-2xl border border-zinc-200/80 bg-zinc-50/50 p-6 transition-all duration-200 hover:-translate-y-0.5 hover:border-zinc-300 hover:bg-white hover:shadow-md hover:shadow-zinc-950/[0.03]">
                        <div class="flex h-10 w-10 items-center justify-center rounded-xl bg-white text-zinc-900 shadow-2xs ring-1 ring-zinc-200">
                            <svg class="h-5 w-5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.75" stroke-linecap="round" stroke-linejoin="round">
                                <path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10"/>
                                <path d="m9 12 2 2 4-4"/>
                            </svg>
                        </div>
                        <h3 class="mt-5 text-base font-semibold text-zinc-950">Role-Based Governance</h3>
                        <p class="mt-2 text-sm leading-relaxed text-zinc-600">
                            Protected sessions and dedicated administrative oversight keep campus accounts, drivers, and active trips accountable.
                        </p>
                    </div>
                </div>
            </div>
        </section>
    </main>

    <!-- Footer -->
    <footer class="border-t border-zinc-200/80 bg-zinc-50 py-8">
        <div class="mx-auto flex max-w-6xl flex-col items-center justify-between gap-4 px-6 text-xs text-zinc-500 sm:flex-row">
            <p>CampusCarpool System. Built for verified university commuting.</p>
            <div class="flex items-center gap-5">
                <a href="${pageContext.request.contextPath}/login.jsp" class="hover:text-zinc-900 transition-colors">Sign in</a>
                <a href="${pageContext.request.contextPath}/register.jsp" class="hover:text-zinc-900 transition-colors">Register</a>
            </div>
        </div>
    </footer>

    <script>
        document.querySelectorAll('#roles > div').forEach(card => {
            card.addEventListener('mousemove', e => {
                const box = card.getBoundingClientRect();
                card.style.setProperty('--x', (e.clientX - box.left) + 'px');
                card.style.setProperty('--y', (e.clientY - box.top) + 'px');
            });
        });
    </script>
</body>
</html>
