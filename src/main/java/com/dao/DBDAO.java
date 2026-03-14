package com.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBDAO {
	
	private static Connection dbCon;
	
	private static String dbDriver; //since private no one can access the variable without calling the methods
	private static String dbURL;
	private static String userName;
	private static String password;
	
	
	
	private static void dbInit() {
		try {
			dbDriver="com.mysql.cj.jdbc.Driver";
			dbURL="jdbc:mysql://localhost:3306/election_jsp";
			userName="root";
			password="basil@123";
			
			
		} catch(Exception e) {
			e.printStackTrace();
		}
	}
	
	
	public static void connect() throws ClassNotFoundException ,SQLException {
		dbInit();
		Connection conn=null;  //local variable
		try {
			
			Class.forName(dbDriver);
			conn=DriverManager.getConnection(dbURL,userName,password);
			setDbCon(conn);
			
			
		} catch(ClassNotFoundException e) {
			e.printStackTrace();
		} catch(SQLException ex) {
			ex.printStackTrace();
		}
	}
	
	private static void setDbCon(Connection con) {
		dbCon=con;
	}
	
	public static Connection getDbCon() {
		return dbCon;
	}
	
	
}
