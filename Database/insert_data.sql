USE Vidyanidhi_University;


INSERT INTO College VALUES
(1,'Vidyanidhi College Mumbai','Mumbai','9876543210'),
(2,'Tech College Pune','Pune','9988776655');


INSERT INTO Degree VALUES
(1,'BE Computer Engineering',4,'Computer'),
(2,'BE Electronics',4,'E&TC');


INSERT INTO Student VALUES
(101,'Snehal Phadtare',1,2,3),
(102,'Rahul Patil',1,1,3);


INSERT INTO Subject VALUES
(1,'Database Management System',4,'Computer'),
(2,'Digital Electronics',4,'E&TC'),
(3,'Operating System',4,'Computer');


INSERT INTO Degree_Subject VALUES
(1,1,5,'A'),
(1,3,5,'A'),
(2,2,5,'A');


INSERT INTO Student_Subject VALUES
(101,2,1200),
(102,1,1200),
(102,3,1200);


INSERT INTO Exam_Centre VALUES
(1,'Main Campus Centre','Mumbai',500),
(2,'Pune Centre','Pune',300);



INSERT INTO Exam_Schedule
(Centre_ID,Subject_ID,Exam_Date,Exam_Time,No_Of_Students)
VALUES
(1,1,'2026-05-10','10:00:00',200),
(2,2,'2026-05-12','2:00:00',150);



INSERT INTO Result
(Seat_No,Subject_ID,Marks,Grade,Result_Status)
VALUES
(101,2,85,'A','PASS'),
(102,1,78,'B','PASS');


INSERT INTO Payment
(Seat_No,Amount,Payment_Date,Payment_Status)
VALUES
(101,1200,'2026-03-10','PAID'),
(102,1200,'2026-03-11','PAID');