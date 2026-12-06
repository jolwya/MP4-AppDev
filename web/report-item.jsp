<%-- 
    Document   : report-item
    Created on : 11 22, 26, 9:06:15 PM
    Author     : caitlinjuliaamparo
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.lostfound.models.User" %>
<%
    String contextPath = request.getContextPath();
    User currentUser = (User) session.getAttribute("currentUser");
    if (currentUser == null) {
        response.sendRedirect(contextPath + "/login.jsp");
        return;
    }
%>
<jsp:include page="/WEB-INF/includes/header.jsp" />

<div style="max-width: 820px; margin: 0 auto;">
    <div class="page-title-chip-wrap">
        <h2 class="page-title-chip">Report Lost Item</h2>
    </div>

    <% if (request.getParameter("error") != null) { %>
        <div class="alert alert-danger">
            Please fill in all mandatory fields marked with an asterisk (*).
        </div>
    <% } %>

    <% if (request.getParameter("success") != null) { %>
        <div class="alert alert-success">
            Item custody record logged successfully! The item has been placed in verification queue.
        </div>
    <% } %>

    <form action="<%= contextPath %>/item" method="POST">
        <input type="hidden" name="action" value="reportItem">

        <div class="grid-2">
            <div class="form-group">
                <label for="itemName">Item Name *</label>
                <input type="text" id="itemName" name="itemName" class="form-control" placeholder="e.g., Casio fx-991EX, Hydro Flask 32oz, UST ID" required>
            </div>

            <div class="form-group">
                <label for="category">Category *</label>
                <select id="category" name="category" class="form-control" required>
                    <option value="Electronics">Electronics &amp; Gadgets</option>
                    <option value="Identification">IDs, Cards &amp; Wallets</option>
                    <option value="Tumblers">Tumblers &amp; Water Bottles</option>
                    <option value="Stationery">Books, Calculators &amp; Notes</option>
                    <option value="Personal">Keys, Bags &amp; Accessories</option>
                    <option value="Other">Other Miscellaneous</option>
                </select>
            </div>
        </div>

        <div class="grid-2">
            <div class="form-group">
                <label for="locationFound">Location Found *</label>
                <select id="locationFound" name="locationFound" class="form-control" required>
                    <option value="Central Laboratory">Central Laboratory</option>
                    <option value="Main Building">Main Building</option>
                    <option value="Beato Angelico Building">Beato Angelico Building</option>
                    <option value="Buenaventura Garcia Paredes, O.P. Building">Buenaventura Garcia Paredes, O.P. Building</option>
                    <option value="Roque Ruano Building">Roque Ruaño Building</option>
                    <option value="Albertus Magnus Building">Albertus Magnus Building</option>
                    <option value="St. Martin de Porres Building">St. Martin de Porres Building</option>
                    <option value="St. Raymund de Peñafort Building">St. Raymund de Peñafort Building</option>
                    <option value="Q-Pavilion">Quadricentennial Pavilion</option>
                    <option value="St. Pier Giorgio Frassati, O.P. Building">St. Pier Giorgio Frassati, O.P. Building</option>
                </select>
            </div>

            <div class="form-group">
                <label for="lockerStation">Assigned Custody Locker *</label>
                <select id="lockerStation" name="lockerStation" class="form-control" required>
                    <option value="Locker A-01 (Security Office)">Locker A-01 (Security Office)</option>
                    <option value="Locker A-02 (Central Desk)">Locker A-02 (Central Desk)</option>
                    <option value="Locker B-03 (Building Lobby)">Locker B-03 (Building Lobby)</option>
                    <option value="Locker C-04 (Admin Vault)">Locker C-04 (Admin Vault)</option>
                </select>
            </div>
        </div>

        <div class="grid-2">
            <div class="form-group">
                <label for="finderName">Surrendered By (Full Name) *</label>
                <input type="text" id="finderName" name="finderName" class="form-control" 
                       value="<%= (currentUser != null) ? currentUser.getFullName() : "" %>" 
                       placeholder="e.g., Juan Dela Cruz" required>
            </div>

            <div class="form-group">
                <label for="contactInfo">Contact Number / Email *</label>
                <input type="text" id="contactInfo" name="contactInfo" class="form-control" placeholder="e.g., 0917-000-0000 or email@ust.edu.ph" required>
            </div>
        </div>

        <div class="form-group">
            <label for="description">Item Description</label>
            <input type="text" id="description" name="description" class="form-control" placeholder="e.g., Black pouch, green Snoopy sticker on lid, minor scratch on corner">
        </div>

        <div style="display: flex; justify-content: space-between; align-items: center; margin-top: 1.5rem; flex-wrap: wrap; gap: 0.75rem;">
            <a href="index.jsp" class="btn btn-secondary">&larr; Return to Home</a>
            <button type="submit" class="btn btn-success">Submit Custody Record &rarr;</button>
        </div>
    </form>
</div>

<jsp:include page="/WEB-INF/includes/footer.jsp" />