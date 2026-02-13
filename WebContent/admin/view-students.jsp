<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.studentinfo.model.User, com.studentinfo.model.Student, com.studentinfo.dao.StudentDAO, java.util.List" %>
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
    <title>View Students</title>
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
            <h2>All Students</h2>
            
            <%
                try {
                    StudentDAO dao = new StudentDAO();
                    List<Student> students = dao.getAllStudents();
                    
                    if(students != null && !students.isEmpty()) {
            %>
                        <table>
                            <tr>
                                <th>Roll No</th>
                                <th>Name</th>
                                <th>Branch</th>
                                <th>Class</th>
                                <th>Division</th>
                                <th>Email</th>
                                <th>Status</th>
                            </tr>
            <%
                        for(Student student : students) {
            %>
                            <tr>
                                <td><%= student.getRollNo() %></td>
                                <td><%= student.getFullName() %></td>
                                <td><%= student.getBranch() %></td>
                                <td><%= student.getClassName() %></td>
                                <td><%= student.getDivision() %></td>
                                <td><%= student.getEmail() %></td>
                                <td><%= student.isApproved() ? "Approved" : "Pending" %></td>
                            </tr>
            <%
                        }
            %>
                        </table>
            <%
                    } else {
            %>
                        <p>No students found</p>
            <%
                    }
                } catch(Exception e) {
            %>
                    <div class="error">Error: <%= e.getMessage() %></div>
            <%
                }
            %>
        </div>
    </div>
</body>
</html>
