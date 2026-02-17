<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Manager Dashboard</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        /* Smooth transitions for modals */
        .modal { transition: opacity 0.25s ease; }
        body.modal-active { overflow-x: hidden; overflow-y: visible !important; }
    </style>
</head>
<body class="bg-gray-100 font-sans leading-normal tracking-normal">

<nav class="bg-blue-600 p-4 shadow-lg sticky top-0 z-10">
    <div class="container mx-auto flex justify-between items-center text-white">
        <div class="flex items-center gap-2">
            <svg class="w-6 h-6" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 5H7a2 2 0 00-2 2v12a2 2 0 002 2h10a2 2 0 002-2V7a2 2 0 00-2-2h-2M9 5a2 2 0 002 2h2a2 2 0 002-2M9 5a2 2 0 012-2h2a2 2 0 012 2"></path></svg>
            <h1 class="font-bold text-xl tracking-wide">Manager Dashboard</h1>
        </div>
        <div class="flex gap-4 items-center">
            <button onclick="toggleModal('addFeeModal')" class="bg-purple-500 hover:bg-purple-600 text-white px-4 py-2 rounded-lg text-sm font-bold shadow-md transition transform hover:-translate-y-0.5">
                + Add New Fee
            </button>
            <a href="login.jsp" class="bg-blue-800 hover:bg-blue-700 px-4 py-2 rounded-lg text-sm font-semibold transition">Logout</a>
        </div>
    </div>
</nav>

<div class="container mx-auto mt-10 px-4">

    <div class="mb-10">
        <div class="flex items-center justify-between border-b pb-2 mb-4">
            <h3 class="text-gray-700 font-bold text-lg flex items-center gap-2">
                <svg class="w-5 h-5 text-purple-500" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M12 8c-1.657 0-3 .895-3 2s1.343 2 3 2 3 .895 3 2-1.343 2-3 2m0-8c1.11 0 2.08.402 2.599 1M12 8V7m0 1v8m0 0v1m0-1c-1.11 0-2.08-.402-2.599-1M21 12a9 9 0 11-18 0 9 9 0 0118 0z"></path></svg>
                Manage Fee Types
            </h3>
        </div>

        <div class="flex flex-wrap gap-4">
            <c:forEach var="fee" items="${feeList}">
                <div class="bg-white border-l-4 border-purple-500 shadow-sm rounded-r-lg px-5 py-4 flex items-center justify-between w-72 transition hover:shadow-md group">
                    <div>
                        <p class="font-bold text-gray-800 text-lg"><c:out value="${fee.feeName}"/></p>
                        <p class="text-sm text-green-600 font-bold bg-green-50 px-2 py-0.5 rounded inline-block mt-1">
                            <c:out value="${fee.amount}"/> RWF
                        </p>
                    </div>

                    <div class="flex gap-1 opacity-0 group-hover:opacity-100 transition-opacity duration-200">
                        <button onclick="openEditModal('${fee.id}', '${fee.feeName}', '${fee.amount}')"
                                class="text-gray-400 hover:text-blue-500 focus:outline-none p-2 rounded-full hover:bg-blue-50 transition" title="Edit">
                            <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M15.232 5.232l3.536 3.536m-2.036-5.036a2.5 2.5 0 113.536 3.536L6.5 21.036H3v-3.572L16.732 3.732z"></path></svg>
                        </button>

                        <form action="admin" method="post" onsubmit="return confirm('Are you sure you want to delete this fee? This cannot be undone.');" style="display:inline;">
                            <input type="hidden" name="action" value="delete">
                            <input type="hidden" name="feeId" value="${fee.id}">
                            <button type="submit" class="text-gray-400 hover:text-red-500 focus:outline-none p-2 rounded-full hover:bg-red-50 transition" title="Delete">
                                <svg class="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M19 7l-.867 12.142A2 2 0 0116.138 21H7.862a2 2 0 01-1.995-1.858L5 7m5 4v6m4-6v6m1-10V4a1 1 0 00-1-1h-4a1 1 0 00-1 1v3M4 7h16"></path></svg>
                            </button>
                        </form>
                    </div>
                </div>
            </c:forEach>

            <c:if test="${empty feeList}">
                <p class="text-gray-500 italic text-sm py-4">No fee types added yet. Click "+ Add New Fee" to start.</p>
            </c:if>
        </div>
    </div>

    <div class="bg-white shadow-lg rounded-lg my-6 overflow-hidden border border-gray-200">
        <div class="px-6 py-4 bg-gray-50 border-b border-gray-200 flex justify-between items-center">
            <h3 class="text-gray-700 font-bold text-lg flex items-center gap-2">
                <svg class="w-5 h-5 text-blue-500" fill="none" stroke="currentColor" viewBox="0 0 24 24"><path stroke-linecap="round" stroke-linejoin="round" stroke-width="2" d="M9 12h6m-6 4h6m2 5H7a2 2 0 01-2-2V5a2 2 0 012-2h5.586a1 1 0 01.707.293l5.414 5.414a1 1 0 01.293.707V19a2 2 0 01-2 2z"></path></svg>
                Recent Transactions
            </h3>
            <span class="text-xs text-gray-500 font-semibold uppercase tracking-wider">Live Data</span>
        </div>

        <div class="overflow-x-auto">
            <table class="min-w-full w-full table-auto">
                <thead>
                <tr class="bg-gray-100 text-gray-600 uppercase text-xs leading-normal">
                    <th class="py-3 px-6 text-left">Txn Ref</th>
                    <th class="py-3 px-6 text-left">Student ID</th>
                    <th class="py-3 px-6 text-center">Amount</th>
                    <th class="py-3 px-6 text-center">Type</th>
                    <th class="py-3 px-6 text-center">Method</th>
                    <th class="py-3 px-6 text-center">Status</th>
                    <th class="py-3 px-6 text-center">Action</th>
                </tr>
                </thead>
                <tbody class="text-gray-600 text-sm font-light">
                <c:forEach var="pay" items="${listPayments}">
                    <tr class="border-b border-gray-200 hover:bg-gray-50 transition">
                        <td class="py-3 px-6 text-left whitespace-nowrap font-mono text-blue-600 font-bold">
                            <c:out value="${pay.transactionRef}" />
                        </td>
                        <td class="py-3 px-6 text-left font-medium">
                            <c:out value="${pay.studentId}" />
                        </td>
                        <td class="py-3 px-6 text-center font-bold text-gray-800">
                            <c:out value="${pay.amount}" />
                        </td>
                        <td class="py-3 px-6 text-center">
                                    <span class="bg-gray-100 text-gray-600 py-1 px-3 rounded-full text-xs">
                                        <c:out value="${pay.paymentType}" />
                                    </span>
                        </td>
                        <td class="py-3 px-6 text-center text-xs">
                            <c:out value="${pay.paymentMethod}" />
                        </td>
                        <td class="py-3 px-6 text-center">
                                    <span class="bg-${pay.status == 'VERIFIED' ? 'green' : 'yellow'}-100 text-${pay.status == 'VERIFIED' ? 'green' : 'yellow'}-700 py-1 px-3 rounded-full text-xs font-bold uppercase">
                                        <c:out value="${pay.status}" />
                                    </span>
                        </td>
                        <td class="py-3 px-6 text-center">
                            <c:if test="${pay.status == 'PENDING'}">
                                <a href="approve?id=${pay.id}" class="bg-green-500 hover:bg-green-600 text-white font-bold py-1 px-3 rounded text-xs shadow transition hover:-translate-y-0.5">
                                    Verify
                                </a>
                            </c:if>
                            <c:if test="${pay.status == 'VERIFIED'}">
                                <span class="text-gray-400 text-xs italic">Completed</span>
                            </c:if>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>

