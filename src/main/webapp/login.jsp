<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Login | Secure Portal</title>

<style>
  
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

    @keyframes moveGlow {
        0% { transform: translate(-150px, -100px); }
        100% { transform: translate(200px, 150px); }
    }

  
    .container {
        position: relative;
        z-index: 2;
        background: rgba(255, 255, 255, 0.1);
        border-radius: 20px;
        box-shadow: 0 10px 30px rgba(0,0,0,0.5);
        backdrop-filter: blur(15px);
        padding: 50px 60px;
        width: 380px;
        text-align: center;
        border: 1px solid rgba(255,255,255,0.2);
        color: #fff;
        transition: transform 0.3s ease, box-shadow 0.3s ease;
    }

    .container:hover {
        transform: scale(1.02);
        box-shadow: 0 15px 40px rgba(0,0,0,0.6);
    }

   
    h1 {
        margin-bottom: 25px;
        font-size: 28px;
        letter-spacing: 1px;
        color: #00d4ff;
        text-shadow: 0 0 10px rgba(0, 212, 255, 0.5);
    }

    /* 🧾 Table and Inputs */
    table {
        width: 100%;
    }

    td {
        padding: 12px 0;
        font-size: 16px;
        text-align: left;
        color: #ddd;
    }

    input[type="text"],
    input[type="password"] {
        width: 100%;
        padding: 12px;
        border-radius: 10px;
        border: none;
        background: rgba(255,255,255,0.15);
        color: #fff;
        font-size: 16px;
        outline: none;
        transition: all 0.3s ease;
        box-sizing: border-box;
    }

    input[type="text"]:focus,
    input[type="password"]:focus {
        background: rgba(255,255,255,0.25);
        box-shadow: 0 0 8px #00d4ff;
    }

    
    input[type="submit"] {
        width: 100%;
        padding: 14px;
        border: none;
        border-radius: 10px;
        margin-top: 20px;
        font-size: 18px;
        font-weight: bold;
        color: white;
        background: linear-gradient(90deg, #00d4ff, #0072ff);
        cursor: pointer;
        transition: all 0.3s ease;
        letter-spacing: 1px;
    }

    input[type="submit"]:hover {
        background: linear-gradient(90deg, #0072ff, #00d4ff);
        box-shadow: 0 0 15px rgba(0, 212, 255, 0.7);
        transform: translateY(-2px);
    }

 
    .footer {
        margin-top: 25px;
        font-size: 14px;
        color: #aaa;
        letter-spacing: 0.5px;
    }

</style>
</head>

<body>

<div class="background-glow"></div>

<div class="container">
    <h1>🔐 Secure Login</h1>
    <form action="LoginServlet" method="get">
      <table>
        <tr>
          <td>Username:</td>
          <td><input type="text" name="username" value="rahul" required></td>
        </tr>
        <tr>
          <td>Password:</td>
          <td><input type="password" name="password" value="pass" required></td>
        </tr>
        <tr>
          <td colspan="2"><input type="submit" value="LOGIN"></td>
        </tr>
      </table>
    </form>
    
</div>

</body>
</html>
