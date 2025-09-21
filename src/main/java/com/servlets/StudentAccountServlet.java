package com.servlets;

import jakarta.servlet.*;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.*;
import java.nio.file.*;
import com.dao.StudentAccountUpdate;

@WebServlet("/AccountServlet")
@MultipartConfig
public class StudentAccountServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false); 
        if (session == null || session.getAttribute("userId") == null) {
            response.sendRedirect("jsp/LoginPage.jsp?msg=Session expired, please login again");
            return;
        }

        int studentId = (Integer) session.getAttribute("userId"); 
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

            dao.updateProfilePic(studentId, fileName);
            session.setAttribute("profilePic", fileName);

            response.sendRedirect("jsp/StudentAccountDetails.jsp?msg=Profile Picture Updated!");
        } 
        else if ("updateFirstName".equals(action)) {
            String firstName = request.getParameter("firstName");
           
            dao.updateFirstName(studentId, firstName);

            session.setAttribute("firstName", firstName);
           
            response.sendRedirect("jsp/StudentAccountDetails.jsp?msg=Details Updated!");
        } 
        else if("updateLastName".equals(action)) {
        	
        	 String lastName = request.getParameter("lastName");
        	 dao.updateLastName(studentId, lastName);
        	 
        	 session.setAttribute("lastName", lastName);
        	 
        	 response.sendRedirect("jsp/StudentAccountDetails.jsp?msg=Details Updated!");
        }
        	
        else if ("deleteAccount".equals(action)) {
            dao.deleteAccount(studentId);
            session.invalidate();
            response.sendRedirect(request.getContextPath() + "/jsp/LoginPage.jsp");
        }
        
        else if("logout".equals(action)) {
        	if(session!=null) {
        		session.invalidate();
        	}
        	response.sendRedirect(request.getContextPath() + "/jsp/LoginPage.jsp");
        	return;
        }
    }
}
