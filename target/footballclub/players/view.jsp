<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Player Profile - ${player.name}</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-50 h-screen overflow-hidden">
    <jsp:include page="../includes/header.jsp" />
    <div class="flex h-screen overflow-hidden bg-white pt-16">
        <jsp:include page="../includes/sidebar.jsp" />
        <div id="main-content" class="h-full w-full bg-gray-50 relative overflow-y-auto lg:ml-64">
            <main>
                <div class="pt-6 px-4">
                    <div class="bg-white shadow rounded-3xl overflow-hidden border border-gray-100 max-w-4xl mx-auto">
                        <!-- Cover / Header -->
                        <div class="h-32 bg-gradient-to-r from-blue-700 to-indigo-800"></div>
                        
                        <div class="px-8 pb-8">
                            <div class="relative -mt-16 flex items-end justify-between mb-6">
                                <div class="flex items-end space-x-6">
                                    <img src="${player.photoUrl}" class="w-32 h-32 rounded-3xl border-4 border-white shadow-xl bg-white object-cover" onerror="this.src='https://ui-avatars.com/api/?name=${player.name}&size=128'">
                                    <div class="pb-2">
                                        <h1 class="text-3xl font-black text-gray-900">${player.name}</h1>
                                        <p class="text-indigo-600 font-bold uppercase tracking-widest text-sm">${player.position} • #${player.jerseyNumber}</p>
                                    </div>
                                </div>
                                <div class="flex space-x-2 pb-2">
                                    <a href="players?action=edit&id=${player.id}" class="bg-gray-100 text-gray-700 px-4 py-2 rounded-xl font-bold text-sm hover:bg-gray-200 transition-colors">Edit Profile</a>
                                </div>
                            </div>

                            <div class="grid grid-cols-1 md:grid-cols-3 gap-6">
                                <!-- Stats Card -->
                                <div class="bg-gray-50 rounded-2xl p-6 text-center">
                                    <span class="block text-4xl font-black text-gray-900">${player.rating}</span>
                                    <span class="text-xs text-gray-400 uppercase font-bold tracking-tighter">Overall Rating</span>
                                </div>
                                <div class="bg-gray-50 rounded-2xl p-6 text-center">
                                    <span class="block text-lg font-bold text-gray-900">${player.nationality}</span>
                                    <span class="text-xs text-gray-400 uppercase font-bold tracking-tighter">Nationality</span>
                                </div>
                                <div class="bg-gray-50 rounded-2xl p-6 text-center">
                                    <span class="block text-lg font-bold text-gray-900">${player.isStarter() ? 'Starting XI' : 'Substitute'}</span>
                                    <span class="text-xs text-gray-400 uppercase font-bold tracking-tighter">Squad Role</span>
                                </div>
                            </div>

                            <div class="mt-8 border-t pt-8">
                                <h3 class="text-lg font-bold text-gray-900 mb-4">Performance Overview</h3>
                                <div class="space-y-4">
                                    <div>
                                        <div class="flex justify-between mb-1">
                                            <span class="text-sm font-bold text-gray-700">Recent Form</span>
                                            <span class="text-sm font-bold text-green-600">Excellent</span>
                                        </div>
                                        <div class="w-full bg-gray-200 rounded-full h-2">
                                            <div class="bg-green-500 h-2 rounded-full" style="width: 85%"></div>
                                        </div>
                                    </div>
                                    <div>
                                        <div class="flex justify-between mb-1">
                                            <span class="text-sm font-bold text-gray-700">Fitness Level</span>
                                            <span class="text-sm font-bold text-blue-600">92%</span>
                                        </div>
                                        <div class="w-full bg-gray-200 rounded-full h-2">
                                            <div class="bg-blue-600 h-2 rounded-full" style="width: 92%"></div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </main>
            <jsp:include page="../includes/footer.jsp" />
        </div>
    </div>
</body>
</html>
