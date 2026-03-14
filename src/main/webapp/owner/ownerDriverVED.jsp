<%@ include file="ownerHeader.jsp"%>

<%@ page import="com.bean.DriverBean" %>
<%@ page import="com.dao.DriverDAO" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.ArrayList" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Driver List</title>
</head>
<body>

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
                <th>Edit</th>
                <th>Delete</th>
            </tr>
        </thead>

        <tbody>
        <%
        
            int i = 1;
        	int ownerId=(int)session.getAttribute("ownerId");
            List<DriverBean> list = DriverDAO.listDrivers(ownerId);
            for (DriverBean bean : list) {
        %>
            <tr>
                <td><%= i++ %></td>
                <td><%= bean.getDriverName() %></td>
                <td><%= bean.getDriverContact() %></td>
                <td><%= bean.getAadharNo() %></td>
                <td><%= bean.getStatus() %></td>

                <td>
                    <a class="action-btn" href="ownerDriverEdit.jsp?DrId=<%=bean.getDriverId()%>">
                        Edit
                    </a>
                </td>

                <td>
                    <a class="action-btn delete" 
                       href="ownerDriverDelete.jsp?DrId=<%=bean.getDriverId()%>"
                       onclick="return confirm('Are you sure you want to delete this driver?');">
                       Delete
                    </a>
                </td>
            </tr>
        <%
            }
        %>
        </tbody>
    </table>
</div>

</body>
</html>
