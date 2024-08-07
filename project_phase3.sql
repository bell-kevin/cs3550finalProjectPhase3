-- Kevin Bell, CS 3550, Summer 2024, Dr. Arpit Christi

-- 1.1
SELECT C.ClassID, C.Class_Code, C.Dept_Code, C.CreditHours
FROM CLASS C
JOIN SECTION S ON C.ClassID = S.ClassID
JOIN REGISTRATION R ON S.SectionID = R.SectionID
WHERE R.StudentID = 5;

--1.2
SELECT C.ClassID, C.Class_Code, C.Dept_Code, C.CreditHours
FROM CLASS C
JOIN SECTION S ON C.ClassID = S.ClassID
JOIN REGISTRATION R ON S.SectionID = R.SectionID
WHERE R.StudentID = 5
AND YEAR(S.Section_Year) = YEAR(GETDATE()); -- Extracting the year part from Section_Year

--1.3
SELECT A.PostId, A.Assignment_Type, A.Max_Score, A.Due_Date, S.SubmissionGrade
FROM ASSIGNMENT A
JOIN SUBMISSION S ON A.PostId = S.PostID
JOIN GROUP_MEMBER GM ON S.MemberId = GM.MemberID
JOIN REGISTRATION R ON GM.RegisterID = R.StudentID
JOIN SECTION SE ON R.SectionID = SE.SectionID
WHERE R.StudentID = 5
AND SE.ClassID = 3
ORDER BY A.Due_Date;

--1.4
SELECT ST.Student_ID, ST.First_Name, ST.Last_Name
FROM STUDENT ST
JOIN REGISTRATION R ON ST.Student_ID = R.StudentID
JOIN SECTION S ON R.SectionID = S.SectionID
WHERE S.ClassID = 3;

--1.5
SELECT ST.First_Name, ST.Last_Name
FROM STUDENT ST
JOIN REGISTRATION R ON ST.Student_ID = R.StudentID
JOIN SECTION S ON R.SectionID = S.SectionID
WHERE S.taught_by = 2
ORDER BY ST.Last_Name;

--1.6
SELECT A.PostId, A.Assignment_Type, AVG(S.SubmissionGrade) AS Average_Score
FROM ASSIGNMENT A
JOIN SUBMISSION S ON A.PostId = S.PostID
JOIN GROUP_MEMBER GM ON S.MemberId = GM.MemberID
JOIN REGISTRATION R ON GM.RegisterID = R.StudentID
JOIN SECTION SE ON R.SectionID = SE.SectionID
WHERE SE.ClassID = 3
GROUP BY A.PostId, A.Assignment_Type;

--1.7
--Query of my choice: List all instructors in a particular department.
SELECT I.Inst_ID, I.First_Name, I.Last_Name, I.Title
FROM INSTRUCTOR I
JOIN DEPARTMENT D ON I.Dept_ID = D.Dept_ID
WHERE D.Dept_Code = 'CS';

--1.8
--Query of my choice: Find the total number of students in each department.
SELECT D.Dept_Code, D.Department_Name, COUNT(ST.Student_ID) AS Total_Students
FROM DEPARTMENT D
JOIN STUDENT ST ON D.Dept_ID = ST.Dept_ID
GROUP BY D.Dept_Code, D.Department_Name;

--1.9
--Query of my choice: List all group members for a particular group.
SELECT GM.RegisterID, GM.MemberID, M.UserID
FROM GROUP_MEMBER GM
JOIN MEMBER M ON GM.MemberID = M.MemberID
WHERE GM.GroupID = 3;

--1.10
--Query of my choice: Find all assignments due in the next week.
SELECT A.PostId, A.Assignment_Type, A.Max_Score, A.Due_Date
FROM ASSIGNMENT A
WHERE A.Due_Date BETWEEN GETDATE() AND DATEADD(WEEK, 1, GETDATE());

