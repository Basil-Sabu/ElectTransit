<%@ page import="com.bean.PaymentPerKmBean"%>
<%@ page import="com.dao.PaymentPerKmDAO"%>

<%
    int id = Integer.parseInt(request.getParameter("PmId"));
    PaymentPerKmBean p = PaymentPerKmDAO.fetchById(id);
%>

<%@ include file="adminHeader.jsp" %>

<div class="form-container">
<h1>Edit Payment / KM</h1>

<form method="post" action="paymentPerKmEditAction.jsp">

    <input type="hidden" name="PaymentId" value="<%= p.getPaymentId() %>">

    <label>Payment Rate (Rs / km)</label>
    <input type="number" name="PaymentRate" step="0.01" value="<%= p.getPaymentRate() %>">

    <label>Effective Year</label>
    <input type="date" name="PaymentYear" value="<%= p.getPaymentYear() %>">

    <input type="submit" value="UPDATE">
</form>

</div>

<%@ include file="../footer.html" %>
