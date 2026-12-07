<%-- 
    Document   : login
    Created on : 1 Dec 2026, 5:28:31 pm
    Author     : AHMAD DANISH AZHARIN BIN AHMAD JOSLI
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login - Campus Carpool</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="auth-card">
        <h2>Campus Carpool Login</h2>

        <% if (request.getAttribute("error") != null) { %>
            <div class="alert error">${error}</div>
        <% } %>
        <% if (request.getAttribute("success") != null) { %>
            <div class="alert success">${success}</div>
        <% } %>
        <% if ("true".equals(request.getParameter("logout"))) { %>
            <div class="alert success">Successfully logged out from the system.</div>
        <% } %>
        <% if ("unauthorized".equals(request.getParameter("error"))) { %>
            <div class="alert error">Please log in to access that page.</div>
        <% } %>

        <form action="${pageContext.request.contextPath}/login" method="POST">
            <label>Campus Email</label>
            <input type="email" name="email" placeholder="2026123456@student.uitm.edu.my" required>

            <label>Password</label>
            <input type="password" name="password" required>

            <button type="submit">LOGIN</button>
        </form>
        <p>Don't have an account? <a href="${pageContext.request.contextPath}/register.jsp">Sign Up</a></p>
    </div>
</body>
</html>
