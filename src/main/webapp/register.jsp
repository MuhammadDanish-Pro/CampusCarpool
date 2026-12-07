<%-- 
    Document   : register
    Created on : 1 Dec 2026, 5:28:40 pm
    Author     : AHMAD DANISH AZHARIN BIN AHMAD JOSLI
--%>

<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Sign Up - Campus Carpool</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="auth-card">
        <h2>Create Account</h2>

        <% if (request.getAttribute("error") != null) { %>
            <div class="alert error">${error}</div>
        <% } %>

        <form action="${pageContext.request.contextPath}/register" method="POST">
            <label>Full Name</label>
            <input type="text" name="fullName" required>

            <label>Student / Staff ID</label>
            <input type="text" name="studentStaffId" placeholder="2026132067" required>

            <label>Campus Email</label>
            <input type="email" name="email" placeholder="2026132067@student.uitm.edu.my" required>

            <label>Phone Number</label>
            <input type="text" name="phoneNumber" placeholder="011-12345678" required>

            <label>Password</label>
            <input type="password" name="password" required>

            <label>Role</label>
            <select name="role" required>
                <option value="">-- Choose Role --</option>
                <option value="Driver">Driver</option>
                <option value="Passenger">Passenger</option>
            </select>

            <button type="submit">CREATE ACCOUNT</button>
        </form>
        <p>Already have an account? <a href="${pageContext.request.contextPath}/login.jsp">Login</a></p>
    </div>
</body>
</html>
