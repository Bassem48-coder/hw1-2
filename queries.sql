-- queries.sql
USE students_db;

-- 1) Maximum grade a student has obtained + corresponding course + student ID
--    (If a student has a tie for max grade, this returns ALL tied courses.)

SELECT
  g.student_id,
  s.name,
  g.course_id,
  g.grade AS max_grade
FROM grades g
JOIN student s
  ON s.student_id = g.student_id
JOIN (
  SELECT student_id, MAX(grade) AS max_grade
  FROM grades
  GROUP BY student_id
) m
  ON m.student_id = g.student_id
 AND m.max_grade  = g.grade
ORDER BY g.student_id, g.course_id;

-- 2) Average grade of a student (ALL students)
SELECT
  g.student_id,
  s.name,
  AVG(g.grade) AS avg_grade
FROM grades g
JOIN student s
  ON s.student_id = g.student_id
GROUP BY g.student_id, s.name
ORDER BY g.student_id;

-- 2b) Average grade for ONE student (replace 1 with the ID you want)
-- SELECT AVG(grade) AS avg_grade
-- FROM grades
-- WHERE student_id = 1;
