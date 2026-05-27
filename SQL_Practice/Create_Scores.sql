CREATE TABLE Scores(
	Id tinyint,
	Student varchar(10),
	Course varchar(10),
	Degree numeric(10,1)
)

INSERT INTO Scores
(Id, Student, Course, Degree)

VALUES
(1, N'103', N'3-245', 86.0),
(2, N'105', N'3-245', 75.0),
(3, N'109', N'3-245', 68.0),
(4, N'103', N'3-105', 92.0),
(5, N'105', N'3-105', 88.0),
(6, N'109', N'3-105', 76.0),
(7, N'101', N'3-105', 64.0),
(8, N'107', N'3-105', 91.0),
(9, N'108', N'3-105', 78.0),
(10, N'101', N'6-166', 85.0),
(11, N'107', N'6-106', 79.0),
(12, N'108', N'6-166', 81.0)