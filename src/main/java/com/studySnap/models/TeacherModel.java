package com.studySnap.models;

import java.sql.Date;

public class TeacherModel {
    private int teacherID;
    private int userID;   // Foreign Key from Users
    private Date registrationDate;
    private String phone;
    private String subSpecialization;

    // Getters and Setters
    public int getTeacherID() {
        return teacherID;
    }
    public void setTeacherID(int teacherID) {
        this.teacherID = teacherID;
    }

    public int getUserID() {
        return userID;
    }
    public void setUserID(int userID) {
        this.userID = userID;
    }

    public java.sql.Date getRegistrationDate() {
        return registrationDate;
    }
    public void setRegistrationDate(Date registrationDate) {
        this.registrationDate = registrationDate;
    }

    public String getPhoneNo() {
    	return phone;
    }
    
    public void setPhoneNo(String phoneNo) {
    	this.phone=phoneNo;
    }
    
    public String getSubSpecialization() {
    	return subSpecialization;
    }
    
    public void setSubSpecialization(String subSpecialization) {
    	this.subSpecialization=subSpecialization;
    }

}
