<%@ include file="adminHeader.jsp"%>
    
 <%@ page import= "com.bean.OwnerBean"%>
<%@ page import= "com.dao.OwnerDAO"%>
<%@ page import= "java.util.List"%>
<%@ page import= "java.util.ArrayList"%>    
  
  <%
    List<OwnerBean> list = OwnerDAO.listOwners();   // <-- LIST COMES FROM HERE
%>  

<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>

	<div class="table-container">
<h2>Owner List</h2>

<table class="styled-table">
    <thead>
        <tr>
            <th>ID</th>
            <th>Owner Name</th>
            <th>Phone</th>
            <th>Address</th>
            <th>Aadhar</th>
            <th>Edit</th>
            <th>Delete</th>
        </tr>
    </thead>

    <tbody>
    <% for(OwnerBean ob : list) { %>
        <tr>
            <td><%= ob.getOwnerId() %></td>
            <td><%= ob.getFullName() %></td>
            <td><%= ob.getPhoneNo() %></td>
            <td><%= ob.getAddress() %></td>
            <td><%= ob.getAadharNo() %></td>

            <td><a class="action-btn" href="ownerEdit.jsp?OnrId=<%= ob.getOwnerId() %>">Edit</a></td>
            <td><a class="action-btn delete" href="ownerDelete.jsp?OnrId=<%= ob.getOwnerId() %>" onclick="return confirm('Delete?');">Delete</a></td>
        </tr>
    <% } %>
    </tbody>
</table>
</div>

<%@ include file="../footer.html"%>