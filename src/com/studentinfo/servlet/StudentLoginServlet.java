package com.studentinfo.servlet;

import com.studentinfo.dao.StudentDAO;
import com.studentinfo.model.Student;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class StudentLoginServlet extends HttpServlet {
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String rollNo = request.getParameter("rollNo");
        String password = request.getParameter("password");
        
        try {
            StudentDAO studentDAO = new StudentDAO();
            Student student = studentDAO.getStudentByRollNo(rollNo);
            
            if (student != null && student.getPassword().equals(password)) {
                if (student.isApproved()) {
                    HttpSession session = request.getSession();
                    session.setAttribute("student", student);
                    response.sendRedirect("student/dashboard.jsp");
                } else {
                    request.setAttribute("error", "Your account is pending approval");
                    request.getRequestDispatcher("student-login.jsp").forward(request, response);
                }
            } else {
                request.setAttribute("error", "Invalid credentials");
                request.getRequestDispatcher("student-login.jsp").forward(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Database error: " + e.getMessage());
            request.getRequestDispatcher("student-login.jsp").forward(request, response);
        }
    }
}
