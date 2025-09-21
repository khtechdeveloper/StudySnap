package com.servlets;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;

import java.io.File;
import java.io.IOException;
import java.sql.Date;

import com.dao.StudentDAO;
import com.dao.UserDAO;
import com.studySnap.models.StudentModel;
import com.studySnap.models.UserModel;
import com.util.DataValidation;

@WebServlet("/StudentServlet")
@MultipartConfig  
public class StudentServlet extends HttpServlet {
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String firstName = request.getParameter("firstName");
        String lastName = request.getParameter("lastName");
        String phone = request.getParameter("phone");  
        String gender = request.getParameter("gender");
        String dob = request.getParameter("dob");
        String course = request.getParameter("course");
        Date registrationDate = Date.valueOf(request.getParameter("registrationDate"));

        // Handle profile picture upload
        Part filePart = request.getPart("picture");
        String fileName = filePart.getSubmittedFileName();

        // Path inside webapp (src/main/webapp/profile_pics)
        String uploadPath = getServletContext().getRealPath("/profile_pics");
        File uploadDir = new File(uploadPath);
        if (!uploadDir.exists()) {
            if (!uploadDir.mkdirs()) {
                throw new IOException("Failed to create upload directory!");
            }
        }

        
        // Save file
        String filePath = uploadPath + File.separator + fileName;
        filePart.write(filePath);

        // Store relative URL in DB
        String fileUrl = fileName;

        // Password encryption
        String hashPassword = DataValidation.hashPassword(password);

        //  Create UserModel and set values
        UserModel user = new UserModel();
        user.setFname(firstName);
        user.setLname(lastName);
        user.setEmailID(email);
        user.setUsername(username);
        user.setPassword(hashPassword);
        user.setGender(gender);
        user.setRole("student");
        user.setPicture(fileUrl);

        //  Save user and get generated userID
        UserDAO userDAO = new UserDAO();
        int userID = userDAO.insertUser(user);

        //  Create StudentModel and set values
        StudentModel student = new StudentModel();
        student.setUserID(userID);
        student.setRegistrationDate(registrationDate);
        student.setPhoneNo(phone);   
        student.setDob(Date.valueOf(dob));
        student.setCourse(course);

        //  Save student
        StudentDAO studentDAO = new StudentDAO();
        int studentId = studentDAO.insertStudent(student);

        if (studentId > 0) {
            //response.getWriter().println("Registration successful!");
            response.sendRedirect(request.getContextPath()+"/jsp/LoginPage.jsp");
        } else {
            response.getWriter().println("Already have an account.");
            request.getRequestDispatcher("jsp/StudentRegisterPage.jsp");
        }
    }
}
