<%@page import="model.User"%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<%@ page import="java.util.List" %>
<%
    List<User> userList = (List<User>) request.getAttribute("userList");
    String q = request.getParameter("q");
%>
<!doctype html>
<html>
<head>
    <meta charset="utf-8">
    <title>Liste des utilisateurs</title>
    <style>
        table { border-collapse: collapse; width: 80%; margin: 20px auto;}
        th, td { border: 1px solid #ccc; padding: 8px; text-align:left;}
        a { text-decoration: none; color: blue; }
    </style>
</head>
<body>
    <div style="width:80%; margin:auto;">
        <h2>Utilisateurs</h2>
        <form action="${pageContext.request.contextPath}/users" method="get">
            <input type="hidden" name="action" value="search"/>
            <input type="text" name="q" placeholder="Recherche par nom" value="<%= q != null ? q : "" %>"/>
            <button type="submit">Rechercher</button>
            <a href="${pageContext.request.contextPath}/users?action=new" style="margin-left:20px;">Ajouter un utilisateur</a>
        </form>

        <table>
            <thead><tr><th>ID</th><th>Nom</th><th>Email</th><th>Actions</th></tr></thead>
            <tbody>
            <%
                if (userList != null) {
                    for (User u : userList) {
            %>
                <tr>
                    <td><%= u.getId() %></td>
                    <td><%= u.getNom() %></td>
                    <td><%= u.getEmail() %></td>
                    <td>
                        <a href="${pageContext.request.contextPath}/users?action=edit&id=<%= u.getId() %>">Modifier</a> |
                        <a href="${pageContext.request.contextPath}/users?action=delete&id=<%= u.getId() %>"
                           onclick="return confirm('Supprimer cet utilisateur ?');">Supprimer</a>
                    </td>
                </tr>
            <%
                    }
                }
            %>
            </tbody>
        </table>
    </div>
</body>
</html>
