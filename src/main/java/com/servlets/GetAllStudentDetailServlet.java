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

@WebServlet("/StudentDetails")
public class GetAllStudentDetailServlet extends HttpServlet {
	
		protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
			StudentDAO dao = new StudentDAO();
	        List<UserModel> students = dao.getAllStudents();
	        // Store list in request scope
	        request.setAttribute("studentList", students);			
			request.getRequestDispatcher("/jsp/admin/StudentDetails.jsp").forward(request, response);
	}

}
