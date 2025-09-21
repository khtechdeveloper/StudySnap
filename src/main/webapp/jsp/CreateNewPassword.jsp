<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="jakarta.servlet.http.HttpSession" %>
<%
    // Session se user email le rahe hain
    HttpSession userSession = request.getSession(false);
	String email=null;
    if (userSession != null ) {
        //response.sendRedirect("LoginPage.jsp"); // agar session nahi hai to login page
        //return;
    	email = (String) userSession.getAttribute("newEmail");
    }

    
    String error = (String) request.getAttribute("error"); // error message display ke liye
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Create New Password</title>
    <link rel="stylesheet" href="<%= request.getContextPath() %>/css/CreateNewPassword.css" />       
   
</head>
<body>

	
    <div class="card">
        <h2>Create New Password</h2>

        <% if (error != null) { %>
            <p class="error"><%= error %></p>
        <% } %>

        <form action="../CreateNewPassword" method="post" onsubmit="return isValidPassword();">
            <div class="form-group">
                <label>Email:</label>
                <input type="email" name="email" value="<%= email %>" readonly />
            </div>

            <div class="form-group">
                <label>New Password:</label>
                <input type="password" id="password" name="password" placeholder="Enter new password" required />
            </div>

            <div class="form-group">
                <label>Confirm Password:</label>
                <input type="password" id="confirmPassword" name="confirmPassword" placeholder="Confirm password" required />
            </div>
            <div id="passwordError"></div>
            
            <button type="submit" class="btn verify">Save</button>
        </form>
    </div>
    <script src="../js/formValidation.js"></script>
</body>
</html>
