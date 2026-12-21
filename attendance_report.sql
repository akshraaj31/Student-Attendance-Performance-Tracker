USE student_attendance_tracker;

-- 1. Student-wise attendance percentage.
-- Demo rule: Present, Late and On Duty count as attended.
-- Confirm the treatment of Excused / On Duty with institutional policy.
SELECT
    s.student_code,
    s.full_name,
    COUNT(a.attendance_id) AS total_counted_sessions,
    SUM(CASE WHEN a.status IN ('Present', 'Late', 'On Duty') THEN 1 ELSE 0 END) AS attended_sessions,
    ROUND(
        100.0 * SUM(CASE WHEN a.status IN ('Present', 'Late', 'On Duty') THEN 1 ELSE 0 END)
        / NULLIF(COUNT(a.attendance_id), 0), 2
    ) AS attendance_percentage
FROM students s
LEFT JOIN attendance a ON a.student_id = s.student_id
GROUP BY s.student_id, s.student_code, s.full_name
ORDER BY attendance_percentage DESC;

-- 2. Section-wise attendance summary.
SELECT
    sec.section_name,
    c.course_code,
    COUNT(a.attendance_id) AS attendance_records,
    SUM(CASE WHEN a.status = 'Present' THEN 1 ELSE 0 END) AS present_count,
    SUM(CASE WHEN a.status = 'Absent' THEN 1 ELSE 0 END) AS absent_count
FROM sections sec
JOIN courses c ON c.course_id = sec.course_id
LEFT JOIN class_sessions cs ON cs.section_id = sec.section_id
LEFT JOIN attendance a ON a.session_id = cs.session_id
GROUP BY sec.section_id, sec.section_name, c.course_code;
