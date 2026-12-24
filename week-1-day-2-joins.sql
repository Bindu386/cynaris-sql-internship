-- Week 1 Day 2: SQL Joins completed by Bindu
CREATE TABLE Stds(
    student_id INTEGER PRIMARY KEY,
    name TEXT,
    department TEXT,
    department_id INTEGER
)
 
INSERT INTO stds(student_id, name, department,department_id)
VALUES
(1, 'Bindu', 'Computer Science',101),
(2, 'Anu', 'Electronics',102),
(3, 'Ravi', 'Mechanical',103),
(4, 'Priya', 'global',104);
  
  Select * from stds;
  
  CREATE TABLE depart (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT
);
  
  INSERT INTO depart VALUES
(101, 'Computer Science'),
(102, 'Electronics'),
(103, 'Mechanical'),
(105, 'Civil');
  
  select * from depart;
  
  SELECT
    s.student_id,
    s.name,
    d.department_name
FROM stds s
INNER JOIN depart d
ON s.department_id = d.department_id;
  
  SELECT
    s.student_id,
    s.name,
    d.department_name
FROM stds s
RIGHT JOIN depart d
ON s.department_id = d.department_id;
  
  SELECT
    s.student_id,
    s.name,
    d.department_name
FROM stds s
FULL OUTER JOIN depart d
ON s.department_id = d.department_id;
  
  SELECT s.*
FROM stds s
LEFT JOIN depart d
ON s.department_id = d.department_id
WHERE d.department_id IS NULL;
  
  SELECT d.*
FROM depart d
LEFT JOIN stds s
ON d.department_id = s.department_id
WHERE s.student_id IS NULL;
 
 