<%@ include file="ownerHeader.jsp" %>

<%@ page import="com.dao.AllocationDAO" %>
<%@ page import="com.bean.AllocationBean" %>
<%@ page import="java.util.List" %>

<%
    int ownerId = (int) session.getAttribute("ownerId");
    List<AllocationBean> allocList = AllocationDAO.listAllocationsByOwner(ownerId);

    String v = request.getParameter("v");
    String caption = "";

    if (v != null) {
        if (v.equals("1")) caption = "Expense Added Successfully!";
        else if (v.equals("2")) caption = "Please Try Again!";
        else if (v.equals("3")) caption = "Invalid Vehicle!";
        else if (v.equals("6")) caption = "Date is Outside Quotation Period!";
        else if (v.equals("7")) caption = "Duplicate Expense Exists!";
    }
%>

<script>
function validateExpense() {

    if (document.expForm.locationId.value === "") {
        alert("Please select a vehicle");
        return false;
    }
    if (document.expForm.date.value === "") {
        alert("Please select a valid date");
        return false;
    }
    if (document.expForm.category.value === "") {
        alert("Please select a category");
        return false;
    }
    if (document.expForm.amount.value === "" || isNaN(document.expForm.amount.value)) {
        alert("Please enter a valid amount");
        return false;
    }

    return true;
}
</script>

<div class="form-container">
<h2>Add Expense</h2>

<form name="expForm" method="post" action="ownerExpenseAction.jsp">

    <label>Select Vehicle</label>
    <select name="locationId" required>
        <option value="">-- Select Vehicle --</option>
        <% for (AllocationBean ab : allocList) { %>
        <option value="<%= ab.getLocationId() %>">
            <%= ab.getVehicleNo() %> - <%= ab.getDriverName() %>
        </option>
        <% } %>
    </select>

    <label>Date</label>
    <input type="date" name="date" required>

    <label>Expense Category</label>
    <select name="category" required>
        <option value="">-- Select Category --</option>
        <option value="repair">Repair</option>
        <option value="accidental">Accidental Damage</option>
    </select>

    <label>Total Cost</label>
    <input type="number" name="amount" step="0.01" required>

    <input type="submit" value="SAVE" onclick="return validateExpense()">

</form>

<div class="alert-msg"><%= caption %></div>
</div>

<%@ include file="../footer.html" %>
