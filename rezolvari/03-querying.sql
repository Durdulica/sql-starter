USE university_db;

-- EX-1
SELECT
    first_name, last_name, name, grade
FROM enrollments en
INNER JOIN students s ON en.student_id  = s.id
inner join courses co on co.id = en.course_id
where
    grade IS NOT NULL

-- EX-2
SELECT
    name, CONCAT(i.first_name, ' ', i.last_name) as instructor
FROM courses c
INNER JOIN instructors i ON c.instructor_id = i.id


-- EX-3
SELECT first_name, last_name, name
FROM enrollments en
INNER JOIN students s ON en.student_id = s.id
INNER JOIN courses c ON en.course_id = c.id

-- EX-4
SELECT CONCAT(s.first_name, ' ', s.last_name) student, name, CONCAT(i.first_name, ' ', i.last_name) instructor
FROM enrollments en
INNER JOIN students s ON en.student_id = s.id
INNER JOIN courses c ON en.course_id = c.id
INNER JOIN instructors i ON c.instructor_id = i.id
WHERE grade > 8

-- EX-5
SELECT name, CONCAT(s.first_name, ' ', s.last_name), grade
FROM enrollments en
INNER JOIN students s ON en.student_id = s.id
INNER JOIN courses c ON en.course_id = c.id
WHERE name = 'Databases'

-- EX-6
SELECT DISTINCT name
FROM courses c
LEFT JOIN instructors ON c.id

-- EX-7
SELECT CONCAT(first_name, ' ', last_name) as student, COUNT(*) as cursuri
FROM enrollments en
LEFT JOIN students s ON en.student_id = s.id
LEFT JOIN courses c ON en.course_id = c.id
GROUP BY CONCAT(first_name, ' ', last_name)

-- EX-8


-- EX-9


-- EX-10


-- EX-11


-- EX-12


-- EX-13


-- EX-14


-- EX-15


-- CH-1


-- CH-2


-- CH-3


-- PR-1


-- PR-2


-- PR-3


-- PR-4


-- PR-5


-- PR-6


-- PR-7


-- PR-8


-- PR-9


-- PR-10


-- PR-11


-- PR-12
