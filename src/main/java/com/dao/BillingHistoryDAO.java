package com.dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import com.bean.BillingHistoryBean;

public class BillingHistoryDAO {

    static Connection con = null;
    static PreparedStatement pst = null;
    static ResultSet rs = null;

    // ------------------ DB CONNECTION ------------------
    public static Connection getDbConnection() throws SQLException {
        Connection conn = null;
        try {
            DBDAO.connect();
            conn = DBDAO.getDbCon();
        } catch (Exception ex) {
            ex.printStackTrace();
        }
        return conn;
    }

    // ================================================================
    //   INSERT PAYMENT - DIRECT METHOD (USED IN billingAction.jsp)
    // ================================================================
    public static boolean insertPayment(int billingId, double amount, String date) throws SQLException {

        con = getDbConnection();
        pst = con.prepareStatement(
            "INSERT INTO billing_history(billing_id, paid_amount, paid_date) VALUES (?,?,?)"
        );

        pst.setInt(1, billingId);
        pst.setDouble(2, amount);
        pst.setString(3, date);

        return pst.executeUpdate() > 0;
    }

    // ================================================================
    //   INSERT PAYMENT USING BEAN (OPTIONAL, OLD METHOD)
    // ================================================================
    public static boolean insertPayment(BillingHistoryBean bean) throws SQLException {

        con = getDbConnection();
        pst = con.prepareStatement(
            "INSERT INTO billing_history(billing_id, vehicle_id, paid_amount, paid_date) VALUES (?,?,?,?)"
        );

        pst.setInt(1, bean.getBillingId());
        pst.setInt(2, bean.getVehicleId());
        pst.setDouble(3, bean.getPaidAmount());
        pst.setString(4, bean.getPaidDate());

        return pst.executeUpdate() > 0;
    }

    // ================================================================
    //   LIST ALL PAYMENTS FOR A BILLING
    // ================================================================
    public static List<BillingHistoryBean> listPayments(int billingId) throws SQLException {
        List<BillingHistoryBean> list = new ArrayList<>();

        con = getDbConnection();
        pst = con.prepareStatement(
            "SELECT * FROM billing_history WHERE billing_id=? ORDER BY paid_date DESC"
        );

        pst.setInt(1, billingId);
        rs = pst.executeQuery();

        while (rs.next()) {
            BillingHistoryBean b = new BillingHistoryBean();

            b.setHistoryId(rs.getInt("history_id"));
            b.setBillingId(rs.getInt("billing_id"));

            // vehicle_id may not exist if inserted using new method
            try {
                b.setVehicleId(rs.getInt("vehicle_id"));
            } catch (Exception ex) {
                b.setVehicleId(0);
            }

            b.setPaidAmount(rs.getDouble("paid_amount"));
            b.setPaidDate(rs.getString("paid_date"));

            list.add(b);
        }

        return list;
    }

    // ================================================================
    //   TOTAL PAID FOR BILLING
    // ================================================================
    public static double getTotalPaid(int billingId) throws SQLException {
        double total = 0;

        con = getDbConnection();
        pst = con.prepareStatement(
            "SELECT SUM(paid_amount) AS total FROM billing_history WHERE billing_id=?"
        );

        pst.setInt(1, billingId);
        rs = pst.executeQuery();

        if (rs.next()) total = rs.getDouble("total");

        return total;
    }
}
