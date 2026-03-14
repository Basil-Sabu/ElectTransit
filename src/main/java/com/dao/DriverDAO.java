package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.bean.DriverBean;
import com.bean.OwnerBean;

public class DriverDAO {

    static Connection con = null;
    static PreparedStatement pst = null;
    static ResultSet rs = null;
    static boolean flag = false;

    //--------------------------------------START DB Connection------------------------------------------------------

    public static Connection getDbConnection() throws SQLException {
        Connection conn = null;
        try {
            DBDAO.connect();
            conn = DBDAO.getDbCon();
        } catch (ClassNotFoundException ex) {
            ex.printStackTrace();
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return conn;
    }

    //--------------------------------------END DB Connection--------------------------------------------------------


    //--------------------------------------START INSERT DRIVER-------------------------------------------------------
    /*
     * @author : basil
     * @date : 12/11/25
     * @version : 1.0
     * @purpose : to insert driver details into database
     */

    public static boolean insertDriver(DriverBean driverBean) throws SQLException {
        flag = false;
        try {
            con = getDbConnection();

            pst = con.prepareStatement(
                "INSERT INTO driver_details (owner_id, driver_name, driver_contact, aadhar_no) VALUES (?,?,?,?)"
            );

            pst.setInt(1, driverBean.getOwnerId());
            pst.setString(2, driverBean.getDriverName());
            pst.setString(3, driverBean.getDriverContact());
            pst.setString(4, driverBean.getAadharNo());
            // status NOT set here → DB DEFAULT 'pending' will apply

            pst.executeUpdate();
            flag = true;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return flag;
    }

    //--------------------------------------END INSERT DRIVER---------------------------------------------------------


    //--------------------------------------START LIST DRIVERS---------------------------------------------------------

    public static List<DriverBean> listDrivers(int ownerId) throws SQLException {
        List<DriverBean> drivers = new ArrayList<>();

        try {
            con = getDbConnection();
            pst = con.prepareStatement("SELECT * FROM driver_details where owner_id=?");
            pst.setInt(1, ownerId);
            rs = pst.executeQuery();

            while (rs.next()) {
                DriverBean bean = new DriverBean();

                bean.setDriverId(rs.getInt("driver_id"));
                bean.setOwnerId(rs.getInt("owner_id"));
                bean.setDriverName(rs.getString("driver_name"));
                bean.setDriverContact(rs.getString("driver_contact"));
                bean.setAadharNo(rs.getString("aadhar_no"));
                bean.setStatus(rs.getString("status"));

                drivers.add(bean);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return drivers;
    }

    //--------------------------------------END LIST DRIVERS----------------------------------------------------------
 // to check for javascript messages	
	
 		public static boolean checkDriverDetails(DriverBean driverBean) throws SQLException {
 			boolean checkFlag = false;
 			con = getDbConnection();
 			try {
 				pst=con.prepareStatement("select * from driver_details where driver_name=? and driver_contact=? and aadhar_no=?");
 				
 				pst.setString(1, driverBean.getDriverName());
 				pst.setString(2, driverBean.getDriverContact());
 				pst.setString(3, driverBean.getAadharNo());
 				
 				
 				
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

    //--------------------------------------START FETCH BY ID----------------------------------------------------------

    public static DriverBean fetchDriverById(DriverBean driverBean) throws SQLException {
        DriverBean bean = new DriverBean();

        try {
            con = getDbConnection();

            pst = con.prepareStatement(
                "SELECT * FROM driver_details WHERE driver_id = ?"
            );

            pst.setInt(1, driverBean.getDriverId());
            rs = pst.executeQuery();

            if (rs.next()) {
                bean.setDriverId(rs.getInt("driver_id"));
                bean.setOwnerId(rs.getInt("owner_id"));
                bean.setDriverName(rs.getString("driver_name"));
                bean.setDriverContact(rs.getString("driver_contact"));
                bean.setAadharNo(rs.getString("aadhar_no"));
                bean.setStatus(rs.getString("status"));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return bean;
    }

    //--------------------------------------END FETCH BY ID-----------------------------------------------------------



    //--------------------------------------START APPROVE DRIVER------------------------------------------------------

    public static boolean approveDriver(int driverId) throws SQLException {
        flag = false;

        try {
            con = getDbConnection();
            pst = con.prepareStatement(
                "UPDATE driver_details SET status = 'approved' WHERE driver_id = ?"
            );

            pst.setInt(1, driverId);
            pst.executeUpdate();
            flag = true;

        } catch (SQLException sql) {
            sql.printStackTrace();
        }

        return flag;
    }

    //--------------------------------------END APPROVE---------------------------------------------------------------


    //--------------------------------------START REJECT DRIVER-------------------------------------------------------

    public static boolean rejectDriver(int driverId) throws SQLException {
        flag = false;

        try {
            con = getDbConnection();
            pst = con.prepareStatement(
                "UPDATE driver_details SET status = 'rejected' WHERE driver_id = ?"
            );

            pst.setInt(1, driverId);
            pst.executeUpdate();
            flag = true;

        } catch (SQLException sql) {
            sql.printStackTrace();
        }

        return flag;
    }

    //--------------------------------------END REJECT---------------------------------------------------------------


    //--------------------------------------START DELETE DRIVER-------------------------------------------------------

    public static boolean deleteDriver(DriverBean driverBean) throws SQLException {
        flag = false;

        try {
            con = getDbConnection();
            pst = con.prepareStatement(
                "DELETE FROM driver_details WHERE driver_id = " + driverBean.getDriverId()
            );

            pst.executeUpdate();
            flag = true;

        } catch (SQLException sql) {
            sql.printStackTrace();
        }

        return flag;
    }

//--------------------------------------END DELETE---------------------------------------------------------------
//---------------------------------------------------START-----UPDATE--------------------------------------------------
    public static boolean updateDriver(DriverBean bean) throws SQLException {
        flag = false;

        try {
            con = getDbConnection();
            pst = con.prepareStatement(
                "UPDATE driver_details SET driver_name=?, driver_contact=?, aadhar_no=? WHERE driver_id=?"
            );

            pst.setString(1, bean.getDriverName());
            pst.setString(2, bean.getDriverContact());
            pst.setString(3, bean.getAadharNo());
            pst.setInt(4, bean.getDriverId());

            pst.executeUpdate();
            flag = true;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return flag;
    }

 // --------------------------------------START LIST UNALLOCATED DRIVERS --------------------------------------

    public static List<DriverBean> listUnallocatedDrivers(int ownerId) throws SQLException {

        List<DriverBean> drivers = new ArrayList<>();

        try {
            con = getDbConnection();

            pst = con.prepareStatement(
                "SELECT * FROM driver_details " +
                "WHERE owner_id = ? AND status = 'approved' " +
                "AND driver_id NOT IN (SELECT driver_id FROM vehicle_allocation)"
            );

            pst.setInt(1, ownerId);
            rs = pst.executeQuery();

            while (rs.next()) {
                DriverBean bean = new DriverBean();

                bean.setDriverId(rs.getInt("driver_id"));
                bean.setOwnerId(rs.getInt("owner_id"));
                bean.setDriverName(rs.getString("driver_name"));
                bean.setDriverContact(rs.getString("driver_contact"));
                bean.setAadharNo(rs.getString("aadhar_no"));
                bean.setStatus(rs.getString("status"));

                drivers.add(bean);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return drivers;
    }

    // --------------------------------------END LIST UNALLOCATED DRIVERS --------------------------------------

//------------------------------------------------------START------------------------------------------------------
    // to edit the combo box in allocation table
  //for edit 
    public static List<DriverBean> listApprovedDrivers(int ownerId) {
        List<DriverBean> list = new ArrayList<>();
        try {
            con = getDbConnection();
            pst = con.prepareStatement(
                "SELECT * FROM driver_details WHERE owner_id=? AND status='approved'"
            );
            pst.setInt(1, ownerId);
            rs = pst.executeQuery();

            while(rs.next()) {
                DriverBean db = new DriverBean();
                db.setDriverId(rs.getInt("driver_id"));
                db.setDriverName(rs.getString("driver_name"));
                list.add(db);
            }

        } catch(Exception e) {
            e.printStackTrace();
        }
        return list;
    }

}

