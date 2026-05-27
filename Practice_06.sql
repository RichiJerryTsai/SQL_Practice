SELECT c.Name, sch.Name AS Teacher_Name, ROUND(AVG(s.Degree), 1) AS Average_Score
FROM Courses c

JOIN Scores s
ON s.Course = c.Id 

JOIN SchoolMembers sch
ON c.Teacher = sch.Id

GROUP BY c.Name, sch.Name
HAVING COUNT(s.Degree) > 5;
