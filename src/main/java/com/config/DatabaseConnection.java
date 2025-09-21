package com.config;

import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.Properties;

import com.util.DataValidation;

public class DatabaseConnection {

	private Connection conn;
	public Connection getConnectionDb() {
	try {
		
		Properties props = new Properties();
        InputStream input = getClass().getClassLoader().getResourceAsStream("db.properties");
        props.load(input);

        String url = props.getProperty("db.url");
        String username = props.getProperty("db.username");
        String password = props.getProperty("db.password");
        
	Class.forName("com.mysql.cj.jdbc.Driver");
	conn=DriverManager.getConnection(url,username,password);	
	}catch(Exception e) {
		System.out.println(e);
	}
	
	return conn;
	}
}