<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, pck.Batch" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Batches</title>
<style>
body {
    font-family: Arial, sans-serif;
    background: #f4f6f8;
    padding: 20px;
}
h2 {
    text-align: center;
    color: #333;
}
table {
    width: 90%;
    margin: auto;
    border-collapse: collapse;
    background: #fff;
    box-shadow: 0 0 8px rgba(0,0,0,0.1);
}
th, td {
    border: 1px solid #ccc;
    padding: 10px;
    text-align: center;
}
th {
    background: #007BFF;
    color: white;
}
tr:nth-child(even) {
    background: #f9f9f9;
}
.action-btn {
    padding: 6px 12px;
    border: none;
    color: white;
    border-radius: 4px;
    cursor: pointer;
}
.edit-btn { background-color: #17a2b8; }
.delete-btn { background-color: #dc3545; }
.top-btn {
    display: block;
    width: 180px;
    margin: 25px auto;
    text-align: center;
    padding: 10px;
    background: #28a745;
    color: white;
    border-radius: 8px;
    text-decoration: none;
    font-weight: bold;
    transition: 0.3s;
}
.top-btn:hover {
    background: #218838;
}
</style>
</head>
<body>

<h2>Batch Records</h2>

<table>
<tr>
<th>ID</th>
<th>Batch Name</th>
<th>Course</th>
<th>Start Date</th>
<th>End Date</th>
<th>Actions</th>
</tr>
<%
ArrayList<Batch> batches = (ArrayList<Batch>) request.getAttribute("batches");
if (batches != null && !batches.isEmpty()) {
    for (Batch b : batches) {
%>
<tr>
<td><%= b.getId() %></td>
<td><%= b.getBatchName() %></td>
<td><%= b.getCourse() %></td>
<td><%= b.getStartDate() %></td>
<td><%= b.getEndDate() %></td>
<td>
  <a href="editBatch?id=<%= b.getId() %>"><button class="action-btn edit-btn">Update</button></a>
  <a href="deleteBatch?id=<%= b.getId() %>" onclick="return confirm('Delete this batch?');"><button class="action-btn delete-btn">Delete</button></a>
</td>
</tr>
<% }} else { %>
<tr><td colspan="6">No Records Found</td></tr>
<% } %>
</table>

<!-- Back to Home button -->
<a href="home.jsp" class="top-btn">← Back to Home</a>

</body>
</html>
