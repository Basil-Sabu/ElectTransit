<%@ page import="com.dao.ExpenseDAO" %>

<%
try {
    int id = Integer.parseInt(request.getParameter("eid"));

    boolean flag = ExpenseDAO.updateStatus(id, "rejected");

    if (flag)
        response.sendRedirect("expenseVED.jsp?v=2");
    else
        response.sendRedirect("expenseVED.jsp?v=3");

} catch (Exception e) {
    response.sendRedirect("expenseVED.jsp?v=3");
}
%>
