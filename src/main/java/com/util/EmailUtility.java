package com.util;

import java.util.Properties;

import jakarta.mail.Authenticator;
import jakarta.mail.Message;
import jakarta.mail.PasswordAuthentication;
import jakarta.mail.Session;
import jakarta.mail.Transport;
import jakarta.mail.internet.InternetAddress;
import jakarta.mail.internet.MimeMessage;

public class EmailUtility {
	
 public static void sendEmail(String to, String otp) {
     String from = "itsonucomputer@gmail.com";  
     String password = "jwukwfxgfpqtijyq";  // app password in email
     

     Properties props = new Properties();
     props.put("mail.smtp.host", "smtp.gmail.com");
     props.put("mail.smtp.port", "587");
     props.put("mail.smtp.auth", "true");
     props.put("mail.smtp.starttls.enable", "true");

     Session session = Session.getInstance(props, new Authenticator() {
         protected PasswordAuthentication getPasswordAuthentication() {
             return new PasswordAuthentication(from, password);
         }
     });

     try {
         Message msg = new MimeMessage(session);
         msg.setFrom(new InternetAddress(from));
         msg.setRecipients(Message.RecipientType.TO, InternetAddress.parse(to));
         msg.setSubject("Your OTP Code");
         //msg.setText("Your OTP is: " + otp);
         msg.setText("Hello Dear,\n\nYour OTP is: " + otp + 
                 "\n\nThis OTP is valid for 5 minutes. Please do not share it with anyone.\n\nThank you.");

         Transport.send(msg);

         System.out.println("OTP sent successfully!");
     } catch (Exception e) {
         e.printStackTrace();
     }
 }
 
 	//OTPGenerator
  		public static String generateOTP() {
  			int otp = (int)(Math.random() * 900000) + 100000; // 6 digit
  			return String.valueOf(otp);
  		}

	}


