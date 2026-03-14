<%@ page import="com.dao.VehicleDAO"%>

<%
    int id = Integer.parseInt(request.getParameter("VId"));
    boolean deleted = VehicleDAO.deleteVehicle(id);

    if(deleted)
        response.sendRedirect("vehicleVED.jsp?v=5");
    else
        response.sendRedirect("vehicleVED.jsp?v=3");
%>
