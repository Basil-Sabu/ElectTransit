<%@ include file="adminHeader.jsp"%>

<%@ page import="com.dao.AllocationDAO"%>
<%@ page import="com.bean.AllocationBean"%>
<%@ page import="java.util.List"%>

<%
List<AllocationBean> list = AllocationDAO.listAllocations();
int i = 1;
%>

<h2>Allocated Vehicles</h2>

<div class="table-container">

<table class="styled-table">
<thead>
<tr>
    <th>SL No</th>
    <th>Owner</th>
    <th>Vehicle No</th>
    <th>Driver Name</th>
    <th>Location</th>
    <th>Officer</th>
    <th>Edit</th>
    <th>Delete</th>
</tr>
</thead>

<tbody>
<% for (AllocationBean ab : list) { %>
<tr>
    <td><%= i++ %></td>
    <td><%= ab.getOwnerName() %></td>
    <td><%= ab.getVehicleNo() %></td>
    <td><%= ab.getDriverName() %></td>
    <td><%= ab.getLocationName() %></td>
    <td><%= ab.getAssignedOfficer() %></td>

    <!-- Styled Buttons -->
    <td><a class="action-btn" href="allocationEdit.jsp?AId=<%=ab.getLocationId()%>">Edit</a></td>

    <td>
        <a class="action-btn delete" 
           href="allocationDelete.jsp?AId=<%=ab.getLocationId()%>" 
           onclick="return confirm('Delete allocation?');">
           Delete
        </a>
    </td>
</tr>
<% } %>
</tbody>
</table>

</div>

<%@ include file="../footer.html"%>
