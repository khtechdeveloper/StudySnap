package com.dao;

import java.sql.*;
import com.util.DataValidation;
import com.config.DatabaseConnection;
import com.studySnap.models.StudentModel;
import com.studySnap.models.TeacherModel;
import com.studySnap.models.UserModel;

public class ValidateLogin {
    
    DatabaseConnection db =new DatabaseConnection();
    Connection conn=db.getConnectionDb();

    
    public String getUserType(String email) {
        String userType = null;
        try {
            String sql = "SELECT userType FROM users WHERE email_id=?";
            PreparedStatement ps = conn.prepareStatement(sql);
            ps.setString(1, email);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                userType = rs.getString("userType");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return userType;
    }

    public UserModel getStudentByEmailAndPassword(String email, String password) {
        UserModel user = null;
        try {
            String sql = "SELECT u.userId, u.fname, u.lname, u.email_id, u.picture_url, u.password, s.phone " +
                         "FROM users u " +
                         "JOIN students s ON u.userID = s.userID " +
                         "WHERE u.email_id = ?";

            PreparedStatement pst = conn.prepareStatement(sql);
            pst.setString(1, email);
            ResultSet rs = pst.executeQuery();

            if (rs.next()) {
                String storedHash = rs.getString("password");

                if (DataValidation.checkPassword(password, storedHash)) {
                 
                    user = new UserModel();
                    user.setUserID(rs.getInt("userId"));
                    user.setFname(rs.getString("fname"));
                    user.setLname(rs.getString("lname"));
                    user.setEmailID(rs.getString("email_id"));
                    user.setPicture(rs.getString("picture_url"));

                    StudentModel student = new StudentModel();
                    student.setPhoneNo(rs.getString("phone"));
                    user.setStudent(student);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return user;  
    }
    
    public UserModel getTeacherByEmailAndPassword(String email, String password) {
        UserModel user = null;
        try {
            String sql = "SELECT u.userId, u.fname, u.lname, u.email_id, u.picture_url, u.password, t.phone, t.sub_specialization " +
                         "FROM users u " +
                         "JOIN teachers t ON u.userID = t.userID " +
                         "WHERE u.email_id = ?";

            PreparedStatement pst = conn.prepareStatement(sql);
            pst.setString(1, email);
            ResultSet rs = pst.executeQuery();

            if (rs.next()) {
                String storedHash = rs.getString("password");

                if (DataValidation.checkPassword(password, storedHash)) {
                
                    user = new UserModel();
                    user.setUserID(rs.getInt("userId"));
                    user.setFname(rs.getString("fname"));
                    user.setLname(rs.getString("lname"));
                    user.setEmailID(rs.getString("email_id"));
                    user.setPicture(rs.getString("picture_url"));

                    TeacherModel teacher = new TeacherModel();
                    teacher.setPhoneNo(rs.getString("phone"));
                    teacher.setSubSpecialization(rs.getString("sub_specialization"));
                    user.setTeacher(teacher);
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return user; 
    }
    
    public UserModel getAdminByEmailAndPassword(String email, String password) {
    	UserModel user=null;
    	try {
    		String sql="select * from users where email_id=?";
    		PreparedStatement ps=conn.prepareStatement(sql);
    		ps.setString(1,email);
    		ResultSet rs=ps.executeQuery();
    		
    		if(rs.next()) {
    			String storedHash = rs.getString("password");

                if (DataValidation.checkPassword(password, storedHash)) {
                 System.out.println("password varify..");
                    user = new UserModel();
                    user.setUserID(rs.getInt("userId"));
                    user.setFname(rs.getString("fname"));
                    user.setLname(rs.getString("lname"));
                    user.setEmailID(rs.getString("email_id"));
                    user.setPicture(rs.getString("picture_url"));
                }
    		}
    	}catch(Exception e) {
    		System.out.println(e);
    	}
    	return user;
    }

}

