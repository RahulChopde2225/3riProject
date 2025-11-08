<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Add Batch | Dashboard</title>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap" rel="stylesheet">

<style>
/* ===== BACKGROUND ===== */
body {
    margin: 0;
    padding: 0;
    height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(135deg, #141E30, #243B55);
    overflow: hidden;
    color: #fff;
}
.background-glow {
    position: absolute;
    width: 400px;
    height: 400px;
    background: radial-gradient(circle, rgba(80,200,255,0.4), transparent 70%);
    filter: blur(80px);
    animation: moveGlow 8s infinite alternate ease-in-out;
    z-index: 0;
}
.background-glow:nth-child(2) {
    background: radial-gradient(circle, rgba(0,255,200,0.3), transparent 70%);
    animation-delay: 2s;
}
.background-glow:nth-child(3) {
    background: radial-gradient(circle, rgba(255,0,150,0.25), transparent 70%);
    animation-delay: 4s;
}
@keyframes moveGlow {
    0% { transform: translate(-150px, -100px); }
    100% { transform: translate(200px, 150px); }
}

/* ===== CONTAINER ===== */
.container {
    position: relative;
    z-index: 2;
    background: rgba(255, 255, 255, 0.08);
    border-radius: 20px;
    box-shadow: 0 15px 40px rgba(0,0,0,0.4);
    backdrop-filter: blur(20px);
    padding: 40px 50px;
    width: 430px;
    text-align: center;
    border: 1px solid rgba(255,255,255,0.2);
}
.container:hover {
    transform: scale(1.02);
    box-shadow: 0 20px 50px rgba(0,0,0,0.6);
}

/* ===== HEADER ===== */
h1 {
    margin-bottom: 25px;
    font-size: 28px;
    color: #00d4ff;
    text-shadow: 0 0 10px rgba(0, 212, 255, 0.5);
}

/* ===== INPUTS ===== */
input[type="text"], input[type="date"], input[type="number"], textarea {
    width: 100%;
    padding: 12px;
    border-radius: 10px;
    border: none;
    background: rgba(255,255,255,0.15);
    color: #fff;
    font-size: 15px;
    outline: none;
    margin-bottom: 12px;
    transition: all 0.3s ease;
}
input:focus, textarea:focus {
    background: rgba(255,255,255,0.25);
    box-shadow: 0 0 8px #00d4ff;
}

/* ===== BUTTONS ===== */
input[type="submit"], .view-btn {
    width: 100%;
    padding: 14px;
    border: none;
    border-radius: 10px;
    margin-top: 12px;
    font-size: 16px;
    font-weight: bold;
    color: white;
    background: linear-gradient(90deg, #00d4ff, #0072ff);
    cursor: pointer;
    transition: all 0.3s ease;
    text-decoration: none;
    display: inline-block;
}
input[type="submit"]:hover, .view-btn:hover {
    background: linear-gradient(90deg, #0072ff, #00d4ff);
    box-shadow: 0 0 15px rgba(0, 212, 255, 0.7);
    transform: translateY(-2px);
}

/* ===== BACK TO HOME ===== */
.back-home {
    display: block;
    width: 180px;
    margin: 20px auto 0;
    text-align: center;
    padding: 10px;
    background: #28a745;
    color: white;
    border-radius: 8px;
    text-decoration: none;
    font-weight: bold;
    transition: 0.3s;
}
.back-home:hover {
    background: #218838;
}
</style>
</head>

<body>
    <div class="background-glow"></div>
    <div class="background-glow"></div>
    <div class="background-glow"></div>

    <div class="container">
        <h1>ADD BATCH</h1>
        <form action="AddBatchServlet" method="post">
            <input type="text" name="batch_name" placeholder="Batch Name" required>
            <input type="text" name="course_name" placeholder="Course" required>
            <input type="date" name="start_date" placeholder="Start Date" required>
            <input type="date" name="end_date" placeholder="End Date" required>
            <input type="submit" value="ADD BATCH">
        </form>

        <a href="view_batch" class="view-btn">VIEW BATCH</a>
        <a href="home.jsp" class="back-home">← Back to Home</a>
    </div>
</body>
</html>
