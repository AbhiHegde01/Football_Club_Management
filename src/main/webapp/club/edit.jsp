<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Club - Football Management</title>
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
                        <h1 class="text-2xl font-bold text-gray-900 mb-6">Edit Club Information</h1>
                        <form action="club" method="post" class="space-y-4">
                            <input type="hidden" name="action" value="update">
                            <input type="hidden" name="id" value="${club.id}">
                            
                            <div>
                                <label class="block text-sm font-medium text-gray-700">Club Name</label>
                                <input type="text" name="name" value="${club.name}" required class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm p-2">
                            </div>
                            <div class="grid grid-cols-2 gap-4">
                                <div>
                                    <label class="block text-sm font-medium text-gray-700">Founded Year</label>
                                    <input type="number" name="foundedYear" value="${club.foundedYear}" required class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm p-2">
                                </div>
                                <div>
                                    <label class="block text-sm font-medium text-gray-700">Default Formation</label>
                                    <select name="formation" class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm p-2">
                                        <option value="4-3-3" <c:if test="${club.formation == '4-3-3'}">selected</c:if>>4-3-3</option>
                                        <option value="4-4-2" <c:if test="${club.formation == '4-4-2'}">selected</c:if>>4-4-2</option>
                                        <option value="3-5-2" <c:if test="${club.formation == '3-5-2'}">selected</c:if>>3-5-2</option>
                                        <option value="5-3-2" <c:if test="${club.formation == '5-3-2'}">selected</c:if>>5-3-2</option>
                                    </select>
                                </div>
                            </div>
                            <div>
                                <label class="block text-sm font-medium text-gray-700">Stadium Name</label>
                                <input type="text" name="stadium" value="${club.stadium}" required class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm p-2">
                            </div>
                            <div>
                                <label class="block text-sm font-medium text-gray-700">City</label>
                                <input type="text" name="city" value="${club.city}" required class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm p-2">
                            </div>
                            <div class="flex justify-end pt-4">
                                <a href="club" class="bg-gray-200 text-gray-700 px-4 py-2 rounded-lg mr-2">Cancel</a>
                                <button type="submit" class="bg-blue-700 text-white px-4 py-2 rounded-lg hover:bg-blue-800">Update Club</button>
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
