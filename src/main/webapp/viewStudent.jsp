<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, pck.Student" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Students</title>
<style>
body { font-family: Arial, sans-serif; background: #f4f6f8; padding: 20px; }
h2 { text-align: center; color: #333; margin-bottom: 20px; }
table { width: 90%; margin: auto; border-collapse: collapse; background: white; box-shadow: 0px 2px 10px rgba(0,0,0,0.1); }
th, td { border: 1px solid #ccc; padding: 10px; text-align: center; }
th { background: #007BFF; color: white; }
tr:nth-child(even) { background: #f2f2f2; }

.action-btn {
    padding: 6px 14px;
    border: none;
    border-radius: 4px;
    color: white;
    cursor: pointer;
    font-size: 14px;
}
.edit-btn { background-color: #17a2b8; }
.delete-btn { background-color: #dc3545; }
.edit-btn:hover { background-color: #138496; }
.delete-btn:hover { background-color: #c82333; }

.back-link { display: block; text-align: center; margin-top: 15px; text-decoration: none; color: #007BFF; }
.back-link:hover { text-decoration: underline; }
</style>
</head>
<body>
<h2>Student Records</h2>
<table>
<tr>
<th>ID</th>
<th>Full Name</th>
<th>Address</th>
<th>Mobile No</th>
<th>Course</th>
<th>Gender</th>
<th>Languages</th>
<th>Actions</th>
</tr>
<%
ArrayList<Student> list =  (ArrayList<Student>)request.getAttribute("students");
if (list != null && !list.isEmpty()) {
    for (Student s : list) {
%>
<tr>
<td><%= s.getId() %></td>
<td><%= s.getName() %></td>
<td><%= s.getAddress() %></td>
<td><%= s.getMobileNo() %></td>
<td><%= s.getCourse() %></td>
<td><%= s.getGender() %></td>
<td><%= s.getLanguages() %></td>
<td>
      <a href="EditServlet?id=<%= s.getId() %>">
        <button class="action-btn edit-btn">Update</button>
    </a>
    <a href="DeleteServlet?id=<%= s.getId() %>"
       onclick="return confirm('Are you sure you want to delete this record?');">
        <button class="action-btn delete-btn">Delete</button>
    </a>
</td>
</tr>
<%
    }
} else {
%>
<tr><td colspan="8" style="text-align:center;">No records found</td></tr>
<% } %>
</table>
<a href="student.jsp" class="back-link">← Add New Student</a>
</body>
</html>
