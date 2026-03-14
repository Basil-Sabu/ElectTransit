package com.dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import com.bean.AllocationBean;
import com.bean.DriverBean;

public class AllocationDAO {

    static Connection con = null;
    static PreparedStatement pst = null;
    static ResultSet rs = null;
    static boolean flag = false;

    // ------------------- DB Connection --------------------
    public static Connection getDbConnection() throws SQLException {
        Connection conn = null;
        try {
            DBDAO.connect();
            conn = DBDAO.getDbCon();
        } catch (Exception e) {
            e.printStackTrace();
        }
        return conn;
    }

    // ------------------- CHECK: Driver already allocated -------------------
    public static boolean isDriverAllocated(int driverId) throws SQLException {
        con = getDbConnection();
        pst = con.prepareStatement("SELECT * FROM vehicle_allocation WHERE driver_id = ?");
        pst.setInt(1, driverId);
        rs = pst.executeQuery();
        return rs.next(); // true if driver already assigned
    }

    // ------------------- CHECK: Vehicle already allocated -------------------
    public static boolean isVehicleAllocated(int vehicleId) throws SQLException {
        con = getDbConnection();
        pst = con.prepareStatement("SELECT * FROM vehicle_allocation WHERE vehicle_id = ?");
        pst.setInt(1, vehicleId);
        rs = pst.executeQuery();
        return rs.next(); // true if vehicle already assigned
    }

    // ------------------- INSERT ALLOCATION -------------------
    public static boolean insertAllocation(AllocationBean ab) {

        try {
            con = getDbConnection();

            pst = con.prepareStatement(
                "INSERT INTO vehicle_allocation (vehicle_id, driver_id, location_name, assigned_officer) VALUES (?, ?, ?, ?)"
            );

            pst.setInt(1, ab.getVehicleId());
            pst.setInt(2, ab.getDriverId());
            pst.setString(3, ab.getLocationName());
            pst.setString(4, ab.getAssignedOfficer());

            pst.executeUpdate();
            return true;

        } catch (Exception e) {
            System.out.println("INSERT ERROR = " + e.getMessage());
            return false;
        }
    }


    // ------------------- LIST ALL ALLOCATIONS -------------------
    public static List<AllocationBean> listAllocations() throws SQLException {

        List<AllocationBean> list = new ArrayList<>();

        con = getDbConnection();

        pst = con.prepareStatement(
            "SELECT va.location_id, va.vehicle_id, va.driver_id, va.location_name, va.assigned_officer, " +
            "v.vehicle_no, o.fullname AS owner_name, d.driver_name " +
            "FROM vehicle_allocation va " +
            "JOIN vehicle_details v ON va.vehicle_id = v.vehicle_id " +
            "JOIN owner_details o ON v.owner_id = o.owner_id " +
            "JOIN driver_details d ON va.driver_id = d.driver_id");

        rs = pst.executeQuery();

        while (rs.next()) {
            AllocationBean ab = new AllocationBean();

            ab.setLocationId(rs.getInt("location_id"));
            ab.setVehicleId(rs.getInt("vehicle_id"));
            ab.setDriverId(rs.getInt("driver_id"));
            ab.setLocationName(rs.getString("location_name"));
            ab.setAssignedOfficer(rs.getString("assigned_officer"));

            ab.setVehicleNo(rs.getString("vehicle_no"));
            ab.setOwnerName(rs.getString("owner_name"));
            ab.setDriverName(rs.getString("driver_name"));

            list.add(ab);
        }

        return list;
    }

    // ------------------- DELETE ALLOCATION -------------------
    public static boolean deleteAllocation(int locationId) throws Exception {

        con = getDbConnection();

        pst = con.prepareStatement("DELETE FROM vehicle_allocation WHERE location_id = ?");
        pst.setInt(1, locationId);
        pst.executeUpdate();

        return true;
    }

    // ------------------- FETCH ALLOCATION BY ID (for edit) -------------------
    public static AllocationBean fetchAllocationById(int locationId) throws SQLException {

        AllocationBean ab = new AllocationBean();

        con = getDbConnection();
        pst = con.prepareStatement(
            "SELECT * FROM vehicle_allocation WHERE location_id = ?");
        pst.setInt(1, locationId);

        rs = pst.executeQuery();

        if (rs.next()) {
            ab.setLocationId(rs.getInt("location_id"));
            ab.setVehicleId(rs.getInt("vehicle_id"));
            ab.setDriverId(rs.getInt("driver_id"));
            ab.setLocationName(rs.getString("location_name"));
            ab.setAssignedOfficer(rs.getString("assigned_officer"));
        }

        return ab;
    }
//-----------------------------------------------END----------------------------------------------------------------
    
    public static boolean updateAllocation(AllocationBean ab) {
        boolean flag = false;

        try {
            con = getDbConnection();

            pst = con.prepareStatement(
                "UPDATE vehicle_allocation SET location_name=?, assigned_officer=? WHERE location_id=?"
            );

            pst.setString(1, ab.getLocationName());
            pst.setString(2, ab.getAssignedOfficer());
            pst.setInt(3, ab.getLocationId());

            pst.executeUpdate();
            flag = true;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return flag;
    }

 //--------------------------------------------END------------------------------------------------------------------
 //---------------------------------------------START---------------------------------------------------------------

//for edit 
    public static int getOwnerIdByVehicle(int vehicleId) {
        int ownerId = 0;
        try {
            con = getDbConnection();
            pst = con.prepareStatement(
                "SELECT owner_id FROM vehicle_details WHERE vehicle_id=?"
            );
            pst.setInt(1, vehicleId);
            rs = pst.executeQuery();

            if (rs.next()) ownerId = rs.getInt("owner_id");

        } catch(Exception e) {
            e.printStackTrace();
        }
        return ownerId;
    }
    //---------------------------------------------START---------------------------------------------------------------
 // ------------------- LIST ALLOCATIONS BY OWNER (to display the driver name and vehicle no in the expense table) -------------------

    public static List<AllocationBean> listAllocationsByOwner(int ownerId) throws SQLException {

        List<AllocationBean> list = new ArrayList<>();

        try {
            con = getDbConnection();

            pst = con.prepareStatement(
                "SELECT va.location_id, va.vehicle_id, va.driver_id, " +
                "v.vehicle_no, d.driver_name " +
                "FROM vehicle_allocation va " +
                "JOIN vehicle_details v ON va.vehicle_id = v.vehicle_id " +
                "JOIN driver_details d ON va.driver_id = d.driver_id " +
                "WHERE v.owner_id = ?"
            );

            pst.setInt(1, ownerId);
            rs = pst.executeQuery();

            while (rs.next()) {

                AllocationBean ab = new AllocationBean();

                ab.setLocationId(rs.getInt("location_id"));
                ab.setVehicleId(rs.getInt("vehicle_id"));
                ab.setDriverId(rs.getInt("driver_id"));

                ab.setVehicleNo(rs.getString("vehicle_no"));
                ab.setDriverName(rs.getString("driver_name"));

                list.add(ab);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

  

}
