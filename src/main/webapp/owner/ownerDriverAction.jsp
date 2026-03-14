<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>

<%@ page import="com.bean.DriverBean"%>
<%@ page import="com.dao.DriverDAO"%>

<%
// Fetch owner id from session
int ownerId = (Integer) session.getAttribute("ownerId");

// Read form values
String driverName = request.getParameter("DriverName");
String driverPhone = request.getParameter("DriverPhone");
String driverAadhar = request.getParameter("DriverAadhar");

// Create bean and set values
DriverBean bean = new DriverBean();
bean.setOwnerId(ownerId); // IMPORTANT: FK mapping
bean.setDriverName(driverName.trim().toLowerCase());
bean.setDriverContact(driverPhone.trim());
bean.setAadharNo(driverAadhar.trim());

// No need to set status (DB default = pending)

boolean checkFlag = DriverDAO.checkDriverDetails(bean);

if (checkFlag) {
	response.sendRedirect("ownerDriver.jsp?v=1");
} else {

	boolean flag = DriverDAO.insertDriver(bean);

	if (flag) {
		response.sendRedirect("ownerDriver.jsp?v=2");
	} else {
		response.sendRedirect("ownerDriver.jsp?v=3"); //.. means go up one level. (or) go backward one level
	}
}
%>
