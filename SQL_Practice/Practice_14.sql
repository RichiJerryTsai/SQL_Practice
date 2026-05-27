SELECT stu.Id AS Student_ID, ROUND(AVG(s.Degree), 1) AS Student_Score
FROM SchoolMembers stu

JOIN Scores s
ON s.Student=stu.Id

WHERE s.Degree<80

GROUP BY stu.Id

HAVING COUNT(DISTINCT s.Course) >= 2;


