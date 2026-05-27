SELECT stu.name AS Student_Name
FROM SchoolMembers stu
where stu.Sex = 
(
	SELECT stu2.Sex
	FROM SchoolMembers stu2
	where Stu2.Name = N'李軍' 
)
AND
stu.Class != 
(
	SELECT stu2.Class
	FROM SchoolMembers stu2
	where Stu2.Name = N'李軍'
);