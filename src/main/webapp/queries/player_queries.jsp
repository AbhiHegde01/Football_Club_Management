<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Player Statistics & Analytics - FootballClub</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <style>
        .pitch-bg {
            background-color: #4ade80;
            background-image: 
                radial-gradient(circle at 50% 50%, transparent 20%, rgba(255,255,255,0.2) 21%, transparent 22%),
                linear-gradient(90deg, rgba(255,255,255,0.3) 1px, transparent 1px),
                linear-gradient(rgba(255,255,255,0.3) 1px, transparent 1px);
            background-size: 100% 100%, 50% 100%, 100% 50%;
            position: relative;
            border: 4px solid white;
        }
        .goal-point {
            position: absolute;
            width: 12px;
            height: 12px;
            background: rgba(239, 68, 68, 0.7);
            border-radius: 50%;
            transform: translate(-50%, -50%);
            box-shadow: 0 0 10px rgba(239, 68, 68, 0.9);
        }
    </style>
</head>
<body class="bg-gray-50 h-screen overflow-hidden">
    <jsp:include page="../includes/header.jsp" />
    <div class="flex h-screen overflow-hidden bg-white pt-16">
        <jsp:include page="../includes/sidebar.jsp" />
        <div id="main-content" class="h-full w-full bg-gray-50 relative overflow-y-auto lg:ml-64">
            <main class="p-6">
                <div class="flex justify-between items-center mb-6">
                    <h1 class="text-3xl font-bold text-gray-900">Performance Analytics</h1>
                </div>

                <!-- Search & Filters -->
                <div class="bg-white shadow rounded-xl p-6 mb-8 border border-gray-100">
                    <form action="queries" method="get" class="grid grid-cols-1 md:grid-cols-4 gap-6 items-end">
                        <input type="hidden" name="type" value="players">
                        <div class="col-span-1">
                            <label class="block text-sm font-semibold text-gray-700 mb-2">Search Player</label>
                            <input type="text" name="playerName" value="${param.playerName}" placeholder="e.g. Cristiano Ronaldo" 
                                class="w-full border border-gray-300 rounded-lg px-4 py-2.5 focus:ring-2 focus:ring-blue-500 focus:border-blue-500 transition-all">
                        </div>
                        <div class="col-span-1">
                            <label class="block text-sm font-semibold text-gray-700 mb-2">Nationality</label>
                            <input type="text" name="nationality" value="${param.nationality}" placeholder="e.g. Portugal" 
                                class="w-full border border-gray-300 rounded-lg px-4 py-2.5 focus:ring-2 focus:ring-blue-500 focus:border-blue-500 transition-all">
                        </div>
                        <div class="col-span-1">
                            <button type="submit" class="w-full bg-blue-700 text-white px-6 py-2.5 rounded-lg font-semibold hover:bg-blue-800 transform active:scale-95 transition-all shadow-md">
                                Update Dashboard
                            </button>
                        </div>
                        <div class="col-span-1">
                            <a href="queries?type=players" class="block text-center text-sm text-blue-600 hover:text-blue-800 font-medium">Clear All Filters</a>
                        </div>
                    </form>
                </div>

                <div class="grid grid-cols-1 xl:grid-cols-3 gap-8">
                    <!-- Stats Table -->
                    <div class="xl:col-span-2 space-y-8">
                        <div class="bg-white shadow-xl rounded-2xl overflow-hidden border border-gray-100">
                            <div class="bg-gray-50 px-6 py-4 border-b border-gray-200">
                                <h2 class="text-lg font-bold text-gray-800">Player Metrics</h2>
                            </div>
                            <div class="overflow-x-auto">
                                <table class="min-w-full divide-y divide-gray-200">
                                    <thead class="bg-gray-50">
                                        <tr>
                                            <th class="px-6 py-4 text-left text-xs font-bold text-gray-500 uppercase tracking-wider">Player</th>
                                            <th class="px-6 py-4 text-center text-xs font-bold text-gray-500 uppercase tracking-wider">Goals</th>
                                            <th class="px-6 py-4 text-center text-xs font-bold text-gray-500 uppercase tracking-wider">Passes</th>
                                            <th class="px-6 py-4 text-center text-xs font-bold text-gray-500 uppercase tracking-wider">Outside Box</th>
                                            <th class="px-6 py-4 text-center text-xs font-bold text-gray-500 uppercase tracking-wider">Penalties</th>
                                        </tr>
                                    </thead>
                                    <tbody class="bg-white divide-y divide-gray-200">
                                        <c:forEach var="p" items="${players}">
                                            <tr class="hover:bg-blue-50 transition-colors cursor-pointer" onclick="updateHeatmap(${p.id})">
                                                <td class="px-6 py-4 whitespace-nowrap">
                                                    <div class="flex items-center">
                                                        <div class="h-10 w-10 flex-shrink-0">
                                                            <img class="h-10 w-10 rounded-full border-2 border-gray-200" src="${pageContext.request.contextPath}/${p.photoUrl}" alt="">
                                                        </div>
                                                        <div class="ml-4">
                                                            <div class="text-sm font-bold text-gray-900">${p.name}</div>
                                                            <div class="text-xs text-gray-500">${p.position} | #${p.jerseyNumber}</div>
                                                        </div>
                                                    </div>
                                                </td>
                                                <td class="px-6 py-4 whitespace-nowrap text-center">
                                                    <span class="px-3 py-1 text-sm font-bold text-blue-700 bg-blue-100 rounded-full">${p.goals}</span>
                                                </td>
                                                <td class="px-6 py-4 whitespace-nowrap text-center text-sm font-medium text-gray-700">
                                                    ${p.successfulPasses}
                                                </td>
                                                <td class="px-6 py-4 whitespace-nowrap text-center text-sm font-medium text-gray-700">
                                                    ${p.goalsOutsideBox}
                                                </td>
                                                <td class="px-6 py-4 whitespace-nowrap text-center text-sm font-medium text-gray-700">
                                                    ${p.penalties}
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>

                    <!-- Heatmap / Pitch -->
                    <div class="xl:col-span-1">
                        <div class="bg-white shadow-xl rounded-2xl p-6 border border-gray-100 sticky top-4">
                            <h2 class="text-lg font-bold text-gray-800 mb-4">Goal Heatmap</h2>
                            <div class="pitch-bg w-full aspect-[2/3] rounded-lg shadow-inner overflow-hidden mb-4" id="heatmap-pitch">
                                <!-- Center line -->
                                <div class="absolute top-1/2 left-0 w-full h-1 bg-white opacity-40"></div>
                                <!-- Penalty Area (Top) -->
                                <div class="absolute top-0 left-1/4 w-1/2 h-1/6 border-2 border-white opacity-40"></div>
                                <!-- Penalty Area (Bottom) -->
                                <div class="absolute bottom-0 left-1/4 w-1/2 h-1/6 border-2 border-white opacity-40"></div>
                                
                                <div id="goals-container">
                                    <!-- Goal points will be injected here -->
                                </div>
                            </div>
                            <p class="text-xs text-gray-500 italic">Showing goal distribution for the selected player/team. Click a player in the list to filter.</p>
                        </div>
                    </div>
                </div>
            </main>
        </div>
    </div>

    <script>
        // Sample data for the heatmap (in a real app, this would come from the server)
        const goalData = [
            { x: 50, y: 10, type: 'goal' },
            { x: 45, y: 15, type: 'goal' },
            { x: 55, y: 8, type: 'goal' },
            { x: 30, y: 25, type: 'outside' },
            { x: 70, y: 22, type: 'outside' },
            { x: 50, y: 12, type: 'penalty' }
        ];

        function renderGoals(data) {
            const container = document.getElementById('goals-container');
            container.innerHTML = '';
            data.forEach(goal => {
                const dot = document.createElement('div');
                dot.className = 'goal-point';
                if (goal.type === 'outside') dot.style.background = 'rgba(59, 130, 246, 0.7)';
                if (goal.type === 'penalty') dot.style.background = 'rgba(16, 185, 129, 0.7)';
                dot.style.left = goal.x + '%';
                dot.style.top = goal.y + '%';
                container.appendChild(dot);
            });
        }

        function updateHeatmap(playerId) {
            // In a full implementation, you'd fetch specific goal coordinates from /queries?type=goalData&playerId=...
            console.log('Updating heatmap for player:', playerId);
            // Simulating update with randomized data
            const newData = goalData.map(g => ({
                ...g,
                x: Math.max(10, Math.min(90, g.x + (Math.random() - 0.5) * 20)),
                y: Math.max(5, Math.min(40, g.y + (Math.random() - 0.5) * 10))
            }));
            renderGoals(newData);
        }

        // Initial render
        renderGoals(goalData);
    </script>
</body>
</html>
