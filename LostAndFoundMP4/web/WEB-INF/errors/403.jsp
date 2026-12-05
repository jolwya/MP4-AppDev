<%-- 
    Document   : 403
    Created on : Nov 26, 2026, 7:32:31 PM
    Author     : AISHA REYES
--%>

<%@page contentType="text/html;charset=UTF-8" language="java" isErrorPage="true" %>
<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1">
        <link rel="stylesheet" href="${pageContext.request.contextPath}/css/global.css">
        <title>Error 400 - Bad Request</title>
    </head>
    <style> 
        .error-box {max-width: 640px; margin: 48px auto; padding: 32px; text-align: center;
                     border: 1px solid #ddd; border-radius: 12px;}
        .error-code {font-size: 72px; font-weight: 700; margin: 0; color: #7c3aed;}
    </style>
    <body>
        <%@ include file="/WEB-INF/includes/header.jsp" %>
        <main class=""error-box"> 
            <p class="error-code">403</p>
            <h1>Access Forbidden<h1</h1>
            <p>The form or request you submitted was invalid or incomplete. Please gp back and check your entries.</p>
            
            <p> 
                <a href="javascript:history.back()">Go Back</a> |
                <a href="${pageContext.request.contextPath}/report-item.jsp">Report an Item</a>   
            </p>
        </main>
    </body>
</html>