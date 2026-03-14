package com.dao;



import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.bean.OwnerBean;

public class OwnerDAO {
	static Connection con = null;  // for static the memory is shared memory since we dont create any object
	static PreparedStatement pst = null;
	static ResultSet rs = null;
	static boolean flag = false;

	
//-------------------------------START--------------------connection-----------------------	
	
	public static Connection getDbConnection() throws SQLException {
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
	
	


//---------------------------------END----------database connection-------------------------------	
	//----------------------------------------------------START-----insert details----------------------------------------	
		/*
		 * @author :basil
		 * @date :10/11/25
		 * @version :1.0
		 * @purpose : to insert values into the database
		 */
		
		public static boolean insertOwner(OwnerBean ownerBean) throws SQLException {
			//static since to avoid creating object------to call class directly
			try {

				con = getDbConnection();

				pst = con.prepareStatement("insert into owner_details(login_id,fullname,phone_no,address,aadhar_no) values (?,?,?,?,?)");
				pst.setInt(1, ownerBean.getLoginId());
				pst.setString(2, ownerBean.getFullName());
				pst.setString(3, ownerBean.getPhoneNo());
				pst.setString(4, ownerBean.getAddress());
				pst.setString(5, ownerBean.getAadharNo());
				pst.executeUpdate();
				flag = true;

			} catch (Exception e) {
				e.printStackTrace();
			}

			return flag;
		}
	//---------------------------------------------------------END----------------------------------------------------------

	// to check for javascript messages	
		
		public static boolean checkOwnerDetails(OwnerBean ownerBean) throws SQLException {
			boolean checkFlag = false;
			con = getDbConnection();
			try {
				pst=con.prepareStatement("select * from owner_details where fullname=? and address=? and phone_no=? and aadhar_no=?");
				
				pst.setString(1, ownerBean.getFullName());
				pst.setString(2, ownerBean.getAddress());
				pst.setString(3, ownerBean.getPhoneNo());
				pst.setString(4, ownerBean.getAadharNo());
				
				rs=pst.executeQuery();
				while(rs.next()) {
					checkFlag=true;
					
				}
				
			} catch (Exception e) {
				e.printStackTrace();
			} finally {
				con.close();
			}

			return checkFlag;
		}
//---------------------------------------------------END------------------------------------------------------------------
	//to display in values in the table	
		
		public static List<OwnerBean> listOwners() throws SQLException {
			List<OwnerBean> owner = new ArrayList<>();
			try {

				con = getDbConnection();
				pst = con.prepareStatement("select * from owner_details");
				rs = pst.executeQuery();
				while (rs.next()) {
					OwnerBean ownerBean = new OwnerBean();
					ownerBean.setOwnerId(rs.getInt("owner_id"));
					ownerBean.setFullName(rs.getString("fullname"));
					ownerBean.setPhoneNo(rs.getString("phone_no"));
					ownerBean.setAddress(rs.getString("address"));
					ownerBean.setAadharNo(rs.getString("aadhar_no"));
					
					owner.add(ownerBean);
				}
			} catch (Exception e) {
				e.printStackTrace();
			}
			return owner;
		}
		// -----------------------------------END--------------------------------------------------------------------------

	//to display the values in text box when we click edit	
		
		public static OwnerBean fetchOwnerById(OwnerBean ownerBean) throws SQLException {
			OwnerBean owner = new OwnerBean();

			con = getDbConnection();

			try {
				pst = con.prepareStatement("SELECT * FROM owner_details where owner_id=? ");

				pst.setInt(1, ownerBean.getOwnerId());
				rs = pst.executeQuery();
				while (rs.next()) {

					owner.setOwnerId(rs.getInt("owner_id"));
					owner.setFullName(rs.getString("fullname"));
					owner.setPhoneNo(rs.getString("phone_no"));
					owner.setAddress(rs.getString("address"));
					owner.setAadharNo(rs.getString("aadhar_no"));

				}
			} catch (SQLException e) {
				e.printStackTrace();
			}
			return owner;
		}

// -----------------------------------END----------------------------------------------------------------
		/*
		 * public static int getLastInsertedOwnerId() throws SQLException { int id = 0;
		 * try { con = getDbConnection(); pst =
		 * con.prepareStatement("SELECT MAX(owner_id) AS id FROM owner_details"); rs =
		 * pst.executeQuery(); if (rs.next()) { id = rs.getInt("id"); } } catch
		 * (Exception e) { e.printStackTrace(); } return id; }
		 */
		
//------------------------------------------START---------------update--------------------------------------------------
			public static boolean updateOwner(OwnerBean ownerBean) throws Exception {
			con = getDbConnection();
			flag = false;
			try {
				pst = con.prepareStatement("update owner_details set fullname=?,phone_no=?,address=?,aadhar_no=? where owner_id=?");
				pst.setString(1, ownerBean.getFullName());
				pst.setString(2, ownerBean.getPhoneNo());
				pst.setString(3, ownerBean.getAddress());
				pst.setString(4, ownerBean.getAadharNo());
				pst.setInt(5, ownerBean.getOwnerId());
				pst.executeUpdate();
				flag = true;
			} catch (SQLException sql) {
				sql.printStackTrace();
			}
			return flag;
		}

		// ---------------------------------------end-------------------------------
		// -----------------------------------------------------------------------------
		public static boolean deleteOwner(OwnerBean ownerBean) throws Exception {
			con = getDbConnection();
			flag = false;
			try {
				// pst = con.prepareStatement("delete from category where ca_id =?");

				// pst.setInt(1, categoryBean.getCaId());

				pst = con.prepareStatement("delete from owner_details where owner_id =" + ownerBean.getOwnerId() + "");

				pst.executeUpdate();
				flag = true;
			} catch (SQLException sql) {
				sql.printStackTrace();
			}
			return flag;
		}
		// ---------------------------------------end-------------------------------
		//-------------------------------------------------------START------------------------------------------------------------------
		// to display owner details in vehicle menu as dropdown
		
		public static List<OwnerBean> GiveOwners() throws SQLException {
			List<OwnerBean> owner = new ArrayList<>();
			try {

				con = getDbConnection();
				pst = con.prepareStatement("select owner_id,fullname from owner_details");
				rs = pst.executeQuery();
				while (rs.next()) {
					OwnerBean ownerBean = new OwnerBean();
					ownerBean.setOwnerId(rs.getInt("owner_id"));
					ownerBean.setFullName(rs.getString("fullname"));
					
					
					owner.add(ownerBean);
				}
			} catch (Exception e) {
				e.printStackTrace();
			}
			return owner;
		}	
		
//------------------------------------------------END---------------------------------------------------------
//------------------------------------------------START------------------------------------------------------		 

	// to get the owner id of the corresponding login id
	// to get the owner id of the corresponding  owner who log in
	// this function is used in loginAction.jsp	
		
		public static OwnerBean fetchOwnerByLoginId(int loginId) throws SQLException {
			
			OwnerBean owner =new OwnerBean();
			try {
				
				
				con=getDbConnection();
				pst=con.prepareStatement("select * from owner_details where login_id=?");
				pst.setInt(1, loginId);
				rs = pst.executeQuery();
				while(rs.next()) {
					 owner.setOwnerId(rs.getInt("owner_id"));
				     owner.setFullName(rs.getString("fullname"));
				     owner.setPhoneNo(rs.getString("phone_no"));
				     owner.setAddress(rs.getString("address"));
				     owner.setAadharNo(rs.getString("aadhar_no"));
				}
				
			}catch(Exception e) {
				e.printStackTrace();
			}
			return owner;

		}
	}
