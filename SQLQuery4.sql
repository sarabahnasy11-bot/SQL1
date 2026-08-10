USE StudentManagementDB;
GO

-- Part 11
SELECT
    CONCAT(s.FirstName, ' ', s.LastName) AS StudentName,
    c.CourseName,
    d.DepartmentName,
    e.Grade
FROM Students s
INNER JOIN Enrollments e
    ON s.StudentId = e.StudentId
INNER JOIN Courses c
    ON e.CourseId = c.CourseId
INNER JOIN Departments d
    ON c.DepartmentId = d.DepartmentId;



    --Part12

    --Students enrolled in "Database Systems"


    USE StudentManagementDB;
GO

SELECT
    CONCAT(s.FirstName, ' ', s.LastName) AS StudentName
FROM Students s
INNER JOIN Enrollments e
    ON s.StudentId = e.StudentId
INNER JOIN Courses c
    ON e.CourseId = c.CourseId
WHERE c.CourseName = 'Database Systems';


--Students with grades above 90

SELECT
    CONCAT(s.FirstName, ' ', s.LastName) AS StudentName,
    e.Grade
FROM Students s
INNER JOIN Enrollments e
    ON s.StudentId = e.StudentId
WHERE e.Grade > 90;


--Courses offered by the Computer Science department

SELECT
    c.CourseName
FROM Courses c
INNER JOIN Departments d
    ON c.DepartmentId = d.DepartmentId
WHERE d.DepartmentName = 'Computer Science';


--Students enrolled in Engineering department courses


SELECT
    CONCAT(s.FirstName, ' ', s.LastName) AS StudentName,
    c.CourseName
FROM Students s
INNER JOIN Enrollments e
    ON s.StudentId = e.StudentId
INNER JOIN Courses c
    ON e.CourseId = c.CourseId
INNER JOIN Departments d
    ON c.DepartmentId = d.DepartmentId
WHERE d.DepartmentName = 'Engineering';





--part13


--Highest grades first

SELECT *
FROM Enrollments
ORDER BY Grade DESC;


--Students by first name


SELECT *
FROM Students
ORDER BY FirstName ASC;



--Courses by credits descending

SELECT *
FROM Courses
ORDER BY Credits DESC;


--

