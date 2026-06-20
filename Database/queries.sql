USE Vidyanidhi_University;


-- Student result report

SELECT 
Student.Student_Name,
Subject.Subject_Name,
Result.Marks,
Result.Grade
FROM Result

JOIN Student
ON Result.Seat_No = Student.Seat_No

JOIN Subject
ON Result.Subject_ID = Subject.Subject_ID;



-- Centre wise students

SELECT 
Exam_Centre.Centre_Name,
Exam_Schedule.No_Of_Students
FROM Exam_Schedule

JOIN Exam_Centre
ON Exam_Schedule.Centre_ID=Exam_Centre.Centre_ID;



-- Fee collection

SELECT 
SUM(Amount) AS Total_Fees
FROM Payment;



-- Subject wise performance

SELECT 
Subject_Name,
AVG(Marks)
FROM Result

JOIN Subject
ON Result.Subject_ID=Subject.Subject_ID

GROUP BY Subject_Name;