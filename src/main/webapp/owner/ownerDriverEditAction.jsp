<%@ page import="com.bean.DriverBean" %>
<%@ page import="com.dao.DriverDAO" %>

<%
    int driverId = Integer.parseInt(request.getParameter("DriverId"));
    String name = request.getParameter("DriverName");
    String phone = request.getParameter("DriverPhone");
    String aadhar = request.getParameter("DriverAadhar");

    DriverBean bean = new DriverBean();
    bean.setDriverId(driverId);
    bean.setDriverName(name.trim().toLowerCase());
    bean.setDriverContact(phone.trim());
    bean.setAadharNo(aadhar.trim());

    boolean flag = DriverDAO.updateDriver(bean);

    if(flag)
        response.sendRedirect("ownerDriverVED.jsp?v=4");
    else
        response.sendRedirect("../error.jsp");
%>
