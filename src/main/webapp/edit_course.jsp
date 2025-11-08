<%@ page import="pck.Course" %>
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Course</title>
<style>
    body {
        background: linear-gradient(135deg, #4A90E2, #50C9C3);
        font-family: Arial, sans-serif;
        display: flex;
        justify-content: center;
        align-items: center;
        min-height: 100vh;
        margin: 0;
    }
    .container {
        background: #fff;
        padding: 30px 40px;
        border-radius: 15px;
        box-shadow: 0px 5px 15px rgba(0,0,0,0.2);
        width: 420px;
    }
    h2 {
        text-align: center;
        margin-bottom: 25px;
        color: #333;
    }
    label {
        display: block;
        margin-top: 10px;
        font-weight: bold;
        color: #333;
    }
    input[type="text"], input[type="number"], textarea {
        width: 100%;
        padding: 8px;
        border: 1px solid #ccc;
        border-radius: 8px;
        font-size: 14px;
    }
    input[type="submit"] {
        width: 100%;
        padding: 10px;
        background: #4A90E2;
        color: white;
        font-size: 16px;
        border: none;
        border-radius: 8px;
        cursor: pointer;
        margin-top: 15px;
    }
    input[type="submit"]:hover {
        background: #357ABD;
    }
    .back-link {
        display: block;
        text-align: center;
        margin-top: 15px;
        text-decoration: none;
        color: #4A90E2;
    }
    .back-link:hover { text-decoration: underline; }
</style>
</head>
<body>
<%
    Course c = (Course) request.getAttribute("c");
    if (c == null) {
        out.println("<h3 style='color:red;text-align:center;'>No course found!</h3>");
        return;
    }
%>
<div class="container">
    <h2>Edit Course</h2>
    <form action="UpdateCourseServlet" method="post">
        <input type="hidden" name="id" value="<%= c.getId() %>">
        
        <label>Course Name:</label>
        <input type="text" name="course_name" value="<%= c.getCourse_name() %>" required>

        <label>Duration:</label>
        <input type="text" name="duration" value="<%= c.getDuration() %>" required>

        <label>Fees:</label>
        <input type="number" name="fees" value="<%= c.getFees() %>" required>

        <label>Description:</label>
        <textarea name="description" rows="3"><%= c.getDescription() %></textarea>

        <input type="submit" value="Update Course">
    </form>
    <a href="ViewCourseServlet" class="back-link">← Back to Courses</a>
</div>
</body>
</html>
