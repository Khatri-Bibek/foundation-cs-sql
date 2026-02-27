CREATE DATABASE IF NOT EXISTS CollegeClubDB;

USE CollegeClubDB;

DROP TABLE IF EXISTS Membership;
DROP TABLE IF EXISTS Student;
DROP TABLE IF EXISTS Club;

CREATE TABLE Student (
    StudentID INT PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE Club (
    ClubID INT PRIMARY KEY,
    ClubName VARCHAR(100) NOT NULL,
    ClubRoom VARCHAR(50),
    ClubMentor VARCHAR(100)
);

CREATE TABLE Membership (
    StudentID INT,
    ClubID INT,
    JoinDate DATE,
    PRIMARY KEY (StudentID, ClubID),
    FOREIGN KEY (StudentID) REFERENCES Student(StudentID)
        ON DELETE CASCADE
        ON UPDATE CASCADE,
    FOREIGN KEY (ClubID) REFERENCES Club(ClubID)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);
INSERT INTO Student VALUES
(1, 'Asha', 'asha@email.com'),
(2, 'Bikash', 'bikash@email.com'),
(3, 'Nisha', 'nisha@email.com'),
(4, 'Rohan', 'rohan@email.com'),
(5, 'Suman', 'suman@email.com'),
(6, 'Pooja', 'pooja@email.com'),
(7, 'Aman', 'aman@email.com');

INSERT INTO Club VALUES
(101, 'Music Club', 'R101', 'Mr. Raman'),
(102, 'Sports Club', 'R202', 'Ms. Sita'),
(103, 'Drama Club', 'R303', 'Mr. Kiran'),
(104, 'Coding Club', 'Lab1', 'Mr. Anil');

INSERT INTO Membership VALUES
(1, 101, '2024-01-10'),
(1, 102, '2024-01-15'),
(3, 101, '2024-01-20'),
(4, 103, '2024-01-18'),
(7, 101, '2024-01-22'),
(7, 103, '2024-01-25'),
(2, 102, '2024-01-27'),
(7, 104, '2024-01-28');
SELECT * FROM Student;

SELECT * FROM Club;

SELECT s.Name AS StudentName,
       c.ClubName,
       m.JoinDate
FROM Membership m
JOIN Student s ON m.StudentID = s.StudentID
JOIN Club c ON m.ClubID = c.ClubID
ORDER BY m.JoinDate;
