<%@ include file="adminHeader.jsp"%>
    
 <%@ page import= "com.bean.VehicleBean"%>
<%@ page import= "com.dao.VehicleDAO"%>
<%@ page import= "java.util.List"%>
<%@ page import= "java.util.ArrayList"%>    
  
  <%
    List<VehicleBean> list = VehicleDAO.listVehicles();   // <-- LIST COMES FROM HERE
%>  

<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>

	<div class="table-container">
<h2>Vehicle List</h2>

<table class="styled-table">
    <thead>
        <tr>
            <th>ID</th>
            <th>Vehicle No</th>
            <th>Vehicle Name</th>
            <th>Vehicle Type</th>
            <th>Edit</th>
            <th>Delete</th>
        </tr>
    </thead>

    <tbody>
    <% for(VehicleBean ob : list) { %>
        <tr>
            <td><%= ob.getVehicleId() %></td>
            <td><%= ob.getVehicleNo() %></td>
            <td><%= ob.getVehicleName() %></td>
            <td><%= ob.getVehicleType() %></td>
           

            <td><a class="action-btn" href="vehicleEdit.jsp?VId=<%= ob.getVehicleId() %>">Edit</a></td>
            <td><a class="action-btn delete" href="vehicleDelete.jsp?VId=<%= ob.getVehicleId() %>" onclick="return confirm('Delete?');">Delete</a></td>
        </tr>
    <% } %>
    </tbody>
</table>
</div>

<%@ include file="../footer.html"%>