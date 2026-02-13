package com.studentinfo.dao;

import com.studentinfo.model.Student;
import com.studentinfo.util.DBConnection;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class StudentDAO {
    
    public boolean registerStudent(Student student) throws SQLException {
        // Auto-approve students on registration (set is_approved = TRUE)
        String sql = "INSERT INTO students (roll_no, full_name, email, phone, branch, class, division, semester, date_of_birth, address, password, is_approved) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, TRUE)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, student.getRollNo());
            stmt.setString(2, student.getFullName());
            stmt.setString(3, student.getEmail());
            stmt.setString(4, student.getPhone());
            stmt.setString(5, student.getBranch());
            stmt.setString(6, student.getClassName());
            stmt.setString(7, student.getDivision());
            stmt.setInt(8, student.getSemester());
            stmt.setDate(9, student.getDateOfBirth());
            stmt.setString(10, student.getAddress());
            stmt.setString(11, student.getPassword());
            return stmt.executeUpdate() > 0;
        }
    }

    public Student getStudentByRollNo(String rollNo) throws SQLException {
        String sql = "SELECT * FROM students WHERE roll_no = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, rollNo);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return extractStudent(rs);
            }
        }
        return null;
    }

    public List<Student> getAllStudents() throws SQLException {
        List<Student> students = new ArrayList<>();
        String sql = "SELECT * FROM students ORDER BY roll_no";
        try (Connection conn = DBConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                students.add(extractStudent(rs));
            }
        }
        return students;
    }

    public List<Student> getStudentsByBranchAndClass(String branch, String className) throws SQLException {
        List<Student> students = new ArrayList<>();
        String sql = "SELECT * FROM students WHERE branch = ? AND class = ? ORDER BY roll_no";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, branch);
            stmt.setString(2, className);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                students.add(extractStudent(rs));
            }
        }
        return students;
    }

    public boolean approveStudent(String rollNo) throws SQLException {
        String sql = "UPDATE students SET is_approved = TRUE WHERE roll_no = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, rollNo);
            return stmt.executeUpdate() > 0;
        }
    }

    public boolean updateStudent(Student student) throws SQLException {
        String sql = "UPDATE students SET full_name = ?, email = ?, phone = ?, branch = ?, class = ?, division = ?, semester = ?, date_of_birth = ?, address = ? WHERE roll_no = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, student.getFullName());
            stmt.setString(2, student.getEmail());
            stmt.setString(3, student.getPhone());
            stmt.setString(4, student.getBranch());
            stmt.setString(5, student.getClassName());
            stmt.setString(6, student.getDivision());
            stmt.setInt(7, student.getSemester());
            stmt.setDate(8, student.getDateOfBirth());
            stmt.setString(9, student.getAddress());
            stmt.setString(10, student.getRollNo());
            return stmt.executeUpdate() > 0;
        }
    }

    private Student extractStudent(ResultSet rs) throws SQLException {
        Student student = new Student();
        student.setStudentId(rs.getInt("student_id"));
        student.setRollNo(rs.getString("roll_no"));
        student.setFullName(rs.getString("full_name"));
        student.setEmail(rs.getString("email"));
        student.setPhone(rs.getString("phone"));
        student.setBranch(rs.getString("branch"));
        student.setClassName(rs.getString("class"));
        student.setDivision(rs.getString("division"));
        student.setSemester(rs.getInt("semester"));
        student.setDateOfBirth(rs.getDate("date_of_birth"));
        student.setAddress(rs.getString("address"));
        student.setApproved(rs.getBoolean("is_approved"));
        student.setPassword(rs.getString("password")); // Added password field
        return student;
    }
}
