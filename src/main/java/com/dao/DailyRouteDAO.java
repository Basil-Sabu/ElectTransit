package com.dao;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

import com.bean.DailyRouteBean;

public class DailyRouteDAO {

    static Connection con = null;
    static PreparedStatement pst = null;
    static ResultSet rs = null;
    static boolean flag = false;

    // -------------------------------- DB Connection ---------------------------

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

    // --------------------------- INSERT DAILY ROUTE ---------------------------

    public static boolean insertDailyRoute(DailyRouteBean dr) throws SQLException {

        flag = false;

        try {
            con = getDbConnection();

            pst = con.prepareStatement(
                "INSERT INTO daily_route (vehicle_id, date, start_kilometer, end_kilometer, actual_kilometer) "
                + "VALUES (?,?,?,?,?)");

            pst.setInt(1, dr.getVehicleId());
            pst.setString(2, dr.getDate());
            pst.setInt(3, dr.getStartKm());
            pst.setInt(4, dr.getEndKm());
            pst.setInt(5, dr.getActualKm());

            pst.executeUpdate();
            flag = true;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return flag;
    }

    // ----------------------------- LIST ALL ROUTES ----------------------------

    public static List<DailyRouteBean> listDailyRoutes() throws SQLException {

        List<DailyRouteBean> list = new ArrayList<>();

        try {
            con = getDbConnection();

            pst = con.prepareStatement(
                "SELECT dr.*, v.vehicle_no " +
                "FROM daily_route dr " +
                "JOIN vehicle_details v ON dr.vehicle_id = v.vehicle_id");

            rs = pst.executeQuery();

            while (rs.next()) {
                DailyRouteBean dr = new DailyRouteBean();

                dr.setDailyId(rs.getInt("daily_id"));
                dr.setVehicleId(rs.getInt("vehicle_id"));
                dr.setVehicleNo(rs.getString("vehicle_no"));
                dr.setDate(rs.getString("date"));
                dr.setStartKm(rs.getInt("start_kilometer"));
                dr.setEndKm(rs.getInt("end_kilometer"));
                dr.setActualKm(rs.getInt("actual_kilometer"));

                list.add(dr);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return list;
    }


    // ---------------------------- FETCH BY ID (Edit) -------------------------

    public static DailyRouteBean fetchRouteById(int dailyId) throws SQLException {

        DailyRouteBean dr = new DailyRouteBean();

        try {
            con = getDbConnection();

            pst = con.prepareStatement("SELECT * FROM daily_route WHERE daily_id=?");
            pst.setInt(1, dailyId);

            rs = pst.executeQuery();

            if (rs.next()) {
                dr.setDailyId(rs.getInt("daily_id"));
                dr.setVehicleId(rs.getInt("vehicle_id"));
                dr.setDate(rs.getString("date"));
                dr.setStartKm(rs.getInt("start_kilometer"));
                dr.setEndKm(rs.getInt("end_kilometer"));
                dr.setActualKm(rs.getInt("actual_kilometer"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return dr;
    }

    // ------------------------------- UPDATE ----------------------------------

    public static boolean updateDailyRoute(DailyRouteBean dr) throws SQLException {

        flag = false;

        try {
            con = getDbConnection();

            pst = con.prepareStatement(
                "UPDATE daily_route SET start_kilometer=?, end_kilometer=?, actual_kilometer=? WHERE daily_id=?");

            pst.setInt(1, dr.getStartKm());
            pst.setInt(2, dr.getEndKm());
            pst.setInt(3, dr.getActualKm());
            pst.setInt(4, dr.getDailyId());

            pst.executeUpdate();
            flag = true;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return flag;
    }

    // ------------------------------ DELETE -----------------------------------

    public static boolean deleteDailyRoute(int dailyId) throws SQLException {

        flag = false;

        try {
            con = getDbConnection();

            pst = con.prepareStatement("DELETE FROM daily_route WHERE daily_id=?");
            pst.setInt(1, dailyId);

            pst.executeUpdate();
            flag = true;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return flag;
    }
//------------------------------------------END----------------------------------------------------------------------
    
    public static boolean isDateWithinQuotation(int vehicleId, String date) throws SQLException {
        con = getDbConnection();

        pst = con.prepareStatement(
            "SELECT * FROM quotation " +
            "WHERE vehicle_id = ? AND ? BETWEEN start_date AND end_date");

        pst.setInt(1, vehicleId);
        pst.setString(2, date);

        rs = pst.executeQuery();

        return rs.next();  // true = date is valid
    }

}
