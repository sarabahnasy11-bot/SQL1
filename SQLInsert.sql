USE StudentManagementDB;
GO

-- Departments
INSERT INTO Departments (DepartmentId, DepartmentName)
VALUES
(1, 'Computer Science'),
(2, 'Business'),
(3, 'Engineering'),
(4, 'Medicine'),
(5, 'Arts');
GO

-- Students
INSERT INTO Students
(StudentId, FirstName, LastName, Gender, BirthDate, Email)
VALUES
(1, 'Ahmed', 'Ali', 'Male', '2002-05-10', 'ahmed@gmail.com'),
(2, 'Sara', 'Hassan', 'Female', '2003-08-15', 'sara@gmail.com'),
(3, 'Omar', 'Khaled', 'Male', '2001-02-20', 'omar@gmail.com'),
(4, 'Mona', 'Samir', 'Female', '2004-11-12', 'mona@gmail.com'),
(5, 'Ali', 'Mahmoud', 'Male', '2003-03-18', 'ali@gmail.com'),
(6, 'Nour', 'Ahmed', 'Female', '2002-07-25', 'nour@gmail.com'),
(7, 'Amira', 'Tarek', 'Female', '2005-01-30', 'amira@gmail.com'),
(8, 'Hany', 'Mostafa', 'Male', '2000-09-05', 'hany@gmail.com'),
(9, 'Aya', 'Youssef', 'Female', '2004-06-14', 'aya@gmail.com'),
(10, 'Karim', 'Adel', 'Male', '2002-12-22', 'karim@gmail.com');
GO
-- Courses
INSERT INTO Courses
(CourseId, CourseName, Credits, DepartmentId)
VALUES
(1, 'Database Systems', 3, 1),
(2, 'Programming', 4, 1),
(3, 'Data Structures', 3, 1),
(4, 'Web Development', 4, 1),
(5, 'Marketing', 3, 2),
(6, 'Accounting', 3, 2),
(7, 'Engineering Mathematics', 4, 3),
(8, 'Digital Logic', 3, 3),
(9, 'Biology', 4, 4),
(10, 'History', 2, 5);
GO
  

  -- Enrollments
INSERT INTO Enrollments
(EnrollmentId, StudentId, CourseId, Grade)
VALUES
(1, 1, 1, 95),
(2, 1, 2, 88),
(3, 2, 1, 92),
(4, 2, 3, 85),
(5, 3, 2, 78),
(6, 3, 4, 90),
(7, 4, 1, 97),
(8, 4, 5, 82),
(9, 5, 3, 75),
(10, 5, 7, 89),
(11, 6, 1, 91),
(12, 6, 4, 94),
(13, 7, 2, 96),
(14, 7, 3, 90),
(15, 8, 6, 80),
(16, 8, 8, 85),
(17, 9, 5, 88),
(18, 9, 9, 93),
(19, 10, 7, 87),
(20, 10, 10, 79);
GO

