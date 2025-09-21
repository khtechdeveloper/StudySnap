package com.servlets;

import jakarta.servlet.*;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.*;
import java.nio.file.*;
import com.dao.StudentAccountUpdate;

@WebServlet("/TeacherAccountServlet")
@MultipartConfig
public class TeacherAccountServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false); 
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("jsp/LoginPage.jsp?msg=Session expired, please login again");
            return;
        }

        int teacherId = (Integer) session.getAttribute("userId"); 
        String action = request.getParameter("action");
        StudentAccountUpdate dao = new StudentAccountUpdate();

        if ("updatePic".equals(action)) {
            Part filePart = request.getPart("profilePic");
            String fileName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
            String uploadPath = getServletContext().getRealPath("") + "profile_pics";
            File uploadDir = new File(uploadPath);
            if (!uploadDir.exists()) uploadDir.mkdir();

            String filePath = uploadPath + File.separator + fileName;
            filePart.write(filePath);

            dao.updateProfilePic(teacherId, fileName);
            session.setAttribute("profilePic", fileName);

            response.sendRedirect("jsp/TeacherAccountDetails.jsp?msg=Profile Picture Updated!");
        } 
        else if ("updateFirstName".equals(action)) {
            String firstName = request.getParameter("firstName");
           
            dao.updateFirstName(teacherId, firstName);

            session.setAttribute("firstName", firstName);
           
            response.sendRedirect("jsp/TeacherAccountDetails.jsp?msg=Details Updated!");
        } 
        else if("updateLastName".equals(action)) {
        	
        	 String lastName = request.getParameter("lastName");
        	 dao.updateLastName(teacherId, lastName);
        	 
        	 session.setAttribute("lastName", lastName);
        	 
        	 response.sendRedirect("jsp/TeacherAccountDetails.jsp?msg=Details Updated!");
        }
        	
        else if ("deleteAccount".equals(action)) {
            dao.deleteAccount(teacherId);
            session.invalidate();
            response.sendRedirect("jsp/LoginPage.jsp?msg=Account Deleted!");
        }
        
        else if("logout".equals(action)) {
        	if(session!=null) {
        		session.invalidate();
        	}
        	response.sendRedirect("jsp/LoginPage.jsp");
        	return;
        }
    }
}
