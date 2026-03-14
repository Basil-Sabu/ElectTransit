<%@ include file="adminHeader.jsp" %>

<%@ page import="com.dao.ExpenseDAO" %>
<%@ page import="com.bean.ExpenseBean" %>
<%@ page import="java.util.List" %>

<%
    List<ExpenseBean> list = ExpenseDAO.listAllExpenses();
    int i = 1;

    String v = request.getParameter("v");
    String caption = "";

    if (v != null) {
        if (v.equals("1")) caption = "Expense Approved!";
        else if (v.equals("2")) caption = "Expense Rejected!";
        else if (v.equals("3")) caption = "Operation Failed!";
    }
%>

<h2>All Expense Requests</h2>

<div class="caption"><%= caption %></div>

<div class="table-container">
<table class="styled-table">

<thead>
<tr>
    <th>SL No</th>
    <th>Owner</th>
    <th>Vehicle No</th>
    <th>Driver</th>
    <th>Date</th>
    <th>Category</th>
    <th>Amount</th>
    <th>Status</th>
    <th>Approve</th>
    <th>Reject</th>
</tr>
</thead>

<tbody>
<% for (ExpenseBean eb : list) { %>
<tr>
    <td><%= i++ %></td>
    <td><%= eb.getOwnerName() %></td>
    <td><%= eb.getVehicleNo() %></td>
    <td><%= eb.getDriverName() %></td>
    <td><%= eb.getDate() %></td>
    <td><%= eb.getCategory() %></td>
    <td><%= eb.getAmount() %></td>
    <td>
        <% if(eb.getStatus().equals("pending")) { %>
            <span style="color: orange; font-weight: bold;">Pending</span>
        <% } else if(eb.getStatus().equals("approved")) { %>
            <span style="color: green; font-weight: bold;">Approved</span>
        <% } else { %>
            <span style="color: red; font-weight: bold;">Rejected</span>
        <% } %>
    </td>

    <!-- APPROVE BUTTON -->
    <td>
        <a class="action-btn"
           href="expenseApprove.jsp?eid=<%= eb.getExpenseId() %>">
           Approve
        </a>
    </td>

    <!-- REJECT BUTTON -->
    <td>
        <a class="action-btn delete"
           href="expenseReject.jsp?eid=<%= eb.getExpenseId() %>"
           onclick="return confirm('Reject this expense?');">
           Reject
        </a>
    </td>

</tr>
<% } %>
</tbody>

</table>
</div>

<%@ include file="../footer.html" %>
