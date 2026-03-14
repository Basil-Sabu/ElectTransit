<%@ page import="com.bean.DriverBean" %>
<%@ page import="com.dao.DriverDAO" %>

<%
    int driverId = Integer.parseInt(request.getParameter("DrId"));

    DriverBean bean = new DriverBean();
    bean.setDriverId(driverId);

    boolean flag = DriverDAO.deleteDriver(bean);

    if(flag)
        response.sendRedirect("ownerDriverVED.jsp?v=5");
    else
        response.sendRedirect("../error.jsp");
%>
