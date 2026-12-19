
-- how to check databases?
show databases;

-- how to craete a fresh new database
CREATE DATABASE Panda_clg;

create database if not exists Panda_clg;

-- Remane Datasbe

-- how to delete database
DROP DATABASE Panda_clg;

-- how to activate a database?
USE Panda_clg;


-- HOW TO CHECK exsiitign tables in actibated databses?

show tables;

-- how to craete a new table in a database?

CREATE TABLE teachers(
	t_id int, 
    t_full_name varchar(120),
    t_number varchar(10),
    t_email varchar(120),
    t_age int,
    t_subject varchar(100),
    t_address text
);


CREATE TABLE IF NOT EXISTS teachers(
	t_id int, 
    t_full_name varchar(120),
    t_number varchar(10),
    t_email varchar(120),
    t_age int,
    t_subject varchar(100),
    t_address text
);



-- how to retrive data/ table?

select * from teachers;


-- how to insert data in our table?

INSERT INTO teachers VALUES(103, "Josif", 
			"87392834", "josif@gmail.com", 29,
            "AI", "MOhanli CHandigrah");


-- how to modify the table
-- alteration

-- 1) how to add a new column in a table?

ALTER TABLE teachers ADD t_fvrt_color varchar(50);

select * from teachers;

-- 2) how to add multiple columns in table

ALTER TABLE teachers ADD t_fvrt_food varchar(120),
					ADD total_stu int;

ALTER TABLE teachers ADD t_sallery int default 30000;

-- 4) chnage datatype of a column iin a table

alter table teachers modify t_age varchar(20);

alter table teachers modify t_age int;


-- 5) chnage column name with their data type

select * from teachers;

alter table teachers change t_age teacher_age varchar(10);

-- 6) only chnage column name

select * from teachers;

alter table teachers rename column t_address to address;

-- 7) delete a column 

alter table teachers drop column t_fvrt_color;

-- 8) drop multiple columns at once

alter table teachers drop column t_fvrt_food, drop total_stu;


select * from teachers;
