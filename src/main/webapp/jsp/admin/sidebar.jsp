<!DOCTYPE html>
<html>
<head>
  <title>Sidebar | StudySnap</title>
  <link rel="stylesheet" href="<%= request.getContextPath() %>/css/AdminDashboard.css">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
  <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
</head>
<body>

<div class="sidebar">
  <div class="sidebar-header">
    <h3>StudySnap</h3>
  </div>
  <ul class="nav flex-column">
    <li><a href="dashboard.jsp"><i class="bi bi-speedometer2"></i> Dashboard</a></li>
    <li><a href="<%= request.getContextPath() %>/TeacherDetails"><i class="bi bi-person-lines-fill"></i> Teachers</a></li>
    <li><a href="<%= request.getContextPath() %>/StudentDetails"><i class="bi bi-people"></i> Students</a></li>
    <li><a href="#"><i class="bi bi-book"></i> Courses</a></li>
    <li><a href="../LoginPage.jsp"><i class="bi bi-box-arrow-right"></i> Logout</a></li>
  </ul>
</div>

</body>
</html>
