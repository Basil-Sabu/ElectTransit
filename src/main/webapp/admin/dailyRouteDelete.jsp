<%@ page import="com.dao.DailyRouteDAO"%>

<%
try {
    int id = Integer.parseInt(request.getParameter("DId"));

    boolean flag = DailyRouteDAO.deleteDailyRoute(id);

    if (flag)
        response.sendRedirect("dailyRouteVED.jsp?v=5");
    else
        response.sendRedirect("dailyRouteVED.jsp?v=6");

} catch(Exception e) {
    response.sendRedirect("dailyRouteVED.jsp?v=6");
}
%>
