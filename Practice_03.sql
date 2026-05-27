SELECT sch.Name AS Student_Name, s.Degree AS Student_Score
FROM SchoolMembers sch

JOIN Scores s
ON sch.Id = s.Student

WHERE s.Course='3-105'
AND s.Degree > 
(
	SELECT Degree
	FROM Scores
	WHERE Student=109
	AND Course='3-105'
);
