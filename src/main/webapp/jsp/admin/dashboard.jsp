<%@ page import="jakarta.servlet.http.HttpSession" %>
<%
  if (session == null || session.getAttribute("firstName") == null) {
    response.sendRedirect("../LoginPage.jsp");
  }  
%>

<!DOCTYPE html>
<html>
<head>
  <title>Admin Dashboard | StudySnap</title>
</head>
<body>

  <%@ include file="sidebar.jsp" %>

  <div class="main-content">

    <div class="container-fluid mt-4">
      <h4>Welcome back, <%= session.getAttribute("firstName") %></h4>
      <hr>

      <div class="row">
        <div class="col-md-3">
          <div class="card stat-card">
            <h6>Total Teachers</h6>
            <h3>4</h3>
          </div>
        </div>
        <div class="col-md-3">
          <div class="card stat-card">
            <h6>Total Students</h6>
            <h3>5</h3>
          </div>
        </div>
        <div class="col-md-3">
          <div class="card stat-card">
            <h6>Courses</h6>
            <h3>5</h3>
          </div>
        </div>
      </div>

    </div>
  </div>
</body>
</html>
