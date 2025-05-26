<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Register Page</title>
<link rel="stylesheet" href="RegisterPageCss.css">

<script>
  window.onload = function () {
    const userType = document.getElementById('userType');
    const adminFields = document.getElementById('adminFields');
    const studentFields = document.getElementById('studentFields');
    const teacherFields = document.getElementById('teacherFields');

    userType.addEventListener('change', function () {
      adminFields.style.display = 'none';
      studentFields.style.display = 'none';
      teacherFields.style.display = 'none';

      if (this.value === 'admin') {
        adminFields.style.display = 'block';
      } else if (this.value === 'student') {
        studentFields.style.display = 'block';
      } else if (this.value === 'teacher') {
        teacherFields.style.display = 'block';
      }
    });
  };
</script>

</head>
<body>

<div class="container">
  <form action="MySQLDatabaseConnectivity"  method="post">
    <h2>Create Account</h2>

    <select id="userType" required>
      <option value="">Select user type</option>
      <option value="admin">Admin</option>
      <option value="student">Student</option>
      <option value="teacher">Teacher</option>
    </select>

    <!-- Admin Specific Fields -->
    <div id="adminFields" style="display:none;">
      <input type="text" name="adminCode" placeholder="Admin Code" />
            <input type="email" name="email" placeholder="Email Address" />
      <input type="text" name="username" placeholder="Username" />
      <input type="password" name="password" placeholder="Password" />
      <input type="password" name="confirmPassword" placeholder="Confirm Password" />
      <input type="text" name="fullName" placeholder="Full Name" />
     <select name="gender">
     	<option value="">Select Gender</option>
     	<option value=""> Male</option>
     	<option value=""> Female</option>
     	<option value="">Others</option>  	
     </select>
       <input type="file" name="picture" accept="image/*" />
    </div>

    <!-- Student Specific Fields -->
    <div id="studentFields" style="display:none;">
      <input type="email" name="email" placeholder="Email Address" />
      <input type="text" name="username" placeholder="Username" />
      <input type="password" name="password" placeholder="Password" />
      <input type="password" name="confirmPassword" placeholder="Confirm Password" />
      <input type="text" name="fullName" placeholder="Full Name" />
     <select name="gender">
     	<option value="">Select Gender</option>
     	<option value=""> Male</option>
     	<option value=""> Female</option>
     	<option value="">Others</option>  	
     </select>
      <input type="text" name="course" placeholder="Course" />
      <input type="file" name="picture" accept="image/*" />
    </div>

    <!-- Teacher Specific Fields -->
    <div id="teacherFields" style="display:none;">
      <input type="text" name="teacherId" placeholder="Teacher ID" />
      <input type="date" name="registrationDate" placeholder="Registration Date" />
      <input type="text" name="username" placeholder="Username" />
      <input type="password" name="password" placeholder="Password" />
      <input type="password" name="confirmPassword" placeholder="Confirm Password" />
      <input type="text" name="FullName" placeholder="Full Name" />
      
      <input type="email" name="email" placeholder="Email Address" />
      <select name="gender">
        <option value="">Select Gender</option>
        <option value="male">Male</option>
        <option value="female">Female</option>
        <option value="other">Other</option>
      </select>
      
      <input type="file" name="picture" accept="image/*" />
      <input type="text" name="subject" placeholder="Subject Specialization" />
      <input type="number" name="experience" placeholder="Years of Experience" />
    </div>

    <!-- Common Fields for Admin only -->
    <div id="commonFields" style="display:none;">
      <input type="text" name="fullName" placeholder="Full Name" required />
      <input type="email" name="email" placeholder="Email Address" required />
      <input type="password" name="password" placeholder="Password" required />
      <input type="password" name="confirmPassword" placeholder="Confirm Password" required />
    </div>

    <button type="submit">Register</button>
    <p class="switch-link">Already have an account? <a href="LoginPage.jsp">Login</a></p>
  </form>
</div>

</body>
</html>
