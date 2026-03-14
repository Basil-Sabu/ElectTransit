<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ page import="com.bean.OwnerBean"%>
<%@ page import="com.bean.LoginBean"%>
<%@page import="com.dao.OwnerDAO"%>
<%@page import="com.dao.LoginDAO"%>

<%--
	@author : basil
	@date :10/11/25
	@purpose : add owner details 
--%>


<%
String OwnerName = request.getParameter("OwnerName");
String OwnerPhone = request.getParameter("OwnerPhone");
String OwnerAddress = request.getParameter("OwnerAddress");
String OwnerAadhar = request.getParameter("OwnerAadhar");
String username = request.getParameter("username");
String password = request.getParameter("password");

LoginBean loginBean = new LoginBean(); //to insert the username and password to login table
loginBean.setLoginUsername(username);
loginBean.setLoginPassword(password);
loginBean.setLoginRole("owner");

// we didnt take loginId from session because that session can also have login Id who can an admin
int newLoginId = LoginDAO.insertLogin(loginBean); // here since we used (PreparedStatement.RETURN_GENERATED_KEYS)
											// we will get loginId 

if (newLoginId == 0) {

} else {

	OwnerBean ownerBean = new OwnerBean();
	ownerBean.setLoginId(newLoginId);
	ownerBean.setFullName(OwnerName.toLowerCase().trim());
	ownerBean.setPhoneNo(OwnerPhone.toLowerCase().trim());
	ownerBean.setAddress(OwnerAddress.toLowerCase().trim());
	ownerBean.setAadharNo(OwnerAadhar.toLowerCase().trim());

	boolean checkFlag = OwnerDAO.checkOwnerDetails(ownerBean);

	if (checkFlag) {
		response.sendRedirect("owner.jsp?v=1");
	} else {

		boolean flagInsert = OwnerDAO.insertOwner(ownerBean);

		if (flagInsert) {

	response.sendRedirect("owner.jsp?v=2");
		} else
	response.sendRedirect("owner.jsp?v=3");

	}
}
%>