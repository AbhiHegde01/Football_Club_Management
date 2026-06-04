<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Add Scout Target - Real Madrid 2014</title>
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
                        <h1 class="text-2xl font-bold text-gray-900 mb-6">Add New Scout Target</h1>
                        <form action="scouting" method="post" class="space-y-4">
                            <input type="hidden" name="action" value="insert">
                            
                            <div>
                                <label class="block text-sm font-medium text-gray-700">Target Player Name</label>
                                <input type="text" name="targetPlayer" required class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm p-2">
                            </div>
                            <div class="grid grid-cols-2 gap-4">
                                <div>
                                    <label class="block text-sm font-medium text-gray-700">Region</label>
                                    <input type="text" name="region" required class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm p-2" placeholder="e.g. South America">
                                </div>
                                <div>
                                    <label class="block text-sm font-medium text-gray-700">Estimated Cost ($)</label>
                                    <input type="number" step="0.01" name="estimatedCost" required class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm p-2">
                                </div>
                            </div>
                            <div>
                                <label class="block text-sm font-medium text-gray-700">Scout Name</label>
                                <input type="text" name="name" required class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm p-2">
                            </div>
                            <div>
                                <label class="block text-sm font-medium text-gray-700">Initial Status</label>
                                <select name="status" class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm p-2">
                                    <option value="Active">Active</option>
                                    <option value="Monitoring">Monitoring</option>
                                    <option value="Interested">Interested</option>
                                </select>
                            </div>
                            <div class="flex justify-end pt-4">
                                <a href="scouting" class="bg-gray-200 text-gray-700 px-4 py-2 rounded-lg mr-2">Cancel</a>
                                <button type="submit" class="bg-blue-700 text-white px-4 py-2 rounded-lg hover:bg-blue-800">Add Target</button>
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
