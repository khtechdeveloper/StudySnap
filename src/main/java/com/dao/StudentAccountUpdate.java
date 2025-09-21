package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import com.config.DatabaseConnection;

public class StudentAccountUpdate {
	
	DatabaseConnection db=new DatabaseConnection();
	Connection conn = db.getConnectionDb();

	public boolean updateFirstName(int id, String firstName) {
	    try  {
	        String sql = "UPDATE users SET fname=? WHERE userID=?";
	        PreparedStatement pst = conn.prepareStatement(sql);
	        pst.setString(1, firstName);
	        pst.setInt(2, id);
	        return pst.executeUpdate() > 0;
	    } catch (Exception e) { e.printStackTrace(); }
	    return false;
	}
	
	public boolean updateLastName(int id, String lastName) {
	    try  {
	        String sql = "UPDATE users SET lname=? WHERE userID=?";
	        PreparedStatement pst = conn.prepareStatement(sql);
	        pst.setString(1, lastName);
	        pst.setInt(2, id);
	        return pst.executeUpdate() > 0;
	    } catch (Exception e) { e.printStackTrace(); }
	    return false;
	}


	public boolean deleteAccount(int id) {
	    try  {
	   
	        conn.setAutoCommit(false);

	        String sql1 = "DELETE FROM students WHERE userID=?";
	        PreparedStatement pst1 = conn.prepareStatement(sql1);
	        pst1.setInt(1, id);
	        pst1.executeUpdate();

	        String sql2 = "DELETE FROM users WHERE userID=?";
	        PreparedStatement pst2 = conn.prepareStatement(sql2);
	        pst2.setInt(1, id);
	        int rows = pst2.executeUpdate();

	        conn.commit();
	        return rows > 0;
	    } catch (Exception e) {
	        e.printStackTrace();
	        return false;
	    }
	}
	
	public boolean updateProfilePic(int studentId, String filePath) {
        String sql = "UPDATE users SET picture_url=? WHERE userID=?";
        try {
        	
        	PreparedStatement pst = conn.prepareStatement(sql);
            pst.setString(1, filePath);
            pst.setInt(2, studentId);
            return pst.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }

    public String getProfilePic(int studentId) {
        String sql = "SELECT picture_url FROM users WHERE userID=?";
        try {
        	
        	PreparedStatement pst = conn.prepareStatement(sql);
            pst.setInt(1, studentId);
            ResultSet rs = pst.executeQuery();
            if (rs.next()) {
                return rs.getString("picture_url");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null; 
    }
    
    public boolean updatePassword(String email, String newPassword) {
        String sql = "UPDATE users SET password=? WHERE email_id=?";
        try {
        	PreparedStatement pst = conn.prepareStatement(sql);
            pst.setString(1, newPassword);
            pst.setString(2, email);
            System.out.println("password updated.");
            int rows = pst.executeUpdate();
            return rows > 0; // true if update successful
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

    // Update email
    public boolean updateEmail(int userID, String newEmail) {
    	
        String sql = "UPDATE users SET email_id=? WHERE userID=?";
        try {
        	PreparedStatement pst = conn.prepareStatement(sql);
            pst.setString(1, newEmail);
            pst.setInt(2, userID);

            System.out.println("emai updated.");
            int rows = pst.executeUpdate();
            return rows > 0; // true if update successful
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }

}
