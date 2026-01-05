package com.servlets;

import java.io.IOException;
import com.dao.ValidateLogin;
import com.studySnap.models.UserModel;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/LoginServlet")
@MultipartConfig
public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse res) throws ServletException, IOException {
        String email = req.getParameter("email");
        String password = req.getParameter("password");
        
        ValidateLogin login = new ValidateLogin();
        String userType=login.getUserType(email);
        
        
        if (userType == null) {
            res.sendRedirect("jsp/LoginPage.jsp?error=Email not registered");
            return;
        }

        UserModel  user=null;
        if(userType.equals("student")) {
        	 user= login.getStudentByEmailAndPassword(email, password);
        }else if(userType.equals("teacher")){
        	 user=login.getTeacherByEmailAndPassword(email, password);
        }else if(userType.equals("admin")) {
        	user=login.getAdminByEmailAndPassword(email, password);
        }
        
        if (user!=null) {
        	HttpSession session = req.getSession();
            
            session.setAttribute("userId", user.getUserID());
            session.setAttribute("firstName", user.getFname());
            session.setAttribute("lastName", user.getLname());
            session.setAttribute("userEmail", user.getEmailID());
            session.setAttribute("profilePic", user.getPicture());
            session.setAttribute("userType", userType);

            if ("student".equals(userType) && user.getStudent() != null) {
            	 session.setAttribute("phone", user.getStudent().getPhoneNo());
            	 res.sendRedirect(req.getContextPath()+"/HomePage.jsp");
            }
            else if("teacher".equals(userType) && user.getTeacher()!=null) {
            	session.setAttribute("phone", user.getTeacher().getPhoneNo());
            	session.setAttribute("subject", user.getTeacher().getSubSpecialization()); 
            	res.sendRedirect(req.getContextPath()+"/HomePage.jsp");
            	
            }else{
            	res.sendRedirect("jsp/admin/dashboard.jsp");
            	return;
            }
        } else {
            req.setAttribute("errorMessage", "❌ Invalid Email or Password!");
            req.getRequestDispatcher("jsp/LoginPage.jsp").forward(req, res);
        }
    }
}
