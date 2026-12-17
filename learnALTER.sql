create table students(
stud_id serial primary key,
name varchar(100),
age bigint,
email char not null
);

alter table students 
alter column name type varchar(50),
alter column email type varchar(50),
alter column age type SMALLINT,
add constraint student_age_check check(age > 18);

TRUNCATE TABLE students RESTART IDENTITY;

alter table students
drop column school;

ALTER TABLE students
ADD COLUMN school VARCHAR(50) DEFAULT 'aps';

alter table students 
alter column school drop default;

select * from students;

INSERT INTO students (name, age, gmail, school)
VALUES ('Rohan Verma', 21, 'rohan.verma@example.com', 'dps');

alter table students
rename column email to gmail;

INSERT INTO students (name, age, email) VALUES
  ('Aarav Sharma', 20, 'aarav.sharma@example.com'),
  ('Maya Patel', 22, 'maya.patel@example.com'),
  ('Liam O''Connor', 19, 'liam.oconnor@example.com'),
  ('Sofia Rodriguez', 21, 'sofia.rodriguez@example.com'),
  ('Noah Kim', 23, 'noah.kim@example.com'),
  ('Priya Nair', 20, 'priya.nair@example.com'),
  ('Ethan Brooks', 24, 'ethan.brooks@example.com'),
  ('Zara Hassan', 19, 'zara.hassan@example.com'),
  ('Lucas Silva', 22, 'lucas.silva@example.com'),
  ('Chloe Bennett', 21, 'chloe.bennett@example.com');

SELECT name, age,
  CASE
    WHEN age < 20 THEN 'Teen'
    WHEN age BETWEEN 20 AND 22 THEN 'Young Adult'
    ELSE 'Senior'
  END AS age_group
FROM students;