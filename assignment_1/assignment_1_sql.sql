USE ecommerce_db;


-- ==========================================
-- 1. SELECT
-- ==========================================

-- Q1. Display all records

SELECT * FROM order_items
LIMIT 10;


-- Q2. Display selected columns

SELECT order_id, product_id, price, freight_value
FROM order_items;


-- ==========================================
-- 2. FILTERS
-- ==========================================

-- Q3. Find products with price greater than 100

SELECT *
FROM order_items
WHERE price > 100;


-- Q4. Find products with price between 50 and 200

SELECT *
FROM order_items
WHERE price BETWEEN 50 AND 200;


-- Q5. Find expensive products with low shipping charges

SELECT *
FROM order_items
WHERE price > 200 AND freight_value < 20;


-- ==========================================
-- 3. ORDER BY AND LIMIT
-- ==========================================

-- Q6. Display top 10 most expensive order items

SELECT product_id, price
FROM order_items
ORDER BY price DESC
LIMIT 10;


-- ==========================================
-- 4. AGGREGATE FUNCTIONS
-- ==========================================

-- Q7. Calculate total sales, average, minimum
-- and maximum price

SELECT
    COUNT(DISTINCT order_id) AS total_order_items,
    SUM(price) AS total_sales,
    AVG(price) AS average_price,
    MIN(price) AS minimum_price,
    MAX(price) AS maximum_price
FROM order_items;


-- ==========================================
-- 5. GROUP BY
-- ==========================================

-- Q8. Calculate total sales by each seller

SELECT seller_id,
       SUM(price) AS total_sales
FROM order_items
GROUP BY seller_id
ORDER BY total_sales DESC;


-- Q9. Find top 10 most frequently ordered products

SELECT product_id,
       COUNT(*) AS total_items_sold
FROM order_items
GROUP BY product_id
ORDER BY total_items_sold DESC
LIMIT 10;


-- ==========================================
-- 6. HAVING
-- ==========================================

-- Q10. Find sellers with total sales above 10000

SELECT seller_id,
       SUM(price) AS total_sales
FROM order_items
GROUP BY seller_id
HAVING SUM(price) > 10000
ORDER BY total_sales DESC;


-- ==========================================
-- 7. JOINS
-- ==========================================

-- Q11. SELF JOIN: Find different products
-- purchased together in the same order

SELECT DISTINCT
       a.order_id,
       a.product_id AS product_1,
       b.product_id AS product_2
FROM order_items a
INNER JOIN order_items b
ON a.order_id = b.order_id
AND a.product_id < b.product_id
LIMIT 100;


-- Q12. LEFT JOIN: Find order_items containing
-- only one item using a self join

SELECT a.order_id, a.product_id
FROM order_items a
LEFT JOIN order_items b
ON a.order_id = b.order_id
AND a.order_item_id <> b.order_item_id
WHERE b.order_id IS NULL
LIMIT 100;


-- ==========================================
-- 8. COMMON TABLE EXPRESSIONS (CTEs)
-- ==========================================

-- Q13. Find products priced above average

WITH average_price AS (
    SELECT AVG(price) AS avg_price
    FROM order_items
)
SELECT o.product_id, o.price
FROM order_items o
CROSS JOIN average_price a
WHERE o.price > a.avg_price;


-- Q14. Find top 5 sellers based on total sales

WITH seller_sales AS (
    SELECT seller_id,
           SUM(price) AS total_sales
    FROM order_items
    GROUP BY seller_id
)
SELECT *
FROM seller_sales
ORDER BY total_sales DESC
LIMIT 5;


-- ==========================================
-- 9. WINDOW FUNCTIONS
-- ==========================================

-- Q15. Rank order items based on price

SELECT product_id,
       price,
       RANK() OVER (
           ORDER BY price DESC
       ) AS price_rank
FROM order_items;


-- Q16. Dense rank order items based on price

SELECT product_id,
       price,
       DENSE_RANK() OVER (
           ORDER BY price DESC
       ) AS dense_price_rank
