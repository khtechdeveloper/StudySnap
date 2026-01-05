<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
  <head>
    <meta charset="UTF-8" />
    <title>Contact Page</title>
    <!-- Icons -->
    <link
      rel="stylesheet"
      href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"
    />

    <!-- External CSS -->
    <style>
    * {
  margin: 0;
  padding: 0;
  box-sizing: border-box;
  font-family: "Poppins", sans-serif;
}


body {
  background: linear-gradient(120deg, #5fa5b1,#50D1D5, #6b3e7c, #52c9d1);
  background-size: 400% 400%;
  animation: gradientMove 40s ease infinite;
}

@keyframes gradientMove {
  0% {
    background-position: 0% 50%;
  }
  50% {
    background-position: 100% 50%;
  }
  100% {
    background-position: 0% 50%;
  }
}

.container {
  width: 90%;
  max-width: 1100px;
  margin: auto;
  padding: 30px 0;
}

/* HEADER IMAGE */
.contact-header {
  display: flex;
  justify-content: center;
  margin-bottom: 20px;
}

.contact-picture {
  width: 100%;
  max-width: 550px;
  border-radius: 25px;
  box-shadow: 0 10px 25px rgba(0, 0, 0, 0.3);
  transition: 0.4s ease;
}

.contact-picture:hover {
  transform: scale(1.04);
}

/* MAIN WRAPPER (PROFILE LEFT — FORM RIGHT) */
.contact-main {
  display: flex;
  justify-content: center;
  align-items: flex-start;
  gap: 120px;
  flex-wrap: wrap;
  margin-top: 50px;
}

/* LEFT PROFILE CARD */
.left-info {
  width: 100%;
  max-width: 500px;
  padding: 35px 28px;
  background: rgba(255, 255, 255, 0.15);
  border-radius: 22px;
  backdrop-filter: blur(12px);
  color: #fff;
  text-align: center;
  box-shadow: 0 12px 32px rgba(0, 0, 0, 0.45);
  position: relative;
  animation: fadeUp 1.2s ease;
}

.left-info::before {
  content: "";
  position: absolute;
  inset: 0;
  border-radius: 22px;
  padding: 2px;
  background: linear-gradient(135deg, #6ee2eb, #85e0bd, #90ced6);
  -webkit-mask: linear-gradient(#fff 0 0) content-box,
    linear-gradient(#fff 0 0);
  -webkit-mask-composite: xor;
}

/* PROFILE IMAGE */
.profile-img {
  width: 180px;
  height: 180px;
  border-radius: 50%;
  object-fit: cover;
  border: 4px solid rgba(255, 255, 255, 0.5);
  box-shadow: 0 15px 35px rgba(0, 0, 0, 0.55);
  margin-bottom: 15px;
  transition: 0.4s ease;
}

.profile-img:hover {
  transform: scale(1.1) rotate(1deg);
}

/* NAME */
.left-info h3 {
  font-size: 28px;
  font-weight: 700;
  margin-bottom: 5px;
  opacity: 0;
  animation: fadeInName 1.4s ease forwards;
}

@keyframes fadeInName {
  from {
    opacity: 0;
    transform: translateY(10px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

/* ROLE */
.role {
  font-size: 18px;
  margin-bottom: 22px;
  color: #ffeac2;
  opacity: 0.9;
}

/* CONTACT DETAILS */
.left-info p {
  margin-bottom: 18px;
  font-size: 22px;
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 15px;
}

.left-info p i {
  font-size: 22px;
  color: #ffe083;
}

/* FORM RIGHT SIDE */
.form-section {
  flex: 1;
  min-width: 320px;
  animation: fadeUp 1.6s ease;
  width: 500px;
  height: 500px;
}

form {
  background: rgba(255, 255, 255, 0.25);
  padding: 25px;
  border-radius: 20px;
  backdrop-filter: blur(5px);
  box-shadow: 0 10px 25px rgba(0, 0, 0, 0.3);
  width: 570px;
  height: 480px;
}

form input,
form textarea {
  width: 100%;
  margin-bottom: 15px;
  padding: 22px 18px;
  border: none;
  border-radius: 12px;
  outline: none;
  font-size: 18px;
}

form textarea {
  height: 120px;
  resize: none;
}

form button {
  width: 100%;
  padding: 20px;
  border: none;
  border-radius: 50px;
  background: #000;
  color: #fff;
  font-size: 18px;
  cursor: pointer;
  transition: 0.3s ease;
}

form button:hover {
  background: #fff;
  color: #000;
}

/* ANIMATIONS */
@keyframes fadeUp {
  from {
    opacity: 0;
    transform: translateY(25px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}
    </style>
  </head>

  <body>
  		
  			<%@ include file="NavBarPage.jsp" %>
			<%@ include file="ProfileButton.jsp" %>
  
    <div class="container">
      <!-- Top Image -->
      <div class="contact-header">
        <img src="../images/contact.jpg" class="contact-picture" alt="Contact" />
      </div>

      <!-- LEFT PROFILE + RIGHT FORM -->
      <div class="contact-main">
        <!-- LEFT PROFILE CARD -->
        <div class="left-info">
          <img src="../images/kd.jpg" class="profile-img" alt="Profile" />
          <h3>Khajamuddin</h3>
          <p class="role">Developer</p>

          <p><i class="fa-solid fa-envelope"></i> <b>Mail:</b> kd@gmail.com</p>
          <p><i class="fa-brands fa-instagram"></i> <b>Instagram:</b> kd_01</p>
          <p><i class="fa-brands fa-linkedin"></i> <b>LinkedIn:</b> Khajamu</p>
        </div>

        <!-- RIGHT FORM -->
        <div class="form-section">
          <form action="ContactServlet" method="post">
            <input
              type="text"
              name="fullname"
              placeholder="Full Name *"
              required
            />
            <input type="email" name="email" placeholder="Email *" required />
            <textarea
              name="message"
              placeholder="Message *"
              required
            ></textarea>
            <button type="submit">Submit</button>
          </form>
        </div>
      </div>
    </div>
  </body>
</html>