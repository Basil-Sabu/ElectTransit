package com.dao;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.bean.LoginBean;

public class LoginDAO {
	static Connection con=null;
	static PreparedStatement pst=null;
	static ResultSet rs=null;
	static boolean flag = false;
	
	//-------------------------------START--------------------connection-----------------------	
	
		public static Connection getConnection() throws SQLException {
			Connection conn=null;
			try {
				DBDAO.connect();
				conn=DBDAO.getDbCon();
			}catch(ClassNotFoundException ex) { //this exception is for libraries(external jar)
				ex.printStackTrace();
			} catch(SQLException e) {
				e.printStackTrace();
			}
			return conn;
		}
		
		


	//---------------------------------END-----------------------------------------	
	//---------------------------------START--------------------------------------------
		
		/*
		 * @author: basil
		 * @date: 19-11-2025
		 * @version: 1.0
		 * @purpose:
		 * @see
		 * @return
		 */
		 
		public static LoginBean checkLogin(LoginBean loginBean) throws SQLException  {
			con=getConnection();
			LoginBean loginBeans =null;
			try {
				pst=con.prepareStatement("select login_id,login_username,login_password,login_role "
						+ "from login where login_username=? and login_password=?");
				pst.setString(1, loginBean.getLoginUsername());
				pst.setString(2, loginBean.getLoginPassword());
				rs=pst.executeQuery();
				
				
				while(rs.next()) {
					loginBeans =new LoginBean();
					loginBeans.setLoginId(rs.getInt(1));
					loginBeans.setLoginUsername(rs.getString(2));
					loginBeans.setLoginPassword(rs.getString(3));
					loginBeans.setLoginRole(rs.getString(4));
					
				}
				
				
			} catch(SQLException sql) {
				sql.printStackTrace();
			}
			return loginBeans;
		}
		
		public static int insertLogin(LoginBean loginBean) throws SQLException {
			//static since to avoid creating object------to call class directly
			int generatedId = 0;
			try {

				con = getConnection();

				pst = con.prepareStatement("insert into login(login_username,login_password,login_role) values (?,?,?)",
											PreparedStatement.RETURN_GENERATED_KEYS);
				pst.setString(1, loginBean.getLoginUsername());
				pst.setString(2, loginBean.getLoginPassword());
				pst.setString(3, loginBean.getLoginRole());
				
				int affected=pst.executeUpdate();
				if(affected ==0) {
					return 0;
				}
				rs=pst.getGeneratedKeys();
				if(rs.next()) {
					generatedId=rs.getInt(1);
				}
			} catch (Exception e) {
				e.printStackTrace();
			}
			return generatedId;

			
		}
	//---------------------------------------------------------END----------------------------------------------------------
		public static List<LoginBean> getAllUsers() {
		    List<LoginBean> list = new ArrayList<>();
		   

		    try {
		        con = getConnection();
		        pst = con.prepareStatement("SELECT * FROM login");
		        ResultSet rs = pst.executeQuery();

		        while(rs.next()) {
		            LoginBean bean = new LoginBean();
		            bean.setLoginId(rs.getInt("login_id"));
		            bean.setLoginUsername(rs.getString("login_username"));
		            bean.setLoginPassword(rs.getString("login_password"));
		            bean.setLoginRole(rs.getString("login_role"));
		            list.add(bean);
		        }

		    } catch(Exception e) {
		        e.printStackTrace();
		    }

		    return list;
		}


}
