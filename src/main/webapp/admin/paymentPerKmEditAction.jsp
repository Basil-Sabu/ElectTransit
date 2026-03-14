<%@ page import="com.bean.PaymentPerKmBean"%>
<%@ page import="com.dao.PaymentPerKmDAO"%>

<%
    int id = Integer.parseInt(request.getParameter("PaymentId"));
    double rate = Double.parseDouble(request.getParameter("PaymentRate"));
    String year = request.getParameter("PaymentYear");

    PaymentPerKmBean p = new PaymentPerKmBean();
    p.setPaymentId(id);
    p.setPaymentRate(rate);
    p.setPaymentYear(year);

    boolean updated = PaymentPerKmDAO.updatePayment(p);

    if (updated)
        response.sendRedirect("paymentPerKmVED.jsp");
    else
        response.sendRedirect("paymentPerKmVED.jsp");
%>
