<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.fmt" prefix="fmt" %>
<!DOCTYPE html>
<html>
<head>
    <title>Transaction Detail - Real Madrid 2014</title>
    <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-50 h-screen overflow-hidden">
    <jsp:include page="../includes/header.jsp" />
    <div class="flex h-screen overflow-hidden bg-white pt-16">
        <jsp:include page="../includes/sidebar.jsp" />
        <div id="main-content" class="h-full w-full bg-gray-50 relative overflow-y-auto lg:ml-64">
            <main>
                <div class="pt-6 px-4">
                    <div class="max-w-2xl mx-auto bg-white shadow rounded-3xl p-8 border border-gray-100">
                        <div class="flex justify-between items-start mb-8">
                            <div>
                                <h1 class="text-2xl font-black text-gray-900">Transaction Details</h1>
                                <p class="text-sm text-gray-400 font-bold uppercase tracking-widest mt-1">Ref: #${finance.id}</p>
                            </div>
                            <span class="px-4 py-1 rounded-full text-xs font-black uppercase tracking-tighter 
                                ${finance.transactionType == 'Income' ? 'bg-green-100 text-green-700' : 'bg-red-100 text-red-700'}">
                                ${finance.transactionType}
                            </span>
                        </div>

                        <div class="space-y-6">
                            <div>
                                <label class="text-[10px] text-gray-400 font-black uppercase tracking-widest">Amount</label>
                                <p class="text-4xl font-black ${finance.transactionType == 'Income' ? 'text-green-600' : 'text-red-600'}">
                                    $<fmt:formatNumber value="${finance.amount}" type="number" maxFractionDigits="2"/>
                                </p>
                            </div>
                            <div>
                                <label class="text-[10px] text-gray-400 font-black uppercase tracking-widest">Description</label>
                                <p class="text-lg font-bold text-gray-900">${finance.description}</p>
                            </div>
                            <div>
                                <label class="text-[10px] text-gray-400 font-black uppercase tracking-widest">Date Recorded</label>
                                <p class="text-lg font-bold text-gray-700">${finance.transactionDate}</p>
                            </div>
                        </div>

                        <div class="mt-12 flex space-x-4 border-t pt-8">
                            <a href="finance?action=edit&id=${finance.id}" class="flex-1 bg-indigo-600 text-white text-center py-3 rounded-2xl font-bold hover:bg-indigo-700 transition-colors shadow-lg shadow-indigo-200">Edit Entry</a>
                            <a href="finance" class="flex-1 bg-gray-100 text-gray-700 text-center py-3 rounded-2xl font-bold hover:bg-gray-200 transition-colors">Back to Ledger</a>
                        </div>
                    </div>
                </div>
            </main>
            <jsp:include page="../includes/footer.jsp" />
        </div>
    </div>
</body>
</html>
