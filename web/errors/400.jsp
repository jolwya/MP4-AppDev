<%-- 
    Document   : 400
    Created on : Nov 26, 2026, 7:31:56 PM
    Author     : AISHA REYES
--%>

<%@page contentType="text/html;charset=UTF-8" language="java" isErrorPage="true" %>
<jsp:include page="/WEB-INF/includes/header.jsp" />
<div class="card" style="max-width: 640px; margin: 24px auto; text-align: center;">
    <p style="font-size: 4rem; font-weight: 800; color: var(--terracotta); margin: 0;">400</p>
    <h2>Bad Request</h2>
    <p style="color: var(--cocoa-muted); margin: 0.75rem 0 1.25rem 0;">
        The form or request you submitted was invalid or incomplete. Please go back and check your entries.
    </p>
    <div class="btn-group" style="justify-content: center;">
        <a href="javascript:history.back()" class="btn btn-secondary">Go Back</a>
        <a href="${pageContext.request.contextPath}/report-item.jsp" class="btn btn-primary">Report an Item</a>
    </div>
</div>
<jsp:include page="/WEB-INF/includes/footer.jsp" />
