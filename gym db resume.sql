-- =====================================================
-- GYM MANAGEMENT DATABASE (MySQL)
-- Table relationships:
--   Trainer    1 --- *  Member
--   Member     1 --- *  Membership
--   Member     1 --- *  Workout
--   Equipment  1 --- *  Workout
-- (Workout is the link between Member and Equipment)
-- =====================================================

DROP DATABASE IF EXISTS GymDB;

CREATE DATABASE GymDB;
USE GymDB;

-- -----------------------------------------------------
-- 1. Trainer
-- -----------------------------------------------------
CREATE TABLE Trainer (
    TrainerID      INT PRIMARY KEY,
    TrainerName    VARCHAR(100) NOT NULL,
    Specialization VARCHAR(50)  NOT NULL
);

INSERT INTO Trainer (TrainerID, TrainerName, Specialization) VALUES
(1,  'Rahul Sharma', 'Weight Training'),
(2,  'Priya Patel',  'Yoga'),
(3,  'Amit Singh',   'Cardio'),
(4,  'Sneha Joshi',  'CrossFit'),
(5,  'Rohit Verma',  'Bodybuilding'),
(6,  'Neha Kapoor',  'Zumba'),
(7,  'Karan Mehta',  'Strength Training'),
(8,  'Anjali Desai', 'Pilates'),
(9,  'Vikram Rao',   'HIIT'),
(10, 'Pooja Nair',   'Nutrition');

SELECT * FROM Trainer;

-- -----------------------------------------------------
-- 2. Member  (each member is assigned to one trainer)
-- -----------------------------------------------------
CREATE TABLE Member (
    MemberID   INT PRIMARY KEY,
    MemberName VARCHAR(100) NOT NULL,
    Age        INT,
    Gender     VARCHAR(10),
    TrainerID  INT NOT NULL,
    FOREIGN KEY (TrainerID) REFERENCES Trainer(TrainerID)
);

INSERT INTO Member (MemberID, MemberName, Age, Gender, TrainerID) VALUES
(101, 'Ajay',    22, 'Male',   1),
(102, 'Riya',    24, 'Female', 2),
(103, 'Mohit',   27, 'Male',   3),
(104, 'Snehal',  21, 'Female', 4),
(105, 'Arjun',   30, 'Male',   5),
(106, 'Kavya',   23, 'Female', 6),
(107, 'Rohan',   26, 'Male',   7),
(108, 'Isha',    28, 'Female', 8),
(109, 'Sameer',  29, 'Male',   9),
(110, 'Pallavi', 25, 'Female', 10);

SELECT * FROM Member;

-- -----------------------------------------------------
-- 3. Membership  (linked to Member)
-- -----------------------------------------------------
CREATE TABLE Membership (
    MembershipID   INT PRIMARY KEY,
    MemberID       INT NOT NULL,
    PlanName       VARCHAR(50)   NOT NULL,
    DurationMonths INT           NOT NULL,
    Fee            DECIMAL(10,2) NOT NULL,
    StartDate      DATE          NOT NULL,
    EndDate        DATE          NOT NULL,
    FOREIGN KEY (MemberID) REFERENCES Member(MemberID)
);

INSERT INTO Membership (MembershipID, MemberID, PlanName, DurationMonths, Fee, StartDate, EndDate) VALUES
(1,  101, 'Basic',   3,  3000,  '2026-08-01', '2026-10-31'),
(2,  102, 'Premium', 6,  7000,  '2026-07-01', '2026-12-31'),
(3,  103, 'Basic',   3,  3000,  '2026-08-15', '2026-11-14'),
(4,  104, 'Gold',    12, 12000, '2026-06-01', '2027-05-31'),
(5,  105, 'Premium', 6,  7000,  '2026-07-15', '2027-01-14'),
(6,  106, 'Gold',    12, 12000, '2026-05-01', '2027-04-30'),
(7,  107, 'Basic',   3,  3000,  '2026-09-01', '2026-11-30'),
(8,  108, 'Premium', 6,  7000,  '2026-08-01', '2027-01-31'),
(9,  109, 'Gold',    12, 12000, '2026-04-01', '2027-03-31'),
(10, 110, 'Basic',   3,  3000,  '2026-09-15', '2026-12-14');

SELECT * FROM Membership;

-- -----------------------------------------------------
-- 4. Equipment
-- -----------------------------------------------------
CREATE TABLE Equipment (
    EquipmentID   INT PRIMARY KEY,
    EquipmentName VARCHAR(100) NOT NULL,
    Quantity      INT NOT NULL
);

INSERT INTO Equipment (EquipmentID, EquipmentName, Quantity) VALUES
(1,  'Treadmill',      5),
(2,  'Dumbbells',      30),
(3,  'Bench Press',    4),
(4,  'Exercise Bike',  6),
(5,  'Rowing Machine', 3),
(6,  'Leg Press',      2),
(7,  'Cable Machine',  4),
(8,  'Pull-up Bar',    5),
(9,  'Elliptical',     4),
(10, 'Smith Machine',  2),
(11, 'Yoga Mat',       20),
(12, 'Kettlebell',     10),
(13, 'Aerobic Step',   15);

SELECT * FROM Equipment;

