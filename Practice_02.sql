SELECT s.Course AS Course_ID, ROUND(AVG(s.Degree), 1) AS Average_Score
FROM Scores s

JOIN SchoolMembers sch
ON s.student = sch.Id

WHERE sch.Class = '95033'

GROUP BY s.Course

ORDER BY Average_Score ASC;

