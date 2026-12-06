<%-- 
    Document   : 403
    Created on : 11 27, 26, 11:18:16 AM
    Author     : JIllianne
--%>

<%@page contentType="text/html;charset=UTF-8" language="java" isErrorPage="true" %>
<jsp:include page="/WEB-INF/includes/header.jsp" />
<div class="card" style="max-width: 640px; margin: 24px auto; text-align: center;">
    <p style="font-size: 4rem; font-weight: 800; color: var(--terracotta); margin: 0;">403</p>
    <h2>Access Forbidden</h2>
    <p style="color: var(--cocoa-muted); margin: 0.75rem 0 1.25rem 0;">
        You do not have permission to access this resource.
    </p>
    <div class="btn-group" style="justify-content: center;">
        <a href="javascript:history.back()" class="btn btn-secondary">Go Back</a>
        <a href="${pageContext.request.contextPath}/index.jsp" class="btn btn-primary">Return to Home</a>
    </div>
</div>
<jsp:include page="/WEB-INF/includes/footer.jsp" />
