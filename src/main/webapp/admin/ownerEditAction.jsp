<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import= "com.bean.OwnerBean"%>
<%@ page import= "com.dao.OwnerDAO"%>

<%---
    	/*
	 * @author: basil
	 * @date:10/11/2025
	 * @purpose:add owner values
	 */
     --%>
<%
	int OnrId=Integer.parseInt(request.getParameter("OnrId"));
	String fullName=request.getParameter("fullName");
	String phoneNo=request.getParameter("phoneNo");
	String address=request.getParameter("address");
	String aadharNo=request.getParameter("aadharNo");
	
	
	OwnerBean ownerBean= new OwnerBean();
	ownerBean.setFullName(fullName.toLowerCase().trim());
	ownerBean.setPhoneNo(phoneNo.toLowerCase().trim());
	ownerBean.setAddress(address.toLowerCase().trim());
	ownerBean.setAadharNo(aadharNo.toLowerCase().trim());
	ownerBean.setOwnerId(OnrId);
	
	boolean flag=OwnerDAO.updateOwner(ownerBean);
	if(flag)
		response.sendRedirect("ownerVED.jsp");
	else
		response.sendRedirect("error.jsp");
%>