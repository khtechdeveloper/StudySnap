<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Contact Page</title>
    <link rel="stylesheet" href="../css/ContactPage.css">
    
</head>
<body>

	<%@ include file="NavBarPage.jsp" %>
	<%@ include file="ProfileButton.jsp" %>
	
<div class="container">
    <div class="contact-header">
    	<img src="../images/contactPic.png" alt="Contact Picture" class="contact-picture">     
    </div>

        <div class="contact-info">
        <div class="left-info">
            <p><b>Mail:</b> kd@gmail.com</p>
            <p><b>Instagram:</b> kd_01</p>
            <p><b>LinkedIn:</b> Khajamu</p>
        </div>

        <div class="right-profile">
            <img src="../images/kd.jpg" alt="My Profile">
            <h3>Khajamuddin</h3>
            <p>Developer</p>
        </div>
    </div>

    <div class="form-section">
        <form action="ContactServlet" method="post">
            <input type="text" name="fullname" placeholder="Full Name *" required>
            <input type="email" name="email" placeholder="Email *" required>
            <textarea name="message" placeholder="Message *" required></textarea>
            <button type="submit">Submit</button>
        </form>
    </div>
</div>

</body>
</html>
