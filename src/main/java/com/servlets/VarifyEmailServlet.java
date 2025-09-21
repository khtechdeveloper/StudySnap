package com.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;


@WebServlet("/VarifyEmailServlet")
public class VarifyEmailServlet extends HttpServlet {
		protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
			String userOtp = request.getParameter("otp");

	        HttpSession session = request.getSession();
	        String realOtp = (String) session.getAttribute("otp");

	        if (userOtp.equals(realOtp)) {
	            //response.getWriter().println("✅ OTP Verified Successfully!");
	      
	            response.sendRedirect(request.getContextPath()+ "/jsp/CreateNewPassword.jsp");
	        } else {
	        	request.setAttribute("error", "Invalid OTP, please try again.");
	            request.getRequestDispatcher("jsp/VarifyEmail.jsp").forward(request, response);
	        }
	}

}
