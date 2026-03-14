<%@ page import="com.dao.QuotationDAO"%>

<%
    int qid = Integer.parseInt(request.getParameter("QId"));

    boolean flag = QuotationDAO.deleteQuotation(qid);

    response.sendRedirect("quotationList.jsp");
%>
