<%@ page import="com.dao.ExpenseDAO" %>

<%
try {
    int id = Integer.parseInt(request.getParameter("eid"));
    boolean flag = ExpenseDAO.deleteExpense(id);

    if (flag)
        response.sendRedirect("ownerExpenseVED.jsp?v=5");
    else
        response.sendRedirect("ownerExpenseVED.jsp?v=2");

} catch (Exception e) {
    response.sendRedirect("ownerExpenseVED.jsp?v=2");
    e.printStackTrace();
}
%>
