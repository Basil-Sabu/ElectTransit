<%@ include file="adminHeader.jsp"%>
    
    <%@ page import= "com.bean.OwnerBean"%>
	<%@ page import= "com.dao.OwnerDAO"%>
	<%@ page import="com.bean.DriverBean" %>
	<%@ page import="com.dao.DriverDAO" %>
	<%@ page import= "java.util.List"%>
	<%@ page import= "java.util.ArrayList"%>

	
	<%

List<OwnerBean> ownerlst=OwnerDAO.listOwners();


%>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>:: Driver ::</title>


</head>

<body>

	
	<div class="form-container">

    <h1>Driver Details</h1>

    <form method="get" action="driverVED.jsp"> <!--get--- The page can reload and still know which owner was selected.

											We can read the parameter using request.getParameter("OwnerId"). -->

        <label>Select Owner</label>
        <select name="OwnerId" onchange="this.form.submit()">
    <option value="">-- Select Owner --</option>

    <%
        String selectedOwner = request.getParameter("OwnerId"); 
        for (OwnerBean ob : ownerlst) {
    %>

        <option value="<%= ob.getOwnerId() %>"
            <%= (selectedOwner != null && selectedOwner.equals("" + ob.getOwnerId())) 
                 ? "selected" 
                 : "" 
            %>>
            <!-- name="ownerId---When this form is submitted, send the selected value under the key OwnerId.
        	If user selects owner with ID = 5, then browser sends: OwnerId=5
        	This is why we can read it in JSP: String ownerId = request.getParameter("OwnerId");-->
            <%= ob.getFullName() %>
        </option>

    <% } %>
</select>

    </form>
</div>



<div class="table-container">
    <h2>Driver Details</h2>

    <table class="styled-table">
        <thead>
            <tr>
                <th>SL No</th>
                <th>Driver Name</th>
                <th>Phone No</th>
                <th>Aadhar No</th>
                <th>Status</th>
                <th>Action</th>
          
            </tr>
        </thead>

        <tbody>
<%
    int i = 1;
    String oid = request.getParameter("OwnerId"); // since the page reload when we select the owner id we get here

    if (oid != null && !oid.equals("")) {
        int ownerId = Integer.parseInt(oid);
        List<DriverBean> list = DriverDAO.listDrivers(ownerId);

        for (DriverBean bean : list) {
%>
            <tr>
    <td><%= i++ %></td>
    <td><%= bean.getDriverName() %></td>
    <td><%= bean.getDriverContact() %></td>
    <td><%= bean.getAadharNo() %></td>

    <td>
        <%= bean.getStatus() %>
    </td>

    <td>
        <% if(bean.getStatus().equals("pending")) { %>
            <a class="action-btn" href="driverApprove.jsp?driverId=<%= bean.getDriverId() %>">Approve</a>
            <a class="action-btn delete" href="driverReject.jsp?driverId=<%= bean.getDriverId() %>">Reject</a>
        <% } else { %>
            <span style="color:green;"><%= bean.getStatus() %></span>
        <% } %>
    </td>
</tr>

<%
        }
    } else {
%>
        <tr><td colspan="5">Please select an owner to view drivers.</td></tr>
<%
    }
%>
</tbody>

    </table>
</div>

</body>


	

<%@ include file="../footer.html"%>
