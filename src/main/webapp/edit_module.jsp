<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, pck.DBConnect" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Module</title>
<style>
body {
    font-family: Arial;
    background: #f4f4f4;
    padding: 20px;
}
form {
    width: 400px;
    margin: 40px auto;
    background: #fff;
    padding: 25px;
    border-radius: 10px;
    box-shadow: 0 2px 8px rgba(0,0,0,0.1);
}
label {
    display: block;
    margin: 10px 0 5px;
}
input {
    width: 100%;
    padding: 8px;
    margin-bottom: 10px;
}
button {
    background: #007BFF;
    color: white;
    padding: 10px 15px;
    border: none;
    border-radius: 6px;
    cursor: pointer;
}
button:hover {
    background: #0056b3;
}
a {
    display: block;
    text-align: center;
    margin-top: 10px;
    text-decoration: none;
    color: #007BFF;
}
</style>
</head>
<body>

<h2 style="text-align:center;">Edit Module</h2>

<%
int id = Integer.parseInt(request.getParameter("id"));
Connection con = DBConnect.getCon();
PreparedStatement ps = con.prepareStatement("SELECT * FROM module WHERE id=?");
ps.setInt(1, id);
ResultSet rs = ps.executeQuery();

if(rs.next()) {
%>

<form action="UpdateModuleServlet" method="post">
    <input type="hidden" name="id" value="<%= rs.getInt("id") %>">

    <label>Module Name:</label>
    <input type="text" name="module_name" value="<%= rs.getString("module_name") %>" required>

    <label>Course Name:</label>
    <input type="text" name="course_name" value="<%= rs.getString("course_name") %>" required>

    <label>Credit Hours:</label>
    <input type="text" name="credit_hours" value="<%= rs.getString("credit_hours") %>" required>

    <label>Instructor:</label>
    <input type="text" name="instructor" value="<%= rs.getString("instructor") %>" required>

    <button type="submit">Update Module</button>
</form>

<%
}
con.close();
%>

<a href="viewmodule.jsp">← Back to Module List</a>

</body>
</html>
    