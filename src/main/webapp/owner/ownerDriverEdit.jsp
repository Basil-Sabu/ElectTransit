<%@ include file="ownerHeader.jsp" %>

<%@ page import="com.bean.DriverBean" %>
<%@ page import="com.dao.DriverDAO" %>

<%
    int driverId = Integer.parseInt(request.getParameter("DrId"));
    DriverBean bean = new DriverBean();
    bean.setDriverId(driverId);

    DriverBean dbDriver = DriverDAO.fetchDriverById(bean);
%>

<div class="form-container">
<h1>Edit Driver</h1>

<form method="post" action="ownerDriverEditAction.jsp">

    <input type="hidden" name="DriverId" value="<%= dbDriver.getDriverId() %>" />

    <label>Driver Name</label>
    <input type="text" name="DriverName" value="<%= dbDriver.getDriverName() %>" required>

    <label>Phone No</label>
    <input type="text" name="DriverPhone" value="<%= dbDriver.getDriverContact() %>" required>

    <label>Aadhar No</label>
    <input type="text" name="DriverAadhar" value="<%= dbDriver.getAadharNo() %>" required>

    <input type="submit" value="UPDATE">
</form>
</div>

<%@ include file="../footer.html" %>
