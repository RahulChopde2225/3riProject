<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>3RI Admin Dashboard</title>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap" rel="stylesheet">
<script src="https://kit.fontawesome.com/a2e0b4f5c8.js" crossorigin="anonymous"></script>

<style>
/* === BASE STYLES === */
* {margin:0;padding:0;box-sizing:border-box;font-family:'Poppins',sans-serif;}
body {
  height:100vh;
  display:flex;
  background: linear-gradient(135deg, #dffaf3, #bff7e6);
  overflow:hidden;
  position:relative;
}

/* === GLOWING BACKGROUND === */
.glow {
  position:absolute;
  width:400px;
  height:400px;
  background:radial-gradient(circle, rgba(70,199,190,0.4), transparent 70%);
  filter:blur(120px);
  z-index:0;
  animation:move 9s infinite alternate ease-in-out;
}
.glow:nth-child(1){top:10%;left:15%;}
.glow:nth-child(2){bottom:15%;right:20%;animation-delay:3s;}

@keyframes move {
  0% {transform:translate(-100px,-50px);}
  100% {transform:translate(150px,100px);}
}

/* === SIDEBAR === */
.sidebar {
  width:250px;
  background:rgba(255,255,255,0.5);
  backdrop-filter:blur(12px);
  border-right:1px solid rgba(0,0,0,0.1);
  display:flex;
  flex-direction:column;
  padding:25px 15px;
  z-index:1;
}

.brand {
  display:flex;
  align-items:center;
  gap:10px;
  margin-bottom:30px;
}
.logo {
  width:50px;height:50px;border-radius:12px;
  background:linear-gradient(135deg,#bff7e6,#8feee0);
  display:flex;align-items:center;justify-content:center;
  color:#02423d;font-weight:700;font-size:18px;
}
.brand h2 {color:#02423d;font-size:18px;}

.nav a {
  text-decoration:none;
  color:#02423d;
  font-weight:500;
  padding:10px 12px;
  border-radius:10px;
  display:flex;
  align-items:center;
  gap:10px;
  transition:all 0.3s;
}
.nav a:hover {
  background:rgba(70,199,190,0.15);
  transform:translateX(6px);
}
.nav .logout {
  margin-top:auto;
  background:linear-gradient(90deg,#ff7a6b,#ff5a9a);
  color:#fff;
  justify-content:center;
}

/* === MAIN === */
.main {
  flex:1;
  display:flex;
  flex-direction:column;
  padding:25px;
  z-index:1;
}

.header {
  background:rgba(255,255,255,0.6);
  backdrop-filter:blur(10px);
  border-radius:12px;
  padding:15px 20px;
  display:flex;
  align-items:center;
  justify-content:space-between;
  margin-bottom:25px;
  box-shadow:0 8px 20px rgba(0,0,0,0.05);
}

.header h1 {
  font-size:18px;
  color:#02423d;
}

/* === DASHBOARD CARDS === */
.dashboard {
  display:grid;
  grid-template-columns:repeat(auto-fill,minmax(240px,1fr));
  gap:20px;
}

.card {
  background:rgba(255,255,255,0.55);
  border-radius:14px;
  backdrop-filter:blur(12px);
  box-shadow:0 8px 25px rgba(0,0,0,0.08);
  padding:20px;
  transition:transform 0.3s, box-shadow 0.3s;
}
.card:hover {
  transform:translateY(-10px);
  box-shadow:0 18px 45px rgba(70,199,190,0.25);
}

.card .icon {
  width:60px;height:60px;
  border-radius:12px;
  background:linear-gradient(135deg,#bff7e6,#8feee0);
  display:flex;align-items:center;justify-content:center;
  font-size:22px;
  color:#02423d;
  margin-bottom:15px;
}

.card .actions a {
  text-decoration:none;
  padding:8px 14px;
  border-radius:10px;
  font-weight:600;
  font-size:13px;
  color:#02423d;
  background:rgba(70,199,190,0.12);
  margin-right:10px;
  transition:all 0.3s;
}
.card .actions a:hover {
  background:rgba(70,199,190,0.25);
}

/* === FOOTER === */
.footer {
  margin-top:25px;
  text-align:center;
  font-size:13px;
  color:#5b6b73;
}
</style>
</head>

<body>
  <!-- Background Glow -->
  <div class="glow"></div>
  <div class="glow"></div>

  <!-- Sidebar -->
  <aside class="sidebar">
    <div class="brand">
      <div class="logo">3Ri</div>
      <h2>Admin</h2>
    </div>
    <nav class="nav">
      <a href="student.jsp"><i class="fas fa-user-graduate"></i> Students</a>
      <a href="course.jsp"><i class="fas fa-book"></i> Courses</a>
      <a href="module.jsp"><i class="fas fa-layer-group"></i> Modules</a>
      <a href="employee.jsp"><i class="fas fa-user-tie"></i> Employees</a>
      <a href="exam.jsp"><i class="fas fa-file-alt"></i> Exams</a>
      <a href="batch.jsp"><i class="fas fa-calendar-alt"></i> Batches</a>
      <a href="login.jsp" class="logout"><i class="fas fa-sign-out-alt"></i> Logout</a>
    </nav>
  </aside>

  <!-- Main -->
  <main class="main">
    <header class="header">
      <h1>Welcome Back, Admin</h1>
      <div>3RI Technologies</div>
    </header>

    <section class="dashboard">
      <div class="card">
        <div class="icon"><i class=back link></i></div>
        <div class="actions">
          <a href="ViewStudentServlet">View Students</a>
          <a href="student.jsp">Open</a>
        </div>
      </div>
      <div class="card">
        <div class="icon"><i class="fas fa-user-tie"></i></div>
        <div class="actions">
          <a href="ViewEmployeeServlet">View Employees</a>
          <a href="employee.jsp">Open</a>
        </div>
      </div>
      <div class="card">
        <div class="icon"><i class="fas fa-book"></i></div>
        <div class="actions">
         <a href="ViewCourseServlet" class="view-btn">View Courses</a>
          <a href="course.jsp">Open</a>
        </div>
      </div>
      <div class="card">
        <div class="icon"><i class="fas fa-layer-group"></i></div>
        <div class="actions">
           <a href="viewmodule.jsp" class="btn">View Modules</a>
          <a href="module.jsp">Open</a>
        </div>
      </div>
      <div class="card">
        <div class="icon"><i class="fas fa-file-alt"></i></div>
        <div class="actions">
          <a href="ViewExamServlet">View Exams</a>
          <a href="exam.jsp">Open</a>
        </div>
      </div>
      <div class="card">
        <div class="icon"><i class="fas fa-calendar-alt"></i></div>
        <div class="actions">
          <a href="view_batch">View Batchs</a>
          <a href="batch.jsp">Open</a>
        </div>
      </div>
    </section>

   
  </main>
</body>
</html>
