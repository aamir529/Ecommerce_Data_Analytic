show databases;
CREATE DATABASE ecommerce_analytics;
USE ecommerce_analytics;
SELECT DATABASE();

CREATE TABLE orders (
    Order_ID VARCHAR(30),
    Customer_ID VARCHAR(30),
    Order_Date VARCHAR(50),
    Product VARCHAR(100),
    Category VARCHAR(100),
    Quantity INT,
    Selling_Price DECIMAL(12,2),
    Discount DECIMAL(5,2),
    Cost DECIMAL(12,2),
    Profit DECIMAL(12,2),
    City VARCHAR(100),
    State VARCHAR(100),
    Payment_Method VARCHAR(50),
    Delivery_Days INT,
    Return_Status VARCHAR(50),
    Customer_Rating DECIMAL(3,1)
);

SHOW VARIABLES LIKE 'local_infile';

TRUNCATE TABLE ecommerce_analytics.orders;

LOAD DATA LOCAL INFILE 'C:/Users/aamir/OneDrive/Desktop/Ecommerce_Data_Analytic/data/ecommerce_sales_raw_50000.csv'
INTO TABLE ecommerce_analytics.orders
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SHOW WARNINGS LIMIT 20;

SELECT COUNT(*) AS total_rows
FROM ecommerce_analytics.orders;

SELECT *
FROM ecommerce_analytics.orders
LIMIT 20;

SHOW COLUMNS FROM ecommerce_analytics.orders;

SELECT COUNT(*) AS total_orders
FROM ecommerce_analytics.orders;

SELECT SUM(Quantity) AS total_quantity
FROM ecommerce_analytics.orders;

SELECT 
    SUM(Quantity * Selling_Price) AS total_revenue
FROM ecommerce_analytics.orders;

SELECT 
    SUM(Profit) AS total_profit
FROM ecommerce_analytics.orders;

SELECT
    Category,
    COUNT(*) AS total_orders,
    SUM(Quantity) AS units_sold,
    SUM(Quantity * Selling_Price) AS revenue,
    SUM(Profit) AS profit
FROM ecommerce_analytics.orders
GROUP BY Category
ORDER BY revenue DESC;

SELECT
    Product,
    SUM(Quantity) AS units_sold,
    SUM(Quantity * Selling_Price) AS revenue,
    SUM(Profit) AS profit
FROM ecommerce_analytics.orders
GROUP BY Product
ORDER BY revenue DESC
LIMIT 10;

SELECT
    State,
    COUNT(*) AS orders,
    SUM(Quantity * Selling_Price) AS revenue,
    SUM(Profit) AS profit
FROM ecommerce_analytics.orders
GROUP BY State
ORDER BY revenue DESC;

SELECT
    Payment_Method,
    COUNT(*) AS orders,
    SUM(Quantity * Selling_Price) AS revenue
FROM ecommerce_analytics.orders
GROUP BY Payment_Method
ORDER BY orders DESC;

SELECT
    Return_Status,
    COUNT(*) AS orders,
    SUM(Quantity * Selling_Price) AS revenue
FROM ecommerce_analytics.orders
GROUP BY Return_Status
ORDER BY orders DESC;

SELECT
    Return_Status,
    AVG(Delivery_Days) AS avg_delivery_days,
    AVG(Customer_Rating) AS avg_rating,
    COUNT(*) AS orders
FROM ecommerce_analytics.orders
GROUP BY Return_Status;

SELECT
    Customer_ID,
    COUNT(*) AS total_orders,
    SUM(Quantity * Selling_Price) AS revenue,
    SUM(Profit) AS profit
FROM ecommerce_analytics.orders
GROUP BY Customer_ID
ORDER BY revenue DESC
LIMIT 10;

SELECT
    ROUND(AVG(Customer_Rating), 2) AS avg_rating,
    MIN(Customer_Rating) AS lowest_rating,
    MAX(Customer_Rating) AS highest_rating
FROM ecommerce_analytics.orders
WHERE Customer_Rating IS NOT NULL;

SELECT
    Product,
    SUM(Quantity) AS units_sold,
    ROUND(SUM(Quantity * Selling_Price), 2) AS revenue,
    ROUND(SUM(Profit), 2) AS total_profit
FROM ecommerce_analytics.orders
GROUP BY Product
ORDER BY total_profit ASC
LIMIT 10;

SELECT
    Customer_ID,
    COUNT(*) AS total_orders,
    SUM(Quantity) AS total_units,
    ROUND(SUM(Quantity * Selling_Price), 2) AS total_revenue,
    ROUND(SUM(Profit), 2) AS total_profit
FROM ecommerce_analytics.orders
GROUP BY Customer_ID
ORDER BY total_revenue DESC
LIMIT 20;

SELECT
    Customer_ID,
    COUNT(*) AS total_orders,
    ROUND(SUM(Quantity * Selling_Price), 2) AS revenue,
    ROUND(SUM(Profit), 2) AS profit
FROM ecommerce_analytics.orders
GROUP BY Customer_ID
ORDER BY profit DESC
LIMIT 20;

SELECT
    Order_Date,
    COUNT(*) AS occurrences
FROM ecommerce_analytics.orders
GROUP BY Order_Date
ORDER BY occurrences DESC
LIMIT 20;

SELECT
    MIN(Order_Date) AS earliest_date,
    MAX(Order_Date) AS latest_date
FROM ecommerce_analytics.orders;

SELECT
    Order_Date
FROM ecommerce_analytics.orders
LIMIT 20;


SELECT
    Customer_ID,

    DATEDIFF(
        (SELECT MAX(STR_TO_DATE(Order_Date, '%Y-%m-%d'))
         FROM ecommerce_analytics.orders),
        MAX(STR_TO_DATE(Order_Date, '%Y-%m-%d'))
    ) AS Recency,

    COUNT(DISTINCT Order_ID) AS Frequency,

    ROUND(
        SUM(Quantity * Selling_Price),
        2
    ) AS Monetary

FROM ecommerce_analytics.orders

WHERE Customer_ID IS NOT NULL
  AND Order_Date IS NOT NULL

GROUP BY Customer_ID;


