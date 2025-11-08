<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="pck.Employee" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Employee</title>
<style>
body {
    font-family: Arial, sans-serif;
    background: #f4f6f8;
    padding: 30px;
}
form {
    width: 400px;
    margin: auto;
    background: white;
    padding: 20px;
    border-radius: 10px;
    box-shadow: 0 0 10px rgba(0,0,0,0.2);
}
input, textarea {
    width: 100%;
    padding: 8px;
    margin: 6px 0;
    border: 1px solid #ccc;
    border-radius: 6px;
}
input[type=submit] {
    background-color: #007bff;
    color: white;
    border: none;
    cursor: pointer;
    margin-top: 10px;
}
input[type=submit]:hover {
    background-color: #0056b3;
}
</style>
</head>
<body>
<h2 style="text-align:center;">Update Employee</h2>

<%
Employee e = (Employee) request.getAttribute("employee");
if (e != null) {
%>

<form action="UpdateEmployeeServlet" method="post">
    <input type="hidden" name="id" value="<%= e.getId() %>">
    Full Name: <input type="text" name="emp_name" value="<%= e.getFullName() %>" required><br>
    Designation: <input type="text" name="emp_designation" value="<%= e.getDesignation() %>" required><br>
    Department: <input type="text" name="emp_department" value="<%= e.getDepartment() %>" required><br>
    Contact No: <input type="text" name="emp_phone" value="<%= e.getContactNo() %>" required><br>
    Email: <input type="email" name="emp_email" value="<%= e.getEmail() %>" required><br>
    <input type="submit" value="Update Employee">
</form>

<% } else { %>
<p style="text-align:center;">Employee not found.</p>
<% } %>

</body>
</html>
