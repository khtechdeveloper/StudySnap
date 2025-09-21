<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Responsive Registration Form</title>
<link rel="stylesheet" href="../css/StudentRegister.css" />

</head>
<body>

<div class="signup-container">
    <h2>Student Registration Form</h2>
	<form action="<%= request.getContextPath() %>/StudentServlet" method="post" enctype="multipart/form-data" onsubmit="return formValidation();">
        <div class="form-group">
            <label>Username</label>
            <input type="text" name="username"  required>
        </div>

        <div class="form-group">
            <label>Email</label>
            <input type="email" name="email" id="email" required>
        </div>
        <p id="emailError"></p>

        <div class="form-group">
            <label>Password</label>
            <input type="password" name="password" id="password" required>
        </div>

        <div class="form-group">
            <label>Confirm Password</label>
            <input type="password" name="confirmPassword" id="confirmPassword" required>
        </div>
            <p id="passwordError" class="error"></p>
        

        <div class="form-group">
            <label>First Name</label>
            <input type="text" name="firstName" id="firstName" required>
        </div>
        <p id="firstNameError"></p>

        <div class="form-group">
            <label>Last Name</label>
            <input type="text" name="lastName" id="lastName" required>
        </div>
        <p id="lastNameError"></p>
        
        <div class="form-group">
    		<label>Phone Number</label>
    		<input type="tel" name="phone" id="phone" maxlength="10" placeholder="+91 Enter 10-digit number" required>
		</div>
		<p id="phoneError"></p>
				     
        <div class="form-group">
    		<label>Gender</label>
    		<select name="gender" required>
        	<option value="">--Select Gender--</option>
        	<option value="Male">Male</option>
        	<option value="Female">Female</option>
        	<option value="Other">Other</option>
    		</select>
		</div>

		<div class="form-group">
    		<label>Date of Birth</label>
    		<input type="date" name="dob" required>
		</div>
		
        <div class="form-group">
    		<label> Course</label>
   			<select name="course" required>
        	<option value="">--Select Course--</option>
        	<option value="Java">Java</option>
        	<option value="Python">Python</option>
        	<option value="Web Developer">Web Development</option>
        	<option value="MERN"> MERN </option>
        	<option value="Others"> Others</option>
    		</select>
		</div>
        		

        <div class="form-group">
            <label>Registration Date</label>
            <input type="date" name="registrationDate" required>
        </div>

        <div class="form-group">
            <label>Profile Picture</label>
            <input type="file" name="picture" accept="image/*">
        </div>

        <button type="submit" class="btn-submit">Register</button>
    </form>
</div>
		<script src="../js/registerFormValidation.js"></script>
</body>
</html>