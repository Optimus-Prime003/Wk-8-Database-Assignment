-- Creating the database
CREATE DATABASE StudentDB;

-- Tell the engine which database to work with
USE StudentDB;

-- Creating Department table
CREATE TABLE Department (
    Department_ID INT AUTO_INCREMENT PRIMARY KEY,
    Department_Name VARCHAR(100) NOT NULL UNIQUE,
    Department_Head VARCHAR(100) NOT NULL,
    Location VARCHAR(100)
);

-- Creating Student table
CREATE TABLE Student (
    Student_ID INT AUTO_INCREMENT PRIMARY KEY,
    First_Name VARCHAR(50) NOT NULL,
    Last_Name VARCHAR(50) NOT NULL,
    Date_of_Birth DATE NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    Phone VARCHAR(15),
    Address VARCHAR(200),
    Department_ID INT,
    Admission_Date DATE NOT NULL,
    FOREIGN KEY (Department_ID) REFERENCES Department(Department_ID)
);

-- Creating Course table
CREATE TABLE Course (
    Course_ID INT AUTO_INCREMENT PRIMARY KEY,
    Course_Code VARCHAR(10) NOT NULL UNIQUE,
    Course_Name VARCHAR(100) NOT NULL,
    Credits INT NOT NULL,
    Department_ID INT,
    FOREIGN KEY (Department_ID) REFERENCES Department(Department_ID)
);

-- Creating Instructor table
CREATE TABLE Instructor (
    Instructor_ID INT AUTO_INCREMENT PRIMARY KEY,
    First_Name VARCHAR(50) NOT NULL,
    Last_Name VARCHAR(50) NOT NULL,
    Email VARCHAR(100) NOT NULL UNIQUE,
    Department_ID INT,
    Hire_Date DATE NOT NULL,
    FOREIGN KEY (Department_ID) REFERENCES Department(Department_ID)
);

-- Creating Enrollment table (Many-to-Many between Student and Course)
CREATE TABLE Enrollment (
    Enrollment_ID INT AUTO_INCREMENT PRIMARY KEY,
    Student_ID INT,
    Course_ID INT,
    Enrollment_Date DATE NOT NULL,
    FOREIGN KEY (Student_ID) REFERENCES Student(Student_ID),
    FOREIGN KEY (Course_ID) REFERENCES Course(Course_ID),
    UNIQUE (Student_ID, Course_ID)
);

-- Creating Grade table (One-to-Many from Enrollment)
CREATE TABLE Grade (
    Grade_ID INT AUTO_INCREMENT PRIMARY KEY,
    Enrollment_ID INT,
    Grade_Value DECIMAL(4,2) NOT NULL,
    Semester VARCHAR(20) NOT NULL,
    FOREIGN KEY (Enrollment_ID) REFERENCES Enrollment(Enrollment_ID)
);

-- Creating Course_Instructor table (Many-to-Many between Course and Instructor)
CREATE TABLE Course_Instructor (
    Course_Instructor_ID INT AUTO_INCREMENT PRIMARY KEY,
    Course_ID INT,
    Instructor_ID INT,
    Semester VARCHAR(20) NOT NULL,
    FOREIGN KEY (Course_ID) REFERENCES Course(Course_ID),
    FOREIGN KEY (Instructor_ID) REFERENCES Instructor(Instructor_ID),
    UNIQUE (Course_ID, Instructor_ID, Semester)
);

-- Inserting sample data into Department table
INSERT INTO Department (Department_Name, Department_Head, Location) 
VALUES	('Computer Science', 'Dr. Alice Johnson', 'Building A'),
		('Mathematics', 'Dr. Bob Smith', 'Building B'),
		('Physics', 'Dr. Carol White', 'Building C'),
		('Chemistry', 'Dr. David Brown', 'Building D'),
		('Biology', 'Dr. Emma Davis', 'Building E'),
		('English', 'Dr. Frank Wilson', 'Building F'),
		('History', 'Dr. Grace Lee', 'Building G'),
		('Economics', 'Dr. Henry Taylor', 'Building H'),
		('Psychology', 'Dr. Irene Moore', 'Building I'),
		('Engineering', 'Dr. James Clark', 'Building J');

