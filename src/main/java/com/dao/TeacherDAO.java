
package com.dao;

import com.config.DatabaseConnection;
import com.studySnap.models.TeacherModel;
import com.studySnap.models.UserModel;
import com.config.DatabaseConnection;
import java.sql.*;
import java.util.List;

public class TeacherDAO {

	 DatabaseConnection db =new DatabaseConnection();

	// Insert Teacher and return generated teacherID
	 public int insertTeacher(TeacherModel teacher) {
	     String sql = "INSERT INTO Teachers(userID, Registration_Date, phone, sub_specialization) VALUES (?, ?, ?, ?)";
	     int teacherID = -1;

	     try (Connection conn = db.getConnectionDb();
	          PreparedStatement pst = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

	         pst.setInt(1, teacher.getUserID());
	         pst.setDate(2, teacher.getRegistrationDate());
	         pst.setString(3, teacher.getPhoneNo());
	         pst.setString(4, teacher.getSubSpecialization());

	         int row = pst.executeUpdate();

	         if (row > 0) {
	             try (ResultSet rs = pst.getGeneratedKeys()) {
	                 if (rs.next()) {
	                     teacherID = rs.getInt(1); 
	 	                 }
	             }
	         }

	     } catch (Exception e) {
	         e.printStackTrace();
	     }

	     return teacherID; 
	 }

    // Get Teacher by userID
    public TeacherModel getTeacher(int userID) {
        String sql = "SELECT * FROM Teachers WHERE userID=?";
        try (Connection conn = db.getConnectionDb();
             PreparedStatement pst = conn.prepareStatement(sql)) {

            pst.setInt(1, userID);
            ResultSet rs = pst.executeQuery();

            if (rs.next()) {
                TeacherModel teacher = new TeacherModel();
                teacher.setTeacherID(rs.getInt("teacherID"));
                teacher.setUserID(rs.getInt("userID"));
                teacher.setPhoneNo(rs.getString("phone"));
                teacher.setRegistrationDate(rs.getDate("Registration_Date"));
                teacher.setSubSpecialization(rs.getString("sub_specialization"));
                return teacher;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return null;
    }

	}
