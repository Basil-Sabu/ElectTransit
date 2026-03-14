package com.dao;

import java.sql.*;
import com.bean.BillingMasterBean;
import java.util.*;

public class BillingMasterDAO {

    static Connection con = null;
    static PreparedStatement pst = null;
    static ResultSet rs = null;

    // ---------------- DB CONNECTION -------------------
    public static Connection getDbConnection() throws SQLException {
        try {
            DBDAO.connect();
            return DBDAO.getDbCon();
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
        return null;
    }

    // ---------------- TOTAL KM -------------------------
    public static double getTotalKm(int vehicleId) throws SQLException {
        double totalKm = 0;

        try {
            con = getDbConnection();
            pst = con.prepareStatement(
                "SELECT SUM(actual_kilometer) AS totalKm FROM daily_route WHERE vehicle_id = ?"
            );

            pst.setInt(1, vehicleId);
            rs = pst.executeQuery();

            if (rs.next()) {
                totalKm = rs.getDouble("totalKm");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return totalKm;
    }

    // ---------------- RATE PER KM ------------------------
    public static double getRatePerKm() throws SQLException {
        double rate = 0;

        try {
            con = getDbConnection();
            pst = con.prepareStatement(
                "SELECT payment_rate FROM payment_km ORDER BY payment_year DESC LIMIT 1"
            );

            rs = pst.executeQuery();

            if (rs.next()) {
                rate = rs.getDouble("payment_rate");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return rate;
    }


    // ---------------- RENT AMOUNT ------------------------
    public static double getRentAmount(int vehicleId) throws SQLException {
        double rent = 0;

        try {
            con = getDbConnection();
            pst = con.prepareStatement(
                "SELECT rent_amount FROM quotation WHERE vehicle_id = ?"
            );
            pst.setInt(1, vehicleId);
            rs = pst.executeQuery();

            if (rs.next()) {
                rent = rs.getDouble("rent_amount");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return rent;
    }

    // ---------------- APPROVED EXPENSE ------------------------
    public static double getApprovedExpense(int vehicleId) throws SQLException {
        double exp = 0;

        try {
            con = getDbConnection();

            // 1️⃣ Get all location_ids for this vehicle
            pst = con.prepareStatement(
                "SELECT location_id FROM vehicle_allocation WHERE vehicle_id = ?"
            );
            pst.setInt(1, vehicleId);

            rs = pst.executeQuery();

            List<Integer> locIds = new ArrayList<>();
            while (rs.next()) {
                locIds.add(rs.getInt("location_id"));
            }

            if (locIds.isEmpty()) {
                return 0; // no locations → no expenses
            }

            // 2️⃣ Create dynamic IN (...)
            StringBuilder inClause = new StringBuilder("(");
            for (int i = 0; i < locIds.size(); i++) {
                inClause.append("?");
                if (i < locIds.size() - 1) inClause.append(",");
            }
            inClause.append(")");

            // 3️⃣ Sum approved expenses for these locations
            String sql = "SELECT SUM(expense_amount) AS exp "
                       + "FROM expense "
                       + "WHERE location_id IN " + inClause.toString()
                       + " AND status='approved'";

            pst = con.prepareStatement(sql);

            for (int i = 0; i < locIds.size(); i++) {
                pst.setInt(i + 1, locIds.get(i));
            }

            rs = pst.executeQuery();

            if (rs.next()) {
                exp = rs.getDouble("exp");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return exp;
    }



    // ---------------- CALCULATE BILL ------------------------
    public static BillingMasterBean calculateBilling(int vehicleId) throws SQLException {

        BillingMasterBean bill = new BillingMasterBean();

        double totalKm = getTotalKm(vehicleId);
        double rate = getRatePerKm();
        double rent = getRentAmount(vehicleId);
        double exp = getApprovedExpense(vehicleId);

        double kmAmount = totalKm * rate;
        double totalDue = kmAmount + rent + exp;

        // get previous totalPaid if bill exists
        BillingMasterBean oldBill = getBillByVehicleId(vehicleId);
        double totalPaid = (oldBill != null) ? oldBill.getTotalPaid() : 0;

        double balance = totalDue - totalPaid;

        // set values
        bill.setVehicleId(vehicleId);
        bill.setTotalKm(totalKm);
        bill.setRatePerKm(rate);
        bill.setKmAmount(kmAmount);
        bill.setRentAmount(rent);
        bill.setApprovedExpense(exp);
        bill.setTotalDue(totalDue);
        bill.setTotalPaid(totalPaid);
        bill.setBalance(balance);
        bill.setStatus(balance <= 0 ? "paid" : "pending");

        return bill;
    }


    // ---------------- INSERT BILL ------------------------
    public static boolean insertBillingMaster(BillingMasterBean bill) throws SQLException {
        boolean flag = false;

        try {
            con = getDbConnection();
            pst = con.prepareStatement(
                "INSERT INTO billing_master (vehicle_id,total_km,rate_per_km,km_amount,rent_amount,approved_expense,total_due,total_paid,balance,status) "
                + "VALUES (?,?,?,?,?,?,?,?,?,?)"
            );

            pst.setInt(1, bill.getVehicleId());
            pst.setDouble(2, bill.getTotalKm());
            pst.setDouble(3, bill.getRatePerKm());
            pst.setDouble(4, bill.getKmAmount());
            pst.setDouble(5, bill.getRentAmount());
            pst.setDouble(6, bill.getApprovedExpense());
            pst.setDouble(7, bill.getTotalDue());
            pst.setDouble(8, bill.getTotalPaid());
            pst.setDouble(9, bill.getBalance());
            pst.setString(10, bill.getStatus());

            pst.executeUpdate();
            flag = true;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return flag;
    }

    // ---------------- GET BILL BY VEHICLE ------------------------
    public static BillingMasterBean getBillByVehicleId(int vehicleId) throws SQLException {

        BillingMasterBean bill = null;

        try {
            con = getDbConnection();
            pst = con.prepareStatement("SELECT * FROM billing_master WHERE vehicle_id=?");
            pst.setInt(1, vehicleId);

            rs = pst.executeQuery();

            if (rs.next()) {
                bill = new BillingMasterBean();
                bill.setBillingId(rs.getInt("billing_id"));
                bill.setVehicleId(rs.getInt("vehicle_id"));
                bill.setTotalKm(rs.getDouble("total_km"));
                bill.setRatePerKm(rs.getDouble("rate_per_km"));
                bill.setKmAmount(rs.getDouble("km_amount"));
                bill.setRentAmount(rs.getDouble("rent_amount"));
                bill.setApprovedExpense(rs.getDouble("approved_expense"));
                bill.setTotalDue(rs.getDouble("total_due"));
                bill.setTotalPaid(rs.getDouble("total_paid"));
                bill.setBalance(rs.getDouble("balance"));
                bill.setStatus(rs.getString("status"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return bill;
    }

    // ---------------- UPDATE PAYMENT DETAILS ------------------------
    public static boolean updateBillingAfterPayment(int billingId, double paidAmount) throws SQLException {

        boolean flag = false;

        try {
            con = getDbConnection();

            pst = con.prepareStatement(
                "UPDATE billing_master "
                + "SET total_paid = total_paid + ?, "
                + "balance = total_due - (total_paid + ?), "
                + "status = IF(balance <= 0, 'paid', 'pending') "
                + "WHERE billing_id = ?"
            );

            pst.setDouble(1, paidAmount);
            pst.setDouble(2, paidAmount);
            pst.setInt(3, billingId);

            pst.executeUpdate();
            flag = true;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return flag;
    }
    public static void saveOrUpdateBill(BillingMasterBean bill) throws SQLException {

        con = getDbConnection();

        pst = con.prepareStatement("SELECT billing_id FROM billing_master WHERE vehicle_id=?");
        pst.setInt(1, bill.getVehicleId());
        rs = pst.executeQuery();

        if (rs.next()) {
            
            // update
            pst = con.prepareStatement(
                "UPDATE billing_master SET total_km=?, rate_per_km=?, km_amount=?, rent_amount=?, approved_expense=?, total_due=?, total_paid=?, balance=?, status=? WHERE vehicle_id=?"
            );

            pst.setDouble(1, bill.getTotalKm());
            pst.setDouble(2, bill.getRatePerKm());
            pst.setDouble(3, bill.getKmAmount());
            pst.setDouble(4, bill.getRentAmount());
            pst.setDouble(5, bill.getApprovedExpense());
            pst.setDouble(6, bill.getTotalDue());
            pst.setDouble(7, bill.getTotalPaid());
            pst.setDouble(8, bill.getBalance());
            pst.setString(9, bill.getStatus());
            pst.setInt(10, bill.getVehicleId());

            pst.executeUpdate();

        } else {

            // insert
            insertBillingMaster(bill);
        }
    }



}
