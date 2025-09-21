package com.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

import com.dao.StudentAccountUpdate;
import com.util.DataValidation;

@WebServlet("/CreateNewPassword")
public class CreateNewPassword extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

    	
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userId") == null) {
        	
            response.sendRedirect("jsp/LoginPage.jsp");
            return;
        }

        int userID= (int) session.getAttribute("userId");
        String oldEmail = (String) session.getAttribute("userEmail");
        String newEmail = request.getParameter("email");
        String password = request.getParameter("password");
        String confirmPass = request.getParameter("confirmPassword");

        // Password validation
        if (!password.equals(confirmPass)) {
            request.setAttribute("error", "Passwords do not match!");
            request.getRequestDispatcher("jsp/CreateNewPassword.jsp").forward(request, response);
            return;
        }
      
        String hashPassword=DataValidation.hashPassword(password);

        StudentAccountUpdate update = new StudentAccountUpdate();

        try {
            boolean emailUpdated = true;

            // Update email only if changed
            if (!oldEmail.equals(newEmail)) {
                emailUpdated = update.updateEmail(userID, newEmail);
               
                if (emailUpdated) {
                    session.setAttribute("newEmail", newEmail); // update session
              
                }
            }

            // Update password using the current email in DB (newEmail if updated)
            boolean passwordUpdated = update.updatePassword(newEmail, hashPassword);

            // Check if both updates were successful
            if (passwordUpdated && emailUpdated) {
            
                request.setAttribute("success", "Credentials updated successfully!");
                response.sendRedirect(request.getContextPath()+"/jsp/LoginPage.jsp");
            } else {
            	
            
                session.setAttribute("error", "Error updating credentials. Please try again.");
       
                request.getRequestDispatcher("jsp/CreateNewPassword.jsp").forward(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Server error! Try again later.");
            request.getRequestDispatcher("jsp/CreateNewPassword.jsp").forward(request, response);
        }
    }
}
