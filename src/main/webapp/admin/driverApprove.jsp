<%@ page import="com.dao.DriverDAO" %>

<%
    int driverId = Integer.parseInt(request.getParameter("driverId"));

    boolean flag = DriverDAO.approveDriver(driverId);

    if(flag){
        response.sendRedirect("driverVED.jsp?msg=approved");
    } else {
        response.sendRedirect("driverVED.jsp?msg=error");
    }
%>
