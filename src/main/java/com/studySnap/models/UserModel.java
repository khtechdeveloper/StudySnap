package com.studySnap.models;

public class UserModel {
    private int userID;
    private String fname;
    private String lname;
    private String emailID;
    private String username;
    private String password;
    private String gender;
    private String picture;   
    private String role;      // Admin, Student, Teacher
    private StudentModel student;
    private TeacherModel teacher;

    // Getters and Setters
    public int getUserID() {
        return userID;
    }
    public void setUserID(int userID) {
        this.userID = userID;
    }

    public String getFname() {
        return fname;
    }
    public void setFname(String fname) {
        this.fname = fname;
    }

    public String getLname() {
        return lname;
    }
    public void setLname(String lname) {
        this.lname = lname;
    }

    public String getEmailID() {
        return emailID;
    }
    public void setEmailID(String emailID) {
        this.emailID = emailID;
    }

    public String getUsername() {
        return username;
    }
    public void setUsername(String username) {
        this.username = username;
    }

    public String getPassword() {
        return password;
    }
    public void setPassword(String password) {
        this.password = password;
    }

    public String getGender() 
    {
        return gender;
    }
    public void setGender(String gender) {
        this.gender = gender;
    }

    public String getPicture() {
        return picture;
    }
    public void setPicture(String picture) {
        this.picture = picture;
    }

    public String getRole() {
        return role;
    }
    public void setRole(String role) {
        this.role = role;
    }
    
    public StudentModel getStudent() {
    	return student;
    }
	public void setStudent(StudentModel student) {
		this.student=student;
	}
	
	public TeacherModel getTeacher() {
    	return teacher;
    }
	public void setTeacher(TeacherModel teacher) {
		this.teacher=teacher;
	}

}
