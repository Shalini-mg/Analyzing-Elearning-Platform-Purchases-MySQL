# Analyzing E-Learning Platform Purchases using MySQL

## Project Overview

This project analyzes purchase data from an online learning platform using MySQL. The objective is to understand learner behavior, sales performance, and course category trends through database design and analytical SQL queries.

The project demonstrates practical implementation of SQL concepts including database creation, table relationships, joins, subqueries, correlated subqueries, Common Table Expressions (CTEs), CASE expressions, NULL handling, and Views.

---

## Database Schema

The database consists of three related tables:

### learners

Stores learner information.

| Column     | Description          |
| ---------- | -------------------- |
| learner_id | Primary Key          |
| full_name  | Learner Name         |
| country    | Country of Residence |

### courses

Stores course details.

| Column      | Description     |
| ----------- | --------------- |
| course_id   | Primary Key     |
| course_name | Course Title    |
| category    | Course Category |
| unit_price  | Course Price    |

### purchases

Stores learner purchase transactions.

| Column        | Description                 |
| ------------- | --------------------------- |
| purchase_id   | Primary Key                 |
| learner_id    | Foreign Key                 |
| course_id     | Foreign Key                 |
| quantity      | Number of Courses Purchased |
| purchase_date | Purchase Date               |

---

## SQL Concepts Implemented

* Database Creation
* Table Creation with Primary and Foreign Keys
* Data Insertion
* INNER JOIN
* LEFT JOIN
* RIGHT JOIN
* Aggregate Functions
* GROUP BY and HAVING
* Subqueries
* Correlated Subqueries
* Common Table Expressions (CTE)
* CASE Expressions
* NULL Handling using IFNULL()
* View Creation

---

## Analytical Questions Solved

### Q1

Total spending by each learner with country information.

### Q2

Top 3 most purchased courses based on quantity sold.

### Q3

Category-wise revenue and unique learner analysis.

### Q4

Learners who purchased courses from multiple categories.

### Q5

Courses that have never been purchased.

### Q6

Learners spending above average learner spending.

### Q7

Courses priced higher than courses in the Beginner category.

### Q8

Learners spending above the average spending within their country.

### Q9

CTE-based spending analysis for high-spending learners.

### Q10

Learner classification using CASE expressions.

### Q11

NULL handling using IFNULL().

### Q12

Category Performance View creation.

---

## Key Insights

* Advanced-level courses generated the highest overall revenue.
* Certain learners contributed significantly to total sales through multiple purchases.
* Popular courses showed strong demand across different learner groups.
* Cross-category purchasing behavior indicates opportunities for bundled course offerings.
* Category-level performance analysis helps identify high-performing course segments.

---

## Recommendations

* Focus marketing efforts on top-performing categories.
* Introduce course bundle packages to increase cross-category purchases.
* Promote lower-performing courses through targeted campaigns.
* Develop additional advanced-level content to capitalize on existing demand.
* Use learner spending segmentation for personalized marketing strategies.

---

## Project Files

* Elearning_Project.sql
* Summary_Report.docx
* Screenshots Folder

  * 01_Database_Tables.png
  * 02_Analytical_Outputs.png

---

## Tools Used

* MySQL Workbench
* SQL
* GitHub