-- -----------------------------------------------------
-- 5. Workout  (links Member and Equipment)
-- -----------------------------------------------------
CREATE TABLE Workout (
    WorkoutID       INT PRIMARY KEY,
    MemberID        INT NOT NULL,
    EquipmentID     INT NOT NULL,
    WorkoutType     VARCHAR(50) NOT NULL,
    WorkoutDate     DATE        NOT NULL,
    DurationMinutes INT         NOT NULL,
    FOREIGN KEY (MemberID)    REFERENCES Member(MemberID),
    FOREIGN KEY (EquipmentID) REFERENCES Equipment(EquipmentID)
);

INSERT INTO Workout (WorkoutID, MemberID, EquipmentID, WorkoutType, WorkoutDate, DurationMinutes) VALUES
(1,  101, 3,  'Chest',     '2026-09-01', 60),
(2,  101, 2,  'Arms',      '2026-09-04', 45),
(3,  102, 11, 'Yoga',      '2026-09-02', 45),
(4,  102, 11, 'Yoga',      '2026-09-05', 50),
(5,  103, 1,  'Cardio',    '2026-09-01', 40),
(6,  103, 4,  'Cardio',    '2026-09-06', 35),
(7,  104, 12, 'CrossFit',  '2026-09-03', 50),
(8,  104, 8,  'CrossFit',  '2026-09-07', 45),
(9,  105, 6,  'Leg Day',   '2026-09-02', 70),
(10, 105, 10, 'Leg Day',   '2026-09-08', 65),
(11, 106, 13, 'Zumba',     '2026-09-04', 55),
(12, 106, 13, 'Zumba',     '2026-09-09', 50),
(13, 107, 7,  'Back',      '2026-09-03', 65),
(14, 107, 8,  'Back',      '2026-09-10', 60),
(15, 108, 11, 'Pilates',   '2026-09-05', 50),
(16, 108, 11, 'Pilates',   '2026-09-11', 45),
(17, 109, 12, 'HIIT',      '2026-09-06', 45),
(18, 109, 5,  'HIIT',      '2026-09-12', 40),
(19, 110, 2,  'Full Body', '2026-09-07', 60),
(20, 110, 9,  'Cardio',    '2026-09-13', 40);

SELECT * FROM Workout;

-- =====================================================
-- ANALYSIS QUERIES
-- =====================================================

-- Q1. Members with their trainer and specialization
SELECT m.MemberID, m.MemberName, m.Age, m.Gender,
       t.TrainerName, t.Specialization
FROM Member m
INNER JOIN Trainer t ON m.TrainerID = t.TrainerID;

-- Q2. Total revenue and member count by membership plan
SELECT PlanName,
       COUNT(*)  AS TotalMembers,
       SUM(Fee)  AS TotalRevenue
FROM Membership
GROUP BY PlanName
ORDER BY TotalRevenue DESC;

-- Q3. Number of members handled by each trainer
SELECT t.TrainerName, t.Specialization,
       COUNT(m.MemberID) AS TotalMembers
FROM Trainer t
LEFT JOIN Member m ON t.TrainerID = m.TrainerID
GROUP BY t.TrainerID, t.TrainerName, t.Specialization
ORDER BY TotalMembers DESC;

-- Q4. Average workout duration per trainer
SELECT t.TrainerName,
       ROUND(AVG(w.DurationMinutes), 1) AS AvgWorkoutMinutes
FROM Trainer t
INNER JOIN Member  m ON t.TrainerID = m.TrainerID
INNER JOIN Workout w ON m.MemberID  = w.MemberID
GROUP BY t.TrainerID, t.TrainerName
ORDER BY AvgWorkoutMinutes DESC;

-- Q5. Most used equipment (by number of workouts and total minutes)
SELECT e.EquipmentName,
       COUNT(w.WorkoutID)      AS TimesUsed,
       SUM(w.DurationMinutes)  AS TotalMinutes
FROM Equipment e
INNER JOIN Workout w ON e.EquipmentID = w.EquipmentID
GROUP BY e.EquipmentID, e.EquipmentName
ORDER BY TimesUsed DESC, TotalMinutes DESC;

-- Q6. Equipment that has never been used
SELECT e.EquipmentName, e.Quantity
FROM Equipment e
LEFT JOIN Workout w ON e.EquipmentID = w.EquipmentID
WHERE w.WorkoutID IS NULL;

-- Q7. Memberships that expire within the next 60 days of 2026-10-08
SELECT m.MemberName, ms.PlanName, ms.EndDate
FROM Membership ms
INNER JOIN Member m ON ms.MemberID = m.MemberID
WHERE ms.EndDate BETWEEN '2026-10-08' AND '2026-12-07'
ORDER BY ms.EndDate;

-- Q8. Full report joining all 5 tables
SELECT m.MemberName,
       t.TrainerName,
       ms.PlanName,
       w.WorkoutType,
       e.EquipmentName,
       w.WorkoutDate,
       w.DurationMinutes
FROM Member m
INNER JOIN Trainer    t  ON m.TrainerID   = t.TrainerID
INNER JOIN Membership ms ON m.MemberID    = ms.MemberID
INNER JOIN Workout    w  ON m.MemberID    = w.MemberID
INNER JOIN Equipment  e  ON w.EquipmentID = e.EquipmentID
ORDER BY m.MemberID, w.WorkoutDate;