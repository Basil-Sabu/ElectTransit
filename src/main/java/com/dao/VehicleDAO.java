package com.dao;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.bean.OwnerBean;
import com.bean.VehicleBean;

public class VehicleDAO {
	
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
			
			public static boolean insertVehicle(VehicleBean vehicleBean) throws SQLException {
				//static since to avoid creating object------to call class directly
				try {

					con = getDbConnection();

					pst = con.prepareStatement("insert into vehicle_details(owner_id,vehicle_no,vehicle_name,vehicle_type) values (?,?,?,?)");
					pst.setInt(1, vehicleBean.getOwnerId());
					pst.setString(2, vehicleBean.getVehicleNo());
					pst.setString(3, vehicleBean.getVehicleName());
					pst.setString(4, vehicleBean.getVehicleType());
					
					pst.executeUpdate();
					flag = true;

				} catch (Exception e) {
					e.printStackTrace();
				}

				return flag;
			}

//-------------------------------------------------------START-----------------------------------------------------------
			/*
			 * @author :basil
			 * @date :10/11/25
			 * @version :1.0
			 * @purpose : to check the conditions using javascript
			 */
			
			
			public static boolean checkVehicleDetails(VehicleBean vehicleBean) throws SQLException {
				boolean checkFlag = false;
				con = getDbConnection();
				try {
					pst=con.prepareStatement("select * from vehicle_details where vehicle_no=? and vehicle_name=? and vehicle_type=?");
					
					pst.setString(1, vehicleBean.getVehicleNo());
					pst.setString(2, vehicleBean.getVehicleName());
					pst.setString(3, vehicleBean.getVehicleType());
					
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
//-------------------------------------------------------START-----------------------------------------------------------
		/*
			 * @author :basil
			 * @date :10/11/25
			 * @version :1.0
			 * @purpose : to set the values in the table for display
		*/
			public static List<VehicleBean> listVehicles() throws SQLException {
				List<VehicleBean> vehicle = new ArrayList<>();
				try {

					con = getDbConnection();
					pst = con.prepareStatement("select * from vehicle_details");
					rs = pst.executeQuery();
					while (rs.next()) {
						VehicleBean vehicleBean = new VehicleBean();
						vehicleBean.setVehicleId(rs.getInt("vehicle_id"));
						vehicleBean.setVehicleNo(rs.getString("vehicle_no"));
						vehicleBean.setVehicleName(rs.getString("vehicle_name"));
						vehicleBean.setVehicleType(rs.getString("vehicle_type"));
						
						
						vehicle.add(vehicleBean);
					}
				} catch (Exception e) {
					e.printStackTrace();
				}
				return vehicle;
			}
			
//-------------------------------------------------------START-----------------------------------------------------------
		/*
			 * @author :basil
			 * @date :10/11/25
			 * @version :1.0
			 * @purpose : to set the values in the table for display
		*/	
			
			public static boolean updateVehicle(VehicleBean vehicleBean) throws SQLException {
			    con = getDbConnection();
			    flag = false;
			    try {
			        pst = con.prepareStatement(
			            "UPDATE vehicle_details SET vehicle_no=?, vehicle_name=?, vehicle_type=?, owner_id=? WHERE vehicle_id=?"
			        );
			        pst.setString(1, vehicleBean.getVehicleNo());
			        pst.setString(2, vehicleBean.getVehicleName());
			        pst.setString(3, vehicleBean.getVehicleType());
			        pst.setInt(4, vehicleBean.getOwnerId());
			        pst.setInt(5, vehicleBean.getVehicleId());

			        pst.executeUpdate();
			        flag = true;
			    } catch (SQLException sql) {
			        sql.printStackTrace();
			    }
			    return flag;
			}
//--------------------------------------------------------END----------------------------------------------------------------	
			
//-------------------------------------------------------START-----------------------------------------------------------
		/*
			 * @author :basil
			 * @date :10/11/25
			 * @version :1.0
			 * @purpose : to set the values in the table for display
		*/	
			public static boolean deleteVehicle(int vehicleId) throws SQLException {
			    con = getDbConnection();
			    flag = false;
			    try {
			        pst = con.prepareStatement("DELETE FROM vehicle_details WHERE vehicle_id=?");
			        pst.setInt(1, vehicleId);

			        pst.executeUpdate();
			        flag = true;
			    } catch (SQLException sql) {
			        sql.printStackTrace();
			    }
			    return flag;
			}
//--------------------------------------------------------END----------------------------------------------------------------	
			
//-------------------------------------------------------START-----------------------------------------------------------
		/*
		 	* @author :basil
			* @date :10/11/25
			* @version :1.0
			* @purpose : to set the values in the table for display
		*/	
			
			public static VehicleBean fetchVehicleById(int id) throws SQLException {
			    VehicleBean vehicle = new VehicleBean();

			    con = getDbConnection();
			    try {
			        pst = con.prepareStatement("SELECT * FROM vehicle_details WHERE vehicle_id=?");
			        pst.setInt(1, id);
			        rs = pst.executeQuery();

			        if (rs.next()) {
			            vehicle.setVehicleId(rs.getInt("vehicle_id"));
			            vehicle.setOwnerId(rs.getInt("owner_id"));
			            vehicle.setVehicleNo(rs.getString("vehicle_no"));
			            vehicle.setVehicleName(rs.getString("vehicle_name"));
			            vehicle.setVehicleType(rs.getString("vehicle_type"));
			        }

			    } catch (Exception e) {
			        e.printStackTrace();
			    }
			    return vehicle;
			}
//-----------------------------------------------------END-------------------------------------------------------------------
			// -------------------------------------- START LIST VEHICLES BY OWNER --------------------------------------

			public static List<VehicleBean> listVehiclesByOwner(int ownerId) throws SQLException {

			    List<VehicleBean> vehicles = new ArrayList<>();

			    try {
			        con = getDbConnection();

			        pst = con.prepareStatement(
			            "SELECT * FROM vehicle_details WHERE owner_id = ?"
			        );

			        pst.setInt(1, ownerId);
			        rs = pst.executeQuery();

			        while (rs.next()) {
			            VehicleBean bean = new VehicleBean();

			            bean.setVehicleId(rs.getInt("vehicle_id"));
			            bean.setOwnerId(rs.getInt("owner_id"));
			            bean.setVehicleNo(rs.getString("vehicle_no"));
			            bean.setVehicleName(rs.getString("vehicle_name"));
			            bean.setVehicleType(rs.getString("vehicle_type"));

			            vehicles.add(bean);
			        }

			    } catch (Exception e) {
			        e.printStackTrace();
			    }

			    return vehicles;
			}

			// -------------------------------------- END LIST VEHICLES BY OWNER --------------------------------------

			
}
