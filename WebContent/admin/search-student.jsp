<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.studentinfo.model.User, com.studentinfo.model.Student, com.studentinfo.dao.StudentDAO" %>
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
    <title>Search Student</title>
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
            <h2>Search Student by Roll Number</h2>
            
            <form method="get">
                <div class="form-group">
                    <label>Roll Number:</label>
                    <input type="text" name="rollNo" required>
                </div>
                <button type="submit">Search</button>
            </form>
            
            <%
                String rollNo = request.getParameter("rollNo");
                if(rollNo != null && !rollNo.isEmpty()) {
                    try {
                        StudentDAO dao = new StudentDAO();
                        Student student = dao.getStudentByRollNo(rollNo);
                        
                        if(student != null) {
            %>
                            <h3 style="margin-top: 30px;">Student Details</h3>
                            <table>
                                <tr><th>Roll No</th><td><%= student.getRollNo() %></td></tr>
                                <tr><th>Name</th><td><%= student.getFullName() %></td></tr>
                                <tr><th>Email</th><td><%= student.getEmail() %></td></tr>
                                <tr><th>Phone</th><td><%= student.getPhone() %></td></tr>
                                <tr><th>Branch</th><td><%= student.getBranch() %></td></tr>
                                <tr><th>Class</th><td><%= student.getClassName() %></td></tr>
                                <tr><th>Division</th><td><%= student.getDivision() %></td></tr>
                                <tr><th>Semester</th><td><%= student.getSemester() %></td></tr>
                                <tr><th>DOB</th><td><%= student.getDateOfBirth() %></td></tr>
                                <tr><th>Address</th><td><%= student.getAddress() %></td></tr>
                                <tr><th>Status</th><td><%= student.isApproved() ? "Approved" : "Pending" %></td></tr>
                            </table>
            <%
                        } else {
            %>
                            <div class="error" style="margin-top: 20px;">Student not found</div>
            <%
                        }
                    } catch(Exception e) {
            %>
                        <div class="error" style="margin-top: 20px;">Error: <%= e.getMessage() %></div>
            <%
                    }
                }
            %>
        </div>
    </div>
</body>
</html>
