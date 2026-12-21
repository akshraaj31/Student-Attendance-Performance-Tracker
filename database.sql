-- Student Attendance & Performance Tracker
-- MySQL 8.0+
CREATE DATABASE IF NOT EXISTS student_attendance_tracker;
USE student_attendance_tracker;

CREATE TABLE students (
    student_id INT AUTO_INCREMENT PRIMARY KEY,
    student_code VARCHAR(30) NOT NULL UNIQUE,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) UNIQUE,
    program VARCHAR(80) NOT NULL,
    batch VARCHAR(30) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE courses (
    course_id INT AUTO_INCREMENT PRIMARY KEY,
    course_code VARCHAR(20) NOT NULL UNIQUE,
    course_name VARCHAR(120) NOT NULL,
    credits TINYINT UNSIGNED NOT NULL,
    CONSTRAINT chk_course_credits CHECK (credits > 0)
);

CREATE TABLE academic_terms (
    term_id INT AUTO_INCREMENT PRIMARY KEY,
    term_name VARCHAR(40) NOT NULL,
    academic_year VARCHAR(20) NOT NULL,
    start_date DATE,
    end_date DATE,
    UNIQUE (term_name, academic_year),
    CONSTRAINT chk_term_dates CHECK (end_date IS NULL OR start_date IS NULL OR end_date >= start_date)
);

CREATE TABLE instructors (
    instructor_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) UNIQUE,
    department VARCHAR(100) NOT NULL
);

CREATE TABLE sections (
    section_id INT AUTO_INCREMENT PRIMARY KEY,
    course_id INT NOT NULL,
    term_id INT NOT NULL,
    section_name VARCHAR(30) NOT NULL,
    CONSTRAINT fk_sections_course FOREIGN KEY (course_id) REFERENCES courses(course_id),
    CONSTRAINT fk_sections_term FOREIGN KEY (term_id) REFERENCES academic_terms(term_id),
    UNIQUE (course_id, term_id, section_name)
);

CREATE TABLE instructor_assignments (
    assignment_id INT AUTO_INCREMENT PRIMARY KEY,
    instructor_id INT NOT NULL,
    section_id INT NOT NULL,
    assigned_on DATE,
    CONSTRAINT fk_ia_instructor FOREIGN KEY (instructor_id) REFERENCES instructors(instructor_id),
    CONSTRAINT fk_ia_section FOREIGN KEY (section_id) REFERENCES sections(section_id),
    UNIQUE (instructor_id, section_id)
);

CREATE TABLE enrollments (
    enrollment_id INT AUTO_INCREMENT PRIMARY KEY,
    student_id INT NOT NULL,
    section_id INT NOT NULL,
    enroll_date DATE NOT NULL,
    status ENUM('Active', 'Completed', 'Withdrawn') NOT NULL DEFAULT 'Active',
    CONSTRAINT fk_enrollment_student FOREIGN KEY (student_id) REFERENCES students(student_id),
    CONSTRAINT fk_enrollment_section FOREIGN KEY (section_id) REFERENCES sections(section_id),
    UNIQUE (student_id, section_id)
);

CREATE TABLE class_sessions (
    session_id INT AUTO_INCREMENT PRIMARY KEY,
    section_id INT NOT NULL,
    session_date DATE NOT NULL,
    start_time TIME,
    end_time TIME,
    room VARCHAR(40),
    CONSTRAINT fk_session_section FOREIGN KEY (section_id) REFERENCES sections(section_id),
    CONSTRAINT chk_session_time CHECK (end_time IS NULL OR start_time IS NULL OR end_time > start_time),
    UNIQUE (section_id, session_date, start_time)
);

CREATE TABLE attendance (
    attendance_id INT AUTO_INCREMENT PRIMARY KEY,
    session_id INT NOT NULL,
    student_id INT NOT NULL,
    status ENUM('Present', 'Absent', 'Late', 'Excused', 'On Duty') NOT NULL,
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_attendance_session FOREIGN KEY (session_id) REFERENCES class_sessions(session_id),
    CONSTRAINT fk_attendance_student FOREIGN KEY (student_id) REFERENCES students(student_id),
    UNIQUE (session_id, student_id)
);

CREATE TABLE assessments (
    assessment_id INT AUTO_INCREMENT PRIMARY KEY,
    section_id INT NOT NULL,
    title VARCHAR(120) NOT NULL,
    assessment_type ENUM('Assignment', 'Quiz', 'Examination', 'Other') NOT NULL,
    max_score DECIMAL(7,2) NOT NULL,
    due_date DATE,
    CONSTRAINT fk_assessment_section FOREIGN KEY (section_id) REFERENCES sections(section_id),
    CONSTRAINT chk_assessment_max_score CHECK (max_score > 0)
);

CREATE TABLE submissions (
    submission_id INT AUTO_INCREMENT PRIMARY KEY,
    assessment_id INT NOT NULL,
    student_id INT NOT NULL,
    submission_date DATETIME,
    score DECIMAL(7,2),
    status ENUM('Submitted', 'Late', 'Missing', 'Excused') NOT NULL DEFAULT 'Submitted',
    CONSTRAINT fk_submission_assessment FOREIGN KEY (assessment_id) REFERENCES assessments(assessment_id),
    CONSTRAINT fk_submission_student FOREIGN KEY (student_id) REFERENCES students(student_id),
    UNIQUE (assessment_id, student_id),
    CONSTRAINT chk_submission_score CHECK (score IS NULL OR score >= 0)
);

CREATE TABLE grades (
    grade_id INT AUTO_INCREMENT PRIMARY KEY,
    submission_id INT NOT NULL UNIQUE,
    score DECIMAL(7,2) NOT NULL,
    max_score DECIMAL(7,2) NOT NULL,
    final_grade VARCHAR(10),
    CONSTRAINT fk_grade_submission FOREIGN KEY (submission_id) REFERENCES submissions(submission_id),
    CONSTRAINT chk_grade_score CHECK (score >= 0 AND max_score > 0 AND score <= max_score)
);

CREATE TABLE grade_audit (
    audit_id INT AUTO_INCREMENT PRIMARY KEY,
    grade_id INT NOT NULL,
    changed_by VARCHAR(100) NOT NULL,
    change_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    reason VARCHAR(255) NOT NULL,
    old_score DECIMAL(7,2),
    new_score DECIMAL(7,2),
    CONSTRAINT fk_audit_grade FOREIGN KEY (grade_id) REFERENCES grades(grade_id)
);

CREATE INDEX idx_enrollments_student ON enrollments(student_id);
CREATE INDEX idx_sessions_section_date ON class_sessions(section_id, session_date);
CREATE INDEX idx_attendance_student ON attendance(student_id);
CREATE INDEX idx_assessments_section ON assessments(section_id);
CREATE INDEX idx_submissions_student ON submissions(student_id);
