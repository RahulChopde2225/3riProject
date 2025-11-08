<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, pck.Employee" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Employees</title>
<style>
body { font-family: Arial, sans-serif; background: #f4f6f8; padding: 20px; }
h2 { text-align: center; color: #333; }
table { width: 90%; margin: auto; border-collapse: collapse; background: #fff; }
th, td { border: 1px solid #ccc; padding: 10px; text-align: center; }
th { background: #007BFF; color: white; }
tr:nth-child(even) { background: #f9f9f9; }
.action-btn { padding: 6px 12px; border: none; color: white; border-radius: 4px; cursor: pointer; }
.edit-btn { background-color: #17a2b8; }
.delete-btn { background-color: #dc3545; }
a { text-decoration: none; }
</style>
</head>
<body>
<h2>Employee Records</h2>
<table>
<tr>
<th>ID</th>
<th>Full Name</th>
<th>Designation</th>
<th>Department</th>
<th>Contact</th>
<th>Email</th>
<th>Actions</th>
</tr>
<%
ArrayList<Employee> list = (ArrayList<Employee>) request.getAttribute("employees");
if (list != null && !list.isEmpty()) {
    for (Employee e : list) {
%>
<tr>
<td><%= e.getId() %></td>
<td><%= e.getFullName() %></td>
<td><%= e.getDesignation() %></td>
<td><%= e.getDepartment() %></td>
<td><%= e.getContactNo() %></td>
<td><%= e.getEmail() %></td>
<td>
  <a href="EditEmployeeServlet?id=<%= e.getId() %>"><button class="action-btn edit-btn">Update</button></a>
  <a href="DeleteEmployeeServlet?id=<%= e.getId() %>" onclick="return confirm('Delete this employee?');"><button class="action-btn delete-btn">Delete</button></a>
</td>
</tr>
<% }} else { %>
<tr><td colspan="7">No Records Found</td></tr>
<% } %>
</table>
<a href="employee.jsp" style="display:block;text-align:center;margin-top:20px;">← Add New Employee</a>
</body>
</html>
