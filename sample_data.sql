-- sample_data.sql
-- Some example rows to test your queries (edit/replace freely)

USE students_db;

INSERT INTO student (student_id, name, age) VALUES
  (1, 'Clara', 21),
  (2, 'Ali',   22),
  (3, 'Maya',  20);

INSERT INTO registered_courses (student_id, course_id) VALUES
  (1, 'EECE311'),
  (1, 'IE300'),
  (2, 'EECE311'),
  (2, 'MATH201'),
  (3, 'IE300');

INSERT INTO grades (student_id, course_id, grade) VALUES
  (1, 'EECE311', 88.50),
  (1, 'IE300',   92.00),
  (2, 'EECE311', 79.00),
  (2, 'MATH201', 79.00), -- tie on purpose
  (3, 'IE300',   85.00);
