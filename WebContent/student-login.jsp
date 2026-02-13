<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Login</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="container">
        <h2>Student Login</h2>
        
        <% if(request.getAttribute("error") != null) { %>
            <div class="error"><%= request.getAttribute("error") %></div>
        <% } %>
        
        <% if(request.getAttribute("success") != null) { %>
            <div class="success"><%= request.getAttribute("success") %></div>
        <% } %>
        
        <form action="student-login" method="post" autocomplete="off">
            <div class="form-group">
                <label>Roll Number:</label>
                <input type="text" name="rollNo" autocomplete="off" required>
            </div>
            
            <div class="form-group">
                <label>Password:</label>
                <input type="password" name="password" autocomplete="new-password" required>
            </div>
            
            <button type="submit">Login</button>
        </form>
        
        <div class="link">
            <a href="student-register.jsp">New Student? Register Here</a><br>
            <a href="index.jsp">Back to Home</a>
        </div>
    </div>
</body>
</html>
