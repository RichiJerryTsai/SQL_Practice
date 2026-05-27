SELECT sch.Id AS Student_ID, sch.Name AS Student_Name, s.Degree AS Student_Score
FROM SchoolMembers sch

JOIN Scores s
ON s.Student = sch.Id

WHERE s.Course ='3-105'
AND s.Degree > ALL
(
	SELECT Degree
	FROM Scores
	WHERE Course = '3-245'
)

ORDER BY s.Degree DESC;
