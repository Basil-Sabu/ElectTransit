<%@ include file="adminHeader.jsp"%>

<%@ page import="com.bean.QuotationBean"%>
<%@ page import="com.dao.QuotationDAO"%>
<%@ page import="java.util.List"%>

<%
    List<QuotationBean> list = QuotationDAO.listQuotations();
    int i = 1;   // <-- SERIAL NUMBER STARTS FROM 1
%>

<html>
<head>
<meta charset="ISO-8859-1">
<title>Quotation List</title>
</head>
<body>

<div class="table-container">

<h2>Quotation List</h2>

<table class="styled-table">
    <thead>
        <tr>
            <th>SL No</th>
            <th>Owner Name</th>
            <th>Vehicle No</th>
            <th>Start Date</th>
            <th>End Date</th>
            <th>Rent Amount</th>
            <th>Edit</th>
            <th>Delete</th>
        </tr>
    </thead>

    <tbody>
    <% for(QuotationBean qb : list) { %>
        <tr>
            <td><%= i++ %></td>   <!-- SERIAL NUMBER -->

            <td><%= qb.getOwnerName() %></td>
            <td><%= qb.getVehicleNo() %></td>
            <td><%= qb.getStartDate() %></td>
            <td><%= qb.getEndDate() %></td>
            <td><%= qb.getRentAmount() %></td>

            <td>
                <a class="action-btn" 
                   href="quotationEdit.jsp?QId=<%= qb.getQuotationId() %>">Edit</a>
            </td>

            <td>
                <a class="action-btn delete" 
                   href="quotationDelete.jsp?QId=<%= qb.getQuotationId() %>" 
                   onclick="return confirm('Delete this quotation?');">
                   Delete
                </a>
            </td>
        </tr>
    <% } %>
    </tbody>
</table>

</div>

<%@ include file="../footer.html"%>

</body>
</html>
