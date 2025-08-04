create database school_DB;
use school_DB;

create table student (
  students_id INT auto_increment primary key,
  name VARCHAR(100),
  age INT,
  gender ENUM("male", "female")
);

create table course (
  course_id INT auto_increment primary key,
  name VARCHAR(100),
  instructor VARCHAR(100)
);

create table enrollment (
  enrollment_id INT auto_increment primary key,
  student_id INT,
  course_id INT,
  enrollment_date DATE,
  foreign key(student_id) references student(students_id),
  foreign key(course_id) references course(course_id)
);

insert into student (name, age, gender) values 
  ("Teddy Kweyu", 30, "male"),
  ("Peter Omtata", 40, "male"),
  ("Mercy Nzomo", 35, "female");

insert into course(name, instructor) values
  ("Physical Training", "James Mwaru"),
  ("Languages", "Nancy Mukami"),
  ("Sciences", "Titus Okrah");

insert into enrollment(student_id, course_id, enrollment_date) values
  (1, 1, "2025-08-03"),
  (2, 3, "2025-05-15"),
  (3, 2, "2025-01-07");