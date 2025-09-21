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
import com.studySnap.models.UserModel;

@WebServlet("/ShowTeacherStudentList")
public class ShowTeacherStudentList extends HttpServlet {
		protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
			HttpSession session=request.getSession(false);
			String subject=(String)session.getAttribute("subject");
			StudentDAO dao=new StudentDAO();
			List<UserModel> studentList=dao.getAllStudents(subject);
			
			request.setAttribute("studentList", studentList);
			
			request.getRequestDispatcher("/jsp/TeacherStudentList.jsp").forward(request, response);
	}

}
