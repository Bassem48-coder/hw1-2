# Students Database (Tutorial 3 – Exercise)

This repo contains a simple SQL solution for a database called **students** with 3 tables:

- `student(student_id, name, age)`
- `registered_courses(student_id, course_id)`
- `grades(student_id, course_id, grade)`

It also includes the required queries:
1) **Maximum grade** per student with the **course** and **student ID**  
2) **Average grade** per student

## Files
- `schema.sql` – creates the DB + tables
- `sample_data.sql` – optional sample inserts to test
- `queries.sql` – the required SELECT queries

## Run (MySQL)
Open a terminal in this folder and run:

```bash
mysql -u root -p < schema.sql
mysql -u root -p < sample_data.sql
mysql -u root -p < queries.sql
```

(Or copy/paste each file into MySQL Workbench.)

## Notes
- If two courses share the same max grade for a student, the max-grade query returns **both** rows (that’s usually what teachers expect).
- If your course uses SQLite instead of MySQL, tell me and I’ll give you the SQLite version (small changes: no `CREATE DATABASE`, no `USE`).
