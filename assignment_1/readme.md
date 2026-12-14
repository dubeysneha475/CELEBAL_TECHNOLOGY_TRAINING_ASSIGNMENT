# Week 1 - SQL Assignment

## E-Commerce Data Analysis Using SQL

### Project Overview

This project focuses on analyzing real-world e-commerce data using SQL. The objective is to understand product pricing, seller performance, order patterns, and sales using basic and advanced SQL concepts.

### Dataset

**Olist Brazilian E-Commerce Public Dataset**

Dataset Source: https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce

The analysis uses the order items dataset, which contains information about:

- Order ID
- Order Item ID
- Product ID
- Seller ID
- Shipping Limit Date
- Price
- Freight Value

### Tools and Technologies

- MySQL
- MySQL Workbench
- Visual Studio Code
- GitHub

### SQL Concepts Covered

- SELECT and DISTINCT
- WHERE and filtering
- AND and BETWEEN
- ORDER BY and LIMIT
- Aggregate functions
- GROUP BY
- HAVING
- INNER JOIN
- LEFT JOIN
- SELF JOIN
- Common Table Expressions (CTEs)
- Window Functions
- SQL Query Execution Order

### Window Functions Implemented

- RANK()
- DENSE_RANK()
- ROW_NUMBER()
- SUM() OVER()
- AVG() OVER()
- LAG()
- PARTITION BY

### Analysis Performed

- Product price analysis
- Total order count
- Seller-wise sales analysis
- Top-selling products
- Shipping cost analysis
- Products purchased together
- Seller performance ranking
- Running total of item prices
- Average price comparison

### SQL Queries

The assignment contains 30 SQL queries, including basic queries, joins, CTEs, window functions, and additional practice examples.

### How to Run

1. Download the dataset from Kaggle.
2. Create a MySQL database named `ecommerce_db`.
3. Import `olist_order_items_dataset.csv` as `order_items`.
4. Open `assignment_1_sql.sql` in MySQL Workbench.
5. Execute the SQL queries.

### Learning Outcomes

Through this assignment, I gained practical experience in writing SQL queries, analyzing real-world datasets, performing aggregations, using joins, and implementing advanced SQL functions.

