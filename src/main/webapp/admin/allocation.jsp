<%@ include file="adminHeader.jsp"%>

<%@ page import="com.dao.OwnerDAO"%>
<%@ page import="com.dao.VehicleDAO"%>
<%@ page import="com.dao.DriverDAO"%>

<%@ page import="com.bean.OwnerBean"%>
<%@ page import="com.bean.VehicleBean"%>
<%@ page import="com.bean.DriverBean"%>

<%@ page import="java.util.List"%>

<%
String v = request.getParameter("v");
String caption = "";

if (v != null) {
    if (v.equals("1")) caption = "Driver is already allocated!";
    else if (v.equals("2")) caption = "Vehicle already has a driver!";
    else if (v.equals("3")) caption = "Allocation failed!";
    else if (v.equals("4")) caption = "Allocation successful!";
}
%>

<html>
<head>
<title>Vehicle Allocation</title>

<script>
function validateForm() {

    if (document.allocation.ownerId.value == "") {
        alert("Please select an Owner");
        return false;
    }

    if (document.allocation.vehicleId.value == "") {
        alert("Please select a Vehicle");
        return false;
    }

    if (document.allocation.driverId.value == "") {
        alert("Please select a Driver");
        return false;
    }

    if (document.allocation.location.value.trim() == "") {
        alert("Please enter Location");
        return false;
    }

    if (document.allocation.officer.value.trim() == "") {
        alert("Please enter Assigned Officer");
        return false;
    }

    return true;
}
</script>

</head>

<body>

<div class="form-container">

<h1>Vehicle Allocation</h1>

<div class="alert-msg"><%= caption %></div>

<form name="allocation" method="post" action="allocation.jsp">

    <label>Select Owner</label>
    <select name="ownerId" onchange="this.form.submit()">
        <option value="">-- Select Owner --</option>

        <%
            List<OwnerBean> owners = OwnerDAO.listOwners();
            String selectedOwner = request.getParameter("ownerId");
            for (OwnerBean ob : owners) {
        %>
        <option value="<%= ob.getOwnerId() %>"
            <%= (selectedOwner != null && selectedOwner.equals(String.valueOf(ob.getOwnerId()))) ? "selected" : "" %>>
            <%= ob.getFullName() %>
        </option>
        <% } %>
    </select>

    <label>Select Vehicle</label>
    <select name="vehicleId" onchange="this.form.submit()">
        <option value="">-- Select Vehicle --</option>

        <%
        if (selectedOwner != null && !selectedOwner.isEmpty()) {
                List<VehicleBean> vehicles = VehicleDAO.listVehiclesByOwner(Integer.parseInt(selectedOwner));
                for (VehicleBean vb : vehicles) {
        %>
        <option value="<%= vb.getVehicleId() %>" 
            <%= (String.valueOf(vb.getVehicleId()).equals(request.getParameter("vehicleId"))) ? "selected" : "" %>>
            <%= vb.getVehicleNo() %>
        </option>
        <% } } %>
    </select>

    <label>Select Driver</label>
    <select name="driverId">
        <option value="">-- Select Driver --</option>

        <%
        if (selectedOwner != null && !selectedOwner.isEmpty()) {
                List<DriverBean> drivers = DriverDAO.listUnallocatedDrivers(Integer.parseInt(selectedOwner));
                for (DriverBean db : drivers) {
        %>
        <option value="<%= db.getDriverId() %>"><%= db.getDriverName() %></option>
        <% } } %>
    </select>

    <label>Location</label>
    <input type="text" name="location">

    <label>Assigned Officer</label>
    <input type="text" name="officer">

    <input type="submit" formaction="allocationAction.jsp" onclick="return validateForm()" value="ASSIGN">
</form>

</div>

<%@ include file="../footer.html"%>

</body>
</html>
