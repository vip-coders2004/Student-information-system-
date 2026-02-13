<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.studentinfo.model.User, com.studentinfo.model.Student, com.studentinfo.dao.StudentDAO, java.util.List" %>
<%
    User user = (User) session.getAttribute("user");
    if(user == null) {
        response.sendRedirect("../login.jsp");
        return;
    }
    
    // Handle approval
    String approveRollNo = request.getParameter("approve");
    if(approveRollNo != null) {
        try {
            StudentDAO dao = new StudentDAO();
            dao.approveStudent(approveRollNo);
        } catch(Exception e) {
            e.printStackTrace();
        }
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Pending Approvals</title>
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
            <h2>Pending Student Approvals</h2>
            
            <%
                try {
                    StudentDAO dao = new StudentDAO();
                    List<Student> students = dao.getAllStudents();
                    boolean hasPending = false;
                    
                    if(students != null && !students.isEmpty()) {
            %>
                        <table>
                            <tr>
                                <th>Roll No</th>
                                <th>Name</th>
                                <th>Branch</th>
                                <th>Class</th>
                                <th>Email</th>
                                <th>Action</th>
                            </tr>
            <%
                        for(Student student : students) {
                            if(!student.isApproved()) {
                                hasPending = true;
            %>
                            <tr>
                                <td><%= student.getRollNo() %></td>
                                <td><%= student.getFullName() %></td>
                                <td><%= student.getBranch() %></td>
                                <td><%= student.getClassName() %></td>
                                <td><%= student.getEmail() %></td>
                                <td>
                                    <a href="?approve=<%= student.getRollNo() %>" 
                                       style="background: #4CAF50; color: white; padding: 5px 10px; text-decoration: none; border-radius: 3px;">
                                        Approve
                                    </a>
                                </td>
                            </tr>
            <%
                            }
                        }
            %>
                        </table>
            <%
                        if(!hasPending) {
            %>
                            <p>No pending approvals</p>
            <%
                        }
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
