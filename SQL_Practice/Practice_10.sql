SELECT d.DepartmentName AS Department_Name, t.Name AS Teacher_Name
FROM SchoolMembers t

JOIN Departments d
ON d.DepartmentName = t.Department

LEFT JOIN Courses c
ON c.Teacher = t.Id

WHERE c.teacher IS NULL
AND t.Position = N'教師';