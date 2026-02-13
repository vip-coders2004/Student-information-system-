package com.studentinfo.servlet;

import com.studentinfo.dao.StudentDAO;
import com.studentinfo.model.Student;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.Date;

public class UpdateProfileServlet extends HttpServlet {
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        Student currentStudent = (Student) session.getAttribute("student");
        
        if(currentStudent == null) {
            response.sendRedirect("student-login.jsp");
            return;
        }
        
        try {
            // Get updated information
            String rollNo = currentStudent.getRollNo(); // Roll number cannot be changed
            String fullName = request.getParameter("fullName");
            String email = request.getParameter("email");
            String phone = request.getParameter("phone");
            String branch = request.getParameter("branch");
            String className = request.getParameter("className");
            String division = request.getParameter("division");
            int semester = Integer.parseInt(request.getParameter("semester"));
            Date dob = Date.valueOf(request.getParameter("dob"));
            String address = request.getParameter("address");
            
            // Update student object
            currentStudent.setFullName(fullName);
            currentStudent.setEmail(email);
            currentStudent.setPhone(phone);
            currentStudent.setBranch(branch);
            currentStudent.setClassName(className);
            currentStudent.setDivision(division);
            currentStudent.setSemester(semester);
            currentStudent.setDateOfBirth(dob);
            currentStudent.setAddress(address);
            
            // Update in database
            StudentDAO studentDAO = new StudentDAO();
            if (studentDAO.updateStudent(currentStudent)) {
                // Update session with new data
                session.setAttribute("student", currentStudent);
                request.setAttribute("success", "Profile updated successfully!");
                request.getRequestDispatcher("student/edit-profile.jsp").forward(request, response);
            } else {
                request.setAttribute("error", "Failed to update profile");
                request.getRequestDispatcher("student/edit-profile.jsp").forward(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error: " + e.getMessage());
            request.getRequestDispatcher("student/edit-profile.jsp").forward(request, response);
        }
    }
}
