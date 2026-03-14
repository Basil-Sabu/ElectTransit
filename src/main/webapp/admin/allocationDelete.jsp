<%@ page import="com.dao.AllocationDAO"%>

<%
try {
    int id = Integer.parseInt(request.getParameter("AId"));
    AllocationDAO.deleteAllocation(id);
    response.sendRedirect("allocationVED.jsp");
} catch(Exception e) {
    response.sendRedirect("allocationVED.jsp");
}
%>
