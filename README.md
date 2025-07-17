# Retail Business Insights with SQL

Analyze transactional data from `walmart_db` to uncover trends in sales, customer behavior, profitability, and performance across branches.



## Project Objective

Use SQL to answer real-world business questions and provide insights that support data-driven retail decision-making.


## Key Business Questions

- Which payment method sees the most usage and quantity sold?  
- Which is the highest-rated product category in each branch?  
- What is the busiest day for each branch?  
- Which branch has the highest average profit margin?  
- How is profit trending over the most recent 10 days?  
- Are E-wallet users more profitable than cash users?  
- Do people give better ratings during certain times of day?  
- What is the busiest hour of the day?  
- Which categories are most loved (rated) despite low profits?



## Insights Summary

- Evening purchases received higher customer ratings.  
- Credit Card is the most commonly used payment method.  
- 3–4 PM is the busiest hour for most branches.  
- Some categories have high ratings despite lower profits, showing strong customer preference.  
- Cash transactions yield higher profit per sale compared to E-wallets.



## Tech Stack

- SQL (MySQL)
- `walmart_db` dataset
- Python for light data cleaning


```sql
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
```
 




