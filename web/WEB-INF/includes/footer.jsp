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
        <div class="footer-identifier">
            ICS2608 MACHINE PROBLEM 4 (MP4)
        </div>
        <div class="footer-date">
            Context Initialized (Listener): 
            <span>${applicationScope.serverLaunchTime != null ? applicationScope.serverLaunchTime : "Active Session"}</span>
            &nbsp;•&nbsp;
            Live Server Time: 
            <span><%= new SimpleDateFormat("MMMM dd, yyyy - hh:mm:ss a").format(new Date()) %></span>
            &nbsp;•&nbsp;
            Public Visitors: 
            <span><%= visitorCount %></span>
        </div>
    </footer>

</body>
</html>