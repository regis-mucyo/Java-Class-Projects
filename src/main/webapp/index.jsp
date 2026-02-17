<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Student Payment Portal</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        @keyframes spin { 0% { transform: rotate(0deg); } 100% { transform: rotate(360deg); } }
        .loader { border-top-color: #3498db; animation: spin 1s linear infinite; }

        @keyframes fadeIn { from { opacity: 0; transform: scale(0.9); } to { opacity: 1; transform: scale(1); } }
        .modal-animate { animation: fadeIn 0.3s ease-out; }
    </style>
</head>
<body class="bg-gray-100 min-h-screen font-sans">

<nav class="bg-blue-900 p-4 text-white shadow-md">
    <div class="container mx-auto flex justify-between items-center">
        <h1 class="font-bold text-lg tracking-wide">RP Kigali - E-Payment System</h1>
        <a href="login.jsp" class="bg-blue-700 hover:bg-blue-600 px-4 py-2 rounded text-sm transition font-semibold">Logout</a>
    </div>
</nav>

<div id="loadingOverlay" class="hidden fixed inset-0 bg-gray-900 bg-opacity-80 flex items-center justify-center z-50">
    <div class="bg-white p-8 rounded-lg shadow-2xl text-center">
        <div class="loader ease-linear rounded-full border-4 border-t-4 border-gray-200 h-12 w-12 mb-4 mx-auto"></div>
        <h2 class="text-xl font-bold text-gray-800">Processing Payment...</h2>
        <p class="text-gray-600 text-sm mt-2">Sending USSD prompt to your phone.</p>
    </div>
</div>

<%
    String status = request.getParameter("status");
    String ref = request.getParameter("ref");
    if("success".equals(status)) {
%>
<div id="successModal" class="fixed inset-0 bg-gray-900 bg-opacity-80 flex items-center justify-center z-50">
    <div class="bg-white p-8 rounded-2xl shadow-2xl max-w-sm w-full text-center modal-animate relative">
        <div class="mx-auto flex items-center justify-center h-16 w-16 rounded-full bg-green-100 mb-6">
            <svg class="h-10 w-10 text-green-600" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M5 13l4 4L19 7"></path>
            </svg>
        </div>
        <h2 class="text-2xl font-bold text-gray-800 mb-2">Payment Successful!</h2>
        <p class="text-gray-600 mb-6">Your transaction has been submitted.</p>
        <div class="bg-gray-100 p-3 rounded-lg mb-6">
            <p class="text-xs text-gray-500 uppercase font-bold">Transaction Reference</p>
            <p class="text-lg font-mono text-blue-600 font-bold"><%= ref %></p>
        </div>
        <a href="student-home" class="block w-full bg-green-600 hover:bg-green-700 text-white font-bold py-3 rounded-lg transition duration-300 shadow-lg">
            Close
        </a>
    </div>
</div>
<% } %>

<div class="flex items-center justify-center mt-10 px-4">
    <div class="bg-white p-8 rounded-xl shadow-xl w-full max-w-md border-t-8 border-blue-900">
        <h2 class="text-2xl font-bold mb-6 text-center text-gray-800">Make a Payment</h2>

        <form id="paymentForm" action="pay" method="post" class="space-y-5">

            <div>
                <label class="block text-gray-700 text-sm font-bold mb-2">Student ID</label>
                <input type="text" name="studentId" placeholder="e.g. 24rp04487"
                       class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 transition" required>
            </div>

            <div>
                <label class="block text-gray-700 text-sm font-bold mb-2">Payment Type</label>
                <div class="relative">
                    <select id="feeSelect" name="paymentType" onchange="updateAmount()"
                            class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 bg-white appearance-none" required>
                        <option value="" data-price="">-- Select Fee --</option>
                        <c:forEach var="fee" items="${feeList}">
                            <option value="${fee.feeName}" data-price="${fee.amount}">
                                <c:out value="${fee.feeName}"/>
                            </option>
                        </c:forEach>
                    </select>
                    <div class="pointer-events-none absolute inset-y-0 right-0 flex items-center px-2 text-gray-700">
                        <svg class="fill-current h-4 w-4" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20"><path d="M9.293 12.95l.707.707L15.657 8l-1.414-1.414L10 10.828 5.757 6.586 4.343 8z"/></svg>
                    </div>
                </div>
            </div>

            <div>
                <label class="block text-gray-700 text-sm font-bold mb-2">Amount (RWF)</label>
                <input type="number" id="amountInput" name="amount" placeholder="Auto-filled"
                       class="w-full px-4 py-3 border border-gray-300 rounded-lg bg-gray-100 text-gray-500 cursor-not-allowed font-bold"
                       readonly required>
            </div>

            <div>
                <label class="block text-gray-700 text-sm font-bold mb-2">Select Bank / Wallet</label>
                <div class="relative">
                    <select name="paymentMethod" class="w-full px-4 py-3 border border-gray-300 rounded-lg focus:outline-none focus:ring-2 focus:ring-blue-500 bg-white appearance-none">
                        <c:forEach var="bank" items="${bankList}">
                            <option value="${bank.methodName}">
                                <c:out value="${bank.methodName}"/>
                            </option>
                        </c:forEach>
                    </select>
                    <div class="pointer-events-none absolute inset-y-0 right-0 flex items-center px-2 text-gray-700">
                        <svg class="fill-current h-4 w-4" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 20 20"><path d="M9.293 12.95l.707.707L15.657 8l-1.414-1.414L10 10.828 5.757 6.586 4.343 8z"/></svg>
                    </div>
                </div>
            </div>

            <div class="pt-2">
                <button type="submit" class="w-full bg-blue-700 text-white font-bold py-3 rounded-lg hover:bg-blue-800 transition duration-300 shadow-lg transform hover:-translate-y-1">
                    Proceed to Pay
                </button>
            </div>

        </form>
    </div>
</div>

<p class="text-center text-gray-500 text-xs mt-8 mb-4">&copy; 2026 RP Kigali E-Payment System</p>

<script>
    // 1. Auto-Fill Amount Logic
    function updateAmount() {
        var select = document.getElementById("feeSelect");
        var amountInput = document.getElementById("amountInput");

        // Get selected option
        var selectedOption = select.options[select.selectedIndex];

        // Get price from data-price attribute
        var price = selectedOption.getAttribute("data-price");

        // Update input
        amountInput.value = price;
    }

    // 2. Loading Spinner Logic
    document.getElementById('paymentForm').addEventListener('submit', function(event) {
        event.preventDefault(); // Stop immediate submit
        document.getElementById('loadingOverlay').classList.remove('hidden'); // Show loader

        setTimeout(() => {
            this.submit(); // Submit after 3 seconds
        }, 3000);
    });
</script>

</body>
</html>