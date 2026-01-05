<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*,com.studySnap.models.UserModel,com.studySnap.models.StudentModel" %>
<%
    // userList servlet se aayi hai (DAO -> UserModel me StudentModel embed hai)
    List<UserModel> studentList = (List<UserModel>) request.getAttribute("studentList");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student List</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 20px;
            background: url('<%=request.getContextPath()%>/images/bg-pattern.png') no-repeat center center fixed;
            background-size: cover;
        }

        .container {
	        background: rgba(255, 255, 255, 0.85);
		    border-radius: 16px;
		    padding: 25px;
		    box-shadow: 0 8px 25px rgba(0,0,0,0.2);
		    max-width: 1100px;
		    display: flex;
		    justify-content: center;
		    align-items: center;
	    	
        }
        
        .main-content header {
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
   
        }
        .main-content {
    margin-left: 250px;  /* Sidebar ka width */
    padding: 20px;
}

        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
        }

        th, td {
            padding: 12px 15px;
            text-align: left;
        }

        th {
            background: #3498db;
            color: #fff;
            font-weight: 600;
            text-transform: uppercase;
        }

        tr {
            background: rgba(255, 255, 255, 0.6);
            transition: all 0.3s ease;
        }

        tr:hover {
            background: rgba(52, 152, 219, 0.15);
            transform: scale(1.01);
        }

        .avatar {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            object-fit: cover;
            border: 2px solid #3498db;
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

        .gender {
            font-weight: 500;
            padding: 4px 10px;
            border-radius: 8px;
        }
        .male { color: #2980b9; background: rgba(41,128,185,0.1); }
        .female { color: #e74c3c; background: rgba(231,76,60,0.1); }
    </style>
</head>
<body>
	
	<jsp:include page="sidebar.jsp" />
	
<div class="main-content">
	<header>Student Details</header>
    <div class="container">
        
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Profile</th>
                    <th>First Name</th>
                    <th>Last Name</th>
                    <th>Email</th>
                    <th>Course</th>
                    <th>Registration Date</th>
                    <th>Gender</th>
                    <th>Actions</th>
                    
                </tr>
            </thead>
            <tbody>
                <%
                    if (studentList != null && !studentList.isEmpty()) {
                        for (UserModel u : studentList) {
                            StudentModel s = u.getStudent(); // embedded StudentModel
                            
                            
                %>
                <tr>
                    <td><%= s.getStdID() %></td>
                    
                    <td><img src="<%= request.getContextPath() + "/profile_pics/" + u.getPicture() %>" class="avatar" alt="Profile"></td>
                    <td><%= u.getFname() %></td>
                    <td><%= u.getLname() %></td>
                    <td><%= u.getEmailID() %></td>
                    <td><%= s.getCourse() %></td>
                    <td><%= s.getRegistrationDate() %></td>
                    <td><%= u.getGender() %></td>
                    <td class="actions">
                        <button class="edit" onclick="location.href='EditTeacher?id=<%=u.getUserID()%>'">Edit</button>
                        <button class="delete" onclick="if(confirm('Are you sure?')) location.href='DeleteTeacher?id=<%=u.getUserID()%>';">Delete</button>
                    </td>
                  </tr>
                <%      }
                    } else {
                %>
                <tr>
                    <td colspan="8">No students found.</td>
                </tr>
                <% } %>
            </tbody>
        </table>
    </div>
    </div>
    <script>
        if (window.self !== window.top) {
        
        window.top.location.href = window.location.href;
    	}
     </script>
    
</body>
</html>
