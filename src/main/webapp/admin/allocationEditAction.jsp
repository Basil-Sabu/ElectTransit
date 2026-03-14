<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="com.bean.AllocationBean"%>
<%@ page import="com.dao.AllocationDAO"%>

<%-- 
    @author : basil
    @purpose : update allocation (location & officer)
--%>

<%
    int locationId = Integer.parseInt(request.getParameter("locationId"));
    String location = request.getParameter("location");
    String officer  = request.getParameter("officer");

    AllocationBean ab = new AllocationBean();
    ab.setLocationId(locationId);
    ab.setLocationName(location.toLowerCase().trim());
    ab.setAssignedOfficer(officer.toLowerCase().trim());

    boolean flag = AllocationDAO.updateAllocation(ab);

    if(flag)
        response.sendRedirect("allocationVED.jsp");
    else
        response.sendRedirect("allocationVED.jsp");
%>
