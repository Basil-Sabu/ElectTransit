<%@ page import="com.bean.ExpenseBean" %>
<%@ page import="com.dao.ExpenseDAO" %>

<%
try {

    int locationId = Integer.parseInt(request.getParameter("locationId"));
    String date = request.getParameter("date");
    String category = request.getParameter("category");
    double amount = Double.parseDouble(request.getParameter("amount"));

    ExpenseBean eb = new ExpenseBean();
    eb.setLocationId(locationId);
    eb.setDate(date);
    eb.setCategory(category);
    eb.setAmount(amount);

    // 1. Validate date within quotation
    boolean validDate = ExpenseDAO.isDateWithinQuotation(locationId, date);
    if (!validDate) {
        response.sendRedirect("ownerExpense.jsp?v=6");
        return;
    }

    // 2. Check duplicate
    boolean duplicate = ExpenseDAO.checkDuplicateExpense(eb);
    if (duplicate) {
        response.sendRedirect("ownerExpense.jsp?v=7");
        return;
    }

    // 3. Insert expense
    boolean flag = ExpenseDAO.insertExpense(eb);

    if (flag)
        response.sendRedirect("ownerExpense.jsp?v=1");
    else
        response.sendRedirect("ownerExpense.jsp?v=2");

} catch(Exception e) {
    response.sendRedirect("ownerExpense.jsp?v=2");
    e.printStackTrace();
}
%>
