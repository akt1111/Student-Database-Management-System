# Student Database Management System

An AI-assisted SQL learning project using MySQL 8+. All sample records are fictional.

## Features
- Relational schema with students, courses and enrollments.
- Primary, foreign and composite keys; unique email and marks validation.
- CRUD demonstration inside a transaction.
- INNER JOIN, LEFT JOIN, CASE, COUNT, AVG, SUM, GROUP BY and subqueries.
- Student grades, enrollment counts and course performance reports.

## Run
Use a fresh local MySQL 8+ instance with permission to create databases. Open `student_database.sql` in MySQL Workbench and execute it, or run `mysql -u root -p < student_database.sql` in Terminal. The script creates and uses `student_learning_demo`; it does not drop existing tables. Use a fresh database to avoid conflicts with existing records.

## Expected results on a fresh database
Four students, three courses and five enrollments. Aarav's average is 88.50; Database Systems has three enrollments and an average of 75.33. Meera has zero enrollments and a NULL average. The temporary CRUD record is not retained.

## Practice
Add a new course, enroll a student, update marks, and explain why LEFT JOIN includes students without enrollments. Compare WHERE with GROUP BY and HAVING.

This is a learning project, not a production application. Review and execute the queries before describing your own practical experience.
