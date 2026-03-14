<%@ include file="adminHeader.jsp"%>

<%@ page import="com.dao.VehicleDAO"%>
<%@ page import="com.bean.VehicleBean"%>
<%@ page import="java.util.List"%>

<%
    List<VehicleBean> vehicles = VehicleDAO.listVehicles();

	String v = request.getParameter("v");
	String caption = "";
	
	if (v != null) {
	    if (v.equals("1")) caption = "Please enter all fields!";
	    else if (v.equals("2")) caption = "End KM must be greater than Start KM!";
	    else if (v.equals("3")) caption = "Date is outside the quotation period!";
	    else if (v.equals("4")) caption = "Daily Route Saved Successfully!";
	    else if (v.equals("5")) caption = "Failed to save! Please try again.";
	}
%>

<script>
function validateRoute() {

    if (document.routeForm.vehicleId.value == "") {
        alert("Please select a Vehicle");
        return false;
    }

    if (document.routeForm.date.value == "") {
        alert("Please select a Date");
        return false;
    }

    if (document.routeForm.startKm.value == "") {
        alert("Please enter Start Kilometer");
        return false;
    }

    if (document.routeForm.endKm.value == "") {
        alert("Please enter End Kilometer");
        return false;
    }

    let s = parseInt(document.routeForm.startKm.value);
    let e = parseInt(document.routeForm.endKm.value);

    if (s < 0 || e < 0) {
        alert("Kilometer values cannot be negative");
        return false;
    }

    if (e < s) {
        alert("End Kilometer cannot be less than Start Kilometer");
        return false;
    }

    return true;
}
</script>

<div class="form-container">
<h2>Daily Route Entry</h2>

<form name="routeForm" method="post" action="dailyRouteAction.jsp" onsubmit="return validateRoute()">

    <label>Select Vehicle</label>
    <select name="vehicleId">
        <option value="">-- Select Vehicle --</option>
        <% for(VehicleBean vb : vehicles) { %>
            <option value="<%= vb.getVehicleId() %>">
                <%= vb.getVehicleNo() %>
            </option>
        <% } %>
    </select>

    <label>Date</label>
    <input type="date" name="date">

    <label>Start Kilometer</label>
    <input type="number" name="startKm">

    <label>End Kilometer</label>
    <input type="number" name="endKm">

    <input type="submit" value="SAVE">
</form>
 <div class="alert-msg"><%= caption %></div>
</div>

<%@ include file="../footer.html"%>
