package com.studySnap.models;

import java.sql.Date;

public class StudentModel {
    private int stdID;
    private int userID;   // Foreign Key from Users
    private Date registrationDate;
    private String phoneNo;
    private Date dob;
    private String course;
  
    

    	// Getters and Setters
    public int getStdID() {
        return stdID;
    }
    public void setStdID(int stdID) {
        this.stdID = stdID;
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
    	return phoneNo;
    }
    
    public void setPhoneNo(String phoneNo) {
    	this.phoneNo=phoneNo;
    }
    
    public String getCourse() {
    	return course;
    }
    
    public void setCourse(String course) {
    	this.course=course;
    }

    public java.sql.Date getDob() {
        return dob;
    }
    public void setDob(Date dob) {
        this.dob = dob;
    }   
    
}