<div id="addFeeModal" class="modal opacity-0 pointer-events-none fixed w-full h-full top-0 left-0 flex items-center justify-center z-50">
    <div class="modal-overlay absolute w-full h-full bg-gray-900 opacity-60"></div>
    <div class="modal-container bg-white w-11/12 md:max-w-md mx-auto rounded shadow-2xl z-50 overflow-y-auto transform scale-95 transition-transform duration-300">
        <div class="modal-content py-4 text-left px-6">
            <div class="flex justify-between items-center pb-3 border-b">
                <p class="text-2xl font-bold text-gray-800">Add New Fee Type</p>
                <div class="modal-close cursor-pointer z-50 p-2 hover:bg-gray-100 rounded-full" onclick="toggleModal('addFeeModal')">
                    <svg class="fill-current text-black" xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 18 18"><path d="M14.53 4.53l-1.06-1.06L9 7.94 4.53 3.47 3.47 4.53 7.94 9l-4.47 4.47 1.06 1.06L9 10.06l4.47 4.47 1.06-1.06L10.06 9z"></path></svg>
                </div>
            </div>

            <form action="admin" method="post" class="mt-4">
                <input type="hidden" name="action" value="add"> <div class="mb-4">
                <label class="block text-gray-700 text-sm font-bold mb-2">Fee Name</label>
                <input type="text" name="feeName" placeholder="e.g. Sports Fee" class="w-full border border-gray-300 p-2 rounded focus:outline-none focus:ring-2 focus:ring-purple-500" required>
            </div>
                <div class="mb-4">
                    <label class="block text-gray-700 text-sm font-bold mb-2">Fixed Amount (RWF)</label>
                    <input type="number" name="feeAmount" placeholder="e.g. 5000" class="w-full border border-gray-300 p-2 rounded focus:outline-none focus:ring-2 focus:ring-purple-500" required>
                </div>

                <div class="flex justify-end pt-2 gap-2">
                    <button type="button" class="px-4 bg-gray-100 p-2 rounded-lg text-gray-600 hover:bg-gray-200 font-semibold" onclick="toggleModal('addFeeModal')">Cancel</button>
                    <button type="submit" class="px-4 bg-purple-600 p-2 rounded-lg text-white hover:bg-purple-700 font-bold shadow-md">Save Fee</button>
                </div>
            </form>
        </div>
    </div>
