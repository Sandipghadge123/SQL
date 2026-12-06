# 🗄️ SQL — Database Management & Query Practice

### SQL Fundamentals | Relational Databases | Joins | Data Analysis

A collection of hands-on **SQL practicals, relational database exercises, and sample datasets** covering database design, SQL queries, table relationships, aggregation, and data analysis.

This repository documents my practical learning in SQL and relational database management.

## 📌 Overview

The repository focuses on developing SQL skills through practical exercises involving student records, product inventories, and customer orders.

**Key topics include:**

- Database and table creation
- SQL data types and constraints
- Data insertion and retrieval
- Filtering and sorting
- Aggregate functions
- GROUP BY and HAVING
- Subqueries
- INNER JOIN and LEFT JOIN
- One-to-many and many-to-many relationships
- Foreign keys and referential integrity
- Revenue analysis using SQL
- Views and stored procedures (documented examples)

## 📂 Repository Structure

```text
SQL/
│
├── Collage_Data.sql
├── pro_ord_data.sql
├── stu_data.sql
├── stu_data_mark.sql
├── product_order_data.md
├── Products_Table.csv
├── Orders_Table.csv
│
└── README.md
```

## 📚 Practical Files

| File | Description |
|---|---|
| `Collage_Data.sql` | Product database creation, constraints, filtering, grouping and subqueries |
| `pro_ord_data.sql` | Product-order joins, aggregation, revenue calculations and customer analysis |
| `stu_data.sql` | Many-to-many relationship between students and courses |
| `stu_data_mark.sql` | One-to-many relationship between students and marks |
| `product_order_data.md` | SQL learning guide with queries, relationships, views and stored procedures |
| `Products_Table.csv` | Sample product records |
| `Orders_Table.csv` | Sample customer order records |

## 🛠️ SQL Concepts Covered

### 1. Database Fundamentals

- CREATE TABLE
- INSERT INTO
- SELECT
- PRIMARY KEY
- FOREIGN KEY
- UNIQUE
- NOT NULL
- DEFAULT
- CHECK

### 2. Query Operations

- WHERE
- ORDER BY
- LIMIT
- DISTINCT
- IN
- AND / OR
- Column aliases

### 3. Aggregation and Grouping

- COUNT()
- SUM()
- AVG()
- MIN()
- MAX()
- GROUP BY
- HAVING

### 4. SQL Joins

The product-order practical demonstrates how related tables can be combined using INNER JOIN and LEFT JOIN.

```sql
SELECT
    o.order_id,
    o.customer_name,
    p.product_name,
    p.price
FROM orders_table o
JOIN products_table p
    ON o.product_id = p.product_id;
```

### 5. Revenue Analysis

The product-order practical includes revenue calculations using order quantities and product prices.

```sql
SELECT
    p.product_name,
    SUM(o.quantity * p.price) AS total_revenue
FROM products_table p
JOIN orders_table o
    ON p.product_id = o.product_id
GROUP BY p.product_id, p.product_name;
```

### 6. Database Relationships

**One-to-Many:** Students and Marks

One student can have multiple subject marks.

**Many-to-Many:** Students and Courses

Students can enroll in multiple courses, and each course can have multiple students.

**One-to-One:** Students and Profiles

The SQL learning guide also documents a one-to-one relationship example.

## 📊 Sample Datasets

The repository includes two CSV datasets.

| Dataset | Records | Purpose |
|---|---:|---|
| `Products_Table.csv` | 20 | Product details, pricing, inventory and categories |
| `Orders_Table.csv` | 20 | Customer orders, quantities, dates and payment methods |

These datasets can be used to practice SQL joins, filtering, aggregation and order analysis.

## 💻 Technologies

- SQL
- MySQL-style SQL scripts
- Relational Database Management Systems (RDBMS)
- CSV datasets
- Markdown documentation

**Note:** The `.sql` practicals use MySQL-style syntax, while parts of `product_order_data.md` demonstrate PostgreSQL syntax. Some examples require syntax adjustments depending on the database system.

## 🚀 Getting Started

### 1. Clone the Repository

```bash
git clone https://github.com/Sandipghadge123/SQL.git
cd SQL
```

### 2. Create a Database

For the MySQL-style practicals:

```sql
CREATE DATABASE college;
USE college;
```

### 3. Execute SQL Practicals

Open the required `.sql` file in your SQL editor and run its statements.

Ensure that referenced tables exist before executing scripts that depend on them.

### 4. Import Sample Datasets

Import `Products_Table.csv` and `Orders_Table.csv` into corresponding database tables.

Use the CSV headers to define the table columns and ensure that the product IDs are compatible across both tables.

### 5. Practice SQL Queries

Explore filtering, joins, aggregation, relational constraints and revenue analysis using the provided examples.

## 🎯 Learning Outcomes

Through these practicals, I explored:

- Relational database design
- SQL query writing
- Data retrieval and filtering
- Primary and foreign key constraints
- Table relationships
- Multi-table joins
- Aggregate functions and grouping
- Subqueries
- Business-oriented data analysis using SQL

## 🔮 Future Improvements

- Add advanced SQL queries and window functions.
- Explore Common Table Expressions (CTEs).
- Add database normalization exercises.
- Create ER diagrams for relational schemas.
- Add more business analytics queries.
- Explore query optimization and indexing.

## 👨‍💻 Author

**Sandip Narsing Ghadge**

B.Tech — Artificial Intelligence & Data Science

Vishwakarma Institute of Information Technology (VIIT), Pune

**GitHub:** https://github.com/Sandipghadge123

---

⭐ If you find this repository useful, consider giving it a star!
