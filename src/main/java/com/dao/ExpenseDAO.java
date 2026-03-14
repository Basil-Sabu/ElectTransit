package com.dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import com.bean.ExpenseBean;

public class ExpenseDAO {

    static Connection con = null;
    static PreparedStatement pst = null;
    static ResultSet rs = null;
    static boolean flag = false;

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

    // -------------------------------------------------------------
    // INSERT EXPENSE (Owner Side)
    // -------------------------------------------------------------
    public static boolean insertExpense(ExpenseBean eb) throws SQLException {
        flag = false;
        try {
            con = getDbConnection();

            pst = con.prepareStatement(
                "INSERT INTO expense (location_id, date, expense_category, expense_amount) " +
                "VALUES (?,?,?,?)"
            );

            pst.setInt(1, eb.getLocationId());
            pst.setString(2, eb.getDate());
            pst.setString(3, eb.getCategory());     // corrected
            pst.setDouble(4, eb.getAmount());       // corrected

            // STATUS NOT SET → DEFAULT 'pending'

            pst.executeUpdate();
            flag = true;

        } catch (Exception e) {
            e.printStackTrace();
        }
        return flag;
    }

    // -------------------------------------------------------------
    // LIST OWNER'S EXPENSES
    // -------------------------------------------------------------
    public static List<ExpenseBean> listExpensesByOwner(int ownerId) throws SQLException {

        List<ExpenseBean> list = new ArrayList<>();

        con = getDbConnection();

        pst = con.prepareStatement(
            "SELECT e.*, v.vehicle_no, d.driver_name, o.fullname AS owner_name " +
            "FROM expense e " +
            "JOIN vehicle_allocation a ON e.location_id = a.location_id " +
            "JOIN vehicle_details v ON a.vehicle_id = v.vehicle_id " +
            "JOIN owner_details o ON v.owner_id = o.owner_id " +
            "JOIN driver_details d ON a.driver_id = d.driver_id " +
            "WHERE o.owner_id = ?"
        );

        pst.setInt(1, ownerId);
        rs = pst.executeQuery();

        while (rs.next()) {

            ExpenseBean eb = new ExpenseBean();

            eb.setExpenseId(rs.getInt("expense_id"));
            eb.setLocationId(rs.getInt("location_id"));
            eb.setDate(rs.getString("date"));
            eb.setCategory(rs.getString("expense_category"));
            eb.setAmount(rs.getDouble("expense_amount"));
            eb.setStatus(rs.getString("status"));

            eb.setVehicleNo(rs.getString("vehicle_no"));
            eb.setDriverName(rs.getString("driver_name"));
            eb.setOwnerName(rs.getString("owner_name"));

            list.add(eb);
        }

        return list;
    }

    // -------------------------------------------------------------
    // LIST ALL EXPENSES (Admin)
    // -------------------------------------------------------------
    public static List<ExpenseBean> listAllExpenses() throws SQLException {

        List<ExpenseBean> list = new ArrayList<>();

        con = getDbConnection();

        pst = con.prepareStatement(
            "SELECT e.*, v.vehicle_no, d.driver_name, o.fullname AS owner_name " +
            "FROM expense e " +
            "JOIN vehicle_allocation a ON e.location_id = a.location_id " +
            "JOIN vehicle_details v ON a.vehicle_id = v.vehicle_id " +
            "JOIN owner_details o ON v.owner_id = o.owner_id " +
            "JOIN driver_details d ON a.driver_id = d.driver_id"
        );

        rs = pst.executeQuery();

        while (rs.next()) {
            ExpenseBean eb = new ExpenseBean();

            eb.setExpenseId(rs.getInt("expense_id"));
            eb.setLocationId(rs.getInt("location_id"));
            eb.setDate(rs.getString("date"));
            eb.setCategory(rs.getString("expense_category"));
            eb.setAmount(rs.getDouble("expense_amount"));
            eb.setStatus(rs.getString("status"));

            eb.setVehicleNo(rs.getString("vehicle_no"));
            eb.setDriverName(rs.getString("driver_name"));
            eb.setOwnerName(rs.getString("owner_name"));

            list.add(eb);
        }

        return list;
    }

