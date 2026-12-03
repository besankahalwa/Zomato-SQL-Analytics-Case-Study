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

To be populated with validated results from the analysis, highlighting significant revenue contributors, customer segments, restaurant performance patterns, and cancellation trends.

## Business Recommendations

Recommendations will be derived from the analytical findings to identify opportunities for improving revenue performance, customer retention, restaurant operations, and order fulfilment.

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