--2.1
CREATE PROCEDURE GetAssignmentsDueThisWeek
    @InstructorID INT
AS
BEGIN
    SELECT A.PostId, A.Assignment_Type, A.Max_Score, A.Due_Date
    FROM ASSIGNMENT A
    JOIN SECTION S ON A.GroupID = S.SectionID
    WHERE S.taught_by = @InstructorID
    AND A.Due_Date BETWEEN GETDATE() AND DATEADD(WEEK, 1, GETDATE());
END;

--2.2
--Stored-procedure of my choice: Add a new student to the database.
CREATE PROCEDURE AddNewStudent
    @FirstName CHAR(30),
    @LastName CHAR(30),
    @DeptID INT,
    @UserID INT
AS
BEGIN
    INSERT INTO STUDENT (First_Name, Last_Name, Dept_ID, UserID)
    VALUES (@FirstName, @LastName, @DeptID, @UserID);
END;

--2.3
--Stored-procedure of my choice: Update the grade of a student for a particular assignment.
CREATE PROCEDURE UpdateAssignmentGrade
    @SubmissionID INT,
    @NewGrade FLOAT
AS
BEGIN
    UPDATE SUBMISSION
    SET SubmissionGrade = @NewGrade
    WHERE SubmissionId = @SubmissionID;
END;

--3.1
CREATE FUNCTION GetStudentsMissingAssignments
    (@ClassID INT)
RETURNS INT
AS
BEGIN
    DECLARE @Count INT;
    SELECT @Count = COUNT(DISTINCT R.StudentID)
    FROM REGISTRATION R
    JOIN SECTION S ON R.SectionID = S.SectionID
    JOIN SUBMISSION SUB ON R.StudentID = SUB.MemberId
    WHERE S.ClassID = @ClassID
    GROUP BY R.StudentID
    HAVING COUNT(SUB.SubmissionId) < 2;
    RETURN @Count;
END;

--3.2
--Function of my choice: Calculate the total number of credits a student is enrolled in.
CREATE FUNCTION GetTotalCredits
    (@StudentID INT)
RETURNS INT
AS
BEGIN
    DECLARE @TotalCredits INT;
    SELECT @TotalCredits = SUM(C.CreditHours)
    FROM CLASS C
    JOIN SECTION S ON C.ClassID = S.ClassID
    JOIN REGISTRATION R ON S.SectionID = R.SectionID
    WHERE R.StudentID = @StudentID;
    RETURN @TotalCredits;
END;

--4.1
CREATE TRIGGER trigger_update_final_score
ON SUBMISSION
AFTER UPDATE
AS
BEGIN
    DECLARE @StudentID INT, @ClassID INT, @FinalScore FLOAT;
    SELECT @StudentID = inserted.MemberId, @ClassID = S.ClassID
    FROM inserted
    JOIN ASSIGNMENT A ON inserted.PostID = A.PostId
    JOIN SECTION S ON A.GroupID = S.SectionID;

    SELECT @FinalScore = AVG(SUB.SubmissionGrade)
    FROM SUBMISSION SUB
    JOIN ASSIGNMENT A ON SUB.PostID = A.PostId
    WHERE SUB.MemberId = @StudentID AND A.GroupID = @ClassID;

    UPDATE REGISTRATION
    SET Final_Grade = @FinalScore
    WHERE StudentID = @StudentID AND SectionID = @ClassID;
END;

--5.1.1
--Non-clustered index on the Due_Date column in the ASSIGNMENT table.
CREATE NONCLUSTERED INDEX idx_due_date
ON ASSIGNMENT (Due_Date);
--Justification: This index will improve the performance of queries that filter or sort assignments by their due date.

--5.1.2
--Non-clustered index on the Last_Name column in the STUDENT table.
CREATE NONCLUSTERED INDEX idx_last_name
ON STUDENT (Last_Name);
--Justification: This index will speed up searches and sorts based on students’ last names, which is a common operation in many queries.