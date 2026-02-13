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
    <title>My Profile</title>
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
            <h2>My Profile</h2>
            
            <table>
                <tr><th>Roll Number</th><td><%= student.getRollNo() %></td></tr>
                <tr><th>Full Name</th><td><%= student.getFullName() %></td></tr>
                <tr><th>Email</th><td><%= student.getEmail() %></td></tr>
                <tr><th>Phone</th><td><%= student.getPhone() %></td></tr>
                <tr><th>Branch</th><td><%= student.getBranch() %></td></tr>
                <tr><th>Class</th><td><%= student.getClassName() %></td></tr>
                <tr><th>Division</th><td><%= student.getDivision() %></td></tr>
                <tr><th>Semester</th><td><%= student.getSemester() %></td></tr>
                <tr><th>Date of Birth</th><td><%= student.getDateOfBirth() %></td></tr>
                <tr><th>Address</th><td><%= student.getAddress() %></td></tr>
            </table>
            
            <div style="margin-top: 20px;">
                <a href="edit-profile.jsp" style="display: inline-block; padding: 10px 20px; background: #667eea; color: white; text-decoration: none; border-radius: 5px;">
                    Edit Profile
                </a>
            </div>
        </div>
    </div>
</body>
</html>
