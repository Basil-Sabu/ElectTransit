<%@ page import="com.bean.DailyRouteBean"%>
<%@ page import="com.dao.DailyRouteDAO"%>
<%@ page import="com.dao.QuotationDAO"%>

<%
try {
    int dailyId = Integer.parseInt(request.getParameter("dailyId"));
    int vehicleId = Integer.parseInt(request.getParameter("vehicleId"));
    String date = request.getParameter("date").trim();
    int startKm = Integer.parseInt(request.getParameter("startKm"));
    int endKm = Integer.parseInt(request.getParameter("endKm"));

    if (endKm < startKm) {
        response.sendRedirect("dailyRouteEdit.jsp?RId=" + dailyId + "&v=2");
        return;
    }

    boolean validDate = DailyRouteDAO.isDateWithinQuotation(vehicleId, date);
    if (!validDate) {
        response.sendRedirect("dailyRouteEdit.jsp?RId=" + dailyId + "&v=3");
        return;
    }

    DailyRouteBean dr = new DailyRouteBean();
    dr.setDailyId(dailyId);
    dr.setVehicleId(vehicleId);
    dr.setDate(date);
    dr.setStartKm(startKm);
    dr.setEndKm(endKm);
    dr.setActualKm(endKm - startKm);

    boolean flag = DailyRouteDAO.updateDailyRoute(dr);

    if (flag)
        response.sendRedirect("dailyRouteVED.jsp?v=4");
    else
        response.sendRedirect("dailyRouteEdit.jsp?RId=" + dailyId + "&v=5");

} catch(Exception e) {
    response.sendRedirect("dailyRouteVED.jsp?v=5");
}
%>
