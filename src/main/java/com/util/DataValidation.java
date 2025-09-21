package com.util;
import org.mindrot.jbcrypt.BCrypt;


public class DataValidation {

	public static boolean isPasswordValid(String pass1, String pass2) {
		boolean isValid=false;
		if(pass1.equals(pass2) && pass1.length()>=8) {
			isValid=true;
		}
		return isValid;
	}
	
	public static boolean isNameValid(String name) {
		if(name==null)
			return false;
		for(int i=0;i<name.length();i++) {
			char c=name.charAt(i);
		if(!(c>='A' && c<='Z' || c>='a' && c<='z' || c==' ')){
			 return false;
			}
		}
		return true;
	}
	

	public static String hashPassword(String plainPassword) {
		return BCrypt.hashpw(plainPassword, BCrypt.gensalt(8));
	}
	
	public static boolean checkPassword(String plainPassword, String hashPassword) {
		return BCrypt.checkpw(plainPassword, hashPassword);
	}
	
	
}
