package com.servlets;

import java.io.IOException;
import java.sql.Date;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import com.studySnap.models.UserModel;
import com.util.DataValidation;
import com.studySnap.models.TeacherModel;
import com.dao.UserDAO;
import com.dao.TeacherDAO;

@WebServlet("/TeacherServlet")
public class TeacherServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
       
        try {
            //  Get User data from form
            String fname = request.getParameter("firstName");   
            String lname = request.getParameter("lastName");    
            String email = request.getParameter("email");
            String username = request.getParameter("username");
            String password = request.getParameter("password");
            String gender = request.getParameter("gender");

            String pictureUrl = request.getParameter("picture"); 
            String role = "Teacher"; 
            
            //  Get Teacher-specific data
            Date registrationDate = Date.valueOf(request.getParameter("registrationDate"));
            String phoneNo = request.getParameter("phone");   
            String subSpecialization = request.getParameter("department"); 
            
            String hashPassword=DataValidation.hashPassword(password);

            //  Create UserModel object
            UserModel user = new UserModel();
            user.setFname(fname);
            user.setLname(lname);
            user.setEmailID(email);
            user.setUsername(username);
            user.setPassword(hashPassword);
            user.setGender(gender);
            user.setPicture(pictureUrl);
            user.setRole(role);

            //  Save User in DB
            UserDAO userDAO = new UserDAO();
            int userID = userDAO.insertUser(user); 
           
                //  Create TeacherModel object
                TeacherModel teacher = new TeacherModel();
                teacher.setUserID(userID);
                teacher.setRegistrationDate(registrationDate);
                teacher.setPhoneNo(phoneNo);
                teacher.setSubSpecialization(subSpecialization);

                //  Save Teacher in DB
                TeacherDAO teacherDAO = new TeacherDAO();
                int teacherID = teacherDAO.insertTeacher(teacher);

                if (teacherID > 0) {
                    response.getWriter().println("Teacher registered successfully with ID: " + teacherID);
                    response.sendRedirect(request.getContextPath()+"/jsp/LoginPage.jsp");
                } else {
                    response.getWriter().println("Teacher registration failed!");
                    request.getRequestDispatcher("/jsp/TeacherRegisterPage.jsp");
                }            

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().println("Error: " + e.getMessage());
        }
    }
}

