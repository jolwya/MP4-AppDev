<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.lostfound.models.User" %>
<%
    String contextPath = request.getContextPath();
    User currentUser = (User) session.getAttribute("currentUser");
    if (currentUser != null) {
        if ("ADMIN".equalsIgnoreCase(currentUser.getRole())) {
            response.sendRedirect(contextPath + "/admin-dashboard.jsp");
        } else {
            response.sendRedirect(contextPath + "/student-dashboard.jsp");
        }
        return;
    }
    response.sendRedirect(contextPath + "/login.jsp");
%>
