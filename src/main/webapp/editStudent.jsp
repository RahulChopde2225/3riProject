<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="pck.Student" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Student</title>
<style>
body { font-family: Arial; background: #f4f6f8; padding: 30px; }
form { background: white; width: 400px; margin: auto; padding: 20px;
       box-shadow: 0 2px 10px rgba(0,0,0,0.2); border-radius: 10px; }
input, select { width: 100%; padding: 10px; margin: 10px 0; }
button { background: #4A90E2; color: white; padding: 10px; border: none; border-radius: 6px; cursor: pointer; }
button:hover { background: #357ABD; }
</style>
</head>
<body>
<h2 style="text-align:center;">Edit Student</h2>

<%
Student s = (Student) request.getAttribute("student");
%>

<form action="UpdateServlet" method="post">
    <input type="hidden" name="id" value="<%= s.getId() %>">
    <label>Full Name:</label>
    <input type="text" name="full_name" value="<%= s.getName() %>" required>

    <label>Address:</label>
    <input type="text" name="address" value="<%= s.getAddress() %>" required>

    <label>Mobile No:</label>
    <input type="text" name="mobile_no" value="<%= s.getMobileNo() %>" required>

    <label>Course:</label>
    <input type="text" name="course" value="<%= s.getCourse() %>" required>

    <label>Gender:</label>
    <input type="text" name="gender" value="<%= s.getGender() %>" required>

    <label>Languages:</label>
    <input type="text" name="languages" value="<%= s.getLanguages() %>" required>

    <button type="submit">Update</button>
</form>
</body>
</html>
