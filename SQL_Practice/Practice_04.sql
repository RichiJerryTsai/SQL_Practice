SELECT s.Course AS Course_ID, sch.Name AS Student_Name, s.Degree AS Student_Score
FROM Scores s

JOIN SchoolMembers sch
ON s.Student=sch.Id

WHERE s.Student IN
(
	SELECT Student
	FROM Scores
	GROUP BY Student
	HAVING COUNT(Course) >1
)
AND s.Degree <
(
	SELECT MAX(s2.Degree)
	FROM Scores s2
	WHERE s2.Student = s.Student
);