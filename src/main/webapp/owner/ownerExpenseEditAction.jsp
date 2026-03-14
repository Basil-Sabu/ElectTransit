<%@ page import="com.bean.ExpenseBean" %>
<%@ page import="com.dao.ExpenseDAO" %>

<%
try {
    int expenseId = Integer.parseInt(request.getParameter("expenseId"));
    String date = request.getParameter("date");
    String category = request.getParameter("category");
    double amount = Double.parseDouble(request.getParameter("amount"));

    ExpenseBean old = ExpenseDAO.fetchExpenseById(expenseId);
    int locationId = old.getLocationId();

    // 1. validate date within quotation
    boolean dateOK = ExpenseDAO.isDateWithinQuotation(locationId, date);
    if (!dateOK) {
        response.sendRedirect("ownerExpenseVED.jsp?v=6");
        return;
    }

    // 2. Create bean
    ExpenseBean eb = new ExpenseBean();
    eb.setExpenseId(expenseId);
    eb.setLocationId(locationId);
    eb.setDate(date);
    eb.setCategory(category);
    eb.setAmount(amount);

    // (optional) duplicate check skipped for edit

    boolean flag = ExpenseDAO.updateExpense(eb);

    if (flag)
        response.sendRedirect("ownerExpenseVED.jsp?v=4");
    else
        response.sendRedirect("ownerExpenseVED.jsp?v=2");

} catch (Exception e) {
    response.sendRedirect("ownerExpenseVED.jsp?v=2");
    e.printStackTrace();
}
%>
