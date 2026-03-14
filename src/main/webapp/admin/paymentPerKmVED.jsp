<%@ include file="adminHeader.jsp"%>
    
 <%@ page import= "com.bean.PaymentPerKmBean"%>
<%@ page import= "com.dao.PaymentPerKmDAO"%>
<%@ page import= "java.util.List"%>
<%@ page import= "java.util.ArrayList"%>    
  
  <%
    List<PaymentPerKmBean> list = PaymentPerKmDAO.listPaymentKm();   // <-- LIST COMES FROM HERE
%>  

<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>

	<div class="table-container">
<h2>Payment/Km</h2>

<table class="styled-table">
    <thead>
        <tr>
            <th>ID</th>
            <th>Payment Rate (Rs / km)</th>
            <th>Payment Year</th>
            <th>Edit</th>
            
        </tr>
    </thead>

    <tbody>
    <% for(PaymentPerKmBean ob : list) { %>
        <tr>
          
            <td><%= ob.getPaymentId() %></td>
			<td><%= ob.getPaymentRate() %></td>
			<td><%= ob.getPaymentYear() %></td>
<td><a class="action-btn" href="paymentPerKmEdit.jsp?PmId=<%= ob.getPaymentId() %>">Edit</a></td>

            
        </tr>
    <% } %>
    </tbody>
</table>
</div>

<%@ include file="../footer.html"%>