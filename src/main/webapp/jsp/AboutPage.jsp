<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>


<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>About Us - StudySnap</title>

    <!-- Google Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
	<link rel="stylesheet" href="../css/AboutPage.css">
    <!-- Bootstrap & FontAwesome -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet">

</head>

<body>

		<%@ include file="NavBarPage.jsp" %>
	<%@ include file="ProfileButton.jsp" %>
	
<!-- ABOUT SECTION -->
<section class="container my-5 about-section">
  <div class="row align-items-center">

    <!-- Image Box -->
    <div class="col-md-6 text-center">
      <div class="about-img-box">
        <img src="../images/studysnap.jpg" class="img-fluid" alt="About Image">
      </div>
    </div>

    <!-- Text Box -->
    <div class="col-md-6">
      <div class="about-text-box">
        <h2 class="fw-bold mb-3">About StudySnap</h2>
        <p>
          StudySnap is a platform designed to help learners and teachers
          collaborate, share resources, and enhance learning experiences.
          Our mission is to make study materials more accessible and build
          a strong, supportive learning community.
        </p>
      </div>
    </div>

  </div>
</section>

<!-- TEAM SECTION -->
<section class="container my-5 text-center profiles-section">
  <h3 class="fw-bold mb-4">Meet Our Team</h3>

  <div class="row g-4">
    <div class="col-md-6">
      <div class="card profile-card shadow">
        <img src="../images/kd.jpg" class="card-img-top" alt="Student">
        <div class="card-body">
          <h5 class="card-title">Khajamuddin </h5>
          <p>Dedicated learner, always curious to explore knowledge.</p>
          <a href="https://github.com/khtechdeveloper" target="_blank">GitHub</a>
          
        </div>
      </div>
    </div>

    <div class="col-md-6">
      <div class="card profile-card shadow">
        <img src="../images/nadim.jpg" class="card-img-top" alt="Teacher">
        <div class="card-body">
          <h5 class="card-title">Nadim Ansari</h5>
          <p>Passionate educator with a vision to guide students.</p>
          <a href="https://github.com/nadimansari" target="_blank">GitHub</a>
        </div>
      </div>
    </div>
  </div>

  <div class="row g-4 mt-3">
    <div class="col-md-6">
      <div class="card profile-card shadow">
        <img src="../images/nafis2.jpg" class="card-img-top" alt="Student">
        <div class="card-body">
          <h5 class="card-title">Md Nafis Ansari</h5>
          <p>Dedicated learner, always curious to explore knowledge.</p>
          <a href="https://github.com/nafisgeek" target="_blank">GitHub</a>
        </div>
      </div>
    </div>

    <div class="col-md-6">
      <div class="card profile-card shadow">
        <img src="../images/bittu.jpg" class="card-img-top" alt="Teacher">
        <div class="card-body">
          <h5 class="card-title">Bittu Kumar Gupta</h5>
          <p>Passionate educator with a vision to guide students.</p>
          <a href="https://github.com/bittukumargupta518" target="_blank">GitHub</a>
        </div>
      </div>
    </div>
  </div>
</section>

<!-- SOCIAL BUTTONS -->
<section class="text-center my-5 social-section">
  <h4 class="fw-bold mb-3">Connect With Us</h4>
  <div class="d-flex justify-content-center gap-4">
    <a href="#" class="btn btn-outline-light"><i class="fab fa-facebook-f"></i></a>
    <a href="#" class="btn btn-outline-light"><i class="fab fa-instagram"></i></a>
    <a href="#" class="btn btn-outline-light"><i class="fab fa-youtube"></i></a>
    <a href="" class="btn btn-outline-light"><i class="fas fa-envelope"></i></a>
  </div>
</section>

<!-- FOOTER -->
<footer class="bg-dark text-white text-center p-3 footer-section">
  <p>&copy; 2025 StudySnap | All Rights Reserved</p>
</footer>

</body>
</html>