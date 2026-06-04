<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Match Results - Real Madrid 2014</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-50 h-screen overflow-hidden">
    <jsp:include page="../includes/header.jsp" />
    <div class="flex h-screen overflow-hidden bg-white pt-16">
        <jsp:include page="../includes/sidebar.jsp" />
        <div id="main-content" class="h-full w-full bg-gray-50 relative overflow-y-auto lg:ml-64">
            <main>
                <div class="pt-6 px-4">
                    <div class="mb-4">
                        <h1 class="text-2xl font-bold text-gray-900">Season Results</h1>
                        <p class="text-sm text-gray-500">Historical performance data for current season.</p>
                    </div>

                    <div class="bg-white shadow rounded-3xl overflow-hidden border border-gray-100">
                        <div class="overflow-x-auto">
                            <table class="min-w-full divide-y divide-gray-200">
                                <thead class="bg-gray-50">
                                    <tr>
                                        <th class="px-6 py-4 text-left text-xs font-bold text-gray-400 uppercase tracking-widest">Date</th>
                                        <th class="px-6 py-4 text-left text-xs font-bold text-gray-400 uppercase tracking-widest">Matchup</th>
                                        <th class="px-6 py-4 text-left text-xs font-bold text-gray-400 uppercase tracking-widest">Score</th>
                                        <th class="px-6 py-4 text-left text-xs font-bold text-gray-400 uppercase tracking-widest">Competition</th>
                                        <th class="px-6 py-4 text-left text-xs font-bold text-gray-400 uppercase tracking-widest">Outcome</th>
                                    </tr>
                                </thead>
                                <tbody class="bg-white divide-y divide-gray-100">
                                    <c:forEach var="f" items="${listFixtures}">
                                        <c:if test="${f.result != 'TBD'}">
                                            <tr>
                                                <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-600">${f.fixtureDate}</td>
                                                <td class="px-6 py-4 whitespace-nowrap">
                                                    <div class="flex items-center space-x-3">
                                                        <span class="font-bold text-gray-900">Real Madrid</span>
                                                        <span class="text-gray-300 text-xs uppercase font-black italic">vs</span>
                                                        <span class="font-bold text-blue-800">${f.opponent}</span>
                                                    </div>
                                                </td>
                                                <td class="px-6 py-4 whitespace-nowrap text-sm font-black text-gray-900">${f.result.split(' ')[1]}</td>
                                                <td class="px-6 py-4 whitespace-nowrap">
                                                    <span class="text-xs bg-gray-100 text-gray-600 px-2 py-1 rounded-lg font-semibold">${f.competition}</span>
                                                </td>
                                                <td class="px-6 py-4 whitespace-nowrap">
                                                    <c:set var="outcome" value="${f.result.substring(0,1)}" />
                                                    <span class="px-3 py-1 text-[10px] font-black uppercase rounded-full 
                                                        ${outcome == 'W' ? 'bg-green-100 text-green-700' : 
                                                          outcome == 'L' ? 'bg-red-100 text-red-700' : 'bg-yellow-100 text-yellow-700'}">
                                                        ${outcome == 'W' ? 'Victory' : outcome == 'L' ? 'Defeat' : 'Draw'}
                                                    </span>
                                                </td>
                                            </tr>
                                        </c:if>
                                    </c:forEach>
                                    <c:if test="${empty listFixtures}">
                                        <tr>
                                            <td colspan="5" class="px-6 py-12 text-center text-gray-400 italic">No historical results found.</td>
                                        </tr>
                                    </c:if>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </main>
            <jsp:include page="../includes/footer.jsp" />
        </div>
    </div>
</body>
</html>
