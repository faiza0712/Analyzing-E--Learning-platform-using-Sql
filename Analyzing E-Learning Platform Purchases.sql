Create database if not exists elearning_platform;
Use elearning_platform;

Create table learners (
learner_id int primary key AUTO_INCREMENT,
full_name varchar (100),
country varchar (50));

Create table courses (
course_id int primary key AUTO_INCREMENT,
course_name varchar (50),
category varchar (50),
unit_price decimal(10,2));

Create table purchases (
purchase_id int primary key AUTO_INCREMENT,
learner_id INT,
course_id int,
quantity int,
purchase_date date,
Foreign key (learner_id) references learners (learner_id),
Foreign key (course_id) references courses (course_id) );

Insert into learners (full_name,country) values
('Arun Kumar', 'India'),
('John Smith', 'USA'),
('Maria Lopez', 'Spain'),
('Chen Wei', 'China'),
('Fatima Ali', 'UAE');

Insert into courses (course_name,category,unit_price) values
('SQL Basics', 'Beginner', 2000.00),
('Advanced SQL', 'Intermediate', 3500.00),
('Data Visualization', 'Analytics', 4000.00),
('Python for Data Science', 'Programming', 5000.00),
('Machine Learning', 'Advanced', 6000.00);

Insert into purchases (learner_id, course_id, quantity, purchase_date) values
(1, 1, 2, '2026-01-15'),
(1, 3, 1, '2026-02-10'),
(2, 2, 1, '2026-01-20'),
(2, 4, 2, '2026-03-05'),
(3, 5, 1, '2026-02-25'),
(4, 1, 1, '2026-01-30'),
(4, 2, 1, '2026-02-15'),
(5, 3, 2, '2026-03-01');

select l.full_name as Learner,
c.course_name as Course,
c.category as category,
p.quantity as quantity,
p.Purchase_date as Purchase_date,
round(c.unit_price * p.quantity,2) as Total_Amount
from purchases P
inner join learners l on p.learner_id = l.learner_id
inner join	courses C on p.course_id = c.course_id
order by Total_Amount desc;

Select l.full_name, c.course_name, p.Purchase_date
from learners l
Left join purchases p on l.learner_id = p.learner_id
Left join courses C on p.course_id = c.course_id;

Select l.full_name, c.course_name, p.Purchase_date
from learners l
Right join purchases p on l.learner_id = p.learner_id
right join courses C on p.course_id = c.course_id;

select l.full_name, l.country,
sum(p.quantity * c.unit_price) as Total_Spending
from purchases P
join learners l on l.learner_id = p.learner_id
join courses c on p.course_id = c.course_id
group by l.learner_id, l.full_name, l.country;

select c.course_name,
sum(p.quantity) as Total_quantity
from purchases P
join courses c on p.course_id = c.course_id
group by c.course_id, c.course_name
order by Total_quantity desc
limit 3;

select c.category,
sum(p.quantity * c.unit_price) as Total_Revenue,
count(distinct p.learner_id)  as Unique_Learns
from purchases P
join courses c on p.course_id = c.course_id
group by c.category;

select l.full_name
from purchases P
join courses c on p.course_id = c.course_id
join learners l on l.learner_id = p.learner_id
group by l.learner_id, l.full_name 
Having count(distinct c.category) > 1;

SELECT c.course_name
FROM courses c
LEFT JOIN purchases p ON c.course_id = p.course_id
WHERE p.course_id IS NULL;

SELECT l.full_name, SUM(p.quantity * c.unit_price) AS Spending
FROM purchases p
JOIN learners l ON p.learner_id = l.learner_id
JOIN courses c ON p.course_id = c.course_id
GROUP BY l.learner_id, l.full_name
HAVING Spending > (
    SELECT AVG(total_spending)
    FROM (
        SELECT SUM(p.quantity * c.unit_price) AS total_spending
        FROM purchases p
        JOIN courses c ON p.course_id = c.course_id
        GROUP BY p.learner_id
    ) AS avg_table
);

SELECT course_name, unit_price
FROM courses
WHERE unit_price > (
    SELECT MAX(unit_price) FROM courses WHERE category = 'Beginner'
);

WITH learner_spending AS (
    SELECT l.learner_id, l.full_name,
           SUM(p.quantity * c.unit_price) AS Total_Spending
    FROM purchases p
    JOIN learners l ON p.learner_id = l.learner_id
    JOIN courses c ON p.course_id = c.course_id
    GROUP BY l.learner_id, l.full_name
)
SELECT * FROM learner_spending WHERE Total_Spending > 10000;

SELECT l.full_name,
       SUM(p.quantity * c.unit_price) AS Spending,
       CASE
           WHEN SUM(p.quantity * c.unit_price) > 15000 THEN 'High Value'
           WHEN SUM(p.quantity * c.unit_price) BETWEEN 8000 AND 15000 THEN 'Medium Value'
           ELSE 'Low Value'
       END AS Learner_Type
FROM purchases p
JOIN learners l ON p.learner_id = l.learner_id
JOIN courses c ON p.course_id = c.course_id
GROUP BY l.learner_id, l.full_name;



 






