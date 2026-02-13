<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.studentinfo.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if(user == null) {
        response.sendRedirect("../login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard</title>
    <link rel="stylesheet" href="../css/style.css">
</head>
<body>
    <div class="container dashboard">
        <div class="nav">
            <a href="dashboard.jsp">Dashboard</a>
            <a href="view-students.jsp">View All Students</a>
            <a href="search-student.jsp">Search Student</a>
            <a href="pending-approvals.jsp">Pending Approvals</a>
            <a href="../logout.jsp" style="float: right;">Logout</a>
        </div>
        
        <div class="card">
            <h2>Welcome, <%= user.getFullName() %></h2>
            <p>Role: <%= user.getRole() %></p>
        </div>
        
        <div class="card">
            <h3>Quick Actions</h3>
            <ul>
                <li><a href="view-students.jsp">View All Students</a></li>
                <li><a href="search-student.jsp">Search Student by Roll Number</a></li>
                <li><a href="pending-approvals.jsp">Approve Pending Students</a></li>
            </ul>
        </div>
    </div>
</body>
</html>
