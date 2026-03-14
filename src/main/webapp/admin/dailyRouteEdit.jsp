<%@ include file="adminHeader.jsp"%>

<%@ page import="com.dao.DailyRouteDAO"%>
<%@ page import="com.dao.VehicleDAO"%>
<%@ page import="com.bean.DailyRouteBean"%>
<%@ page import="com.bean.VehicleBean"%>
<%@ page import="java.util.List"%>

<%
    int id = Integer.parseInt(request.getParameter("DId"));
    DailyRouteBean dr = DailyRouteDAO.fetchRouteById(id);

    List<VehicleBean> vehicles = VehicleDAO.listVehicles();
%>

<div class="form-container">
<h2>Edit Daily Route</h2>

<form method="post" action="dailyRouteEditAction.jsp">

    <input type="hidden" name="dailyId" value="<%=dr.getDailyId()%>">

    <label>Select Vehicle</label>
    <select name="vehicleId">
        <% for(VehicleBean vb : vehicles) { %>
            <option value="<%=vb.getVehicleId()%>"
                <%= (vb.getVehicleId() == dr.getVehicleId()) ? "selected" : "" %>>
                <%= vb.getVehicleNo() %>
            </option>
        <% } %>
    </select>

    <label>Date</label>
    <input type="date" name="date" value="<%=dr.getDate()%>">

    <label>Start Kilometer</label>
    <input type="number" name="startKm" value="<%=dr.getStartKm()%>">

    <label>End Kilometer</label>
    <input type="number" name="endKm" value="<%=dr.getEndKm()%>">

    <input type="submit" value="UPDATE">
</form>
</div>

<%@ include file="../footer.html"%>
