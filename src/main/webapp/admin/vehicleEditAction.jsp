<%@ page import="com.bean.VehicleBean"%>
<%@ page import="com.dao.VehicleDAO"%>

<%
    int vehicleId = Integer.parseInt(request.getParameter("VehicleId"));
    int ownerId = Integer.parseInt(request.getParameter("OwnerId"));
    String vNo = request.getParameter("VehicleNo");
    String vName = request.getParameter("VehicleName");
    String vType = request.getParameter("VehicleType");

    VehicleBean vb = new VehicleBean();
    vb.setVehicleId(vehicleId);
    vb.setOwnerId(ownerId);
    vb.setVehicleNo(vNo);
    vb.setVehicleName(vName);
    vb.setVehicleType(vType);

    boolean updated = VehicleDAO.updateVehicle(vb);

    if (updated)
        response.sendRedirect("vehicleVED.jsp?v=4");
    else
        response.sendRedirect("vehicleVED.jsp?v=3");
%>
