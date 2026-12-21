# Student Attendance & Performance Tracker
## A Database Management System Approach

**Subject:** DBMS (CSLO311)  
**University:** ITM University, Gwalior

### Project Team
- Aman Baghel — BETN1AI25062
- Yogesh Varma — BETN1AI25028
- Prince Rajouriya — BETN1AI25004
- Aksharaaj Shing Tomar — BETN1AI25026

**Submitted to:** Mr. Suraj Sharma, Assistant Professor (CSA, SOET)

## 1. Project Overview
The Student Attendance & Performance Tracker is a relational database project designed to organize student profiles, courses, sections, enrollments, instructors, class sessions, attendance, assessments, submissions, grades and grade-change audit records in a centralized database.

It aims to reduce duplicate records and manual errors, maintain referential integrity, and support attendance and academic performance reporting.

## 2. Main Features
- Student, course, section and instructor record management
- Student enrollment in course sections
- Session-wise attendance tracking
- Assessment and submission records
- Grade storage and grade-change audit history
- Attendance and performance summary queries
- Primary keys, foreign keys, unique constraints and check constraints

## 3. Database Entities
`students`, `courses`, `academic_terms`, `sections`, `instructors`, `instructor_assignments`, `enrollments`, `class_sessions`, `attendance`, `assessments`, `submissions`, `grades`, and `grade_audit`.

## 4. Requirements
- MySQL 8.0 or later
- MySQL Workbench or another MySQL client

## 5. How to Run
1. Open MySQL Workbench and connect to your MySQL server.
2. Open `database.sql` and execute it to create the database and tables.
3. Open `sample_data.sql` and execute it to insert demonstration records.
4. Run queries from `attendance_report.sql` and `performance_report.sql`.

> Run the scripts in the order above. The sample records are for demonstration only.

## 6. Reports Included
- Student-wise attendance percentage
- Section-wise attendance summary
- Assessment-wise marks
- Student academic performance summary

## 7. Attendance Calculation Note
The demonstration query counts `Present`, `Late`, and `On Duty` as attended sessions and excludes `Absent` and `Excused`. The project report states that the treatment of `Excused` and `On Duty` must ultimately follow the institution's attendance policy. Adjust the query if the university uses a different rule.

## 8. Project Scope
This repository contains the database schema, sample data, SQL reporting queries and a text-based ER diagram. A full web/mobile user interface is not included in this database-focused project.

## 9. Future Scope
A web or mobile interface, notifications, dashboards, learning-management integration and advanced analytics may be added later.
