<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Registration</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>
    <div class="container">
        <h2>Student Registration</h2>
        
        <% if(request.getAttribute("error") != null) { %>
            <div class="error"><%= request.getAttribute("error") %></div>
        <% } %>
        
        <form action="student-register" method="post" autocomplete="off">
            <div class="form-group">
                <label>Roll Number:</label>
                <input type="text" name="rollNo" autocomplete="off" required>
            </div>
            
            <div class="form-group">
                <label>Full Name:</label>
                <input type="text" name="fullName" autocomplete="off" required>
            </div>
            
            <div class="form-group">
                <label>Email:</label>
                <input type="email" name="email" autocomplete="off" required>
            </div>
            
            <div class="form-group">
                <label>Phone:</label>
                <input type="tel" name="phone" required>
            </div>
            
            <div class="form-group">
                <label>Branch:</label>
                <select name="branch" required>
                    <option value="">Select Branch</option>
                    <option value="Computer Science">Computer Science</option>
                    <option value="Information Technology">Information Technology</option>
                    <option value="Electronics">Electronics</option>
                    <option value="Mechanical">Mechanical</option>
                    <option value="Civil">Civil</option>
                </select>
            </div>
            
            <div class="form-group">
                <label>Class:</label>
                <select name="className" required>
                    <option value="">Select Class</option>
                    <option value="FE">First Year (FE)</option>
                    <option value="SE">Second Year (SE)</option>
                    <option value="TE">Third Year (TE)</option>
                    <option value="BE">Final Year (BE)</option>
                </select>
            </div>
            
            <div class="form-group">
                <label>Division:</label>
                <select name="division" required>
                    <option value="">Select Division</option>
                    <option value="A">A</option>
                    <option value="B">B</option>
                    <option value="C">C</option>
                </select>
            </div>
            
            <div class="form-group">
                <label>Semester:</label>
                <input type="number" name="semester" min="1" max="8" required>
            </div>
            
            <div class="form-group">
                <label>Date of Birth:</label>
                <input type="date" name="dob" required>
            </div>
            
            <div class="form-group">
                <label>Address:</label>
                <textarea name="address" rows="3" required></textarea>
            </div>
            
            <div class="form-group">
                <label>Password:</label>
                <input type="password" name="password" autocomplete="new-password" required>
            </div>
            
            <button type="submit">Register</button>
        </form>
        
        <div class="link">
            <a href="student-login.jsp">Already Registered? Login Here</a>
        </div>
    </div>
</body>
</html>
