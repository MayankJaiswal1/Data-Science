/*
SQL PRT Assessment OCT 2025
BY Mayank
*/

CREATE DATABASE SQLPRT2025

USE SQLPRT2025

SELECT *FROM student_cheating_dataset

/* 
1) Cheating Analysis:
- Count how many students cheated and how many did not.
Ans-*/
SELECT cheated,COUNT(*) AS StudentCount
FROM student_cheating_dataset
GROUP BY cheated

/*
2) Penalty Distribution:
- Retrieve the average, minimum, and maximum penalty points given to students.
Ans-*/
SELECT AVG(penalty_points) AS AvgPenalty,
MIN(penalty_points) AS MinPenalty,
MAX(penalty_points) AS MaxPenalty
FROM student_cheating_dataset

/*
3) Behavior and Cheating:
- Find the most common behavior among students who were caught cheating.
Ans*/
SELECT TOP 1 student_behavior,COUNT(*) AS BehaviorCount
FROM student_cheating_dataset
WHERE caught_cheating = 1
GROUP BY student_behavior
ORDER BY BehaviorCount DESC

/*
4) Proctor Impact:
- Count how many students cheated in exams with a proctor present vs. without a proctor.
Ans-*/
SELECT proctor_present, COUNT(*) AS CheatingCount
FROM student_cheating_dataset
WHERE cheated = 1
GROUP BY proctor_present

/*
5) Subject-Wise Cheating Rates:
- Calculate the percentage of students who cheated in each subject.
Ans-*/
SELECT proctor_present, COUNT(*) AS TotalStudents,
SUM(CAST(cheated AS INT)) AS CheatedStudents,
ROUND(SUM(CAST(cheated AS FLOAT)) * 100.0 / COUNT(*), 2) AS CheatingRatePercent
FROM student_cheating_dataset
GROUP BY proctor_present

/*
Formula:
CheatingRatePercent = (CheatedStudents / TotalStudents) * 100
(87 / 480) * 100 = 18.125 → Rounded to 18.13%
(103 / 520) * 100 = 19.807 → Rounded to 19.81%
*/


