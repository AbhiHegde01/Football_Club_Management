<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Club Dashboard - Real Madrid 2014</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/flowbite/2.2.1/flowbite.min.css" rel="stylesheet" />
</head>
<body class="bg-gray-50 h-screen overflow-hidden">
    <jsp:include page="includes/header.jsp" />
    <div class="flex h-screen overflow-hidden bg-white pt-16">
        <jsp:include page="includes/sidebar.jsp" />
        <div id="main-content" class="h-full w-full bg-gray-50 relative overflow-y-auto lg:ml-64">
            <main>
                <div class="pt-6 px-4">
                    <div class="mb-6">
                        <h1 class="text-3xl font-extrabold text-gray-900">Welcome back, Manager! 👋</h1>
                        <p class="text-sm text-gray-500 mt-1">Here's what's happening with your club today.</p>
                    </div>

                    <!-- Top Row: Main Widgets -->
                    <div class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6 mb-6">
                        <!-- Financial Health Widget (Gradient) -->
                        <div class="bg-gradient-to-br from-purple-600 to-blue-700 rounded-3xl p-6 text-white shadow-xl relative overflow-hidden group">
                            <div class="relative z-10">
                                <h3 class="text-sm font-medium opacity-80 uppercase tracking-wider mb-2">Net Balance</h3>
                                <div class="flex items-baseline space-x-2">
                                    <span class="text-4xl font-black">$<fmt:formatNumber value="${netBalance}" type="number" maxFractionDigits="0"/></span>
                                    <span class="text-xs bg-white/20 px-2 py-0.5 rounded-full">+12%</span>
                                </div>
                                <div class="mt-8 grid grid-cols-2 gap-4">
                                    <div>
                                        <p class="text-[10px] uppercase opacity-70">Total Income</p>
                                        <p class="text-lg font-bold">$<fmt:formatNumber value="${totalIncome}" type="number" maxFractionDigits="0"/></p>
                                    </div>
                                    <div>
                                        <p class="text-[10px] uppercase opacity-70">Expenses</p>
                                        <p class="text-lg font-bold">$<fmt:formatNumber value="${totalExpense}" type="number" maxFractionDigits="0"/></p>
                                    </div>
                                </div>
                            </div>
                            <svg class="absolute -right-4 -bottom-4 w-32 h-32 text-white/10 transform rotate-12 transition-transform group-hover:scale-110" fill="currentColor" viewBox="0 0 20 20"><path d="M2 10a8 8 0 018-8v8h8a8 8 0 11-16 0z"></path></svg>
                        </div>

                        <!-- Team Strength Widget -->
                        <div class="bg-white border border-gray-200 rounded-3xl p-6 shadow-sm flex flex-col justify-between">
                            <div class="flex justify-between items-start">
                                <div>
                                    <h3 class="text-sm font-semibold text-gray-500 uppercase">Squad Strength</h3>
                                    <span class="text-4xl font-black text-gray-900 mt-1">${avgRating}</span>
                                    <span class="text-xs text-gray-400 block mt-1">Average Starting XI Rating</span>
                                </div>
                                <div class="p-3 bg-indigo-50 rounded-2xl">
                                    <svg class="w-6 h-6 text-indigo-600" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 19v-6a2 2 0 00-2-2H5a2 2 0 00-2 2v6a2 2 0 002 2h2a2 2 0 002-2zm0 0V9a2 2 0 012-2h2a2 2 0 012 2v10m-6 0a2 2 0 002 2h2a2 2 0 002-2m0 0V5a2 2 0 012-2h2a2 2 0 012 2v14a2 2 0 01-2 2h-2a2 2 0 01-2-2z"></path></svg>
                                </div>
                            </div>
                            <div class="mt-4 flex -space-x-2 overflow-hidden">
                                <c:forEach var="i" begin="1" end="5">
                                    <img class="inline-block h-8 w-8 rounded-full ring-2 ring-white" src="https://ui-avatars.com/api/?name=P${i}&background=random" alt="">
                                </c:forEach>
                                <div class="flex items-center justify-center h-8 w-8 rounded-full ring-2 ring-white bg-gray-100 text-[10px] font-medium text-gray-500">+${playerCount-5}</div>
                            </div>
                        </div>

                        <!-- Next Match Widget -->
                        <div class="bg-white border border-gray-200 rounded-3xl p-6 shadow-sm flex flex-col justify-between">
                            <h3 class="text-sm font-semibold text-gray-500 uppercase mb-4">Upcoming Fixture</h3>
                            <c:choose>
                                <c:when test="${not empty nextFixture}">
                                    <div class="flex items-center justify-between">
                                        <div class="text-center flex-1">
                                            <div class="w-12 h-12 mx-auto bg-blue-100 rounded-xl flex items-center justify-center mb-2">
                                                <span class="text-xl font-bold text-blue-800">RM</span>
                                            </div>
                                            <p class="text-xs font-bold text-gray-900">Real Madrid</p>
                                        </div>
                                        <div class="px-4 text-center">
                                            <span class="text-xs font-black text-gray-300 uppercase italic">VS</span>
                                        </div>
                                        <div class="text-center flex-1">
                                            <div class="w-12 h-12 mx-auto bg-gray-100 rounded-xl flex items-center justify-center mb-2">
                                                <span class="text-xl font-bold text-gray-400">${nextFixture.opponent.substring(0,2).toUpperCase()}</span>
                                            </div>
                                            <p class="text-xs font-bold text-gray-900 truncate w-20 mx-auto">${nextFixture.opponent}</p>
                                        </div>
                                    </div>
                                    <p class="text-center text-[10px] font-medium text-indigo-600 mt-4 uppercase tracking-tighter">${nextFixture.fixtureDate} • ${nextFixture.venue}</p>
                                </c:when>
                                <c:otherwise>
                                    <p class="text-center text-gray-400 italic py-8">No upcoming matches.</p>
                                </c:otherwise>
                            </c:choose>
                        </div>
                    </div>

                    <!-- Bottom Section: Recent Activities and Quick Actions -->
                    <div class="grid grid-cols-1 xl:grid-cols-2 gap-6">
                        <!-- Recent Transactions -->
                        <div class="bg-white shadow rounded-3xl p-6 border border-gray-100">
                            <div class="flex justify-between items-center mb-4">
                                <h3 class="text-lg font-bold text-gray-900">Recent Finances</h3>
                                <a href="finance" class="text-sm font-medium text-blue-600 hover:underline">View All</a>
                            </div>
                            <div class="space-y-4">
                                <c:forEach var="f" items="${recentFinances}">
                                    <div class="flex items-center justify-between">
                                        <div class="flex items-center space-x-3">
                                            <div class="p-2 ${f.transactionType == 'Income' ? 'bg-green-100 text-green-600' : 'bg-red-100 text-red-600'} rounded-lg">
                                                <svg class="w-4 h-4" fill="currentColor" viewBox="0 0 20 20"><path fill-rule="evenodd" d="M4 4a2 2 0 00-2 2v4a2 2 0 002 2V6h10a2 2 0 00-2-2H4zm2 6a2 2 0 012-2h8a2 2 0 012 2v4a2 2 0 01-2 2H8a2 2 0 01-2-2v-4zm6 4a2 2 0 100-4 2 2 0 000 4z" clip-rule="evenodd"></path></svg>
                                            </div>
                                            <div>
                                                <p class="text-sm font-bold text-gray-900">${f.description}</p>
                                                <p class="text-xs text-gray-500">${f.transactionDate}</p>
                                            </div>
                                        </div>
                                        <p class="text-sm font-black ${f.transactionType == 'Income' ? 'text-green-600' : 'text-red-600'}">
                                            ${f.transactionType == 'Income' ? '+' : '-'}$<fmt:formatNumber value="${f.amount}" type="number" maxFractionDigits="0"/>
                                        </p>
                                    </div>
                                </c:forEach>
                            </div>
                        </div>

                        <!-- Quick Actions & Stats -->
                        <div class="space-y-6">
                            <div class="bg-white shadow rounded-3xl p-6 border border-gray-100">
                                <h3 class="text-lg font-bold text-gray-900 mb-4">Tactical Actions</h3>
                                <div class="grid grid-cols-2 gap-4">
                                    <a href="club" class="flex flex-col items-center justify-center p-4 bg-gray-50 rounded-2xl hover:bg-indigo-50 transition-colors group">
                                        <svg class="w-8 h-8 text-gray-400 group-hover:text-indigo-600 mb-2" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M11 3.055A9.001 9.001 0 1020.945 13H11V3.055z"></path><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M20.488 9H15V3.512A9.025 9.001 0 0120.488 9z"></path></svg>
                                        <span class="text-sm font-semibold text-gray-700">Set Formation</span>
                                    </a>
                                    <a href="players?action=new" class="flex flex-col items-center justify-center p-4 bg-gray-50 rounded-2xl hover:bg-blue-50 transition-colors group">
                                        <svg class="w-8 h-8 text-gray-400 group-hover:text-blue-600 mb-2" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M18 9v3m0 0v3m0-3h3m-3 0h-3m-2-5a4 4 0 11-8 0 4 4 0 018 0zM3 20a6 6 0 0112 0v1H3v-1z"></path></svg>
                                        <span class="text-sm font-semibold text-gray-700">Add Player</span>
                                    </a>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </main>
            <jsp:include page="includes/footer.jsp" />
        </div>
    </div>
</body>
</html>
