<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Email Verification</title>
    <link rel="stylesheet" href="../css/VarifyEmail.css">
</head>
<body>
    <section class="card email-verification">
        <h2>Email Verification</h2>
        <p>We will send a One Time Password (OTP) to your registered email for verification.</p>

        <!-- Send OTP Form -->
        <form id=sendOtpForm action="<%= request.getContextPath() %>/SendOTPServlet" method="post">

            <div class="form-group">
                <label for="email">Email Address</label>
                <input type="email" id="email" name="email" placeholder="Enter your email" required>
            </div>
            <button type="submit" name="sendOtp" class="btn send">Send OTP</button>
        </form>

        <!-- Verify OTP Form -->
        <form id=varifyOtpForm action="<%= request.getContextPath() %>/VarifyEmailServlet" method="post">
            <div class="form-group">
                <label for="otp">Enter OTP</label>
                <input type="text" id="otp" name="otp" class="otp-input" placeholder="Enter OTP" maxlength="6">
            </div>
            <button type="submit" name="verifyOtp" class="btn verify">Verify OTP</button>
        </form>
        
        <% 
    		String error = (String) request.getAttribute("error");
    		if (error != null) {
		%>
    		<p style="color:red;"><%= error %></p>
		<% } %>
    </section>
</body>
</html>
