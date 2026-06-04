<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Player Comparison Engine - Real Madrid 2014</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
</head>
<body class="bg-gray-50 h-screen overflow-hidden">
    <jsp:include page="../includes/header.jsp" />
    <div class="flex h-screen overflow-hidden bg-white pt-16">
        <jsp:include page="../includes/sidebar.jsp" />
        <div id="main-content" class="h-full w-full bg-gray-50 relative overflow-y-auto lg:ml-64">
            <main>
                <div class="pt-6 px-4">
                    <div class="mb-6">
                        <h1 class="text-3xl font-black text-gray-900 uppercase tracking-tighter">Performance Comparison Engine</h1>
                        <p class="text-gray-500">Advanced polygon graph analysis based on player position.</p>
                    </div>

                    <!-- Comparison Selector -->
                    <div class="grid grid-cols-1 md:grid-cols-2 gap-8 items-start mb-8">
                        <!-- Player 1 Selector -->
                        <div class="bg-white shadow rounded-3xl p-6 border border-gray-100">
                            <form action="players" method="get">
                                <input type="hidden" name="action" value="compare">
                                <input type="hidden" name="p2" value="${player2.id}">
                                <label class="block text-[10px] font-black uppercase text-gray-400 mb-2">Select Primary Player</label>
                                <select name="p1" onchange="this.form.submit()" class="w-full bg-gray-50 border border-gray-200 rounded-xl p-3 font-bold text-gray-900 focus:ring-indigo-500 focus:border-indigo-500">
                                    <option value="">Choose Player...</option>
                                    <c:forEach var="p" items="${allPlayers}">
                                        <option value="${p.id}" <c:if test="${p.id == player1.id}">selected</c:if>>${p.name} (#${p.jerseyNumber}) - ${p.position}</option>
                                    </c:forEach>
                                </select>
                            </form>
                        </div>

                        <!-- Player 2 Selector -->
                        <div class="bg-white shadow rounded-3xl p-6 border border-gray-100">
                            <form action="players" method="get">
                                <input type="hidden" name="action" value="compare">
                                <input type="hidden" name="p1" value="${player1.id}">
                                <label class="block text-[10px] font-black uppercase text-gray-400 mb-2">Select Comparison Target</label>
                                <select name="p2" onchange="this.form.submit()" class="w-full bg-gray-50 border border-gray-200 rounded-xl p-3 font-bold text-gray-900 focus:ring-indigo-500 focus:border-indigo-500">
                                    <option value="">Choose Player...</option>
                                    <c:forEach var="p" items="${allPlayers}">
                                        <option value="${p.id}" <c:if test="${p.id == player2.id}">selected</c:if>>${p.name} (#${p.jerseyNumber}) - ${p.position}</option>
                                    </c:forEach>
                                </select>
                            </form>
                        </div>
                    </div>

                    <c:if test="${not empty player1 and not empty player2}">
                        <!-- Comparison Visualization -->
                        <div class="grid grid-cols-1 lg:grid-cols-12 gap-8 items-center">
                            <!-- Player 1 Mini Card -->
                            <div class="lg:col-span-3 text-center">
                                <div class="bg-white shadow rounded-3xl p-6 border-b-8 border-blue-600">
                                    <img src="${player1.photoUrl}" class="w-24 h-24 rounded-full mx-auto mb-4 object-cover border-4 border-blue-50" onerror="this.src='https://ui-avatars.com/api/?name=${player1.name}'">
                                    <h2 class="text-xl font-black text-gray-900">${player1.name}</h2>
                                    <p class="text-xs font-bold text-blue-600 uppercase mb-4">${player1.position}</p>
                                    <div class="grid grid-cols-2 gap-2 text-[10px] font-black uppercase text-gray-400">
                                        <div class="bg-gray-50 p-2 rounded-lg">
                                            <span class="block text-gray-900 text-sm">${player1.height}cm</span> Height
                                        </div>
                                        <div class="bg-gray-50 p-2 rounded-lg">
                                            <span class="block text-gray-900 text-sm">${player1.weight}kg</span> Weight
                                        </div>
                                    </div>
                                </div>
                            </div>

                            <!-- Polygon Graph -->
                            <div class="lg:col-span-6 bg-white shadow rounded-[3rem] p-8 border border-gray-100">
                                <div class="relative">
                                    <canvas id="comparisonChart"></canvas>
                                </div>
                            </div>

                            <!-- Player 2 Mini Card -->
                            <div class="lg:col-span-3 text-center">
                                <div class="bg-white shadow rounded-3xl p-6 border-b-8 border-indigo-600">
                                    <img src="${player2.photoUrl}" class="w-24 h-24 rounded-full mx-auto mb-4 object-cover border-4 border-indigo-50" onerror="this.src='https://ui-avatars.com/api/?name=${player2.name}'">
                                    <h2 class="text-xl font-black text-gray-900">${player2.name}</h2>
                                    <p class="text-xs font-bold text-indigo-600 uppercase mb-4">${player2.position}</p>
                                    <div class="grid grid-cols-2 gap-2 text-[10px] font-black uppercase text-gray-400">
                                        <div class="bg-gray-50 p-2 rounded-lg">
                                            <span class="block text-gray-900 text-sm">${player2.height}cm</span> Height
                                        </div>
                                        <div class="bg-gray-50 p-2 rounded-lg">
                                            <span class="block text-gray-900 text-sm">${player2.weight}kg</span> Weight
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </c:if>
                    
                    <c:if test="${empty player1 or empty player2}">
                        <div class="bg-white rounded-3xl p-20 text-center border-2 border-dashed border-gray-200">
                            <svg class="w-16 h-16 text-gray-200 mx-auto mb-4" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 19v-6a2 2 0 00-2-2H5a2 2 0 00-2 2v6a2 2 0 002 2h2a2 2 0 002-2zm0 0V9a2 2 0 012-2h2a2 2 0 012 2v10m-6 0a2 2 0 002 2h2a2 2 0 002-2m0 0V5a2 2 0 012-2h2a2 2 0 012 2v14a2 2 0 01-2 2h-2a2 2 0 01-2-2z"></path></svg>
                            <h3 class="text-xl font-bold text-gray-400 uppercase tracking-widest">Select Two Players to Start Analysis</h3>
                        </div>
                    </c:if>
                </div>
            </main>
        </div>
    </div>

    <script>
        <c:if test="${not empty player1 and not empty player2}">
        const ctx = document.getElementById('comparisonChart').getContext('2d');
        
        // Dynamic Attribute Logic
        const pos1 = '${player1.position}';
        const pos2 = '${player2.position}';
        
        let labels = [];
        let data1 = [];
        let data2 = [];
        
        // Pseudo-random deterministic stats based on rating for visual variety
        const getStat = (rating, seed) => Math.min(99, Math.max(40, rating + (seed % 20) - 10));

        if (pos1 === pos2) {
            // Position-specific comparison
            if (pos1 === 'Forward') {
                labels = ['Finishing', 'Pace', 'Dribbling', 'Heading', 'Positioning', 'Aggression'];
            } else if (pos1 === 'Midfielder') {
                labels = ['Passing', 'Vision', 'Stamina', 'Long Shots', 'Interceptions', 'Agility'];
            } else if (pos1 === 'Defender') {
                labels = ['Tackling', 'Strength', 'Jumping', 'Marking', 'Composure', 'Pace'];
            } else { // Goalkeeper
                labels = ['Reflexes', 'Diving', 'Handling', 'Kicking', 'Positioning', 'Speed'];
            }
        } else {
            // Mixed positions: Use Common Attributes
            labels = ['Speed', 'Physical', 'Mental', 'Technique', 'Passing', 'Shooting'];
        }

        // Map data (simulated based on base rating)
        data1 = labels.map((l, i) => getStat(${player1.rating}, i + ${player1.id}));
        data2 = labels.map((l, i) => getStat(${player2.rating}, i + ${player2.id}));

        new Chart(ctx, {
            type: 'radar',
            data: {
                labels: labels,
                datasets: [{
                    label: '${player1.name}',
                    data: data1,
                    fill: true,
                    backgroundColor: 'rgba(37, 99, 235, 0.2)',
                    borderColor: 'rgb(37, 99, 235)',
                    pointBackgroundColor: 'rgb(37, 99, 235)',
                    pointBorderColor: '#fff',
                    pointHoverBackgroundColor: '#fff',
                    pointHoverBorderColor: 'rgb(37, 99, 235)'
                }, {
                    label: '${player2.name}',
                    data: data2,
                    fill: true,
                    backgroundColor: 'rgba(79, 70, 229, 0.2)',
                    borderColor: 'rgb(79, 70, 229)',
                    pointBackgroundColor: 'rgb(79, 70, 229)',
                    pointBorderColor: '#fff',
                    pointHoverBackgroundColor: '#fff',
                    pointHoverBorderColor: 'rgb(79, 70, 229)'
                }]
            },
            options: {
                elements: {
                    line: { borderWidth: 3 }
                },
                scales: {
                    r: {
                        angleLines: { display: true },
                        suggestedMin: 0,
                        suggestedMax: 100,
                        ticks: { display: false }
                    }
                },
                plugins: {
                    legend: {
                        position: 'top',
                        labels: { font: { weight: 'bold' } }
                    }
                }
            }
        });
        </c:if>
    </script>
</body>
</html>
