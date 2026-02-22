-- schema.sql (MySQL 8+)
-- Creates database and the 3 required tables: student, registered_courses, grades

CREATE DATABASE IF NOT EXISTS students_db;
USE students_db;

DROP TABLE IF EXISTS grades;
DROP TABLE IF EXISTS registered_courses;
DROP TABLE IF EXISTS student;

CREATE TABLE student (
  student_id INT PRIMARY KEY,          -- unique student ID
  name       VARCHAR(100) NOT NULL,
  age        INT NOT NULL,
  CHECK (age >= 0)
);

CREATE TABLE registered_courses (
  student_id INT NOT NULL,
  course_id  VARCHAR(20) NOT NULL,
  PRIMARY KEY (student_id, course_id),
  CONSTRAINT fk_reg_student
    FOREIGN KEY (student_id) REFERENCES student(student_id)
    ON UPDATE CASCADE
    ON DELETE CASCADE
);

CREATE TABLE grades (
  student_id INT NOT NULL,
  course_id  VARCHAR(20) NOT NULL,
  grade      DECIMAL(5,2) NOT NULL,
  PRIMARY KEY (student_id, course_id),
  CONSTRAINT fk_grades_student
    FOREIGN KEY (student_id) REFERENCES student(student_id)
    ON UPDATE CASCADE
    ON DELETE CASCADE,
  CHECK (grade >= 0 AND grade <= 100)
);
