<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>

<%@ include file="adminHeader.jsp"%>

<%@ page import="com.dao.VehicleDAO" %>
<%@ page import="com.dao.BillingMasterDAO" %>
<%@ page import="com.dao.BillingHistoryDAO" %>

<%@ page import="com.bean.VehicleBean" %>
<%@ page import="com.bean.BillingMasterBean" %>
<%@ page import="com.bean.BillingHistoryBean" %>

<%@ page import="java.util.*" %>

<%
    String v = request.getParameter("v");
    String caption = "";

    if (v != null) {
        if (v.equals("1")) caption = "Payment Saved Successfully!";
        else if (v.equals("2")) caption = "Bill Generated Successfully!";
        else if (v.equals("3")) caption = "Error! Please try again!";
    }

    List<VehicleBean> vehicles = VehicleDAO.listVehicles();

    String vehicleIdParam = request.getParameter("vehicleId");

    BillingMasterBean bill = null;

    if (vehicleIdParam != null && !vehicleIdParam.equals("")) {

        int vid = Integer.parseInt(vehicleIdParam);

        // Always recalculate bill or load existing
        bill = BillingMasterDAO.calculateBilling(vid);
        BillingMasterDAO.saveOrUpdateBill(bill);

        bill = BillingMasterDAO.getBillByVehicleId(vid);
    }

%>

<!DOCTYPE html>
<html>
<head>
<title>Billing</title>
</head>

<body>

<!-- ===================== VEHICLE SELECTION ===================== -->
<div class="form-container">

    <h1>Billing</h1>

    <div class="alert-msg"><%= caption %></div>

    <form method="get" action="billing.jsp">

        <label>Select Vehicle</label>
        <select name="vehicleId" onchange="this.form.submit()">
            <option value="">-- Select Vehicle --</option>

            <% for (VehicleBean vb : vehicles) { %>
                <option value="<%= vb.getVehicleId() %>"
                <% if (vehicleIdParam != null && vb.getVehicleId() == Integer.parseInt(vehicleIdParam)) { %>
                    selected
                <% } %>>
                    <%= vb.getVehicleNo() %> - <%= vb.getVehicleName() %>
                </option>
            <% } %>
        </select>

    </form>

</div>


<% if (bill != null) { %>

<!-- ===================== BILL SUMMARY + PAYMENT (ONE BOX) ===================== -->
<div class="form-container">

    <h1>Billing Summary</h1>

    <table class="styled-table">
        <tbody>
            <tr><th>Total KM</th><td><%= bill.getTotalKm() %></td></tr>
            <tr><th>Rate per KM</th><td><%= bill.getRatePerKm() %></td></tr>
            <tr><th>KM Amount</th><td><%= bill.getKmAmount() %></td></tr>
            <tr><th>Rent</th><td><%= bill.getRentAmount() %></td></tr>
            <tr><th>Approved Expense</th><td><%= bill.getApprovedExpense() %></td></tr>

            <tr><th><b>Total Bill Amount</b></th><td><%= bill.getTotalDue() %></td></tr>
            <tr><th>Paid So Far</th><td><%= bill.getTotalPaid() %></td></tr>
            <tr><th>Balance</th><td><%= bill.getBalance() %></td></tr>
        </tbody>
    </table>

    <br><br>

    <h1>Make Payment</h1>

    <form method="post" action="billingAction.jsp">

        <input type="hidden" name="billingId" value="<%= bill.getBillingId() %>">
        <input type="hidden" name="vehicleId" value="<%= bill.getVehicleId() %>">

        <label>Enter Payment Amount</label>
        <input type="number" name="amount" required>

        <label>Payment Date</label>
        <input type="date" name="date" required>

        <input type="submit" value="SAVE PAYMENT">

    </form>

</div>

<% } %>

<%@ include file="../footer.html"%>

</body>
</html>
