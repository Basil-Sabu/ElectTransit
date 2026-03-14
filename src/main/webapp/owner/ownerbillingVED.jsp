<%@ include file="ownerHeader.jsp"%>
<%@ page import="com.bean.BillingHistoryBean" %>
<%@ page import="com.bean.BillingMasterBean" %>
<%@ page import="com.dao.BillingHistoryDAO" %>
<%@ page import="com.dao.BillingMasterDAO" %>
<%@ page import="com.dao.VehicleDAO" %>
<%@ page import="com.bean.VehicleBean" %>
<%@ page import= "java.util.List"%>
<%@ page import= "java.util.ArrayList"%>

<%
    String veh = request.getParameter("vehicleId");
    BillingMasterBean bill = null;
    List<BillingHistoryBean> historyList = null;

    if (veh != null && !veh.equals("")) {
        int vid = Integer.parseInt(veh);

        bill = BillingMasterDAO.getBillByVehicleId(vid);
        historyList = BillingHistoryDAO.listPayments(bill.getBillingId());
    }
%>
<div class="form-container">

    <h1>Billing Details</h1>

    <form method="get" action="ownerbillingVED.jsp">

        <label>Select Vehicle</label>
        <select name="vehicleId" onchange="this.form.submit()">
            <option value="">-- Select Vehicle --</option>

            <% 
                List<VehicleBean> vList = VehicleDAO.listVehicles();
                String selectedVid = request.getParameter("vehicleId");

                for (VehicleBean v : vList) { 
            %>
                <option value="<%= v.getVehicleId() %>"
                    <%= (selectedVid != null && selectedVid.equals("" + v.getVehicleId())) 
                        ? "selected" : "" %>>
                    <%= v.getVehicleNo() %> - <%= v.getVehicleName() %>
                </option>
            <% } %>

        </select>

    </form>

</div>

<br>

<!-- ================= BILLING PAGE ================= -->
<div class="table-container">

<% if (bill != null) { %>

    <!-- ================= BILLING SUMMARY ================= -->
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
                <td><b>Vehicle No</b></td>
                <td><%= VehicleDAO.fetchVehicleById(bill.getVehicleId()).getVehicleNo() %></td>
            </tr>

            <tr>
                <td><b>Total Bill Amount</b></td>
                <td>Rs. <b><%= bill.getTotalDue() %></b></td>
            </tr>

            <tr>
                <td><b>Total Paid</b></td>
                <td>Rs. <%= bill.getTotalPaid() %></td>
            </tr>

            <tr>
                <td><b>Balance</b></td>
                <td style="color:red;">Rs. <b><%= bill.getBalance() %></b></td>
            </tr>
        </tbody>
    </table>

    <br>

    <!-- ================= PAYMENT HISTORY ================= -->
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

<% } else { %>

    <h3 style="color:red; text-align:center;">Please select a vehicle to view billing details.</h3>

<% } %>

</div>

<%@ include file="../footer.html"%>
