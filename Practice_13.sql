SELECT stu.Name AS Student_Name
FROM SchoolMembers stu

WHERE stu.Position = N'學生'

AND stu.Id NOT IN
(
	SELECT s.Student 
	FROM Scores s

	JOIN Courses c
	ON c.Id=s.Course

	JOIN SchoolMembers t
	ON c.Teacher=t.Id

	WHERE t.name = N'張旭'
);
