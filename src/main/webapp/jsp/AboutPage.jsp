<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>About Us - StudySnap</title>
    <link rel="stylesheet" href="css/style.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">
</head>
<body>

	<%@ include file="NavBarPage.jsp" %>
	<%@ include file="ProfileButton.jsp" %>
	
    <!-- About Section -->
    <section class="container my-5 d-flex align-items-center">
        <div class="row">
            <div class="col-md-6">
                <img src="../images/studySnap.jpg" class="img-fluid rounded shadow" alt="About Image">
            </div>
            <div class="col-md-6 d-flex align-items-center">
                <div>
                    <h2 class="fw-bold">About StudySnap</h2>
                    <p class="mt-3">StudySnap is a platform designed to help students and teachers collaborate, 
                    share resources, and enhance learning experiences. Our goal is to make study materials more 
                    accessible and create a community-driven learning environment.</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Profiles Section -->
    <section class="container my-5 text-center">
        <h3 class="fw-bold mb-4">Meet Our Team</h3>
        <div class="row">
            <div class="col-md-6">
                <div class="card shadow profile-card">
                    <img src="../images/kd.jpg" class="profile-img card-img-top" alt="Student">
                    <div class="card-body">
                        <h5 class="card-title">Student Name</h5>
                        <p>Dedicated learner, always curious to explore knowledge.</p>
                    </div>
                </div>
            </div>
            <div class="col-md-6">
                <div class="card shadow profile-card">
                    <img src="../images/kdAiPic.jpg" class="profile-img card-img-top" alt="Teacher">
                    <div class="card-body">
                        <h5 class="card-title">Teacher Name</h5>
                        <p>Passionate educator with a vision to guide students.</p>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Social Buttons -->
    <section class="text-center my-5">
        <h4 class="fw-bold mb-3">Connect With Us</h4>
        <div class="d-flex justify-content-center gap-4">
            <a href="#" class="btn btn-outline-primary btn-lg"><i class="fab fa-facebook-f"></i></a>
            <a href="#" class="btn btn-outline-danger btn-lg"><i class="fab fa-instagram"></i></a>
            <a href="#" class="btn btn-outline-danger btn-lg"><i class="fab fa-youtube"></i></a>
            <a href="#" class="btn btn-outline-dark btn-lg"><i class="fas fa-envelope"></i></a>
        </div>
    </section>

    <!-- Footer -->
    <footer class="bg-dark text-white text-center p-3">
        <p>&copy; 2025 StudySnap | All Rights Reserved</p>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
