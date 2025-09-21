<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Navbar Example</title>

<!-- Bootstrap CSS -->
<link rel="stylesheet" href="../css/NavBar.css">
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
</style>
</head>
<body>

    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-dark bg-dark px-4">
        <a class="navbar-brand fw-bold" href="#">StudySnap</a>
        <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
            <span class="navbar-toggler-icon"></span>
        </button>
        <div class="collapse navbar-collapse" id="navbarNav">
            <ul class="navbar-nav custom-nav">
                <li class="nav-item"><a class="nav-link" href="<%= request.getContextPath() %>/HomePage.jsp">Home</a></li>
				<li class="nav-item"><a class="nav-link" href="<%= request.getContextPath() %>/jsp/AboutPage.jsp">About</a></li>
				<li class="nav-item"><a class="nav-link" href="<%= request.getContextPath() %>/jsp/ContactPage.jsp">Contact</a></li>

            </ul>
        </div>
    </nav>

<!-- Bootstrap JS (for toggle button in mobile) -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
