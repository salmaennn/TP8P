<%@page import="model.User"%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%
    String action = (String) request.getAttribute("action");
    User user = (User) request.getAttribute("user");
    if (action == null) action = "insert";
    String nom = request.getParameter("nom");
    String email = request.getParameter("email");
    if (user != null) { nom = user.getNom(); email = user.getEmail(); }
    String error = (String) request.getAttribute("error");
%>
<!doctype html>
<html>
<head>
    <meta charset="utf-8">
    <title><%= ("update".equals(action) ? "Modifier" : "Ajouter") %> Utilisateur</title>
    <style> label { display:block; margin-top:8px; } </style>
</head>
<body>
    <div style="width:400px; margin:40px auto;">
        <h2><%= ("update".equals(action) ? "Modifier" : "Ajouter") %> Utilisateur</h2>
        <% if (error != null) { %>
            <div style="color:red;"><%= error %></div>
        <% } %>

        <form action="${pageContext.request.contextPath}/users" method="post">
            <input type="hidden" name="action" value="<%= action %>"/>
            <% if ("update".equals(action)) { %>
                <input type="hidden" name="id" value="<%= user.getId() %>"/>
            <% } %>
            <label>Nom</label>
            <input type="text" name="nom" value="<%= nom != null ? nom : "" %>" required />

            <label>Email</label>
            <input type="email" name="email" value="<%= email != null ? email : "" %>" required />

            <div style="margin-top:12px;">
                <button type="submit"><%= ("update".equals(action) ? "Mettre à jour" : "Ajouter") %></button>
                <a href="${pageContext.request.contextPath}/users">Annuler</a>
            </div>
        </form>
    </div>
</body>
</html>
