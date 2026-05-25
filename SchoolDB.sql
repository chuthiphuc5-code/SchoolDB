CREATE DATABASE SchoolDB;
CREATE TABLE Students (
  student_id INT PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  dob DATE
);
CREATE TABLE Courses (
     course_id INT PRIMARY KEY,
     course_name VARCHAR(255) NOT NULL,
     credits INT NOT NULL CHECK (credits > 0)
);
CREATE TABLE Enrollments (
     enrollment_id SERIAL PRIMARY KEY,
     student_id INT,
     course_id INT,
     grade CHAR(1),

     CONSTRAINT fk_enrollments_students FOREIGN KEY (student_id)
         REFERENCES Students(student_id)
         ON DELETE CASCADE,


     CONSTRAINT fk_enrollments_courses FOREIGN KEY (course_id)
         REFERENCES Courses(course_id)
         ON DELETE RESTRICT,

     CONSTRAINT chk_enrollments_grade CHECK (grade IN ('A', 'B', 'C', 'D', 'F'))
);