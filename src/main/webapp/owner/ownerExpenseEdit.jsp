<%@ include file="ownerHeader.jsp" %>

<%@ page import="com.dao.ExpenseDAO" %>
<%@ page import="com.bean.ExpenseBean" %>

<%
    int eid = Integer.parseInt(request.getParameter("eid"));
    ExpenseBean eb = ExpenseDAO.fetchExpenseById(eid);
%>

<div class="form-container">
<h2>Edit Expense</h2>

<form method="post" action="ownerExpenseEditAction.jsp">

    <input type="hidden" name="expenseId" value="<%= eb.getExpenseId() %>">

    <label>Date</label>
    <input type="date" name="date" value="<%= eb.getDate() %>" required>

    <label>Category</label>
    <select name="category" required>
        <option value="repair" <%= eb.getCategory().equals("repair") ? "selected" : "" %>>Repair</option>
        <option value="accidental" <%= eb.getCategory().equals("accidental") ? "selected" : "" %>>Accidental Damage</option>
    </select>

    <label>Total Cost</label>
    <input type="number" name="amount" step="0.01" value="<%= eb.getAmount() %>" required>

    <input type="submit" value="UPDATE">

</form>
</div>

<%@ include file="../footer.html" %>
