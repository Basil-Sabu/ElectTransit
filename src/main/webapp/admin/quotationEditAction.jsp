<%@ page import="com.bean.QuotationBean"%>
<%@ page import="com.dao.QuotationDAO"%>

<%
    int quotationId = Integer.parseInt(request.getParameter("quotationId"));
    int vehicleId = Integer.parseInt(request.getParameter("vehicleId"));
    String startDate = request.getParameter("startDate");
    String endDate = request.getParameter("endDate");
    double rentAmount = Double.parseDouble(request.getParameter("rentAmount"));

    QuotationBean qb = new QuotationBean();
    qb.setQuotationId(quotationId);
    qb.setVehicleId(vehicleId);
    qb.setStartDate(startDate);
    qb.setEndDate(endDate);
    qb.setRentAmount(rentAmount);

    boolean flag = QuotationDAO.updateQuotation(qb);

    response.sendRedirect("quotationVED.jsp");
%>
