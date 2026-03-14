<%@ page import="com.bean.VehicleBean"%>
<%@ page import="com.dao.VehicleDAO"%>
<%@ page import="com.dao.OwnerDAO"%>
<%@ page import="com.bean.OwnerBean"%>
<%@ page import="java.util.*" %>

<%
    int id = Integer.parseInt(request.getParameter("VId"));
    VehicleBean vb = VehicleDAO.fetchVehicleById(id);

    List<OwnerBean> owners = OwnerDAO.listOwners();
%>

<%@ include file="adminHeader.jsp" %>

<div class="form-container">
<h1>Edit Vehicle</h1>

<form method="post" action="vehicleEditAction.jsp">

    <input type="hidden" name="VehicleId" value="<%= vb.getVehicleId() %>">

    <label>Select Owner</label>
    <select name="OwnerId">
        <% for (OwnerBean ob : owners) { %>
            <option value="<%= ob.getOwnerId() %>"
                <%= (ob.getOwnerId() == vb.getOwnerId()) ? "selected" : "" %>>
                <%= ob.getFullName() %>
            </option>
        <% } %>
    </select>

    <label>Vehicle No</label>
    <input type="text" name="VehicleNo" value="<%= vb.getVehicleNo() %>">

    <label>Vehicle Name</label>
    <input type="text" name="VehicleName" value="<%= vb.getVehicleName() %>">

    <label>Vehicle Type</label>
    <input type="text" name="VehicleType" value="<%= vb.getVehicleType() %>">

    <input type="submit" value="UPDATE">

</form>

</div>

<%@ include file="../footer.html" %>
