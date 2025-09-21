<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>StudySnap - Home</title>
    <link rel="stylesheet" href="css/HomePage.css">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
	
</head>
<body>

<jsp:include page="/jsp/NavBarPage.jsp" />
<jsp:include page="/jsp/ProfileButton.jsp" />
    	
    <div class="hero" style="background: linear-gradient(rgba(0,0,0,0.5), rgba(0,0,0,0.5)), 
     	url('<%=request.getContextPath()%>/images/Studysnaplogo.png') center/cover no-repeat;">
	</div>
    <!-- Courses & Students -->
    <section class="container my-5 text-center">
        <div class="row">
            <div class="col-md-6">
                <div class="card shadow p-4">
                    <h3>📖 Courses Offered</h3>
                    <p>Explore a wide range of learning resources.</p>
                </div>
            </div>
            <div class="col-md-6">
                <div class="card shadow p-4">
                    <h3>👩‍🎓 Students Enrolled</h3>
                    <p>Thousands of learners are already connected.</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Objective -->
    <section class="bg-light p-5 text-center">
        <h2 class="fw-bold">Why Choose StudySnap?</h2>
        <p class="mt-3">We provide a platform where students and teachers can share resources, 
        collaborate, and achieve academic excellence together.</p>
    </section>

   <div class="carousel-container">
  <div class="carousel-track">
    <div class="review-card">
      <img src="https://randomuser.me/api/portraits/men/1.jpg" alt="Student 1">
      <h3>Student 1</h3>
      <div class="stars">★★★★★</div>
      <p>Great course! Learned a lot.</p>
    </div>
    <div class="review-card">
      <img src="https://randomuser.me/api/portraits/women/2.jpg" alt="Student 2">
      <h3>Student 2</h3>
      <div class="stars">★★★★★</div>
      <p>Highly recommend this course.</p>
    </div>
    <div class="review-card">
      <img src="https://randomuser.me/api/portraits/men/3.jpg" alt="Student 3">
      <h3>Student 3</h3>
      <div class="stars">★★★★☆</div>
      <p>Very helpful and clear.</p>
    </div>
    <div class="review-card">
      <img src="https://randomuser.me/api/portraits/women/4.jpg" alt="Student 4">
      <h3>Student 4</h3>
      <div class="stars">★★★★★</div>
      <p>Loved the projects and examples.</p>
    </div>
    <div class="review-card">
      <img src="https://randomuser.me/api/portraits/men/5.jpg" alt="Student 5">
      <h3>Student 5</h3>
      <div class="stars">★★★★☆</div>
      <p>Good course but could be faster.</p>
    </div>
    <!-- Duplicate first 2 cards for seamless looping -->
    <div class="review-card">
      <img src="https://randomuser.me/api/portraits/men/1.jpg" alt="Student 1">
      <h3>Student 1</h3>
      <div class="stars">★★★★★</div>
      <p>Great course! Learned a lot.</p>
    </div>
    <div class="review-card">
      <img src="https://randomuser.me/api/portraits/women/2.jpg" alt="Student 2">
      <h3>Student 2</h3>
      <div class="stars">★★★★★</div>
      <p>Highly recommend this course.</p>
    </div>
  </div>
</div>



    <!-- Footer -->
    <footer class="bg-dark text-white text-center p-3">
        <p>&copy; 2025 StudySnap | All Rights Reserved</p>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>


<script>
  const track = document.querySelector('.carousel-track');
  const cards = document.querySelectorAll('.review-card');
  let index = 0;

  // Function to get accurate card width including responsive layout
  function getCardWidth() {
      return cards[0].getBoundingClientRect().width + 20; // 20px margin
  }

  function slideReviews() {
      const cardWidth = getCardWidth();
      index++;
      track.style.transition = 'transform 0.5s ease-in-out';
      track.style.transform = `translateX(-${cardWidth * index}px)`;

      // Reset seamlessly when reaching duplicates
      if(index === cards.length - 3) { // 5 original + 2 duplicates
          setTimeout(() => {
              track.style.transition = 'none';
              index = 0;
              track.style.transform = `translateX(0px)`;
          }, 500); // match transition duration
      }
  }

  // Auto-slide every 1 second
  setInterval(slideReviews, 1000);

  // Adjust on window resize
  window.addEventListener('resize', () => {
      const cardWidth = getCardWidth();
      track.style.transition = 'none';
      track.style.transform = `translateX(-${cardWidth * index}px)`;
  });
</script>
</body>
</html>
