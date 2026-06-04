<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Scouting Network - Real Madrid 2014</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-50 h-screen overflow-hidden">
    <jsp:include page="../includes/header.jsp" />
    <div class="flex h-screen overflow-hidden bg-white pt-16">
        <jsp:include page="../includes/sidebar.jsp" />
        <div id="main-content" class="h-full w-full bg-gray-50 relative overflow-y-auto lg:ml-64">
            <main>
                <div class="pt-6 px-4">
                    <div class="flex flex-col md:flex-row items-center justify-between mb-4">
                        <h1 class="text-2xl font-bold text-gray-900">Recruitment & Scouting</h1>
                        <div class="flex items-center space-x-4">
                            <div class="bg-green-100 text-green-800 px-3 py-1 rounded-full text-sm font-bold">
                                Balance: $<fmt:formatNumber value="${netBalance}" type="number" maxFractionDigits="2"/>
                            </div>
                            <a href="scouting?action=new" class="text-white bg-blue-700 hover:bg-blue-800 font-medium rounded-lg text-sm px-5 py-2.5">Add Scout Target</a>
                        </div>
                    </div>

                    <c:if test="${param.error == 'insufficientFunds'}">
                        <div class="bg-red-100 border border-red-400 text-red-700 px-4 py-3 rounded relative mb-4">
                            <strong class="font-bold">Transfer Denied!</strong>
                            <span class="block sm:inline">Insufficient club funds to complete this signing.</span>
                        </div>
                    </c:if>
                    <c:if test="${param.success == 'signed'}">
                        <div class="bg-green-100 border border-green-400 text-green-700 px-4 py-3 rounded relative mb-4">
                            <strong class="font-bold">Success!</strong>
                            <span class="block sm:inline">Player has been signed and added to the squad.</span>
                        </div>
                    </c:if>
                    
                    <div class="bg-white shadow rounded-lg p-4 sm:p-6 xl:p-8">
                        <div class="overflow-x-auto">
                            <table class="min-w-full divide-y divide-gray-200">
                                <thead class="bg-gray-50">
                                    <tr>
                                        <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Target Player</th>
                                        <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Region</th>
                                        <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Scout Name</th>
                                        <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Est. Cost</th>
                                        <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Status</th>
                                        <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase">Actions</th>
                                    </tr>
                                </thead>
                                <tbody class="bg-white divide-y divide-gray-200">
                                    <c:forEach var="s" items="${listScouts}">
                                        <tr>
                                            <td class="px-6 py-4 whitespace-nowrap text-sm font-bold text-gray-900">${s.targetPlayer}</td>
                                            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">${s.region}</td>
                                            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">${s.name}</td>
                                            <td class="px-6 py-4 whitespace-nowrap text-sm font-semibold text-indigo-600">
                                                $<fmt:formatNumber value="${s.estimatedCost}" type="number" maxFractionDigits="2"/>
                                            </td>
                                            <td class="px-6 py-4 whitespace-nowrap">
                                                <span class="px-2 inline-flex text-xs leading-5 font-semibold rounded-full 
                                                    ${s.status == 'Active' ? 'bg-blue-100 text-blue-800' : 
                                                      s.status == 'Signed' ? 'bg-green-100 text-green-800' : 'bg-gray-100 text-gray-800'}">
                                                    ${s.status}
                                                </span>
                                            </td>
                                            <td class="px-6 py-4 whitespace-nowrap text-sm font-medium">
                                                <c:if test="${s.status == 'Active'}">
                                                    <a href="scouting?action=buy&id=${s.id}" class="text-green-600 hover:text-green-900 mr-3 font-bold" onclick="return confirm('Sign ${s.targetPlayer} for $<fmt:formatNumber value="${s.estimatedCost}" type="number" maxFractionDigits="2"/>?')">BUY</a>
                                                </c:if>
                                                <a href="scouting?action=delete&id=${s.id}" class="text-red-600 hover:text-red-900" onclick="return confirm('Are you sure?')">Remove</a>
                                            </td>
                                        </tr>
                                    </c:forEach>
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
