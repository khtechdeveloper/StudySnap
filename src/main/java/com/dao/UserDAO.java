package com.dao;

import com.studySnap.models.UserModel;
import com.config.DatabaseConnection;
import java.sql.*;

public class UserDAO {

	DatabaseConnection db =new DatabaseConnection();
    // Insert User
	public int insertUser(UserModel user) {
	    String sql = "INSERT INTO Users(fname, lname, Email_ID, username, password, Gender, picture_url, userType) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
	    int generatedId = -1; 

	    try (Connection conn = db.getConnectionDb();
	         PreparedStatement pst = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

	        pst.setString(1, user.getFname());
	        pst.setString(2, user.getLname());
	        pst.setString(3, user.getEmailID());
	        pst.setString(4, user.getUsername());
	        pst.setString(5, user.getPassword());
	        pst.setString(6, user.getGender());
	        pst.setString(7, user.getPicture());  
	        pst.setString(8, user.getRole());

	        int row = pst.executeUpdate();
	        if (row > 0) {
	            ResultSet rs = pst.getGeneratedKeys();
	            if (rs.next()) {
	                generatedId = rs.getInt(1); 
	            }
	        }
	      
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return generatedId;
	}

    // Get User by Username & Password (Login)
    public UserModel getUser(String username, String password) {
        String sql = "SELECT * FROM Users WHERE username=? AND password=?";
        try (Connection conn = db.getConnectionDb();
             PreparedStatement pst = conn.prepareStatement(sql)) {

            pst.setString(1, username);
            pst.setString(2, password);

            ResultSet rs = pst.executeQuery();
            if (rs.next()) {
                UserModel user = new UserModel();
                user.setUserID(rs.getInt("userID"));
                user.setFname(rs.getString("fname"));
                user.setLname(rs.getString("lname"));
                user.setEmailID(rs.getString("Email_ID"));
                user.setUsername(rs.getString("username"));
                user.setPassword(rs.getString("password"));
                user.setGender(rs.getString("Gender"));
                user.setPicture(rs.getString("picture"));
                user.setRole(rs.getString("userType"));
                return user;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }
}
