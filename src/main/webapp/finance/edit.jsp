<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Transaction - Real Madrid 2014</title>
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
                        <h1 class="text-2xl font-bold text-gray-900 mb-6">Edit Financial Record</h1>
                        <form action="finance" method="post" class="space-y-4">
                            <input type="hidden" name="action" value="update">
                            <input type="hidden" name="id" value="${finance.id}">
                            
                            <div>
                                <label class="block text-sm font-medium text-gray-700">Transaction Type</label>
                                <select name="transactionType" class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm p-2">
                                    <option value="Income" <c:if test="${finance.transactionType == 'Income'}">selected</c:if>>Income</option>
                                    <option value="Expense" <c:if test="${finance.transactionType == 'Expense'}">selected</c:if>>Expense</option>
                                </select>
                            </div>
                            <div>
                                <label class="block text-sm font-medium text-gray-700">Amount ($)</label>
                                <input type="number" step="0.01" name="amount" value="${finance.amount}" required class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm p-2">
                            </div>
                            <div>
                                <label class="block text-sm font-medium text-gray-700">Date</label>
                                <input type="date" name="transactionDate" value="${finance.transactionDate}" required class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm p-2">
                            </div>
                            <div>
                                <label class="block text-sm font-medium text-gray-700">Description</label>
                                <textarea name="description" class="mt-1 block w-full border border-gray-300 rounded-md shadow-sm p-2" rows="3">${finance.description}</textarea>
                            </div>
                            <div class="flex justify-end pt-4">
                                <a href="finance" class="bg-gray-200 text-gray-700 px-4 py-2 rounded-lg mr-2">Cancel</a>
                                <button type="submit" class="bg-indigo-700 text-white px-4 py-2 rounded-lg hover:bg-indigo-800">Update Record</button>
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
