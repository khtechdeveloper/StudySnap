<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link rel="stylesheet" href="LoginPageCss.css">
</head>
<body>
	<div class="login-container">
    <h2>Login</h2>
    <form action="MySQLDatabaseConnectivity" method="post">
      <input type="text" name="username" placeholder="Username or Email" required />
      <input type="password" name="password" placeholder="Password" required />
      <button type="submit" class="login-btn">Login</button>
      <p class="switch-link">Already have an account? <a href="RegisterPage.jsp">Register</a></p>
      
       <a href="#" class="forgot-link">Forgot Password?</a>
    </form>
  </div>
	
</body>
</html>