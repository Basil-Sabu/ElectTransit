<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="com.bean.LoginBean" %>
<%@ page import="com.dao.LoginDAO" %> 
<%@ page import="com.bean.OwnerBean" %>
<%@ page import="com.dao.OwnerDAO" %>   
    
<%
	String username=request.getParameter("username");
	String pass=request.getParameter("pass");
	
	LoginBean loginBean=new LoginBean();
	
	
	loginBean.setLoginUsername(username);
	loginBean.setLoginPassword(pass);
	
	LoginBean checkBean=LoginDAO.checkLogin(loginBean);
	

	if(checkBean == null){
	    response.sendRedirect("index.html?error=Invalid Credentials");
	    return;
	} else {
		
	
	
		String userName=checkBean.getLoginUsername(); //to pass userName to display like welcome username
		String userRole=checkBean.getLoginRole(); // to set the dashboard according to the role
		int loginId=checkBean.getLoginId();
		
		// SAVE SESSION VALUES BEFORE REDIRECT
		session.setAttribute("loginId", loginId);
		session.setAttribute("user", userName);
		
		if(userRole.equalsIgnoreCase("admin")) {
			response.sendRedirect("admin/adminHome.jsp");
		} else if (checkBean.getLoginRole().equals("owner")){
			
			
			
			/* Step 1  When an OWNER logs in, your system must

				Validate username/password from the login table

				Identify the login_id

				Use that login_id to fetch the corresponding owner_id from owner_details table

				Store owner_id in session

				Redirect to owner homepage */
			
			OwnerBean owner=OwnerDAO.fetchOwnerByLoginId(loginId);
			session.setAttribute("ownerId", owner.getOwnerId());
			
			response.sendRedirect("owner/ownerHome.jsp");
		} else {
			response.sendRedirect("index.html");
			
		}
	
	
	}

%>