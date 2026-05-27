SELECT sch.Id AS Student_ID, sch.Name AS Student_Name, sch.Birthday AS Student_Birthday
FROM SchoolMembers sch

WHERE YEAR(sch.Birthday) =
(
	SELECT YEAR(sch2.Birthday)
	FROM SchoolMembers sch2
	WHERE sch2.Id = 108
)
AND sch.Id <> 108;