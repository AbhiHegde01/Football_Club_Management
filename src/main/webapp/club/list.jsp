<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Clubs List - Football Management</title>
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
                        <h1 class="text-2xl font-bold text-gray-900">All Clubs</h1>
                        <a href="club?action=new" class="text-white bg-blue-700 hover:bg-blue-800 font-medium rounded-lg text-sm px-5 py-2.5">Add New Club</a>
                    </div>
                    
                    <div class="bg-white shadow rounded-lg p-4 sm:p-6 xl:p-8">
                        <div class="overflow-x-auto">
                            <table class="min-w-full divide-y divide-gray-200">
                                <thead class="bg-gray-50">
                                    <tr>
                                        <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Club Name</th>
                                        <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Founded</th>
                                        <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Stadium</th>
                                        <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">City</th>
                                        <th class="px-6 py-3 text-left text-xs font-medium text-gray-500 uppercase tracking-wider">Actions</th>
                                    </tr>
                                </thead>
                                <tbody class="bg-white divide-y divide-gray-200">
                                    <c:forEach var="club" items="${clubs}">
                                        <tr>
                                            <td class="px-6 py-4 whitespace-nowrap text-sm font-bold text-blue-900">${club.name}</td>
                                            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">${club.foundedYear}</td>
                                            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">${club.stadium}</td>
                                            <td class="px-6 py-4 whitespace-nowrap text-sm text-gray-500">${club.city}</td>
                                            <td class="px-6 py-4 whitespace-nowrap text-sm font-medium">
                                                <a href="club?action=view&id=${club.id}" class="text-indigo-600 hover:text-indigo-900 mr-3">Tactics</a>
                                                <a href="club?action=edit&id=${club.id}" class="text-gray-600 hover:text-gray-900">Edit</a>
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
