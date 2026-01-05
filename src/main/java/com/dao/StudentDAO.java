package com.dao;

import com.studySnap.models.StudentModel;
import com.studySnap.models.UserModel;
import com.config.DatabaseConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class StudentDAO {

	 DatabaseConnection db =new DatabaseConnection();
	 Connection conn = db.getConnectionDb();

    // Insert Student
	 public int insertStudent(StudentModel student) {
		    String query = "INSERT INTO Students(userID, Registration_Date, phone, dob, course) VALUES (?, ?, ?, ?, ?)";
		    int studentId = -1;

		    try {
		         PreparedStatement pst = conn.prepareStatement(query, Statement.RETURN_GENERATED_KEYS);

		        pst.setInt(1, student.getUserID());
		        pst.setDate(2, student.getRegistrationDate());
		        pst.setString(3, student.getPhoneNo());
		        pst.setDate(4, student.getDob());
		        pst.setString(5, student.getCourse());

		        int row = pst.executeUpdate();

		        if (row > 0) {
		            
		            ResultSet rs = pst.getGeneratedKeys();
		            if (rs.next()) {
		                studentId = rs.getInt(1);
		            }
		        }

		        System.out.println("student register sucessfully.");
		    } catch (Exception e) {
		        e.printStackTrace();
		    }

		    return studentId; // -1 matlab insert fail hua
		}
	 


	     public List<UserModel> getAllStudents(String subject) {
	    	 
	         List<UserModel> studentList = new ArrayList<>();

	         String sql = "SELECT u.fname, u.lname, u.email_ID, u.gender, u.picture_url,  " +
	                      "s.stdId, s.course, s.registration_Date " +
	                      "FROM users u " +
	                      "JOIN students s ON u.userID = s.userID " +
	                      "WHERE u.userType = 'student' and s.course=?";

	         try {
	              PreparedStatement ps = conn.prepareStatement(sql);
	              ps.setString(1, subject);
	              ResultSet rs = ps.executeQuery();

	             while (rs.next()) {
	                 
	                 UserModel user = new UserModel();
	                
	                 user.setFname(rs.getString("fname"));
	                 user.setLname(rs.getString("lname"));
	                 user.setEmailID(rs.getString("email_ID"));
	                 user.setGender(rs.getString("gender"));
	                 user.setPicture(rs.getString("picture_url"));
	               

	                 // StudentModel fill
	                 StudentModel student = new StudentModel();
	                 student.setStdID(rs.getInt("stdId"));
	                 student.setCourse(rs.getString("course"));
	                 student.setRegistrationDate(rs.getDate("registration_Date"));

	                 // Attach
	                 user.setStudent(student);

	                 // Add to list
	                 studentList.add(user);
	             }

	         } catch (Exception e) {
	             e.printStackTrace();
	         }

	         return studentList;
	     }
	 
public List<UserModel> getAllStudents() {
	    	 
	         List<UserModel> studentList = new ArrayList<>();

	         String sql = "SELECT u.fname, u.lname, u.email_ID, u.gender, u.picture_url,  " +
	                      "s.stdId, s.course, s.registration_Date " +
	                      "FROM users u " +
	                      "JOIN students s ON u.userID = s.userID " +
	                      "WHERE u.userType = 'student'";

	         try {
	              PreparedStatement ps = conn.prepareStatement(sql);
	              ResultSet rs = ps.executeQuery();

	             while (rs.next()) {
	                 
	                 UserModel user = new UserModel();
	                
	                 user.setFname(rs.getString("fname"));
	                 user.setLname(rs.getString("lname"));
	                 user.setEmailID(rs.getString("email_ID"));
	                 user.setGender(rs.getString("gender"));
	                 user.setPicture(rs.getString("picture_url"));
	               

	                 // StudentModel fill
	                 StudentModel student = new StudentModel();
	                 student.setStdID(rs.getInt("stdId"));
	                 student.setCourse(rs.getString("course"));
	                 student.setRegistrationDate(rs.getDate("registration_Date"));

	                 // Attach
	                 user.setStudent(student);

	                 // Add to list
	                 studentList.add(user);
	             }

	         } catch (Exception e) {
	             e.printStackTrace();
	         }

	         return studentList;
	     }
	 
}
