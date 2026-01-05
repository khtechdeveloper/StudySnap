package com.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

import com.dao.StudentDAO;
import com.dao.TeacherDAO;
import com.studySnap.models.TeacherModel;
import com.studySnap.models.UserModel;

@WebServlet("/TeacherDetails")
public class GetAllTeacherDetailServlet extends HttpServlet {
	
		protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
			TeacherDAO dao = new TeacherDAO();
	        List<UserModel> teachers = dao.getAllTeachers();
	       
	        // Store list in request scope
	        request.setAttribute("teachersList", teachers);			
			request.getRequestDispatcher("/jsp/admin/TeacherDetails.jsp").forward(request, response);
	}

}
