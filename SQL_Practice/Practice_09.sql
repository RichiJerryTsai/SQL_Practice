SELECT c.Name, sch.Name, s.Degree AS Student_Score,
ROUND(
    (
        SELECT AVG(s2.Degree)
        FROM Scores s2
        WHERE s2.Course = s.Course
    ),1) AS Average_Score

FROM Scores s

JOIN SchoolMembers sch
ON sch.Id = s.Student

JOIN Courses c
On c.Id = s.Course

Where s.Degree <
(
	SELECT AVG(s2.Degree)
	FROM Scores s2
	Where s2.Course = s.Course
);