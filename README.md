# E-Commerce Sales & Customer Analytics
A portfolio project using Microsoft SQL Server and Power BI to
analyze e-commerce sales, product performance, and customer purchasing
behaviour.

<img width="620" height="355" alt="Dashboard" src="https://github.com/user-attachments/assets/b14f54b3-eb22-40c9-8f20-1b623fe8c743" />

## Project Overview
This project uses a relational e-commerce database to answer practical
business questions, including:
- Which products and categories generate the most revenue?
- How many units of each product have been sold?
- Which customers contribute the most revenue?
- How many orders and units does each customer generate?
- How can sales and customer performance be monitored in an
  interactive dashboard?
The analysis excludes cancelled orders where specified.

## Tools & Technologies
- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- SQL
- Power BI Desktop
- DAX
- Git and GitHub

## Database Structure
The database used in the exercises is named EcommerceAnalyticsDB.

## Table Structure
- **Customers**: Customer records
- **Categories**: Product category lookup
- **Products**: Product catalogue
- **Orders**: Order headers and order status
- **OrderItems**: Products, quantities, and unit prices associated with orders
- **Payments**: Payment records associated with orders

## Core relationships
- Customers → Orders using CustomerID
- Orders → OrderItems using OrderID
- Products → OrderItems using ProductID
- Categories → Products using CategoryID
- Orders → Payments using OrderID 

## SQL Skills Demonstrated
The project exercises cover:
- SELECT, WHERE, and ORDER BY
- INNER JOIN across multiple tables
- GROUP BY and aggregate functions such as SUM() and COUNT()
- HAVING to filter aggregated results
- Revenue calculations using quantity and unit price
- Excluding cancelled orders
- Window functions such as RANK() and DENSE_RANK()

## Key Findings
### Product Performance Analysis

The product revenue analysis revealed:
- Laptop was the highest-revenue product, generating $2,400 from 2 units sold.
- Smartphone ranked second, generating $1,900 from 2 units sold.
- Wireless Headphones generated $450 from 3 units sold.
- Coffee Makers generated $270, while Running Shoes generated $220.
- Electronics products occupied the top three positions in the revenue ranking.

### Customer Spending Analysis
The customer analysis identified three customers who spent more than $1,000:
1. Michael Brown was the highest-spending customer, contributing $1,900.
2. John Smith placed the most orders among these three customers, with 3 orders.
3. Olivia White generated $1,200 from a single order.

These three customers collectively generated $4,750 in revenue.

### Business Insights
1. Product revenue: Laptops and smartphones are important revenue-generating products in the analyzed dataset.
2. Customer value: Michael Brown represents the highest-spending customer among those identified.
3. Customer retention: Repeat purchasing behaviour can be investigated further to identify opportunities for customer loyalty initiatives.
4. Sales strategy: Product-level revenue analysis can help businesses evaluate which products deserve additional marketing attention.
5. Data quality: Excluding cancelled orders provides a more meaningful view of completed sales activity.

### Author: Leshawn Phillips
### Project: E-Commerce Sales & Customer Analytics
### Primary Tools: SQL Server, SSMS, Power BI, DAX
