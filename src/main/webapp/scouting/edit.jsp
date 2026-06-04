<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Scout Target - Real Madrid 2014</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-50 h-screen overflow-hidden">
    <jsp:include page="../includes/header.jsp" />
    <div class="flex h-screen overflow-hidden bg-white pt-16">
        <jsp:include page="../includes/sidebar.jsp" />
        <div id="main-content" class="h-full w-full bg-gray-50 relative overflow-y-auto lg:ml-64">
            <main>
                <div class="pt-6 px-4">
                    <div class="bg-white shadow rounded-lg p-4 sm:p-6 xl:p-8">
                        <h1 class="text-2xl font-bold text-gray-900 mb-6">Edit Scout Target</h1>
                        <form action="scouting" method="post" class="space-y-4">
                            <input type="hidden" name="action" value="update">
                            <input type="hidden" name="id" value="${scout.id}">
                            
                            <div>
                                <label class="block text-sm font-medium text-gray-700">Target Player Name</label>
                                <input type="text" name="targetPlayer" value="${scout.targetPlayer}" required class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm p-2">
                            </div>
                            <div class="grid grid-cols-2 gap-4">
                                <div>
                                    <label class="block text-sm font-medium text-gray-700">Region</label>
                                    <input type="text" name="region" value="${scout.region}" required class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm p-2">
                                </div>
                                <div>
                                    <label class="block text-sm font-medium text-gray-700">Estimated Cost ($)</label>
                                    <input type="number" step="0.01" name="estimatedCost" value="${scout.estimatedCost}" required class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm p-2">
                                </div>
                            </div>
                            <div>
                                <label class="block text-sm font-medium text-gray-700">Scout Name</label>
                                <input type="text" name="name" value="${scout.name}" required class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm p-2">
                            </div>
                            <div>
                                <label class="block text-sm font-medium text-gray-700">Status</label>
                                <select name="status" class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm p-2">
                                    <option value="Active" <c:if test="${scout.status == 'Active'}">selected</c:if>>Active</option>
                                    <option value="Monitoring" <c:if test="${scout.status == 'Monitoring'}">selected</c:if>>Monitoring</option>
                                    <option value="Interested" <c:if test="${scout.status == 'Interested'}">selected</c:if>>Interested</option>
                                    <option value="Signed" <c:if test="${scout.status == 'Signed'}">selected</c:if>>Signed</option>
                                </select>
                            </div>
                            <div class="flex justify-end pt-4">
                                <a href="scouting" class="bg-gray-200 text-gray-700 px-4 py-2 rounded-lg mr-2">Cancel</a>
                                <button type="submit" class="bg-indigo-700 text-white px-4 py-2 rounded-lg hover:bg-indigo-800">Update Target</button>
                            </div>
                        </form>
                    </div>
                </div>
            </main>
            <jsp:include page="../includes/footer.jsp" />
        </div>
    </div>
</body>
</html>
