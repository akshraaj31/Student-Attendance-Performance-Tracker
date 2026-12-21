USE student_attendance_tracker;

INSERT INTO students (student_code, full_name, email, program, batch) VALUES
('BETN1AI25062', 'Aman Baghel', 'aman@example.com', 'B.Tech AI/ML', '2025'),
('BETN1AI25028', 'Yogesh Varma', 'yogesh@example.com', 'B.Tech AI/ML', '2025'),
('BETN1AI25004', 'Prince Rajouriya', 'prince@example.com', 'B.Tech AI/ML', '2025'),
('BETN1AI25026', 'Aksharaaj Shing Tomar', 'aksharaaj@example.com', 'B.Tech AI/ML', '2025');

INSERT INTO courses (course_code, course_name, credits) VALUES
('CSLO311', 'Database Management System', 3);

INSERT INTO academic_terms (term_name, academic_year, start_date, end_date) VALUES
('Odd Semester', '2026-2027', '2026-07-01', '2026-12-31');

INSERT INTO instructors (full_name, email, department) VALUES
('Mr. Suraj Sharma', 'suraj.sharma@example.com', 'CSA');

INSERT INTO sections (course_id, term_id, section_name) VALUES
(1, 1, 'AI-ML');

INSERT INTO instructor_assignments (instructor_id, section_id, assigned_on) VALUES
(1, 1, '2026-07-01');

INSERT INTO enrollments (student_id, section_id, enroll_date, status) VALUES
(1, 1, '2026-07-01', 'Active'),
(2, 1, '2026-07-01', 'Active'),
(3, 1, '2026-07-01', 'Active'),
(4, 1, '2026-07-01', 'Active');

INSERT INTO class_sessions (section_id, session_date, start_time, end_time, room) VALUES
(1, '2026-12-01', '10:00:00', '11:00:00', 'DBMS Lab'),
(1, '2026-12-02', '10:00:00', '11:00:00', 'DBMS Lab'),
(1, '2026-12-03', '10:00:00', '11:00:00', 'DBMS Lab');

INSERT INTO attendance (session_id, student_id, status) VALUES
(1, 1, 'Present'), (1, 2, 'Present'), (1, 3, 'Absent'), (1, 4, 'Late'),
(2, 1, 'Present'), (2, 2, 'Absent'),  (2, 3, 'Present'), (2, 4, 'Present'),
(3, 1, 'Late'),    (3, 2, 'Present'), (3, 3, 'Present'), (3, 4, 'Absent');

INSERT INTO assessments (section_id, title, assessment_type, max_score, due_date) VALUES
(1, 'DBMS Assignment 1', 'Assignment', 20, '2026-12-10'),
(1, 'DBMS Quiz 1', 'Quiz', 10, '2026-12-12');

INSERT INTO submissions (assessment_id, student_id, submission_date, score, status) VALUES
(1, 1, '2026-12-09 15:00:00', 18, 'Submitted'),
(1, 2, '2026-12-10 12:00:00', 16, 'Late'),
(1, 3, '2026-12-09 14:00:00', 15, 'Submitted'),
(1, 4, '2026-12-09 16:00:00', 19, 'Submitted'),
(2, 1, '2026-12-12 11:00:00', 9, 'Submitted'),
(2, 2, '2026-12-12 11:00:00', 7, 'Submitted'),
(2, 3, '2026-12-12 11:00:00', 8, 'Submitted'),
(2, 4, '2026-12-12 11:00:00', 8.5, 'Submitted');

INSERT INTO grades (submission_id, score, max_score, final_grade) VALUES
(1, 18, 20, 'A'), (2, 16, 20, 'B'), (3, 15, 20, 'B'), (4, 19, 20, 'A'),
(5, 9, 10, 'A'), (6, 7, 10, 'B'), (7, 8, 10, 'A'), (8, 8.5, 10, 'A');
