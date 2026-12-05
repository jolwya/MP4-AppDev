<%-- 
    Document   : footer
    Created on : 11 22, 26, 9:03:43 PM
    Author     : caitlinjuliaamparo
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.text.SimpleDateFormat, java.util.Date, java.util.concurrent.atomic.AtomicInteger" %>
<%
    AtomicInteger counter = (AtomicInteger) application.getAttribute("visitorCounter");
    int visitorCount = (counter != null) ? counter.incrementAndGet() : 0;
%>

            </main>
        </div>
    </div>
    </div>

    <footer class="app-footer">
        <div class="footer-inner">
            <div class="footer-left">
                <div class="footer-identifier">MACHINE PROBLEM 4 (MP4)</div>
                <div class="footer-date">
                    <span>${applicationScope.serverLaunchTime != null ? applicationScope.serverLaunchTime : "Active Session"}</span>
                </div>
            </div>
            <div class="footer-right">
                <div class="footer-date">
                    Live Server Time: <span><%= new SimpleDateFormat("MMMM dd, yyyy - hh:mm:ss a").format(new Date()) %></span>
                </div>
                <div class="footer-date">
                    Public Visitors: <span><%= visitorCount %></span>
                </div>
            </div>
        </div>
    </footer>

</body>
</html>