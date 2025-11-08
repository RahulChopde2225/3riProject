<%@ page import="java.util.*, pck.Exam" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>View Exams</title>
<style>
/* Add small table styling to match your UI */
table { width: 90%; margin: 20px auto; border-collapse: collapse; }
th, td { padding: 10px; border: 1px solid #ccc; text-align: left; }
.actions a { margin-right: 8px; text-decoration:none; padding:6px 8px; border-radius:6px; }
.actions a.edit { background:#4A90E2; color:#fff; }
.actions a.delete { background:#e74c3c; color:#fff; }
.back { display:block; text-align:center; margin-top:20px; }
</style>
</head>
<body>
<h2 style="text-align:center">Exam List</h2>

<table>
<tr>
    <th>ID</th>
    <th>Exam Name</th>
    <th>Module</th>
    <th>Date</th>
    <th>Time</th>
    <th>Examiner</th>
    <th>Actions</th>
</tr>

<%
    ArrayList<Exam> exams = (ArrayList<Exam>) request.getAttribute("examList");
    if (exams != null && !exams.isEmpty()) {
        for (Exam e : exams) {
%>
<tr>
    <td><%= e.getId() %></td>
    <td><%= e.getExamName() %></td>
    <td><%= e.getModuleName() %></td>
    <td><%= e.getDate() %></td>
    <td><%= e.getTime() %></td>
    <td><%= e.getExaminer() %></td>
    <td class="actions">
        <a class="edit" href="editExam?id=<%= e.getId() %>">Edit</a>
        <a class="delete" href="deleteExam?id=<%= e.getId() %>" onclick="return confirm('Delete this exam?');">Delete</a>
    </td>
</tr>
<%
        }
    } else {
%>
<tr><td colspan="7" style="text-align:center">No Exams Found</td></tr>
<% } %>
</table>

 <a href="home.jsp">Back to Home</a></div>
</body>
</html>
