CREATE DATABASE Elearningdb;

USE Elearningdb;

CREATE TABLE learners (
    learner_id INT PRIMARY KEY,
    full_name VARCHAR(100),
    country VARCHAR(50)
);

CREATE TABLE courses (
    course_id INT PRIMARY KEY,
    course_name VARCHAR(100),
    category VARCHAR(50),
    unit_price DECIMAL(10,2)
);

CREATE TABLE purchases (
    purchase_id INT PRIMARY KEY,
    learner_id INT,
    course_id INT,
    quantity INT,
    purchase_date DATE,
    
    FOREIGN KEY (learner_id)
    REFERENCES learners(learner_id),
    
    FOREIGN KEY (course_id)
    REFERENCES courses(course_id)
);

INSERT INTO learners VALUES
(1,'Aarav Sharma','India'),
(2,'Emma Johnson','USA'),
(3,'John Smith','UK'),
(4,'Sophia Brown','Canada'),
(5,'Liam Wilson','Australia');

INSERT INTO courses VALUES
(101,'SQL Masterclass','Beginner',3000),
(102,'Power BI Analytics','Intermediate',4500),
(103,'Python for Data Science','Advanced',6000),
(104,'Excel Dashboarding','Beginner',2500),
(105,'Machine Learning','Advanced',8000);

INSERT INTO purchases VALUES
(1001,1,101,2,'2025-01-10'),
(1002,1,102,1,'2025-02-15'),
(1003,2,103,1,'2025-03-12'),
(1004,3,101,1,'2025-03-18'),
(1005,3,105,1,'2025-04-01'),
(1006,4,104,3,'2025-04-20'),
(1007,5,102,2,'2025-05-10'),
(1008,5,103,1,'2025-05-15');

Select * from learners;
Select * from courses;
Select * from purchases;

-- INNER JOIN
SELECT
    l.full_name AS Learner_Name,
    c.course_name AS Course_Name,
    c.category AS Category,
    p.quantity AS Quantity,
    FORMAT(c.unit_price * p.quantity,2) AS Total_Amount,
    p.purchase_date AS Purchase_Date
FROM purchases p
INNER JOIN learners l
ON p.learner_id = l.learner_id
INNER JOIN courses c
ON p.course_id = c.course_id
ORDER BY (c.unit_price * p.quantity) DESC;

-- LEFT JOIN
SELECT
    l.full_name,
    c.course_name,
    c.category,
    p.quantity,
    FORMAT(c.unit_price * p.quantity,2) AS Total_Amount,
    p.purchase_date
FROM learners l
LEFT JOIN purchases p
ON l.learner_id = p.learner_id
LEFT JOIN courses c
ON p.course_id = c.course_id;

-- RIGHT JOIN
SELECT
    l.full_name,
    c.course_name,
    c.category,
    p.quantity,
    FORMAT(c.unit_price * p.quantity,2) AS Total_Amount,
    p.purchase_date
FROM learners l
RIGHT JOIN purchases p
ON l.learner_id = p.learner_id
RIGHT JOIN courses c
ON p.course_id = c.course_id;

-- Total Spending Per Learner
SELECT
    l.full_name,
    l.country,
    SUM(c.unit_price * p.quantity) AS Total_Spending
FROM learners l
JOIN purchases p
ON l.learner_id = p.learner_id
JOIN courses c
ON p.course_id = c.course_id
GROUP BY l.learner_id,l.full_name,l.country;

-- Top 3 Most Purchased Courses
SELECT
    c.course_name,
    SUM(p.quantity) AS Total_Quantity
FROM courses c
JOIN purchases p
ON c.course_id = p.course_id
GROUP BY c.course_name
ORDER BY Total_Quantity DESC
LIMIT 3;

-- Category Revenue & Unique Learners
SELECT
    c.category,
    SUM(c.unit_price * p.quantity) AS Total_Revenue,
    COUNT(DISTINCT p.learner_id) AS Unique_Learners
FROM courses c
JOIN purchases p
ON c.course_id = p.course_id
GROUP BY c.category;

