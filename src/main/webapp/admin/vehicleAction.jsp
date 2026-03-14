<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ page import="com.bean.VehicleBean"%>
<%@ page import="com.bean.OwnerBean"%>
<%@page import="com.dao.OwnerDAO"%>
<%@page import="com.dao.VehicleDAO"%>

<%--
	@author : basil
	@date :10/11/25
	@purpose : add owner details 
--%>


<%
int ownerId=Integer.parseInt(request.getParameter("OwnerId"));
String VehicleNo = request.getParameter("VehicleNo");
String VehicleName = request.getParameter("VehicleName");
String VehicleType = request.getParameter("VehicleType");



	VehicleBean vehicleBean = new VehicleBean();
	vehicleBean.setOwnerId(ownerId);
	vehicleBean.setVehicleNo(VehicleNo.toLowerCase().trim());
	vehicleBean.setVehicleName(VehicleName.toLowerCase().trim());
	vehicleBean.setVehicleType(VehicleType.toLowerCase().trim());
	

	boolean checkFlag = VehicleDAO.checkVehicleDetails(vehicleBean);

	if (checkFlag) {
		response.sendRedirect("Vehicle.jsp?v=1");
	} else {

		boolean flagInsert = VehicleDAO.insertVehicle(vehicleBean);

		if (flagInsert) {

	response.sendRedirect("Vehicle.jsp?v=2");
		} else
	response.sendRedirect("Vehicle.jsp?v=3");

	}

%>