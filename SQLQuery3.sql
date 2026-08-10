USE StudentManagementDB;
GO

SELECT *
FROM Students;


-- Question 2
SELECT FirstName, LastName
FROM Students;


-- Question 3
SELECT *
FROM Students
ORDER BY LastName ASC;


-- Question 4
SELECT *
FROM Students
WHERE Gender = 'Female';

-- Question 5
SELECT *
FROM Students
WHERE BirthDate > '2003-12-31';


-- Question 6
SELECT *
FROM Courses
WHERE Credits > 3;


-- Question 7
SELECT *
FROM Departments
ORDER BY DepartmentName ASC;

-- Question 8
SELECT COUNT(*) AS TotalStudents
FROM Students;


-- Question 9
SELECT AVG(Grade) AS AverageGrade
FROM Enrollments;



-- Question 10
SELECT MAX(Grade) AS HighestGrade
FROM Enrollments;



-- AND
SELECT *
FROM Students
WHERE Gender = 'Female'
AND BirthDate > '2003-01-01';

-- OR
SELECT *
FROM Students
WHERE Gender = 'Female'
OR Gender = 'Male';




-- BETWEEN
SELECT *
FROM Courses
WHERE Credits BETWEEN 2 AND 4;

-- LIKE
SELECT *
FROM Students
WHERE FirstName LIKE 'A%';


-- IN
SELECT *
FROM Students
WHERE StudentId IN (1, 3, 5);




-- Part6


SELECT COUNT(*) AS NumberOfStudents
FROM Students;

--Total credits offered

SELECT SUM(Credits) AS TotalCredits
FROM Courses;


--Average course credits

SELECT AVG(Credits) AS AverageCredits
FROM Courses;

--Highest grade
SELECT MAX(Grade) AS HighestGrade
FROM Enrollments;

--Lowest grade
SELECT MIN(Grade) AS LowestGrade
FROM Enrollments;





--Part7


--Count students by gender

SELECT
    Gender,
    COUNT(*) AS NumberOfStudents
FROM Students
GROUP BY Gender;


--Number of courses in each department

SELECT
    DepartmentId,
    COUNT(*) AS NumberOfCourses
FROM Courses
GROUP BY DepartmentId;


--Average grade per course

SELECT
    CourseId,
    AVG(Grade) AS AverageGrade
FROM Enrollments
GROUP BY CourseId;
  

  --Highest grade per course

  SELECT
    CourseId,
    MAX(Grade) AS HighestGrade
FROM Enrollments
GROUP BY CourseId;
  

  --
  SELECT AVG(Grade)
FROM Enrollments;


--Part8



--Student Name + Course Name + Grade

SELECT
    CONCAT(s.FirstName, ' ', s.LastName) AS StudentName,
    c.CourseName,
    e.Grade
FROM Enrollments e
INNER JOIN Students s
    ON e.StudentId = s.StudentId
INNER JOIN Courses c
    ON e.CourseId = c.CourseId;


    --Course Name + Department Name


    SELECT
    c.CourseName,
    d.DepartmentName
FROM Courses c
INNER JOIN Departments d
    ON c.DepartmentId = d.DepartmentId;



    --Student Name + Department of each enrolled course

    SELECT
    CONCAT(s.FirstName, ' ', s.LastName) AS StudentName,
    d.DepartmentName
FROM Enrollments e
INNER JOIN Students s
    ON e.StudentId = s.StudentId
INNER JOIN Courses c
    ON e.CourseId = c.CourseId
INNER JOIN Departments d
    ON c.DepartmentId = d.DepartmentId;


    --All enrollment information with student and course details

    SELECT
    e.EnrollmentId,
    s.StudentId,
    CONCAT(s.FirstName, ' ', s.LastName) AS StudentName,
    c.CourseId,
    c.CourseName,
    e.Grade
FROM Enrollments e
INNER JOIN Students s
    ON e.StudentId = s.StudentId
INNER JOIN Courses c
    ON e.CourseId = c.CourseId;


    --Part9

    --All students even if they are not enrolled

    SELECT s.*,
       e.CourseId,
       e.Grade
FROM Students s
LEFT JOIN Enrollments e
    ON s.StudentId = e.StudentId;

    --All departments even if they have no courses


    SELECT
    d.DepartmentId,
    d.DepartmentName,
    c.CourseName
FROM Departments d
LEFT JOIN Courses c
    ON d.DepartmentId = c.DepartmentId;

    --All courses even if nobody enrolled

    SELECT
    c.CourseId,
    c.CourseName,
    e.StudentId,
    e.Grade
FROM Courses c
LEFT JOIN Enrollments e
    ON c.CourseId = e.CourseId;

    --Part10


    --All courses including those without students

    SELECT
    c.CourseId,
    c.CourseName,
    e.StudentId,
    e.Grade
FROM Enrollments e
RIGHT JOIN Courses c
    ON e.CourseId = c.CourseId;

    --All departments including those without courses

    SELECT
    d.DepartmentId,
    d.DepartmentName,
    c.CourseName
FROM Courses c
RIGHT JOIN Departments d
    ON c.DepartmentId = d.DepartmentId;


    --Part11

    --