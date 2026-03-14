<%@ include file="adminHeader.jsp"%>

<%@ page import="com.bean.QuotationBean"%>
<%@ page import="com.dao.QuotationDAO"%>
<%@ page import="java.util.List"%>
<%@ page import="java.util.ArrayList"%>

<%
	String v = request.getParameter("v");
	String caption = "";

	if (v != null) {
    	if (v.equals("1")) caption = "Quotation Already Exists!";
    	else if (v.equals("2")) caption = "Quotation Inserted Successfully!";
    	else if (v.equals("3")) caption = "Insert Failed! Try Again!";
	}

%>

<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>:: Quotation ::</title>

<script>
function valForm() {

    if (document.quotation.vehicleId.value == "") {
        alert("Please select a Vehicle");
        return false;
    }

    if (document.quotation.startDate.value == "") {
        alert("Please select Start Date");
        return false;
    }

    if (document.quotation.endDate.value == "") {
        alert("Please select End Date");
        return false;
    }

    if (document.quotation.rentAmount.value == "") {
        alert("Please enter Rent Amount");
        return false;
    }

    return true;
}
</script>

</head>

<body>

<div class="form-container">

    <h1>Quotation Details</h1>

  <form name="quotation" method="post" action="quotationAction.jsp" onsubmit="return valForm()">


        <label>Select Vehicle</label>
        <select name="vehicleId">
    <option value="">-- Select Vehicle --</option>

    <%
        List<QuotationBean> vlist = QuotationDAO.getVehicleOwnerList();
        for (QuotationBean qb : vlist) {
    %>
        <option value="<%= qb.getVehicleId() %>">
            <%= qb.getOwnerName() %> - <%= qb.getVehicleNo() %>
        </option>
    <% } %>
</select>


        <label>Start Date</label>
        <input type="date" name="startDate">

        <label>End Date</label>
        <input type="date" name="endDate">

        <label>Rent Amount</label>
        <input type="number" step="0.01" name="rentAmount">

        <input type="submit" value="save">
    </form>
	<div class="alert-msg"><%= caption %></div>
    

</div>

<%@ include file="../footer.html"%>

</body>
</html>
