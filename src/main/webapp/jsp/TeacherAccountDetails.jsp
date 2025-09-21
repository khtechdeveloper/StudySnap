<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="jakarta.servlet.http.HttpSession" %>
<%@ page import="java.util.*" %>
<%
    HttpSession sess = request.getSession(false);
    if (sess == null || sess.getAttribute("userId") == null) {
       // response.sendRedirect("../LoginPage.jsp"); 
       // return;
    }

    int teacherId = (int) sess.getAttribute("userId");
    String firstName = (String) sess.getAttribute("firstName");
    String lastName  = (String) sess.getAttribute("lastName");
    String email     = (String) sess.getAttribute("userEmail");
    String phone     = (String) sess.getAttribute("phone");
    String courseName= (String) sess.getAttribute("subject");

    String profilePic = (sess.getAttribute("profilePic") != null)
        ? request.getContextPath() + "/profile_pics/" + (String) sess.getAttribute("profilePic")
        : request.getContextPath() + "/images/default-avatar.png";
    
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8" />
  <title>Account</title>
  <link rel="stylesheet" href="../css/AccountDetails.css" />
  <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>
</head>
<body>


  <!-- Right-side slim panel -->
  <div class="acc-container">
    <!-- Profile -->
    <section class="acc-card acc-profile">
      <div class="avatar-wrap">
        <img src="<%= profilePic %>" alt="Profile" class="avatar" />
      </div>

      <form class="photo-form" action="../TeacherAccountServlet" method="post" enctype="multipart/form-data">
        <input type="hidden" name="action" value="updatePic" />
        <input id="photoInput" type="file" name="profilePic" accept="image/*" class="hidden" />
        <div class="btn-row">
          <button type="button" id="choosePhotoBtn" class="btn outline">
            <i class="fa-regular fa-image"></i>&nbsp;Choose Photo
          </button>
          <button type="submit" class="btn primary" id="savePhotoBtn" disabled>
            <i class="fa-solid fa-cloud-arrow-up"></i>&nbsp;Update
          </button>
        </div>
        <div id="photoFileName" class="subtle"></div>
      </form>
    </section>

    <!-- Account -->
    <section class="acc-card">
      <div class="acc-title"><i class="fa-regular fa-user"></i>&nbsp;Account</div>

      <!-- First Name -->
      <div class="field">
        <label>First Name</label>
        <div class="view-row" data-field="firstName">
          <span class="value" id="view-firstName"><%= firstName %></span>
          <button type="button" class="link-btn edit-btn" data-edit="firstName">
            <i class="fa-regular fa-pen-to-square"></i>&nbsp;Edit
          </button>
        </div>

        <form class="edit-row hidden" id="edit-firstName" action="../TeacherAccountServlet" method="post">
          <input type="hidden" name="action" value="updateFirstName" />
          <input type="text" name="firstName" value="<%= firstName %>" class="input" />
          <div class="btn-row">
            <button type="submit" class="btn primary sm">Save</button>
            <button type="button" class="btn ghost sm cancel-btn" data-cancel="firstName">Cancel</button>
          </div>
        </form>
      </div>

      <!-- Last Name -->
      <div class="field">
        <label>Last Name</label>
        <div class="view-row" data-field="lastName">
          <span class="value" id="view-lastName"><%= lastName %></span>
          <button type="button" class="link-btn edit-btn" data-edit="lastName">
            <i class="fa-regular fa-pen-to-square"></i>&nbsp;Edit
          </button>
        </div>

        <form class="edit-row hidden" id="edit-lastName" action="../TeacherAccountServlet" method="post">
          <input type="hidden" name="action" value="updateLastName" />
          <input type="text" name="lastName" value="<%= lastName %>" class="input" />
          <div class="btn-row">
            <button type="submit" class="btn primary sm">Save</button>
            <button type="button" class="btn ghost sm cancel-btn" data-cancel="lastName">Cancel</button>
          </div>
        </form>
      </div>
    </section>
    
    <!-- My Courses -->
    <section class="acc-card">
      <div class="acc-title"><i class="fa-solid fa-book"></i>&nbsp;My Courses</div>
      <ul>
        <li><%= courseName %></li>
      </ul>
    </section>
	<section class="acc-card">
      <div class="acc-title"><i class="fa-solid fa-users"></i>&nbsp;Students</div>
      <form action="../ShowTeacherStudentList" method="get">
        
        <button type="submit" class="btn primary sm">View Students</button>
      </form>
      </section>
    

    <!-- Settings -->
    <section class="acc-card">
    
    <div class="field">
  <label>Email</label>
  <div class="inline">
    <input type="email" class="input" value="<%= email %>" readonly />
    <button type="button" class="btn outline sm" id="manageEmailBtn">Manage</button>
  </div>
  <div class="btn-row" id="emailActions" style="display:none;">
    <button type="button" class="btn primary sm" id="changeEmailBtn" >Change Email</button>
    <button type="button" class="btn ghost sm" id="cancelEmailBtn" >Cancel</button>
  </div>
</div>

<div class="field">
  <label>Phone</label>
  <div class="inline">
    <input type="text" class="input" value="<%= phone %>" readonly />
    <button type="button" class="btn outline sm" id="managePhoneBtn" >Manage</button>
  </div>
  <div class="btn-row" id="phoneActions" style="display:none;">
    <button type="button" class="btn primary sm" id="changePhoneBtn">Change Phone</button>
    <button type="button" class="btn ghost sm" id="cancelPhoneBtn" >Cancel</button>
  </div>
</div>

      <form action="../TeacherAccountServlet" method="post" onsubmit="return confirm('Delete your account permanently?');">
        <input type="hidden" name="action" value="deleteAccount" />
        <button class="btn danger w-100" type="submit">
        <i class="fa-regular fa-trash-can"></i>&nbsp;Delete Account</button>
      </form>
    </section>

    <!-- Logout -->
    <section class="acc-card">
      <form action="../TeacherAccountServlet" method="post">
        <button name="action" value="logout" class="btn dark w-100" type="submit">
        <i class="fa-solid fa-right-from-bracket"></i>&nbsp;Logout</button>
      </form>
    </section>
  </div>

  <script src="../js/StudentAccountDetails.js?v=<%= System.currentTimeMillis() %>"></script>

</body>
</html>
