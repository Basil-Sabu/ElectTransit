<%@ include file="adminHeader.jsp"%>

<%@ page import="com.bean.QuotationBean"%>
<%@ page import="com.dao.QuotationDAO"%>
<%@ page import="java.util.List"%>

<%
    int qid = Integer.parseInt(request.getParameter("QId"));
    QuotationBean qb = QuotationDAO.fetchQuotationById(qid);

    // For dropdown
    List<QuotationBean> vlist = QuotationDAO.getVehicleOwnerList();
%>

<html>
<head>
<title>Edit Quotation</title>
</head>

<body>

<div class="form-container">

<h1>Edit Quotation</h1>

<form name="quotation" method="post" action="quotationEditAction.jsp">

    <input type="hidden" name="quotationId" value="<%= qb.getQuotationId() %>">

    <label>Select Vehicle</label>
    <select name="vehicleId">
        <option value="">-- Select Vehicle --</option>

        <% for (QuotationBean v : vlist) { %>
            <option value="<%= v.getVehicleId() %>"
                <%= (v.getVehicleId() == qb.getVehicleId()) ? "selected" : "" %>>
                <%= v.getOwnerName() %> - <%= v.getVehicleNo() %>
            </option>
        <% } %>
    </select>

    <label>Start Date</label>
    <input type="date" name="startDate" value="<%= qb.getStartDate() %>">

    <label>End Date</label>
    <input type="date" name="endDate" value="<%= qb.getEndDate() %>">

    <label>Rent Amount</label>
    <input type="number" step="0.01" name="rentAmount" value="<%= qb.getRentAmount() %>">

    <input type="submit" value="UPDATE">

</form>

</div>

<%@ include file="../footer.html"%>

</body>
</html>
