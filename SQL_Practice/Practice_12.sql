SELECT c.Id, c.Name
FROM Courses c

JOIN Scores s
ON s.Course = c.Id

GROUP BY c.Id, c.Name

HAVING COUNT(DISTINCT s.Student) =
(
	SELECT COUNT(*)
	FROM SchoolMembers stu
	WHERE stu.Position = N'學生'
);

