# Walmart Sales Data Analysis Using SQL

**Author:** Shreesh Prakash  
**Tools:** MySQL 8.0, MySQL Workbench  
**Domain:** Retail Sales Analytics

## Project Overview

This project examines 9,969 retail transactions to understand
sales performance, customer spending, product category
performance and payment preferences.

The analysis covers data preparation, duplicate removal,
missing value handling and exploratory data analysis using SQL.

## Project Objectives

- Evaluate overall sales performance.
- Calculate average transaction value.
- Measure the total quantity of products sold.
- Compare customer spending across product categories.
- Analyse sales distribution across payment methods.
- Evaluate customer ratings across product categories.

## Dataset

The dataset contains transaction-level information covering
product categories, unit prices, quantities, payment methods,
customer ratings and store locations.

[Download Original Dataset](https://github.com/akhileshyadav8/Walmart-Analysis-Python-SQL-PowerBI/blob/main/Walmart.csv)

## Data Preparation

| Description | Records |
|---|---:|
| Original Records | 10,051 |
| Duplicate Records Removed | 51 |
| Incomplete Records Removed | 31 |
| Final Transactions | 9,969 |

The data preparation process included:

- Removing duplicate transactions.
- Handling missing unit prices and quantities.
- Removing currency symbols from unit prices.
- Converting text values into numeric data types.
- Calculating transaction totals.
- Maintaining unique invoice IDs.

## SQL Concepts Used

- Database Creation
- Table Creation
- Primary Key
- SELECT DISTINCT
- Data Type Conversion
- Data Cleaning
- Aggregate Functions
- GROUP BY
- ORDER BY
- Generated Columns
- NULL Handling

## Key Performance Indicators

| KPI | Result |
|---|---:|
| Total Transactions | 9,969 |
| Total Sales | $1,209,726.38 |
| Average Transaction Value | $121.35 |
| Total Units Sold | 23,483 |
| Product Categories | 6 |
| Payment Methods | 3 |

## Exploratory Data Analysis

### 1. Total Sales Analysis

Calculate the combined sales value across all transactions.

```sql
SELECT SUM(s.total) AS Total_Sales
FROM walmart_sales AS s;
```

**Output**

| Total Sales |
|---:|
| $1,209,726.38 |

### 2. Average Sales Per Transaction

Calculate the average amount spent per transaction.

```sql
SELECT AVG(s.total) AS Average_Sales
FROM walmart_sales AS s;
```

**Output**

| Average Sales |
|---:|
| $121.35 |

### 3. Total Quantity Sold

Determine the total number of units purchased.

```sql
SELECT SUM(s.quantity) AS Total_Quantity_Sold
FROM walmart_sales AS s;
```

**Output**

| Total Quantity Sold |
|---:|
| 23,483 |

### 4. Average Sales by Product Category

Compare average transaction values across product categories.

```sql
SELECT
    s.category,
    AVG(s.total) AS Average_Sales
FROM walmart_sales AS s
GROUP BY s.category
ORDER BY Average_Sales DESC, s.category;
```

**Output**

| Product Category | Average Sales |
|---|---:|
| Sports and Travel | $316.25 |
| Health and Beauty | $308.23 |
| Food and Beverages | $307.31 |
| Electronic Accessories | $186.58 |
| Home and Lifestyle | $108.24 |
| Fashion Accessories | $107.86 |

**Finding**

Sports and Travel recorded the highest average
transaction value of $316.25.

### 5. Total Sales by Payment Method

Evaluate the contribution of each payment method to sales.

```sql
SELECT
    s.payment_method,
    SUM(s.total) AS Total_Sales
FROM walmart_sales AS s
GROUP BY s.payment_method
ORDER BY Total_Sales DESC, s.payment_method;
```

**Output**

| Payment Method | Total Sales |
|---|---:|
| Credit Card | $488,821.02 |
| Ewallet | $457,316.07 |
| Cash | $263,589.29 |

**Finding**

Credit card payments contributed approximately
40.4% of the total sales value.

### 6. Average Customer Rating by Category

Compare average customer ratings across product categories.

```sql
SELECT
    s.category,
    AVG(s.rating) AS Average_Rating
FROM walmart_sales AS s
GROUP BY s.category
ORDER BY Average_Rating DESC, s.category;
```

**Output**

| Product Category | Average Rating |
|---|---:|
| Food and Beverages | 7.11 |
| Health and Beauty | 7.00 |
| Sports and Travel | 6.92 |
| Electronic Accessories | 5.91 |
| Fashion Accessories | 5.78 |
| Home and Lifestyle | 5.74 |

**Finding**

Food and Beverages recorded the highest average
customer rating of 7.11.

## Key Business Insights

- Total sales exceeded $1.2 million in the sample dataset.
- Customers purchased 23,483 units across 9,969 transactions.
- Sports and Travel had the highest average transaction value.
- Credit cards generated the highest payment value.
- Food and Beverages received the highest average rating.
- Home and Lifestyle recorded the lowest average rating.

## Business Recommendations

- Investigate factors behind lower customer ratings in
  Home and Lifestyle.
- Evaluate promotional opportunities in categories
  with higher average transaction values.
- Review digital payment trends when planning
  payment-related offers.

## Project Files

[View Complete SQL Code](Walmart_Analysis.sql)

## How to Run the Project

1. Install MySQL Server and MySQL Workbench.
2. Download the original Walmart CSV dataset.
3. Open Walmart_Analysis.sql in MySQL Workbench.
4. Execute the database and raw table creation queries.
5. Import Walmart.csv into the existing walmart_raw table
   using the Table Data Import Wizard.
6. Execute the data preparation and cleaning queries.
7. Run the six analysis queries.
8. Compare the results with the output tables above.

All monetary values and ratings in this report are
rounded to two decimal places for readability.

## Conclusion

This project demonstrates how SQL can be used to prepare
retail transaction data, evaluate sales performance and
identify patterns in customer spending and product ratings.

The findings describe the supplied sample dataset.

## Reference

This guided project is based on the GeeksforGeeks
Walmart Sales Data Analysis tutorial.

[GeeksforGeeks Project](https://www.geeksforgeeks.org/sql/walmert-sales-data-analysis-using-sql/)
