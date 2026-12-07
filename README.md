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


## Queries

All nine queries are in [`queries.sql`](queries.sql), one per business question above.

## How to Run

1. Create a MySQL database named `walmart_db` and load the Walmart sales data into a table called `walmart`.
2. Open `queries.sql` in MySQL Workbench (or any MySQL client) and run the queries one at a time.
