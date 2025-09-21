package com.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

import com.util.EmailUtility;


@WebServlet("/SendOTPServlet")
public class SendOTPServlet extends HttpServlet {
       
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	
		String email = request.getParameter("email");

        // OTP generate
        String otp = EmailUtility.generateOTP();
        
        EmailUtility.sendEmail(email, otp);
        System.out.println("otp is:"+otp);
        // OTP session me save
        HttpSession session = request.getSession();
        session.setAttribute("otp", otp);
        session.setAttribute("newEmail", email);

        // OTP enter karne ke page pe bhejo
        response.sendRedirect(request.getContextPath()+"/jsp/VarifyEmail.jsp");

	}

}
