
<%@ include file="adminHeader.jsp"%>
<%@ page import="java.util.List" %>
<%@ page import="com.bean.LoginBean" %>
<%@ page import="com.dao.LoginDAO" %>

<%
    List<LoginBean> userList = LoginDAO.getAllUsers();
%>

<

<h1>User Access List</h1>

<div class="user-container">

    <table class="user-table">
        <tr>
            <th>USER ID</th>
            <th>USERNAME</th>
            <th>PASSWORD</th>
            <th>ROLE</th>
        </tr>

        <% for(LoginBean lb : userList){ %>
        <tr>
            <td><%= lb.getLoginId() %></td>
            <td><%= lb.getLoginUsername() %></td>
            <td><%= lb.getLoginPassword() %></td>
            <td><%= lb.getLoginRole() %></td>
        </tr>
        <% } %>

    </table>

</div>

<%@ include file="../footer.html"%>
