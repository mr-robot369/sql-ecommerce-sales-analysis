# E-Commerce Sales Analytics using SQL & Power BI

## Overview

This project demonstrates an end-to-end **Sales Analytics** solution
built using **MySQL** and **Power BI**. The objective is to analyze an
e-commerce business by extracting meaningful business insights from a
relational database using SQL and presenting them through an interactive
dashboard.

**Workflow:** MySQL Database → SQL Analysis → Power BI Dashboard →
Business Insights

## Dashboard

![E-Commerce Sales Dashboard](dashboard/dashboard.png)

## Key Features

-   Interactive Power BI dashboard
-   SQL-based business analytics
-   KPI monitoring
-   Revenue trend analysis
-   Regional sales analysis
-   Customer segmentation
-   Product performance analysis
-   Return rate analysis
-   Interactive slicers for filtering

## Tech Stack

-   MySQL
-   SQL
-   Power BI

## Database Schema

The project uses five relational tables:

-   Customers
-   Products
-   Orders
-   OrderDetails
-   Regions

## Business Questions Addressed

-   Total revenue generated
-   Monthly revenue trends
-   Revenue by category
-   Top products by revenue
-   Revenue by region
-   Customer segmentation
-   Product return rate analysis

## Dashboard KPIs

-   Total Orders
-   Total Revenue
-   Average Order Value (AOV)
-   Return Rate (%)

## SQL Concepts Used

-   JOIN
-   GROUP BY
-   ORDER BY
-   Aggregate Functions
-   CASE Statements
-   Views
-   Date Functions
-   Business KPI calculations

## Power BI Visualizations

-   KPI Cards
-   Revenue Trend
-   Revenue by Category
-   Top Products by Revenue
-   Revenue by Region
-   Customer Segmentation
-   Return Rate by Product Category
-   Interactive Date, Category and Region slicers

## Project Workflow

1.  Design the relational database.
2.  Load transactional data.
3.  Write SQL queries and SQL views.
4.  Connect MySQL to Power BI.
5.  Build an interactive dashboard.
6.  Generate business insights.

## Business Value

The dashboard helps stakeholders:

-   Monitor overall business performance.
-   Track revenue trends.
-   Identify high-performing products and categories.
-   Compare regional sales.
-   Understand customer purchasing behavior.
-   Monitor return rates.
-   Support data-driven decision making.

## Repository Structure

``` text
ecommerce-sales-analytics/
│
├── database/
│   ├── schema.sql
│   ├── insert_data.sql
│   └── views.sql
│
├── queries/
│   ├── queries_p1.sql
│   ├── queries_p2.sql
│   ├── queries_p3.sql
│   └── queries_p4.sql
│
├── dashboard/
│   ├── Ecommerce_Sales_Dashboard.pbix
│   └── dashboard.png
│
├── dataset/
│   ├── customers.csv
│   ├── products.csv
│   ├── orders.csv
│   ├── orderdetails.csv
│   └── regions.csv
│
└── README.md
```

## Future Enhancements

-   Publish to Power BI Service
-   Add advanced DAX measures
-   Add forecasting
-   Implement Row-Level Security (RLS)

## Author

**Anubhav Shukla**

GitHub: https://github.com/mr-robot369

LinkedIn: https://linkedin.com/in/anubhav-shukla

## License

This project is intended for educational and portfolio purposes.