-- Learners Purchasing More Than One Category
SELECT
    l.full_name,
    COUNT(DISTINCT c.category) AS Categories_Purchased
FROM learners l
JOIN purchases p
ON l.learner_id = p.learner_id
JOIN courses c
ON p.course_id = c.course_id
GROUP BY l.full_name
HAVING COUNT(DISTINCT c.category) > 1;

-- Courses Never Purchased
SELECT
    c.course_name
FROM courses c
LEFT JOIN purchases p
ON c.course_id = p.course_id
WHERE p.purchase_id IS NULL;

-- Spending Above Average Learner Spending
SELECT
    l.full_name,
    SUM(c.unit_price * p.quantity) AS Total_Spending
FROM learners l
JOIN purchases p
ON l.learner_id = p.learner_id
JOIN courses c
ON p.course_id = c.course_id
GROUP BY l.learner_id,l.full_name
HAVING SUM(c.unit_price * p.quantity) >
(
    SELECT AVG(TotalSpend)
    FROM
    (
        SELECT
        SUM(c.unit_price * p.quantity) AS TotalSpend
        FROM purchases p
        JOIN courses c
        ON p.course_id = c.course_id
        GROUP BY p.learner_id
    ) avg_table
);

-- Course Price Higher Than Any Beginner Course
SELECT
    course_name,
    unit_price
FROM courses
WHERE unit_price >
(
    SELECT MAX(unit_price)
    FROM courses
    WHERE category='Beginner'
);

-- Correlated Subquery
SELECT
    l.full_name,
    l.country,
    SUM(c.unit_price * p.quantity) AS Total_Spending
FROM learners l
JOIN purchases p
ON l.learner_id = p.learner_id
JOIN courses c
ON p.course_id = c.course_id
GROUP BY l.learner_id,l.full_name,l.country
HAVING SUM(c.unit_price * p.quantity) >
(
    SELECT AVG(country_spending)
    FROM
    (
        SELECT
            l2.country,
            SUM(c2.unit_price * p2.quantity) AS country_spending
        FROM learners l2
        JOIN purchases p2
        ON l2.learner_id = p2.learner_id
        JOIN courses c2
        ON p2.course_id = c2.course_id
        WHERE l2.country = l.country
        GROUP BY l2.learner_id
    ) x
);

-- CTE
WITH LearnerSpending AS
(
    SELECT
        l.full_name,
        SUM(c.unit_price * p.quantity) AS Total_Spending
    FROM learners l
    JOIN purchases p
    ON l.learner_id = p.learner_id
    JOIN courses c
    ON p.course_id = c.course_id
    GROUP BY l.full_name
)
SELECT *
FROM LearnerSpending
WHERE Total_Spending > 10000;

-- CASE STATEMENT
SELECT
    l.full_name,
    SUM(c.unit_price * p.quantity) AS Total_Spending,

    CASE
        WHEN SUM(c.unit_price * p.quantity) > 15000
            THEN 'High Value'
        WHEN SUM(c.unit_price * p.quantity)
             BETWEEN 8000 AND 15000
            THEN 'Medium Value'
        ELSE 'Low Value'
    END AS Customer_Category

FROM learners l
JOIN purchases p
ON l.learner_id = p.learner_id
JOIN courses c
ON p.course_id = c.course_id
GROUP BY l.full_name;

-- NULL Handling (IFNULL)
SELECT
    c.course_name,
    IFNULL(COUNT(p.purchase_id),0) AS Purchase_Count
FROM courses c
LEFT JOIN purchases p
ON c.course_id = p.course_id
GROUP BY c.course_name;

-- CREATE VIEW
CREATE VIEW category_performance_view AS

SELECT
    c.category,
    SUM(c.unit_price * p.quantity) AS Total_Revenue,
    COUNT(p.purchase_id) AS Number_of_Purchases,
    ROUND(
        SUM(c.unit_price * p.quantity) /
        COUNT(p.purchase_id),
        2
    ) AS Avg_Revenue_Per_Purchase

FROM courses c
JOIN purchases p
ON c.course_id = p.course_id

GROUP BY c.category;

SELECT * FROM category_performance_view;
