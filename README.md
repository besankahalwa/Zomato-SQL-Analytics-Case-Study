# Zomato | Food Delivery Business Analysis Using SQL
## Project Overview
An end-to-end SQL-based analysis of Zomato's food delivery data, focused on evaluating business performance across four key dimensions: revenue, customer behaviour, restaurant performance, and order cancellations and refunds.
Using SQL Server, this project addresses business-critical questions through data extraction, transformation, aggregation, and analysis to identify performance trends, revenue drivers, and potential areas for business improvement.
## Business Objective
To evaluate key aspects of Zomato's business performance by analysing transactional data and answering relevant business questions. The analysis aims to identify revenue patterns, understand customer value, assess restaurant performance, and quantify cancellation and refund trends.
## Tools & Technologies
- **Database:** Microsoft SQL Server
- **Querying Tool:** SQL Server Management Studio (SSMS)
- **Language:** SQL
## Dataset Overview
The dataset consists of approximately 50,000 order records, supported by customer and restaurant information.
Key data attributes include:
- Customer demographics and acquisition channels
- Order transactions and order values
- Discounts and payment methods
- Restaurant details and cuisine categories
- Order status, including delivered, cancelled, and refunded orders
## Scope of Analysis
 ### 1. Revenue Analysis
Evaluate revenue performance and identify the major contributors to business revenue.
**Business Questions:**
1. What is the total revenue generated?
2. What is the monthly revenue trend?
3. Which city contributes the highest revenue?
4. Which payment mode generates the most revenue?
5. What is the Average Order Value (AOV)?
### 2. Customer Analysis
Analyse customer-level revenue contribution, purchasing behaviour, and acquisition channel performance.
**Business Questions:**
1. Who are the top 20 customers by revenue?
2. What percentage of total revenue comes from top customers?
3. Which acquisition channel brings the highest-value customers?
4. How many repeat customers do we have?
### 3. Restaurant Performance Analysis
Assess restaurant-level performance and identify leading restaurants and popular cuisine categories.
**Business Questions:**
1. Which restaurants generate the highest revenue?
2. Which restaurants receive the most orders?
3. Which cuisines are most popular?
### 4. Cancellation & Refund Analysis
Evaluate order cancellations and refunds to understand their impact on business performance.
**Business Questions:**
1. What is the refund rate?
2. Which 10 restaurants have the highest cancellation rates, considering only restaurants with at least 30 orders?
3. How much revenue is estimated to be lost due to cancellations?
## Technical Implementation
The analysis uses SQL concepts and techniques including:
- Data aggregation and filtering
- Joins and relational data analysis
- GROUP BY and HAVING clauses
- Subqueries and Common Table Expressions (CTEs)
- CASE statements and conditional aggregation
- Window functions
- Business metric calculations

## Key Findings & Insights
The analysis of Zomato's order data revealed the following insights across four key dimensions of business performance.
### 1. Revenue Analysis
- **Revenue Performance:** Delivered orders generated approximately ₹2.58 crore in net revenue after accounting for discounts.
- **Monthly Revenue Trend:** December 2025 recorded the highest monthly revenue, at approximately ₹10 lakh.
- **Geographical Contribution:** Noida emerged as the leading revenue-contributing customer city, generating approximately ₹34.59 lakh.
- **Payment Mode Performance:** Wallet emerged as the highest revenue-generating payment mode, contributing approximately ₹1.29 crore.
- **Average Order Value:** The average net revenue per delivered order stood at approximately ₹864.
### 2. Customer Analysis
- **High-Value Customer Contribution:** The top 10% of active customers accounted for approximately 18.60% of total delivered revenue.
- **Repeat Customer Behaviour:** Approximately 98.48% of active customers placed at least two delivered orders.
- **Acquisition Channel Performance:** WhatsApp Campaigns generated the highest revenue among acquisition channels, contributing approximately ₹51.94 lakh.
### 3. Restaurant Performance
- **Revenue Leadership:** KFC (Restaurant ID: R0159) recorded the highest delivered revenue, generating approximately ₹1.59 lakh.
- **Order Volume:** KFC also recorded the highest number of delivered orders among the restaurants analysed.
- **Cuisine Preferences:** North Indian cuisine led in delivered order volume with 5,869 orders, followed by Pizza (5,706) and Fast Food (5,378).
### 4. Cancellation & Refund Analysis
- **Order Status Distribution:** Delivered orders accounted for 59.67% of total orders, while cancelled and refunded orders represented 20.19% and 20.14%, respectively.
- **Cancellation Exposure:** Cancelled orders represented approximately ₹86.92 lakh in order value, indicating a substantial potential revenue opportunity associated with improving order fulfilment.
- **Restaurant-Level Cancellation Performance:** Haldiram's (Restaurant ID: R0194) recorded the highest cancellation rate at approximately 27.35%, based on 245 orders.
### Overall Business Insights
- A relatively small segment of high-value customers contributes a meaningful share of overall revenue, highlighting the importance of customer value analysis.
- Wallet transactions and WhatsApp Campaigns are significant revenue contributors.
- North Indian cuisine leads customer demand by delivered order volume.
- The proportion of cancelled and refunded orders indicates opportunities to investigate and improve order fulfilment processes.

## Business Recommendations
- **Revenue Growth:** Leverage wallet-based promotions and high-performing city markets to strengthen revenue generation.
- **Customer Engagement:** Introduce targeted loyalty programmes and personalised offers to improve repeat purchases and retain high-value customers.
- **Acquisition Strategy:** Optimise marketing investments by leveraging the performance of high-revenue acquisition channels, particularly WhatsApp Campaigns.
- **Restaurant Performance:** Strengthen partnerships with high-performing restaurants and improve the visibility of popular cuisine categories.
- **Cancellation Reduction:** Investigate cancellation patterns at high-cancellation restaurants and improve order acceptance and fulfilment processes.
- **Refund Management:** Identify recurring refund drivers and address operational issues affecting order accuracy and customer experience.

## Project Structure

```text
zomato-sql-business-analysis/
│
├── Problem_Statement.pdf
├── README.md
│
├── Revenue_Analysis/
│   └── revenue_analysis.sql
│
├── Customer_Analysis/
│   └── customer_analysis.sql
│
├── Restaurant_Performance/
│   └── restaurant_analysis.sql
│
└── Cancellation_Refund_Analysis/
    └── cancellation_refund_analysis.sql
```

## Conclusion

This project demonstrates the application of SQL to real-world business analysis, translating transactional data into meaningful performance metrics and actionable business insights. It showcases the ability to approach business problems analytically, work with relational datasets, and derive insights to support data-driven decision-making.

