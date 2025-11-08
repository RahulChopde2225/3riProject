<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.sql.*,pck.DBConnect" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Courses</title>
<style>
body { 
    font-family: Arial; 
    background: #f4f4f4; 
    padding: 20px; 
}
table { 
    width: 85%; 
    margin: auto; 
    border-collapse: collapse; 
    background: #fff; 
    box-shadow: 0 2px 8px rgba(0,0,0,0.1);
    border-radius: 10px;
    overflow: hidden;
}
th, td { 
    padding: 12px; 
    border: 1px solid #ccc; 
    text-align: center; 
}
th { 
    background: #007BFF; 
    color: white; 
    font-size: 16px;
}
tr:hover { 
    background-color: #f1f1f1; 
}
.btn {
    padding: 8px 14px;
    border: none;
    border-radius: 6px;
    color: white;
    font-size: 14px;
    cursor: pointer;
    text-decoration: none;
}
.btn-update {
    background-color: #17a2b8;
}
.btn-update:hover {
    background-color: #138496;
}
.btn-delete {
    background-color: #dc3545;
}
.btn-delete:hover {
    background-color: #c82333;
}
.back-link {
    text-align: center;
    display: block;
    margin-top: 25px;
    color: #007BFF;
    text-decoration: none;
}
.back-link:hover {
    text-decoration: underline;
}
</style>
</head>
<body>
<h2 style="text-align:center;">Course List</h2>
<table>
<tr>
    <th>ID</th>
    <th>Course Name</th>
    <th>Duration</th>
    <th>Fees</th>
    <th>Description</th>
    <th>Actions</th>
</tr>

<%
try {
    Connection con = DBConnect.getCon();
    Statement st = con.createStatement();
    ResultSet rs = st.executeQuery("SELECT * FROM course");
    while(rs.next()) {
        int id = rs.getInt("id");
%>
<tr>
    <td><%= id %></td>
    <td><%= rs.getString("course_name") %></td>
    <td><%= rs.getString("duration") %></td>
    <td><%= rs.getString("fees") %></td>
    <td><%= rs.getString("description") %></td>
    <td>
        <a href="EditCourseServlet?id=<%= id %>" class="btn btn-update">Update</a>
        <a href="DeleteCourseServlet?id=<%= id %>" class="btn btn-delete"
           onclick="return confirm('Are you sure you want to delete this course?');">Delete</a>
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

<a href="course.jsp" class="back-link">Back to Add Course</a>

</body>
</html>
