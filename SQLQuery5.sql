--Bonus 1: Student with the highest average grade


USE StudentManagementDB;
GO

SELECT TOP 1
    s.StudentId,
    CONCAT(s.FirstName, ' ', s.LastName) AS StudentName,
    AVG(e.Grade) AS AverageGrade
FROM Students s
INNER JOIN Enrollments e
    ON s.StudentId = e.StudentId
GROUP BY
    s.StudentId,
    s.FirstName,
    s.LastName
ORDER BY AVG(e.Grade) DESC;


-- 2 Department offering the most courses

SELECT TOP 1
    d.DepartmentId,
    d.DepartmentName,
    COUNT(c.CourseId) AS NumberOfCourses
FROM Departments d
INNER JOIN Courses c
    ON d.DepartmentId = c.DepartmentId
GROUP BY
    d.DepartmentId,
    d.DepartmentName
ORDER BY COUNT(c.CourseId) DESC;




--3Bonus 3: Students enrolled in more than one course


SELECT
    s.StudentId,
    CONCAT(s.FirstName, ' ', s.LastName) AS StudentName,
    COUNT(e.CourseId) AS NumberOfCourses
FROM Students s
INNER JOIN Enrollments e
    ON s.StudentId = e.StudentId
GROUP BY
    s.StudentId,
    s.FirstName,
    s.LastName
HAVING COUNT(e.CourseId) > 1;



--4 — Courses with no students
SELECT
    c.CourseId,
    c.CourseName
FROM Courses c
LEFT JOIN Enrollments e
    ON c.CourseId = e.CourseId
WHERE e.StudentId IS NULL;



--5 -Students with average grade > 85

SELECT
    s.StudentId,
    CONCAT(s.FirstName, ' ', s.LastName) AS StudentName,
    AVG(e.Grade) AS AverageGrade
FROM Students s
INNER JOIN Enrollments e
    ON s.StudentId = e.StudentId
GROUP BY
    s.StudentId,
    s.FirstName,
    s.LastName
HAVING AVG(e.Grade) > 85;

--6 -Top 3 students by average grade


SELECT TOP 3
    s.StudentId,
    CONCAT(s.FirstName, ' ', s.LastName) AS StudentName,
    AVG(e.Grade) AS AverageGrade
FROM Students s
INNER JOIN Enrollments e
    ON s.StudentId = e.StudentId
GROUP BY
    s.StudentId,
    s.FirstName,
    s.LastName
ORDER BY AVG(e.Grade) DESC;


--7 -Departments with more than 2 courses

SELECT
    d.DepartmentId,
    d.DepartmentName,
    COUNT(c.CourseId) AS NumberOfCourses
FROM Departments d
INNER JOIN Courses c
    ON d.DepartmentId = c.DepartmentId
GROUP BY
    d.DepartmentId,
    d.DepartmentName
HAVING COUNT(c.CourseId) > 2;


--8 Total credits per student


SELECT
    s.StudentId,
    CONCAT(s.FirstName, ' ', s.LastName) AS StudentName,
    SUM(c.Credits) AS TotalCredits
FROM Students s
INNER JOIN Enrollments e
    ON s.StudentId = e.StudentId
INNER JOIN Courses c
    ON e.CourseId = c.CourseId
GROUP BY
    s.StudentId,
    s.FirstName,
    s.LastName;


    --9 Most popular course

    SELECT TOP 1
    c.CourseId,
    c.CourseName,
    COUNT(e.StudentId) AS NumberOfStudents
FROM Courses c
INNER JOIN Enrollments e
    ON c.CourseId = e.CourseId
GROUP BY
    c.CourseId,
    c.CourseName
ORDER BY COUNT(e.StudentId) DESC;


--10 Student Transcript
SELECT
    CONCAT(s.FirstName, ' ', s.LastName) AS StudentName,
    c.CourseName,
    d.DepartmentName,
    c.Credits,
    e.Grade
FROM Students s
INNER JOIN Enrollments e
    ON s.StudentId = e.StudentId
INNER JOIN Courses c
    ON e.CourseId = c.CourseId
INNER JOIN Departments d
    ON c.DepartmentId = d.DepartmentId
ORDER BY
    s.StudentId,
    c.CourseName;





