<%@ page import="pck.Exam" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    Exam e = (Exam) request.getAttribute("exam");
    if (e == null) {
        response.sendRedirect("viewExam");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head><meta charset="UTF-8"><title>Edit Exam</title></head>
<body>
<div class="container">
    <h1>EDIT EXAM</h1>
    <form action="updateExam" method="post">
        <input type="hidden" name="id" value="<%= e.getId() %>">
        <table>
            <tr>
                <td>Exam Name :</td>
                <td><input type="text" name="examName" value="<%= e.getExamName() %>" required></td>
            </tr>
            <tr>
                <td>Module Name :</td>
                <td><input type="text" name="moduleName" value="<%= e.getModuleName() %>" required></td>
            </tr>
            <tr>
                <td>Date :</td>
                <td><input type="date" name="date" value="<%= e.getDate() %>" required></td>
            </tr>
            <tr>
                <td>Time :</td>
                <td><input type="time" name="time" value="<%= e.getTime() %>" required></td>
            </tr>
            <tr>
                <td>Examiner :</td>
                <td><input type="text" name="examiner" value="<%= e.getExaminer() %>" required></td>
            </tr>
        </table>
        <input type="submit" value="UPDATE EXAM">
    </form>
    <a href="viewExam" class="back-link">← Back to List</a>
</div>
</body>
</html>
