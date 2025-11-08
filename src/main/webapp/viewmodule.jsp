<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*,pck.DBConnect" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Modules</title>
<style>
body { font-family: Arial; background: #f4f4f4; padding: 20px; }
table { width: 85%; margin: auto; border-collapse: collapse; background: #fff;
        box-shadow: 0 2px 8px rgba(0,0,0,0.1); border-radius: 10px; overflow: hidden; }
th, td { padding: 12px; border: 1px solid #ccc; text-align: center; }
th { background: #007BFF; color: white; font-size: 16px; }
tr:hover { background-color: #f1f1f1; }
.btn { padding: 8px 14px; border: none; border-radius: 6px; color: white;
       font-size: 14px; cursor: pointer; text-decoration: none; }
.btn-update { background-color: #17a2b8; }
.btn-update:hover { background-color: #138496; }
.btn-delete { background-color: #dc3545; }
.btn-delete:hover { background-color: #c82333; }
.back-link { text-align: center; display: block; margin-top: 25px;
             color: #007BFF; text-decoration: none; }
</style>
</head>
<body>
<h2 style="text-align:center;">Module List</h2>

<table>
<tr>
    <th>ID</th>
    <th>Module Name</th>
    <th>Course Name</th>
    <th>Credit Hours</th>
    <th>Instructor</th>
    <th>Actions</th>
</tr>

<%
try {
    Connection con = DBConnect.getCon();
    PreparedStatement ps = con.prepareStatement("SELECT * FROM module");
    ResultSet rs = ps.executeQuery();

    while (rs.next()) {
%>
        <tr>
            <td><%= rs.getInt("id") %></td>
            <td><%= rs.getString("module_name") %></td>
            <td><%= rs.getString("course_name") %></td>
            <td><%= rs.getInt("credit_hours") %></td>
            <td><%= rs.getString("instructor") %></td>
            <td>
                <a href="edit_module.jsp?id=<%= rs.getInt("id") %>" class="button update">Update</a>
                <a href="DeleteModuleServlet?id=<%= rs.getInt("id") %>" class="button delete">Delete</a>
            </td>
        </tr>
<%
    }
    con.close();
} catch(Exception e) {
    e.printStackTrace();
}
%>
</table>

<a href="module.jsp" class="back-link">← Back to Add Module</a>

</body>
</html>
    