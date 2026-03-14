package com.dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import com.bean.PaymentPerKmBean;

public class PaymentPerKmDAO {

    static Connection con = null;
    static PreparedStatement pst = null;
    static ResultSet rs = null;
    static boolean flag = false;

    public static Connection getDbConnection() throws SQLException {
        try {
            DBDAO.connect();
            return DBDAO.getDbCon();
        } catch (Exception e) {
            e.printStackTrace();
            throw new SQLException("DB Connection error");
        }
    }

    // LIST records
    public static List<PaymentPerKmBean> listPaymentKm() throws SQLException {
        List<PaymentPerKmBean> payList = new ArrayList<>();

        try {
            con = getDbConnection();
            pst = con.prepareStatement("SELECT * FROM payment_km");
            rs = pst.executeQuery();

            while (rs.next()) {
                PaymentPerKmBean p = new PaymentPerKmBean();
                p.setPaymentId(rs.getInt("payment_id"));
                p.setPaymentRate(rs.getDouble("payment_rate"));
                p.setPaymentYear(rs.getString("payment_year"));

                payList.add(p);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
        return payList;
    }

    // FETCH by ID
    public static PaymentPerKmBean fetchById(int id) throws SQLException {
        PaymentPerKmBean p = new PaymentPerKmBean();

        con = getDbConnection();
        try {
            pst = con.prepareStatement("SELECT * FROM payment_km WHERE payment_id=?");
            pst.setInt(1, id);

            rs = pst.executeQuery();
            if (rs.next()) {
                p.setPaymentId(rs.getInt("payment_id"));
                p.setPaymentRate(rs.getDouble("payment_rate"));
                p.setPaymentYear(rs.getString("payment_year"));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return p;
    }

    // UPDATE
    public static boolean updatePayment(PaymentPerKmBean p) throws SQLException {
        con = getDbConnection();
        flag = false;

        try {
            pst = con.prepareStatement(
                "UPDATE payment_km SET payment_rate=?, payment_year=? WHERE payment_id=?"
            );

            pst.setDouble(1, p.getPaymentRate());
            pst.setString(2, p.getPaymentYear());
            pst.setInt(3, p.getPaymentId());

            pst.executeUpdate();
            flag = true;

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return flag;
    }

}
