SELECT stu.Name AS Names, N'學生' AS Role
FROM SchoolMembers stu

JOIN Emails e
ON e.PersonId = stu.Id

GROUP BY stu.Id, stu.Name

HAVING COUNT(e.PersonID)>=2

UNION

SELECT t.Name AS Names, N'老師' AS Role
FROM SchoolMembers t

JOIN Emails e
ON e.PersonId = t.Id

GROUP BY t.Id, t.Name

HAVING COUNT(e.PersonId) >=2;