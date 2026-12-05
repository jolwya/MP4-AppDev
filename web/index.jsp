<%-- 
    Document   : index
    Created on : 11 22, 26, 7:52:25 PM
    Author     : caitlinjuliaamparo
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.Calendar" %>
<%
    String contextPath = request.getContextPath();

    int hour = Calendar.getInstance().get(Calendar.HOUR_OF_DAY);
    String greeting = "Welcome";
    if (hour < 12) {
        greeting = "Good Morning";
    } else if (hour < 18) {
        greeting = "Good Afternoon";
    } else {
        greeting = "Good Evening";
    }
%>
<jsp:include page="/WEB-INF/includes/header.jsp" />

<section class="hero-banner">
    <h2><%= greeting %>, Tigers!</h2>
    <p style="margin-bottom: 0;">Centralized custody registry for misplaced valuables, IDs, electronics, and school items across campus grounds.</p>
</section>

<div class="grid-2">
    <div class="card">
        <div class="card-title">
            <span>Found a Lost Property?</span>
            <span class="badge badge-green">Surrender</span>
        </div>
        <p style="color: var(--cocoa-muted); margin-bottom: 1.25rem; font-size: 0.92rem;">
            Turn over surrendered student valuables to official campus custody lockers so claimants can recover them safely.
        </p>
        <a href="report-item.jsp" class="btn btn-success">Report Found Item &rarr;</a>
    </div>

    <div class="card">
        <div class="card-title">
            <span>Searching for Misplaced Property?</span>
            <span class="badge badge-blue">Claim</span>
        </div>
        <p style="color: var(--cocoa-muted); margin-bottom: 1.25rem; font-size: 0.92rem;">
            Authenticate with your student or campus personnel account to file claims, view locker locations, or manage records.
        </p>
        <a href="<%= contextPath %>/login.jsp" class="btn btn-primary">Sign In to Claim &rarr;</a>
    </div>
</div>

<jsp:include page="/WEB-INF/includes/footer.jsp" />