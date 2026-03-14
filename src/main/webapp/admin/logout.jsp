<%
    // Destroy the session completely
    session.invalidate();

    // Redirect to login page
    response.sendRedirect("../index.html");
%>
