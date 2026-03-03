use project_customer_segmentation;

SELECT * FROM project_customer_segmentation.customer;

select * from customer;

SELECT gender,
       COUNT(*) AS total_transactions
FROM  customer
GROUP BY gender;

##Data Cleaning
SELECT * FROM customer
WHERE gender IS NULL
   OR age IS NULL
   OR category IS NULL
   OR price IS NULL;
   
## Shopping distribution by gender
  SELECT gender,
       COUNT(*) AS total_transactions
FROM customer
GROUP BY gender;

##Which gender bought more products
SELECT gender,
       SUM(quantity) AS total_products_sold
FROM customer
GROUP BY gender
ORDER BY total_products_sold DESC;

## Which gender generated more revenue
SELECT gender,
       SUM(quantity * price) AS total_revenue
FROM customer
GROUP BY gender
ORDER BY total_revenue DESC;

## Category distribution by gender
SELECT gender,
       category,
       COUNT(*) AS total_purchases
FROM customer
GROUP BY gender, category
ORDER BY gender, total_purchases DESC;

## create age group
SELECT 
    CASE
        WHEN age < 20 THEN 'Teen'
        WHEN age BETWEEN 20 AND 29 THEN '20s'
        WHEN age BETWEEN 30 AND 39 THEN '30s'
        WHEN age BETWEEN 40 AND 49 THEN '40s'
        WHEN age BETWEEN 50 AND 59 THEN '50s'
        ELSE '60+'
    END AS age_group,
    COUNT(*) AS total_transactions
FROM customer
GROUP BY age_group;

##  Products sold by age group
SELECT 
    CASE
        WHEN age < 20 THEN 'Teen'
        WHEN age BETWEEN 20 AND 29 THEN '20s'
        WHEN age BETWEEN 30 AND 39 THEN '30s'
        WHEN age BETWEEN 40 AND 49 THEN '40s'
        WHEN age BETWEEN 50 AND 59 THEN '50s'
        ELSE '60+'
    END AS age_group,
    SUM(quantity) AS total_products_sold
FROM customer
GROUP BY age_group
ORDER BY total_products_sold DESC;

## Revenue by age group
SELECT 
    CASE
        WHEN age < 20 THEN 'Teen'
        WHEN age BETWEEN 20 AND 29 THEN '20s'
        WHEN age BETWEEN 30 AND 39 THEN '30s'
        WHEN age BETWEEN 40 AND 49 THEN '40s'
        WHEN age BETWEEN 50 AND 59 THEN '50s'
        ELSE '60+'
    END AS age_group,
    SUM(quantity * price) AS total_revenue
FROM customer
GROUP BY age_group
ORDER BY total_revenue DESC;

## Category distribution by age group
SELECT 
    CASE
        WHEN age < 20 THEN 'Teen'
        WHEN age BETWEEN 20 AND 29 THEN '20s'
        WHEN age BETWEEN 30 AND 39 THEN '30s'
        WHEN age BETWEEN 40 AND 49 THEN '40s'
        WHEN age BETWEEN 50 AND 59 THEN '50s'
        ELSE '60+'
    END AS age_group,
    category,
    COUNT(*) AS total_purchases
FROM customer
GROUP BY age_group, category
ORDER BY age_group, total_purchases DESC;

##Payment method vs gender
SELECT payment_method,
       gender,
       COUNT(*) AS total_transactions
FROM customer
GROUP BY payment_method, gender;

## Payment method vs gender
SELECT payment_method,
       gender,
       COUNT(*) AS total_transactions
FROM customer
GROUP BY payment_method, gender;

##Payment method distribution
SELECT payment_method,
       COUNT(*) AS total_transactions
FROM customer
GROUP BY payment_method;

## Payment method distribution
SELECT payment_method,
       COUNT(*) AS total_transactions
FROM customer
GROUP BY payment_method;

## Revenue by payment method
SELECT payment_method,
       SUM(quantity * price) AS total_revenue
FROM customer
GROUP BY payment_method
ORDER BY total_revenue DESC;






