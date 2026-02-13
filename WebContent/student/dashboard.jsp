<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.studentinfo.model.Student" %>
<%
    Student student = (Student) session.getAttribute("student");
    if(student == null) {
        response.sendRedirect("../student-login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Dashboard</title>
    <link rel="stylesheet" href="../css/style.css">
</head>
<body>
    <div class="container dashboard">
        <div class="nav">
            <a href="dashboard.jsp">Dashboard</a>
            <a href="profile.jsp">My Profile</a>
            <a href="edit-profile.jsp">Edit Profile</a>
            <a href="../logout.jsp" style="float: right;">Logout</a>
        </div>
        
        <div class="card">
            <h2>Welcome, <%= student.getFullName() %></h2>
            <p>Roll No: <%= student.getRollNo() %></p>
            <p>Branch: <%= student.getBranch() %></p>
            <p>Class: <%= student.getClassName() %> - <%= student.getDivision() %></p>
        </div>
        
        <div class="card">
            <h3>Quick Links</h3>
            <ul>
                <li><a href="profile.jsp">View Complete Profile</a></li>
                <li><a href="edit-profile.jsp">Edit My Profile</a></li>
            </ul>
        </div>
    </div>
</body>
</html>
