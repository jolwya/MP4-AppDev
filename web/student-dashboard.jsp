<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.lostfound.models.User" %>
<%@ page import="com.lostfound.models.LostItem" %>
<%
    String contextPath = request.getContextPath();
    User currentUser = (User) session.getAttribute("currentUser");
    if (currentUser == null) {
        response.sendRedirect(contextPath + "/login.jsp");
        return;
    }
    @SuppressWarnings("unchecked")
    List<LostItem> items = (List<LostItem>) application.getAttribute("globalItemList");
%>
<jsp:include page="/WEB-INF/includes/header.jsp" />

<div class="card">
    <div class="card-title">
        <span>Student Custody Feed &amp; Claims</span>
        <span class="badge badge-blue">Student</span>
    </div>

    <% if ("added".equals(request.getParameter("status"))) { %>
        <div class="alert alert-success">Your found item report has been logged!</div>
    <% } else if ("unauthorized".equals(request.getParameter("error"))) { %>
        <div class="alert alert-danger">Only campus security administrators can mark items as claimed.</div>
    <% } %>

    <div style="margin-bottom: 1.25rem;">
        <a href="<%= contextPath %>/report-item.jsp" class="btn btn-success">+ Report Found Item</a>
    </div>

    <div class="table-responsive">
        <table class="data-table">
            <thead>
                <tr>
                    <th>Item ID</th>
                    <th>Title</th>
                    <th>Category</th>
                    <th>Found Location</th>
                    <th>Custody Locker</th>
                    <th>Status</th>
                </tr>
            </thead>
            <tbody>
                <%
                    if (items != null && !items.isEmpty()) {
                        for (LostItem item : items) {
                            boolean isClaimed = "CLAIMED".equalsIgnoreCase(item.getStatus());
                %>
                <tr>
                    <td><strong>#LF-<%= item.getId() %></strong></td>
                    <td><%= item.getTitle() %></td>
                    <td><%= item.getCategory() %></td>
                    <td><%= item.getLocationFound() %></td>
                    <td><%= item.getLocker() %></td>
                    <td>
                        <span class="badge <%= isClaimed ? "badge-green" : "badge-blue" %>">
                            <%= item.getStatus() %>
                        </span>
                    </td>
                </tr>
                <%
                        }
                    } else {
                %>
                <tr>
                    <td colspan="6" style="text-align: center; color: var(--cocoa-muted);">No items recorded yet.</td>
                </tr>
                <% } %>
            </tbody>
        </table>
    </div>
</div>

<jsp:include page="/WEB-INF/includes/footer.jsp" />
