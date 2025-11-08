<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="pck.Batch" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Batch</title>
<style>
/* reuse styles (kept compact) */
body{font-family:Arial;padding:30px;background:#f6f8fb}
.container{width:420px;background:#fff;padding:25px;border-radius:12px;box-shadow:0 4px 12px rgba(0,0,0,0.06)}
input,button{width:100%;padding:8px;margin:8px 0;border-radius:6px;border:1px solid #ccc}
button{background:#4A90E2;color:#fff;border:none}
</style>
</head>
<body>
<div class="container">
    <h2>Edit Batch</h2>
    <%
        Batch b = (Batch) request.getAttribute("batch");
        if (b == null) {
    %>
        <p>Invalid batch.</p>
    <%
        } else {
    %>
    <form action="UpdateBatch" method="post">
        <input type="hidden" name="id" value="<%= b.getId() %>">
        <label>Batch Name</label>
        <input type="text" name="batch_name" required value="<%= b.getBatchName() %>">
        <label>Course</label>
        <input type="text" name="course_name" required value="<%= b.getCourse() %>">
        <label>Start Date</label>
        <input type="date" name="start_date" required value="<%= b.getStartDate() %>">
        <label>End Date</label>
        <input type="date" name="end_date" required value="<%= b.getEndDate() %>">
        <button type="submit">Update Batch</button>
    </form>
    <%
        }
    %>
    <a href="view_batch" style="display:inline-block;margin-top:10px;color:#4A90E2">← Back to list</a>
</div>
</body>
</html>
