DECLARE @MAX NUMERIC(5,1);
DECLARE @MIN NUMERIC(5,1);

SET @MAX = 80.0;
SET @MIN = 60.0;

SELECT stu.Id AS Student_ID, stu.Name AS Student_Name
FROM SchoolMembers stu

JOIN Scores s
ON s.student = stu.Id

GROUP BY stu.Id, stu.Name

HAVING MIN(s.Degree) > @MIN
AND MAX(s.Degree)< @MAX;
