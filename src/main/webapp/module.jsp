<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Add Module | Dashboard</title>

<!-- Google Font -->
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500;600&display=swap" rel="stylesheet">

<style>
/* ===== GLOBAL STYLING ===== */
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

/* ===== BACKGROUND ANIMATION ===== */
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
    width: 420px;
    text-align: center;
    border: 1px solid rgba(255,255,255,0.2);
    transition: transform 0.4s ease, box-shadow 0.4s ease;
}
.container:hover {
    transform: scale(1.02);
    box-shadow: 0 20px 50px rgba(0,0,0,0.6);
}

/* ===== HEADER ===== */
h1 {
    margin-bottom: 25px;
    font-size: 28px;
    letter-spacing: 1px;
    color: #00d4ff;
    text-shadow: 0 0 10px rgba(0, 212, 255, 0.5);
}

/* ===== FORM INPUTS ===== */
input[type="text"], input[type="number"], textarea, select {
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
input[type="text"]:focus, input[type="number"]:focus, textarea:focus, select:focus {
    background: rgba(255,255,255,0.25);
    box-shadow: 0 0 8px #00d4ff;
}

/* ===== BUTTONS ===== */
input[type="submit"], button, a.btn {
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
    letter-spacing: 0.5px;
    text-decoration: none;
    display: inline-block;
}
input[type="submit"]:hover, button:hover, a.btn:hover {
    background: linear-gradient(90deg, #0072ff, #00d4ff);
    box-shadow: 0 0 15px rgba(0, 212, 255, 0.7);
    transform: translateY(-2px);
}

/* ===== BACK TO HOME BUTTON ===== */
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

    <!-- 🔹 Background Glow Layers -->
    <div class="background-glow"></div>
    <div class="background-glow"></div>
    <div class="background-glow"></div>

    <!-- 🔹 Form Container -->
    <div class="container">
        <h1>ADD MODULE</h1>

        <form action="AddModuleServlet" method="post">
            <input type="text" name="module_name" placeholder="Module Name" required>
            <input type="text" name="course_name" placeholder="Course Name" required>
            <input type="number" name="credit_hours" placeholder="Credit Hours" required>
            <input type="text" name="instructor" placeholder="Instructor" required>

            <input type="submit" value="ADD MODULE">
        </form>

        <button type="button" onclick="window.location.href='viewmodule.jsp'">VIEW MODULES</button>
        <a href="home.jsp" class="back-home">← Back to Home</a>
    </div>

</body>
</html>
