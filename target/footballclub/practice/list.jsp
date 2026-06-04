<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Practice Sessions - Real Madrid 2014</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-50 h-screen overflow-hidden">
    <jsp:include page="../includes/header.jsp" />
    <div class="flex h-screen overflow-hidden bg-white pt-16">
        <jsp:include page="../includes/sidebar.jsp" />
        <div id="main-content" class="h-full w-full bg-gray-50 relative overflow-y-auto lg:ml-64">
            <main>
                <div class="pt-6 px-4">
                    <div class="flex items-center justify-between mb-4">
                        <h1 class="text-2xl font-bold text-gray-900">Training Calendar</h1>
                        <a href="practice?action=new" class="text-white bg-indigo-700 hover:bg-indigo-800 font-medium rounded-lg text-sm px-5 py-2.5">Schedule Session</a>
                    </div>
                    
                    <div class="grid grid-cols-1 gap-4">
                        <c:forEach var="s" items="${listPractice}">
                            <div class="bg-white shadow rounded-xl p-6 border-l-4 border-indigo-600 flex justify-between items-center">
                                <div>
                                    <span class="text-xs font-bold text-indigo-600 uppercase">${s.sessionDate} @ ${s.sessionTime}</span>
                                    <h3 class="text-xl font-bold text-gray-900 mt-1">${s.activity}</h3>
                                    <p class="text-sm text-gray-500 mt-2">${s.description}</p>
                                </div>
                                <div>
                                    <a href="practice?action=delete&id=${s.id}" class="text-red-600 hover:text-red-900 text-sm font-semibold" onclick="return confirm('Cancel this session?')">Cancel</a>
                                </div>
                            </div>
                        </c:forEach>
                        <c:if test="${empty listPractice}">
                            <div class="bg-white shadow rounded-xl p-12 text-center text-gray-400">
                                <p class="italic text-lg">No practice sessions scheduled.</p>
                                <a href="practice?action=new" class="text-indigo-600 hover:underline mt-2 inline-block">Create your first drill</a>
                            </div>
                        </c:if>
                    </div>
                </div>
            </main>
            <jsp:include page="../includes/footer.jsp" />
        </div>
    </div>
</body>
</html>
