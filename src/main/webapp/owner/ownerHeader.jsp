<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<html>
<head>
     <link rel="stylesheet" type="text/css" href="css/look.css">
</head>
<body>
<%
	String usernName=(String)session.getAttribute("user");

%>
<h1>Welcome <%=usernName%></h1>



<ul class="menu">

	<li><a href="change_password.html">Change Password</a></li>
	<li class="dropdown">
     	<a href="#" class="dropbtn">Drivers </a>
    	<ul class="dropdown-content">
			<li><a href="ownerDriver.jsp">Add</a></li>  
			<li><a href="ownerDriverVED.jsp">View/Edit/Delete</a></li>    
		</ul>
	</li>
	<li class="dropdown">
     	<a href="#" class="dropbtn">Expenses </a>
    	<ul class="dropdown-content">
			<li><a href="ownerExpense.jsp?v=0">Add</a></li>  
			<li><a href="ownerExpenseVED.jsp">View/Edit/Delete</a></li>    
		</ul>
	</li>
	
	<li class="dropdown">
     	<a href="#" class="dropbtn">Billing Details </a>
    	<ul class="dropdown-content">
			 
			<li><a href="ownerbillingVED.jsp">View</a></li>    
		</ul>
	</li>

   
	<li><a href="logout.jsp">Logout</a></li>
    
</ul>
</body>
</html>