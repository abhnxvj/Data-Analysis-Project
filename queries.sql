-- Retail Business Insights with SQL (MySQL, walmart_db)
-- Each query answers one of the business questions in README.md

-- Q1: Different payment methods – Number of transactions and quantity sold
SELECT 
    payment_method,
    COUNT(*) AS no_payments,
    SUM(quantity) AS no_qty_sold
FROM walmart
GROUP BY payment_method;

-- Q2: Highest rated category in each branch
SELECT * FROM (
    SELECT 
        branch, 
        category, 
        AVG(rating) AS avg_rating,
        RANK() OVER (PARTITION BY branch ORDER BY AVG(rating) DESC) AS ranking
    FROM walmart
    GROUP BY branch, category
) AS T
WHERE ranking = 1;

-- Q3: Busiest day for each branch (based on number of transactions)
SELECT * FROM (
    SELECT 
        branch,
        DAYNAME(STR_TO_DATE(date, '%d/%m/%Y')) AS day_name,
        COUNT(*) AS no_transaction,
        RANK() OVER (PARTITION BY branch ORDER BY COUNT(*) DESC) AS ranking
    FROM walmart 
    GROUP BY branch, day_name
) AS busiest_day 
WHERE ranking = 1;

-- Q4: Branch with highest average profit margin per transaction
SELECT 
    branch, 
    ROUND(AVG(profit_margin), 2) AS avg_profit_margin
FROM walmart
GROUP BY branch
ORDER BY avg_profit_margin DESC;

-- Q5: Profit trend over the latest 10 days
SELECT 
    STR_TO_DATE(date, '%d/%m/%y') AS formatted_date, 
    SUM(unit_price * quantity * profit_margin) AS daily_profit
FROM walmart
GROUP BY formatted_date
ORDER BY formatted_date DESC
LIMIT 10;

-- Q6: Are E-wallet users more profitable than Cash users?
SELECT 
    payment_method,
    ROUND(AVG(unit_price * quantity * profit_margin), 2) AS avg_profit_per_txn,
    COUNT(*) AS transactions
FROM walmart
GROUP BY payment_method
ORDER BY avg_profit_per_txn DESC;

-- Q7: Do people give better ratings during certain times of day?
SELECT 
    CASE 
        WHEN HOUR(time) BETWEEN 6 AND 11 THEN 'Morning'
        WHEN HOUR(time) BETWEEN 12 AND 17 THEN 'Afternoon'
        ELSE 'Evening'
    END AS time_of_day,
    ROUND(AVG(rating), 2) AS avg_rating,
    COUNT(*) AS transactions
FROM walmart
GROUP BY time_of_day
ORDER BY avg_rating DESC;

-- Q8: Busiest hour of the day
SELECT 
    HOUR(time) AS hour,
    COUNT(*) AS total_transactions
FROM walmart
GROUP BY hour
ORDER BY total_transactions DESC;

-- Q9: Categories most loved (high rating) despite lower profits
SELECT 
    category,
    ROUND(AVG(rating), 2) AS avg_rating,
    ROUND(SUM(unit_price * quantity * profit_margin), 2) AS total_profit
FROM walmart
GROUP BY category
ORDER BY avg_rating DESC;
