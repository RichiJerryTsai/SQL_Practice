SELECT c.Name AS Course_Name,  sch.Name AS Student_Name, s.Degree AS Student_Score
FROM Scores s

JOIN SchoolMembers sch
ON sch.Id = s.Student

JOIN Courses c
ON s.Course=c.Id

JOIN SchoolMembers tea
ON tea.Id = c.Teacher

Where sch.Department = N'計算機系';
