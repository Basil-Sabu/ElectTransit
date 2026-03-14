<%@ page import="com.bean.QuotationBean"%>
<%@ page import="com.dao.QuotationDAO"%>

<%
    int vehicleId = Integer.parseInt(request.getParameter("vehicleId"));
    String startDate = request.getParameter("startDate");
    String endDate = request.getParameter("endDate");
    double rentAmount = Double.parseDouble(request.getParameter("rentAmount"));

    QuotationBean qb = new QuotationBean();
    qb.setVehicleId(vehicleId);
    qb.setStartDate(startDate);
    qb.setEndDate(endDate);
    qb.setRentAmount(rentAmount);

    // Step 1 - Check duplicate
    boolean duplicate = QuotationDAO.checkDuplicate(qb);

    if (duplicate) {
        response.sendRedirect("quotation.jsp?v=1");  // Already exists
    } else {

        // Step 2 - Insert
        boolean flag = QuotationDAO.insertQuotation(qb);

        if (flag) {
            response.sendRedirect("quotation.jsp?v=2");  // Inserted
        } else {
            response.sendRedirect("quotation.jsp?v=3");  // Error
        }
    }
%>
