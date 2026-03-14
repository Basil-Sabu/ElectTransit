<%@ include file="ownerHeader.jsp" %>

<%@ page import="com.dao.ExpenseDAO" %>
<%@ page import="com.bean.ExpenseBean" %>
<%@ page import="java.util.List" %>

<%
    int ownerId = (int) session.getAttribute("ownerId");
    List<ExpenseBean> list = ExpenseDAO.listExpensesByOwner(ownerId);

    String v = request.getParameter("v");
    String caption = "";

    if (v != null) {
        if (v.equals("4")) caption = "Expense Updated Successfully!";
        else if (v.equals("5")) caption = "Expense Deleted Successfully!";
    }
%>

<div class="table-container">
<h2>Your Expenses</h2>

<div class="alert-msg"><%= caption %></div>

<table class="styled-table">
<thead>
<tr>
    <th>SL No</th>
    <th>Vehicle</th>
    <th>Driver</th>
    <th>Date</th>
    <th>Category</th>
    <th>Amount</th>
    <th>Status</th>
    <th>Edit</th>
    <th>Delete</th>
</tr>
</thead>

<tbody>
<%
    int i = 1;
    for (ExpenseBean eb : list) {
%>
<tr>
    <td><%= i++ %></td>
    <td><%= eb.getVehicleNo() %></td>
    <td><%= eb.getDriverName() %></td>
    <td><%= eb.getDate() %></td>
    <td><%= eb.getCategory() %></td>
    <td><%= eb.getAmount() %></td>
    <td><%= eb.getStatus() %></td>

    <td><a class="action-btn" href="ownerExpenseEdit.jsp?eid=<%= eb.getExpenseId() %>">Edit</a></td>

    <td>
        <a class="action-btn delete" 
           href="ownerExpenseDelete.jsp?eid=<%= eb.getExpenseId() %>"
           onclick="return confirm('Delete this expense?');">
           Delete
        </a>
    </td>
</tr>
<% } %>
</tbody>
</table>

</div>

<%@ include file="../footer.html" %>
