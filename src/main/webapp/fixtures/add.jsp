<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Schedule Fixture - Real Madrid 2014</title>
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
                        <h1 class="text-2xl font-bold text-gray-900 mb-6">Schedule New Fixture</h1>
                        <form action="fixtures" method="post" class="space-y-4">
                            <input type="hidden" name="action" value="insert">
                            
                            <div>
                                <label class="block text-sm font-medium text-gray-700">Opponent</label>
                                <input type="text" name="opponent" required class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm p-2">
                            </div>
                            <div>
                                <label class="block text-sm font-medium text-gray-700">Date & Time</label>
                                <input type="datetime-local" name="fixtureDate" required class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm p-2">
                            </div>
                            <div>
                                <label class="block text-sm font-medium text-gray-700">Venue</label>
                                <input type="text" name="venue" required class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm p-2">
                            </div>
                            <div>
                                <label class="block text-sm font-medium text-gray-700">Competition</label>
                                <input type="text" name="competition" required class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm p-2" placeholder="e.g. La Liga, Champions League">
                            </div>
                            <div>
                                <label class="block text-sm font-medium text-gray-700">Expected Result / Initial Status</label>
                                <input type="text" name="result" value="TBD" class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm p-2">
                            </div>
                            <div class="flex justify-end pt-4">
                                <a href="fixtures" class="bg-gray-200 text-gray-700 px-4 py-2 rounded-lg mr-2">Cancel</a>
                                <button type="submit" class="bg-yellow-700 text-white px-4 py-2 rounded-lg hover:bg-yellow-800">Schedule Fixture</button>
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
