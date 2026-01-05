<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.studySnap.models.UserModel,com.studySnap.models.TeacherModel" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Teacher Details</title>
<style>
    body {
        font-family: Arial, sans-serif;
        margin: 0;
        background-color: #f5f5f5;
    }
    .content {
    	border-radius: 16px;
        margin-left: 250px; /* space for sidebar */
        padding: 20px;
        display: block
    }
    table {
        width: 100%;
        border-collapse: collapse;
        background: white;
        box-shadow: 0 0 10px rgba(0,0,0,0.1);
        border-radius: 16px;
        z-index:1;
        
    }
    th, td {
    	
        padding: 12px 15px;
        text-align: left;
        border-bottom: 1px solid #ddd;
    }
    th {
        background: #3498db;
        color: white;
    }
    tr:hover {
        background-color: #f1f1f1;
    }
    img {
        width: 60px;
        height: 60px;
        border-radius: 50%;
        object-fit: cover;
    }
            tr:hover {
            background: rgba(52, 152, 219, 0.15);
            transform: scale(1.01);
        }
    
    .actions button {
        padding: 6px 10px;
        margin-right: 5px;
        border: none;
        cursor: pointer;
        border-radius: 5px;
    }
    .edit { background-color: #ffc107; color: white; }
    .delete { background-color: #dc3545; color: white; }
    
    .content header {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
  font-size: 28px;
  font-weight: 700;
  color: #2c3e50;
  text-transform: uppercase;
  letter-spacing: 2px;
  margin: 0 0 18px 0;        /* space below header */
  padding: 8px 0;
  border-bottom: 3px solid #3498db;
  display: flex;
  width: calc(100% - 0px); 
   
   .header-container {
    display: flex;
    justify-content: space-between; /* Right-left me space */
    align-items: right;            /* Vertically center */
    padding: 10px 20px;
    background: #f5f5f5;
}
        }
    .add-btn {
    padding: 8px 16px;
    font-size: 16px;
    font-weight: 600;
    cursor: pointer;
    background-color: #3498db;
    color: white;
    border: none;
    border-radius: 6px;
}
   
</style>
</head>
<body>
    <jsp:include page="sidebar.jsp" />

    
    <div class="content">
<div class="header-container">
    <header>Teacher Details</header>
    <button class="add-btn">+Add Teacher</button>
</div>        <table>
            <thead>
                <tr>
                	<th>ID</th>
                    <th>Profile</th>
                    <th>First Name</th>
                    <th>Last Name</th>
                    <th>Email</th>
                    <th>Gender</th>
                    <th>Course </th>
                    <th>Registration Date</th>                    
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <%
                List<UserModel> teacherList = (List<UserModel>) request.getAttribute("teachersList");
                    if (teacherList != null && !teacherList.isEmpty()) {
                        for (UserModel u : teacherList) {
                        	TeacherModel t= u.getTeacher();
                %>
                <tr>
                	<td> <%= t.getTeacherID() %> </td>
                    <td><img src="<%= request.getContextPath() + "/profile_pics/" + u.getPicture() %>"></td>
                    
                    <td><%= u.getFname() %></td>
                    <td><%= u.getLname() %> </td>
                    <td><%= u.getEmailID() %></td>
                    <td><%= u.getGender() %> </td>
                    <td><%= t.getSubSpecialization() %></td>
                    <td><%= t.getRegistrationDate() %> </td>
                    <td class="actions">
                        <button class="edit" onclick="location.href='EditTeacher?id=<%=t.getUserID()%>'">Edit</button>
                        <button class="delete" onclick="if(confirm('Are you sure?')) location.href='DeleteTeacher?id=<%=t.getUserID()%>';">Delete</button>
                    </td>
                </tr>
                <%
                        }
                    } else {
                %>
                <tr><td colspan="4" style="text-align:center;">No teachers found</td></tr>
                <% } %>
            </tbody>
        </table>
    </div>
</body>
</html>
