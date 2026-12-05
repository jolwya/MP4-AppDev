<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.lostfound.models.User" %>
<%@ page import="com.lostfound.models.LostItem" %>
<%
    String contextPath = request.getContextPath();
    User currentUser = (User) session.getAttribute("currentUser");
    if (currentUser == null || !"ADMIN".equalsIgnoreCase(currentUser.getRole())) {
        response.sendRedirect(contextPath + "/login.jsp");
        return;
    }
    @SuppressWarnings("unchecked")
    List<LostItem> items = (List<LostItem>) application.getAttribute("globalItemList");
%>
<jsp:include page="/WEB-INF/includes/header.jsp" />

<div class="card">
    <div class="card-title">
        <span>Security Console</span>
        <span class="badge badge-green">Admin</span>
    </div>

    <% if ("claimed".equals(request.getParameter("status"))) { %>
        <div class="alert alert-success">Item marked as CLAIMED.</div>
    <% } else if ("added".equals(request.getParameter("status"))) { %>
        <div class="alert alert-success">New item added to custody ledger.</div>
    <% } %>

    <div class="table-responsive">
        <table class="data-table">
            <thead>
                <tr>
                    <th>Item ID</th>
                    <th>Title</th>
                    <th>Category</th>
                    <th>Found Location</th>
                    <th>Locker</th>
                    <th>Reported By</th>
                    <th>Status</th>
                    <th>Action</th>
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
                    <td><%= item.getReportedBy() %></td>
                    <td>
                        <span class="badge <%= isClaimed ? "badge-green" : "badge-blue" %>">
                            <%= item.getStatus() %>
                        </span>
                    </td>
                    <td>
                        <% if (!isClaimed) { %>
                            <form action="<%= contextPath %>/item" method="POST" style="display:inline;">
                                <input type="hidden" name="action" value="claim">
                                <input type="hidden" name="itemId" value="<%= item.getId() %>">
                                <button type="submit" class="btn btn-sm btn-success">Mark Claimed</button>
                            </form>
                        <% } else { %>
                            <span style="color: var(--cocoa-muted); font-size: 0.82rem;">Completed</span>
                        <% } %>
                    </td>
                </tr>
                <%
                        }
                    } else {
                %>
                <tr>
                    <td colspan="8" style="text-align: center; color: var(--cocoa-muted);">No items recorded yet.</td>
                </tr>
                <% } %>
            </tbody>
        </table>
    </div>
</div>

<jsp:include page="/WEB-INF/includes/footer.jsp" />
