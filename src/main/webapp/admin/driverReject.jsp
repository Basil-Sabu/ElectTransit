<%@ page import="com.dao.DriverDAO" %>

<%
    int driverId = Integer.parseInt(request.getParameter("driverId"));

    boolean flag = DriverDAO.rejectDriver(driverId);

    if(flag){
        response.sendRedirect("driverVED.jsp?msg=rejected");
    } else {
        response.sendRedirect("driverVED.jsp?msg=error");
    }
%>
