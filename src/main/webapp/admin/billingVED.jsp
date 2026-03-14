<%@ include file="adminHeader.jsp" %>

<%@ page import="com.bean.VehicleBean" %>
<%@ page import="com.dao.VehicleDAO" %>
<%@ page import="com.bean.BillingMasterBean" %>
<%@ page import="com.dao.BillingMasterDAO" %>
<%@ page import="com.bean.BillingHistoryBean" %>
<%@ page import="com.dao.BillingHistoryDAO" %>
<%@ page import="java.util.*" %>

<%
    List<VehicleBean> vehicles = VehicleDAO.listVehicles();

    String vidParam = request.getParameter("vehicleId");
    BillingMasterBean bill = null;
    List<BillingHistoryBean> historyList = null;

    if (vidParam != null && !vidParam.equals("")) {
        int vid = Integer.parseInt(vidParam);

        bill = BillingMasterDAO.getBillByVehicleId(vid);

        if (bill != null) {
            historyList = BillingHistoryDAO.listPayments(bill.getBillingId());
        }
    }
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>:: Billing Details ::</title>
</head>

<body>

<!-- =================== SELECT VEHICLE =================== -->
<div class="form-container">
    <h1>Billing Details</h1>

    <form method="get" action="billingVED.jsp">
        <label>Select Vehicle</label>

        <select name="vehicleId" onchange="this.form.submit()">
            <option value="">-- Select Vehicle --</option>

            <% 
                for (VehicleBean vb : vehicles) { 
            %>
                <option value="<%= vb.getVehicleId() %>"
                    <%= (vidParam != null && vb.getVehicleId() == Integer.parseInt(vidParam)) 
                          ? "selected" : "" %>>
                    <%= vb.getVehicleNo() %> - <%= vb.getVehicleName() %>
                </option>
            <% } %>

        </select>
    </form>
</div>

<br>

<!-- =================== WHEN NO VEHICLE SELECTED =================== -->
<% if (bill == null) { %>

<div class="table-container">
    <h2 style="text-align:center; color:red;">Please select a vehicle to view billing details.</h2>
</div>

<%@ include file="../footer.html" %>
</body>
</html>
<%
    return;
} 
%>

<!-- =================== BILLING SUMMARY =================== -->
<div class="table-container">

    <h2>Billing Summary</h2>

    <table class="styled-table">
        <thead>
            <tr>
                <th>Field</th>
                <th>Value</th>
            </tr>
        </thead>

        <tbody>
            <tr>
                <td>Vehicle No</td>
                <td><%= VehicleDAO.fetchVehicleById(bill.getVehicleId()).getVehicleNo() %></td>
            </tr>

            <tr>
                <td>Total Bill Amount</td>
                <td><b>Rs. <%= bill.getTotalDue() %></b></td>
            </tr>

            <tr>
                <td>Total Paid</td>
                <td>Rs. <%= bill.getTotalPaid() %></td>
            </tr>

            <tr>
                <td>Balance</td>
                <td style="color:red;"><b>Rs. <%= bill.getBalance() %></b></td>
            </tr>
        </tbody>
    </table>
</div>

<br>

<!-- =================== PAYMENT HISTORY =================== -->
<div class="table-container">

    <h2>Payment History</h2>

    <table class="styled-table">
        <thead>
            <tr>
                <th>SL No</th>
                <th>Paid Amount</th>
                <th>Paid Date</th>
            </tr>
        </thead>

        <tbody>
        <% 
            if (historyList != null && historyList.size() > 0) {
                int sl = 1;
                for (BillingHistoryBean bh : historyList) {
        %>
            <tr>
                <td><%= sl++ %></td>
                <td>Rs. <%= bh.getPaidAmount() %></td>
                <td><%= bh.getPaidDate() %></td>
            </tr>
        <% 
                }
            } else { 
        %>
            <tr>
                <td colspan="3" style="text-align:center; color:red;">
                    No payments found for this vehicle.
                </td>
            </tr>
        <% } %>
        </tbody>

    </table>

</div>

<%@ include file="../footer.html" %>


