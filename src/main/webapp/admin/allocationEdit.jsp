<%@ include file="adminHeader.jsp"%>

<%@ page import="com.dao.AllocationDAO"%>
<%@ page import="com.dao.OwnerDAO"%>
<%@ page import="com.dao.VehicleDAO"%>
<%@ page import="com.dao.DriverDAO"%>

<%@ page import="com.bean.AllocationBean"%>
<%@ page import="com.bean.OwnerBean"%>
<%@ page import="com.bean.VehicleBean"%>
<%@ page import="com.bean.DriverBean"%>

<%@ page import="java.util.List"%>

<%
    int id = Integer.parseInt(request.getParameter("AId"));
    AllocationBean ab = AllocationDAO.fetchAllocationById(id);

    // Load lists
    List<OwnerBean> owners = OwnerDAO.listOwners();
    int selectedOwner = AllocationDAO.getOwnerIdByVehicle(ab.getVehicleId());   // NEW helper method

    List<VehicleBean> vehicles = VehicleDAO.listVehiclesByOwner(selectedOwner);
    List<DriverBean> drivers  = DriverDAO.listApprovedDrivers(selectedOwner);  // Only approved drivers
%>

<h2>Edit Allocation</h2>

<div class="form-container">

<form method="post" action="allocationEditAction.jsp">

    <!-- Hidden ID -->
    <input type="hidden" name="locationId" value="<%=ab.getLocationId()%>">

    <!-- OWNER DROPDOWN -->
    <label>Select Owner</label>
    <select name="ownerId" onchange="this.form.submit()">
        <option value="">-- Select Owner --</option>

        <% for(OwnerBean ob : owners) { %>
            <option value="<%= ob.getOwnerId() %>"
                <%= (ob.getOwnerId() == selectedOwner) ? "selected" : "" %>>
                <%= ob.getFullName() %>
            </option>
        <% } %>
    </select>

    <!-- VEHICLE DROPDOWN -->
    <label>Select Vehicle</label>
    <select name="vehicleId">
        <% for(VehicleBean vb : vehicles) { %>
            <option value="<%= vb.getVehicleId() %>"
                <%= (vb.getVehicleId() == ab.getVehicleId()) ? "selected" : "" %>>
                <%= vb.getVehicleNo() %>
            </option>
        <% } %>
    </select>

    <!-- DRIVER DROPDOWN -->
    <label>Select Driver</label>
    <select name="driverId">
        <% for(DriverBean db : drivers) { %>
            <option value="<%= db.getDriverId() %>"
                <%= (db.getDriverId() == ab.getDriverId()) ? "selected" : "" %>>
                <%= db.getDriverName() %>
            </option>
        <% } %>
    </select>

    <!-- LOCATION -->
    <label>Location</label>
    <input type="text" name="location" value="<%=ab.getLocationName()%>">

    <!-- OFFICER -->
    <label>Assigned Officer</label>
    <input type="text" name="officer" value="<%=ab.getAssignedOfficer()%>">

    <!-- SUBMIT -->
    <input type="submit" value="UPDATE">
</form>

</div>

<%@ include file="../footer.html"%>
