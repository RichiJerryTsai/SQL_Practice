SELECT sch.Id AS Sstudent_ID, sch.Name AS Stduent_Name
FROM SchoolMembers sch

JOIN Scores s
ON sch.Id = s.Student

GROUP BY sch.Id, sch.Name

HAVING 
	MIN(s.Degree) > 70
	AND
	MAX(s.Degree)< 90
;
