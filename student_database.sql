-- MySQL 8+; fictional sample data. AI-assisted learning project.
CREATE DATABASE IF NOT EXISTS student_learning_demo;
USE student_learning_demo;
CREATE TABLE IF NOT EXISTS students (student_id INT PRIMARY KEY, name VARCHAR(100) NOT NULL, email VARCHAR(150) UNIQUE NOT NULL);
CREATE TABLE IF NOT EXISTS courses (course_id INT PRIMARY KEY, title VARCHAR(100) NOT NULL);
CREATE TABLE IF NOT EXISTS enrollments (student_id INT, course_id INT, marks DECIMAL(5,2) CHECK (marks BETWEEN 0 AND 100), PRIMARY KEY(student_id,course_id), FOREIGN KEY(student_id) REFERENCES students(student_id), FOREIGN KEY(course_id) REFERENCES courses(course_id));
INSERT IGNORE INTO students VALUES (1,'Aarav Sharma','aarav@example.com'),(2,'Diya Patel','diya@example.com'),(3,'Rohan Verma','rohan@example.com'),(4,'Meera Singh','meera@example.com');
INSERT IGNORE INTO courses VALUES (101,'Database Systems'),(102,'Java Programming'),(103,'Machine Learning');
INSERT IGNORE INTO enrollments VALUES (1,101,85),(1,102,92),(2,101,76),(2,103,88),(3,101,65);
-- CRUD demonstration: temporary record, rolled back to preserve sample data.
START TRANSACTION;
INSERT INTO students VALUES (999,'Demo Student','demo999@example.com');
UPDATE students SET name='Updated Demo' WHERE student_id=999;
SELECT * FROM students WHERE student_id=999;
DELETE FROM students WHERE student_id=999;
ROLLBACK;
-- Student results and grades
SELECT s.name,c.title,e.marks,CASE WHEN e.marks IS NULL THEN 'Pending' WHEN e.marks>=90 THEN 'A+' WHEN e.marks>=80 THEN 'A' WHEN e.marks>=70 THEN 'B' WHEN e.marks>=60 THEN 'C' WHEN e.marks>=40 THEN 'D' ELSE 'F' END AS grade FROM enrollments e JOIN students s ON s.student_id=e.student_id JOIN courses c ON c.course_id=e.course_id ORDER BY s.name,c.title;
-- Include students with no enrollments
SELECT s.name,COUNT(e.course_id) AS courses_enrolled,ROUND(AVG(e.marks),2) AS average_marks FROM students s LEFT JOIN enrollments e ON s.student_id=e.student_id GROUP BY s.student_id,s.name ORDER BY s.student_id;
-- Course performance
SELECT c.title,COUNT(e.student_id) AS enrollment_count,ROUND(AVG(e.marks),2) AS average_marks,SUM(CASE WHEN e.marks>=40 THEN 1 ELSE 0 END) AS passed FROM courses c LEFT JOIN enrollments e ON c.course_id=e.course_id GROUP BY c.course_id,c.title;
-- Students above the overall average
SELECT DISTINCT s.name FROM students s JOIN enrollments e ON s.student_id=e.student_id WHERE e.marks>(SELECT AVG(marks) FROM enrollments);
