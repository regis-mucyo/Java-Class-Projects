<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <title>Admin Dashboard</title>
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-100">

<nav class="bg-gray-900 p-4 text-white flex justify-between">
  <h1 class="font-bold text-xl">System Admin Panel</h1>
  <a href="login.jsp" class="text-gray-300 hover:text-white">Logout</a>
</nav>

<div class="container mx-auto mt-10 p-4 grid grid-cols-1 md:grid-cols-2 gap-8">

  <div class="bg-white p-6 rounded shadow-lg">
    <h2 class="text-xl font-bold mb-4 text-blue-600">Add Payment Method</h2>
    <form action="admin-bank" method="post">
      <div class="mb-4">
        <label class="block text-gray-700 font-bold mb-2">Bank / Service Name</label>
        <input type="text" name="bankName" placeholder="e.g. Equity Bank" class="w-full border p-2 rounded" required>
      </div>
      <div class="mb-4">
        <label class="block text-gray-700 font-bold mb-2">Account Number / Code</label>
        <input type="text" name="accountNumber" placeholder="e.g. 400-999-111" class="w-full border p-2 rounded" required>
      </div>
      <button type="submit" class="bg-blue-600 text-white px-4 py-2 rounded hover:bg-blue-700 w-full">
        Add Bank
      </button>
    </form>
  </div>

  <div class="bg-white p-6 rounded shadow-lg">
    <h2 class="text-xl font-bold mb-4 text-gray-700">Available Payment Methods</h2>
    <table class="w-full text-left border-collapse">
      <thead>
      <tr>
        <th class="border-b p-2">ID</th>
        <th class="border-b p-2">Name</th>
        <th class="border-b p-2">Account No.</th>
      </tr>
      </thead>
      <tbody>
      <c:forEach var="bank" items="${bankList}">
        <tr class="hover:bg-gray-50">
          <td class="border-b p-2 text-gray-500">#<c:out value="${bank.id}"/></td>
          <td class="border-b p-2 font-bold"><c:out value="${bank.methodName}"/></td>
          <td class="border-b p-2 text-green-600"><c:out value="${bank.accountNumber}"/></td>
        </tr>
      </c:forEach>
      </tbody>
    </table>
  </div>
</div>

</body>
</html>