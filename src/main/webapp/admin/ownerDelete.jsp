<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import= "com.bean.OwnerBean"%>
<%@ page import= "com.dao.OwnerDAO"%>

<%
	int OnrId=Integer.parseInt(request.getParameter("OnrId"));
	OwnerBean ownerBean= new OwnerBean();
	ownerBean.setOwnerId(OnrId);
	
	OwnerBean ownerDeleteBean= new OwnerBean();
	boolean flag=OwnerDAO.deleteOwner(ownerBean);
	if(flag)
		response.sendRedirect("ownerVED.jsp");
	else
		response.sendRedirect("error.jsp");
	
	
%>