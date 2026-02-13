# Student Information Management System

A web application for managing student information with separate interfaces for students and administrators/professors.

## Features

### Admin/Professor Features
- Login authentication
- View all students
- Search students by roll number
- Approve pending student registrations
- View student details (branch, class, division, results, attendance)

### Student Features
- Self-registration
- Login after admin approval
- View personal profile
- Update information

## Technology Stack

- **Frontend**: HTML, CSS, JSP
- **Backend**: Java Servlets, JDBC
- **Database**: MySQL
- **Server**: Apache Tomcat (or any Java EE server)

## Project Structure

```
student-info-system/
├── src/
│   └── com/studentinfo/
│       ├── model/          # Data models (User, Student)
│       ├── dao/            # Database access objects
│       ├── servlet/        # Servlets for handling requests
│       └── util/           # Utility classes (DB connection)
├── web/
│   ├── WEB-INF/
│   │   └── web.xml        # Servlet configuration
│   ├── css/               # Stylesheets
│   ├── admin/             # Admin JSP pages
│   ├── student/           # Student JSP pages
│   └── *.jsp              # Login and registration pages
└── database/
    └── schema.sql         # Database schema
```

## Setup Instructions

### 1. Database Setup

1. Install MySQL
2. Create database and tables:
```sql
mysql -u root -p < database/schema.sql
```

3. Update database credentials in `src/com/studentinfo/util/DBConnection.java`:
```java
private static final String USER = "root";
private static final String PASSWORD = "your_password";
```

### 2. Project Setup

1. Install Apache Tomcat server
2. Add MySQL JDBC driver to your project:
   - Download `mysql-connector-java-x.x.x.jar`
   - Place in `WEB-INF/lib/` folder

3. Compile Java files:
```bash
javac -d build/classes -cp "lib/*" src/com/studentinfo/**/*.java
```

4. Create WAR file or deploy directly to Tomcat

### 3. Deploy Application

1. Copy the project to Tomcat's `webapps` directory
2. Start Tomcat server
3. Access application at: `http://localhost:8080/student-info-system/`

## Default Login Credentials

### Admin
- Username: `admin`
- Password: `admin123`

### Professor
- Username: `prof1`
- Password: `prof123`

## Usage Flow

1. **Student Registration**:
   - Student visits the application
   - Clicks "Student Login" → "Register Here"
   - Fills registration form
   - Waits for admin approval

2. **Admin Approval**:
   - Admin logs in
   - Goes to "Pending Approvals"
   - Approves student registration

3. **Student Access**:
   - Student logs in with roll number and password
   - Views and manages profile

4. **Professor Search**:
   - Professor logs in
   - Searches student by roll number
   - Views complete student information

## Database Schema

### Tables

1. **users** - Admin and professor accounts
2. **students** - Student information
3. **results** - Student exam results
4. **attendance** - Student attendance records

## Future Enhancements

- Add result management
- Add attendance tracking
- Email notifications
- Password encryption
- File upload for documents
- Report generation
- Bulk student import

## Notes

- Change default passwords after first login
- Update MySQL credentials in DBConnection.java
- Ensure MySQL JDBC driver is in classpath
- Configure Tomcat properly for JSP/Servlet support