-- Inserting sample data into Student table
INSERT INTO Student (First_Name, Last_Name, Date_of_Birth, Email, Phone, Address, Department_ID, Admission_Date) 
VALUES	('John', 'Doe', '2002-03-15', 'john.doe@university.com', '555-0101', '123 Main St', 1, '2023-09-01'),
		('Jane', 'Smith', '2003-05-20', 'jane.smith@university.com', '555-0102', '456 Oak Ave', 2, '2023-09-01'),
		('Michael', 'Brown', '2001-07-10', 'michael.brown@university.com', '555-0103', '789 Pine Rd', 3, '2022-09-01'),
		('Emily', 'Davis', '2002-11-25', 'emily.davis@university.com', '555-0104', '321 Elm St', 4, '2023-09-01'),
		('William', 'Wilson', '2003-02-18', 'william.wilson@university.com', '555-0105', '654 Birch Ln', 5, '2023-09-01'),
		('Sarah', 'Taylor', '2001-09-30', 'sarah.taylor@university.com', '555-0106', '987 Cedar Dr', 6, '2022-09-01'),
		('David', 'Lee', '2002-04-12', 'david.lee@university.com', '555-0107', '147 Maple Ave', 7, '2023-09-01'),
		('Laura', 'Moore', '2003-06-05', 'laura.moore@university.com', '555-0108', '258 Walnut St', 8, '2023-09-01'),
		('Thomas', 'Clark', '2001-12-01', 'thomas.clark@university.com', '555-0109', '369 Spruce Rd', 9, '2022-09-01'),
		('Anna', 'Lewis', '2002-08-22', 'anna.lewis@university.com', '555-0110', '741 Oakwood Dr', 10, '2023-09-01');

-- Inserting sample data into Course table
INSERT INTO Course (Course_Code, Course_Name, Credits, Department_ID) 
VALUES	('CS101', 'Introduction to Programming', 3, 1),
		('MATH201', 'Calculus I', 4, 2),
		('PHY101', 'General Physics', 3, 3),
		('CHEM101', 'Basic Chemistry', 3, 4),
		('BIO101', 'Introduction to Biology', 3, 5),
		('ENG101', 'English Composition', 3, 6),
		('HIST101', 'World History', 3, 7),
		('ECON101', 'Microeconomics', 3, 8),
		('PSY101', 'Introduction to Psychology', 3, 9),
		('ENG201', 'Circuit Analysis', 4, 10);

-- Inserting sample data into Instructor table
INSERT INTO Instructor (First_Name, Last_Name, Email, Department_ID, Hire_Date) 
VALUES	('Robert', 'Johnson', 'robert.johnson@university.com', 1, '2018-08-15'),
		('Mary', 'Smith', 'mary.smith@university.com', 2, '2019-01-10'),
		('James', 'Wilson', 'james.wilson@university.com', 3, '2020-03-22'),
		('Patricia', 'Brown', 'patricia.brown@university.com', 4, '2017-06-30'),
		('Jennifer', 'Davis', 'jennifer.davis@university.com', 5, '2019-09-01'),
		('Michael', 'Taylor', 'michael.taylor@university.com', 6, '2018-12-15'),
		('Linda', 'Lee', 'linda.lee@university.com', 7, '2020-01-20'),
		('William', 'Moore', 'william.moore@university.com', 8, '2019-04-10'),
		('Elizabeth', 'Clark', 'elizabeth.clark@university.com', 9, '2017-11-05'),
		('David', 'Lewis', 'david.lewis@university.com', 10, '2018-02-25');

-- Inserting sample data into Enrollment table
INSERT INTO Enrollment (Student_ID, Course_ID, Enrollment_Date) 
VALUES	(1, 1, '2023-09-10'),
		(1, 2, '2023-09-10'),
		(2, 2, '2023-09-10'),
		(2, 3, '2023-09-10'),
		(3, 3, '2022-09-10'),
		(4, 4, '2023-09-10'),
		(5, 5, '2023-09-10'),
		(6, 6, '2022-09-10'),
		(7, 7, '2023-09-10'),
		(8, 8, '2023-09-10');

-- Inserting sample data into Grade table
INSERT INTO Grade (enrollment_id, grade_value, semester) VALUES
(1, 85.50, 'Fall 2025'),
(2, 78.00, 'Fall 2025'),
(3, 92.00, 'Fall 2025'),
(4, 88.50, 'Fall 2025'),
(5, 75.00, 'Fall 2025'),
(6, 90.00, 'Fall 2025'),
(7, 82.50, 'Fall 2025'),
(8, 95.00, 'Fall 2025'),
(9, 87.00, 'Fall 2025'),
(10, 91.50, 'Fall 2025');

-- Inserting sample data into Course_Instructor table
INSERT INTO Course_Instructor (Course_ID, Instructor_ID, Semester) 
VALUES	(1, 1, 'Fall 2025'),
		(2, 2, 'Fall 2025'),
		(3, 3, 'Fall 2025'),
		(4, 4, 'Fall 2025'),
		(5, 5, 'Fall 2025'),
		(6, 6, 'Fall 2025'),
		(7, 7, 'Fall 2025'),
		(8, 8, 'Fall 2025'),
		(9, 9, 'Fall 2025'),
		(10, 10, 'Fall 2025');