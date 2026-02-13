<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin/Professor Login</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="container">
        <h2>Admin/Professor Login</h2>
        
        <% if(request.getAttribute("error") != null) { %>
            <div class="error"><%= request.getAttribute("error") %></div>
        <% } %>
        
        <form action="login" method="post" autocomplete="off">
            <div class="form-group">
                <label>Username:</label>
                <input type="text" name="username" autocomplete="off" required>
            </div>
            
            <div class="form-group">
                <label>Password:</label>
                <input type="password" name="password" autocomplete="current-password" required>
            </div>
            
            <button type="submit">Login</button>
        </form>
        
        <div class="link">
            <a href="index.jsp">Back to Home</a>
        </div>
    </div>
</body>
</html>
