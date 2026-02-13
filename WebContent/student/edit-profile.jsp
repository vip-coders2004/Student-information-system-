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
    <title>Edit Profile</title>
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
            <h2>Edit My Profile</h2>
            
            <% if(request.getAttribute("error") != null) { %>
                <div class="error"><%= request.getAttribute("error") %></div>
            <% } %>
            
            <% if(request.getAttribute("success") != null) { %>
                <div class="success"><%= request.getAttribute("success") %></div>
            <% } %>
            
            <form action="../update-profile" method="post" autocomplete="off">
                <div class="form-group">
                    <label>Roll Number:</label>
                    <input type="text" name="rollNo" value="<%= student.getRollNo() %>" readonly style="background: #f0f0f0;">
                </div>
                
                <div class="form-group">
                    <label>Full Name:</label>
                    <input type="text" name="fullName" value="<%= student.getFullName() %>" required>
                </div>
                
                <div class="form-group">
                    <label>Email:</label>
                    <input type="email" name="email" value="<%= student.getEmail() %>" required>
                </div>
                
                <div class="form-group">
                    <label>Phone:</label>
                    <input type="tel" name="phone" value="<%= student.getPhone() %>" required>
                </div>
                
                <div class="form-group">
                    <label>Branch:</label>
                    <select name="branch" required>
                        <option value="Computer Science" <%= student.getBranch().equals("Computer Science") ? "selected" : "" %>>Computer Science</option>
                        <option value="Information Technology" <%= student.getBranch().equals("Information Technology") ? "selected" : "" %>>Information Technology</option>
                        <option value="Electronics" <%= student.getBranch().equals("Electronics") ? "selected" : "" %>>Electronics</option>
                        <option value="Mechanical" <%= student.getBranch().equals("Mechanical") ? "selected" : "" %>>Mechanical</option>
                        <option value="Civil" <%= student.getBranch().equals("Civil") ? "selected" : "" %>>Civil</option>
                    </select>
                </div>
                
                <div class="form-group">
                    <label>Class:</label>
                    <select name="className" required>
                        <option value="FE" <%= student.getClassName().equals("FE") ? "selected" : "" %>>First Year (FE)</option>
                        <option value="SE" <%= student.getClassName().equals("SE") ? "selected" : "" %>>Second Year (SE)</option>
                        <option value="TE" <%= student.getClassName().equals("TE") ? "selected" : "" %>>Third Year (TE)</option>
                        <option value="BE" <%= student.getClassName().equals("BE") ? "selected" : "" %>>Final Year (BE)</option>
                    </select>
                </div>
                
                <div class="form-group">
                    <label>Division:</label>
                    <select name="division" required>
                        <option value="A" <%= student.getDivision().equals("A") ? "selected" : "" %>>A</option>
                        <option value="B" <%= student.getDivision().equals("B") ? "selected" : "" %>>B</option>
                        <option value="C" <%= student.getDivision().equals("C") ? "selected" : "" %>>C</option>
                    </select>
                </div>
                
                <div class="form-group">
                    <label>Semester:</label>
                    <input type="number" name="semester" min="1" max="8" value="<%= student.getSemester() %>" required>
                </div>
                
                <div class="form-group">
                    <label>Date of Birth:</label>
                    <input type="date" name="dob" value="<%= student.getDateOfBirth() %>" required>
                </div>
                
                <div class="form-group">
                    <label>Address:</label>
                    <textarea name="address" rows="3" required><%= student.getAddress() %></textarea>
                </div>
                
                <button type="submit">Update Profile</button>
            </form>
            
            <div style="margin-top: 20px;">
                <a href="profile.jsp" style="color: #667eea;">Cancel and go back to profile</a>
            </div>
        </div>
    </div>
</body>
</html>