FROM order_items;


-- Q17. Assign row numbers to each seller's items

SELECT seller_id,
       product_id,
       price,
       ROW_NUMBER() OVER (
           PARTITION BY seller_id
           ORDER BY price DESC, order_id, order_item_id
       ) AS row_num
FROM order_items;


-- Q18. Calculate running total of sales

SELECT order_id,
       order_item_id,
       price,
       SUM(price) OVER (
           ORDER BY order_id, order_item_id
           ROWS BETWEEN UNBOUNDED PRECEDING
           AND CURRENT ROW
       ) AS running_total
FROM order_items;


-- Q19. Compare item price with the seller's average

SELECT seller_id,
       product_id,
       price,
       AVG(price) OVER (
           PARTITION BY seller_id
       ) AS seller_average_price
FROM order_items;


-- ==========================================
-- 10. SQL QUERY EXECUTION ORDER
-- ==========================================

-- Q20. Find top 5 sellers with total sales
-- above 5000 from items priced above 100

SELECT seller_id,
       SUM(price) AS total_sales
FROM order_items
WHERE price > 100
GROUP BY seller_id
HAVING SUM(price) > 5000
ORDER BY total_sales DESC
LIMIT 5;
-- Q1. Find products priced above the average price

WITH average_price AS (
    SELECT AVG(price) AS avg_price
    FROM order_items
)
SELECT product_id, price
FROM order_items
WHERE price > (SELECT avg_price FROM average_price)
LIMIT 10;


-- Q2. Find top 5 sellers based on total sales

WITH seller_sales AS (
    SELECT seller_id,
           SUM(price) AS total_sales
    FROM order_items
    GROUP BY seller_id
)
SELECT *
FROM seller_sales
ORDER BY total_sales DESC
LIMIT 5;


-- Q3. Find orders containing more than 3 items

WITH order_count AS (
    SELECT order_id,
           COUNT(*) AS total_items
    FROM order_items
    GROUP BY order_id
)
SELECT *
FROM order_count
WHERE total_items > 3
LIMIT 10;

-- Q4. RANK(): Rank items based on price

SELECT product_id,
       price,
       RANK() OVER (ORDER BY price DESC) AS price_rank
FROM order_items
ORDER BY price_rank
LIMIT 10;


-- Q5. DENSE_RANK(): Rank items without skipping ranks

SELECT product_id,
       price,
       DENSE_RANK() OVER (ORDER BY price DESC) AS price_rank
FROM order_items
ORDER BY price_rank
LIMIT 10;


-- Q6. ROW_NUMBER(): Assign a unique row number

SELECT product_id,
       price,
       ROW_NUMBER() OVER (
           ORDER BY price DESC, order_id, order_item_id
       ) AS row_num
FROM order_items
ORDER BY row_num
LIMIT 10;


-- Q7. PARTITION BY: Rank items for each seller

SELECT seller_id,
       product_id,
       price,
       RANK() OVER (
           PARTITION BY seller_id
           ORDER BY price DESC
       ) AS seller_rank
FROM order_items
ORDER BY seller_id, seller_rank
LIMIT 10;


-- Q8. SUM(): Calculate cumulative item value

SELECT order_id,
       price,
       SUM(price) OVER (
           ORDER BY order_id, order_item_id
           ROWS BETWEEN UNBOUNDED PRECEDING
           AND CURRENT ROW
       ) AS running_total
FROM order_items
ORDER BY order_id, order_item_id
LIMIT 10;


-- Q9. AVG(): Calculate average item price for each seller

SELECT seller_id,
       product_id,
       price,
       AVG(price) OVER (
           PARTITION BY seller_id
       ) AS average_price
FROM order_items
LIMIT 10;


-- Q10. LAG(): Compare price with previous item

SELECT product_id,
       price,
       LAG(price) OVER (
           ORDER BY order_id, order_item_id
       ) AS previous_price
FROM order_items
ORDER BY order_id, order_item_id
LIMIT 10;