    // -------------------------------------------------------------
    // FETCH BY ID
    // -------------------------------------------------------------
    public static ExpenseBean fetchExpenseById(int expenseId) throws SQLException {

        ExpenseBean eb = new ExpenseBean();

        con = getDbConnection();

        pst = con.prepareStatement("SELECT * FROM expense WHERE expense_id=?");
        pst.setInt(1, expenseId);

        rs = pst.executeQuery();

        if (rs.next()) {
            eb.setExpenseId(rs.getInt("expense_id"));
            eb.setLocationId(rs.getInt("location_id"));
            eb.setDate(rs.getString("date"));
            eb.setCategory(rs.getString("expense_category"));
            eb.setAmount(rs.getDouble("expense_amount"));
            eb.setStatus(rs.getString("status"));
        }

        return eb;
    }

    // -------------------------------------------------------------
    // UPDATE EXPENSE
    // -------------------------------------------------------------
    public static boolean updateExpense(ExpenseBean eb) throws SQLException {
        flag = false;
        try {
            con = getDbConnection();

            pst = con.prepareStatement(
                "UPDATE expense SET date=?, expense_category=?, expense_amount=? WHERE expense_id=?"
            );

            pst.setString(1, eb.getDate());
            pst.setString(2, eb.getCategory());
            pst.setDouble(3, eb.getAmount());
            pst.setInt(4, eb.getExpenseId());

            pst.executeUpdate();
            flag = true;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return flag;
    }

    // -------------------------------------------------------------
    // DELETE EXPENSE
    // -------------------------------------------------------------
    public static boolean deleteExpense(int expenseId) throws SQLException {
        flag = false;
        try {
            con = getDbConnection();

            pst = con.prepareStatement("DELETE FROM expense WHERE expense_id=?");
            pst.setInt(1, expenseId);

            pst.executeUpdate();
            flag = true;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return flag;
    }

    // -------------------------------------------------------------
    // CHECK IF DATE IS WITHIN QUOTATION PERIOD
    // -------------------------------------------------------------
    public static boolean isDateWithinQuotation(int locationId, String date) throws SQLException {

        con = getDbConnection();

        // Step 1 → Get vehicle_id from allocation
        PreparedStatement pst1 = con.prepareStatement(
            "SELECT vehicle_id FROM vehicle_allocation WHERE location_id=?"
        );
        pst1.setInt(1, locationId);
        ResultSet rs1 = pst1.executeQuery();

        int vehicleId = 0;
        if (rs1.next()) vehicleId = rs1.getInt("vehicle_id");

        // Step 2 → Check if date is within quotation range
        PreparedStatement pst2 = con.prepareStatement(
            "SELECT * FROM quotation WHERE vehicle_id=? AND ? BETWEEN start_date AND end_date"
        );
        pst2.setInt(1, vehicleId);
        pst2.setString(2, date);

        ResultSet rs2 = pst2.executeQuery();

        return rs2.next();  // TRUE = valid date
    }
    
 // -------------------------------------------------------------
 // CHECK DUPLICATE EXPENSE (same vehicle + same date + same category)
 // -------------------------------------------------------------
 public static boolean checkDuplicateExpense(ExpenseBean eb) throws SQLException {

     boolean exists = false;

     try {
         con = getDbConnection();

         pst = con.prepareStatement(
             "SELECT * FROM expense WHERE location_id=? AND date=? AND expense_category=?"
         );

         pst.setInt(1, eb.getLocationId());
         pst.setString(2, eb.getDate());
         pst.setString(3, eb.getCategory());

         rs = pst.executeQuery();

         if (rs.next()) {
             exists = true;  // duplicate found
         }

     } catch (Exception e) {
         e.printStackTrace();
     }

     return exists;
 }
 //----------------------------------------------START---------------------------------------------------------------
 public static boolean updateStatus(int expenseId, String status) throws SQLException {
	    boolean flag = false;

	    try {
	        con = getDbConnection();
	        pst = con.prepareStatement("UPDATE expense SET status=? WHERE expense_id=?");

	        pst.setString(1, status);
	        pst.setInt(2, expenseId);

	        pst.executeUpdate();
	        flag = true;

	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    return flag;
	}


}
