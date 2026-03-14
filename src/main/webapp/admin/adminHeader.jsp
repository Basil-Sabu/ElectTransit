<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="com.bean.OwnerBean" %>
<%@ page import="com.dao.OwnerDAO" %>    
    
<html>
<head>
<link rel="stylesheet" type="text/css" href="css/menu.css">

   
</head>
<body>
<%
String usernName=(String)session.getAttribute("user");

%>
<h1>Welcome <%=usernName%></h1>


<ul class="menu">

	<li class="dropdown">
        <a href="#" class="dropbtn">Settings </a>
        <ul class="dropdown-content">
            <li><a href="paymentPerKmVED.jsp">Payment/km</a></li>
            <li><a href="users.jsp">User Accounts</a></li>
            <li><a href="change_password.html">Change Password</a></li>
           
        </ul>
    </li>

	<li class="dropdown">
     	<a href="#" class="dropbtn">Owners </a>
    	<ul class="dropdown-content">
			<li><a href="owner.jsp?v=0">Add</a></li>  
			<li><a href="ownerVED.jsp?v=0">View/Edit/Delete</a></li>    
		</ul>
	</li>


	<li class="dropdown">
     	<a href="#" class="dropbtn">Quotation </a>
    	<ul class="dropdown-content">
			<li><a href="quotation.jsp">Add</a></li>  
			<li><a href="quotationVED.jsp">View/Edit/Delete</a></li>    
		</ul>
	</li>
	
	<li class="dropdown">
     	<a href="#" class="dropbtn">Vehicles </a>
    	<ul class="dropdown-content">
			<li><a href="Vehicle.jsp?v=0">Add</a></li>  
			<li><a href="vehicleVED.jsp?v=0">View/Edit/Delete</a></li>    
		</ul>
	</li>
	<li class="dropdown">
     	<a href="#" class="dropbtn">Vehicle Allocation </a>
    	<ul class="dropdown-content">
			<li><a href="allocation.jsp?v=0">Add</a></li>  
			<li><a href="allocationVED.jsp">View/Edit/Delete</a></li>    
		</ul>
	</li>
	
	<li class="dropdown">
     	<a href="#" class="dropbtn">Drivers </a>
    	<ul class="dropdown-content">
			<li><a href="driverVED.jsp">View</a></li>    
		</ul>
	</li>
	
	<li class="dropdown">
     	<a href="#" class="dropbtn">Daily Route </a>
    	<ul class="dropdown-content">
			<li><a href="dailyRoute.jsp??v=0">Add</a></li>  
			<li><a href="dailyRouteVED.jsp">View/Edit/Delete</a></li>    
		</ul>
	</li>
	
	<li class="dropdown">
     	<a href="#" class="dropbtn">Expenses </a>
    	<ul class="dropdown-content">
			<li><a href="expenseVED.jsp?v=0">View</a></li>    
		</ul>
	</li>
	
	<li class="dropdown">
     	<a href="#" class="dropbtn">Billing </a>
    	<ul class="dropdown-content">
			<li><a href="billing.jsp?v=0">Add</a></li>  
			<li><a href="billingVED.jsp">View/Edit/Delete</a></li>    
		</ul>
	</li>
	
	<li class="dropdown">
     	<a href="#" class="dropbtn">Report </a>
    	<ul class="dropdown-content">
			<li><a href="report.jsp">view</a></li>  
			
		</ul>
	</li>
   
	<li><a href="logout.jsp">Logout</a></li>	

    
    

  
</ul>