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
%>
<jsp:include page="/WEB-INF/includes/header.jsp" />

<div class="card" style="max-width: 480px; margin: 0 auto; background-color: var(--bg-inner);">
    <div class="card-title">
        <span>Campus Sign In</span>
        <span class="badge badge-blue">Auth</span>
    </div>

    <% if ("invalid".equals(request.getParameter("error"))) { %>
        <div class="alert alert-danger">
            Invalid username or password. Please try again.
        </div>
    <% } %>

    <% if ("true".equals(request.getParameter("logout"))) { %>
        <div class="alert alert-success">
            You have been signed out successfully.
        </div>
    <% } %>

    <form action="<%= contextPath %>/login" method="POST">
        <div class="form-group">
            <label for="username">Username</label>
            <input type="text" id="username" name="username" class="form-control" placeholder="e.g., student or admin" required>
        </div>

        <div class="form-group">
            <label for="password">Password</label>
            <input type="password" id="password" name="password" class="form-control" placeholder="Enter password" required>
        </div>

        <button type="submit" class="btn btn-login btn-block">Sign In &rarr;</button>
    </form>
</div>

<jsp:include page="/WEB-INF/includes/footer.jsp" />
