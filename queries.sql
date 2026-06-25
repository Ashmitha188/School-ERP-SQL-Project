SELECT * FROM Students;

SELECT * FROM Teachers;

SELECT *
FROM Students
WHERE department = 'CSE';

SELECT *
FROM Students
WHERE student_id > 1;

SELECT *
FROM Attendance
WHERE status = 'Present';

SELECT *
FROM Attendance
WHERE status = 'Absent';

SELECT
    s.student_id,
    s.student_name,
    s.department,
    a.attendance_date,
    a.status
FROM Students s
JOIN Attendance a
ON s.student_id = a.student_id;

SELECT COUNT(*) AS Total_Students
FROM Students;

SELECT
    department,
    COUNT(*) AS Total_Students
FROM Students
GROUP BY department;

SELECT *
FROM Students
ORDER BY student_name;

SELECT *
FROM Students
ORDER BY student_id DESC;

SELECT COUNT(*) AS Present_Count
FROM Attendance
WHERE status = 'Present';

SELECT COUNT(*) AS Absent_Count
FROM Attendance
WHERE status = 'Absent';

SELECT
    s.student_name,
    a.status
FROM Students s
JOIN Attendance a
ON s.student_id = a.student_id;

SELECT
    s.student_name,
    a.attendance_date,
    a.status
FROM Students s
JOIN Attendance a
ON s.student_id = a.student_id
WHERE s.student_name = 'Ashika';