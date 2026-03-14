package com.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.bean.QuotationBean;

public class QuotationDAO {

    static Connection con = null;
    static PreparedStatement pst = null;
    static ResultSet rs = null;
    static boolean flag = false;



//--------------------------------- START : DATABASE CONNECTION ---------------------------------

    /**
     * @author : Basil
     * @purpose : To establish DB connection through DBDAO utility class
     */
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

//--------------------------------- END : DATABASE CONNECTION -----------------------------------



//--------------------------------- START : INSERT QUOTATION -------------------------------------

    /**
     * @purpose : Insert a new quotation record for a selected vehicle
     */
    public static boolean insertQuotation(QuotationBean qb) throws SQLException {

        flag = false;

        try {
            con = getDbConnection();
            pst = con.prepareStatement(
                "INSERT INTO quotation (vehicle_id, start_date, end_date, rent_amount) VALUES (?, ?, ?, ?)"
            );

            pst.setInt(1, qb.getVehicleId());
            pst.setString(2, qb.getStartDate());
            pst.setString(3, qb.getEndDate());
            pst.setDouble(4, qb.getRentAmount());

            pst.executeUpdate();
            flag = true;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return flag;
    }

//--------------------------------- END : INSERT QUOTATION ---------------------------------------



//--------------------------------- START : LIST ALL QUOTATIONS ----------------------------------

    /**
     * @purpose : Retrieve all quotation records along with vehicle number & owner name
     *            Used in admin quotation table
     */
    public static List<QuotationBean> listQuotations() throws SQLException {

        List<QuotationBean> list = new ArrayList<>();

        try {
            con = getDbConnection();
            pst = con.prepareStatement(
                "SELECT q.*, v.vehicle_no, o.fullname " +
                "FROM quotation q " +
                "JOIN vehicle_details v ON q.vehicle_id = v.vehicle_id " +
                "JOIN owner_details o ON v.owner_id = o.owner_id"
            );

            rs = pst.executeQuery();

            while (rs.next()) {
                QuotationBean qb = new QuotationBean();

                qb.setQuotationId(rs.getInt("quotation_id"));
                qb.setVehicleId(rs.getInt("vehicle_id"));
                qb.setStartDate(rs.getString("start_date"));
                qb.setEndDate(rs.getString("end_date"));
                qb.setRentAmount(rs.getDouble("rent_amount"));

                // Additional display fields
                qb.setVehicleNo(rs.getString("vehicle_no"));
                qb.setOwnerName(rs.getString("fullname"));

                list.add(qb);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

//--------------------------------- END : LIST ALL QUOTATIONS ------------------------------------



//--------------------------------- START : FETCH BY ID (FOR EDIT) --------------------------------

    /**
     * @purpose : Fetch a single quotation by ID for the quotation edit page
     */
    public static QuotationBean fetchQuotationById(int quotationId) throws SQLException {

        QuotationBean qb = new QuotationBean();

        try {
            con = getDbConnection();
            pst = con.prepareStatement(
                "SELECT q.*, v.vehicle_no, o.fullname " +
                "FROM quotation q " +
                "JOIN vehicle_details v ON q.vehicle_id = v.vehicle_id " +
                "JOIN owner_details o ON v.owner_id = o.owner_id " +
                "WHERE q.quotation_id = ?"
            );

            pst.setInt(1, quotationId);
            rs = pst.executeQuery();

            if (rs.next()) {
                qb.setQuotationId(rs.getInt("quotation_id"));
                qb.setVehicleId(rs.getInt("vehicle_id"));
                qb.setStartDate(rs.getString("start_date"));
                qb.setEndDate(rs.getString("end_date"));
                qb.setRentAmount(rs.getDouble("rent_amount"));

                // Display fields
                qb.setVehicleNo(rs.getString("vehicle_no"));
                qb.setOwnerName(rs.getString("fullname"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return qb;
    }

//--------------------------------- END : FETCH BY ID --------------------------------------------



//--------------------------------- START : UPDATE QUOTATION --------------------------------------

    /**
     * @purpose : Update quotation details
     */
    public static boolean updateQuotation(QuotationBean qb) throws SQLException {

        flag = false;

        try {
            con = getDbConnection();
            pst = con.prepareStatement(
                "UPDATE quotation SET vehicle_id=?, start_date=?, end_date=?, rent_amount=? WHERE quotation_id=?"
            );

            pst.setInt(1, qb.getVehicleId());
            pst.setString(2, qb.getStartDate());
            pst.setString(3, qb.getEndDate());
            pst.setDouble(4, qb.getRentAmount());
            pst.setInt(5, qb.getQuotationId());

            pst.executeUpdate();
            flag = true;

        } catch (SQLException sql) {
            sql.printStackTrace();
        }

        return flag;
    }

//--------------------------------- END : UPDATE QUOTATION ----------------------------------------



//--------------------------------- START : DELETE QUOTATION --------------------------------------

    /**
     * @purpose : Delete a quotation record
     */
    public static boolean deleteQuotation(int quotationId) throws SQLException {

        flag = false;

        try {
            con = getDbConnection();
            pst = con.prepareStatement("DELETE FROM quotation WHERE quotation_id = ?");
            pst.setInt(1, quotationId);

            pst.executeUpdate();
            flag = true;

        } catch (SQLException sql) {
            sql.printStackTrace();
        }

        return flag;
    }

//--------------------------------- END : DELETE QUOTATION ----------------------------------------



//--------------------------------- START : DROPDOWN (OWNER - VEHICLE) ----------------------------

    /**
     * @purpose : Provide vehicle list for dropdown
     *            Format → "OwnerName - VehicleNo"
     *            Used in quotation_add.jsp
     */
    public static List<QuotationBean> getVehicleOwnerList() throws SQLException {

        List<QuotationBean> list = new ArrayList<>();

        try {
            con = getDbConnection();
            pst = con.prepareStatement(
                "SELECT v.vehicle_id, v.vehicle_no, o.fullname " +
                "FROM vehicle_details v " +
                "JOIN owner_details o ON v.owner_id = o.owner_id"
            );

            rs = pst.executeQuery();

            while (rs.next()) {

                QuotationBean qb = new QuotationBean();

                qb.setVehicleId(rs.getInt("vehicle_id"));
                qb.setVehicleNo(rs.getString("vehicle_no"));
                qb.setOwnerName(rs.getString("fullname"));

                list.add(qb);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }

//--------------------------------- END : DROPDOWN -----------------------------------------------
  
    //check duplicate
    
    public static boolean checkDuplicate(QuotationBean qb) throws SQLException {

        boolean exists = false;

        try {
            con = getDbConnection();
            pst = con.prepareStatement(
                "SELECT * FROM quotation WHERE vehicle_id=? AND start_date=? AND end_date=? AND rent_amount=?"
            );

            pst.setInt(1, qb.getVehicleId());
            pst.setString(2, qb.getStartDate());
            pst.setString(3, qb.getEndDate());
            pst.setDouble(4, qb.getRentAmount());

            rs = pst.executeQuery();

            if (rs.next()) {
                exists = true;  // Duplicate found
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return exists;
    }

}
