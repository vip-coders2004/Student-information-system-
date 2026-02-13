package com.studentinfo.servlet;

import com.studentinfo.dao.StudentDAO;
import com.studentinfo.model.Student;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Date;

public class StudentRegisterServlet extends HttpServlet {
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        try {
            Student student = new Student();
            student.setRollNo(request.getParameter("rollNo"));
            student.setFullName(request.getParameter("fullName"));
            student.setEmail(request.getParameter("email"));
            student.setPhone(request.getParameter("phone"));
            student.setBranch(request.getParameter("branch"));
            student.setClassName(request.getParameter("className"));
            student.setDivision(request.getParameter("division"));
            student.setSemester(Integer.parseInt(request.getParameter("semester")));
            student.setDateOfBirth(Date.valueOf(request.getParameter("dob")));
            student.setAddress(request.getParameter("address"));
            student.setPassword(request.getParameter("password"));
            
            StudentDAO studentDAO = new StudentDAO();
            if (studentDAO.registerStudent(student)) {
                request.setAttribute("success", "Registration successful! You can now login.");
                request.getRequestDispatcher("student-login.jsp").forward(request, response);
            } else {
                request.setAttribute("error", "Registration failed");
                request.getRequestDispatcher("student-register.jsp").forward(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error: " + e.getMessage());
            request.getRequestDispatcher("student-register.jsp").forward(request, response);
        }
    }
}
