<%@ include file="adminHeader.jsp"%>

<%@ page import="com.dao.DailyRouteDAO"%>
<%@ page import="com.bean.DailyRouteBean"%>
<%@ page import="java.util.List"%>

<%
    List<DailyRouteBean> list = DailyRouteDAO.listDailyRoutes();
    int i = 1;
%>

<h2>Daily Route Log</h2>

<div class="table-container">
<table class="styled-table">
<thead>
<tr>
    <th>SL No</th>
    <th>Vehicle No</th>
    <th>Date</th>
    <th>Start KM</th>
    <th>End KM</th>
    <th>Actual KM</th>
    <th>Edit</th>
    <th>Delete</th>
</tr>
</thead>

<tbody>
<% for(DailyRouteBean dr : list) { %>
<tr>
    <td><%= i++ %></td>
    <td><%= dr.getVehicleNo() %></td>
    <td><%= dr.getDate() %></td>
    <td><%= dr.getStartKm() %></td>
    <td><%= dr.getEndKm() %></td>
    <td><%= dr.getActualKm() %></td>

    <td>
        <a class="action-btn" href="dailyRouteEdit.jsp?DId=<%=dr.getDailyId()%>">
            Edit
        </a>
    </td>

    <td>
        <a class="action-btn delete" 
           href="dailyRouteDelete.jsp?DId=<%=dr.getDailyId()%>"
           onclick="return confirm('Delete this entry?');">
           Delete
        </a>
    </td>

</tr>
<% } %>
</tbody>
</table>
</div>

<%@ include file="../footer.html"%>
