<%-- 
    Document   : header
    Created on : 11 22, 26, 9:03:38 PM
    Author     : caitlinjuliaamparo
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.lostfound.models.User" %>
<%
    String contextPath = request.getContextPath();
    User currentUser = (User) session.getAttribute("currentUser");
    String currentUri = request.getRequestURI();
    boolean isFeed = currentUri.endsWith("/index.jsp") || currentUri.equals(contextPath + "/") || currentUri.equals(contextPath);
    boolean isReport = currentUri.endsWith("/report-item.jsp");
    boolean isAdminDash = currentUri.endsWith("/admin-dashboard.jsp");
    boolean isStudentDash = currentUri.endsWith("/student-dashboard.jsp");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Lost &amp; Found</title>
    <link rel="stylesheet" href="<%= contextPath %>/css/global.css">
</head>
<body>

    <header class="app-header">
        <div class="header-inner">
            <div class="header-brand">
                <h1 class="header-title">Lost &amp; Found</h1>
            </div>
            <div class="header-right">
                <div class="course-text">ICS2608</div>
                <div class="member-chip">
                    Amparo, Caitlin Julia &bull; Reyes, Aisha Jullienne &bull; Lorenzo, Jillianne
                </div>
            </div>
        </div>
    </header>

    <div class="app-shell">
        <aside class="app-sidebar">
            <div class="sidebar-section-label">Navigation</div>
            <nav class="sidebar-nav">
                <a href="<%= contextPath %>/index.jsp" class="sidebar-link <%= isFeed ? "active" : "" %>">
                    <svg class="sidebar-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                        <rect x="3" y="3" width="7" height="7" rx="1"></rect>
                        <rect x="14" y="3" width="7" height="7" rx="1"></rect>
                        <rect x="3" y="14" width="7" height="7" rx="1"></rect>
                        <rect x="14" y="14" width="7" height="7" rx="1"></rect>
                    </svg>
                    <span>Public Feed</span>
                </a>
                <a href="<%= contextPath %>/report-item.jsp" class="sidebar-link <%= isReport ? "active" : "" %>">
                    <svg class="sidebar-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                        <path d="M12 5v14"></path>
                        <path d="M5 12h14"></path>
                    </svg>
                    <span>Report Found Item</span>
                </a>
                <% if (currentUser != null) { %>
                    <% if ("ADMIN".equalsIgnoreCase(currentUser.getRole())) { %>
                        <a href="<%= contextPath %>/admin-dashboard.jsp" class="sidebar-link <%= isAdminDash ? "active" : "" %>">
                            <svg class="sidebar-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                                <path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"></path>
                            </svg>
                            <span>Security Console</span>
                        </a>
                    <% } else { %>
                        <a href="<%= contextPath %>/student-dashboard.jsp" class="sidebar-link <%= isStudentDash ? "active" : "" %>">
                            <svg class="sidebar-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true">
                                <path d="M14 2H6a2 2 0 0 0-2 2v16a2 2 0 0 0 2 2h12a2 2 0 0 0 2-2V8z"></path>
                                <polyline points="14 2 14 8 20 8"></polyline>
                                <line x1="16" y1="13" x2="8" y2="13"></line>
                                <line x1="16" y1="17" x2="8" y2="17"></line>
                            </svg>
                            <span>My Claims</span>
                        </a>
                    <% } %>
                <% } %>
            </nav>

            <div class="sidebar-footer">
                <% if (currentUser == null) { %>
                    <a href="<%= contextPath %>/login.jsp" class="btn btn-sm btn-login btn-block">Login</a>
                <% } else { %>
                    <div class="sidebar-user">
                        <span class="sidebar-user-name"><%= currentUser.getFullName() %></span>
                        <span class="sidebar-user-role"><%= currentUser.getRole() %></span>
                    </div>
                    <a href="<%= contextPath %>/logout" class="btn btn-sm btn-logout btn-block">Logout</a>
                <% } %>
            </div>
        </aside>

        <div class="page-wrapper">
            <div class="kiosk-frame">
                <main class="main-container">