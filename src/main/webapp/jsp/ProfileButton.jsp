<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="jakarta.servlet.http.HttpSession" %>

<style>
/* Common container */
.profile-btn-container {
    z-index: 1000;
    position: absolute;
    right: 30px;
}

/* Profile button (after login) → top-right */
.profile-btn-top {
    top: 10px;
}

/* Get Started button (start screen) → bottom-center */
.get-start-bottom {
    top: 75px;       /* top margin */
    right: 30px;     /* right distance */
    bottom: auto;    /* bottom remove */
    transform: none; /* koi center translate nahi */
}
/* Profile image style */
.profile-btn {
    width: 40px;
    height: 40px;
    border-radius: 50%;
    cursor: pointer;
    border: 2px solid #fff;
    object-fit: cover;
    transition: transform 0.2s ease;
}
.profile-btn:hover {
    transform: scale(1.1);
}

/* Account details popup */
.account-details {
    display: none;
    position: absolute;
    top: 50px;
    right: 0;
    background: #fff;
    border: 1px solid #ddd;
    border-radius: 10px;
    box-shadow: 0 4px 10px rgba(0,0,0,0.2);
    width: 350px;
    height: 450px;
    z-index: 2000;
}
.account-details iframe {
    width: 100%;
    height: 100%;
    border: none;
    border-radius: 10px;
}
</style>

<%
    HttpSession ses = request.getSession(false);
    boolean loggedIn = false;
    String userProfile = null;
    String role = null;


    if (ses != null) {
        Object userId = ses.getAttribute("userId");
        
        if (userId != null) {
            loggedIn = true;
            userProfile = (String) ses.getAttribute("profilePic");
            role = (String) ses.getAttribute("userType");
            
            if (userProfile != null || !userProfile.isEmpty()) {
                 userProfile=request.getContextPath()+"/profile_pics/"+userProfile;
            }else{
            	userProfile = request.getContextPath() + "/images/default-avatar.png";
            }
        }
    }
%>

<div class="<%= loggedIn ? "profile-btn-container profile-btn-top" : "profile-btn-container get-start-bottom" %>">
<% if (loggedIn && role!=null) { %>
    <!-- Profile Button -->
    <img src="<%= userProfile %>" alt="Profile"
         class="profile-btn"
         id="profileBtn"
         data-role="<%= role %>">

    <!-- Account Details Popup -->
    <div class="account-details" id="accountDetails">
        <iframe 
            src="<%= request.getContextPath() + ("student".equalsIgnoreCase(role) 
                 ? "/jsp/StudentAccountDetails.jsp" 
                 : "/jsp/TeacherAccountDetails.jsp") %>">
        </iframe>
    </div>
<% } else { %>
    <!-- Get Started Button -->
    <a href="<%= request.getContextPath() %>/jsp/LoginPage.jsp" 
       class="btn btn-lg btn-primary">Get Started</a>
<% } %>
</div>

<script>
document.addEventListener("DOMContentLoaded", () => {
    const profileBtn = document.getElementById("profileBtn");
    const accountDetails = document.getElementById("accountDetails");

    if (profileBtn) {
        profileBtn.addEventListener("click", () => {
            accountDetails.style.display =
                (accountDetails.style.display === "block") ? "none" : "block";
        });

        // Hide when clicked outside
        document.addEventListener("click", (e) => {
            if (!profileBtn.contains(e.target) && !accountDetails.contains(e.target)) {
                accountDetails.style.display = "none";
            }
        });
    }else if(accountDetails) {
        // After logout, hide popup completely
        accountDetails.style.display = "none";
    }
});
</script>
