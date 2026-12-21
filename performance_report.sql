USE student_attendance_tracker;

-- 1. Assessment-wise student scores and percentage.
SELECT
    s.student_code,
    s.full_name,
    a.title AS assessment,
    sub.status AS submission_status,
    g.score AS obtained_score,
    g.max_score,
    ROUND((g.score / NULLIF(g.max_score, 0)) * 100, 2) AS percentage
FROM students s
JOIN submissions sub ON sub.student_id = s.student_id
JOIN assessments a ON a.assessment_id = sub.assessment_id
LEFT JOIN grades g ON g.submission_id = sub.submission_id
ORDER BY s.full_name, a.title;

-- 2. Student-wise average assessment percentage.
SELECT
    s.student_code,
    s.full_name,
    ROUND(AVG((g.score / NULLIF(g.max_score, 0)) * 100), 2) AS average_performance_percentage
FROM students s
JOIN submissions sub ON sub.student_id = s.student_id
JOIN grades g ON g.submission_id = sub.submission_id
GROUP BY s.student_id, s.student_code, s.full_name
ORDER BY average_performance_percentage DESC;

-- 3. Students with missing or late submissions.
SELECT
    s.student_code,
    s.full_name,
    a.title,
    sub.status
FROM submissions sub
JOIN students s ON s.student_id = sub.student_id
JOIN assessments a ON a.assessment_id = sub.assessment_id
WHERE sub.status IN ('Missing', 'Late')
ORDER BY s.full_name;
