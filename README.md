# Student Record Management System

## 📖 Overview
The **Student Record Management System** is a relational database designed to manage student-related data for a university or educational institution. Built using **MySQL**, it provides a robust structure to store and manage information about students, departments, courses, instructors, enrollments, and grades.

---

## ✨ Features
- **Comprehensive Schema**: Includes tables for Departments, Students, Courses, Instructors, Enrollments, Grades, and Course-Instructor assignments.  
- **Relationships**: Implements One-to-Many and Many-to-Many relationships with proper constraints.  
- **Data Integrity**: Enforces `PRIMARY KEY`, `FOREIGN KEY`, `NOT NULL`, and `UNIQUE` constraints.  
- **Sample Data**: Includes 10 sample records per table for testing and demonstration.  

---

## 🗄️ Database Schema

### Department
- Stores Department details.  
- **Columns**: `Department_ID (PK)`, `Department_Name (UNIQUE)`, `Department_Head`, `Location`

### Student
- Stores Student information.  
- **Columns**: `Student_ID (PK)`, `First_Name`, `Last_Name`, `Date_of_Birth`, `Email (UNIQUE)`, `Phone`, `Address`, `Department_ID (FK)`, `Admission_Date`  
- **Relationship**: One-to-Many with Department (`Department_ID`)

### Course
- Stores Course details.  
- **Columns**: `Course_ID (PK)`, `Course_Code (UNIQUE)`, `Course_Name`, `Credits`, `Department_ID (FK)`  
- **Relationship**: One-to-Many with Department (`Department_ID`)

### Instructor
- Stores Instructor information.  
- **Columns**: `Instructor_id (PK)`, `First_Name`, `Last_Name`, `Email (UNIQUE)`, `Department_ID (FK)`, `Hire_Date`  
- **Relationship**: One-to-Many with Department (`Department_ID`)

### Enrollment
- Manages Student-Course Enrollments (**Many-to-Many relationship between Student and Course**).  
- **Columns**: `Enrollment_ID (PK)`, `Student_ID (FK)`, `Course_ID (FK)`, `Enrollment_Date`  
- **Relationships**: Many-to-Many between Student and Course  
- **Constraint**: `UNIQUE (Student_ID, Course_ID)`

### Grade
- Stores Grades for Enrollments.  
- **Columns**: `Grade_ID (PK)`, `Enrollment_ID (FK)`, `Grade_Value`, `Semester`  
- **Relationship**: One-to-Many with Enrollment (`Enrollment_ID`)

### Course_Instructor
- Manages Course-Instructor Assignments (**Many-to-Many relationship between Course and Instructor**).  
- **Columns**: `Course_Instructor_ID (PK)`, `Course_ID (FK)`, `Instructor_ID (FK)`, `Semester`  
- **Constraint**: `UNIQUE (Course_ID, Instructor_ID, Semester)`

---

## ⚙️ Prerequisites
- **MySQL**: Version 5.7 or later  
- **MySQL Client**: MySQL Workbench, phpMyAdmin, or command-line interface  
- **Storage**: ~10 MB for the database with sample data  

---

## 🚀 Installation

1. **Clone or Download the SQL File**  
   Obtain the `Student_Database.sql` file containing the database schema and sample data.  

2. **Set Up MySQL**  
   Ensure MySQL is installed and running.  
   Log in:  
   ```bash
   mysql -u root -p
   ```

3. **Create and Populate the Database**  
   ```bash
   mysql -u root -p Student_Database < Student_Database.sql
   ```  
   Or via MySQL Workbench:  
   - Open the SQL file.  
   - Execute the script (`Ctrl+Shift+Enter` or lightning bolt icon).  

4. **Verify Installation**  
   ```sql
   USE StudentDB;
   SHOW TABLES;
   SELECT * FROM Department LIMIT 5;
   ```

---

## 🛠️ Usage

### List all students in a Department:
```sql
SELECT 
    S.First_Name, 
    S.Last_Name, 
    D.Department_Name
FROM Student S
INNER JOIN Department D ON S.Department_ID = D.Department_ID
WHERE D.Department_Name = 'Computer Science';
```

### View Student Grades for a Course:
```sql
SELECT 
    S.First_Name, 
    S.Last_Name, 
    C.Course_Name, 
    G.Grade_Value
FROM Student S
INNER JOIN Enrollment E ON S.Student_ID = E.Student_ID
INNER JOIN Course C ON E.Course_ID = C.Course_ID
INNER JOIN Grade G ON E.Enrollment_ID = G.Enrollment_ID
WHERE C.Course_Code = 'CS101';
```

### List Instructors for a Course in a specific Semester:
```sql
SELECT 
    I.First_Name, 
    I.Last_Name, 
    C.Course_Name
FROM Instructor I
INNER JOIN Course_Instructor CI ON I.Instructor_ID = CI.Instructor_ID
INNER JOIN Course C ON CI.Course_ID = C.Course_ID
WHERE CI.Semester = 'Fall 2025';
```

---

## 📊 Sample Data
- Each table contains **10 sample records**.  
- Data includes realistic Names, Emails, Dates, and Relationships.  
- Example:  
  - Student: *John Doe* (`john.doe@university.com`)  
  - Enrolled in: *CS101*  
  - With grades stored in **Grade** table.  

---

## 🔗 Relationships
- **One-to-Many**  
  - Department → Student  
  - Department → Course  
  - Department → Instructor  
  - Enrollment → Grade  

- **Many-to-Many**  
  - Student ↔ Course (via Enrollment)  
  - Course ↔ Instructor (via Course_Instructor)  

---

## 🛡️ Constraints
- **PRIMARY KEY**: Unique identifiers for each record.  
- **FOREIGN KEY**: Maintains referential integrity.  
- **NOT NULL**: Ensures required fields are filled.  
- **UNIQUE**: Prevents duplicate values (e.g., `Email`, `Course_Code`).  

---

## 📝 Notes
- Designed for scalability — supports additional records.  
- Sample data is for demo only; replace with real data in production.  
- Use indexing on frequently queried columns (e.g., `Email`, `Course_Code`) for performance.  

---

## 🤝 Contributing
1. Fork the repository.  
2. Create a new branch.  
3. Submit a pull request with a clear description of changes.  

---

## 📄 License
This project is licensed under the **MIT License**.