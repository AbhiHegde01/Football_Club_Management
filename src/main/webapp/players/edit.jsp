<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Player - Real Madrid 2014</title>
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
                        <h1 class="text-2xl font-bold text-gray-900 mb-6">Edit Player</h1>
                        <form action="players" method="post" class="space-y-4">
                            <input type="hidden" name="action" value="update">
                            <input type="hidden" name="id" value="${player.id}">
                            <input type="hidden" name="clubId" value="${player.clubId}">
                            
                            <div>
                                <label class="block text-sm font-medium text-gray-700">Full Name</label>
                                <input type="text" name="name" value="${player.name}" required class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm p-2">
                            </div>
                            <div class="grid grid-cols-2 gap-4">
                                <div>
                                    <label class="block text-sm font-medium text-gray-700">Position</label>
                                    <select name="position" class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm p-2">
                                        <option <c:if test="${player.position == 'Goalkeeper'}">selected</c:if>>Goalkeeper</option>
                                        <option <c:if test="${player.position == 'Defender'}">selected</c:if>>Defender</option>
                                        <option <c:if test="${player.position == 'Midfielder'}">selected</c:if>>Midfielder</option>
                                        <option <c:if test="${player.position == 'Forward'}">selected</c:if>>Forward</option>
                                    </select>
                                </div>
                                <div>
                                    <label class="block text-sm font-medium text-gray-700">Jersey Number</label>
                                    <input type="number" name="jerseyNumber" value="${player.jerseyNumber}" required class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm p-2">
                                </div>
                            </div>
                            <div>
                                <label class="block text-sm font-medium text-gray-700">Nationality</label>
                                <input type="text" name="nationality" value="${player.nationality}" required class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm p-2">
                            </div>
                            <div>
                                <label class="block text-sm font-medium text-gray-700">Photo URL</label>
                                <input type="text" name="photoUrl" value="${player.photoUrl}" placeholder="assets/images/players/name.jpg" class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm p-2">
                            </div>
                            <div class="grid grid-cols-3 gap-4">
                                <div>
                                    <label class="block text-sm font-medium text-gray-700">Rating</label>
                                    <input type="number" name="rating" value="${player.rating}" required class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm p-2">
                                </div>
                                <div>
                                    <label class="block text-sm font-medium text-gray-700">Height (cm)</label>
                                    <input type="number" name="height" value="${player.height}" required class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm p-2">
                                </div>
                                <div>
                                    <label class="block text-sm font-medium text-gray-700">Weight (kg)</label>
                                    <input type="number" name="weight" value="${player.weight}" required class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm p-2">
                                </div>
                            </div>
                            <!-- FIFA Stats -->
                            <div class="pt-2">
                                <label class="block text-sm font-semibold text-gray-700 mb-2">Player Attributes</label>
                                <div class="grid grid-cols-3 gap-4">
                                    <div>
                                        <label class="block text-xs font-medium text-gray-600">PAC (Pace)</label>
                                        <input type="number" name="pac" value="${player.pac}" min="1" max="99" required class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm p-2">
                                    </div>
                                    <div>
                                        <label class="block text-xs font-medium text-gray-600">SHO (Shooting)</label>
                                        <input type="number" name="sho" value="${player.sho}" min="1" max="99" required class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm p-2">
                                    </div>
                                    <div>
                                        <label class="block text-xs font-medium text-gray-600">PAS (Passing)</label>
                                        <input type="number" name="pas" value="${player.pas}" min="1" max="99" required class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm p-2">
                                    </div>
                                    <div>
                                        <label class="block text-xs font-medium text-gray-600">DRI (Dribbling)</label>
                                        <input type="number" name="dri" value="${player.dri}" min="1" max="99" required class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm p-2">
                                    </div>
                                    <div>
                                        <label class="block text-xs font-medium text-gray-600">DEF (Defending)</label>
                                        <input type="number" name="def" value="${player.def}" min="1" max="99" required class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm p-2">
                                    </div>
                                    <div>
                                        <label class="block text-xs font-medium text-gray-600">PHY (Physicality)</label>
                                        <input type="number" name="phy" value="${player.phy}" min="1" max="99" required class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm p-2">
                                    </div>
                                </div>
                            </div>
                            <div class="flex items-center">
                                <input type="checkbox" name="isStarter" value="true" class="h-4 w-4 text-indigo-600 focus:ring-indigo-500 border-gray-300 rounded" <c:if test="${player.starter}">checked</c:if>>
                                <label class="ml-2 block text-sm text-gray-900">Starting XI</label>
                            </div>
                            <div class="flex justify-end pt-4">
                                <a href="players" class="bg-gray-200 text-gray-700 px-4 py-2 rounded-lg mr-2">Cancel</a>
                                <button type="submit" class="bg-indigo-700 text-white px-4 py-2 rounded-lg hover:bg-indigo-800">Update Player</button>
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
