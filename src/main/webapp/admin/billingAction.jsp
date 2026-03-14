<%@ page import="java.sql.*" %>
<%@ page import="com.dao.BillingHistoryDAO" %>
<%@ page import="com.dao.BillingMasterDAO" %>

<%
    try {
        // ---------------- RECEIVE VALUES ----------------
        int billingId = Integer.parseInt(request.getParameter("billingId"));
        int vehicleId = Integer.parseInt(request.getParameter("vehicleId"));
        double amount = Double.parseDouble(request.getParameter("amount"));
        String date = request.getParameter("date");

        // ----------------  INSERT PAYMENT HISTORY ----------------
        boolean saved = BillingHistoryDAO.insertPayment(billingId, amount, date);

        if (saved) {
            // ---------------- UPDATE BILLING MASTER ----------------
            BillingMasterDAO.updateBillingAfterPayment(billingId, amount);

            // redirect  v=1 (payment saved)
            response.sendRedirect("billing.jsp?vehicleId=" + vehicleId + "&v=1");
        } else {
            // redirect  v=3 (error)
            response.sendRedirect("billing.jsp?vehicleId=" + vehicleId + "&v=3");
        }

    } catch (Exception e) {
        e.printStackTrace();
        response.sendRedirect("billing.jsp?v=3");
    }
%>