</div>

<div id="editFeeModal" class="modal opacity-0 pointer-events-none fixed w-full h-full top-0 left-0 flex items-center justify-center z-50">
    <div class="modal-overlay absolute w-full h-full bg-gray-900 opacity-60"></div>
    <div class="modal-container bg-white w-11/12 md:max-w-md mx-auto rounded shadow-2xl z-50 overflow-y-auto transform scale-95 transition-transform duration-300">
        <div class="modal-content py-4 text-left px-6 border-t-8 border-blue-500 rounded-t">
            <div class="flex justify-between items-center pb-3 border-b">
                <p class="text-2xl font-bold text-blue-600">Edit Fee Details</p>
                <div class="modal-close cursor-pointer z-50 p-2 hover:bg-gray-100 rounded-full" onclick="toggleModal('editFeeModal')">
                    <svg class="fill-current text-black" xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 18 18"><path d="M14.53 4.53l-1.06-1.06L9 7.94 4.53 3.47 3.47 4.53 7.94 9l-4.47 4.47 1.06 1.06L9 10.06l4.47 4.47 1.06-1.06L10.06 9z"></path></svg>
                </div>
            </div>

            <form action="admin" method="post" class="mt-4">
                <input type="hidden" name="action" value="update"> <input type="hidden" id="editFeeId" name="feeId">  <div class="mb-4">
                <label class="block text-gray-700 text-sm font-bold mb-2">Fee Name</label>
                <input type="text" id="editFeeName" name="feeName" class="w-full border border-gray-300 p-2 rounded focus:outline-none focus:ring-2 focus:ring-blue-500" required>
            </div>
                <div class="mb-4">
                    <label class="block text-gray-700 text-sm font-bold mb-2">Amount (RWF)</label>
                    <input type="number" id="editFeeAmount" name="feeAmount" class="w-full border border-gray-300 p-2 rounded focus:outline-none focus:ring-2 focus:ring-blue-500" required>
                </div>

                <div class="flex justify-end pt-2 gap-2">
                    <button type="button" class="px-4 bg-gray-100 p-2 rounded-lg text-gray-600 hover:bg-gray-200 font-semibold" onclick="toggleModal('editFeeModal')">Cancel</button>
                    <button type="submit" class="px-4 bg-blue-600 p-2 rounded-lg text-white hover:bg-blue-700 font-bold shadow-md">Update Fee</button>
                </div>
            </form>
        </div>
    </div>
</div>

<script>
    // Toggle Visibility of Modals
    function toggleModal(modalID) {
        const modal = document.getElementById(modalID);
        const container = modal.querySelector('.modal-container');

        modal.classList.toggle('opacity-0');
        modal.classList.toggle('pointer-events-none');
        document.body.classList.toggle('modal-active');

        // Subtle zoom effect
        if (!modal.classList.contains('opacity-0')) {
            container.classList.remove('scale-95');
            container.classList.add('scale-100');
        } else {
            container.classList.remove('scale-100');
            container.classList.add('scale-95');
        }
    }

    // Pre-fill and Open Edit Modal
    function openEditModal(id, name, amount) {
        document.getElementById('editFeeId').value = id;
        document.getElementById('editFeeName').value = name;
        document.getElementById('editFeeAmount').value = amount;

        toggleModal('editFeeModal');
    }

    // Close modal on Escape key press
    document.onkeydown = function(evt) {
        evt = evt || window.event;
        var isEscape = false;
        if ("key" in evt) {
            isEscape = (evt.key === "Escape" || evt.key === "Esc");
        } else {
            isEscape = (evt.keyCode === 27);
        }
        if (isEscape && document.body.classList.contains('modal-active')) {
            // Close any open modal (simple approach)
            var modals = document.querySelectorAll('.modal');
            modals.forEach(function(modal) {
                if (!modal.classList.contains('opacity-0')) {
                    modal.classList.add('opacity-0');
                    modal.classList.add('pointer-events-none');
                }
            });
            document.body.classList.remove('modal-active');
        }
    };
</script>

</body>
</html>