<%@ page import="com.dao.DailyRouteDAO"%>
<%@ page import="com.bean.DailyRouteBean"%>

<%
try {
    int vehicleId = Integer.parseInt(request.getParameter("vehicleId"));
    String date = request.getParameter("date");
    int startKm = Integer.parseInt(request.getParameter("startKm"));
    int endKm = Integer.parseInt(request.getParameter("endKm"));

    // ------------------- BASIC VALIDATION -------------------
    if (vehicleId == 0 || date == null || date.trim().equals("") || startKm <= 0 || endKm <= 0) {
        response.sendRedirect("dailyRoute.jsp?v=1"); // "Enter all fields!"
        return;
    }

    // Start km must be smaller
    if (endKm < startKm) {
        response.sendRedirect("dailyRoute.jsp?v=2"); // "End KM must be greater!"
        return;
    }

    // ------------------- CHECK: DATE WITHIN QUOTATION -------------------
    boolean validDate = DailyRouteDAO.isDateWithinQuotation(vehicleId, date);

    if (!validDate) {
        response.sendRedirect("dailyRoute.jsp?v=3");  // "Date not in contract range!"
        return;
    }

    // ------------------- PREPARE BEAN -------------------
    DailyRouteBean dr = new DailyRouteBean();
    dr.setVehicleId(vehicleId);
    dr.setDate(date);
    dr.setStartKm(startKm);
    dr.setEndKm(endKm);
    dr.setActualKm(endKm - startKm);

    // ------------------- INSERT -------------------
    boolean flag = DailyRouteDAO.insertDailyRoute(dr);

    if (flag)
        response.sendRedirect("dailyRoute.jsp?v=4"); // "Saved successfully"
    else
        response.sendRedirect("dailyRoute.jsp?v=5"); // "Failed"

} catch (Exception e) {
    e.printStackTrace();
    response.sendRedirect("dailyRoute.jsp?v=5");
}
%>
